FROM n8nio/n8n:latest

USER root

RUN apk add --update --no-cache nginx

ENV NODE_ENV=production
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=http
ENV N8N_HOST=localhost
ENV N8N_LOG_LEVEL=info
ENV WEBHOOK_URL=http://localhost:5678/

COPY nginx.conf /etc/nginx/http.d/default.conf

RUN mkdir -p /home/node/.n8n
RUN chown -R node:node /home/node

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 80

ENTRYPOINT ["/start.sh"]
