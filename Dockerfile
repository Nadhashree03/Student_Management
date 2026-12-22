
FROM nginx:alpine

COPY Student_Management/index.html /usr/share/nginx/html/index.html
COPY Student_Management/style.css /usr/share/nginx/html/style.css

RUN sed -i 's/listen       80;/listen       3000;/' /etc/nginx/conf.d/default.conf

EXPOSE 3000

CMD ["nginx", "-g", "daemon off;"]
