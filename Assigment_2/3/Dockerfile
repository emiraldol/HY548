FROM nginx:1.29.5-alpine


ENV URL=https://www.csd.uoc.gr/


COPY start.sh /start.sh

RUN apk add --no-cache wget bash

CMD ["/start.sh"]
