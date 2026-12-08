# IUM – Lab 7: instalacja Jenkinsa

Własna instancja Jenkinsa LTS (2.580.3) w kontenerze Docker, pierwsza konfiguracja, pluginy
i pierwszy job Freestyle.

```
run_jenkins.sh                   # zad. 1: docker run z wolumenem jenkins_home i portami 8080/50000
.env.example                     # zad. 3: dane konta administratora (prawdziwe tylko w .env, poza gitem)
jobs/hello-jenkins/config.xml    # zad. 4: eksport konfiguracji joba Freestyle (Execute shell)
```

```bash
./run_jenkins.sh                                                        # start (http://localhost:8080)
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword  # hasło jednorazowe (zad. 2)
docker rm -f jenkins && ./run_jenkins.sh                                # nowy kontener, te same dane z wolumenu
```

Odtworzenie joba z pliku (po zalogowaniu, z tokenem API użytkownika):

```bash
curl -u "$JENKINS_ADMIN_USER:<token>" -H "Content-Type: application/xml" \
     --data-binary @jobs/hello-jenkins/config.xml \
     "http://localhost:8080/createItem?name=hello-jenkins"
```

Dodatkowy plugin (zad. 5): **Docker Pipeline** (`docker-workflow`) – kroki `docker.image(...).inside { }`
i `agent { docker { image '...' } }` w Jenkinsfile, czyli testy w kontenerze z obrazem z lab. 5.
Do działania potrzebuje klienta `docker` i dostępu do demona Dockera w kontenerze Jenkinsa
(domyślny obraz `jenkins/jenkins:lts` ich nie ma).
