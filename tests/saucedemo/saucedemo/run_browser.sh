#!/bin/bash
# Executa os testes de login do SauceDemo em um navegador específico.
# Uso: ./run_browser.sh <navegador>
# Exemplo: ./run_browser.sh firefox

BROWSER="${1:-chromium}"
ARTIFACTS_DIR="/home/wezen/Documentos/QA-Consultant-Agent/Artifacts"
TEST_FILE="/home/wezen/playwright_studies/tests/frontend/saucedemo/login.robot"
TEMP_TEST="/tmp/saucedemo_login_${BROWSER}.robot"

mkdir -p "$ARTIFACTS_DIR"

# Cria uma cópia do teste com o navegador especificado
sed "s/browser=chromium/browser=${BROWSER}/g" "$TEST_FILE" > "$TEMP_TEST"

echo "=========================================="
echo "Executando testes no navegador: $BROWSER"
echo "=========================================="

robot \
  --outputdir "$ARTIFACTS_DIR" \
  --name "SauceDemo Login - $BROWSER" \
  --log "log_${BROWSER}.html" \
  --report "report_${BROWSER}.html" \
  --output "output_${BROWSER}.xml" \
  "$TEMP_TEST"

rm -f "$TEMP_TEST"

echo "=========================================="
echo "Concluido para: $BROWSER"
echo "=========================================="
