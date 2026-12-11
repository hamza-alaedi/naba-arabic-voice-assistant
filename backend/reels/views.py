from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated, AllowAny
from rest_framework import status
from .models import Reel
from .serializers import ReelSerializer

class ReelListCreateView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request):
        reels = Reel.objects.all().order_by('-created_at')
        serializer = ReelSerializer(reels, many=True)
        return Response(serializer.data, status=status.HTTP_200_OK)

    def post(self, request):
        serializer = ReelSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save(user=request.user)
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
