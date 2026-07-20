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
  #text(size: 13pt, fill: rgb("#c05621"))[
    Tryb intensywny — 6 h/dzień
  ]
  #v(0.3em)
  #text(size: 12pt, fill: gray)[
    Od zera do pracy w Polsce — cel: 4–6 miesięcy
  ]
  #v(0.5em)
  #text(size: 10pt, fill: gray)[
    Studia magisterskie ✓ · Doświadczenie: start od zera
  ]
]

#v(1em)

= Wprowadzenie

Ten dokument to *przyspieszony* plan nauki backendu w technologii .NET/C\#, przygotowany na podstawie analizy aktualnych ofert pracy w Polsce (Just Join IT, No Fluff Jobs, The Protocol, Bulldogjob — 2025/2026).

*Cel:* osiągnąć poziom junior .NET Backend Developer i znaleźć pracę lub staż w ciągu *4–6 miesięcy* przy nauce *6 godzin dziennie*.

*Kluczowa zasada:* mniej teorii, więcej kodu. Jeden dobry projekt na GitHubie jest wart więcej niż trzy słabe.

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

== Mile widziane (dodaj PO znalezieniu pracy)

- Docker, Azure, CI/CD — uczysz po pierwszym projekcie na GitHubie
- Testy jednostkowe (xUnit) — *wymagane w planie*, ale nie przed API
- Scrum/Agile, Jira — poznasz w pracy
- Frontend (React, Angular) — *nie ucz się teraz*

== Czego POMIŃ na start (oszczędzasz 3–4 tygodnie)

#table(
  columns: (1fr, 1.5fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Pomiń teraz*], [*Dlaczego*],
  [Docker, Azure, CI/CD], [Dodaj po pierwszym projekcie na GitHubie],
  [Clean Architecture, DDD], [Junior tego nie oczekuje],
  [Drugi/trzeci projekt przed aplikowaniem], [1 dobry > 3 słabe],
  [LeetCode hard], [Max 30 min/dzień na łatwe zadania],
  [Frontend (React, Angular)], [Rozprasza — skup się na backendzie],
  [Certyfikaty Microsoft], [Portfolio > certyfikat],
)

= Horyzont czasowy — tryb 6 h/dzień

#table(
  columns: (1fr, 1.2fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Etap*], [*Czas*], [*Co osiągasz*],
  [Miesiąc 1], [4 tygodnie], [C\#, OOP, SQL — solidne podstawy],
  [Miesiąc 2], [4 tygodnie], [ASP.NET Core Web API + EF Core + Projekt 1],
  [Miesiąc 3], [4 tygodnie], [Projekt flagowy + testy + *zacznij aplikować*],
  [Miesiąc 4], [4 tygodnie], [Portfolio + masowe aplikowanie + rozmowy],
  [Miesiąc 5+], [—], [Staż / praca / poprawki portfolio],
)

#v(0.5em)

*Realistyczne oczekiwania przy 6 h/dzień:*

#table(
  columns: (1.2fr, 1fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Scenariusz*], [*Kiedy*],
  [Optymistyczny], [Staż / junior za 4–5 miesięcy],
  [Realistyczny], [Pierwsza praca za 5–7 miesięcy],
  [Pesymistyczny], [8–10 miesięcy (trudny rynek juniorów)],
)

Potrzebujesz ok. *400–600 godzin* praktyki. Przy 6 h/dzień × 6 dni = *36 h/tygodniowo* → ok. *11–17 tygodni* czystej nauki.

= Podział czasu — 6 h dziennie

#table(
  columns: (0.6fr, 2fr),
  inset: 8pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Godziny*], [*Aktywność*],
  [4 h], [Pisanie kodu (projekty, ćwiczenia)],
  [1 h], [Teoria (wideo, Microsoft Learn, dokumentacja)],
  [1 h], [Angielski / przygotowanie do rozmów / aplikowanie (od mies. 3)],
)

