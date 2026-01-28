FROM python:3.12-slim

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    POETRY_VIRTUALENVS_CREATE=false \
    POETRY_NO_INTERACTION=1

# Base tools
RUN apt-get update && apt-get install -y --no-install-recommends \
      bash git curl ca-certificates build-essential \
    && rm -rf /var/lib/apt/lists/*

# Poetry (pin a version for reproducibility)
ARG POETRY_VERSION=1.8.3
RUN pip install --no-cache-dir "poetry==${POETRY_VERSION}"

# Trivy (official install script)
# You can pin Trivy later by installing a specific .deb.
RUN curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh \
    | sh -s -- -b /usr/local/bin

WORKDIR /workspace

# (Optional) Pre-install dependencies to speed up first run:
# COPY pyproject.toml poetry.lock* /workspace/
# RUN poetry install --no-root

CMD ["bash"]