import os

SECRET_KEY = os.getenv("DJANGO_SECRET_KEY", "riorutas-local-development")
DEBUG = os.getenv("DJANGO_DEBUG") == "1"
ALLOWED_HOSTS = os.getenv("DJANGO_ALLOWED_HOSTS", "localhost,127.0.0.1").split(",")
ROOT_URLCONF = "config.urls"
INSTALLED_APPS = ["corsheaders", "rest_framework", "prediccion"]
MIDDLEWARE = ["corsheaders.middleware.CorsMiddleware", "django.middleware.common.CommonMiddleware"]
CORS_ALLOWED_ORIGINS = os.getenv(
    "CORS_ALLOWED_ORIGINS", "http://localhost:5173,http://127.0.0.1:5173"
).split(",")
REST_FRAMEWORK = {"UNAUTHENTICATED_USER": None}
LANGUAGE_CODE = "es"
TIME_ZONE = "America/Lima"
