unit IDE_Util;

interface
uses
  Windows, Forms, SysUtils, Graphics, ShellAPI;

  procedure Send_Email( Address: String );
  procedure Go_Homepage( URL : String );

implementation

procedure Send_Email( Address: String );
begin
  ShellExecute( 0, nil, PChar( 'mailto:'+ Address ), nil, nil, SW_SHOW );
end;

procedure Go_Homepage( URL : String );
begin
  ShellExecute( 0, 'Open', PChar( URL ), nil, nil, SW_SHOWNORMAL );
end;


end.
