#!/bin/bash
set -e

echo "=============================================="
echo "   INSTALADOR MODULAR MoE EUSKERA (GITHUB)"
echo "=============================================="

# -----------------------------
# 1. Clonar repositorio
# -----------------------------
echo "[1/6] Clonando repositorio..."
git clone https://github.com/igortxaille/Moe-instalatzailea moe_project
cd moe_project

# -----------------------------
# 2. Crear entorno virtual
# -----------------------------
echo "[2/6] Creando entorno virtual..."
python3 -m venv moeenv
source moeenv/bin/activate
pip install --upgrade pip

# -----------------------------
# 3. Instalar dependencias
# -----------------------------
echo "[3/6] Instalando dependencias..."
pip install -r moeenv/requirements.txt

# -----------------------------
# 4. Crear carpetas necesarias
# -----------------------------
echo "[4/6] Creando estructura de carpetas..."
mkdir -p bin checkpoints corpus datasets tokenizer logs models tmp

# -----------------------------
# 5. Mensaje final
# -----------------------------
echo "=============================================="
echo "   Instalación completada"
echo "=============================================="
echo "Proyecto instalado en: $(pwd)"
echo ""
echo "Ahora puedes:"
echo " - Copiar tus CSV a datasets/"
echo " - Copiar tokenizer_eu.json a tokenizer/"
echo " - Ejecutar retokenización:"
echo "       source moeenv/bin/activate"
echo "       python3 scripts/retokenize_eu.py"
echo ""
echo "Entrenar:"
echo "       ./train.sh"
echo ""
echo "Inferir:"
echo "       ./infer.sh \"Kaixo!\""
echo ""
echo "API REST:"
echo "       uvicorn api:app --host 0.0.0.0 --port 8000"
echo ""
echo "Web Chat:"
echo "       python3 web_chat.py"
echo ""
echo "Docker:"
echo "       docker-compose up --build -d"
echo ""
