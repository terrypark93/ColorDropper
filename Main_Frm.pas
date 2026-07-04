unit Main_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Unit_Zoom, ImgList, ActnList,
  Menus, CoolTrayIcon, Clipbrd,
  Unit_Global, System.ImageList, System.Actions;

type
  TMain_Form = class(TForm)
    Timer1: TTimer;
    PaintBox: TPaintBox;
    Panel_Color: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label_HColor: TLabel;
    Label_DColor: TLabel;
    CoolTrayIcon1: TCoolTrayIcon;
    Popup_Tray: TPopupMenu;
    TBXItem1: TMenuItem;
    TBXSeparatorItem1: TMenuItem;
    TBXItem2: TMenuItem;
    TBXItem3: TMenuItem;
    TBXSeparatorItem2: TMenuItem;
    TBXItem4: TMenuItem;
    TBXItem5: TMenuItem;
    ActionList1: TActionList;
    acFixPosition: TAction;
    acShowColor: TAction;
    acColorUtil: TAction;
    acAbout: TAction;
    acExit: TAction;
    ImageList_Menu: TImageList;
    acHelp: TAction;
    TBXItem6: TMenuItem;

    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure acFixPositionExecute(Sender: TObject);
    procedure acShowColorExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acColorUtilExecute(Sender: TObject);
    procedure acAboutExecute(Sender: TObject);
    procedure acHelpExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure WMHotkey( Var msg: TWMHotkey ) ;   message WM_HOTKEY;

  protected
    procedure CreateParams( var Params : TCreateParams ); override;

  public
    CaptureUtil : TCaptureUtil;
    procedure Set_Position( ARect : TRect; APt : TPoint );

    procedure CopyToClipboard;
    procedure Set_TopMost(AOnTop: Boolean);

    procedure Register_HotKey;
    procedure UnRegister_HotKey;

    procedure Load_Config;
    procedure Save_Config;
  end;

var
  Main_Form: TMain_Form;

const
  VK_P     = 80;
  VK_FIX   = 192;
  VK_COMMA = 188;
  VK_DOT   = 190;
  VK_SLASH = 191;


implementation
uses
  Util_Frm, Config_Frm, About_Frm;

{$R *.dfm}

{ TForm1 }

procedure TMain_Form.CreateParams(var Params: TCreateParams);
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

procedure TMain_Form.FormMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ReleaseCapture;

  SendMessage( Handle, WM_SYSCOMMAND, $F012, 0 );
end;

procedure TMain_Form.Timer1Timer(Sender: TObject);
var
  pt : TPoint;
  m : TMonitor;
  R, G, B : Byte;
begin
  if not Config.Main_Fix then
  begin
    GetCursorPos( pt );
    m := Screen.MonitorFromPoint( pt );
    Set_Position( m.BoundsRect, Pt );
  end;

  Label_DColor.Caption := ColorToString( CaptureUtil.CurColor );
  Label_HColor.Caption := CaptureUtil.HTMLColor;

  if UtilForm <> nil then
  begin
    with UtilForm do
    begin
      if CheckBox_RealTime.Checked then
      begin
        R := GetRValue( CaptureUtil.CurColor );
        G := GetGValue( CaptureUtil.CurColor );
        B := GetBValue( CaptureUtil.CurColor );

        Label_Red.Caption   := IntToStr( R );
        Label_Green.Caption := IntToStr( G );
        Label_Blue.Caption  := IntToStr( B );

        Bar_Red.Position   := R;
        Bar_Green.Position := G;
        Bar_Blue.Position  := B;

        Panel_Color.Brush.Color := CaptureUtil.CurColor;
      end;
    end;
  end;
end;

procedure TMain_Form.Set_Position(ARect: TRect; APt: TPoint);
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

procedure TMain_Form.FormCreate(Sender: TObject);
begin
  Load_Config;

  Register_HotKey;

  Application.ShowMainForm := False;
  Self.Visible := True;
  ShowWindow( Application.Handle, SW_Hide );


//  ClientWidth  := 150;
//  ClientHeight := 190;

  CaptureUtil := TCaptureUtil.Create;
  CaptureUtil.DestCanvas := PaintBox.Canvas;
  CaptureUtil.Start;

  Set_TopMost( True );
end;

procedure TMain_Form.FormDestroy(Sender: TObject);
begin
  CaptureUtil.Free;

  UnRegister_HotKey;
end;

