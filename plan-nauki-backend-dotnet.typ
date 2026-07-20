#set document(
  title: "Plan nauki Backend .NET/C#",
  author: "NaukaBackend",
)
#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2.2cm),
  numbering: "1",
)
#set text(
  font: "Segoe UI",
  size: 10.5pt,
  lang: "pl",
)
#set heading(numbering: "1.1")
#set par(justify: true, leading: 0.65em)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(0.5em)
  text(size: 18pt, weight: "bold", fill: rgb("#1a365d"))[#it.body]
  v(0.8em)
}
#show heading.where(level: 2): it => {
  v(0.8em)
  text(size: 13pt, weight: "bold", fill: rgb("#2c5282"))[#it.body]
  v(0.4em)
}
#show heading.where(level: 3): it => {
  v(0.5em)
  text(size: 11pt, weight: "bold")[#it.body]
  v(0.2em)
}

#let code-block(body) = block(
  fill: rgb("#f5f5f5"),
  inset: 10pt,
  radius: 3pt,
  width: 100%,
)[
  #set text(font: "Consolas", size: 9pt)
  #raw(block: true, lang: "text", body)
]

#align(center)[
  #text(size: 22pt, weight: "bold", fill: rgb("#1a365d"))[
    Plan nauki Backend .NET/C\#
  ]
  #v(0.3em)
  #text(size: 13pt, fill: gray)[
    Od zera do pracy w Polsce — 2026
  ]
  #v(0.5em)
  #text(size: 10pt, fill: gray)[
    Studia magisterskie ✓ · Doświadczenie: start od zera
  ]
]

#v(1em)

= Wprowadzenie

Ten dokument to kompletny plan nauki backendu w technologii .NET/C\#, przygotowany na podstawie analizy aktualnych ofert pracy w Polsce (Just Join IT, No Fluff Jobs, The Protocol, Bulldogjob — 2025/2026).

*Cel:* osiągnąć poziom junior .NET Backend Developer i zacząć aplikować na stanowiska w Polsce.

= Rynek pracy w Polsce (2025–2026)

== Dobre wiadomości

- *.NET/C\#* to jeden z najczęstszych stacków w polskich firmach (korporacje, banki, ERP, fintech, software house'y).
- *Studia magisterskie* spełniają wymóg formalny w większości ofert junior.
- Wiele firm *nie wymaga komercyjnego doświadczenia* — wystarczą projekty własne, staż lub praca dyplomowa.
- Rynek juniorów jest trudniejszy niż 3–4 lata temu, ale *backend .NET nadal ma stabilny popyt*.

== Widełki wynagrodzeń (junior .NET, Polska 2026)

#table(
  columns: (1fr, 1fr),
  inset: 8pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Forma zatrudnienia*], [*Widełki*],
  [UoP (brutto)], [7 000 – 11 000 zł],
  [B2B (netto)], [8 000 – 13 000 zł],
)

#v(0.3em)
#text(size: 9pt, fill: gray)[
  Źródła: The Protocol, Freenance, raporty Just Join IT / No Fluff Jobs (2026).
]

= Wymagania z ofert pracy

Na podstawie ofert m.in. Reply, Ideo, Airbus/Skywise, DTiQ, ERKADO.

== Must-have (wymagane)

#table(
  columns: (1.2fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Umiejętność*], [*Co konkretnie*],
  [C\#], [Składnia, typy, kolekcje, wyjątki, async/await],
  [OOP], [Klasy, dziedziczenie, polimorfizm, enkapsulacja, interfejsy],
  [ASP.NET Core], [Web API, routing, middleware, dependency injection],
  [Bazy danych], [SQL (SELECT, JOIN, INSERT, UPDATE), MS SQL lub PostgreSQL],
  [Entity Framework Core], [Code First, migracje, relacje 1:N, N:N],
  [REST API], [GET/POST/PUT/DELETE, statusy HTTP, JSON],
  [Git], [commit, branch, merge, pull request na GitHubie],
  [Angielski], [Min. czytanie dokumentacji (często B2 w zespołach międzynarodowych)],
)

