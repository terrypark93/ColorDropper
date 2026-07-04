unit Config_Frm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, Registry, ExtCtrls;

type
//  TsHintsPredefinitions = (shSimply, shGradient, shTransparent, shEllipse, shBalloon, shComicsGradient, shComicsTransparent, shStandard, shNone{, shCustom});

  TConfig = class
  private
    ConfigFile: TRegIniFile;

    function AppDir : String;
  public
    Main_Left,
    Main_Top,
    Main_Width,
    Main_Height: Integer;

    Main_Fix : Boolean;
    ColorValueVisible : Boolean;

    constructor Create;
    destructor Destroy; override;
  end;

  TConfig_Form = class(TForm)
  private
    procedure Init;
    procedure Apply;
  public
    { Public declarations }
  end;

  procedure ShowConfig_Form;

var
  Config_Form: TConfig_Form;
  Config : TConfig;

implementation
uses
  Main_Frm;
  
{$R *.DFM}

procedure ShowConfig_Form;
begin
  with TConfig_Form.Create( nil ) do
  begin
    try
      Init;

      if ShowModal = mrOk then Apply;
    finally
      Free;
    end;
  end;
end;

{ TConfig }

function TConfig.AppDir: String;
begin
  Result := ExtractFilePath( Application.ExeName );
end;

constructor TConfig.Create;
begin
  ConfigFile:= TRegIniFile.Create( 'Software\ColorDropper' );
  with ConfigFile do
  begin
    Main_Left   := ReadInteger( 'Main', 'Left', 0 );
    Main_Top    := ReadInteger( 'Main', 'Top', 0 );
    Main_Width  := ReadInteger( 'Main', 'Width', 730 );
    Main_Height := ReadInteger( 'Main', 'Height', 550 );

    Main_Fix    := ReadBool( 'Main', 'Fix', False );
    ColorValueVisible := ReadBool( 'Main', 'ColorValueVisible', True );
  end;
end;

destructor TConfig.Destroy;
begin
  with ConfigFile do
   begin
     try
       WriteInteger( 'Main', 'Left', Main_Left );
       WriteInteger( 'Main', 'Top', Main_Top );
       WriteInteger( 'Main', 'Width', Main_Width );
       WriteInteger( 'Main', 'Height', Main_Height );

       WriteBool( 'Main', 'Fix', Main_Fix );
       WriteBool( 'Main', 'ColorValueVisible', ColorValueVisible );
     finally
       Free;
     end;
   end;
  inherited Destroy;
end;

{ TConfig_Form }

procedure TConfig_Form.Apply;
begin
  with Config do
  begin

  end;
end;

procedure TConfig_Form.Init;
begin

end;

initialization
  Config:= TConfig.Create;

finalization
  Config.Free;


end.
