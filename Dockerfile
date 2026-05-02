FROM alpine:latest

# Gerekli kütüphaneleri kur
RUN apk add --no-cache wget libstdc++

# Telegram'ın resmi, statik olarak derlenmiş binary'sini indir (Bu, derleme derdinden kurtarır)
RUN wget https://github.com/tdlib/telegram-bot-api/raw/master/telegram-bot-api -O /usr/bin/telegram-bot-api && \
    chmod +x /usr/bin/telegram-bot-api

# API ID ve Hash'i bekleyeceğiz
ENV TELEGRAM_API_ID=0
ENV TELEGRAM_API_HASH=""

# Konteynırın çalışacağı port
EXPOSE 8081

# Uygulamayı başlatma komutu (Local mod, API bilgilerini env'den al)
CMD /usr/bin/telegram-bot-api --api-id=$TELEGRAM_API_ID --api-hash=$TELEGRAM_API_HASH --local --http-port=8081 --http-ip-address=0.0.0.0 --dir=/tmp