*Zasada:* 70% kod, 20% teoria, 10% rekrutacja — od razu, nie na końcu.

= Plan nauki — 4 miesiące (intensywny)

== FAZA 0: Setup — UKOŃCZONA ✓

*Cel:* Działające środowisko.

#table(
  columns: (0.3fr, 1.5fr, 1fr),
  inset: 6pt,
  stroke: 0.5pt + gray,
  [✅], [.NET SDK 8 (LTS)], [8.0.423],
  [✅], [Git], [2.52.0],
  [✅], [VS Code / Cursor], [zainstalowany],
  [✅], [PostgreSQL 17 + pgAdmin 4], [działa],
  [✅], [Postman], [12.20],
  [✅], [GitHub CLI (gh)], [wymaga logowania],
  [⬜], [Konto GitHub + repo zdalne], [gh auth login],
  [⬜], [Rozszerzenie C\# w Cursor], [Extensions → C\# Dev Kit],
)

== FAZA 1: Fundamenty — Miesiąc 1 (tygodnie 1–4, ~144 h)

*Cel:* C\#, OOP i SQL — wszystko w jednym miesiącu.

=== Tydzień 1–2: C\# podstawy (~72 h)

*Tematy:* zmienne, typy, operatory, warunki, pętle, tablice, List, Dictionary, metody, wyjątki, podstawy async/await.

*Ćwiczenia (każde = osobny program konsolowy):*
- Kalkulator
- Lista zadań (To-Do)
- Gra „zgadywanka"
- Konwerter walut
- 10+ małych programów z Microsoft Learn

*Materiały:* Microsoft Learn — C\#, YouTube: IAmTimCorey (C\# Basics)

=== Tydzień 3: OOP (~36 h)

*Tematy:* klasy, obiekty, konstruktory, dziedziczenie, polimorfizm, interfejsy, enkapsulacja, static, record.

*Projekt:* System biblioteczny — klasy Book, Reader, Loan, interfejs ILoanable.

=== Tydzień 4: SQL (~36 h)

*Tematy:* tabele, klucze, SELECT/WHERE/JOIN/GROUP BY, INSERT/UPDATE/DELETE, normalizacja.

*Ćwiczenia:* Baza sklepu (Products, Categories, Orders, OrderItems) w pgAdmin + SQLBolt (lekcje 1–12).

*Kryterium przejścia:* Piszesz klasy w C\#, projektujesz tabele i piszesz zapytania SQL z JOIN.

== FAZA 2: Web API — Miesiąc 2 (tygodnie 5–8, ~144 h)

*Cel:* Działające REST API na GitHubie z README.

=== Tydzień 5–6: ASP.NET Core Web API (~72 h)

*Tematy:* REST, kontrolery, routing, modele/DTO, walidacja, Dependency Injection, middleware, Swagger.

*Projekt 1 — Task Manager API:*

#code-block("GET    /api/tasks
GET    /api/tasks/{id}
POST   /api/tasks
PUT    /api/tasks/{id}
DELETE /api/tasks/{id}
GET    /api/tasks?status=done&priority=high")

=== Tydzień 7–8: Entity Framework Core (~72 h)

*Tematy:* Code First, DbContext, DbSet, migracje, relacje, LINQ to Entities.

*Rozbudowa Task Manager API:*
- Podłączenie PostgreSQL przez EF Core
- Migracje bazy danych
- Filtrowanie, paginacja, sortowanie
- README na GitHubie (PL + EN)

*Materiały:* Microsoft Learn — ASP.NET Core + EF Core, YouTube: Les Jackson.

*Kryterium przejścia:* Działające API z bazą danych, Swagger, README na GitHubie.

== FAZA 3: Projekt flagowy — Miesiąc 3 (tygodnie 9–12, ~144 h)

*Cel:* Jeden projekt, który pokażesz rekruterowi. *Zacznij aplikować od tygodnia 12.*

