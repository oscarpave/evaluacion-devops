# ETAPA 1: Construcción de la aplicación
FROM maven:3.9-eclipse-temurin-17 AS build

# Directorio de trabajo
WORKDIR /app

# Copiamos primero el pom.xml
COPY pom.xml .

# Descargamos las dependencias
RUN mvn dependency:go-offline

# Copiamos el código fuente
COPY src ./src

# Compilamos y generamos el JAR
RUN mvn -B clean package -DskipTests

# ETAPA 2: Ejecución de la aplicación
FROM eclipse-temurin:17-jre

# Directorio de trabajo
WORKDIR /app

# Creamos un usuario sin privilegios
RUN useradd -m appuser

# Copiamos el JAR generado en la etapa anterior
COPY --from=build /app/target/holamundo.jar app.jar

# Ejecutamos como usuario no root
USER appuser

# Puerto de la aplicación
EXPOSE 8080

# Arrancamos Spring Boot
ENTRYPOINT ["java", "-jar", "app.jar"]
