FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Непривилегированный пользователь: при взломе процесс не получит root.
RUN useradd --create-home --uid 1000 app && chown app:app /app

COPY --chown=app:app . .

USER app

CMD ["python", "bot.py"]
