
#!/usr/bin/env bash
set -o errexit

echo "========== STEP 1: INSTALLING REQUIREMENTS =========="
pip install -r requirements.txt

echo "========== STEP 2: COLLECTING STATIC FILES =========="
python manage.py collectstatic --no-input --verbosity 2

echo "========== STEP 3: RUNNING DATABASE MIGRATIONS =========="
python manage.py migrate --verbosity 2

echo "========== BUILD COMPLETED SUCCESSFULLY =========="

if [ -n "${ADMIN_NAME:-}" ] && [ -n "${ADMIN_EMAIL:-}" ] && [ -n "${ADMIN_USERNAME:-}" ] && [ -n "${ADMIN_PASSWORD:-}" ]; then
  python manage.py create_admin_user \
    --name "$ADMIN_NAME" \
    --email "$ADMIN_EMAIL" \
    --username "$ADMIN_USERNAME" \
    --password "$ADMIN_PASSWORD" \
    --status active
fi
