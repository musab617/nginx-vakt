#!/bin/bash
LOGG="vakt.log"

logg() {
  echo "$(date): $1" | tee -a "$LOGG"
}

sjekk_tjeneste() {
  local navn=$1
  if systemctl is-active --quiet "$navn"; then
    logg "$navn er oppe"
  else
    logg "$navn er nede, starter den"
    if systemctl start "$navn"; then
      logg "$navn er startet"
    else
      logg "Klarte ikke å starte $navn"
    fi
  fi
}

sjekk_tjeneste nginx
sjekk_tjeneste cron
