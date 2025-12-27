object GA5201S: TGA5201S
  Left = 364
  Top = 211
  BorderStyle = bsSingle
  Caption = 'GA5201S '#48512#49436#48324#44540#53468#51077#47141#48143#44221#51312#48708#49888#52397
  ClientHeight = 272
  ClientWidth = 727
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 727
    Height = 272
    Align = alClient
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 0
      Top = 5
      Width = 728
      Height = 268
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object pl_Input: TPanel
        Left = 0
        Top = 95
        Width = 726
        Height = 172
        BevelInner = bvLowered
        TabOrder = 0
        object Label1: TLabel
          Left = 11
          Top = 13
          Width = 60
          Height = 13
          Caption = #44540#53468#44396#48516
        end
        object Label2: TLabel
          Left = 192
          Top = 13
          Width = 30
          Height = 13
          Caption = #49324#50976
        end
        object Label19: TLabel
          Left = 11
          Top = 84
          Width = 90
          Height = 13
          Caption = #44221#51312#48156#49373#51068#51088
        end
        object Label9: TLabel
          Left = 493
          Top = 86
          Width = 30
          Height = 13
          Caption = #51068#44036
        end
        object Label13: TLabel
          Left = 385
          Top = 87
          Width = 68
          Height = 13
          Caption = #49440#53469#51068#49688':'
        end
        object Label5: TLabel
          Left = 346
          Top = 50
          Width = 30
          Height = 13
          Caption = #44620#51648
        end
        object Label4: TLabel
          Left = 192
          Top = 50
          Width = 30
          Height = 13
          Caption = #48512#53552
        end
        object Label3: TLabel
          Left = 11
          Top = 50
          Width = 62
          Height = 13
          Caption = #44592'    '#44036
        end
        object Label8: TLabel
          Left = 11
          Top = 118
          Width = 62
          Height = 13
          Caption = #51201'    '#50836
        end
        object DTP2: TDateTimePicker
          Left = 106
          Top = 80
          Width = 113
          Height = 21
          Date = 36441.000000000000000000
          Time = 36441.000000000000000000
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 10
          OnChange = DTP2Change
          OnEnter = DTP2Enter
        end
        object DBEdit1: TDBEdit
          Left = 106
          Top = 80
          Width = 95
          Height = 21
          DataField = 'OCC_DTE'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 2
        end
        object DTP6: TDateTimePicker
          Left = 226
          Top = 45
          Width = 113
          Height = 21
          Date = 38139.000000000000000000
          Time = 38139.000000000000000000
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 12
          OnChange = DTP6Change
          OnEnter = DTP6Enter
        end
        object DTP3: TDateTimePicker
          Left = 78
          Top = 45
          Width = 113
          Height = 21
          Date = 38139.000000000000000000
          Time = 38139.000000000000000000
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 11
          OnChange = DTP3Change
          OnEnter = DTP3Enter
        end
        object dblcbx_003: TDBLookupComboBox
          Left = 78
          Top = 9
          Width = 113
          Height = 21
          DataField = 'CLS_CD'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GADMCOS.DS003
          ParentFont = False
          TabOrder = 0
          OnCloseUp = dblcbx_003CloseUp
        end
        object dblcbx_003r: TDBLookupComboBox
          Left = 225
          Top = 9
          Width = 335
          Height = 21
          DataField = 'RSN_CD'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'RSN_CD'
          ListField = 'RSN_NM'
          ListSource = GADMCOS.DS003r
          ParentFont = False
          TabOrder = 1
          OnClick = dblcbx_003rClick
        end
        object CListBox1: TCheckListBox
          Left = 566
          Top = 8
          Width = 133
          Height = 149
          TabStop = False
          OnClickCheck = CListBox1ClickCheck
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          ParentFont = False
          Style = lbOwnerDrawFixed
          TabOrder = 7
          OnDrawItem = CListBox1DrawItem
        end
        object bbt_inserDate: TBitBtn
          Left = 384
          Top = 44
          Width = 138
          Height = 25
          Caption = #44592#44036#49440#53469
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          OnClick = bbt_inserDateClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333333333333333333333333333333333333333333333333333333333
            3333333333333333333333333333333333333333333FF3333333333333003333
            3333333333773FF3333333333309003333333333337F773FF333333333099900
            33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
            99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
            33333333337F3F77333333333309003333333333337F77333333333333003333
            3333333333773333333333333333333333333333333333333333333333333333
            3333333333333333333333333333333333333333333333333333}
          Layout = blGlyphRight
          NumGlyphs = 2
        end
        object DBEdit5: TDBEdit
          Left = 457
          Top = 83
          Width = 30
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'DTE_CNT'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 8
        end
        object DBEdit4: TDBEdit
          Left = 78
          Top = 114
          Width = 285
          Height = 21
          DataField = 'REM'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 6
        end
        object dbed_EDTE: TDBEdit
          Left = 226
          Top = 45
          Width = 95
          Height = 21
          DataField = 'EDTE'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 4
          OnEnter = dbed_EDTEEnter
          OnExit = dbed_EDTEExit
        end
        object dbed_SDTE: TDBEdit
          Left = 78
          Top = 45
          Width = 95
          Height = 21
          DataField = 'SDTE'
          DataSource = DS1
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 3
          OnEnter = dbed_SDTEEnter
          OnExit = dbed_SDTEExit
        end
        object chk1: TCheckBox
          Left = 11
          Top = 142
          Width = 82
          Height = 17
          Caption = #44208#51116#50668#48512
          TabOrder = 9
        end
        object Memo1: TMemo
          Left = 552
          Top = 56
          Width = 137
          Height = 105
          ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
          Lines.Strings = (
            'Memo1')
          TabOrder = 13
          Visible = False
        end
      end
      object Panel2: TPanel
        Left = 2
        Top = 6
        Width = 724
        Height = 49
        TabOrder = 1
        object Label10: TLabel
          Left = 11
          Top = 16
          Width = 38
          Height = 13
          Caption = #49457' '#47749
        end
        object Label85: TLabel
          Left = 160
          Top = 16
          Width = 60
          Height = 13
          Caption = #44060#51064#48264#54840
        end
        object Label12: TLabel
          Left = 292
          Top = 16
          Width = 38
          Height = 13
          Caption = #48512' '#49436
        end
        object Label21: TLabel
          Left = 531
          Top = 16
          Width = 90
          Height = 13
          Caption = #50896#45236#51204#54868#48264#54840
        end
        object ed_ID: TEdit
          Left = 219
          Top = 12
          Width = 55
          Height = 21
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 2
          Visible = False
        end
        object dbeb_NM: TDBEdit
          Left = 50
          Top = 12
          Width = 100
          Height = 21
          TabStop = False
          DataField = 'NM'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 0
          OnChange = dbeb_NMChange
          OnKeyDown = dbeb_NMKeyDown
        end
        object dbed_ID: TDBEdit
          Left = 220
          Top = 12
          Width = 57
          Height = 21
          Color = clSilver
          DataField = 'ID'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
        end
        object dbed_DEPT: TDBEdit
          Left = 333
          Top = 12
          Width = 182
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'Lu_DEPT_CD'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
        object dbed_INTEL: TDBEdit
          Left = 622
          Top = 12
          Width = 86
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'INTEL'
          DataSource = DSnm
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          ReadOnly = True
          TabOrder = 4
        end
      end
    end
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 200
      Height = 16
      BevelOuter = bvNone
      Caption = #44060#51064#48324' '#44540#53468#51312#54924' '#48143' '#51077#47141
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object bbt_Clear: TBitBtn
      Left = 11
      Top = 68
      Width = 90
      Height = 25
      Caption = '&Clear'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_ClearClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFFFFFFFBFBFBFFFFFFFFFFFFFBFBFBFFFFFFF000000000000FFFFFFBFBFBF
        FFFFFFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFFFFF
        FFBFBFBFFFFFFFBFBFBFFFFFFFFFFFFF000000FFFF00000000FFFFFFFFFFFFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFF
        FFFFFFBFBFBFFFFFFFBFBFBF000000FFFF007F7F00000000BFBFBFFFFFFFFFFF
        FFBFBFBFBFBFBF000000BFBFBF000000000000000000000000000000000000FF
        FFFFFFFFFFBFBFBF000000FFFF007F7F007F7F00000000000000000000BFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BFFFFFFF000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF7F7F7F7F7F7F7F7F7F
        000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFF0000000000007F7F7F7F7F7F7F7F7F000000FF
        FF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFBFBFBFBFBFBF0000007F7F000000007F7F7F7F7F7F000000FFFF007F7F
        7F7F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF00000000
        0000000000000000FFFF007F7F000000007F7F7F000000FFFF000000007F7F00
        000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF007F7F00000000000000FFFF007F7F007F7F00000000BF
        BFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF007F7F007F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFF
        FFBFBFBFBFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF007F
        7F007F7F7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF0000007F7F007F7F7F7F7F
        7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF7F7F7F7F7F7F7F7F7F
        7F7F7F000000FFFF007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F000000FFFF00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000
        00000000000000FFFFFFFFFFFFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_input: TBitBtn
      Left = 101
      Top = 68
      Width = 90
      Height = 25
      Caption = #52628#44032'(&N)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_inputClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_save: TBitBtn
      Left = 191
      Top = 68
      Width = 90
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_saveClick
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
    object bbt_delete: TBitBtn
      Left = 281
      Top = 68
      Width = 90
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = bbt_deleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333FF3333333333333003333333333333377F33333333333307
        733333FFF333337773333C003333307733333777FF333777FFFFC0CC03330770
        000077777FF377777777C033C03077FFFFF077FF77F777FFFFF7CC00000F7777
        777077777777777777773CCCCC00000000003777777777777777333330030FFF
        FFF03333F77F7F3FF3F7333C0C030F00F0F03337777F7F77373733C03C030FFF
        FFF03377F77F7F3F333733C03C030F0FFFF03377F7737F733FF733C000330FFF
        0000337777F37F3F7777333CCC330F0F0FF0333777337F737F37333333330FFF
        0F03333333337FFF7F7333333333000000333333333377777733}
      NumGlyphs = 2
    end
    object bbt_close: TBitBtn
      Left = 371
      Top = 68
      Width = 90
      Height = 25
      Caption = #51333#47308'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = bbt_closeClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFFFFFFFBFBFBFFFFFFFFFFFFFBFBFBFFFFFFF000000000000FFFFFFBFBFBF
        FFFFFFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFFFFF
        FFBFBFBFFFFFFFBFBFBFFFFFFFFFFFFF000000FFFF00000000FFFFFFFFFFFFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFF
        FFFFFFBFBFBFFFFFFFBFBFBF000000FFFF007F7F00000000BFBFBFFFFFFFFFFF
        FFBFBFBFBFBFBF000000BFBFBF000000000000000000000000000000000000FF
        FFFFFFFFFFBFBFBF000000FFFF007F7F007F7F00000000000000000000BFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BFFFFFFF000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF7F7F7F7F7F7F7F7F7F
        000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFF0000000000007F7F7F7F7F7F7F7F7F000000FF
        FF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFBFBFBFBFBFBF0000007F7F000000007F7F7F7F7F7F000000FFFF007F7F
        7F7F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF00000000
        0000000000000000FFFF007F7F000000007F7F7F000000FFFF000000007F7F00
        000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF007F7F00000000000000FFFF007F7F007F7F00000000BF
        BFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF007F7F007F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFF
        FFBFBFBFBFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF007F
        7F007F7F7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF0000007F7F007F7F7F7F7F
        7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF7F7F7F7F7F7F7F7F7F
        7F7F7F000000FFFF007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F000000FFFF00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000
        00000000000000FFFFFFFFFFFFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbn_find: TBitBtn
      Left = 535
      Top = 66
      Width = 90
      Height = 25
      Caption = #51312#54924
      Enabled = False
      TabOrder = 7
      Visible = False
      OnClick = bbt_findClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
        0000333377777777777733330FFFFFFFFFF033337F3FFF3F3FF733330F000F0F
        00F033337F777373773733330FFFFFFFFFF033337F3FF3FF3FF733330F00F00F
        00F033337F773773773733330FFFFFFFFFF033337FF3333FF3F7333300FFFF00
        F0F03333773FF377F7373330FB00F0F0FFF0333733773737F3F7330FB0BF0FB0
        F0F0337337337337373730FBFBF0FB0FFFF037F333373373333730BFBF0FB0FF
        FFF037F3337337333FF700FBFBFB0FFF000077F333337FF37777E0BFBFB000FF
        0FF077FF3337773F7F37EE0BFB0BFB0F0F03777FF3733F737F73EEE0BFBF00FF
        00337777FFFF77FF7733EEEE0000000003337777777777777333}
      NumGlyphs = 2
    end
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 248
    Top = 215
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 535
    Top = 218
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 420
    Top = 215
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT'
      'WHERE ID = :ID')
    Left = 205
    Top = 215
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmINTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSetnmLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSetnmLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSetnmRET_DTE: TStringField
      FieldName = 'RET_DTE'
    end
    object CDSetnmCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    BeforePost = CDSet1BeforePost
    AfterScroll = CDSet1AfterScroll
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT  *, '#39'0'#39' NM  FROM GAWRKSAT')
    Left = 381
    Top = 215
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1SDTE: TStringField
      Tag = 1
      DisplayLabel = #44540#53468#49884#51089#51068
      FieldName = 'SDTE'
      OnChange = CDSet1SDTEChange
      EditMask = '!9999-99-99;0; '
    end
    object CDSet1EDTE: TStringField
      Tag = 2
      DisplayLabel = #44540#53468#51333#47308#51068
      FieldName = 'EDTE'
      OnChange = CDSet1EDTEChange
      EditMask = '!9999-99-99;0; '
    end
    object CDSet1CLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
    object CDSet1RSN_CD: TStringField
      FieldName = 'RSN_CD'
    end
    object CDSet1REM: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'REM'
      Size = 100
    end
    object CDSet1OCC_DTE: TStringField
      Tag = 3
      DisplayLabel = #44221#51312#48156#49373#51068#51088
      FieldName = 'OCC_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet1MONY: TFloatField
      FieldName = 'MONY'
    end
    object CDSet1BOKJI_YN: TStringField
      FieldName = 'BOKJI_YN'
    end
    object CDSet1Lu_CLS_CD: TStringField
      DisplayLabel = #44540#53468#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet003
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_RSN_CD: TStringField
      DisplayLabel = #44540#53468#49324#50976
      FieldKind = fkLookup
      FieldName = 'Lu_RSN_CD'
      LookupDataSet = GADMCOS.CDSet003r
      LookupKeyFields = 'RSN_CD'
      LookupResultField = 'RSN_NM'
      KeyFields = 'RSN_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1DTE_CNT: TBCDField
      DisplayLabel = #44540#53468#51068#49688
      FieldName = 'DTE_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1ACPTNO: TStringField
      FieldName = 'ACPTNO'
    end
    object CDSet1A_YN: TStringField
      FieldName = 'A_YN'
    end
    object CDSet1A_ID: TStringField
      FieldName = 'A_ID'
    end
    object CDSet1B_YN: TStringField
      FieldName = 'B_YN'
    end
    object CDSet1B_ID: TStringField
      FieldName = 'B_ID'
    end
    object CDSet1YN: TStringField
      FieldName = 'YN'
      Size = 1
    end
    object CDSet1WORD_YN: TStringField
      FieldName = 'WORD_YN'
    end
    object CDSet1TRIP_PURPOSE: TStringField
      FieldName = 'TRIP_PURPOSE'
    end
    object CDSet1TRIP_PLACE: TStringField
      FieldName = 'TRIP_PLACE'
    end
    object CDSet1TRIP_CAR: TStringField
      FieldName = 'TRIP_CAR'
    end
    object CDSet1TRIP_COST: TStringField
      FieldName = 'TRIP_COST'
    end
    object CDSet1GW_STEP: TStringField
      FieldName = 'GW_STEP'
      FixedChar = True
      Size = 1
    end
    object CDSet1GW_DOCID: TStringField
      FieldName = 'GW_DOCID'
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet3BeforePost
    Parameters = <>
    SQL.Strings = (
      
        'SELECT A.* , CODNAME FROM GAWRKSDT A , (SELECT CCD,CODNAME FROM ' +
        'CCCODEST) B'
      'WHERE A.CLS_CD *= B.CCD'
      'AND ID = '#39'99999'#39)
    Left = 498
    Top = 218
    object CDSet3ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet3DTE: TStringField
      FieldName = 'DTE'
      Size = 10
    end
    object CDSet3SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet3CLS_CD: TStringField
      FieldName = 'CLS_CD'
      Size = 5
    end
    object CDSet3EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet3EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet3YN: TStringField
      FieldName = 'YN'
      Size = 1
    end
    object CDSet3CODNAME: TStringField
      FieldName = 'CODNAME'
      Size = 100
    end
  end
end
