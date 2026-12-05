#!/bin/bash
# Executa os testes de login do SauceDemo em todos os navegadores suportados.
# Os outputs (report.html, log.html, output.xml) são salvos em Artifacts.

ARTIFACTS_DIR="/home/wezen/Documentos/QA-Consultant-Agent/Artifacts"
TEST_FILE="/home/wezen/playwright_studies/tests/frontend/saucedemo/login.robot"

mkdir -p "$ARTIFACTS_DIR"

for browser in chromium firefox edge brave; do
  echo "=========================================="
  echo "Executando testes no navegador: $browser"
  echo "=========================================="
  robot \
    --outputdir "$ARTIFACTS_DIR" \
    --browser "$browser" \
    --name "SauceDemo Login - $browser" \
    --log "log_${browser}.html" \
    --report "report_${browser}.html" \
    --output "output_${browser}.xml" \
    "$TEST_FILE"
done

echo "=========================================="
echo "Execucao concluida. Artefatos em: $ARTIFACTS_DIR"
echo "=========================================="
