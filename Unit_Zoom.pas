unit Unit_Zoom;

interface
uses
  Windows, Classes, Messages, Dialogs, Graphics, ExtCtrls;

type
  TOnCapture = procedure ( Sender: TObject; var APoint : TPoint; var ACurColor : TColor ) of object;

  TCaptureUtil = class
  private
    FSrcBmp : TBitmap;
    FTimer : TTimer;
    FCaptureWidth: Integer;
    FCaptureInterval: Integer;
    FCaptureHeight: Integer;
    FDestCanvas: TCanvas;
    FCurColor: TColor;
    FOnCapture: TOnCapture;
    FHTMLColor: String;
    FBValue: Integer;
    FRValue: Integer;
    FGValue: Integer;

    procedure CaptureTimer( Sender : TObject );
    function CenterPos( AWidth, AHeight : Integer ) : TPoint;
    procedure SetRGBValue;

    procedure SetCaptureInterval(const Value: Integer);
    function GetMousePos: TPoint;
    procedure SetCaptureHeight(const Value: Integer);
    procedure SetCaptureWidth(const Value: Integer);
  public
    constructor Create;
    destructor Destroy; override;

    procedure Draw_FocusRect(AWidth, AHeight: Integer; Dest: TCanvas);
    procedure Capture(AWidth, AHeight: Integer; ACanvas : TCanvas);

    procedure Start;
    procedure Stop;
    procedure CopyToClipboard;

    property CaptureWidth : Integer read FCaptureWidth write SetCaptureWidth;
    property CaptureHeight : Integer read FCaptureHeight write SetCaptureHeight;
    property DestCanvas : TCanvas read FDestCanvas write FDestCanvas;
    property CaptureInterval : Integer read FCaptureInterval write SetCaptureInterval default 10;

    property MousePos : TPoint read GetMousePos;
    property CurColor : TColor read FCurColor;
    property HTMLColor : String read FHTMLColor;
    property RValue : Integer read FRValue;
    property GValue : Integer read FGValue;
    property BValue : Integer read FBValue;

    property OnCapture : TOnCapture read FOnCapture write FOnCapture;
  end;


implementation
uses
  Unit_Utils;



{ TCaptureUtil }

constructor TCaptureUtil.Create;
begin
  FRValue := -1;
  FGValue := -1;
  FBValue := -1;

  FCurColor := clNone;
  FHTMLColor := '';

  FCaptureWidth  := 50;
  FCaptureHeight := 50;
  FCaptureInterval := 10;
  FDestCanvas := nil;

  FSrcBmp := TBitmap.Create;
  FSrcBmp.PixelFormat := pf24bit;
  FSrcBmp.Width := FCaptureWidth;
  FSrcBmp.Height:= FCaptureHeight;

  FTimer := TTimer.Create( nil );
  FTimer.Interval := FCaptureInterval;
  FTimer.Enabled  := False;
  FTimer.OnTimer := CaptureTimer;
end;

destructor TCaptureUtil.Destroy;
begin
  FDestCanvas := nil;

  FSrcBmp.Free;
  FTimer.Free;
  inherited;
end;

procedure TCaptureUtil.Capture(AWidth, AHeight: Integer; ACanvas: TCanvas);
const
  CAPTUREBLT = $40000000;
var
 dc: HDC;
 Pt : TPoint;
begin
  dc := GetDc(0);
  if (dc = 0) then
  begin
   exit;
  end;

  Pt := MousePos;

  try
    BitBlt( FSrcBmp.Canvas.Handle,
            0,
            0,
            AWidth,
            AHeight,
            Dc,
            Pt.x - ( AWidth div 2 ),
            Pt.Y - ( AHeight div 2 ),
            SRCCOPY or CAPTUREBLT );

    Draw_FocusRect( AWidth, AHeight, FSrcBmp.Canvas );

    FCurColor  := FSrcBmp.Canvas.Pixels[ FSrcBmp.Width div 2, FSrcBmp.Height div 2 ];
    FHTMLColor := ColorToHTMLColor( FCurColor );
    SetRGBValue;

    if FDestCanvas <> nil then
      FDestCanvas.StretchDraw( FDestCanvas.ClipRect, FSrcBmp );
 finally
   ReleaseDc(0, dc);
 end;

 if Assigned( FOnCapture ) then FOnCapture( Self, Pt, FCurColor );
end;

procedure TCaptureUtil.Draw_FocusRect(AWidth, AHeight: Integer;
  Dest: TCanvas);
var
  x, y : Integer;
  R1, R2 : TRect;
begin
  x := AWidth div 2;
  y := AHeight div 2;

  R1 := Rect( x - 5, y - 5, x + 5, y + 5 );
  R2 := Rect( x - 4, y - 4, x + 4, Y + 4 );

  with Dest do
  begin
    Pen.Color := clRed;
    Brush.Style := bsClear;
    Rectangle( R1 );
    Pen.Color := clWhite;
    Rectangle( R2 );
    Pen.Color := clBlack;
    Rectangle( ClipRect );
  end;
end;

procedure TCaptureUtil.Start;
begin
  FTimer.Enabled := True;
end;

procedure TCaptureUtil.Stop;
begin
  FTimer.Enabled := False;
end;

procedure TCaptureUtil.SetCaptureInterval(const Value: Integer);
begin
  FCaptureInterval := Value;
  FTimer.Interval := FCaptureInterval;
end;

procedure TCaptureUtil.CaptureTimer(Sender: TObject);
begin
  Capture( FCaptureWidth, FCaptureHeight, FDestCanvas );
end;

function TCaptureUtil.GetMousePos: TPoint;
begin
  GetCursorPos( Result );
end;

procedure TCaptureUtil.SetCaptureHeight(const Value: Integer);
begin
  FCaptureHeight := Value;
  FSrcBmp.Width := FCaptureHeight;
end;

procedure TCaptureUtil.SetCaptureWidth(const Value: Integer);
begin
  FCaptureWidth := Value;
  FSrcBmp.Height := FCaptureHeight;
end;

function TCaptureUtil.CenterPos(AWidth, AHeight: Integer): TPoint;
begin

end;

procedure TCaptureUtil.CopyToClipboard;
const
  VK_P = 80;
begin
  if GetAsyncKeyState( VK_LCONTROL ) < 0 then
    if GetAsyncKeyState( VK_F12 ) < 0 then
    begin
//      Caption := ColorToString( CaptureUtil.CurColor );
    end;
end;

procedure TCaptureUtil.SetRGBValue;
begin
  FRValue := GetRValue( FCurColor );
  FGValue := GetGValue( FCurColor );
  FBValue := GetBValue( FCurColor );
end;

end.
