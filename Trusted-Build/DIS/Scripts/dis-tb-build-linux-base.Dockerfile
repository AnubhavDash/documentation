#
# (c) Copyright 2024 Swiss Post Ltd.
#

FROM eurolinux/centos-stream-9

USER root

RUN yum install glibc.i686 git bzip2 unzip xz openssl -y

COPY ./certs/appl_proxy_ca /etc/pki/ca-trust/source/anchors/appl_proxy_ca.crt
RUN update-ca-trust
ARG JAVA_URL=https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.2%2B13/OpenJDK21U-jdk_x64_linux_hotspot_21.0.2_13.tar.gz
ARG MAVEN_URL=https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.tar.gz

#JAVA
RUN mkdir -p /opt/customtools/java && curl -ksSL -o jdk.tar.gz $JAVA_URL && tar xvzf jdk.tar.gz -C /opt/customtools/java && rm jdk.tar.gz
ENV JAVA_HOME="/opt/customtools/java/jdk-21.0.2+13/"

#UPDATE CERTIFICATES
COPY ./certificates /certificates
RUN for c in `find /certificates -type f -name *.pem`; \
       do $JAVA_HOME/bin/keytool -importcert -alias $(basename -s .pem $c) -storepass changeit -keystore $JAVA_HOME/lib/security/cacerts -noprompt -trustcacerts -file ${c}; \
    done 

#MAVEN
RUN mkdir -p /opt/customtools/maven && curl -sSL -o maven.tar.gz $MAVEN_URL && tar xvzf maven.tar.gz -C /opt/customtools/maven && rm maven.tar.gz
ENV MAVEN_HOME="/opt/customtools/maven/apache-maven-3.9.6/"

ENV PATH="${JAVA_HOME}bin/:${MAVEN_HOME}bin/:${PATH}"

RUN useradd -m baseuser

#COPY BUILD ENV AND SET RIGHT RIGHTS
COPY ./settings.xml /home/baseuser
COPY ./tools /home/baseuser/tools
RUN chown -R baseuser:baseuser /home/baseuser/
RUN chmod -R +x /home/baseuser/tools/

USER baseuser
WORKDIR /home/baseuser

CMD ["sh", "-c", "tools/dis-tb-build.sh -t /home/baseuser/tools/ -s /home/baseuser/settings.xml -d /home/baseuser/export"]