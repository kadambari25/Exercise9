FROM alpine

RUN apk add --no-cache bash

COPY stateexample.sh /stateexample.sh

RUN chmod +x /stateexample.sh

VOLUME /var/stateexample

CMD ["/stateexample.sh"]
