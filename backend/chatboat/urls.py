from django.contrib import admin
from django.http import HttpResponse
from django.urls import path
from .views import RegisterView, LoggingTokenObtainPairView, ChatView, TestView

def healthcheck(request):
    return HttpResponse("OK")


urlpatterns = [
    path("admin/", admin.site.urls),
    path("", healthcheck, name="healthcheck"),
    path("api/register/", RegisterView.as_view(), name="register"),
    path("api/login/", LoggingTokenObtainPairView.as_view(), name="token_obtain_pair"),
    path("api/chat/", ChatView.as_view(), name="chat"),
    path("api/test/", TestView.as_view(), name="test"),
    path("api/uploadDoc/", TestView.as_view(), name="upload_doc"),
]
