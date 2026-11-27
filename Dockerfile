FROM python:3.12-slim
WORKDIR /app
COPY app.py test_app.py ./
# "Compilar": falla el build si hay errores de sintaxis
RUN python -m py_compile app.py test_app.py
# Buena práctica: no ejecutar la aplicación como root
RUN useradd --create-home appuser
USER appuser
EXPOSE 5000
CMD ["python", "app.py"]