== Mile widziane (przewaga na rynku)

- Testy jednostkowe (xUnit, NUnit)
- Docker (Dockerfile, docker-compose)
- Azure lub AWS (deploy API, App Service, baza w chmurze)
- CI/CD (GitHub Actions)
- Scrum/Agile, Jira
- Podstawy HTML/CSS/JS
- Wzorce: Repository, Dependency Injection, podstawy SOLID

== Czego NIE wymagają na start

- Mikroserwisy, Kafka, Kubernetes (to poziom mid/senior)
- Zaawansowana architektura (Clean Architecture — nice to have)
- Certyfikaty Microsoft (pomagają, ale portfolio ważniejsze)

= Realistyczny horyzont czasowy

#table(
  columns: (1.2fr, 1fr),
  inset: 8pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Tempo nauki*], [*Czas do aplikowania*],
  [1–2 h/dzień], [12–18 miesięcy],
  [2–3 h/dzień], [8–12 miesięcy],
  [4–6 h/dzień (intensywnie)], [6–9 miesięcy],
)

Potrzebujesz ok. *400–600 godzin* praktycznej nauki + 2–3 solidne projekty w portfolio.

= Plan nauki — 10 miesięcy

== FAZA 0: Setup (tydzień 1)

*Cel:* Działające środowisko.

+ Zainstaluj:
  - .NET SDK (najnowsza LTS) — dotnet.microsoft.com/download
  - Visual Studio Community lub VS Code + C\# Dev Kit
  - Git — git-scm.com
  - SQL Server Express + SSMS *lub* PostgreSQL + pgAdmin
  - Postman (testowanie API)
+ Załóż konto na GitHub
+ Utwórz repo `NaukaBackend` i commituj codziennie

== FAZA 1: Podstawy C\# (tygodnie 2–6, ~60 h)

*Cel:* Pisać proste programy konsolowe.

*Tematy:* zmienne, typy, operatory, warunki, pętle, tablice, List, Dictionary, metody, wyjątki, podstawy async/await.

*Ćwiczenia:*
- Kalkulator konsolowy
- Lista zadań (To-Do) w konsoli
- Gra „zgadywanka"
- Konwerter walut

