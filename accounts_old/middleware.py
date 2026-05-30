from django.utils.deprecation import MiddlewareMixin
from django.http import HttpResponseForbidden
import hashlib

class SingleSessionMiddleware(MiddlewareMixin):
    def process_request(self, request):
        if request.user.is_authenticated:
            session_key = request.session.session_key
            user_agent = request.META.get('HTTP_USER_AGENT', '')
            ip = request.META.get('REMOTE_ADDR', '')
            fingerprint = hashlib.md5(f"{user_agent}:{ip}".encode()).hexdigest()
            
            # Update user session info
            request.user.current_session_id = session_key
            request.user.last_device_fingerprint = fingerprint
            request.user.save(update_fields=['current_session_id', 'last_device_fingerprint'])
        return None

class ExamSecurityMiddleware(MiddlewareMixin):
    def process_request(self, request):
        if 'exam' in request.path and request.user.is_authenticated:
            if request.user.role != 'student':
                return HttpResponseForbidden("Access Denied to Exam")
        return None
