unit Unit_Utils;

interface
uses
  Windows, Classes, Messages, SysUtils, Graphics;

  function ColorToHTMLColor( Color: TColor ): String;
  function HTMLColorToColor( HTMLColor: String ): TColor;

implementation

function HTMLColorToColor(HTMLColor: String): TColor;
const
  HTMLColorTable: array[0..41] of String = ( 'aqua', 'black', 'blue', 'darkgray', 'fuchsia', 'gray', 'green', 'lime', 'lightgray', 'maroon', 'navy', 'olive', 'purple', 'red', 'silver', 'teal', 'white', 'yellow', 'background', 'activecaption', 'inactivecaption', 'menu', 'window', 'windowframe', 'menutext', 'windowtext', 'captiontext', 'activeborder', 'inactiveborder', 'appworkspace', 'highlight', 'hightlighttext', 'buttonface', 'buttonshadow', 'graytext', 'buttontext', 'inactivecaptiontext', 'buttonhighlight', '3ddkshadow', '3dlight', 'infotext', 'infobackground' );
  SysColorTable: array[0..41] of String = ( 'clAqua', 'clBlack', 'clBlue', 'clDarkGray', 'clFuchsia', 'clGray', 'clGreen', 'clLime', 'clLightGray', 'clMaroon', 'clNavy', 'clOlive', 'clPurple', 'clRed', 'clSilver', 'clTeal', 'clWhite', 'clYellow', 'clBackground', 'clActiveCaption', 'clInactiveCaption', 'clMenu', 'clWindow', 'clWindowFrame', 'clMenuText', 'clWindowText', 'clCaptionText', 'clActiveBorder', 'clInactiveBorder', 'clAppWorkSpace', 'clHighlight', 'clHightlightText', 'clBtnFace', 'clBtnShadow', 'clGrayText', 'clBtnText', 'clInactiveCaptionText', 'clBtnHighlight', 'cl3DDkShadow', 'cl3DLight', 'clInfoText', 'clInfoBk' );
var
  i, R, G, B: Integer;
  S: String;
begin
  Result := clNone;
  S := LowerCase( HTMLColor );
  if S = '' then Exit;

  if S[ 1 ] = '#' then
   begin
     try
       R := StrToInt( '$' + Copy( S, 2, 2 ) );
       G := StrToInt( '$' + Copy( S, 4, 2 ) );
       B := StrToInt( '$' + Copy( S, 6, 2 ) );
     except
       R := 0;
       G := 0;
       B := 0;
     end;
     Result := RGB( R, G, B );
   end
  else
   for i := 0 to 41 do
    if S = HTMLColorTable[ i ] then
     begin
       Result := StringToColor( SysColorTable[ i ] );
       Break;
     end;

end;

function ColorToHTMLColor(Color: TColor): String;
var
  i, RGBColor: Integer;
begin
  Result := '#';
  RGBColor := ColorToRGB( Color );

  i := GetRValue( RGBColor );
  Result := Result + IntToHex( i, 2 );

  i := GetGValue( RGBColor );
  Result := Result + IntToHex( i, 2 );

  i := GetBValue( RGBColor );
  Result := Result + IntToHex( i, 2 );

end;

end.
