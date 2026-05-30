from django.apps import AppConfig


class AccountsConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'online_exam.accounts'  # full Python path
    label = 'accounts'             # app label used in AUTH_USER_MODEL
