#!/bin/sh

nginx

su - node -c "n8n" &
wait