procedure TMain_Form.CopyToClipboard;
begin
  if GetAsyncKeyState( VK_LCONTROL ) < 0 then
  begin
    if GetAsyncKeyState( VK_F11 ) < 0 then
    begin
      Clipboard.AsText := Label_DColor.Caption;
    end
    else if GetAsyncKeyState( VK_F12 ) < 0 then
    begin
      Clipboard.AsText := Label_HColor.Caption;
    end
    else if GetAsyncKeyState( VK_FIX ) < 0 then
    begin
      acFixPosition.Execute;
    end;
  end;
end;

procedure TMain_Form.acFixPositionExecute(Sender: TObject);
begin
  Config.Main_Fix := TAction( Sender ).Checked;
end;

procedure TMain_Form.acShowColorExecute(Sender: TObject);
begin
  Config.ColorValueVisible := TAction( Sender ).Checked;

  Panel_Color.Visible := Config.ColorValueVisible;

  if Config.ColorValueVisible then
    SetBounds( Left, Top, 150, PaintBox.Height + Panel_Color.Height )
  else
    SetBounds( Left, Top, 150, PaintBox.Height );
end;

procedure TMain_Form.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TMain_Form.Set_TopMost(AOnTop: Boolean);
begin
  if AOnTop then
    SetWindowPos( Handle, HWND_TOPMOST, // 폼을 최상위로...
                  Left, Top, Width, Height,
                  0 )//SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE)
  else
    SetWindowPos( Handle, HWND_NOTOPMOST, // 폼의 최상위 해제...
                 Left, Top, Width, Height,
                 0);
end;

procedure TMain_Form.Register_HotKey;
begin
  if not RegisterHotkey( Handle, 1, MOD_CONTROL, VK_FIX) Then
     ShowMessage('Unable to assign Ctrl-` as hotkey.') ;

  if not RegisterHotkey( Handle, 2, MOD_CONTROL, VK_COMMA) Then
     ShowMessage('Unable to assign Ctrl-, as hotkey.') ;

  if not RegisterHotkey( Handle, 3, MOD_CONTROL, VK_DOT) Then
     ShowMessage('Unable to assign Ctrl-. as hotkey.') ;

  if not RegisterHotkey( Handle, 4, MOD_CONTROL, VK_SLASH) Then
     ShowMessage('Unable to assign Ctrl-/ as hotkey.') ;
end;

procedure TMain_Form.UnRegister_HotKey;
begin
  UnregisterHotKey( Handle, 1 );
  UnregisterHotKey( Handle, 2 );
  UnregisterHotKey( Handle, 3 );
  UnregisterHotKey( Handle, 4 );
end;

procedure TMain_Form.WMHotkey(var msg: TWMHotkey);
begin
  case msg.HotKey of
  1 : acFixPosition.Execute;
  2 : Clipboard.AsText := Label_DColor.Caption;
  3 : Clipboard.AsText := Label_HColor.Caption;
  4 : acShowColor.Execute;
  end;
end;

procedure TMain_Form.Load_Config;
begin
  with Config do
  begin
    acFixPosition.Checked := Main_Fix;

    if Main_Fix then
    begin
      Left := Main_Left;
      Top  := Main_Top;
    end;

    acShowColor.Checked := ColorValueVisible;
    Panel_Color.Visible := Config.ColorValueVisible;

    if Config.ColorValueVisible then
      SetBounds( Left, Top, 150, PaintBox.Height + Panel_Color.Height )
    else
      SetBounds( Left, Top, 150, PaintBox.Height );
  end;
end;

procedure TMain_Form.Save_Config;
begin
  with Config do
  begin
    if Main_Fix then
    begin
      Main_Left := Left;
      Main_Top  := Top;
    end;
  end;
end;

procedure TMain_Form.acColorUtilExecute(Sender: TObject);
begin
  if UtilForm = nil then
  begin
    UtilForm := TUtil_Form.Create( Application );

    UtilForm.Show;
  end
  else
  begin
    UtilForm.Show;

  end;
end;

procedure TMain_Form.acAboutExecute(Sender: TObject);
begin
  Show_AboutForm;
end;

procedure TMain_Form.acHelpExecute(Sender: TObject);
const
  Msg_Help = 'ColorDropper Help' + #13#10#13#10 +
             '위치고정/해제     : Ctrl + `' + #13#10 +
             'Delphi Color 복사 : Ctrl + ,' + #13#10 +
             'HTML Color 복사   : Ctrl + .' + #13#10 +
             '색상값보기/감추기 : Ctrl + /';
begin
  MessageDlg( Msg_Help, mtWarning, [ mbOK ], 0 );
end;

procedure TMain_Form.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Save_Config;
end;

end.
