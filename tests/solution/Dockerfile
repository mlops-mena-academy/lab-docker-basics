FROM python:3.12-slim
WORKDIR /app
COPY app.py .
RUN useradd --create-home student
USER student
HEALTHCHECK CMD python -c "print('ok')" || exit 1
CMD ["python", "app.py"]
