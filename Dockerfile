FROM alpine:latest

ARG USERNAME
ARG PASSWORD

RUN apk add ttyd curl screen go python3 py3-pip openjdk21-jdk git nodejs npm vim nushell bash sudo

EXPOSE 2222
EXPOSE 8080
EXPOSE 80

CMD ["sh", "-c", "ttyd -W -p 80 -c $USERNAME:$PASSWORD bash"]
