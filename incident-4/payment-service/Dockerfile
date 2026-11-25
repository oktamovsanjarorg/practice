FROM python:3.11-alpine
WORKDIR /app
COPY app.py .
RUN adduser -D -u 1001 appuser
USER appuser
EXPOSE 5000
CMD ["python", "app.py"]
