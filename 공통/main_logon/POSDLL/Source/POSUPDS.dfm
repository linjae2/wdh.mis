object POSFPDS: TPOSFPDS
  Left = 442
  Top = 173
  Width = 564
  Height = 607
  ActiveControl = Edit1
  Caption = 'POSFPDS - '#51088#47308#49892' '#46321#47197
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    Left = 0
    Top = 154
    Width = 556
    Height = 388
    Align = alClient
    Color = 14876413
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 2000
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 556
    Height = 154
    Align = alTop
    TabOrder = 1
    object LabelFileName: TLabel
      Left = 99
      Top = 102
      Width = 414
      Height = 21
      AutoSize = False
      Color = clMoneyGreen
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Panel2: TPanel
      Left = 18
      Top = 9
      Width = 77
      Height = 23
      Caption = #44172#49884#51068
      TabOrder = 3
    end
    object Panel4: TPanel
      Left = 18
      Top = 33
      Width = 77
      Height = 23
      Caption = #44172#49884#51333#47308#51068
      TabOrder = 4
    end
    object Panel3: TPanel
      Left = 18
      Top = 78
      Width = 77
      Height = 23
      Caption = #51228#47785
      TabOrder = 5
    end
    object Panel6: TPanel
      Left = 18
      Top = 126
      Width = 77
      Height = 23
      Caption = #45236#50857
      TabOrder = 6
    end
    object DateTimePicker1: TDateTimePicker
      Left = 99
      Top = 10
      Width = 140
      Height = 20
      Date = 35846.456179050920000000
      Time = 35846.456179050920000000
      DateFormat = dfLong
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object DateTimePicker2: TDateTimePicker
      Left = 99
      Top = 34
      Width = 140
      Height = 20
      Date = 35846.456198148150000000
      Time = 35846.456198148150000000
      DateFormat = dfLong
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object Edit1: TEdit
      Left = 99
      Top = 78
      Width = 447
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 50
      ParentFont = False
      TabOrder = 2
    end
    object CheckBox1: TCheckBox
      Left = 99
      Top = 57
      Width = 101
      Height = 17
      Caption = #44592#44036' '#47564#47308' '#50630#51020
      Checked = True
      State = cbChecked
      TabOrder = 7
      OnClick = CheckBox1Click
    end
    object Panel5: TPanel
      Left = 18
      Top = 102
      Width = 77
      Height = 23
      Caption = #52392#48512
      TabOrder = 8
    end
    object BitBtn3: TBitBtn
      Left = 516
      Top = 101
      Width = 31
      Height = 23
      Hint = #52392#48512' '#54028#51068' '#49440#53469
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      OnClick = BitBtn3Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
    end
  end
  object Panel7: TPanel
    Left = 0
    Top = 542
    Width = 556
    Height = 38
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      556
      38)
    object BitBtn1: TBitBtn
      Left = 358
      Top = 3
      Width = 96
      Height = 33
      Anchors = [akTop, akRight]
      Caption = #44544#50732#47532#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
        7700333333337777777733333333008088003333333377F73377333333330088
        88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
        000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
        FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
        99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 453
      Top = 3
      Width = 96
      Height = 33
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = #51333#47308#54616#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtn2Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00388888888877
        F7F787F8888888888333333F00004444400888FFF444448888888888F333FF8F
        000033334D5007FFF4333388888888883338888F0000333345D50FFFF4333333
        338F888F3338F33F000033334D5D0FFFF43333333388788F3338F33F00003333
        45D50FEFE4333333338F878F3338F33F000033334D5D0FFFF43333333388788F
        3338F33F0000333345D50FEFE4333333338F878F3338F33F000033334D5D0FFF
        F43333333388788F3338F33F0000333345D50FEFE4333333338F878F3338F33F
        000033334D5D0EFEF43333333388788F3338F33F0000333345D50FEFE4333333
        338F878F3338F33F000033334D5D0EFEF43333333388788F3338F33F00003333
        4444444444333333338F8F8FFFF8F33F00003333333333333333333333888888
        8888333F00003333330000003333333333333FFFFFF3333F00003333330AAAA0
        333333333333888888F3333F00003333330000003333333333338FFFF8F3333F
        0000}
      NumGlyphs = 2
    end
  end
  object OpenDialog: TOpenDialog
    Filter = 
      #47784#46304' '#54028#51068'(*.*)|*.*|'#53581#49828#53944' '#54028#51068'(*.txt)|*.txt;*.prn;*.bkg|Microsoft Excel '#54028 +
      #51068'(*.xls)|*.xl*|'#54984#48124#51221#51020'(*.GUL)|*.gul|'#44536#47548' '#54028#51068'(*.bmp)|*.bmp|CSV('#49788#54364#47196' '#48516#47532')|' +
      '*.csv'
    Left = 259
    Top = 25
  end
end
