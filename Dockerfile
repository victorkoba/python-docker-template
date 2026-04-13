# ETAPA 1: Build (Equivalente ao Maven)
FROM python:3.9-slim AS build

WORKDIR /app

# Copia apenas o arquivo de dependências primeiro
COPY requirements.txt .

# Instala as dependências em uma pasta separada
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# ETAPA 2: Runtime (Equivalente ao OpenJDK Alpine)
FROM python:3.9-slim

WORKDIR /app

# Copia apenas as bibliotecas instaladas da etapa anterior (o "artefato")
COPY --from=build /install /usr/local

WORKDIR /app

EXPOSE 8000

CMD ["python", "src/index.py"]