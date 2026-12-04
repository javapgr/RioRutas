from django.contrib import admin
from django.urls import path
from rest_framework.routers import DefaultRouter

from prediccion import views
from vision.views import ClasificacionViewSet

router = DefaultRouter()
router.register("api/clasificaciones", ClasificacionViewSet)

urlpatterns = [
    path("admin/", admin.site.urls),
    path("api/predecir/", views.predecir),
    path("api/modelo/", views.info_modelo),
    path("api/rutas/", views.rutas_disponibles),
]
urlpatterns += router.urls

admin.site.site_header = "RíoRutas"
admin.site.site_title = "RíoRutas"
admin.site.index_title = "Historial y administración"
