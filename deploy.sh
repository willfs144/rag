#!/bin/bash
set -euo pipefail

trap 'echo "ERROR: fallo en la linea $LINENO" >&2' ERR

if ! command -v az >/dev/null 2>&1; then
	echo "ERROR: Azure CLI (az) no esta disponible en esta terminal." >&2
	exit 1
fi

if ! az account show >/dev/null 2>&1; then
	echo "ERROR: No hay sesion activa en Azure CLI. Ejecuta: az login" >&2
	exit 1
fi

# Variables
# Regiones
RESOURCE_GROUP="rg-rag-williamfgn"
LOCATION="eastus2"              # Para grupo de recursos y OpenAI
SEARCH_LOCATION="eastus"         # Para Azure Search (eastus2 suele no tener capacidad)
OPENAI_NAME="openai-rag-williamfgn"
OPENAI_RESOURCE_GROUP="$RESOURCE_GROUP"
SEARCH_NAME="search-rag-williamfgn"
DEPLOYMENT_NAME="gpt-4o"
MODEL_NAME="gpt-4o"
MODEL_VERSION="2024-11-20"
SKU="basic"

echo "Registrando proveedores necesarios..."
az provider register --namespace Microsoft.CognitiveServices >/dev/null
az provider register --namespace Microsoft.Search >/dev/null
az provider register --namespace Microsoft.Storage >/dev/null
#
# 1. Crear grupo de recursos
az group create --name "$RESOURCE_GROUP" --location "$LOCATION"

if ! az group show --name "$OPENAI_RESOURCE_GROUP" >/dev/null 2>&1; then
	echo "Creando grupo para OpenAI: $OPENAI_RESOURCE_GROUP"
	az group create --name "$OPENAI_RESOURCE_GROUP" --location "$LOCATION" >/dev/null
fi

# 2. Crear/reutilizar recurso de Azure OpenAI
if az cognitiveservices account show --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" >/dev/null 2>&1; then
	echo "Azure OpenAI existente detectado: $OPENAI_NAME"
elif az cognitiveservices account show-deleted --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" --location "$LOCATION" >/dev/null 2>&1; then
	echo "Azure OpenAI soft-deleted detectado. Restaurando: $OPENAI_NAME"
	az cognitiveservices account recover --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" --location "$LOCATION"
else
	echo "Creando Azure OpenAI: $OPENAI_NAME"
	if ! az cognitiveservices account create --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" --kind OpenAI --sku S0 --location "$LOCATION" --yes; then
		# Si fallo por recurso en soft-delete, intenta recuperar y continuar.
		if az cognitiveservices account show-deleted --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" --location "$LOCATION" >/dev/null 2>&1; then
			echo "Fallo de creacion por soft-delete. Restaurando OpenAI: $OPENAI_NAME"
			az cognitiveservices account recover --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" --location "$LOCATION"
		elif az cognitiveservices account show --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" >/dev/null 2>&1; then
			echo "Azure OpenAI creado/reutilizado: $OPENAI_NAME"
		else
			echo "No se pudo crear OpenAI nuevo. Intentando reutilizar uno existente en la suscripcion..."
		EXISTING_OPENAI=$(az cognitiveservices account list --query "[?kind=='OpenAI'] | [0].[name,resourceGroup]" --output tsv 2>/dev/null || true)
		if [[ -n "$EXISTING_OPENAI" ]]; then
			read -r OPENAI_NAME OPENAI_RESOURCE_GROUP <<<"$EXISTING_OPENAI"
			echo "Reutilizando Azure OpenAI existente: $OPENAI_NAME (RG: $OPENAI_RESOURCE_GROUP)"
		else
			echo "ERROR: No se pudo crear Azure OpenAI y no se encontro ninguno existente para reutilizar." >&2
			echo "Causa probable: cuota insuficiente en la suscripcion para Cognitive Services OpenAI." >&2
			exit 1
		fi
		fi
	fi
fi

# 3. Desplegar modelo GPT-4 (si no existe)
if az cognitiveservices account deployment show --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" --deployment-name "$DEPLOYMENT_NAME" >/dev/null 2>&1; then
	echo "Deployment existente detectado: $DEPLOYMENT_NAME"
else
	az cognitiveservices account deployment create --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP" --deployment-name "$DEPLOYMENT_NAME" --model-name "$MODEL_NAME" --model-version "$MODEL_VERSION" --model-format OpenAI --sku Standard --capacity 1
fi

# 3.1 Crear cuenta de almacenamiento con acceso público
STORAGE_NAME="storagerragwilliam$RANDOM"
az storage account create --name "$STORAGE_NAME" --resource-group "$RESOURCE_GROUP" --location "$LOCATION" --sku Standard_LRS --kind StorageV2
echo "🔑 Azure Storage Key:"
az storage account keys list --account-name "$STORAGE_NAME" --resource-group "$RESOURCE_GROUP"
echo "🌐 Azure Storage Endpoint:"
az storage account show --name "$STORAGE_NAME" --resource-group "$RESOURCE_GROUP" --query "primaryEndpoints" --output json

# 4. Crear Azure AI Search
az search service create --name "$SEARCH_NAME" --resource-group "$RESOURCE_GROUP" --location "$SEARCH_LOCATION" --sku "$SKU"

# 5. Obtener claves y endpoints
echo "🔑 Azure OpenAI Key:"
az cognitiveservices account keys list --name "$OPENAI_NAME" --resource-group "$OPENAI_RESOURCE_GROUP"

echo "🔑 Azure AI Search Key:"
az search admin-key show --service-name "$SEARCH_NAME" --resource-group "$RESOURCE_GROUP"

echo "✅ ¡Entorno RAG listo para usar!"