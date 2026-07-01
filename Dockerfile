FROM bytebase/bytebase:3.19.1

COPY start.sh /usr/local/bin/railway-bytebase-start
RUN chmod +x /usr/local/bin/railway-bytebase-start

ENTRYPOINT ["/usr/local/bin/railway-bytebase-start"]