*Projekt flagowy — Booking System API (rezerwacja książek/sal/restauracji):*

#table(
  columns: (0.3fr, 2fr),
  inset: 6pt,
  stroke: none,
  [✅], [JWT — rejestracja i logowanie użytkowników],
  [✅], [CRUD zasobów (np. pokoje, książki)],
  [✅], [System rezerwacji z walidacją dostępności],
  [✅], [Role: Admin / User],
  [✅], [EF Core + PostgreSQL],
  [✅], [Paginacja, filtrowanie, sortowanie],
  [✅], [10–15 testów jednostkowych (xUnit)],
  [✅], [Swagger z opisami endpointów],
  [✅], [README z instrukcją uruchomienia],
)

#table(
  columns: (0.6fr, 2fr),
  inset: 6pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Tydzień*], [*Cel*],
  [9], [Modele, baza, podstawowe endpointy CRUD],
  [10], [Autoryzacja JWT, role Admin/User],
  [11], [Testy jednostkowe, obsługa błędów, paginacja],
  [12], [README, porządek w kodzie, *zacznij aplikować* (5–10 ofert/tydz.)],
)

*Struktura repo:*

#code-block("NaukaBackend/
├── HelloWorld/           (Faza 0)
├── TaskManagerAPI/       (Projekt 1)
├── BookingSystemAPI/     (Projekt flagowy)
└── README.md")

== FAZA 4: Rekrutacja — Miesiąc 4 (tygodnie 13–16, ~144 h)

*Cel:* Znaleźć pracę lub staż.

#table(
  columns: (0.6fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Godziny/dzień*], [*Aktywność*],
  [3 h], [Dopracowanie portfolio, poprawki po feedbacku],
  [2 h], [Aplikowanie — CV, listy, LinkedIn, 5–10 ofert/tydz.],
  [1 h], [Przygotowanie do rozmów (pytania, live coding)],
)

=== Strategia szybkiej pracy

+ *Aplikuj wcześnie* — po 2 miesiącach (Task Manager API) na staże i programy juniorskie
+ *LinkedIn od dnia 1* — Open to Work, link do GitHub, posty o postępach
+ *Staż > czekanie na idealny etat* — 6 mies. stażu = „6 mies. doświadczenia" w CV
+ *Priorytet ofert:* „projekty własne mile widziane", programy juniorskie (EPAM, Sii, Comarch, Reply)
+ *Angielski 30 min/dzień* — czytanie dokumentacji Microsoft po angielsku

=== Szablon CV (1 strona — projekty na górze!)

#block(
  fill: rgb("#f5f5f5"),
  inset: 10pt,
  radius: 3pt,
  width: 100%,
)[
  #set text(font: "Consolas", size: 9pt)
  #raw(block: true, lang: "text", "[Imię Nazwisko]
Junior .NET Backend Developer

PROJEKTY:
1. Booking System API — ASP.NET Core, EF Core, JWT, PostgreSQL
   GitHub: github.com/...
2. Task Manager API — ASP.NET Core, EF Core, REST
   GitHub: github.com/...

UMIEJĘTNOŚCI:
C#, ASP.NET Core, Entity Framework Core, PostgreSQL, SQL,
REST API, Git, xUnit

EDUKACJA:
Magister [kierunek], [uczelnia], [rok]

JĘZYKI: Polski (native), Angielski (B1/B2)")
]

=== Przygotowanie do rozmów

- Pytania: class vs struct, DI, migracje EF, metody HTTP, REST
- Live coding: odwrócenie stringa, FizzBuzz, proste LINQ
- Opowiadanie o projektach (2 minuty per projekt)

=== Gdzie szukać pracy

- justjoin.it — filtr: junior, .NET, backend
- nofluffjobs.com · bulldogjob.pl · pracuj.pl · theprotocol.it
- LinkedIn (Open to Work) · Grupy FB: „Praca w IT", „IT Jobs Poland"
- Programy juniorskie: EPAM, Sii, Comarch, Reply, Capgemini

