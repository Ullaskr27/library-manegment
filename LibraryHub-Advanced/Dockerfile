FROM eclipse-temurin:17-jdk AS build
WORKDIR /app
COPY src/ ./src/
RUN mkdir out && javac --release 17 -encoding UTF-8 -d out src/Main.java
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/out ./out
COPY public/ ./public/
RUN mkdir -p /tmp/libraryhub && chown -R 10001:10001 /tmp/libraryhub /app
USER 10001:10001
ENV HOST=0.0.0.0 PORT=10000 SECURE_COOKIE=true LIBRARY_DATA_FILE=/tmp/libraryhub/library.bin TZ=Asia/Kolkata
EXPOSE 10000
CMD ["java", "-cp", "out", "Main"]
