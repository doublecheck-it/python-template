FROM python:3.12-slim

ARG USER_ID=1000
ARG GROUP_ID=1000
RUN groupadd -g $GROUP_ID devuser && useradd -m -u $USER_ID -g $GROUP_ID devuser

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

USER devuser

WORKDIR /workspace

# (Optional) Pre-install dependencies to speed up first run:
# COPY pyproject.toml poetry.lock* /workspace/
# RUN poetry install --no-root

CMD ["bash"]
