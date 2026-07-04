unit Zoom_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Unit_Zoom;

type
  TZoom_Form = class(TForm)
    Timer1: TTimer;
    PaintBox: TPaintBox;

    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private

  protected
    procedure CreateParams( var Params : TCreateParams ); override;

  public
    CaptureUtil : TCaptureUtil;
    procedure Set_Position( ARect : TRect; APt : TPoint );

    procedure CopyToClipboard;
  end;

var
  Zoom_Form: TZoom_Form;

implementation

{$R *.dfm}

{ TForm1 }

procedure TZoom_Form.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);

  with Params do
  begin
    Style := WS_POPUP or WS_BORDER;
    WindowClass.Style := WindowClass.Style or CS_SAVEBITS;
    if NewStyleControls then
      ExStyle := WS_EX_TOOLWINDOW;
    // CS_DROPSHADOW requires Windows XP or above
    if CheckWin32Version(5, 1) then
      WindowClass.Style := WindowClass.style or CS_DROPSHADOW;
    if NewStyleControls then ExStyle := WS_EX_TOOLWINDOW;
    AddBiDiModeExStyle(ExStyle);
  end;

end;

procedure TZoom_Form.FormMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ReleaseCapture;

  SendMessage( Handle, WM_SYSCOMMAND, $F012, 0 );
end;

procedure TZoom_Form.Timer1Timer(Sender: TObject);
var
  pt : TPoint;
  m : TMonitor;
begin
  GetCursorPos( pt );
  Caption := Format( 'X:%d Y:%d', [ pt.X, pt.Y ] );

  m := Screen.MonitorFromPoint( pt );
  Set_Position( m.BoundsRect, Pt );
end;

procedure TZoom_Form.Set_Position(ARect: TRect; APt: TPoint);
const
  FSMargin = 2;
  FEMargin = 32;
begin
  if ( ( ( APt.X + Width ) >  ARect.Right ) and
       ( ( APt.Y + Height ) > ARect.Bottom ) ) then
    SetBounds( APt.X - Width - FEMargin, APt.Y - Height - FEMargin, Width, Height )
  else if ( ( APt.X + Width ) >  ARect.Right ) then
    SetBounds( APt.X - Width - FEMargin, APt.Y + FEMargin, Width, Height )
  else if ( ( APt.Y + Height ) > ARect.Bottom ) then
    SetBounds( APt.X + FEMargin, APt.Y - Height - FEMargin, Width, Height )
  else
    SetBounds( APt.X + FEMargin, APt.Y + FEMargin, Width, Height );
end;

procedure TZoom_Form.FormCreate(Sender: TObject);
begin
  CaptureUtil := TCaptureUtil.Create;
  CaptureUtil.DestCanvas := PaintBox.Canvas;
  CaptureUtil.Start;
end;

procedure TZoom_Form.FormDestroy(Sender: TObject);
begin
  CaptureUtil.Free;
end;

procedure TZoom_Form.CopyToClipboard;
const
  VK_P = 80;
begin
  if GetAsyncKeyState( VK_LCONTROL ) < 0 then
    if GetAsyncKeyState( VK_F12 ) < 0 then
    begin
      Caption := ColorToString( CaptureUtil.CurColor );
    end;
end;

end.
