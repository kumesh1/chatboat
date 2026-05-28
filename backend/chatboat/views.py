import json
from rest_framework import status
from rest_framework.permissions import AllowAny
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework_simplejwt.views import TokenObtainPairView

from django.conf import settings
from .serializers import UserRegistrationSerializer

# Same as backend dir in Docker (/app) so file appears at backend/debug_agent.ndjson on host
LOG_PATH = settings.BASE_DIR / "debug_agent.ndjson"


def _agent_log(location, message, data, hypothesis_id):
    try:
        with open(LOG_PATH, "a") as f:
            f.write(json.dumps({"location": location, "message": message, "data": data, "timestamp": __import__("time").time() * 1000, "sessionId": "debug-session", "hypothesisId": hypothesis_id}) + "\n")
    except Exception:
        pass


class RegisterView(APIView):
    permission_classes = [AllowAny]
    """User registration endpoint. After registration, use /api/login/ to obtain JWT tokens."""

    def post(self, request):
        serializer = UserRegistrationSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(
                {"message": "User created successfully. You can now log in."},
                status=status.HTTP_201_CREATED,
            )
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


# #region agent log
class LoggingTokenObtainPairView(TokenObtainPairView):
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        keys = list(request.data.keys()) if getattr(request, "data", None) else []
        _agent_log("views.py:LoggingTokenObtainPairView.post", "login request.data keys", {"request_data_keys": keys}, "H1")
        try:
            resp = super().post(request, *args, **kwargs)
            data_keys = list(resp.data.keys()) if getattr(resp, "data", None) and isinstance(getattr(resp, "data", None), dict) else None
            _agent_log("views.py:LoggingTokenObtainPairView.post", "login response", {"status_code": resp.status_code, "data_keys": data_keys}, "H4")
            return resp
        except Exception as e:
            _agent_log("views.py:LoggingTokenObtainPairView.post", "login exception", {"exception_type": type(e).__name__, "str": str(e)}, "H4")
            raise

class ChatView(APIView):
    permission_classes = [AllowAny]

    def post(self, request):
        return Response({"message": "Hello, world!"}, status=status.HTTP_200_OK)

class TestView(APIView):
    permission_classes = [AllowAny]

    def get(self, request):
        return self.uploadDoc(request)

    def post(self, request):
        return self.uploadDoc(request)

    def uploadDoc(self, request):
        return Response({"message": "This is what we are looking for"}, status=status.HTTP_200_OK)
