# Imagem oficial do Python
FROM python:3.15-slim

# Evitar arquivos .pyc e habilitar logs em tempo real
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Instala git e dependências básicas necessárias para features do Dev Container
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    wget \
    git \
    ca-certificates \
    sudo \
    && rm -rf /var/lib/apt/lists/*


# Atualizar pip e instalar dependências
RUN python -m pip install --no-cache-dir --upgrade pip && \
    python -m pip install --no-cache-dir gspread

COPY . /app

# Executar aplicação
CMD ["python"]

