object GC3210S: TGC3210S
  Left = 35
  Top = 97
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSingle
  Caption = 'GC3210S '#51088#44552#48324#50696#44552#54788#54889' '#51312#54924
  ClientHeight = 502
  ClientWidth = 973
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 42
    Width = 973
    Height = 420
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 5
      Top = 5
      Width = 963
      Height = 385
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'SVG_NM'
          Title.Alignment = taCenter
          Title.Caption = #50696#44552#51333#47785
          Width = 101
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BNK_NM'
          Title.Alignment = taCenter
          Title.Caption = #50696#52824#44592#44288
          Width = 112
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FUND1'
          Title.Alignment = taCenter
          Title.Caption = #51088#52404#51088#44552
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FUND2'
          Title.Alignment = taCenter
          Title.Caption = #52636#50672#44552
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FUND3'
          Title.Alignment = taCenter
          Title.Caption = #48372#51312#44552
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FUND4'
          Title.Alignment = taCenter
          Title.Caption = #44592#48512#44552
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FUND6'
          Title.Alignment = taCenter
          Title.Caption = #51116#51221#53804#50997#51088
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FUND_TOT'
          Title.Alignment = taCenter
          Title.Caption = #54633#44228
          Width = 120
          Visible = True
        end>
    end
    object pn_funds_tot: TPanel
      Left = 5
      Top = 390
      Width = 963
      Height = 25
      Align = alBottom
      BorderWidth = 3
      TabOrder = 1
      object Label2: TLabel
        Left = 169
        Top = 6
        Width = 47
        Height = 12
        Caption = #52509'   '#44228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pn_fund_tot: TPanel
        Left = 839
        Top = 4
        Width = 120
        Height = 17
        Align = alRight
        Alignment = taRightJustify
        BevelOuter = bvLowered
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object pn_fund4: TPanel
        Left = 599
        Top = 4
        Width = 120
        Height = 17
        Align = alRight
        Alignment = taRightJustify
        BevelOuter = bvLowered
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object pn_fund2: TPanel
        Left = 359
        Top = 4
        Width = 120
        Height = 17
        Align = alRight
        Alignment = taRightJustify
        BevelOuter = bvLowered
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object pn_fund3: TPanel
        Left = 479
        Top = 4
        Width = 120
        Height = 17
        Align = alRight
        Alignment = taRightJustify
        BevelOuter = bvLowered
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object pn_fund1: TPanel
        Left = 239
        Top = 4
        Width = 120
        Height = 17
        Align = alRight
        Alignment = taRightJustify
        BevelOuter = bvLowered
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object pn_Fund6: TPanel
        Left = 719
        Top = 4
        Width = 120
        Height = 17
        Align = alRight
        Alignment = taRightJustify
        BevelOuter = bvLowered
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 973
    Height = 42
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 17
      Width = 79
      Height = 12
      Caption = #44592#51456#51068'('#50900#47568')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object bbt_select: TBitBtn
      Left = 863
      Top = 5
      Width = 100
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 0
      OnClick = bbt_selectClick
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
    object DTP1: TDateTimePicker
      Left = 126
      Top = 14
      Width = 95
      Height = 20
      Date = 36129.448076273150000000
      Time = 36129.448076273150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = DTP1Change
    end
    object cbx_zero: TCheckBox
      Left = 259
      Top = 16
      Width = 245
      Height = 17
      Caption = #44552#50529' '#54633#44228#44032' 0'#51064' '#51088#47308' '#51228#50808
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 462
    Width = 973
    Height = 40
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object bbt_close: TBitBtn
      Left = 863
      Top = 0
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      TabOrder = 0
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
    object bbt_print: TBitBtn
      Left = 10
      Top = 0
      Width = 100
      Height = 35
      Caption = #52636#47141'(&P)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_printClick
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
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 104
    Top = 136
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' SELECT B.CODNAME          SVG_NM,'
      '        E.CODNAME          BNK_NM,'
      
        '        (CASE A.FUNDS_KND_CD WHEN '#39'1'#39' THEN SUM(ISNULL(A.TOTAMT,0' +
        ')) ELSE 0 END)  FUND1,'
      
        '        (CASE A.FUNDS_KND_CD WHEN '#39'2'#39' THEN SUM(ISNULL(A.TOTAMT,0' +
        ')) ELSE 0 END)  FUND2,'
      
        '        (CASE A.FUNDS_KND_CD WHEN '#39'3'#39' THEN SUM(ISNULL(A.TOTAMT,0' +
        ')) ELSE 0 END)  FUND3,'
      
        '        (CASE A.FUNDS_KND_CD WHEN '#39'4'#39' THEN SUM(ISNULL(A.TOTAMT,0' +
        ')) ELSE 0 END)  FUND4,'
      
        '        (CASE A.FUNDS_KND_CD WHEN '#39'6'#39' THEN SUM(ISNULL(A.TOTAMT,0' +
        ')) ELSE 0 END)  FUND6,'
      '        SUM(A.TOTAMT)      FUND_TOT'
      '   FROM CCCODEST B, CCCODEST E,'
      '       ('
      '         SELECT FUNDS_KND_CD,'
      '                SVG_CD,BNK_CD,'
      '                SEQNO,'
      '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTAMT'
      '           FROM GCMSVDYT'
      
        '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DT' +
        'E)'
      
        '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO +' +
        ' MAX(FIS_DTE)'
      '                   FROM GCMSVDYT'
      '                  WHERE FIS_DTE <= '#39'9'#39
      '                  GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD, SEQNO)'
      '        ) A'
      '  WHERE A.SVG_CD     = B.CCD'
      '    AND A.BNK_CD     = E.CCD'
      '    AND B.CODEGUBN   = '#39'108'#39
      '    AND E.CODEGUBN   = '#39'107'#39
      
        '  GROUP BY A.SVG_CD, B.CODNAME, A.BNK_CD, E.CODNAME, A.FUNDS_KND' +
        '_CD')
    Left = 80
    Top = 136
    object CDSet1SVG_NM: TStringField
      FieldName = 'SVG_NM'
      Size = 100
    end
    object CDSet1BNK_NM: TStringField
      FieldName = 'BNK_NM'
      Size = 100
    end
    object CDSet1FUND1: TBCDField
      FieldName = 'FUND1'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1FUND2: TBCDField
      FieldName = 'FUND2'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1FUND3: TBCDField
      FieldName = 'FUND3'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1FUND4: TBCDField
      FieldName = 'FUND4'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1FUND6: TBCDField
      FieldName = 'FUND6'
      Precision = 32
      Size = 2
    end
    object CDSet1FUND_TOT: TBCDField
      FieldName = 'FUND_TOT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
end
