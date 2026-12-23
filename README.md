# nginx-vakt

Et Bash-skript som sjekker om nginx og cron kjører.
Er en tjeneste nede, prøver skriptet å starte den og skriver det i en logg.

## Bruk

    chmod +x vakt.sh
    sudo ./vakt.sh

## Dette har jeg øvd på

- Funksjoner, variabler og if i Bash
- Tjenester med systemctl
- Logging og automatisk kjøring med cron
## Kjør automatisk

Skriptet kan kjøres hvert minutt med cron, som root.
Da blir en tjeneste som stopper, startet igjen innen omtrent ett minutt.
