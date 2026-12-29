ARG BUILD_FROM=python:3.10-slim

FROM $BUILD_FROM

WORKDIR /app

# convertisseur TensorFlow.js
RUN pip install --no-cache-dir --upgrade pip && pip install --no-cache-dir \
    tensorflowjs==4.22.0 \
    ydf==0.11.0 \
    numpy==2.1.3

RUN mkdir /data

# Script de conversion
COPY convert.sh /app/convert.sh
RUN chmod +x /app/convert.sh

