#!/bin/bash

set -e

while true; do


  if [ -n "$HEDEF" ]; then
    echo "Parametreden gelen hedef algılandı: $HEDEF"
  else
    echo "--------------------------------------------------"
    echo "⚠️ Hedef giriniz!"
    echo "Örn: http://testphp.vulnweb.com"
    echo "--------------------------------------------------"
    read -p "Hedef URL: " HEDEF
  fi

  if [ -z "$HEDEF" ]; then
    echo "Boş giriş! tekrar deneyin."
    continue
  fi

  # http/https yoksa otomatik ekle
  if [[ ! "$HEDEF" =~ ^https?:// ]]; then
    HEDEF="https://$HEDEF"
  fi

  break

done

echo "Taranacak Hedef Onaylandı: $HEDEF"
echo "Otomatik Güvenlik Testi Başlatılıyor..."

zap-baseline.py \
    -t "$HEDEF" \
    -r rapor.html

echo "Tarama bitti! Rapor: rapor.html"