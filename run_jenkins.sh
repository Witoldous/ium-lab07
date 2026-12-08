#!/usr/bin/env bash
# Zadanie 1: Jenkins LTS w kontenerze Docker
#  -p 8080   interfejs WWW (http://localhost:8080)
#  -p 50000  port agentów (inbound agents), na przyszłe zajęcia
#  -v        nazwany wolumen jenkins_home: konfiguracja, pluginy, joby i historia buildów
set -euo pipefail
docker run -d --name jenkins --restart unless-stopped \
  -p 8080:8080 -p 50000:50000 \
  -v jenkins_home:/var/jenkins_home \
  jenkins/jenkins:lts