*Materiały:*
- Microsoft Learn — C\# (learn.microsoft.com/pl-pl/dotnet/csharp/)
- YouTube: IAmTimCorey (C\# Basics)
- Książka: „C\# 12 i .NET 8" — W. Price (opcjonalnie)

*Kryterium przejścia:* Samodzielnie napiszesz program konsolowy z klasami, listami i obsługą błędów.

== FAZA 2: Programowanie obiektowe (tygodnie 7–10, ~40 h)

*Cel:* Myśleć w klasach i obiektach.

*Tematy:* klasy, obiekty, konstruktory, dziedziczenie, polimorfizm, interfejsy, enkapsulacja, static, record, podstawy SOLID.

*Projekt:* System biblioteczny — książki, czytelnicy, wypożyczenia (klasy Book, Reader, Loan, interfejs ILoanable).

== FAZA 3: Bazy danych i SQL (tygodnie 11–14, ~40 h)

*Cel:* Projektować tabele i pisać zapytania.

*Tematy:* tabele, klucze główne/obce, SELECT/WHERE/JOIN/GROUP BY, INSERT/UPDATE/DELETE, normalizacja, indeksy.

*Ćwiczenia:* Baza sklepu (Products, Categories, Orders, OrderItems) + zapytania analityczne.

*Materiały:* SQLBolt (sqlbolt.com), W3Schools SQL, kurs SQL na YouTube po polsku.

== FAZA 4: ASP.NET Core Web API (tygodnie 15–22, ~80 h)

*Cel:* Budować REST API — serce pracy backendowca.

*Tematy:* architektura REST, kontrolery, routing, modele/DTO, walidacja, Dependency Injection, middleware, Swagger/OpenAPI, podstawy JWT.

*Projekt \#1 — Task Manager API:*

#code-block("GET    /api/tasks
GET    /api/tasks/{id}
POST   /api/tasks
PUT    /api/tasks/{id}
DELETE /api/tasks/{id}
GET    /api/tasks?status=done&priority=high")

*Materiały:* Microsoft Learn — ASP.NET Core, YouTube: Les Jackson „Build REST API ASP.NET Core".

== FAZA 5: Entity Framework Core (tygodnie 23–28, ~50 h)

*Cel:* Łączyć C\# z bazą danych profesjonalnie.

*Tematy:* Code First, DbContext, DbSet, migracje, relacje 1:1/1:N/N:N, LINQ to Entities, eager/lazy loading, wzorzec Repository.

*Projekt \#2 — E-Commerce API:*
- Encje: Product, Category, Customer, Order, OrderItem
- CRUD produktów i kategorii, składanie zamówień
- Filtrowanie, paginacja, sortowanie

== FAZA 6: Git, testy, dobre praktyki (tygodnie 29–32, ~40 h)

*Cel:* Pracować jak w prawdziwym zespole.

*Git:* init, add, commit, push, pull, branche, merge, Pull Request, .gitignore.

*Testy:* xUnit/NUnit, Arrange-Act-Assert, mockowanie (Moq), testowanie serwisów i kontrolerów.

*Dobre praktyki:* struktura folderów (Controllers/, Services/, Models/, Data/), logowanie (ILogger/Serilog), global exception handler.

*Zadanie:* Dodaj min. 10 testów jednostkowych do Projektu \#2.

== FAZA 7: Projekt flagowy + portfolio (tygodnie 33–40, ~80 h)

*Cel:* Jedno solidne portfolio do pokazania rekruterowi.

*Projekt \#3 — System rezerwacji (książek, sal, restauracji):*

#table(
  columns: (0.3fr, 2fr),
  inset: 6pt,
  stroke: none,
  [✅], [Rejestracja i logowanie użytkowników (JWT)],
  [✅], [CRUD zasobów (np. pokoje, książki)],
  [✅], [System rezerwacji z walidacją dostępności],
  [✅], [Role: Admin, User],
  [✅], [Paginacja, filtrowanie, sortowanie],
  [✅], [Testy jednostkowe (min. 15)],
  [✅], [Docker (docker-compose: API + baza)],
  [✅], [README z diagramem architektury],
  [✅], [Swagger z opisami endpointów],
)

*Struktura repo na GitHubie:*

#code-block("NaukaBackend/
├── TaskManagerAPI/       (projekt 1)
├── ECommerceAPI/         (projekt 2)
├── BookingSystemAPI/     (projekt 3 — flagowy)
└── README.md")

== FAZA 8: DevOps lite + chmura (tygodnie 41–44, ~30 h)

*Cel:* Wyróżnić się na rynku juniorów.

*Tematy:* Docker (Dockerfile, docker-compose), GitHub Actions (build + test), Azure App Service + Azure SQL lub AWS Free Tier.

*Zadanie:* Wdróż Projekt \#3 na Azure/AWS i dodaj badge w README.

== FAZA 9: Przygotowanie do rekrutacji (tygodnie 45–48, ~30 h)

*Cel:* Dostać się na rozmowę i ją przejść.

*Szablon CV (1 strona):*

#block(
  fill: rgb("#f5f5f5"),
  inset: 10pt,
  radius: 3pt,
  width: 100%,
)[
  #set text(font: "Consolas", size: 9pt)
  #raw(block: true, lang: "text", "[Imię Nazwisko]
Junior .NET Backend Developer

EDUKACJA:
Magister [kierunek], [uczelnia], [rok]

UMIEJĘTNOŚCI:
C#, ASP.NET Core, Entity Framework Core, SQL Server,
REST API, Git, xUnit, Docker, Azure (podstawy)

PROJEKTY:
1. Booking System API — ASP.NET Core, EF Core, JWT, Docker
   GitHub: github.com/...
2. E-Commerce API — ...
3. Task Manager API — ...

JĘZYKI: Polski (native), Angielski (B1/B2)")
]

*Przygotowanie do rozmów:*
- Pytania: class vs struct, DI, migracje EF, metody HTTP, REST
- Live coding: odwrócenie stringa, FizzBuzz, proste LINQ
- Opowiadanie o projektach (2 minuty per projekt)

