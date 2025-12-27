object GB3200S: TGB3200S
  Left = 380
  Top = 183
  BorderStyle = bsSingle
  Caption = 'GB3200S-'#52293#51076#54924#44228#45800#50948#48324' '#51064#44148#48708#47749#49464#49436' '#48143' '#53685#44228
  ClientHeight = 299
  ClientWidth = 402
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 4
    Top = 48
    Width = 108
    Height = 24
    Alignment = taCenter
    AutoSize = False
    Caption = #52293#51076#54924#44228#45800#50948
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Layout = tlCenter
  end
  object Label3: TLabel
    Left = 11
    Top = 117
    Width = 70
    Height = 13
    Caption = #44553#50668#51648#44553#51068
  end
  object Label9: TLabel
    Left = 193
    Top = 115
    Width = 14
    Height = 13
    Caption = #8764
  end
  object Label1: TLabel
    Left = 4
    Top = 82
    Width = 108
    Height = 24
    Alignment = taCenter
    AutoSize = False
    Caption = #51649'   '#51333
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Layout = tlCenter
  end
  object cbx_CostNm: TComboBox
    Left = 115
    Top = 49
    Width = 172
    Height = 21
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeMode = imSHanguel
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    ParentFont = False
    TabOrder = 0
    OnKeyPress = cbx_CostNmKeyPress
  end
  object Panel2: TPanel
    Left = 0
    Top = 231
    Width = 402
    Height = 49
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 4
    object bbt_Exit: TBitBtn
      Left = 306
      Top = 6
      Width = 86
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 0
      OnClick = bbt_ExitClick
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
    object bbt_Print: TBitBtn
      Left = 211
      Top = 6
      Width = 86
      Height = 34
      Caption = #51064#49604'(&P)'
      TabOrder = 1
      OnClick = bbt_PrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object bbt_Preview: TBitBtn
      Left = 116
      Top = 6
      Width = 86
      Height = 34
      Caption = #48120#47532#48372#44592
      TabOrder = 2
      OnClick = bbt_PrintClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
        000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
        0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
        FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
        FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
        FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
        00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
      Spacing = 2
    end
    object BitBtn1: TBitBtn
      Left = 15
      Top = 6
      Width = 98
      Height = 34
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object dtp_ymd_To: TDateTimePicker
    Left = 87
    Top = 113
    Width = 100
    Height = 21
    Date = 36333.446361805550000000
    Time = 36333.446361805550000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 2
  end
  object dtp_ymd_From: TDateTimePicker
    Left = 213
    Top = 113
    Width = 100
    Height = 21
    Date = 36333.446361805550000000
    Time = 36333.446361805550000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 3
  end
  object cbx_JobNm: TComboBox
    Left = 115
    Top = 82
    Width = 172
    Height = 21
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ImeMode = imSHanguel
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    ParentFont = False
    TabOrder = 1
    Visible = False
    OnKeyPress = cbx_JobNmKeyPress
  end
  object dblcbx_Jobtype: TDBLookupComboBox
    Left = 115
    Top = 82
    Width = 177
    Height = 21
    DropDownRows = 20
    ImeName = #54620#44397#50612'('#54620#44544')'
    KeyField = 'CCD'
    ListField = 'CODNAME'
    ListSource = DS_Jobtype
    TabOrder = 5
  end
  object rg_Jobtype1: TRadioGroup
    Left = 0
    Top = 0
    Width = 402
    Height = 43
    Align = alTop
    Caption = #51312#54924#51649#51333
    Columns = 5
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      #51204'  '#52404
      #51068#48152#51649
      #51204#44277#51032
      #44368#49688#51649
      #45800#49884#44036)
    ParentFont = False
    TabOrder = 6
    OnClick = rg_Jobtype1Click
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 280
    Width = 402
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 142
    Width = 402
    Height = 89
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 8
    object rg_Print_Cls: TRadioGroup
      Left = 2
      Top = 2
      Width = 154
      Height = 85
      Align = alLeft
      Caption = #52636#47141#44396#48516
      ItemIndex = 0
      Items.Strings = (
        #47749#49464
        #54633#44228)
      TabOrder = 0
    end
    object GroupBox1: TGroupBox
      Left = 156
      Top = 2
      Width = 244
      Height = 85
      Align = alRight
      TabOrder = 1
      object Label4: TLabel
        Left = 23
        Top = 22
        Width = 56
        Height = 13
        Caption = #51648#44553#53076#46300
      end
      object Label6: TLabel
        Left = 23
        Top = 56
        Width = 56
        Height = 13
        Caption = #51648#44553#48337#50896
      end
      object dblcbx_Pycd: TDBLookupComboBox
        Left = 85
        Top = 18
        Width = 120
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ListSource = GBDMS.DS_Py_Kind
        ParentFont = False
        TabOrder = 0
      end
      object dblcbx_Hospi_Cls: TDBLookupComboBox
        Left = 85
        Top = 48
        Width = 120
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource101
        ParentFont = False
        TabOrder = 1
      end
    end
    object Memo1: TMemo
      Left = 32
      Top = 32
      Width = 353
      Height = 41
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 2
      Visible = False
    end
  end
  object DS_Jobtype: TDataSource
    DataSet = CDSet_Jobtype
    Left = 348
    Top = 38
  end
  object CDSet_Jobtype: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select'
      
        '        A.JOBTYPE1_CD                 as          JOBTYPE1_CD,  ' +
        '                            --*'#51649#51333#44396#48516'*/'
      
        '        A.POSRK_CD                    as          POSRK_CD,     ' +
        '                            --*'#51649#44553#53076#46300'*/'
      
        '        A.ID                          as          ID,           ' +
        '                            --*'#44060#51064#48264#54840'*/'
      
        '        A.JOBTYPE_CD                  as          JOBTYPE_CD,   ' +
        '                            --*'#51649#51333#53076#46300'*/'
      
        '        A.NM                          as          NM,           ' +
        '                            --*'#49457#47749'*/'
      
        '        A.COST_UNT_CD                 as          COST_UNT_CD,  ' +
        '                            --*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'
      
        '        A.NEW_PYSTEP                  as          NEW_PYSTEP,   ' +
        '                            --*'#52572#49888#54840#48393'*/'
      
        '        A.SSN                         as          SSN,          ' +
        '                            --*'#51452#48124#46321#47197#48264#54840'*/'
      
        '        A.IN_HOSPI_DT                 as          IN_HOSPI_DT,  ' +
        '                            --*'#51077#49324#51068#51088'*/'
      
        '        A.PY_BNK_CD1                  as          PY_BNK_CD1,   ' +
        '                            --*'#51648#44553#51008#54665#53076#46300'1*/'
      
        '        A.PY_BOOK_1                   as          PY_BOOK_1,    ' +
        '                            --*'#44553#50668#51060#52404#53685#51109#48264#54840'1*/'
      
        '        isnull(D.ITM_MN,0)            as          MIDDLE_MN,    ' +
        '                            --*'#51473#54617#54617#51088#44552'*/'
      
        '        isnull(E.ITM_MN,0)            as          HIGH_MN,      ' +
        '                            --*'#44256#44368#54617#51088#44552'*/'
      
        '        A.LFUND_DEDCD                 as          LFUND_DEDCD,  ' +
        '                            --*'#51109#44592#48156#51204#44592#44552#53076#46300'*/'
      
        '        A.BNKLN_DEDCD                 as          BNKLN_DEDCD,  ' +
        '                            --*'#51008#54665#45824#52636#44552#53076#46300'*/'
      
        '        isnull(C.ITM_MN,0)            as          DON_MN,       ' +
        '                            --*'#44592#49689#49324#48708'*/'
      
        '        isnull(A.TEACH_NUM,0)*600     as          TEACH_NUM600, ' +
        '                            --*'#44368#50896#44277#51228#44396#51340#49688'*600*/'
      
        '        B.SVG_CLS                     as          SVG_CLS,      ' +
        '                            --*'#51200#52629#44396#48516'*/'
      
        '        B.BNK_CD                      as          BNK_CD,       ' +
        '                            --*'#51008#54665#48372#54744#54924#49324#53076#46300'*/'
      
        '        B.ACCNO                       as          ACCNO,        ' +
        '                            --*'#44396#51340#48264#54840'*/'
      
        '        convert(numeric,isnull(B.PY_YR,'#39'0'#39'))           as       ' +
        '   PY_YR,                                    --*'#48520#51077#45380#49688'*/'
      
        '        B.PY_SDT                      as          PY_SDT,       ' +
        '                            --*'#48520#51077#44060#49884#51068#51088'*/'
      
        '        B.EDT                         as          EDT,          ' +
        '                            --*'#48520#51077#47564#44592#51068#51088'*/'
      
        '        isnull(B.YR_PY_MONY,0)        as          YR_PY_MONY,   ' +
        '                            --*'#45380#44036#48520#51077#50529'*/'
      
        '        isnull(B.MN_PY_MONY,0)        as          MN_PY_MONY,   ' +
        '                            --*'#50900#48520#51077#50529'*/'
      
        '        A.UNFEE_DEDCD                 as          UNFEE_DEDCD,  ' +
        '                            --*'#45432#51312#54924#48708#53076#46300'*/'
      
        '        A.SPSE                        as          SPSE,         ' +
        '                            --*'#48176#50864#51088'*/'
      
        '        A.DTAX_SPRT                   as          DTAX_SP,      ' +
        '                            --*'#49464#44277#51228#48512#50577#44032#51313'*/'
      
        '        A.SPRT                        as          SPRT          ' +
        '                            --*'#48512#50577#44032#51313'*/'
      ' from  GBSALBCT A left outer join ( select ID,'
      '                            SVG_CLS,'
      '                            BNK_CD,'
      '                            ACCNO,'
      '                            PY_YR,'
      '                            PY_SDT,'
      '                            EDT,'
      '                            END_CLS,'
      '                            YR_PY_MONY,'
      '                            MN_PY_MONY'
      '                       from GBJAEHYT'
      
        '                      where isnull(ltrim(rtrim(END_CLS)),'#39'N'#39') !=' +
        ' '#39'Y'#39' ) B on A.ID = B.ID'
      
        '       left outer join GBPYNMMT C on C.ITM_LAR_CD = '#39'TY'#39' and  A.' +
        'DON_DEDCD = C.ITM_SMA_CD'
      
        '       left outer join GBPYNMMT D on C.ITM_LAR_CD = '#39'EG'#39' and  A.' +
        'MIDDLE_CLS = C.ITM_SMA_CD'
      
        '       left outer join GBPYNMMT E on C.ITM_LAR_CD = '#39'EG'#39' and  A.' +
        'HIGH_CLS = C.ITM_SMA_CD'
      'where  A.NM like isnull(ltrim(rtrim( '#39#39')), A.NM ) || '#39'%'#39
      '  and  A.ID = isnull(ltrim(rtrim( '#39#39')),  A.ID )'
      
        '  and  '#39'Y'#39' = (case '#39'N'#39' when '#39'Y'#39' then '#39'Y'#39' else (case isnull(A.RET' +
        '_DT,'#39#39') when '#39#39' then '#39'Y'#39' else '#39'N'#39' end) end)'
      '')
    Left = 306
    Top = 38
  end
  object CDSet_List: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select'
      
        '        A.JOBTYPE1_CD                 as          JOBTYPE1_CD,  ' +
        '                            --*'#51649#51333#44396#48516'*/'
      
        '        A.POSRK_CD                    as          POSRK_CD,     ' +
        '                            --*'#51649#44553#53076#46300'*/'
      
        '        A.ID                          as          ID,           ' +
        '                            --*'#44060#51064#48264#54840'*/'
      
        '        A.JOBTYPE_CD                  as          JOBTYPE_CD,   ' +
        '                            --*'#51649#51333#53076#46300'*/'
      
        '        A.NM                          as          NM,           ' +
        '                            --*'#49457#47749'*/'
      
        '        A.COST_UNT_CD                 as          COST_UNT_CD,  ' +
        '                            --*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'
      
        '        A.NEW_PYSTEP                  as          NEW_PYSTEP,   ' +
        '                            --*'#52572#49888#54840#48393'*/'
      
        '        A.SSN                         as          SSN,          ' +
        '                            --*'#51452#48124#46321#47197#48264#54840'*/'
      
        '        A.IN_HOSPI_DT                 as          IN_HOSPI_DT,  ' +
        '                            --*'#51077#49324#51068#51088'*/'
      
        '        A.PY_BNK_CD1                  as          PY_BNK_CD1,   ' +
        '                            --*'#51648#44553#51008#54665#53076#46300'1*/'
      
        '        A.PY_BOOK_1                   as          PY_BOOK_1,    ' +
        '                            --*'#44553#50668#51060#52404#53685#51109#48264#54840'1*/'
      
        '        isnull(D.ITM_MN,0)            as          MIDDLE_MN,    ' +
        '                            --*'#51473#54617#54617#51088#44552'*/'
      
        '        isnull(E.ITM_MN,0)            as          HIGH_MN,      ' +
        '                            --*'#44256#44368#54617#51088#44552'*/'
      
        '        A.LFUND_DEDCD                 as          LFUND_DEDCD,  ' +
        '                            --*'#51109#44592#48156#51204#44592#44552#53076#46300'*/'
      
        '        A.BNKLN_DEDCD                 as          BNKLN_DEDCD,  ' +
        '                            --*'#51008#54665#45824#52636#44552#53076#46300'*/'
      
        '        isnull(C.ITM_MN,0)            as          DON_MN,       ' +
        '                            --*'#44592#49689#49324#48708'*/'
      
        '        isnull(A.TEACH_NUM,0)*600     as          TEACH_NUM600, ' +
        '                            --*'#44368#50896#44277#51228#44396#51340#49688'*600*/'
      
        '        B.SVG_CLS                     as          SVG_CLS,      ' +
        '                            --*'#51200#52629#44396#48516'*/'
      
        '        B.BNK_CD                      as          BNK_CD,       ' +
        '                            --*'#51008#54665#48372#54744#54924#49324#53076#46300'*/'
      
        '        B.ACCNO                       as          ACCNO,        ' +
        '                            --*'#44396#51340#48264#54840'*/'
      
        '        convert(numeric,isnull(B.PY_YR,'#39'0'#39'))           as       ' +
        '   PY_YR,                                    --*'#48520#51077#45380#49688'*/'
      
        '        B.PY_SDT                      as          PY_SDT,       ' +
        '                            --*'#48520#51077#44060#49884#51068#51088'*/'
      
        '        B.EDT                         as          EDT,          ' +
        '                            --*'#48520#51077#47564#44592#51068#51088'*/'
      
        '        isnull(B.YR_PY_MONY,0)        as          YR_PY_MONY,   ' +
        '                            --*'#45380#44036#48520#51077#50529'*/'
      
        '        isnull(B.MN_PY_MONY,0)        as          MN_PY_MONY,   ' +
        '                            --*'#50900#48520#51077#50529'*/'
      
        '        A.UNFEE_DEDCD                 as          UNFEE_DEDCD,  ' +
        '                            --*'#45432#51312#54924#48708#53076#46300'*/'
      
        '        A.SPSE                        as          SPSE,         ' +
        '                            --*'#48176#50864#51088'*/'
      
        '        A.DTAX_SPRT                   as          DTAX_SP,      ' +
        '                            --*'#49464#44277#51228#48512#50577#44032#51313'*/'
      
        '        A.SPRT                        as          SPRT          ' +
        '                            --*'#48512#50577#44032#51313'*/'
      ' from  GBSALBCT A left outer join ( select ID,'
      '                            SVG_CLS,'
      '                            BNK_CD,'
      '                            ACCNO,'
      '                            PY_YR,'
      '                            PY_SDT,'
      '                            EDT,'
      '                            END_CLS,'
      '                            YR_PY_MONY,'
      '                            MN_PY_MONY'
      '                       from GBJAEHYT'
      
        '                      where isnull(ltrim(rtrim(END_CLS)),'#39'N'#39') !=' +
        ' '#39'Y'#39' ) B on A.ID = B.ID'
      
        '       left outer join GBPYNMMT C on C.ITM_LAR_CD = '#39'TY'#39' and  A.' +
        'DON_DEDCD = C.ITM_SMA_CD'
      
        '       left outer join GBPYNMMT D on C.ITM_LAR_CD = '#39'EG'#39' and  A.' +
        'MIDDLE_CLS = C.ITM_SMA_CD'
      
        '       left outer join GBPYNMMT E on C.ITM_LAR_CD = '#39'EG'#39' and  A.' +
        'HIGH_CLS = C.ITM_SMA_CD'
      'where  A.NM like isnull(ltrim(rtrim( '#39#39')), A.NM ) || '#39'%'#39
      '  and  A.ID = isnull(ltrim(rtrim( '#39#39')),  A.ID )'
      
        '  and  '#39'Y'#39' = (case '#39'N'#39' when '#39'Y'#39' then '#39'Y'#39' else (case isnull(A.RET' +
        '_DT,'#39#39') when '#39#39' then '#39'Y'#39' else '#39'N'#39' end) end)'
      '')
    Left = 318
    Top = 82
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select '
      '        /*'#44060#51064#48264#54840'*/             A.ID                   ID,     '
      
        '        /*'#51649#51333#53076#46300'*/             A.JOBTYPE_CD           JOBTYPE_CD, ' +
        '    '
      
        '        /*'#49457#47749'*/                 A.NM                   NM,       ' +
        '      '
      
        '        /*'#51452#48124#46321#47197#48264#54840'*/         A.SSN                  SSN,          ' +
        '  '
      
        '        /*'#51649#51333#44396#48516'*/             A.JOBTYPE1_CD          JOBTYPE1_CD,' +
        '    '
      
        '        /*'#51649#44553#53076#46300'*/             A.POSRK_CD             POSRK_CD,   ' +
        '    '
      
        '        /*'#52572#49888#54840#48393'*/             A.NEW_PYSTEP           NEW_PYSTEP, ' +
        '    '
      '        /*'#52293#51076#54924#44228#45800#50948#53076#46300'*/     A.COST_UNT_CD  COST_UNT_CD,    '
      
        '                /*'#48376#48393'100%*/             A.PYMT_HUND    PYMT_HUND,' +
        '      '
      
        '                /*'#48376#48393'*/                 A.PYMT_BON     PYMT_BON, ' +
        '      '
      
        '                /*'#51649#52293#49688#45817'*/             A.DUTY_ALW     DUTY_ALW,   ' +
        '    '
      
        '                /*'#51649#47924#49688#45817'*/             A.JOB_ALW      JOB_ALW,    ' +
        '    '
      
        '                /*'#51652#47308#49688#45817'*/             A.TRT_ALW      TRT_ALW,    ' +
        '    '
      
        '                /*'#51648#51221#51652#47308#49688#45817'*/         A.PRTRT_ALW    PRTRT_ALW,    ' +
        '  '
      
        '                /*'#45817#51649#48708'*/               A.ONWTCH_MN    ONWTCH_MN, ' +
        '     '
      '                /*'#49345#50668#45572#51201' = '#49345#50668#44552' + '#53945#48324#49345#50668#44552' + '#51221#44540#49688#45817' + '#50672#50900#52264#49688#45817'*/           '
      
        '                (A.BNS + A.SPC_BNS + A.ATT_ALW + A.NOREST_ALW)  ' +
        'BNS_TOT,'
      
        '                /*'#44592#49696#49688#45817'+'#52636#45225#49688#45817'*/   A.TECH_ALW + A.MNTR_ALW TECH_MNT' +
        'R_TOT,  '
      
        '                /*'#48324#51221#45572#51201' = '#48324#51221#49688#45817' + '#44048#49324#49688#45817' + '#48708#49436#49688#45817' + '#48152#51109#49688#45817' + '#51221#50529#49688#45817' + '#45824#50864#49688#45817 +
        '*/'
      
        '                (A.SPEC_ALW + A.AUDT_ALW + A.SEC_ALW + A.LDR_ALW' +
        ' + A.FXMN_ALW + A.DWOO_ALW)     STAR_TOT,'
      
        '                /*'#44032#44228#48372#51312#49688#45817'*/         A.LVSPRT_ALW   LVSPRT_ALW,   ' +
        '  '
      
        '                /*'#51109#44592#44540#49549#49688#45817'*/         A.LTERM_ALW    LTERM_ALW,    ' +
        '  '
      
        '                /*'#52636#45225#49688#45817'*/             A.MNTR_ALW     MNTR_ALW,   ' +
        '    '
      '                /*'#51228#49688#45817#44228' = '#51649#52293#49688#45817'+'#51649#47924#49688#45817'+'#51652#47308#49688#45817'+'#51648#51221#51652#47308#49688#45817'+'#44592#49696#49688#45817'+*/'
      '                            /*('#48324#51221#45572#51201')+*/'
      '                            /*'#45817#51649#48708'+'#51109#44592#44540#49549#49688#45817'+'#44032#44228#48372#51312#49688#45817'+'#50948#54744#49688#45817'+'#44032#51313#49688#45817'+*/'
      '                            /*'#55092#51068#44540#47924#49688#45817'+'#49884#44036#50808#49688#45817'+'#50672#44396#48372#51312#48708'+'#44397#44256#44368#50896#48372#51312'+*/'
      '                            /*'#51221#50529#44368#50977#51648#50896#48708'+'#44368#51116#50672#44396#48708'*/'
      
        '                (A.DUTY_ALW + A.JOB_ALW + A.TRT_ALW + A.PRTRT_AL' +
        'W + A.TECH_ALW+'
      
        '                (A.SPEC_ALW + A.AUDT_ALW + A.SEC_ALW + A.LDR_ALW' +
        ' + A.FXMN_ALW + A.DWOO_ALW) +'
      
        '                A.ONWTCH_MN + A.LTERM_ALW + A.LVSPRT_ALW + A.DNG' +
        'R_ALW + A.FAMLY_ALW +'
      
        '                A.HOLI_ALW + A.OT_ALW + A.RSRCH_ALW + A.NT_TEACH' +
        '_S +'
      '                A.FX_EDU_S + A.TEXT_RSRCH)      JESU_TOT,'
      
        '                /*'#44032#51313#49688#45817'*/             A.FAMLY_ALW    FAMLY_ALW,  ' +
        '    '
      
        '                /*'#50948#54744#49688#45817'*/             A.DNGR_ALW     DNGR_ALW,   ' +
        '    '
      
        '                /*'#55092#51068#44540#47924#49688#45817'*/         A.HOLI_ALW     HOLI_ALW,     ' +
        '  '
      
        '                /*'#49884#44036#50808#49688#45817'+'#51221#50529#49688#45817'*/ (A.OT_ALW + A.FXMN_ALW)         O' +
        'T_FXMN_TOT,            '
      '                /*'#50556#44036#44540#47924#45572#51201' = '#50556#44036#44540#47924#49688#45817' + '#53685#49345#50556#44540#49688#45817' + '#47749#51208#44540#47924#49688#45817'*/'
      '                (A.NGT_ALW + A.NNGT_ALW + A.TVAC_WKALW) NGT_TOT,'
      '                /*'#51064#44148#48708#44228' = '#44553#50668#52509#50529'-'#51648#51221#51652#47308#49688#45817'+'#45817#51649#48708'*/'
      
        '                (A.PY_T_SUM - A.PRTRT_ALW + A.ONWTCH_MN)        ' +
        'PY_PEOPLE,'
      
        '                /*'#44553#49885#48372#51312#48708'*/           A.MEAL_SPRT_M  MEAL_SPRT_M, ' +
        '   '
      
        '                /*'#44368#53685#48372#51312#48708'*/           A.TRAF_SPRT_M  TRAF_SPRT_M, ' +
        '   '
      '                /*'#54617#51088#45572#51201' = '#51473#44256#54617#51088#44552'+'#45824#54617#54617#48708#48372#51312'*/           '
      '                (A.TEEN_FEE + A.UNIV_SPRT)      TEEN_UNIV_TOT,  '
      
        '                /*'#52404#47141#45800#47144#48708'*/           A.PTRAIN_MN    PTRAIN_MN,   ' +
        '   '
      
        '                /*'#49457#44284#44553'*/               A.INCNTIV      INCNTIV,   ' +
        '     '
      '                /*'#48373#47532#54980#49373#44228' = '#44553#49885#48372#51312#48708'+'#44368#53685#48372#51312#48708'+('#54617#51088#45572#51201')+*/'
      '                              /*'#52404#47141#45800#47144#48708'+'#49457#44284#44553'+'#47749#51208#55092#44032#48708'*/'
      
        '                (A.MEAL_SPRT_M + A.TRAF_SPRT_M + (A.TEEN_FEE + A' +
        '.UNIV_SPRT) + '
      
        '                A.PTRAIN_MN + A.INCNTIV + A.TVAC_BON)   BOKRI_TO' +
        'T,'
      
        '                /*'#47749#51208#55092#44032#48708'*/           A.TVAC_BON     TVAC_BON,    ' +
        '   '
      
        '                /*'#50672#44396#48372#51312#48708'*/           A.RSRCH_ALW    RSRCH_ALW,   ' +
        '   '
      
        '                /*'#44397#44256#44368#50896#48372#51312'*/         A.NT_TEACH_S   NT_TEACH_S,   ' +
        '  '
      
        '                /*'#51221#50529#44368#50977#51648#50896#48708'*/       A.FX_EDU_S     FX_EDU_S,      ' +
        ' '
      '                /*'#44368#51116#50672#44396#48708'*/           A.TEXT_RSRCH   TEXT_RSRCH,'
      '                /*'#51076#49345#50672#44396#48708#45572#51201' = '#50672#44396#48372#51312#48708'+'#44397#44256#50672#44396#48372#51312#48708'+'#51221#50529#44368#50977#51648#50896#48708'+'#44368#51116#50672#44396#48372#51312#48708'*/'
      
        '                        (A.RSRCH_ALW + A.NT_TEACH_S + A.FX_EDU_S' +
        ' + A.TEXT_RSRCH)        IMSANG_TOT'
      '  from GBMOSALT A'
      ' where A.PY_DT  between  '#39#39' and '#39#39
      '   and A.PY_CD   =  '#39#39' '
      '   and A.HOSPI_CLS =  '#39#39' '
      '   and A.COST_UNT_CD = '#39#39
      '   and A.JOBTYPE_CD = '#39#39)
    Left = 116
    Top = 96
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333#53076#46300
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1Lu_JobNm: TStringField
      DisplayLabel = #51649#51333#47749
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'JOBTYPE_CD'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1JOBTYPE1_CD: TStringField
      Tag = 1
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553#53076#46300
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1NEW_PYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet1COST_UNT_CD: TStringField
      DisplayLabel = #52293#51076#54924#44228#53076#46300
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1Lu_CostNm: TStringField
      DisplayLabel = #52293#51076#54924#44228#47749
      FieldKind = fkLookup
      FieldName = 'Lu_CostNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'COST_UNT_CD'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet1PYMT_HUND: TBCDField
      DisplayLabel = #48376#48393'100%'
      FieldName = 'PYMT_HUND'
      Precision = 16
      Size = 2
    end
    object CDSet1PYMT_BON: TBCDField
      DisplayLabel = #48376#48393
      FieldName = 'PYMT_BON'
      Precision = 16
      Size = 2
    end
    object CDSet1DUTY_ALW: TBCDField
      DisplayLabel = #51649#52293#49688#45817
      FieldName = 'DUTY_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1JOB_ALW: TBCDField
      DisplayLabel = #51649#47924#49688#45817
      FieldName = 'JOB_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1TRT_ALW: TBCDField
      DisplayLabel = #51652#47308#49688#45817
      FieldName = 'TRT_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1PRTRT_ALW: TBCDField
      DisplayLabel = #49440#53469#51652#47308
      FieldName = 'PRTRT_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1ONWTCH_MN: TBCDField
      DisplayLabel = #45817#51649#48708
      FieldName = 'ONWTCH_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1BNS_TOT: TBCDField
      DisplayLabel = #49345#50668#44552
      FieldName = 'BNS_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1TECH_MNTR_TOT: TBCDField
      DisplayLabel = #44592#49696#49688#45817
      FieldName = 'TECH_MNTR_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1STAR_TOT: TBCDField
      DisplayLabel = #48324#51221#49688#45817
      FieldName = 'STAR_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1LVSPRT_ALW: TBCDField
      DisplayLabel = #44032#44228#48372#51312#49688#45817
      FieldName = 'LVSPRT_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1LTERM_ALW: TBCDField
      DisplayLabel = #51109#44592#44540#49549#49688#45817
      FieldName = 'LTERM_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1MNTR_ALW: TBCDField
      DisplayLabel = #52636#45225#49688#45817
      FieldName = 'MNTR_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1JESU_TOT: TBCDField
      DisplayLabel = #51228#49688#45817
      FieldName = 'JESU_TOT'
      Precision = 19
      Size = 2
    end
    object CDSet1FAMLY_ALW: TBCDField
      DisplayLabel = #44032#51313#49688#45817
      FieldName = 'FAMLY_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1DNGR_ALW: TBCDField
      DisplayLabel = #50948#54744#49688#45817
      FieldName = 'DNGR_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1HOLI_ALW: TBCDField
      DisplayLabel = #55092#51068#49688#45817
      FieldName = 'HOLI_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1OT_FXMN_TOT: TBCDField
      DisplayLabel = #49884#44036#50808#49688#45817
      FieldName = 'OT_FXMN_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1NGT_TOT: TBCDField
      DisplayLabel = #50556#44036#44540#47924#54633#44228
      FieldName = 'NGT_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1PY_PEOPLE: TBCDField
      DisplayLabel = #51064#44148#48708#44228
      FieldName = 'PY_PEOPLE'
      Precision = 17
      Size = 2
    end
    object CDSet1MEAL_SPRT_M: TBCDField
      DisplayLabel = #49885#45824#48372#51312#48708
      FieldName = 'MEAL_SPRT_M'
      Precision = 16
      Size = 2
    end
    object CDSet1TRAF_SPRT_M: TBCDField
      DisplayLabel = #44368#53685#48372#51312#48708
      FieldName = 'TRAF_SPRT_M'
      Precision = 16
      Size = 2
    end
    object CDSet1TEEN_UNIV_TOT: TBCDField
      DisplayLabel = #54617#48708#48372#51312#48708
      FieldName = 'TEEN_UNIV_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1PTRAIN_MN: TBCDField
      DisplayLabel = #44032#44228#51648#50896#48708
      FieldName = 'PTRAIN_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1INCNTIV: TBCDField
      DisplayLabel = #49457#44284#44553
      FieldName = 'INCNTIV'
      Precision = 16
      Size = 2
    end
    object CDSet1BOKRI_TOT: TBCDField
      DisplayLabel = #48373#47532#54980#49373#48708
      FieldName = 'BOKRI_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1TVAC_BON: TBCDField
      DisplayLabel = #47749#51208#55092#44032#48708
      FieldName = 'TVAC_BON'
      Precision = 16
      Size = 2
    end
    object CDSet1RSRCH_ALW: TBCDField
      DisplayLabel = #50672#44396#48372#51312#48708
      FieldName = 'RSRCH_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1NT_TEACH_S: TBCDField
      DisplayLabel = #44397#44256#50672#44396#48372#51312#48708
      FieldName = 'NT_TEACH_S'
      Precision = 16
      Size = 2
    end
    object CDSet1FX_EDU_S: TBCDField
      DisplayLabel = #51221#50529#44368#50977#51648#50896#48708
      FieldName = 'FX_EDU_S'
      Precision = 16
      Size = 2
    end
    object CDSet1TEXT_RSRCH: TBCDField
      DisplayLabel = #44368#51116#50672#44396#48708
      FieldName = 'TEXT_RSRCH'
      Precision = 16
      Size = 2
    end
    object CDSet1IMSANG_TOT: TBCDField
      DisplayLabel = #51076#49345#50672#44396#48708
      FieldName = 'IMSANG_TOT'
      Precision = 17
      Size = 2
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 191
    Top = 10
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select'
      '        /*'#51649#51333#53076#46300'*/             A.JOBTYPE_CD           JOBTYPE_CD,'
      '        /*'#51649#51333#51060#47492'*/             B.CODNAME              JOBNAME,'
      '        /*'#52293#51076#54924#44228#45800#50948#53076#46300'*/     A.COST_UNT_CD  COST_UNT_CD,'
      
        '                /*'#48376#48393'100%*/             SUM(A.PYMT_HUND)       PY' +
        'MT_HUND,'
      
        '                /*'#48376#48393'*/                 SUM(A.PYMT_BON)        PY' +
        'MT_BON,'
      
        '                /*'#51649#52293#49688#45817'*/             SUM(A.DUTY_ALW)        DUTY' +
        '_ALW,'
      '                /*'#51649#47924#49688#45817'*/             SUM(A.JOB_ALW) JOB_ALW,'
      '                /*'#51652#47308#49688#45817'*/             SUM(A.TRT_ALW) TRT_ALW,'
      
        '                /*'#51648#51221#51652#47308#49688#45817'*/         SUM(A.PRTRT_ALW)       PRTRT_' +
        'ALW,'
      
        '                /*'#45817#51649#48708'*/               SUM(A.ONWTCH_MN)       ONW' +
        'TCH_MN,'
      '                /*'#49345#50668#45572#51201' = '#49345#50668#44552' + '#53945#48324#49345#50668#44552' + '#51221#44540#49688#45817' + '#50672#50900#52264#49688#45817'*/'
      
        '                SUM(A.BNS + A.SPC_BNS + A.ATT_ALW + A.NOREST_ALW' +
        ')       BNS_TOT,'
      
        '                /*'#44592#49696#49688#45817'+'#52636#45225#49688#45817'*/   SUM(A.TECH_ALW + A.MNTR_ALW)    ' +
        'TECH_MNTR_TOT,'
      
        '                /*'#48324#51221#45572#51201' = '#48324#51221#49688#45817' + '#44048#49324#49688#45817' + '#48708#49436#49688#45817' + '#48152#51109#49688#45817' + '#51221#50529#49688#45817' + '#45824#50864#49688#45817 +
        '*/'
      
        '                SUM(A.SPEC_ALW + A.AUDT_ALW + A.SEC_ALW + A.LDR_' +
        'ALW + A.FXMN_ALW + A.DWOO_ALW)  STAR_TOT,'
      
        '                /*'#44032#44228#48372#51312#49688#45817'*/         SUM(A.LVSPRT_ALW)      LVSPRT' +
        '_ALW,'
      
        '                /*'#51109#44592#44540#49549#49688#45817'*/         SUM(A.LTERM_ALW)       LTERM_' +
        'ALW,'
      
        '                /*'#52636#45225#49688#45817'*/             SUM(A.MNTR_ALW)        MNTR' +
        '_ALW,'
      '                /*'#51228#49688#45817#44228' = '#51649#52293#49688#45817'+'#51649#47924#49688#45817'+'#51652#47308#49688#45817'+'#51648#51221#51652#47308#49688#45817'+'#44592#49696#49688#45817'+*/'
      '                            /*('#48324#51221#45572#51201')+*/'
      '                            /*'#45817#51649#48708'+'#51109#44592#44540#49549#49688#45817'+'#44032#44228#48372#51312#49688#45817'+'#50948#54744#49688#45817'+'#44032#51313#49688#45817'+*/'
      '                            /*'#55092#51068#44540#47924#49688#45817'+'#49884#44036#50808#49688#45817'+'#50672#44396#48372#51312#48708'+'#44397#44256#44368#50896#48372#51312'+*/'
      '                            /*'#51221#50529#44368#50977#51648#50896#48708'+'#44368#51116#50672#44396#48708'*/'
      
        '                SUM(A.DUTY_ALW + A.JOB_ALW + A.TRT_ALW + A.PRTRT' +
        '_ALW + A.TECH_ALW+'
      
        '                (A.SPEC_ALW + A.AUDT_ALW + A.SEC_ALW + A.LDR_ALW' +
        ' + A.FXMN_ALW + A.DWOO_ALW) +'
      
        '                A.ONWTCH_MN + A.LTERM_ALW + A.LVSPRT_ALW + A.DNG' +
        'R_ALW + A.FAMLY_ALW +'
      
        '                A.HOLI_ALW + A.OT_ALW + A.RSRCH_ALW + A.NT_TEACH' +
        '_S +'
      '                A.FX_EDU_S + A.TEXT_RSRCH)      JESU_TOT,'
      
        '                /*'#44032#51313#49688#45817'*/             SUM(A.FAMLY_ALW)       FAML' +
        'Y_ALW,'
      
        '                /*'#50948#54744#49688#45817'*/             SUM(A.DNGR_ALW)        DNGR' +
        '_ALW,'
      
        '                /*'#55092#51068#44540#47924#49688#45817'*/         SUM(A.HOLI_ALW)        HOLI_A' +
        'LW,'
      
        '                /*'#49884#44036#50808#49688#45817'+'#51221#50529#49688#45817'*/           SUM(A.OT_ALW + A.FXMN_A' +
        'LW)            OT_FXMN_TOT,'
      '                /*'#50556#44036#44540#47924#45572#51201' = '#50556#44036#44540#47924#49688#45817' + '#53685#49345#50556#44540#49688#45817' + '#47749#51208#44540#47924#49688#45817'*/'
      
        '                SUM(A.NGT_ALW + A.NNGT_ALW + A.TVAC_WKALW)      ' +
        'NGT_TOT,'
      '                /*'#51064#44148#48708#44228' = '#44553#50668#52509#50529'-'#51648#51221#51652#47308#49688#45817'+'#45817#51649#48708'*/'
      
        '                SUM(A.PY_T_SUM - A.PRTRT_ALW + A.ONWTCH_MN)     ' +
        'PY_PEOPLE,'
      
        '                /*'#44553#49885#48372#51312#48708'*/           SUM(A.MEAL_SPRT_M)     MEAL_' +
        'SPRT_M,'
      
        '                /*'#44368#53685#48372#51312#48708'*/           SUM(A.TRAF_SPRT_M)     TRAF_' +
        'SPRT_M,'
      '                /*'#54617#51088#45572#51201' = '#51473#44256#54617#51088#44552'+'#45824#54617#54617#48708#48372#51312'*/'
      '                SUM(A.TEEN_FEE + A.UNIV_SPRT)   TEEN_UNIV_TOT,'
      
        '                /*'#52404#47141#45800#47144#48708'*/           SUM(A.PTRAIN_MN)       PTRAI' +
        'N_MN,'
      
        '                /*'#49457#44284#44553'*/               SUM(A.INCNTIV)         INC' +
        'NTIV,'
      '                /*'#48373#47532#54980#49373#44228' = '#44553#49885#48372#51312#48708'+'#44368#53685#48372#51312#48708'+('#54617#51088#45572#51201')+*/'
      '                              /*'#52404#47141#45800#47144#48708'+'#49457#44284#44553'+'#47749#51208#55092#44032#48708'*/'
      
        '                SUM(A.MEAL_SPRT_M + A.TRAF_SPRT_M + (A.TEEN_FEE ' +
        '+ A.UNIV_SPRT) +'
      
        '                A.PTRAIN_MN + A.INCNTIV + A.TVAC_BON)   BOKRI_TO' +
        'T,'
      
        '                /*'#47749#51208#55092#44032#48708'*/           SUM(A.TVAC_BON)        TVAC_' +
        'BON,'
      
        '                /*'#50672#44396#48372#51312#48708'*/           SUM(A.RSRCH_ALW)       RSRCH' +
        '_ALW,'
      
        '                /*'#44397#44256#44368#50896#48372#51312'*/         SUM(A.NT_TEACH_S)      NT_TEA' +
        'CH_S,'
      
        '                /*'#51221#50529#44368#50977#51648#50896#48708'*/       SUM(A.FX_EDU_S)        FX_EDU_' +
        'S,'
      
        '                /*'#44368#51116#50672#44396#48708'*/           SUM(A.TEXT_RSRCH)      TEXT_' +
        'RSRCH,'
      '                /*'#51076#49345#50672#44396#48708#45572#51201' = '#50672#44396#48372#51312#48708'+'#44397#44256#50672#44396#48372#51312#48708'+'#51221#50529#44368#50977#51648#50896#48708'+'#44368#51116#50672#44396#48372#51312#48708'*/'
      
        '                SUM(A.RSRCH_ALW + A.NT_TEACH_S + A.FX_EDU_S + A.' +
        'TEXT_RSRCH)     IMSANG_TOT'
      '  from GBMOSALT A, CCCODEST B'
      ' where A.PY_DT  between  '#39#39' and '#39#39
      '   and A.PY_CD   =  '#39#39
      '   and A.HOSPI_CLS =  '#39#39
      '   and A.COST_UNT_CD = '#39#39
      '   AND B.CODEGUBN = '#39'005'#39' AND A.JOBTYPE_CD = B.CCD'
      '   and A.JOBTYPE_CD = '#39#39
      ' group by  A.COST_UNT_CD, A.JOBTYPE_CD, B.CODNAME'
      ' order by 1')
    Left = 106
    Top = 162
    object CDSet2ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
      Size = 5
    end
    object CDSet2NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet2SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet2PYMT_HUND: TBCDField
      DisplayLabel = #48376#48393'100%'
      FieldName = 'PYMT_HUND'
      Precision = 32
      Size = 2
    end
    object CDSet2PYMT_BON: TBCDField
      DisplayLabel = #48376#48393
      FieldName = 'PYMT_BON'
      Precision = 32
      Size = 2
    end
    object CDSet2DUTY_ALW: TBCDField
      DisplayLabel = #51649#52293#49688#45817
      FieldName = 'DUTY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2JOB_ALW: TBCDField
      DisplayLabel = #51649#47924#49688#45817
      FieldName = 'JOB_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2TRT_ALW: TBCDField
      DisplayLabel = #51652#47308#49688#45817
      FieldName = 'TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2PRTRT_ALW: TBCDField
      DisplayLabel = #49440#53469#51652#47308#49688#45817
      FieldName = 'PRTRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2TECH_ALW: TBCDField
      DisplayLabel = #44592#49696#49688#45817
      FieldName = 'TECH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2MNTR_ALW: TBCDField
      DisplayLabel = #52636#45225#49688#45817
      FieldName = 'MNTR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SPEC_ALW: TBCDField
      DisplayLabel = #48324#51221#49688#45817
      FieldName = 'SPEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2AUDT_ALW: TBCDField
      DisplayLabel = #44048#49324#49688#45817
      FieldName = 'AUDT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SEC_ALW: TBCDField
      DisplayLabel = #48708#49436#49688#45817
      FieldName = 'SEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2LDR_ALW: TBCDField
      DisplayLabel = #48393#44553#51312#51221#49688#45817
      FieldName = 'LDR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2FXMN_ALW: TBCDField
      DisplayLabel = #51221#50529#49688#45817
      FieldName = 'FXMN_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2LTERM_ALW: TBCDField
      DisplayLabel = #51109#44592#44540#49549#49688#45817
      FieldName = 'LTERM_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2LVSPRT_ALW: TBCDField
      DisplayLabel = #44032#44228#48372#51312#49688#45817
      FieldName = 'LVSPRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2MEAL_SPRT_M: TBCDField
      DisplayLabel = #44553#49885#48372#51312#48708
      FieldName = 'MEAL_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet2TRAF_SPRT_M: TBCDField
      DisplayLabel = #44368#53685#48372#51312#48708
      FieldName = 'TRAF_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet2FAMLY_ALW: TBCDField
      DisplayLabel = #44032#51313#49688#45817
      FieldName = 'FAMLY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2DNGR_ALW: TBCDField
      DisplayLabel = #50948#54744#49688#45817
      FieldName = 'DNGR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2DWOO_ALW: TBCDField
      DisplayLabel = #45824#50864#49688#45817
      FieldName = 'DWOO_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH1_ALW: TBCDField
      DisplayLabel = #45824#48124#51648#50896#48708
      FieldName = 'OTH1_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH2_ALW: TBCDField
      DisplayLabel = #48372#44148#49688#45817
      FieldName = 'OTH2_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH3_ALW: TBCDField
      DisplayLabel = #44592#53440#49688#45817
      FieldName = 'OTH3_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTHER_PY1: TBCDField
      DisplayLabel = #44048#51221#49688#45817
      FieldName = 'OTHER_PY1'
      Precision = 32
      Size = 2
    end
    object CDSet2OTHER_PY2: TBCDField
      DisplayLabel = #44592#53440#51648#44553
      FieldName = 'OTHER_PY2'
      Precision = 32
      Size = 2
    end
    object CDSet2TEEN_FEE: TBCDField
      DisplayLabel = #51473#44256#54617#48708
      FieldName = 'TEEN_FEE'
      Precision = 32
      Size = 2
    end
    object CDSet2UNIV_SPRT: TBCDField
      DisplayLabel = #45824#54617#54617#48708
      FieldName = 'UNIV_SPRT'
      Precision = 32
      Size = 2
    end
    object CDSet2PRMT_ALW: TBCDField
      DisplayLabel = #50629#47924#48372#51312#48708
      FieldName = 'PRMT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2HOLI_ALW: TBCDField
      DisplayLabel = #55092#51068#49688#45817
      FieldName = 'HOLI_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OT_ALW: TBCDField
      DisplayLabel = #49884#44036#50808#49688#45817
      FieldName = 'OT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NGT_ALW: TBCDField
      DisplayLabel = #50556#44540#49688#45817
      FieldName = 'NGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NNGT_ALW: TBCDField
      DisplayLabel = #53685#49345#50556#44540#49688#45817
      FieldName = 'NNGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2PTM_PTMPY: TBCDField
      DisplayLabel = #49884#44036#51228#49884#44036#44553
      FieldName = 'PTM_PTMPY'
      Precision = 32
      Size = 2
    end
    object CDSet2PTM_OTPY: TBCDField
      DisplayLabel = #49884#44036#51228'OT'
      FieldName = 'PTM_OTPY'
      Precision = 32
      Size = 2
    end
    object CDSet2COO_TRT_ALW: TBCDField
      DisplayLabel = #50556#44036#44032#49328#44552
      FieldName = 'COO_TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS: TBCDField
      DisplayLabel = #51221#44592#49345#50668
      FieldName = 'BNS'
      Precision = 32
      Size = 2
    end
    object CDSet2SPC_BNS: TBCDField
      DisplayLabel = #53945#48324#49345#50668
      FieldName = 'SPC_BNS'
      Precision = 32
      Size = 2
    end
    object CDSet2PTRAIN_MN: TBCDField
      DisplayLabel = #44032#44228#51648#50896#48708
      FieldName = 'PTRAIN_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2ATT_ALW: TBCDField
      DisplayLabel = #51221#44540#49688#45817
      FieldName = 'ATT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2INCNTIV: TBCDField
      DisplayLabel = #49457#44284#44553
      FieldName = 'INCNTIV'
      Precision = 32
      Size = 2
    end
    object CDSet2NOREST_ALW: TBCDField
      DisplayLabel = #50672#50900#52264
      FieldName = 'NOREST_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2PAY_GATAX: TBCDField
      DisplayLabel = #44049#44540#49464
      FieldName = 'PAY_GATAX'
      Precision = 32
      Size = 2
    end
    object CDSet2PAY_RES_TAX: TBCDField
      DisplayLabel = #51452#48124#49464
      FieldName = 'PAY_RES_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet2JAEH_SVG: TBCDField
      DisplayLabel = #51116#54805#51200#52629
      FieldName = 'JAEH_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet2WKER_SVG: TBCDField
      DisplayLabel = #44540#47196#51088#51109#44592#51200#52629
      FieldName = 'WKER_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet2RURAL_TAX: TBCDField
      DisplayLabel = #45453#50612#52492#53945#48324#49464
      FieldName = 'RURAL_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet2EXEMPT: TBCDField
      DisplayLabel = #48708#44284#49464
      FieldName = 'EXEMPT'
      Precision = 32
      Size = 2
    end
    object CDSet2TEACH_MN: TBCDField
      DisplayLabel = #44368#50896#44277#51228#44552
      FieldName = 'TEACH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2TEACH_LND: TBCDField
      DisplayLabel = #44368#50896#44277#51228#45824#52636
      FieldName = 'TEACH_LND'
      Precision = 32
      Size = 2
    end
    object CDSet2NPEN_MONY: TBCDField
      DisplayLabel = #44397#48124#50672#44552
      FieldName = 'NPEN_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet2CAREINS_MN: TBCDField
      DisplayLabel = #44397#48124#44148#44053#48372#54744
      FieldName = 'CAREINS_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2VILBNK_RPY: TBCDField
      DisplayLabel = #47560#51012#44552#44256#49345#54872
      FieldName = 'VILBNK_RPY'
      Precision = 32
      Size = 0
    end
    object CDSet2UNFEE_DED: TBCDField
      DisplayLabel = #45432#51312#54924#48708
      FieldName = 'UNFEE_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2DON_DED: TBCDField
      DisplayLabel = #44592#49689#49324#48708
      FieldName = 'DON_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2LFUND_DED: TBCDField
      DisplayLabel = #51109#44592#48156#51204#44592#44552
      FieldName = 'LFUND_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2ASCN_DED: TBCDField
      DisplayLabel = #44036#54840#54801#54924#48708
      FieldName = 'ASCN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2HAMSU_DED: TBCDField
      DisplayLabel = #54632#52632#54924#48708
      FieldName = 'HAMSU_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2PARKI_DED: TBCDField
      DisplayLabel = #51452#52264#48708
      FieldName = 'PARKI_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2BNKLN_DED: TBCDField
      DisplayLabel = #51008#54665#45824#52636#49345#54872
      FieldName = 'BNKLN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2DONAT_MONY: TBCDField
      DisplayLabel = #44592#48512#44552
      FieldName = 'DONAT_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_TENNIS: TBCDField
      DisplayLabel = #52824#44284#54924#48708
      FieldName = 'OTH_TENNIS'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_INLAB: TBCDField
      DisplayLabel = #52264#50529#48372#51204#44552
      FieldName = 'OTH_INLAB'
      Precision = 32
      Size = 2
    end
    object CDSet2EMP_INS: TBCDField
      DisplayLabel = #49345#51312#54924#48708
      FieldName = 'EMP_INS'
      Precision = 32
      Size = 2
    end
    object CDSet2INDI_INS: TBCDField
      DisplayLabel = #49328#51116#48372#54744
      FieldName = 'INDI_INS'
      Precision = 32
      Size = 2
    end
    object CDSet2D_MONY_SUM: TBCDField
      DisplayLabel = #44277#51228#52509#50529
      FieldName = 'D_MONY_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet2PY_T_SUM: TBCDField
      DisplayLabel = #44553#50668#52509#50529
      FieldName = 'PY_T_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet2NETINCOM: TBCDField
      DisplayLabel = #49892#49688#47161#50529
      FieldName = 'NETINCOM'
      Precision = 32
      Size = 2
    end
    object CDSet2CREDIT_FS: TBCDField
      DisplayLabel = #52292#44428#44032#50517#47448
      FieldName = 'CREDIT_FS'
      Precision = 32
      Size = 2
    end
    object CDSet2ONWTCH_MN: TBCDField
      DisplayLabel = #45817#51649#48708
      FieldName = 'ONWTCH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2TVAC_BON: TBCDField
      DisplayLabel = #47749#51208#55092#44032#48708
      FieldName = 'TVAC_BON'
      Precision = 32
      Size = 2
    end
    object CDSet2RSRCH_ALW: TBCDField
      DisplayLabel = #50672#44396#48372#51312#48708
      FieldName = 'RSRCH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NT_TEACH_S: TBCDField
      DisplayLabel = #44397#44256#44368#50896#48372#51312
      FieldName = 'NT_TEACH_S'
      Precision = 32
      Size = 2
    end
    object CDSet2FX_EDU_S: TBCDField
      DisplayLabel = #51221#50529#44368#50977#51648#50896
      FieldName = 'FX_EDU_S'
      Precision = 32
      Size = 2
    end
    object CDSet2TEXT_RSRCH: TBCDField
      DisplayLabel = #44368#51116#50672#44396#48708
      FieldName = 'TEXT_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet2PROF_RSRCH: TBCDField
      DisplayLabel = #49440#53469#51652#47308#50672#44396
      FieldName = 'PROF_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet2PROF_DENBN: TBCDField
      DisplayLabel = #44368#49688#51649#52824#44284#49457#44284#44553
      FieldName = 'PROF_DENBN'
      Precision = 32
      Size = 2
    end
    object CDSet2TVAC_WKALW: TBCDField
      DisplayLabel = #47749#51208#44540#47924#49688#45817
      FieldName = 'TVAC_WKALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SP_C_ALW: TBCDField
      DisplayLabel = #48324#51221#51649#52293#49688#45817
      FieldName = 'SP_C_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SP_P_ALW: TBCDField
      DisplayLabel = #48324#51221#50629#47924#48372#51312#49688#45817
      FieldName = 'SP_P_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SP_E_ALW: TBCDField
      DisplayLabel = #48324#51221#51204#47928#51649#49688#45817
      FieldName = 'SP_E_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NORMAL_SAL: TBCDField
      DisplayLabel = #53685#49345#51076#44552
      FieldName = 'NORMAL_SAL'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_D_MN2: TBCDField
      DisplayLabel = #49373#55092#44277#51228
      FieldName = 'OTH_D_MN2'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_D_MN1: TBCDField
      DisplayLabel = #44592#53440#44277#51228
      FieldName = 'OTH_D_MN1'
      Precision = 32
      Size = 2
    end
    object CDSet2DEPOSIT: TBCDField
      DisplayLabel = #51221#49328#50696#52824#44552
      FieldName = 'DEPOSIT'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_DR: TBCDField
      DisplayLabel = #44256#50857#48372#54744
      FieldName = 'OTH_DR'
      Precision = 32
      Size = 2
    end
    object CDSet2NPEN_DCSN: TBCDField
      DisplayLabel = #48372#54744#51221#49328
      FieldName = 'NPEN_DCSN'
      Precision = 32
      Size = 2
    end
    object CDSet2CON_TRT_ALW: TBCDField
      FieldName = 'CON_TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2RETCOM_ALW: TBCDField
      DisplayLabel = #52264#44048#44049#44540#49464
      FieldName = 'RETCOM_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2RETCOM_D_MN: TBCDField
      DisplayLabel = #52264#44048#51452#48124#49464
      FieldName = 'RETCOM_D_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2EM_DANG_ALW: TBCDField
      DisplayLabel = '1'#50900#44049#44540#49464
      FieldName = 'EM_DANG_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2IM_DANG_ALW: TBCDField
      DisplayLabel = '1'#50900#51452#48124#49464
      FieldName = 'IM_DANG_ALW'
      Precision = 32
      Size = 2
    end
  end
end
