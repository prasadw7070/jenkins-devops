
FROM python:3.12-slim

WORKDIR /app

# Install Django
RUN pip install --no-cache-dir django==3.2.10

# Copy application files
COPY . .

# Expose Django application port
EXPOSE 8000

# Run database migrations and start Django
CMD ["sh", "-c", "python manage.py migrate && python manage.py runserver 0.0.0.0:8000"]
