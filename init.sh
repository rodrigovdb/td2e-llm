#!/bin/bash
set -e

echo "Loading the .env file..."
[ ! -f .env ] || export $(grep -v '^#' .env | xargs)

echo "Starting Ollama service..."
ollama serve &
OLLAMA_PID=$!

echo "Waiting for Ollama to be ready..."
sleep 5

# echo "Pulling gemma2:2b model..."
# ollama pull gemma2:2b

echo "Pulling ${GEMMA_MODEL} model..."
ollama pull $OLLAMA_MODEL

echo "Building Modelfile with embedded training data..."
cd /app && /app/build_modelfile.sh

echo "Creating custom Game Master model with embedded training data..."
cd /app && ollama create td2e-gamemaster -f Modelfile.generated

echo ""
echo "=========================================="
echo "Custom model td2e-gamemaster is ready!"
echo "=========================================="
echo ""
echo "You can now use the model with:"
echo "  ollama run td2e-gamemaster"
echo ""
echo "Or via API:"
echo '  curl http://localhost:11434/api/generate -d '"'"'{"model":"td2e-gamemaster","prompt":"Create a medium threat goblin enemy"}'"'"
echo ""

wait $OLLAMA_PID
