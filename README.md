# NaukaBackend

Repozytorium do nauki backendu w .NET/C# — od zera do poziomu junior.

## Środowisko (Faza 0)

| Narzędzie | Status | Wersja |
|-----------|--------|--------|
| .NET SDK 8 (LTS) | ✅ | 8.0.423 |
| Git | ✅ | 2.52.0 |
| VS Code / Cursor | ✅ | zainstalowany |
| PostgreSQL 17 | ✅ | 17.10 |
| pgAdmin 4 | ✅ | 9.16 |
| Postman | ✅ | 12.20 |

## Projekty

| Folder | Opis | Faza |
|--------|------|------|
| `HelloWorld/` | Pierwszy program konsolowy | 0 |
| `TaskManagerAPI/` | REST API — zarządzanie zadaniami | 4 |
| `ECommerceAPI/` | Sklep internetowy — EF Core | 5 |
| `BookingSystemAPI/` | System rezerwacji (projekt flagowy) | 7 |

## Szybki start

```bash
# Uruchom pierwszy projekt
cd HelloWorld
dotnet run
```

## PostgreSQL — pierwsze logowanie

1. Otwórz **pgAdmin 4** z menu Start.
2. Przy pierwszym uruchomieniu ustaw hasło master (zapisz je!).
3. Połącz się z serwerem `PostgreSQL 17` (localhost:5432).
4. Domyślny użytkownik: `postgres`.

## GitHub

Aby wypchnąć repo na GitHub:

```bash
gh auth login
gh repo create NaukaBackend --public --source=. --push
```

## Plan nauki

Szczegółowy plan: `plan-nauki-backend-dotnet.pdf`
