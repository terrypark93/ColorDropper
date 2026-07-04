program ColorDropper;

uses
  Forms,
  Windows,
  Main_Frm in 'Main_Frm.pas' {Main_Form},
  Unit_Zoom in 'Unit_Zoom.pas',
  Unit_Utils in 'Unit_Utils.pas',
  Util_Frm in 'Util_Frm.pas' {Util_Form},
  Config_Frm in 'Config_Frm.pas' {Config_Form},
  About_Frm in 'About_Frm.pas' {About_Form},
  Unit_Global in 'Unit_Global.pas';

{$R *.res}

var
  hMutex : THandle;

begin
  hMutex := CreateMutex( nil, True, 'ColorDropper' );
  if ( hMutex <> 0 ) and ( GetLastError = 0 ) then
  begin
    Application.Initialize;
    Application.Title := 'ColorDropper Ver 1.0';
    Application.CreateForm(TMain_Form, Main_Form);
  Application.Run;

    if hMutex <> 0 then CloseHandle( hMutex );
  end;
end.
