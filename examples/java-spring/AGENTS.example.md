# Example — filled sections for a Java / Spring Boot project

> Copy the relevant blocks into your root `AGENTS.md`. Values are illustrative.

## 2. Commands

```bash
./mvnw verify                                   # build + all tests
./mvnw test -Dtest=OrderServiceTest             # single test class
./mvnw test -Dtest="*ArchitectureTest"          # ArchUnit rules only
./mvnw spring-boot:run -Dspring-boot.run.profiles=local   # fake adapters
```

## 3. Stack

- Java 21, Spring Boot 3.x, Maven
- JUnit 5, Mockito, AssertJ, `@DataJpaTest` with Testcontainers (PostgreSQL)
- ArchUnit, PlantUML

## 4. Repository Map

| Path | Content |
|---|---|
| `com.example.app.entity` | Legacy technical package — no new classes |
| `com.example.app.<module>.domain` | Business modules — target style |
| `com.example.app.<module>.adapter` | Adapters to external systems |

## 5. Architectural Invariants

1. Rich domain model: JPA entities encapsulate business invariants (ADR-002).
2. `reporting` is read-only: it never depends on `*.application.command` or outbound sending ports (ADR-001).
3. External providers are reached only through ports in `*.domain.port` and adapters in `*.adapter` (ADR-003).

## Matching ArchUnit rule (example)

```java
@AnalyzeClasses(packages = "com.example.app")
class ReportingArchitectureTest {

    @ArchTest
    static final ArchRule reporting_is_read_only =
        noClasses().that().resideInAPackage("..reporting..")
            .should().dependOnClassesThat()
            .resideInAnyPackage("..application.command..", "..domain.port.outbound..")
            .because("ADR-001: reporting observes, it never triggers business actions");
    // Does NOT verify: runtime calls through reflection, events, or HTTP between services.
}
```
