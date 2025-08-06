#!/bin/sh

# 実行に失敗したら止める
set -e

# 遅延起動（DB起動待ち）
echo "Waiting for postgres..."
while ! nc -z $DB_HOST $DB_PORT; do
  sleep 0.1
done
echo "PostgreSQL started"

# マイグレーション適用
python manage.py migrate

# 管理ユーザー作成（既に存在すればスキップ）
python manage.py shell << END
from django.contrib.auth import get_user_model
User = get_user_model()
if not User.objects.filter(username="${DJANGO_SUPERUSER_USERNAME}").exists():
    User.objects.create_superuser(
        "${DJANGO_SUPERUSER_USERNAME}",
        "${DJANGO_SUPERUSER_EMAIL}",
        "${DJANGO_SUPERUSER_PASSWORD}"
    )
END

# 開発サーバー起動
python manage.py runserver 0.0.0.0:8000
