FROM golang:1.27-alpine AS build

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY *.go ./
RUN CGO_ENABLED=0 go build -o /prayertime_ha .

FROM ghcr.io/home-assistant/base:3.24

ENV LANG=C.UTF-8

# Copy data for add-on
COPY --from=build /prayertime_ha /
COPY run.sh /
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
