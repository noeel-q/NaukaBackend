#set document(
  title: "Notatki C# — NaukaBackend",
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
#set heading(numbering: none)
#set par(justify: true, leading: 0.65em)

#let cmd(body) = block(
  fill: rgb("#f5f5f5"),
  inset: 10pt,
  radius: 3pt,
  width: 100%,
)[
  #set text(font: "Consolas", size: 9pt)
  #raw(block: true, lang: "text", body)
]

#let tip(body) = block(
  fill: rgb("#ebf8ff"),
  inset: 10pt,
  radius: 3pt,
  width: 100%,
  stroke: 0.5pt + rgb("#3182ce"),
)[
  #set text(size: 10pt)
  *💡 Wskazówka:* #body
]

#let warn(body) = block(
  fill: rgb("#fffaf0"),
  inset: 10pt,
  radius: 3pt,
  width: 100%,
  stroke: 0.5pt + rgb("#dd6b20"),
)[
  #set text(size: 10pt)
  *⚠️ Uwaga:* #body
]

#align(center)[
  #text(size: 20pt, weight: "bold", fill: rgb("#1a365d"))[
    Notatki C\# — NaukaBackend
  ]
  #v(0.3em)
  #text(size: 11pt, fill: gray)[
    Ściąga na bieżąco · aktualizowana w trakcie nauki
  ]
  #v(0.3em)
  #text(size: 9pt, fill: gray)[
    Ostatnia aktualizacja: 2026-07-20
  ]
]

#v(1em)

= 1. Środowisko — co masz zainstalowane

#table(
  columns: (1.5fr, 1fr, 0.8fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Narzędzie*], [*Wersja*], [*Status*],
  [.NET SDK 8 (LTS)], [8.0.423], [✅],
  [Git], [2.52.0], [✅],
  [Cursor / VS Code], [3.12+], [✅],
  [PostgreSQL 17], [17.10], [✅],
  [pgAdmin 4], [9.16], [✅],
  [Postman], [12.20], [✅],
  [GitHub CLI (gh)], [2.96.0], [✅ zainstalowany],
  [Rozszerzenie C\# w Cursor], [Anysphere], [⬜ do zainstalowania],
  [Repo GitHub (zdalne)], [—], [⬜ do utworzenia],
)

*Folder projektu:* c:\Users\demod\NaukaBackend

= 2. Cursor — rozszerzenie C\#

*Ctrl+Shift+X* → wyszukaj: *c\#*

