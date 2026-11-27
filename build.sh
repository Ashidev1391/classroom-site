#!/usr/bin/env bash
# اسکریپت Build برای Render
set -o errexit

pip install --upgrade pip
pip install -r requirements.txt

python manage.py collectstatic --no-input
python manage.py migrate --no-input

# ساخت خودکار ادمین (روی پلن رایگان Shell ندارید). فقط اگر متغیرها تنظیم شده باشند.
if [[ -n "${DJANGO_SUPERUSER_USERNAME:-}" && -n "${DJANGO_SUPERUSER_PASSWORD:-}" ]]; then
  python manage.py createsuperuser --no-input || true
fi
