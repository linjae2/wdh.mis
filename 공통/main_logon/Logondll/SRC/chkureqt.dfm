object CHKFREQT: TCHKFREQT
  Left = 163
  Top = 66
  Width = 665
  Height = 585
  BorderIcons = []
  Caption = 'CHKFREQT--진료요청 미처리 확인'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = '굴림체'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 16
  object Label1: TLabel
    Left = 104
    Top = 8
    Width = 283
    Height = 16
    Caption = '아래 표시된환자의 처리가 지연되어'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 104
    Top = 30
    Width = 275
    Height = 19
    Caption = '진료부서의 진료가 어려우니'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -19
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 104
    Top = 56
    Width = 258
    Height = 16
    Caption = '빨리 처리하여 주시기 바랍니다!'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -16
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Image1: TImage
    Left = 28
    Top = 16
    Width = 40
    Height = 44
    AutoSize = True
  end
  object UltraGridREQT: TUltraGrid
    Left = 1
    Top = 80
    Width = 655
    Height = 478
    ColCount = 2
    FixedCols = 0
    RowCount = 30
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 0
    FixedAlignment = taCenter
    Title = '환자번호|원무과 미처리 요청내역'
    ColWidths = (
      110
      522)
  end
  object BitBtnEXIT: TBitBtn
    Left = 505
    Top = 17
    Width = 133
    Height = 41
    Caption = '종   료'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnClick = BitBtnEXITClick
  end
  object Timer1: TTimer
    Interval = 20000
    OnTimer = Timer1Timer
    Left = 472
  end
  object Timer2: TTimer
    Interval = 200
    OnTimer = Timer2Timer
    Left = 504
  end
end
