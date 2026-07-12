FROM tfrayner/clinstudyweb-base:0.2

# Install ClinStudyWeb.
WORKDIR /usr/src
COPY . .
RUN   cpanm . \
   && rm -rf ~/.cpanm \
   && mkdir /etc/clindb \
   && cp clinstudy_web.yml-example /etc/clindb/clinstudy_web.yml \
   && mkdir -p /var/lib/ClinStudyWeb/ \
   && mv root /var/lib/ClinStudyWeb/root \
   && cd /usr && rm -rf /usr/src
WORKDIR /tmp

ENV CLINSTUDY_WEB_CONFIG=/etc/clindb/clinstudy_web.yml
ENV CLINSTUDY_WEB_ROOT=/var/lib/ClinStudyWeb/root

CMD ["clinstudy_web_server.pl", "-r"]
