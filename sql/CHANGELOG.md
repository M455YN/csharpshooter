# Changelog

All notable changes to **CSharpShooter SQL** are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- A valid `THROW` right after a `BEGIN` (`IF ... BEGIN THROW 50000, N'...', 1; END`) is no longer underlined, nor the `END CATCH` after it, in `.sql` files and in SQL in code: Microsoft's parser reads it as the start of `BEGIN TRANSACTION` or `BEGIN CONVERSATION`.

## [0.13.0] - 2026-11-14

### Changed

- A query opened in SQL Server Management Studio from a Razor page's Tag Helper goes to an SSMS already running as a tab of its own, as a double-click on a `.sql` file hands it over (the file association's DDE), where each query started an SSMS of its own; that tab takes the running SSMS's connection. With no SSMS running, one starts connected by the project's connection string, as before.

## [0.12.0] - 2026-11-12

### Added

- **Saved in SSMS, back in the page:** each save (Ctrl+S) of a query opened with *Otwórz … w SQL Server Management Studio* puts it back into its attribute: the part under the line ending the declares (so values given to them stay in SSMS), the C# string's quotes doubled again, the attribute's own blank lines kept, as an edit of the page left unsaved (Ctrl+Z undoes it). If the attribute was changed in VS Code meanwhile it asks first; an attribute gone, that line deleted, an interpolated string (`$@"..."`) or a quote the attribute cannot hold leave the page as it is and say why.
- `csharpShooter.sql.ssmsSyncBack` (on by default) turns that off, read at each save, so queries already open in SSMS stop coming back too.

### Changed

- SQL Server Management Studio logs in with Windows authentication (NTLM/Kerberos) by default, taking only the server, database and encryption from the project's connection string; `csharpShooter.sql.ssmsAuthentication` set to `connectionString` logs in as the string says (its SQL Server login, whose password SSMS asks for, or Microsoft Entra ID), as before.

## [0.11.0] - 2026-11-09

### Added

- `csharpShooter.sql.checkQuery` gives the syntax errors of SQL in code (line, column, message), with no connection and without showing it, in a few milliseconds: CSharpShooter.SqlCheck (`sqlcheck/`, built by `npm run build-sqlcheck`) calls the SQL Tools Service's own parser with its options, in a process of its own, where the service waits 750 ms before each check and lets a newer one cancel it. Where the parser stops after a statement's first error (as SSMS 22 does), a mistyped clause word starting a later line (`wherse …` then `ordser by …`) is found too, by parsing again with the erring line blanked; nothing else that parse says is taken, so it adds no error of its own. C# Razor Tag Helper Support underlines a Tag Helper's SQL with it.
- SQL in Razor pages, without C# Razor Tag Helper Support: above each Tag Helper attribute holding SQL (`csharpShooter.sql.razorAttributes`: `select`, `insert`, `update`, `delete`, `move`, `lookup-sql`, `sql`), *Otwórz select w SQL Server Management Studio* opens it in the newest SSMS, runnable (the C# string's `""` made `"`, a `declare` for each variable the app passes in under a line naming the Tag Helper and attribute), connected by a connection string of the nearest `appsettings*.json` above the page, never with its password; and its syntax errors are underlined in the page as you type. With C# Razor Tag Helper Support installed, that extension does both and this one steps aside. `csharpShooter.sql.razorCodeLens` and `csharpShooter.sql.razorDiagnostics` turn them off.

### Changed

- CSharpShooter SQL is CSharpShooter's add-on (`extensionDependencies`): installing it installs CSharpShooter too.
- CSharpShooter SQL is the SQL Tools Service alone: `.sql` files open in VS Code's own editor with T-SQL IntelliSense and their syntax errors underlined, with no connection to a server.

### Removed

- The SQL editor page (Monaco), connections and SSMS's Connect dialog, *Wykonaj*/*Anuluj*/*Analizuj* and the *Wyniki zapytania* panel, the toolbar row and query status bar, and the *Eksplorator obiektów SQL Server*. A query runs in SQL Server Management Studio, opened from a Razor page's *Otwórz … w SQL Server Management Studio*.

## [0.1.0] - 2026-10-28

### Added

- `.sql` files are query windows as in SQL Server Management Studio 22: T-SQL IntelliSense from the connected database (tables, columns, procedures, functions, after `dbo.` or an alias), syntax errors underlined, and the window's connection in the status bar (server, login, database), from Microsoft's SQL Tools Service (MIT), fetched into `sqltools/` by `npm run fetch-sqltools` and run on the installed .NET 10. *Połącz* opens SSMS 22's Connect dialog: its History with SSMS's own recent connections (read from `RegSrvr17.xml`, their remembered passwords unprotected with the user's DPAPI only when they connect) and pinned favorites, Browse with the solution's connection strings (`appsettings*.json` and the projects' user secrets) and this machine's servers, the Connection Properties (Windows or SQL Server authentication, Remember Password, the server's databases, Encrypt, Trust Server Certificate, host name in certificate) and the Connection String; *Dostępne bazy danych* switches the database; *Nowe zapytanie* opens a window that connects to the last connection by itself. Its words are SSMS's own, in Polish and English.
- *Wykonaj* (`Ctrl+Shift+E` as in Visual Studio, `F5` as in SSMS) runs a `.sql` window's selection or all of it; its results come in the bottom panel's *Wyniki zapytania* as SSMS shows them: *Wyniki* (a grid per result set), *Komunikaty* (an error's line opens in the query) and the status line.
- *Eksplorator obiektów SQL Server*, its own icon in the activity bar, as Visual Studio 2026's SQL Server Object Explorer: the servers connected to, each with SSMS's Object Explorer tree from the SQL Tools Service, *Nowe zapytanie* on a server, database or object, and *Wybierz pierwszych 1000 wierszy* on a table or view.
- A `.sql` window has Visual Studio 2026's SQL editor toolbar (Execute, Cancel Executing Query, Parse with `Ctrl+F5`, Connect, Disconnect, Change Connection), also as a row above the first line with the database as VS's drop-down, and its query status bar (state, server (version), login (SPID), database, time, rows).
- The SQL Server Object Explorer's folders have SSMS's *Ustawienia filtru...* (name, schema, owner, create date... with SSMS's operators) and *Usuń filtr*; a filtered folder reads *(przefiltrowane)*.
- `.sql` files open in the *Edytor SQL* page, as vsc-ms-sql-manager's SQL editor: a toolbar with Execute, Cancel, Parse, the connection and the database as drop-downs, the T-SQL in Monaco (`npm run fetch-monaco`, shipped in `media/monaco`) with the SQL Tools Service's IntelliSense, and the results under it in the same page. *Reopen With > Text Editor* keeps VS Code's own editor.
- The SQL editor page's completion gives the items matching the word typed, a database's tables, views and functions before its keywords (a large database's list was cut before its tables), and says *Przygotowywanie funkcji IntelliSense...* while the service loads the database's names.
