FROM lamp-web:php83

# LibreOffice headless for DOCX -> PDF (www-fazp/includes/docx_pdf.php: recibo de aluguel and
# contrato de locação). The templates use Arial; fonts-liberation has the same metrics.
RUN apt-get update && apt-get install -y --no-install-recommends \
        libreoffice-writer-nogui fonts-liberation fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*
