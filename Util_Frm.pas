unit Util_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons,
  ImgList,  ExtCtrls, Clipbrd, System.ImageList;

type
  TUtil_Form = class(TForm)
    RzPanel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Edit_HTMLColor1: TEdit;
    Edit_Color1: TEdit;
    Edit_Color2: TEdit;
    Edit_HtmlColor2: TEdit;
    Button1: TButton;
    Button2: TButton;
    ImageList1: TImageList;
    mbTBXButton1: TButton;
    mbTBXButton2: TButton;
    ImageList_Toolbar: TImageList;
    mbTBXLabel1: TLabel;
    mbTBXLabel2: TLabel;
    Bar_Red: TScrollBar;
    Label5: TLabel;
    Label_Red: TLabel;
    Bar_Green: TScrollBar;
    Label7: TLabel;
    Label_Green: TLabel;
    Bar_Blue: TScrollBar;
    Label9: TLabel;
    Label_Blue: TLabel;
    Panel_Color: TShape;
    mbTBXButton3: TButton;
    mbTBXButton4: TButton;
    mbTBXButton5: TButton;
    CheckBox_RealTime: TCheckBox;
    procedure ButtonsClick( Sender : TObject );
    procedure RzPanel1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bar_RedChange(Sender: TObject);
  private
    { Private declarations }
  public
    procedure ChangeColor;
  end;

var
  Util_Form: TUtil_Form;

implementation
uses
  Unit_Utils, Unit_Global;

{$R *.dfm}

procedure Show_UtilForm;
begin
  with TUtil_Form.Create( nil ) do
  begin
    try
      ShowModal;
    finally
      Free;
    end;
  end;
end;

procedure TUtil_Form.RzPanel1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ReleaseCapture;
  SendMessage( Handle, WM_SYSCOMMAND, $F012, 0 );
end;

procedure TUtil_Form.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( Key = VK_ESCAPE ) then
  begin
    Key := 0;
    Close;
  end;
end;

procedure TUtil_Form.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TUtil_Form.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  UtilForm := nil;
end;

procedure TUtil_Form.ChangeColor;
begin
  Label_Red.Caption   := IntToStr( Bar_Red.Position );
  Label_Green.Caption := IntToStr( Bar_Green.Position );
  Label_Blue.Caption  := IntToStr( Bar_Blue.Position );

  Panel_Color.Brush.Color := RGB( Bar_Red.Position, Bar_Green.Position, Bar_Blue.Position );
end;

procedure TUtil_Form.Bar_RedChange(Sender: TObject);
begin
  if not CheckBox_RealTime.Checked then
    ChangeColor;
end;

procedure TUtil_Form.ButtonsClick(Sender: TObject);
begin
  case TComponent( Sender ).Tag of
  101 : begin
          try
            Edit_Color1.Text := ColorToString( HtmlColorToColor( Edit_HtmlColor1.Text ) );
          except
            ShowMessage( '변환할 수 없는 컬러값입니다.' );
          end;
        end;
  102 : begin
          Clipboard.AsText := Edit_Color1.Text;
        end;
  103 : begin
          try
            Edit_HtmlColor2.Text := ColorToHtmlColor( StringToColor( Edit_Color2.Text ) );
          except
            ShowMessage( '변환할 수 없는 컬러값입니다.' );
          end;
        end;
  104 : begin
          Clipboard.AsText := Edit_Color2.Text;
        end;
  201 : begin
          try
            Clipboard.AsText := ColorToString( Panel_Color.Brush.Color );
          except

          end;
        end;
  202 : begin
          try
            Clipboard.AsText := ColorToHtmlColor( StringToColor( Edit_Color2.Text ) );
          except

          end;
        end;
  203 : begin
          try
            Clipboard.AsText := Format( 'RGB(%d,%d,%d)', [ Bar_Red.Position, Bar_Green.Position, Bar_Blue.Position ] );
          except

          end;
        end;
  end;
end;

end.
