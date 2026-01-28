from __future__ import annotations

from pydantic import Field
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """
    Opinionated settings:
    - Typed config via pydantic-settings
    - Reads from environment variables
    - Optional .env for local dev
    """

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",  # ignore unknown env vars (keeps it flexible)
        case_sensitive=False,
    )

    # Core
    environment: str = Field(default="local", alias="ENVIRONMENT")  # local|dev|staging|prod

    # Logging
    log_level: str = Field(default="INFO", alias="LOG_LEVEL")  # DEBUG|INFO|WARNING|ERROR
    log_format: str = Field(default="pretty", alias="LOG_FORMAT")  # pretty|json


def get_settings() -> Settings:
    # Central access point (also nice for caching later if needed)
    return Settings()
