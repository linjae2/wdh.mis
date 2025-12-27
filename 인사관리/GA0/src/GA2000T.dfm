object GA2000S: TGA2000S
  Left = 317
  Top = 153
  BorderStyle = bsSingle
  Caption = 'GA2000S '#52292#50857#51064#50896#46321#47197
  ClientHeight = 545
  ClientWidth = 680
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 680
    Height = 545
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 1
      Top = 1
      Width = 678
      Height = 57
      Align = alTop
      TabOrder = 0
      object Label2: TLabel
        Left = 22
        Top = 28
        Width = 46
        Height = 13
        Caption = #45380'  '#46020
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 144
        Top = 28
        Width = 46
        Height = 13
        Caption = #52264'  '#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object SpinYr: TSpinEdit
        Left = 72
        Top = 23
        Width = 57
        Height = 22
        MaxValue = 2090
        MinValue = 1980
        TabOrder = 0
        Value = 2004
        OnChange = SpinYrChange
      end
      object SpinWorkAt: TSpinEdit
        Left = 195
        Top = 23
        Width = 49
        Height = 22
        MaxValue = 10
        MinValue = 1
        TabOrder = 1
        Value = 1
        OnChange = SpinWorkAtChange
      end
      object bbt_find: TBitBtn
        Left = 246
        Top = 21
        Width = 80
        Height = 25
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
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
      object Panel2: TPanel
        Left = 0
        Top = -1
        Width = 107
        Height = 19
        BevelOuter = bvNone
        Caption = #51312#54924#51312#44148
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object bbt_print: TBitBtn
        Left = 326
        Top = 21
        Width = 80
        Height = 25
        Caption = #51064#49604'(&P)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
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
      object bbt_close: TBitBtn
        Left = 504
        Top = 21
        Width = 80
        Height = 25
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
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
      object bbn_EXCEL: TBitBtn
        Left = 406
        Top = 21
        Width = 98
        Height = 25
        Caption = '&EXCEL'#48320#54872
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = bbn_EXCELClick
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
    object DBGridEH1: TDBGridEH
      Left = 1
      Top = 142
      Width = 678
      Height = 383
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      FooterRowCount = 0
      FrozenCols = 0
      TitleHeight = 0
      TitleLines = 0
      RowsHeight = 0
      RowLines = 0
      DrawMemoText = False
      Columns = <
        item
          FieldName = 'EXP_WORKAT'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 34
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'LuJOBTYPE'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 151
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'LuFIELD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 129
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'LuPOSRK'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 80
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'RECTNO'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'CalPASSCOUNT'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 153
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object GroupBox2: TGroupBox
      Left = 1
      Top = 58
      Width = 678
      Height = 84
      Align = alTop
      TabOrder = 1
      object Label10: TLabel
        Left = 21
        Top = 28
        Width = 46
        Height = 13
        Caption = #51649'  '#51333
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 469
        Top = 28
        Width = 46
        Height = 13
        Caption = #51649'  '#44553
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label1: TLabel
        Left = 245
        Top = 28
        Width = 46
        Height = 13
        Caption = #48516'  '#50556
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 21
        Top = 60
        Width = 60
        Height = 13
        Caption = #52292#50857#51064#50896
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 172
        Top = 60
        Width = 135
        Height = 13
        Caption = #54596#44592#49884#54744#54633#44201#51088#48176#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object SpinNo: TSpinEdit
        Left = 93
        Top = 55
        Width = 57
        Height = 22
        MaxValue = 1000
        MinValue = 1
        TabOrder = 3
        Value = 1
      end
      object SpinPassNo: TSpinEdit
        Left = 308
        Top = 55
        Width = 57
        Height = 22
        Color = clWhite
        MaxValue = 1000
        MinValue = 1
        TabOrder = 4
        Value = 1
      end
      object DBLCBoxJob: TDBLookupComboBox
        Left = 71
        Top = 24
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS005
        TabOrder = 0
        OnClick = DBLCBoxJobClick
        OnExit = DBLCBoxJobClick
      end
      object DBLCBoxPos: TDBLookupComboBox
        Left = 522
        Top = 24
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'POSRK_CD'
        ListField = 'NM'
        ListSource = GADMCOS.DS0507
        TabOrder = 2
      end
      object DBLCBoxField: TDBLookupComboBox
        Left = 299
        Top = 24
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS006
        TabOrder = 1
        OnKeyDown = DBLCBoxFieldKeyDown
      end
      object bbt_input: TBitBtn
        Left = 367
        Top = 52
        Width = 80
        Height = 25
        Caption = #52628#44032'(&N)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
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
      object Panel1: TPanel
        Left = 0
        Top = -1
        Width = 107
        Height = 19
        BevelOuter = bvNone
        Caption = #51077#47141#49324#54637
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
      end
      object bbt_delete: TBitBtn
        Left = 448
        Top = 52
        Width = 80
        Height = 25
        Caption = #49325#51228'(&D)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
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
      object bbt_save: TBitBtn
        Left = 528
        Top = 52
        Width = 80
        Height = 25
        Caption = #51200#51109'(&S)'
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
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
    end
    object StatusBar1: TStatusBar
      Left = 1
      Top = 525
      Width = 678
      Height = 19
      Panels = <>
      SimplePanel = True
      SimpleText = #47676#51200' '#51312#54924#47196' '#54869#51064#54616#49888' '#54980', '#49352#47196#50868' '#45936#51060#53440#47484' '#52628#44032#54616#49464#50836
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 344
    Top = 193
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    BeforeDelete = CDSet1BeforeDelete
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT  * FROM GARECNOT')
    Left = 287
    Top = 193
    object CDSet1YR: TStringField
      Tag = 1
      DisplayLabel = #45380#46020
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1EXP_WORKAT: TBCDField
      Tag = 1
      DisplayLabel = #52264#49688
      FieldName = 'EXP_WORKAT'
      Precision = 16
      Size = 2
    end
    object CDSet1LuJOBTYPE: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'LuJOBTYPE'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1LuFIELD: TStringField
      Tag = 1
      DisplayLabel = #48516#50556
      FieldKind = fkLookup
      FieldName = 'LuFIELD'
      LookupDataSet = GADMCOS.CDSet006
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FIELD_CD'
      Lookup = True
    end
    object CDSet1LuPOSRK: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'LuPOSRK'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1RECTNO: TBCDField
      Tag = 1
      DisplayLabel = #52292#50857#51064#50896
      FieldName = 'RECTNO'
      Precision = 12
      Size = 0
    end
    object CDSet1CalPASSCOUNT: TIntegerField
      Tag = 1
      DisplayLabel = #54596#44592#49884#54744#54633#44201#51088#49688
      FieldKind = fkCalculated
      FieldName = 'CalPASSCOUNT'
      Calculated = True
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1FIELD_CD: TStringField
      FieldName = 'FIELD_CD'
    end
    object CDSet1EXM_PASSNO: TBCDField
      FieldName = 'EXM_PASSNO'
      Precision = 12
      Size = 0
    end
    object CDSet1RSLT_REM: TStringField
      FieldName = 'RSLT_REM'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
end
