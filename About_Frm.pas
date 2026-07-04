unit About_Frm;

interface

uses
  Windows, SysUtils, Classes, Messages, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, Dialogs,ShellAPI, jpeg;

type
  TAbout_Form = class(TForm)
    Panel1: TPanel;
    Label4: TLabel;
    Comments: TLabel;
    Label_Email: TLabel;
    Label_Homepage: TLabel;
    Bevel1: TBevel;
    Image2: TImage;
    Image1: TImage;
    Label_Version: TLabel;
    Timer1: TTimer;
    Panel2: TShape;
    Image3: TImage;
    Button_OK: TButton;
    procedure Label_EmailClick(Sender: TObject);
    procedure Label_HomepageClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure Label_EmailMouseLeave(Sender: TObject);
    procedure Label_EmailMouseEnter(Sender: TObject);
    procedure Panel2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private

  public
    { Public declarations }
  end;

  procedure Show_AboutForm;


var
  About_Form: TAbout_Form;

implementation
uses
  IDE_Util, Unit_Global;

{$R *.DFM}

procedure Show_AboutForm;
begin
  with TAbout_Form.Create( nil ) do
  begin
    try
      ShowModal;
    finally
      Free;
    end;
  end;
end;

procedure TAbout_Form.Label_EmailClick(Sender: TObject);
begin
  Send_Email( TLabel( Sender ).Caption );
end;

procedure TAbout_Form.Label_HomepageClick(Sender: TObject);
begin
  Go_Homepage( TLabel( Sender ).Caption );
end;

procedure TAbout_Form.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_RETURN : ModalResult := mrOK;
  VK_ESCAPE : ModalResult := mrCancel;
  end;
end;

procedure TAbout_Form.FormCreate(Sender: TObject);
begin
  ClientWidth := 320;
  ClientHeight := 240;

  Label_Version.Caption := Str_Version;
end;

procedure TAbout_Form.Label_EmailMouseLeave(Sender: TObject);
begin
  TLabel( Sender ).Font.Color := clBlack;
  TLabel( Sender ).Font.Style := TLabel( Sender ).Font.Style - [ fsUnderLine ];
end;

procedure TAbout_Form.Label_EmailMouseEnter(Sender: TObject);
begin
  TLabel( Sender ).Font.Color := $00598FFF;
  TLabel( Sender ).Font.Style := TLabel( Sender ).Font.Style + [ fsUnderLine ];
end;

procedure TAbout_Form.Panel2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ReleaseCapture;
  SendMessage( Handle, WM_SYSCOMMAND, $F012, 0 );
end;

end.

