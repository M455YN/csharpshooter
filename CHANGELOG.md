# Changelog

All notable changes to **CSharpShooter** are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.16.0] - 2026-12-23

### Changed

- The debugger is Passenger 0.5.9's (`8488e20`): what the program writes through `Debug.WriteLine`, `Trace.WriteLine` and `Debugger.Log` shows in the Debug Console, with the fixes to steps, breakpoints, async iterators and exception stops Passenger made from 0.5.0 to 0.5.9.
- Stop asks the program to end as Ctrl+C does, so it can clean up (a .NET host runs `ApplicationStopping`, `StopAsync` and disposal); press Stop again to end it at once.

### Fixed

- Some of the debugger's messages in Polish showed garbled letters.
- The debugger on Windows: output of a program that does not write UTF-8 reads as written, expanding a `PriorityQueue` no longer ends the session, and conditions comparing strings slow a loop less.

## [0.15.0] - 2026-12-05

### Changed

- The debugger is Passenger 0.4.6's (`494009d`): stopped in a .NET 11 runtime-async method after an `await`, the Call Stack lists the methods awaiting it, each at its `await` (Passenger #2339).
- The extension starts sooner: its activation no longer waits for the C# server to start.

## [0.14.0] - 2026-11-26

### Added

- `///` above a member of a .cs file writes its doc comment, as Visual Studio does: the `<summary>`, a `<param>` for each parameter, its `<returns>`, the caret in the summary; Enter inside one carries `///` on. Both are the C# server's own answers, one Ctrl+Z with what was typed; `csharpShooter.features.docComments` turns them off.
- *Uruchom oczyszczanie kodu (profil 1)* in the Solution Explorer, on the solution, a project, a folder or a file, and in the command palette on the open file: each C# file's unnecessary usings removed and the rest sorted, then formatted by its `.editorconfig`, as Visual Studio's Code Cleanup; a file not open in a tab is saved. A file the server has in no project is only formatted, its usings left as they are.
- *Bezpieczne usuwanie* (Safe Delete) in Ctrl+. and *Refaktoryzuj*, as Passenger 0.4.5 has it: the declaration at the caret, or the one a use names, deleted with its doc comment and its lines; when something else uses it, the uses are said first (*Pokaż użycia*) and it goes only on *Usuń mimo to*.
- Ctrl+. on a public method, property or event of a class offers *Ściągnij „X” aż do „IFoo”* for each interface the class implements that does not declare it, as Passenger 0.4.5 does: Pull Members Up into that interface with no questions.
- A solution filter (`.slnf`) in `csharpShooter.solution` loads only the projects it lists, as Visual Studio opens one; the Solution Explorer, Search, builds, tests and NuGet see only those, with the solution's configurations and startup project.
- Shift+Alt+F11 is Visual Studio's *Step Into Specific* (VS Code's *Step Into Target*) while stopped in a CSharpShooter session, with `csharpShooter.visualStudioKeybindings` on.
- Entity Framework Core migrations, as Passenger's Migrations has them: a project's *Entity Framework Core* menu in the Solution Explorer (and the command palette) runs *Dodaj migrację...* into a folder remembered for each context (Passenger 0.4.2, #2047), *Usuń ostatnią migrację*, *Aktualizuj bazę danych...* to the latest or a chosen migration, and *Wygeneruj skrypt SQL*, through `dotnet ef` in a terminal task, on the project that declares the `DbContext` with the solution's startup project (0.4.1, #2011), in the environment *Środowisko migracji...* chooses (0.4.0, #1839); missing EF Core tools are offered to be installed.
- F5, Ctrl+F5 and the start button ask before starting the startup project again while it runs (under the debugger, still building, or run without it): *Zatrzymaj i uruchom ponownie*, *Zatrzymaj*, *Nie pytaj ponownie* or Cancel, as Passenger 0.4.2 asks (#2023); `csharpShooter.askBeforeRerun` turns the question off.
- NuGet — rozwiązanie offers the fix of a vulnerable package, a transitive one too: its pane names the lowest stable version with no known vulnerability, picks it, ticks the projects that have a vulnerable version and *Zainstaluj {0}* puts it in them, as Passenger 0.4.1 does (#1793).
- Hot Reload tells the program's `MetadataUpdateHandler`s which types each update changed (`ClearCache` and `UpdateApplication` are given them, where they were given `null`, any type), as Passenger 0.4.0 does (#1534), so a framework clears only what the edit touched.

### Changed

- The debugger is Passenger 0.4.5's (`f002c54`, `debugger-port/net10.patch` made again on it, Passenger's analyzers built on the .NET 10 SDK's Roslyn 5.9): an `async` method's unhandled exception from a task started on another thread, not yet awaited, stops where it is awaited, and an evaluation no longer waits for good on a thread the runtime has just started; from 0.4.3: anonymous types (`new { A = 1 }`, `Select(i => new { i.Name })`), arrays of `object` or of an interface and a constructor given a lambda (`new Lazy<int>(() => 1)`) evaluate; a variable an `async` method's block captures in a lambda shows in Variables and the hover; an `async` program's unhandled exception stops where it was thrown, with that frame's locals; a step off a web request's or a click's handler lets the program run on, and a step over an `await` stops on the next line on a busy machine too; a step whose returned value cannot be boxed stops instead of running the program to its end; `ref`/`in`/`out` struct parameters and a struct's `this` show their values, and a `void` call answers "Ran, with no value"; a hit count counts only hits whose condition held; evaluations no longer stall on a garbage collection, a thread just started or .NET 11's tiered JIT; the debugger answers at once while it decompiles CoreLib, and Detach goes at once.
- C# formats as you type: the `;` that ends a statement and the `}` that closes a block lay out what they end, your `.editorconfig` included, as Passenger 0.4.1 does (#1987); `editor.formatOnType` is on for `[csharp]` by default, and one Ctrl+Z takes a layout back. Turn it off under `[csharp]` in your settings.
- The .NET tools CSharpShooter runs for your code (builds, Clean, Publish, restores, `dotnet msbuild`'s questions, `dotnet new`, `dev-certs`, NuGet's lists and installs, test runs and the Testing Platform's) run with each tool's telemetry off: `DOTNET_CLI_TELEMETRY_OPTOUT`, `TESTINGPLATFORM_TELEMETRY_OPTOUT`, `AVALONIA_TELEMETRY_OPTOUT`, `DOTNET_SVCUTIL_TELEMETRY_OPTOUT`, `FUNCTIONS_CORE_TOOLS_TELEMETRY_OPTOUT` and `ASPIRE_CLI_TELEMETRY_OPTOUT`, unless you set one yourself (Passenger 0.4.3, #2159). Your own programs keep your environment as it is.

### Fixed

- Call Hierarchy (Shift+Alt+H) at a use of a method, property or event declared in another file shows it and its callers, where Roslyn's server answered nothing there, and at a record's positional property, from a use or at its declaration, shows the property and what reads it: CSharpShooter's extension to the server makes the item where the member is declared, as Passenger 0.4.1 does (#1916).
- Delete in the Solution Explorer names the nested files that go with a file (`Form1.Designer.cs` and `Form1.resx`, `Counter.razor.cs` and `Counter.razor.css`) in its question (Passenger 0.4.3, #2144), and a form's or user control's `Form1.resx` nests under `Form1.cs` beside its `Form1.Designer.cs`, as Visual Studio nests it, so it goes with it.
- An HTTP environment's own value in `http-client.env.json` wins over `$shared` in `http-client.env.json.user`, as Visual Studio's documentation of `.http` files says (Passenger 0.4.3, #2151), where the `.user` file's `$shared` took its place.

## [0.13.0] - 2026-11-14

### Added

- Each optional feature has a switch in Settings, on by default and taking effect at once: `csharpShooter.features.` `inlineValues`, `dataVisualizer`, `hotReload` (the default for every launch; `launch.json`'s `"hotReload"` still wins), `autoCloseTags`, `razorAttributesOnEnter`, `cssClassCompletion`, `jsInteropNavigation`, `httpFiles` and `openSolutionExplorer`.
- Values after the lines while debugging, as Visual Studio shows them: each line of the stopped method up to the stop shows the values of the locals and parameters it names (VS Code's `debug.inlineValues`), comments, strings, keywords, members after a dot and called methods left out.

### Changed

- CSharpShooter SQL 0.13.0, released with it: a query opened in SQL Server Management Studio goes to an SSMS already running as a tab of its own (`sql/CHANGELOG.md`).
- The debugger is Passenger 0.3.4's (`57899da`, `debugger-port/net10.patch` made again on it): an exception stop on .NET 11 shows the frame that threw, with its locals, and Set Next Statement there says why it cannot; a Step Out from an exception in an `async` method stops where its caller catches it, and one of a static constructor (Just My Code off) stops instead of running the program to its end; a conditional breakpoint in a parallel loop holds the threads made while it is evaluated, so it stops where it should; a hover while paused asks only of the code that stopped; a static field of a class with no static constructor reads with no evaluation.
- Hot Reload's update handlers' hook connects and makes each of its own calls before the program's `Main`, returning once its thread waits in its first read (Passenger 0.3.4's hook, #1495), so it can no longer hold up the debugger's evaluations at a stop just after the start.

## [0.12.0] - 2026-11-12

### Changed

- CSharpShooter SQL 0.12.0, released with it: a query opened in SQL Server Management Studio from a Razor page's Tag Helper goes back into its attribute each time it is saved there, and SSMS logs in with Windows authentication by default (`csharpShooter.sql.ssmsSyncBack`, `csharpShooter.sql.ssmsAuthentication`; its own changelog, `sql/CHANGELOG.md`, has the rest).

## [0.11.0] - 2026-11-09

### Changed

- CSharpShooter SQL 0.11.0 is CSharpShooter's add-on, released with it: T-SQL IntelliSense and syntax errors in `.sql` files with no connection to a server, and a Razor page's Tag Helper SQL (`select=@(@"...")`) opened in SQL Server Management Studio and underlined where it is wrong as you type (its own changelog, `sql/CHANGELOG.md`, has the rest). The first `.sql` file opened offers it in those words.

## [0.10.0] - 2026-11-09

### Added

- Hot Reload runs the program's `MetadataUpdateHandler`s after each update (every `ClearCache`, then every `UpdateApplication`), so a Blazor component renders the edit at once: Passenger's update handlers' hook, loaded into the program as a startup hook (.NET 8 and later).
- Hot Reload keeps a web app's open pages up, as `dotnet watch` does, with the SDK's own browser refresh loaded into the app: the page refreshes after an update, a stylesheet saved in `wwwroot` (or a Razor class library's, or a component's scoped CSS once bundled again) is applied without a reload, and any other static file saved reloads the page. Ported from Passenger's `BrowserRefresh` (`9954e4b`), .NET 11's forwarded socket included. `"hotReload": false` turns both off.
- `.http` files from OpenAPI, as Passenger 0.3.0's Endpoints window has them: *Wygeneruj żądania z OpenAPI* (a web project's context menu in the Solution Explorer, and the command palette) writes a request for each operation of the app's OpenAPI document, asked of the running app (`MapOpenApi`'s `/openapi/v1.json`, Swashbuckle's, or the path its code maps) or read from its build's document, into `{Project}.http` beside the project: the method, the route with `{{baseUrl}}` (the HTTP environment's, else `launchSettings.json`'s), a variable for each parameter, the required headers and a JSON body shaped from the schema (an enum as its first member's number). Run again, it adds only the operations not called yet.
- A JSON response is held to its operation's response schema: the *Odpowiedź* panel says whether the body matches it, and where it does not (a required member missing, a wrong type, a value outside its `enum`, a `oneOf` matching none or more than one option), schemas that refer to themselves included.
- Typing a start tag's `>` writes its end tag, as Visual Studio does, in `.razor`, `.cshtml`, XML, `.csproj`, `.props` and `.targets`, however fast you type; void elements, self-closing tags and a generic's `<…>` in C# are left alone, and Ctrl+Z takes the end tag back.
- CSS classes complete in `class="…"` of a `.razor`/`.cshtml` from every stylesheet the app's pages use: CDN links (fetched once and cached), NuGet packages' and referenced projects' static web assets, the CSS isolation bundle, `wwwroot` and `<style>` blocks.
- *Dołącz do procesu...* (Ctrl+Alt+P) and *Dołącz ponownie do procesu* (Shift+Alt+P), as Visual Studio 2026 has them, over Passenger's list: the .NET programs running on this machine (found by their runtime's diagnostic port) with their PID, window title, user, session and command line, filtered as typed, Refresh, those attached to before first under *Ostatnio dołączone*; Reattach attaches at once to the program last attached to (by its process, else its name and command line), else opens the list searched for it. A launch.json `attach` configuration picks its process from the same list (`${command:csharpShooter.pickProcess}`), where its default named a command that did not exist.
- Go to Declaration (F12) on a JS interop call's identifier (`IJSRuntime`, `IJSObjectReference`, `IJSInProcessRuntime`) opens the JavaScript function, in the module imported with `import` (a cancellation token or timeout too) or a global in `wwwroot`.

### Fixed

- Ctrl+C copies the text selected in the full-screen search's preview and results, which VS Code's own copy of a webview at times left out of the clipboard.

## [0.9.0] - 2026-11-09

### Changed

- The debugger is Passenger's main after 0.3.0 (`9954e4b`): Step Out lists the value the method returned (`AddAsync() returned`, an `async` method's too, as `$ReturnValue`), a stop on an exception always names it and its inner exceptions, *Add to Watch* and *Copy as Expression* on a field of a field give its whole expression, a breakpoint that is not bound says why, Set Value reaches pointers, `ref`/`in` parameters and generic variables, an evaluation past its time says it probably needs another thread, and Hot Reload carries a frame part way through a statement into the new code.
- Refactorings are Passenger's handlers after 0.3.0: *Ściągnij składowe aż do typu bazowego...* pulls up to a generic base as the class names it and puts an override in place of the base's abstract member, *Wypchnij składowe w dół...* adds a method to each derived class lacking that signature, *Zmień sygnaturę...* keeps the order arguments run in when parameters are reordered and gives each call the `ref`/`in`/`out` it now takes, *Wyodrębnij interfejs...* declares the type parameters its constraints name; each refuses, saying why and changing nothing, where it would leave a class without a member, a use without its target, or two members with one signature.

## [0.8.0] - 2026-11-03

### Added

- Solution Explorer: *Dodaj → Nowy element...* (Ctrl+Shift+A) with Visual Studio 2026's 38 ASP.NET Core and C# items, their names, descriptions and order, and *Dodaj → Klasa...* (Shift+Alt+C).

## [0.7.0] - 2026-10-29

### Added

- Hot Reload: `.cs`, `.razor` and `.cshtml` edits saved while the program runs under the debugger go into it without a restart, as Visual Studio's Hot Reload on save (Roslyn's Edit and Continue through Passenger's handlers in the C# server, applied by the debugger). On for a Debug build; `"hotReload": false` turns it off. Edits the runtime cannot take are listed in Problems with *Uruchom ponownie*.
- F5 of a profile with an `https` URL asks to trust ASP.NET Core's HTTPS development certificate when it is not trusted, as Visual Studio 2026 asks (its words, *Tak* or *Nie pytaj mnie ponownie*), and installs it when there is none.
- Solution Explorer: *Zmień nazwę* (F2, a `.cs` file's class renamed with it when asked, as VS asks), *Usuń* (Del, into the Recycle Bin), *Wytnij*, *Kopiuj*, *Wklej* (Ctrl+X, Ctrl+C, Ctrl+V) and drag and drop for files and folders, their nested files going with them, as Visual Studio 2026 has them.
- Refactorings as in Visual Studio 2026, made by Passenger's handlers in the C# server: *Zmień sygnaturę...* (Ctrl+R, Ctrl+O / Ctrl+R, Ctrl+V), *Wyodrębnij interfejs...* (Ctrl+R, Ctrl+I), *Przenieś typ do pliku* and *Przenieś do przestrzeni nazw...*, *Ściągnij składowe aż do typu bazowego...* and Passenger's *Wypchnij składowe w dół...*, offered by Ctrl+. where they apply and in the editor's *Refaktoryzuj* menu; members moved can be made abstract (*Ustaw jako abstrakcyjny*), files open in no tab are saved as VS saves them, and `csharpShooter.previewRefactorings` shows the changes first in VS Code's Refactor Preview.

## [0.6.0] - 2026-10-28

### Added

- `.http` and `.rest` files as Visual Studio 2026's HTTP editor: *Wyślij żądanie* above each request (Ctrl+Alt+S), file variables, `{{$guid}}` and the other dynamic ones, `http-client.env.json` environments chosen from the status bar (F6), the response in an *Odpowiedź* panel (status code, time, size; body, headers, raw). REST Client's grammar colours them.
- `.sql` files as in SQL Server Management Studio 22 and Visual Studio 2026 come in [CSharpShooter SQL](https://github.com/M455YN/csharpshooter/blob/main/sql/CHANGELOG.md), an extension of its own (SQL Tools Service and Monaco would double this one's size); the first `.sql` file opened offers to install it (*Zainstaluj*, *Nie teraz*, *Nigdy*).

### Changed

- F5 right after a Build or Rebuild in the Solution Explorer builds nothing.
- The debugger is Passenger's main on its way to 0.2.3: pointers as their address and type, C# 15 unions as the value they hold, steps over an `await` in .NET 11's runtime-async methods, clearer word on an evaluation that does not end (`PASSENGER_WAIT_SCALE` gives a slow machine longer).
- GitHub Actions builds and publishes only for a pushed `v*` tag (CSharpShooter) or `sql-v*` tag (CSharpShooter SQL); the build without publishing runs on demand.

### Fixed

- A restore that lands while the projects load reaches the C# server, so their packages resolve in that window.
- Deleting many source files (a checkout of another branch) no longer stalls the C# server's answers: 300 files held the open file's next answer 158 s, now under 50 ms.

## [0.5.0] - 2026-10-28

### Added

- An `IISExpress` launch profile runs under IIS Express, as Visual Studio 2026 runs it, when IIS Express is installed. The site goes into the solution's `.vs/<solution>/config/applicationhost.config` (Visual Studio's own file) with the bindings of `iisSettings.iisExpress` and the `windowsAuthentication` and `anonymousAuthentication` of `iisSettings`, so Windows authentication (Negotiate/NTLM) works as under Visual Studio. The project folder's `web.config` hands requests to `AspNetCoreModuleV2`, which starts the built app with the profile's environment variables. The debugger attaches to `iisexpress.exe` (in-process hosting) as the runtime starts, so breakpoints in `Startup` are hit, or to the module's child process (out-of-process hosting). Stopping debugging ends IIS Express. Without IIS Express the profile still runs on Kestrel at the IIS Express URLs.

## [0.4.1] - 2026-10-27

### Changed

- The extension's code ships as one bundle, `dist/extension.js` (esbuild, `npm run bundle`, run by vsce before it packages), instead of 194 JavaScript files; the sources and `node_modules` stay out of the .vsix, which holds about 350 files fewer and no longer gets vsce's "you should bundle your extension" warning.

### Fixed

- The Configuration Manager no longer throws when it is refreshed after its tab was closed.

## [0.4.0] - 2026-10-27

### Added

- **Test Explorer** as in Visual Studio 2026, in the bottom panel: VSTest projects through vstest.console's translation layer and Microsoft.Testing.Platform projects in server mode, each test with its file and line, results as they come and theory rows as tests of their own. *Debug* attaches the debugger to the test host; *Run* first builds what it runs; *Cancel* stops a run, aborting the test host when it does not end within 2 s.
- Task Runner Explorer: a task started by `tasks.json` (`runOn: folderOpen`) has a "(running)" tab saying its output is in its terminal, with *Stop it and run it here* and *Show terminal*. A Project Open binding wins over such a run of the same gulp task.
- Task Runner Explorer: a Project Open watcher that gulp ended with an error in a file it watched (a plugin error nobody handles, such as terser's) starts again, its console tab keeping the error. Visual Studio runs the same command and leaves it ended.
- Each loading stage's time (the C# server, the projects, the Razor views) is written to the Output window.

### Changed

- Run and Debug as in Visual Studio: `launch.json` gets one entry, *CSharpShooter*, at the top, the same in English and Polish (an entry with the earlier name *Projekt startowy (CSharpShooter)* is renamed). It runs the startup project with its active profile, chosen from ▷ in the status bar. The projects' profiles are no longer written to `launch.json`; they stay under *.NET (CSharpShooter)...*.
- F5 and Ctrl+F5 always start the startup project, whatever Run and Debug has selected; while debugging F5 continues, and with no .NET project they do what VS Code's own commands do.
- While the solution loads (the C# server, the projects, the Razor views), starting and running tests are refused with a message naming the stage.
- Razor views are ready about 20% sooner: the C# server starts with `DOTNET_TieredPGO=0` (a value of the user's own environment wins).
- Task Runner Explorer is a tab of the bottom panel, as Visual Studio docks it (tabbed with the Output window). The tree on the left lists each gulpfile's tasks. The tabs on the right hold Bindings and a console for each task run, titled "<task> (running)". Each console shows Visual Studio's `cmd.exe /c gulp -b "<folder>" --color --gulpfile "<gulpfile>" <task>` command line and gulp's coloured output. A run is stopped with its whole process tree, and closing a running console asks first.

## [0.3.1] - 2026-10-27

### Changed

- The `repository`, `homepage` and `bugs` fields in `package.json` point at this repository, so the marketplaces link the extension to its source.

## [0.3.0] - 2026-10-27

### Added

- **Visual Studio 2026 look and behaviour** for the everyday parts of a solution: the Solution Explorer with its search (Ctrl+;), the startup project and launch profile kept as VS keeps them (`.suo`, `.csproj.user`), F5 and Ctrl+F5, Run and Debug launch profiles, and the status bar with the standard toolbar, configuration and platform.
- **Properties window** (F4) for a selected file, folder or project, with VS's categories and descriptions, written back to the project file as VS writes it.
- **Configuration Manager** in an editor tab, for the solution's and each project's configurations and platforms, with `.sln` and `.slnx` written as VS writes them.
- **NuGet: Manage Packages for Solution** in an editor tab, with installed, transitive and deprecated packages and NuGet Audit results.
- **Publish page** as VS's, with profiles, *Nowy profil*, *Opublikuj* and the last publish's outcome; folder profiles are written as VS writes them.
- **Full-screen search** (Ctrl+T, Ctrl+Shift+F) with VS's filters, scope and options, and **Replace in Files** (Zamień w plikach, Ctrl+Shift+H).
- **Debugger** built on Passenger for .NET 10: a DataTable, DataSet and DataView visualizer, collections shown as VS's IEnumerable visualizer, and a build and start progress notice at the bottom right.
- **Task Runner Explorer** with Project Open watchers and runs started outside the explorer.
- **Visual Studio Dark and Light colour themes**, and Visual Studio's keybindings by default (`csharpShooter.visualStudioKeybindings`).
- **English and Polish UI** (`csharpShooter.uiLanguage`, auto follows VS Code's language), with the Polish wording taken from VS's own.
- **References CodeLens** and Roslyn's Fix All scope picker.

### Changed

- A `.cs` file opened while the solution is still loading gets its colours as soon as the server has them.
- F5 with nothing changed builds nothing and waits for a build that is already running.
- The side bar opens on the Solution Explorer when the workspace has a solution.

### Fixed

- Runs started from the Task Runner show as running and stop from the Task Runner.
- A debugger disconnect that ends the program no longer fails on an event.