#table(
  columns: (0.8fr, 1.2fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Instaluj*], [*Autor*], [*Dlaczego*],
  [✅ C\#], [Anysphere], [Oficjalne rozszerzenie C\# dla Cursor],
  [❌ C/C++], [Anysphere], [To C++, nie C\#],
  [❌ C\#], [muhammad-sammy], [Zamiennik — niepotrzebny],
)

Po instalacji: *File → Open Folder* → wybierz *NaukaBackend*.

= 3. GitHub — logowanie (gh auth login)

== Problem: „gh is not recognized"

GitHub CLI *jest zainstalowany* w `C:\Program Files\GitHub CLI\`, ale Cursor nie widzi go w PATH (uruchomiony przed instalacją).

*Rozwiązanie A — działa OD RAZU w tym terminalu:*

#cmd("$env:Path += \";C:\Program Files\GitHub CLI\"
gh auth login")

*Rozwiązanie B — skrypt w folderze projektu:*

#cmd("cd c:\Users\demod\NaukaBackend
.\gh.ps1 auth login")

*Rozwiązanie C — pełna ścieżka:*

#cmd("& \"C:\Program Files\GitHub CLI\gh.exe\" auth login")

*Rozwiązanie D — na stałe:* zamknij *całego Cursora* (File → Exit) i uruchom ponownie. PATH jest już dodany do systemu.

== Logowanie krok po kroku

#cmd("gh auth login")

Wybierz po kolei:

#table(
  columns: (0.4fr, 2fr),
  inset: 6pt,
  stroke: 0.5pt + gray,
  [1.], [GitHub.com],
  [2.], [HTTPS],
  [3.], [Login with a web browser],
  [4.], [Skopiuj kod z terminala → wklej w przeglądarce → Authorize],
)

Sprawdzenie:

#cmd("gh auth status")

= 4. Repozytorium Git — NaukaBackend

== Stan obecny

- Lokalne repo: *TAK* (git init już zrobione)
- Pierwszy commit: *TAK* (HelloWorld + plan nauki)
- GitHub (zdalne): *NIE* — trzeba utworzyć

== Utworzenie repo na GitHubie (jednorazowo)

#cmd("cd c:\Users\demod\NaukaBackend

git add .
git commit -m \"Aktualizacja planu i notatki\"

gh repo create NaukaBackend --public --source=. --remote=origin --push")

To tworzy publiczne repo na Twoim koncie GitHub i wgrywa kod.

== Alternatywa — bez gh (przez stronę www)

+ Wejdź na github.com → *New repository*
+ Nazwa: *NaukaBackend*, publiczne, *bez* README
+ W terminalu:

#cmd("git remote add origin https://github.com/TWOJ_LOGIN/NaukaBackend.git
git branch -M main
git push -u origin main")

(Zamień *TWOJ\_LOGIN* na swój nick GitHub.)

= 5. Git — codzienny workflow

*Commituj codziennie* — nawet małe zmiany. Rekruter patrzy na historię.

#cmd("cd c:\Users\demod\NaukaBackend

# 1. Zobacz co się zmieniło
git status

# 2. Dodaj pliki
git add .

# 3. Commit z opisem
git commit -m \"Dzień 1: 10 programów konsolowych C\#\"

# 4. Wypchnij na GitHub
git push")

== Dobre opisy commitów

#table(
  columns: (1.2fr, 2fr),
  inset: 6pt,
  stroke: 0.5pt + gray,
  [*Commit*], [*Kiedy*],
  [Dzień 1: podstawy C\# — zmienne, pętle], [Po pierwszej sesji],
  [Kalkulator i lista To-Do], [Po ćwiczeniach],
  [System biblioteczny — klasy OOP], [Po projekcie OOP],
  [Task Manager API — CRUD endpointy], [Po API],
)

== Przydatne komendy Git

#table(
  columns: (1.2fr, 2fr),
  inset: 6pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Komenda*], [*Co robi*],
  [git status], [Pokazuje zmienione pliki],
  [git log --oneline], [Historia commitów (skrót)],
  [git diff], [Co dokładnie się zmieniło],
  [git restore plik.cs], [Cofnij zmiany w pliku],
  [git pull], [Pobierz zmiany z GitHub (gdy pracujesz z 2 komputerów)],
)

= 6. .NET — podstawowe komendy

#cmd("# Nowy projekt konsolowy
dotnet new console -n NazwaProjektu -o folder/NazwaProjektu

# Uruchom projekt
cd folder/NazwaProjektu
dotnet run

# Nowy projekt Web API (później, Faza 2)
dotnet new webapi -n TaskManagerAPI -o TaskManagerAPI

# Lista szablonów
dotnet new list

# Wersja SDK
dotnet --version")

== Struktura folderów (docelowa)

#cmd("NaukaBackend/
├── HelloWorld/           ← Faza 0 (gotowe)
├── cwiczenia/            ← małe programy z Fazy 1
│   ├── Cwiczenie01/
│   ├── Cwiczenie02/
│   └── ...
├── TaskManagerAPI/       ← Faza 2
├── BookingSystemAPI/     ← Faza 3 (flagowy)
├── NotatkiC#.typ         ← ten plik
├── plan-nauki-backend-dotnet.typ
└── README.md")

= 7. PostgreSQL — pierwsze kroki

#table(
  columns: (1fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  [*Parametr*], [*Wartość*],
  [Host], [localhost],
  [Port], [5432],
  [Użytkownik], [postgres],
  [Hasło], [Ustawiasz przy pierwszym uruchomieniu pgAdmin],
  [Narzędzie GUI], [pgAdmin 4 (menu Start)],
)

+ Otwórz *pgAdmin 4* z menu Start
+ Przy pierwszym uruchomieniu ustaw *hasło master* — zapisz je!
+ Kliknij serwer *PostgreSQL 17* → podaj hasło
+ Prawy klik *Databases* → *Create* → *Database* → nazwa np. *nauka\_backend*

= 8. Konfiguracja Git (już ustawiona)

#table(
  columns: (1fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  [*Ustawienie*], [*Wartość*],
  [user.name], [NoeelQ],
  [user.email], [demodemo1337\@gmail.com],
)

Zmiana (gdyby trzeba było):

#cmd("git config --global user.name \"Twoje Imię\"
git config --global user.email \"twoj@email.com\"")

= 9. Skróty klawiszowe — Cursor

#table(
  columns: (1.2fr, 2fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  fill: (x, y) => if y == 0 { rgb("#e2e8f0") },
  [*Skrót*], [*Akcja*],
  [Ctrl+Shift+X], [Extensions (rozszerzenia)],
  [Ctrl+tylda], [Terminal],
  [Ctrl+Shift+P], [Paleta poleceń],
  [Ctrl+S], [Zapisz plik],
  [F5], [Uruchom / debug (gdy skonfigurowane)],
)

= 10. Checklist — co zrobić teraz

#table(
  columns: (0.4fr, 2fr, 0.6fr),
  inset: 7pt,
  stroke: 0.5pt + gray,
  [✅], [Środowisko zainstalowane (.NET, Git, PostgreSQL, Postman)], [done],
  [✅], [Projekt HelloWorld działa], [done],
  [✅], [Lokalne repo Git + pierwszy commit], [done],
  [⬜], [Zainstaluj C\# (Anysphere) w Cursor], [teraz],
  [⬜], [Zamknij i otwórz terminal → gh auth login], [teraz],
  [⬜], [gh repo create NaukaBackend (public, push)], [po logowaniu],
  [⬜], [Microsoft Learn C\# moduł 1 — pierwszy dzień nauki], [dziś],
)

#v(1em)
#tip[
  Ten plik aktualizujemy na bieżąco. Po każdej nowej lekcji dopisujemy sekcje z C\#, SQL, API itd.
]

#v(0.5em)
#line(length: 100%, stroke: 0.5pt + gray)
#align(center)[
  #text(size: 9pt, fill: gray)[
    NaukaBackend · NotatkiC\#.typ · na bieżąco
  ]
]
