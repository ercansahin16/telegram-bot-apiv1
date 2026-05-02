FROM alpine:latest

# Sistem paketlerini güncelle ve gerekli kütüphaneleri yükle
RUN apk update && apk add --no-cache \
    libstdc++ \
    libgcc \
    wget

# Telegram Bot API binary'sini indir (Bu sefer doğru yerden)
RUN wget -O /usr/bin/telegram-bot-api https://github.com/tdlib/telegram-bot-api/releases/download/9.6/telegram-bot-api-linux-x86_64 \
    && chmod +x /usr/bin/telegram-bot-api

# Gerekli dizinleri oluştur
RUN mkdir -p /var/lib/telegram-bot-api /tmp/telegram-bot-api

# Port'u dışarıya aç
EXPOSE 8081

# Çalışma zamanı değişkenlerini ayarla
ENV TELEGRAM_API_ID=0
ENV TELEGRAM_API_HASH=""

# Uygulamayı başlat
CMD /usr/bin/telegram-bot-api \
    --api-id=$TELEGRAM_API_ID \
    --api-hash=$TELEGRAM_API_HASH \
    --local \
    --http-port=8081 \
    --http-ip-address=0.0.0.0 \
    --dir=/var/lib/telegram-bot-api \
    --temp-dir=/tmp/telegram-bot-api