*Gdzie szukać pracy:*
- justjoin.it — filtr: junior, .NET, backend
- nofluffjobs.com
- bulldogjob.pl
- pracuj.pl
- theprotocol.it
- LinkedIn (Open to Work)
- Grupy FB: „Praca w IT", „IT Jobs Poland"

*Strategia:* 5–10 aplikacji tygodniowo. Priorytet: oferty z „projekty własne/staż". Rozważ staże (Reply, EPAM, Sii, Comarch).

= Tygodniowy harmonogram (2 h/dzień)

#table(
  columns: (0.8fr, 2fr, 0.6fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Dzień*], [*Aktywność*], [*Czas*],
  [Poniedziałek], [Teoria (kurs/wideo) + kodowanie ćwiczeń], [2 h],
  [Wtorek], [Kodowanie projektu], [2 h],
  [Środa], [Teoria + notatki + SQL], [2 h],
  [Czwartek], [Kodowanie projektu], [2 h],
  [Piątek], [Kodowanie projektu + Git commit + README], [2 h],
  [Sobota], [Projekt / powtórka], [2–3 h],
  [Niedziela], [Wolne lub lekka powtórka], [0–1 h],
)

*Zasada:* 70% czasu = pisanie kodu, 30% = teoria/wideo.

= Darmowe zasoby — zestaw startowy

#table(
  columns: (1fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Temat*], [*Zasób*],
  [C\# od zera], [Microsoft Learn — ścieżka C\#],
  [ASP.NET Core], [Microsoft Learn — ASP.NET],
  [EF Core], [Microsoft Learn — EF Core First App],
  [SQL], [SQLBolt (sqlbolt.com)],
  [Git], [GitHub Skills (skills.github.com)],
  [YouTube EN], [IAmTimCorey, Les Jackson, Raw Coding],
  [YouTube PL], [Samuraj Programowania, DevMentorPL],
  [Algorytmy], [LeetCode — łatwe zadania (opcjonalnie)],
  [Społeczność], [r/dotnet, Discord .NET],
)

= Twoje przewagi i słabe strony

#table(
  columns: (1fr, 1fr),
  inset: 8pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Masz*], [*Brakuje*],
  [Magister (wymóg formalny ✓)], [Praktycznego kodu],
  [Motywacja i czas na naukę], [Portfolio na GitHubie],
  [Polski język (rynek lokalny)], [Doświadczenia komercyjnego],
)

*Jak to obejść:* 2–3 dobre projekty na GitHubie z README (PL + EN) zastępują „0 lat doświadczenia" u wielu pracodawców. Rekruter patrzy na kod, nie tylko na dyplom.

= Mapa drogi — podsumowanie

#table(
  columns: (1fr, 2fr),
  inset: 8pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Okres*], [*Co robisz*],
  [Miesiąc 1–2], [C\# podstawy + OOP],
  [Miesiąc 3], [SQL + bazy danych],
  [Miesiąc 4–5], [ASP.NET Core Web API],
  [Miesiąc 6], [Entity Framework Core],
  [Miesiąc 7], [Git + testy + Projekt 1 i 2],
  [Miesiąc 8–9], [Projekt flagowy (nr 3)],
  [Miesiąc 9–10], [Docker + Azure + CV + aplikowanie],
)

= Pierwsze 3 kroki — zrób DZIŚ

+ *Zainstaluj .NET SDK* i utwórz pierwszy projekt:

#code-block("dotnet new console -n HelloWorld
cd HelloWorld
dotnet run")

+ *Załóż GitHub* i repo `NaukaBackend`
+ *Zacznij ścieżkę* Microsoft Learn — C\# Part 1 (moduł 1 dziś)

#v(1.5em)
#line(length: 100%, stroke: 0.5pt + gray)
#v(0.5em)
#align(center)[
  #text(size: 9pt, fill: gray)[
    Dokument wygenerowany: NaukaBackend · Plan nauki Backend .NET/C\# · 2026
  ]
]
