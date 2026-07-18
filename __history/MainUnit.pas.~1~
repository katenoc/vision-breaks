unit MainUnit;

interface

uses
  Winapi.Windows, Winapi.Messages, Winapi.MMSystem, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.ExtCtrls, Vcl.Menus;

type
  TfrmMain = class(TForm)
    Timer1: TTimer;
    TimerResume: TTimer;
    TrayIcon1: TTrayIcon;
    PopupMenu1: TPopupMenu;
    mniTestShort: TMenuItem;
    mniTestLong: TMenuItem;
    mniSep1: TMenuItem;
    mniExit: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure TimerResumeTimer(Sender: TObject);
    procedure mniTestShortClick(Sender: TObject);
    procedure mniTestLongClick(Sender: TObject);
    procedure mniExitClick(Sender: TObject);
  private
    FElapsedSeconds: Integer;
    function CreateEyeIcon: HICON;
    procedure ShowBalloon(const Title, Text: string);
    procedure ShowShortBreakReminder;
    procedure ShowLongBreakReminder;
    procedure PlayGentleSound;
    procedure PauseForBreak(DurationSec: Integer);
  public
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

const
  SHORT_BREAK_INTERVAL_SEC = 20 * 60; // przypomnienie o krotkiej przerwie co 20 minut pracy
  LONG_BREAK_INTERVAL_SEC  = 60 * 60; // przypomnienie o dluzszej przerwie po pelnej godzinie pracy
  SHORT_BREAK_DURATION_SEC = 20;      // sama krotka przerwa trwa okolo 20 sekund
  LONG_BREAK_DURATION_SEC  = 5 * 60;  // sama dluzsza przerwa trwa okolo 5 minut

const
  EYE_ICON_SIZE = 32;

function TfrmMain.CreateEyeIcon: HICON;
var
  ColorBmp, MaskBmp: TBitmap;
  IconInfo: TIconInfo;
  x, y: Integer;
  EyeRgn, BottomRgn: HRGN;
const
  KeyColor = clFuchsia; // klucz przezroczystosci tla
begin
  ColorBmp := TBitmap.Create;
  MaskBmp := TBitmap.Create;
  try
    ColorBmp.PixelFormat := pf24bit;
    ColorBmp.Width := EYE_ICON_SIZE;
    ColorBmp.Height := EYE_ICON_SIZE;
    MaskBmp.Monochrome := True;
    MaskBmp.Width := EYE_ICON_SIZE;
    MaskBmp.Height := EYE_ICON_SIZE;

    // tlo (bedzie przezroczyste)
    ColorBmp.Canvas.Brush.Color := KeyColor;
    ColorBmp.Canvas.FillRect(Rect(0, 0, EYE_ICON_SIZE, EYE_ICON_SIZE));

    // galka oka w ksztalcie migdala - czesc wspolna dwoch okregow (vesica piscis),
    // rozciagnieta niemal na cala ikone (28-30 px szerokosci, 20 px wysokosci)
    EyeRgn := CreateEllipticRgn(0, -6, 32, 26);
    BottomRgn := CreateEllipticRgn(0, 6, 32, 38);
    CombineRgn(EyeRgn, EyeRgn, BottomRgn, RGN_AND);
    DeleteObject(BottomRgn);

    ColorBmp.Canvas.Brush.Color := clWhite;
    FillRgn(ColorBmp.Canvas.Handle, EyeRgn, ColorBmp.Canvas.Brush.Handle);
    DeleteObject(EyeRgn);

    // teczowka
    ColorBmp.Canvas.Pen.Color := RGB(70, 150, 90);
    ColorBmp.Canvas.Brush.Color := RGB(70, 150, 90);
    ColorBmp.Canvas.Ellipse(8, 8, 24, 24);

    // zrenica
    ColorBmp.Canvas.Brush.Color := clBlack;
    ColorBmp.Canvas.Ellipse(12, 12, 20, 20);

    // odblask swiatla
    ColorBmp.Canvas.Brush.Color := clWhite;
    ColorBmp.Canvas.Pen.Color := clWhite;
    ColorBmp.Canvas.Ellipse(13, 11, 17, 15);

    // maska przezroczystosci + zamiana koloru klucza na czarny (dla poprawnego XOR)
    for y := 0 to EYE_ICON_SIZE - 1 do
      for x := 0 to EYE_ICON_SIZE - 1 do
        if ColorBmp.Canvas.Pixels[x, y] = KeyColor then
        begin
          MaskBmp.Canvas.Pixels[x, y] := clWhite;
          ColorBmp.Canvas.Pixels[x, y] := clBlack;
        end
        else
          MaskBmp.Canvas.Pixels[x, y] := clBlack;

    FillChar(IconInfo, SizeOf(IconInfo), 0);
    IconInfo.fIcon := True;
    IconInfo.hbmMask := MaskBmp.Handle;
    IconInfo.hbmColor := ColorBmp.Handle;
    Result := CreateIconIndirect(IconInfo);
  finally
    ColorBmp.Free;
    MaskBmp.Free;
  end;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  FElapsedSeconds := 0;

  TrayIcon1.Icon.Handle := CreateEyeIcon;
  TrayIcon1.Hint := 'Przypomnienie o przerwach od komputera';
  TrayIcon1.Visible := True;

  ShowBalloon('Przypomnienie o przerwach',
    'Program dziala w tle. Krotkie przerwy co 20 min, dluzsza po pelnej godzinie.');

  Timer1.Interval := 1000;
  Timer1.Enabled := True;
