# Spring Boot Backend Dev - Checklist

Tick off each item only when you have BUILT it, not just watched it.
How to mark: change `[ ]` to `[x]`

---

## 1. Setup & Project Structure

- [x] Create project with Spring Initializr (start.spring.io)
- [ ] Understand Group / Artifact / Package name
- [ ] Understand `pom.xml` - dependencies, plugins
- [x] Understand Maven wrapper `./mvnw` / `mvnw.cmd`
- [x] Run app with `mvnw spring-boot:run` and from IDE
- [ ] Understand `mvnw clean spring-boot:run` vs incremental build (`Nothing to compile`)
- [ ] Understand `application.properties` - port, config
- [ ] Understand base package scanning rule
- [x] Create clean package structure: `controllers/`, `services/`, `repositories/`, `models/`, `config/`
- [ ] Understand `src/main/java` vs `src/main/resources` vs `src/test/java`

## 2. Java Basics For Spring

- [x] Class, object, constructor
- [ ] `public` vs `private` vs package-private
- [ ] Getters / Setters - and why `getId()` not `getID()`
- [x] `this.name = name` in constructor
- [x] Packages and imports
- [x] Same package = no import, different package = must import
- [x] `List`, `ArrayList`, `Map`, `HashMap` - and `List.of()`, `Map.of()`
- [ ] Records - `public record UserResponse(String name, int id) {}`
- [x] `toString()` - why `System.out.println(obj)` prints address without it
- [ ] `static` vs instance methods / fields
- [ ] Enums - `enum OrderStatus { PENDING, CONFIRMED }`
- [ ] Optional - `Optional<User>`, `orElseThrow()`
- [ ] Streams - `map()`, `filter()`, `collect()`
- [ ] Exception handling - `try/catch`, `throw new`

## 3. First REST API

- [x] `@RestController` vs `@Controller`
- [x] `@GetMapping` - return JSON
- [x] Return `String`, `Map`, Object, `List<Object>`
- [ ] Understand Jackson auto-converts Java object -> JSON
- [ ] Understand getters are required for JSON (or use Records)
- [x] `@PostMapping` + `@RequestBody` - receive JSON
- [ ] `@PutMapping` - update
- [ ] `@PatchMapping` - partial update
- [ ] `@DeleteMapping` - delete
- [ ] `@PathVariable` - `/users/{id}`
- [ ] `@RequestParam` - `/users?name=Kuda` and `/users?page=0&size=20`
- [ ] `@RequestHeader` - read `Authorization` header
- [ ] Return correct HTTP status - `200`, `201`, `400`, `404`
- [ ] Use `ResponseEntity<T>` to control status + headers

## 4. DTOs, Validation & Error Handling

- [ ] Request DTO vs Response DTO vs Entity - why you separate them
- [ ] Create `CreateUserRequest`, `UserResponse` with Records
- [ ] Never return JPA Entity directly as JSON
- [ ] Validation: `@Valid`, `@NotBlank`, `@NotNull`, `@Email`, `@Min`, `@Max`, `@Size`
- [ ] Custom validation messages
- [ ] Global exception handling with `@ControllerAdvice` / `@RestControllerAdvice`
- [ ] Custom exceptions: `NotFoundException`, `BadRequestException`
- [ ] Standard API response wrapper - `ApiResponse<T>(success, message, data)`
- [ ] Understand `AuthenticationEntryPoint` (`401` / `ERR_AUTH`) vs `AccessDeniedHandler` (`403`)
- [ ] Handle 404, 400, 500 with clean JSON, not Whitelabel Error Page

## 5. Layered Architecture

- [ ] Controller stays thin - no business logic, no SQL
- [ ] Service layer - business logic lives here
- [ ] Repository interface
- [ ] Repository implementation
- [ ] Dependency Injection with `@Service`, `@Repository`, `@Component`
- [ ] Constructor injection (preferred) vs field injection with `@Autowired`
- [ ] `@Configuration` + `@Bean`
- [ ] Understand Spring Bean lifecycle
- [ ] Understand Singleton scope

## 6. Database & JPA

