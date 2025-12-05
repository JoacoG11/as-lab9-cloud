FROM python:alpine

WORKDIR /code

ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0

# Herramientas de compilación (las pide el enunciado)
RUN apk add --no-cache gcc musl-dev linux-headers

COPY requirements.txt /code
RUN pip install -r requirements.txt

COPY app.py /code

CMD ["flask", "run", "-p", "80", "--host=0.0.0.0"]
