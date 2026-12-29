#!/bin/sh
set -e

MODEL=$(find /data -maxdepth 1 -type f -name "*.h5" | head -n 1)

if [ -z "$MODEL" ]; then
    echo "Erreur : aucun fichier .h5 trouvé dans /data"
    exit 1
fi

echo "Conversion du modèle : $MODEL"

mkdir -p /data/output

tensorflowjs_converter \
    --input_format=keras \
    --output_format=tfjs_layers_model \
    "$MODEL" \
    /data/output

echo "Conversion terminée."
echo "Résultat disponible dans /data/output/"

