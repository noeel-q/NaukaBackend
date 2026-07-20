# Instrukcja środowiska — Faza 0

## Zainstalowane automatycznie

- [x] .NET SDK 8.0.423 (LTS)
- [x] Git 2.52.0
- [x] PostgreSQL 17 + pgAdmin 4
- [x] Postman
- [x] GitHub CLI (`gh`)

## Do zrobienia ręcznie (5 minut)

### 1. Rozszerzenie C# w Cursor/VS Code

W Cursor otwórz Extensions (`Ctrl+Shift+X`) i zainstaluj:
- **C#** (Microsoft / ms-dotnettools.csharp)
- **C# Dev Kit** (Microsoft / ms-dotnettools.csdevkit) — opcjonalnie

### 2. Konto GitHub + repo zdalne

```powershell
gh auth login
# Wybierz: GitHub.com → HTTPS → Login with browser

gh repo create NaukaBackend --public --source=. --remote=origin --push
```

### 3. Hasło PostgreSQL

Przy pierwszym uruchomieniu **pgAdmin 4** ustaw hasło master.
To samo hasło użyjesz do połączenia z serwerem `postgres` na `localhost:5432`.

### 4. Weryfikacja instalacji

```powershell
dotnet --version    # powinno: 8.0.423
git --version       # powinno: 2.52.0
gh --version        # powinno: 2.96.0
```

```powershell
cd HelloWorld
dotnet run          # powinno wypisać powitanie
```

## Codzienny workflow

```powershell
git add .
git commit -m "Opis zmian"
git push
```

Commituj codziennie — nawet małe zmiany budują nawyk i historię dla rekrutera.