end;

procedure TfrmMain.PlayGentleSound;
begin
  // SystemAsterisk to jeden z lagodniejszych dzwiekow systemowych Windows
  PlaySound('SystemAsterisk', 0, SND_ALIAS or SND_ASYNC or SND_NODEFAULT);
end;

procedure TfrmMain.ShowBalloon(const Title, Text: string);
begin
  // Windows potrafi wyciszyc kolejny dymek tej samej ikony, jesli nie zostanie
  // ona "odswiezona" (NIM_DELETE + NIM_ADD) - dlatego przelaczamy Visible.
  TrayIcon1.Visible := False;
  TrayIcon1.Visible := True;

  TrayIcon1.BalloonTitle := Title;
  TrayIcon1.BalloonHint := Text;
  TrayIcon1.BalloonFlags := bfInfo;
  TrayIcon1.ShowBalloonHint;
end;

procedure TfrmMain.ShowShortBreakReminder;
begin
  ShowBalloon('Czas na przerwe!',
    'Odejdz od komputera na okolo 20 sekund - odpocznij oczy i rozprostuj sie.');
  PlayGentleSound;
end;

procedure TfrmMain.ShowLongBreakReminder;
begin
  ShowBalloon('Godzina pracy - czas na dluzsza przerwe!',
    'Zrob sobie przerwe na okolo 5 minut. Wstan, przejdz sie, napij wody.');
  PlayGentleSound;
end;

procedure TfrmMain.PauseForBreak(DurationSec: Integer);
begin
  // na czas przerwy zatrzymujemy liczenie czasu pracy, wiec kolejny dymek
  // pojawi sie dopiero po (interwal pracy + czas tej przerwy)
  Timer1.Enabled := False;
  TimerResume.Interval := DurationSec * 1000;
  TimerResume.Enabled := True;
end;

procedure TfrmMain.Timer1Timer(Sender: TObject);
begin
  Inc(FElapsedSeconds);

  // sprawdzenie pelnej godziny najpierw, bo 3600 jest tez wielokrotnoscia 1200
  if FElapsedSeconds mod LONG_BREAK_INTERVAL_SEC = 0 then
  begin
    ShowLongBreakReminder;
    PauseForBreak(LONG_BREAK_DURATION_SEC);
  end
  else if FElapsedSeconds mod SHORT_BREAK_INTERVAL_SEC = 0 then
  begin
    ShowShortBreakReminder;
    PauseForBreak(SHORT_BREAK_DURATION_SEC);
  end;
end;

procedure TfrmMain.TimerResumeTimer(Sender: TObject);
begin
  TimerResume.Enabled := False;
  Timer1.Enabled := True;
end;

procedure TfrmMain.mniTestShortClick(Sender: TObject);
begin
  ShowShortBreakReminder;
end;

procedure TfrmMain.mniTestLongClick(Sender: TObject);
begin
  ShowLongBreakReminder;
end;

procedure TfrmMain.mniExitClick(Sender: TObject);
begin
  TrayIcon1.Visible := False;
  Application.Terminate;
end;

end.
