object frmMain: TfrmMain
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Przerwy od komputera'
  ClientHeight = 100
  ClientWidth = 200
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 24
    Top = 24
  end
  object TimerResume: TTimer
    Enabled = False
    OnTimer = TimerResumeTimer
    Left = 56
    Top = 24
  end
  object TrayIcon1: TTrayIcon
    PopupMenu = PopupMenu1
    Visible = True
    Left = 88
    Top = 24
  end
  object PopupMenu1: TPopupMenu
    Left = 24
    Top = 80
    object mniTestShort: TMenuItem
      Caption = 'Testuj krotka przerwe (20 s)'
      OnClick = mniTestShortClick
    end
    object mniTestLong: TMenuItem
      Caption = 'Testuj dluga przerwe (5 min)'
      OnClick = mniTestLongClick
    end
    object mniSep1: TMenuItem
      Caption = '-'
    end
    object mniExit: TMenuItem
      Caption = 'Zakoncz'
      OnClick = mniExitClick
    end
  end
end