= Tygodniowy harmonogram — 6 h/dzień

#table(
  columns: (0.8fr, 2fr, 0.6fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Dzień*], [*Aktywność*], [*Czas*],
  [Pon–Pt], [2 h teoria + 4 h kodowanie (projekt/ćwiczenia)], [6 h],
  [Sobota], [6 h — większy projekt lub dokończenie tygodnia], [6 h],
  [Niedziela], [Wolne (max 2 h lekkiej powtórki)], [0–2 h],
)

*Przykładowy dzień roboczy:*

#code-block("08:00–10:00  Teoria + notatki (Microsoft Learn / wideo)
10:00–12:00  Kodowanie projektu
12:00–13:00  Przerwa
13:00–15:00  Kodowanie projektu
15:00–16:00  Git commit, README, powtórka")

#v(0.3em)
#text(size: 9.5pt, fill: rgb("#c05621"))[
  *Uwaga:* 6 h × 6 dni = OK przez 3–4 miesiące. Niedziela wolna — wypalenie po 6–8 tygodniach bez przerwy to realne ryzyko.
]

= Plan na pierwsze 7 dni

#table(
  columns: (0.5fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Dzień*], [*Zadanie (6 h)*],
  [1], [Microsoft Learn C\# moduły 1–3 + 10 małych programów konsolowych],
  [2], [C\# moduły 4–6 + kalkulator, lista To-Do],
  [3], [OOP: klasy, dziedziczenie + mini system biblioteczny],
  [4], [SQL na SQLBolt (lekcje 1–8) + ćwiczenia w pgAdmin],
  [5], [SQL dalej + baza sklepu (tabele, JOINy)],
  [6], [Powtórka C\# + SQL, poprawki projektów, Git commit],
  [7], [Wolne lub max 2 h powtórki],
)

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
  [Algorytmy], [LeetCode — łatwe zadania, max 30 min/dzień],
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
  [6 h/dzień — intensywna nauka], [Portfolio na GitHubie],
  [Polski język (rynek lokalny)], [Doświadczenia komercyjnego],
  [Środowisko zainstalowane (Faza 0 ✓)], [Konta GitHub + repo zdalne],
)

*Jak to obejść:* 1–2 dobre projekty na GitHubie z README (PL + EN) + wczesne aplikowanie na staże zastępują „0 lat doświadczenia".

= Mapa drogi — podsumowanie

#table(
  columns: (1fr, 2fr),
  inset: 8pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Okres*], [*Co robisz*],
  [Miesiąc 1], [C\# + OOP + SQL (fundamenty)],
  [Miesiąc 2], [ASP.NET Core Web API + EF Core + Projekt 1],
  [Miesiąc 3], [Projekt flagowy + testy + *aplikowanie*],
  [Miesiąc 4], [Rekrutacja na pełnych obrotach + rozmowy],
  [Miesiąc 5+], [Staż / praca / Docker/Azure jeśli czas],
)

= Następne kroki — TERAZ

+ *Dokończ Fazę 0:* `gh auth login` → utwórz repo na GitHubie → zainstaluj C\# Dev Kit w Cursor
+ *Dzień 1 (dziś):* Microsoft Learn C\# moduły 1–3 + 10 małych programów w folderze `cwiczenia/`
+ *Commituj codziennie* — nawet małe zmiany budują nawyk i historię dla rekrutera

#code-block("cd NaukaBackend
dotnet new console -n Cwiczenie01 -o cwiczenia/Cwiczenie01
cd cwiczenia/Cwiczenie01
dotnet run")

#v(1.5em)
#line(length: 100%, stroke: 0.5pt + gray)
#v(0.5em)
#align(center)[
  #text(size: 9pt, fill: gray)[
    NaukaBackend · Plan intensywny 6 h/dzień · Backend .NET/C\# · 2026
  ]
]
