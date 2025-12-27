object GA4800S: TGA4800S
  Left = 254
  Top = 176
  BorderStyle = bsSingle
  Caption = 'GA4800S '#48372#49688#44368#50977#51060#49688#51088#44288#47532
  ClientHeight = 476
  ClientWidth = 882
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
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox3: TGroupBox
    Left = 0
    Top = 0
    Width = 882
    Height = 89
    Align = alTop
    Caption = '['#51312#54924#51312#44148']'
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 27
      Width = 75
      Height = 13
      Caption = #44368#50977#44284#51221#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 155
      Top = 59
      Width = 60
      Height = 13
      Caption = #44368#50977#52264#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 30
      Top = 59
      Width = 60
      Height = 13
      Caption = #44368#50977#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBLCBox_Edu: TDBLookupComboBox
      Left = 94
      Top = 23
      Width = 219
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'EDU_CRSE_CD'
      ListField = 'EDU_CRSE_NM'
      ListSource = GADMCOS.DS_edu
      TabOrder = 0
    end
    object SpinEd_Chasu: TSpinEdit
      Left = 219
      Top = 54
      Width = 57
      Height = 22
      MaxLength = 4
      MaxValue = 100
      MinValue = 1
      TabOrder = 1
      Value = 1
    end
    object SpinEd_Yr: TSpinEdit
      Left = 95
      Top = 54
      Width = 57
      Height = 22
      MaxLength = 4
      MaxValue = 2090
      MinValue = 1980
      TabOrder = 2
      Value = 2004
    end
    object bbt_find: TBitBtn
      Left = 595
      Top = 20
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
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
    object bbt_save: TBitBtn
      Left = 676
      Top = 20
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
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
    object bbt_close: TBitBtn
      Left = 757
      Top = 20
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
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
    object RG1: TRadioGroup
      Left = 325
      Top = 16
      Width = 251
      Height = 65
      Caption = '['#44396#48516']'
      Columns = 3
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #51204#52404
        #51060#49688#51088
        #48120#51060#49688#51088)
      ParentFont = False
      TabOrder = 6
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 80
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
    object bbn_EXCEL1: TBitBtn
      Left = 596
      Top = 52
      Width = 140
      Height = 25
      Caption = 'EXCEL'#48320#54872'('#50896#45236')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = bbn_EXCEL1Click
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
    object bbn_EXCEL2: TBitBtn
      Left = 736
      Top = 52
      Width = 140
      Height = 25
      Caption = 'EXCEL'#48320#54872'('#50896#50808')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = bbn_EXCEL2Click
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 89
    Width = 433
    Height = 368
    Align = alLeft
    Caption = #50896#45236
    TabOrder = 1
    object DBGridEH2: TDBGridEH
      Left = 2
      Top = 25
      Width = 429
      Height = 341
      Align = alBottom
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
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
          FieldName = 'COMP_YN'
          PickList.Strings = (
            'Y'
            'N')
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 58
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'ID'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 68
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'NM'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 65
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'SSN'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 86
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'Lu_DEPT_CD'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 103
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 80
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #50896'  '#45236
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object pl_Wait2: TPanel
      Left = 84
      Top = 73
      Width = 253
      Height = 56
      BevelInner = bvLowered
      BevelWidth = 2
      Caption = 'pl_Wait2'
      Color = 8421631
      TabOrder = 2
      Visible = False
      object Label5: TLabel
        Left = 59
        Top = 21
        Width = 160
        Height = 13
        Caption = #51088#47308#48320#54872' '#51473' '#51077#45768#45796'...'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Animate1: TAnimate
        Left = 17
        Top = 5
        Width = 16
        Height = 16
        Active = True
        CommonAVI = aviFindComputer
        StopFrame = 8
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 432
    Top = 89
    Width = 450
    Height = 368
    Align = alRight
    Caption = #50896#50808
    TabOrder = 2
    object DBGridEH3: TDBGridEH
      Left = 2
      Top = 24
      Width = 446
      Height = 342
      Align = alBottom
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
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
          FieldName = 'RE_EDU_YN'
          PickList.Strings = (
            'Y'
            'N')
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 59
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'LICNO'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 62
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'NM'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 69
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'SSN'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51452#48124#46321#47197#48264#54840
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 88
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'ORGN_NM'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 8388672
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 131
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object Panel3: TPanel
      Left = 0
      Top = 0
      Width = 80
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #50896'  '#50808
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel4: TPanel
      Left = 95
      Top = 71
      Width = 253
      Height = 56
      BevelInner = bvLowered
      BevelWidth = 2
      Caption = 'pl_Wait2'
      Color = 8421631
      TabOrder = 2
      Visible = False
      object Label1: TLabel
        Left = 59
        Top = 21
        Width = 160
        Height = 13
        Caption = #51088#47308#48320#54872' '#51473' '#51077#45768#45796'...'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Animate2: TAnimate
        Left = 17
        Top = 5
        Width = 16
        Height = 16
        Active = True
        CommonAVI = aviFindComputer
        StopFrame = 8
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 457
    Width = 882
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 207
    Top = 194
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 707
    Top = 194
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      'Select A.*,'
      '   B.NM NM,   '
      '   B.SSN SSN'
      'From GAEDUSAT A, GAINSAMT B'
      'WHERE A.ID = B.ID')
    Left = 166
    Top = 194
    object CDSet1EDU_YR: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45380#46020
      FieldName = 'EDU_YR'
    end
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      Tag = 1
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
    end
    object CDSet1Lu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet1COMP_YN: TStringField
      Tag = 1
      DisplayLabel = #51060#49688#50668#48512
      FieldName = 'COMP_YN'
    end
    object CDSet1EDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet1EDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1ATT_PTS: TBCDField
      FieldName = 'ATT_PTS'
      Precision = 12
      Size = 0
    end
    object CDSet1ATT: TBCDField
      FieldName = 'ATT'
      Precision = 12
      Size = 0
    end
    object CDSet1TEST_PTS: TBCDField
      FieldName = 'TEST_PTS'
      Precision = 12
      Size = 0
    end
    object CDSet1EDU_PTS: TBCDField
      FieldName = 'EDU_PTS'
      Precision = 5
      Size = 1
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1CONFER: TBCDField
      FieldName = 'CONFER'
      Precision = 12
      Size = 0
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet2BeforePost
    Parameters = <>
    SQL.Strings = (
      'Select * From GAOEDNRT')
    Left = 665
    Top = 194
    object CDSet2EDU_YR: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45380#46020
      FieldName = 'EDU_YR'
    end
    object CDSet2NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet2SSN: TStringField
      Tag = 1
      FieldName = 'SSN'
    end
    object CDSet2LICNO: TStringField
      Tag = 1
      DisplayLabel = #47732#54728#48264#54840
      FieldName = 'LICNO'
    end
    object CDSet2ORGN_NM: TStringField
      Tag = 1
      DisplayLabel = #49548#49549#44592#44288
      FieldName = 'ORGN_NM'
    end
    object CDSet2RE_EDU_YN: TStringField
      Tag = 1
      DisplayLabel = #51060#49688#50668#48512
      FieldName = 'RE_EDU_YN'
    end
    object CDSet2EDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet2EDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet2TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet2ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet2EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet2EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 847
    Top = 66
  end
end
