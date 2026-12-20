FROM nginx:alpine
RUN sed -i 's/80/8085/g' /etc/nginx/conf.d/default.conf
EXPOSE 8085
