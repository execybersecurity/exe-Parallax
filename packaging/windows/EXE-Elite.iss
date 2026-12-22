; .exe Elite Windows x64 installer
#define MyAppName ".exe PARALLAX"
#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif
#ifndef BinaryPath
  #define BinaryPath "..\..\dist\artex-windows-amd64\artex.exe"
#endif

[Setup]
AppId={{C77F8C7A-6E38-4D3C-91F0-3E1E117E1001}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=.exe Cybersecurity Solutions
DefaultDirName={autopf}\.exe Cybersecurity Solutions\PARALLAX
DefaultGroupName=.exe PARALLAX
OutputDir=..\..\dist\installers
OutputBaseFilename=PARALLAX-Setup-x64
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
WizardStyle=modern
UninstallDisplayName={#MyAppName}
Uninstallable=yes
Compression=lzma2
SolidCompression=yes
LicenseFile=..\..\LICENSE

[Files]
Source: "{#BinaryPath}"; DestDir: "{app}"; DestName: "artex.exe"; Flags: ignoreversion
Source: "..\..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\docs\EXE-ELITE-INSTALLATION.md"; DestDir: "{app}\docs"; Flags: ignoreversion
Source: "..\..\docs\EXE-ELITE-RELEASES.md"; DestDir: "{app}\docs"; Flags: ignoreversion
Source: "..\..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\ARTEX-UPSTREAM-README.md"; DestDir: "{app}\docs"; Flags: ignoreversion

[Icons]
Name: "{group}\PARALLAX Installation Guide"; Filename: "{app}\docs\EXE-ELITE-INSTALLATION.md"
Name: "{group}\PARALLAX Release Guide"; Filename: "{app}\docs\EXE-ELITE-RELEASES.md"
Name: "{group}\Uninstall PARALLAX"; Filename: "{uninstallexe}"

[Messages]
WelcomeLabel2=This installs the PARALLAX platform executable and documentation. PostgreSQL, Docker and the sandbox services must be installed separately for full platform operation.
