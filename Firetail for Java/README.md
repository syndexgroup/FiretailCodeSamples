# Firetail for Java samples

These Java 8 samples demonstrate common Firetail SDK workflows.

## Requirements

- JDK8 or later
- Maven 3.6 or later
- The Firetail Java SDK JAR

## Setup

Install the downloaded SDK JAR into your Maven repository:

```console
mvn install:install-file -Dfile=firetailsdk-1.0.0.jar -DgroupId=com.syndex.mam -DartifactId=firetailsdk -Dversion=1.0.0 -Dpackaging=jar
mvn package
```