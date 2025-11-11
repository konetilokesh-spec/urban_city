Quick instructions to fix the parent POM resolution when building `auth_service`.

Problem: When building `auth_service` in isolation (for example inside a Docker build or from a directory that doesn't contain the parent `pom.xml`) Maven cannot resolve the parent POM and fails with `Non-resolvable parent POM`.

Options to fix:

1) Build from the parent aggregator (recommended locally)

  - Open a Command Prompt and go to the `backend_java` folder, then run the wrapper:

  ```cmd
  cd backend_java
  mvnw.cmd clean package -DskipTests
  ```

  Or build only `auth_service` but ensure the parent is available:

  ```cmd
  cd backend_java
  mvnw.cmd -pl auth_service -am clean package -DskipTests
  ```

  `-pl auth_service -am` builds `auth_service` and the modules it depends on (including the parent), so the parent POM is resolvable.

2) If building inside Docker / CI

  - Make sure you copy the parent `pom.xml` (the aggregator `backend_java/pom.xml`) into the Docker build context and preserve the relative layout (so `auth_service` can reference `../pom.xml`), or run `mvn -f backend_java/pom.xml -pl backend_java/auth_service -am ...` in the container.

3) Quick script (Windows)

  - Use the provided `build-auth-service.cmd` inside the `backend_java` folder. It uses the wrapper if present and runs:

  ```cmd
  mvnw.cmd -pl auth_service -am clean package -DskipTests
  ```

If you'd like, I can also:
- Update/create a Dockerfile snippet that copies the parent POM into the image before building `auth_service`, or
- Modify your CI pipeline to run the parent build first or use `-pl ... -am`.