- [ ] Configure datasource in `application.properties`
- [ ] `@Entity`, `@Table`, `@Id`, `@GeneratedValue`
- [ ] `@Column`, `nullable`, `unique`, `length`
- [ ] `JpaRepository<T, ID>` - `findAll()`, `findById()`, `save()`, `deleteById()`
- [ ] Custom query methods - `findByEmail()`, `findByName()`
- [ ] `@Query` - JPQL / native SQL
- [ ] Relationships: `@OneToMany`, `@ManyToOne`, `@ManyToMany`, `@OneToOne`
- [ ] `@JoinColumn`, `mappedBy`, `cascade`, `fetch = FetchType.LAZY`
- [ ] Fix infinite JSON loop - `@JsonIgnore`, DTOs
- [ ] Pagination - `Pageable`, `Page<T>`, `PageRequest.of(page, size)`
- [ ] Sorting - `Sort.by("name")`
- [ ] `@Transactional` - when and why
- [ ] Database migrations - Flyway / Liquibase (validate & migrate on startup)
- [ ] `spring.jpa.hibernate.ddl-auto` - `validate`, `update`, `create-drop`

## 7. Security & Auth

- [ ] Spring Security basics - filter chain & `SecurityContextHolder`
- [ ] `SecurityConfig` with `@EnableWebSecurity`
- [ ] Public vs protected endpoints (`requestMatchers(...).permitAll()` vs `anyRequest().authenticated()`)
- [ ] Password hashing with `BCryptPasswordEncoder` - never store plain passwords
- [ ] `UserDetailsService` - load user for Spring Security
- [ ] JWT - create token on login, validate on every request
- [ ] `JwtFilter` (`OncePerRequestFilter`) - check `Authorization: Bearer <token>` and pass through when missing
- [ ] Roles - `USER`, `ADMIN`
- [ ] `@PreAuthorize("hasRole('ADMIN')")` / method security
- [ ] CORS - `CorsConfig` for frontend / mobile app
- [ ] Refresh tokens
- [ ] Logout / token invalidation

## 8. Testing

- [ ] Unit test with JUnit 5 - `@Test`
- [ ] Test service layer with Mockito - `@Mock`, `@InjectMocks`
- [ ] Test controller with MockMvc - `@WebMvcTest`
- [ ] Test repository with `@DataJpaTest`
- [ ] Integration test with `@SpringBootTest`
- [ ] Testcontainers for real DB tests (advanced)

## 9. Production Skills

- [ ] Profiles - `application-dev.properties`, `application-prod.properties` (`spring.profiles.active`)
- [ ] Environment variables for secrets - never commit secrets
- [ ] Logging - `log.info()`, log levels, `logging.level.*`, MDC (`requestId` / `userId`)
- [ ] Actuator - `/actuator/health`, `/actuator/info`
- [ ] Swagger / OpenAPI (`/swagger-ui.html`, `/v3/api-docs`) - document & test endpoints
- [ ] Caching - `@Cacheable`, `@CacheEvict`
- [ ] Async - `@Async`, `@EnableAsync`
- [ ] Scheduled tasks - `@Scheduled`
- [ ] File upload - `MultipartFile`
- [ ] Send email - `JavaMailSender`
- [ ] Rate limiting / Throttling
- [ ] Docker - `Dockerfile`, `docker-compose.yml` for app + DB (and Redis)
- [ ] Deploy - Railway / Render / VPS / AWS
- [ ] CI/CD - GitHub Actions - build + test on push

## 10. Git & Team Habits

- [ ] `.gitignore` - ignore `target/`, `.idea/`, `.env`
- [ ] Meaningful commit messages - `feat: add POST /users`
- [ ] Branching - `feature/users`, `fix/login-bug`
- [ ] Pull Request + code review
- [ ] Keep README up to date when adding endpoint / role / status

---

## Notes

- When `spring-boot:run` logs `Nothing to compile`, code/config edits were not recompiled—restart with `./mvnw clean spring-boot:run`.
- If a public test endpoint like `/test` returns `ERR_AUTH` while `/swagger-ui.html` works, check `SecurityFilterChain` `permitAll()` rules and make sure `OncePerRequestFilter` doesn't block unauthenticated requests before authorization rules run.
- Always fix Java syntax issues (missing semicolons, class visibility/imports) before re-running.