object GC9003S: TGC9003S
  Left = 366
  Top = 145
  BorderStyle = bsSingle
  Caption = 'GC9003S '#44592#52488#53076#46300' '#51312#54924
  ClientHeight = 441
  ClientWidth = 409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 409
    Height = 441
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 9
      Top = 88
      Width = 391
      Height = 297
      Align = alClient
      BorderStyle = bsNone
      DataSource = DSDept
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = DBGrid1DblClick
      Columns = <
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'DEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436#53076#46300
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 92
          Visible = True
        end
        item
          Color = clInfoBk
          Expanded = False
          FieldName = 'DEPT_NM'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436#47749
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 252
          Visible = True
        end>
    end
    object Panel4: TPanel
      Left = 9
      Top = 9
      Width = 391
      Height = 79
      Align = alTop
      BorderWidth = 8
      TabOrder = 1
      object Panel1: TPanel
        Left = 9
        Top = 42
        Width = 373
        Height = 28
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object rg_Search: TRadioGroup
          Left = 0
          Top = -5
          Width = 117
          Height = 33
          Columns = 2
          DragCursor = crDefault
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ItemIndex = 1
          Items.Strings = (
            #53076#46300
            #51060#47492)
          ParentFont = False
          TabOrder = 0
          OnClick = rg_SearchClick
          OnExit = rg_SearchExit
        end
        object ed_Search: TEdit
          Left = 119
          Top = 3
          Width = 187
          Height = 21
          CharCase = ecUpperCase
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 1
          OnKeyDown = ed_SearchKeyDown
        end
        object bbt_Search: TBitBtn
          Left = 309
          Top = 2
          Width = 63
          Height = 23
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = bbt_SearchClick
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
      object RGrp1: TRadioGroup
        Left = 9
        Top = 9
        Width = 373
        Height = 33
        Align = alTop
        BiDiMode = bdLeftToRight
        Caption = #44592#52488#53076#46300#49440#53469
        Color = clBtnFace
        Columns = 3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ItemIndex = 0
        Items.Strings = (
          #48512'   '#49436
          #44228'   '#51221
          #44144#47000#52376)
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        TabOrder = 0
        OnClick = bbt_SearchClick
      end
    end
    object Panel2: TPanel
      Left = 9
      Top = 385
      Width = 391
      Height = 47
      Align = alBottom
      TabOrder = 2
      object bbt_Exit: TBitBtn
        Left = 294
        Top = 9
        Width = 87
        Height = 32
        Caption = #51333#47308'(ESC)'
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
      object Bbt_Sel: TBitBtn
        Left = 206
        Top = 9
        Width = 87
        Height = 32
        Caption = #49440#53469
        Enabled = False
        TabOrder = 1
        OnClick = Bbt_SelClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          555555555555555555555555555555555555555555FF55555555555559055555
          55555555577FF5555555555599905555555555557777F5555555555599905555
          555555557777FF5555555559999905555555555777777F555555559999990555
          5555557777777FF5555557990599905555555777757777F55555790555599055
          55557775555777FF5555555555599905555555555557777F5555555555559905
          555555555555777FF5555555555559905555555555555777FF55555555555579
          05555555555555777FF5555555555557905555555555555777FF555555555555
          5990555555555555577755555555555555555555555555555555}
        NumGlyphs = 2
      end
    end
  end
  object DSDept: TDataSource
    DataSet = CDSetDEPT
    Left = 72
    Top = 143
  end
  object DSAcct: TDataSource
    DataSet = CDSetACCT
    Left = 88
    Top = 202
  end
  object DSVendor: TDataSource
    DataSet = CDSetVendor
    Left = 80
    Top = 256
  end
  object CDSetDEPT: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select'
      '  DEPT_CD,'
      '  DEPT_NM'
      'from    CCDEPART'
      'Where DEPT_CD like '#39'%'#39
      '  AND (GAR_DTE IS NULL OR GAR_DTE > '#39'20040708'#39')')
    Left = 56
    Top = 144
    object CDSetDEPTDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSetDEPTDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
  end
  object CDSetACCT: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select  ACCT_CD,'
      '          ACCT_NM'
      ' from GCCACCTT'
      ' WHERE  ACCT_CD like '#39'%'#39' '
      '  AND  IN_ACCT_YN = '#39'Y'#39
      ' ORDER BY ACCT_CD')
    Left = 64
    Top = 200
    object CDSetACCTACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetACCTACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
  end
  object CDSetVendor: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select BIZSNO, VENDOR_NM'
      'from  GEVNDIFT'
      'Where  BIZSNO like '#39'%'#39
      ' and  ISNULL(VALID, '#39'Y'#39') != '#39'N'#39'   '
      ' ORDER BY BIZSNO')
    Left = 64
    Top = 256
    object CDSetVendorBIZSNO: TStringField
      FieldName = 'BIZSNO'
      EditMask = '999-99-99999;0;_'
      Size = 13
    end
    object CDSetVendorVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
  end
end
