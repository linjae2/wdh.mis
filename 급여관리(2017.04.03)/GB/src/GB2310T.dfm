object GB2310S: TGB2310S
  Left = 385
  Top = 290
  BorderStyle = bsSingle
  Caption = 'GB2310S '#44553#50668#54637#47785#48324' '#44552#50529#48320#44221
  ClientHeight = 554
  ClientWidth = 668
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object stgd_List: TStringGrid
    Left = 0
    Top = 215
    Width = 668
    Height = 285
    TabStop = False
    Align = alClient
    ColCount = 4
    DefaultRowHeight = 19
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 3
    OnKeyPress = stgd_ListKeyPress
    OnSelectCell = stgd_ListSelectCell
    ColWidths = (
      73
      129
      170
      164)
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 668
    Height = 215
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 2
    object Label5: TLabel
      Left = 79
      Top = 108
      Width = 55
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51648#44553#53076#46300
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 376
      Top = 88
      Width = 60
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51648#44553#48337#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label8: TLabel
      Left = 79
      Top = 87
      Width = 55
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44553#50668#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object rg_JobType: TRzRadioGroup
      Left = 260
      Top = 30
      Width = 400
      Height = 40
      Caption = ' '
      Columns = 5
      Ctl3D = True
      FlatColor = clNavy
      FlatColorAdjustment = 130
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      GradientColorStyle = gcsMSOffice
      ItemFrameColor = 8409372
      ItemHotTrack = True
      ItemHighlightColor = 2203937
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#51649
        #53945#49688#52489#53441#51649
        #45800#49884#44036'('#47560#52712#44284')'
        #45800#49884#44036'II'
        #55148#47581#44540#47196)
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 8
      OnClick = rg_File1Click
    end
    object rg_File: TRzRadioGroup
      Left = 6
      Top = 30
      Width = 251
      Height = 40
      Caption = ' '
      Columns = 3
      Ctl3D = True
      FlatColor = clNavy
      FlatColorAdjustment = 130
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      GradientColorStyle = gcsMSOffice
      ItemFrameColor = 8409372
      ItemHotTrack = True
      ItemHighlightColor = 2203937
      ItemIndex = 0
      Items.Strings = (
        #50900#48324'DATA'
        #49548#44553'DATA'
        #45572#51201'DATA')
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 6
      OnClick = rg_File1Click
    end
    object dblcbx_Pycd: TDBLookupComboBox
      Left = 136
      Top = 104
      Width = 120
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'SMAGRP_CD'
      ListField = 'KOR_NM'
      ListSource = GBDMS.DS_Py_Kind
      ParentFont = False
      TabOrder = 1
      OnClick = rg_File1Click
    end
    object dblcbx_Hospi_Cls: TDBLookupComboBox
      Left = 436
      Top = 85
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
      TabOrder = 2
      Visible = False
      OnClick = rg_File1Click
    end
    object dtp_Pydt: TDateTimePicker
      Left = 136
      Top = 83
      Width = 120
      Height = 20
      Date = 36284.494093518520000000
      Time = 36284.494093518520000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
      OnClick = rg_File1Click
    end
    object gbx_mosalt: TGroupBox
      Left = 335
      Top = 78
      Width = 234
      Height = 48
      Align = alCustom
      Caption = #50900#48324#44553#50668' '#48320#44221#49884' '#44228#49328' '#54637#47785
      TabOrder = 3
      object cbx_Change_Careins: TCheckBox
        Left = 115
        Top = 20
        Width = 78
        Height = 17
        Caption = #51032#47308#48372#54744
        TabOrder = 0
      end
      object cbx_Change_Npen: TCheckBox
        Left = 21
        Top = 20
        Width = 78
        Height = 17
        Caption = #44397#48124#50672#44552
        TabOrder = 1
      end
      object cbx_Change_Emp: TCheckBox
        Left = 21
        Top = 20
        Width = 78
        Height = 17
        Caption = #44256#50857#48372#54744
        TabOrder = 2
      end
      object cbx_Credit: TCheckBox
        Left = 115
        Top = 20
        Width = 78
        Height = 17
        Caption = #52292#44428#50517#47448
        TabOrder = 3
      end
    end
    object GroupBox1: TGroupBox
      Left = 7
      Top = 129
      Width = 650
      Height = 77
      Align = alCustom
      Caption = '< '#48320#44221#54637#47785' >'
      Ctl3D = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 4
      DesignSize = (
        650
        77)
      object Label3: TLabel
        Left = 44
        Top = 25
        Width = 68
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44553#50668#54637#47785
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 429
        Top = 26
        Width = 132
        Height = 21
        Alignment = taCenter
        AutoSize = False
        Caption = #51068#44292' '#48320#44221' '#44552#50529
        Color = clHotLight
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label85: TLabel
        Left = 44
        Top = 49
        Width = 68
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44060#51064#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object ed_Money: TEdit
        Left = 428
        Top = 48
        Width = 133
        Height = 20
        Anchors = [akTop, akRight]
        BiDiMode = bdLeftToRight
        Ctl3D = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 999999999
        ParentBiDiMode = False
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 1
        OnExit = ed_MoneyExit
        OnKeyPress = ed_MoneyKeyPress
      end
      object bbt_Id_Insert: TBitBtn
        Left = 196
        Top = 44
        Width = 50
        Height = 25
        Caption = #52628#44032
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = bbt_Id_InsertClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFD6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE94D6DBDBFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFD6DBDB6BAE9493CBB76BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B2A1EDD986C9B26B
          AE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
          6BAE9482C8B18AE8D082E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B28CE8D179E5C974E3C778E4C988
          E7CF82C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE9493CBB8
          A6EDDB8AE8D07DE5CB79E5C979E5C97DE5CB8AE8D082C8B16BAE94D6DBDBFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFF6BAE948ACAB4A0ECD97DC7AF6BAE9478C6AD84
          E7CE82E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          6BAE949ECCBB6BAE94FFFFFF6BAE9496C9B7CCEDE5C9ECE3CCEDE597CAB76BAE
          94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFF6B
          AE949BCAB9D8F0EAD5EFE9D9F1EB9DCBBA6BAE94D6DBDBFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE949FCCBCE5F5F1E5F5F1EBF7
          F4A3CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF6BAE94A3CEBEF3FAF9A4CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94A7CFBF6BAE
          94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFFFFFFFF}
      end
      object bbt_Delete_Id: TBitBtn
        Left = 246
        Top = 44
        Width = 50
        Height = 25
        Caption = #49325#51228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = bbt_Delete_IdClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB4646C1D6DBDBFFFFFFFFFFFFFF
          FFFFD6DBDB4646C1D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
          4646C17C7CDB4646C1D6DBDBFFFFFFD6DBDB4646C17C7CDB4646C1D6DBDBFFFF
          FFFFFFFFFFFFFFFFFFFFD6DBDB4646C17272DB9D9DFF6A6ADB4646C1D6DBDB46
          46C16A6ADB9D9DFF7272DB4646C1D6DBDBFFFFFFFFFFFFFFFFFF4646C17C7CDB
          9D9DFF8484FF7D7DFF5E5EDB4646C15E5EDB7D7DFF8484FF9D9DFF7C7CDB4646
          C1FFFFFFFFFFFFFFFFFFFFFFFF4646C16A6ADB7D7DFF6C6CFF6868FF6A6AFF68
          68FF6C6CFF7D7DFF6A6ADB4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          4646C15E5EDB6868FF5E5EFF5C5CFF5E5EFF6868FF5E5EDB4646C1FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB4646C16A6AFF5C5CFF5858FF5C
          5CFF6A6AFF4646C1D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
          4646C17777DBB1B1FFABABFFAAAAFFABABFFB1B1FF7777DB4646C1D6DBDBFFFF
          FFFFFFFFFFFFFFFFFFFFD6DBDB4646C18282DBC9C9FFC2C2FFC1C1FFC1C1FFC1
          C1FFC2C2FFC9C9FF8282DB4646C1D6DBDBFFFFFFFFFFFFFFFFFF4646C18C8CDB
          E2E2FFDBDBFFD9D9FF8383DB4646C18383DBD9D9FFDBDBFFE2E2FF8C8CDB4646
          C1FFFFFFFFFFFFFFFFFFFFFFFF4646C18C8CDBEEEEFF8B8BDB4646C1FFFFFF46
          46C18B8BDBEEEEFF8C8CDB4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          4646C19191DB4646C1FFFFFFFFFFFFFFFFFF4646C19191DB4646C1FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4646C1FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      end
      object ed_ID: TEdit
        Left = 114
        Top = 45
        Width = 81
        Height = 21
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 0
        OnExit = ed_IDExit
        OnKeyDown = ed_IDKeyDown
      end
      object bbt_Delete_All: TBitBtn
        Left = 299
        Top = 44
        Width = 71
        Height = 25
        Caption = #51204#52404#49325#51228
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ModalResult = 4
        ParentFont = False
        TabOrder = 4
        OnClick = bbt_Delete_AllClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB4646C1D6DBDBFFFFFFFFFFFFFF
          FFFFD6DBDB4646C1D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
          4646C17C7CDB4646C1D6DBDBFFFFFFD6DBDB4646C17C7CDB4646C1D6DBDBFFFF
          FFFFFFFFFFFFFFFFFFFFD6DBDB4646C17272DB9D9DFF6A6ADB4646C1D6DBDB46
          46C16A6ADB9D9DFF7272DB4646C1D6DBDBFFFFFFFFFFFFFFFFFF4646C17C7CDB
          9D9DFF8484FF7D7DFF5E5EDB4646C15E5EDB7D7DFF8484FF9D9DFF7C7CDB4646
          C1FFFFFFFFFFFFFFFFFFFFFFFF4646C16A6ADB7D7DFF6C6CFF6868FF6A6AFF68
          68FF6C6CFF7D7DFF6A6ADB4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          4646C15E5EDB6868FF5E5EFF5C5CFF5E5EFF6868FF5E5EDB4646C1FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB4646C16A6AFF5C5CFF5858FF5C
          5CFF6A6AFF4646C1D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
          4646C17777DBB1B1FFABABFFAAAAFFABABFFB1B1FF7777DB4646C1D6DBDBFFFF
          FFFFFFFFFFFFFFFFFFFFD6DBDB4646C18282DBC9C9FFC2C2FFC1C1FFC1C1FFC1
          C1FFC2C2FFC9C9FF8282DB4646C1D6DBDBFFFFFFFFFFFFFFFFFF4646C18C8CDB
          E2E2FFDBDBFFD9D9FF8383DB4646C18383DBD9D9FFDBDBFFE2E2FF8C8CDB4646
          C1FFFFFFFFFFFFFFFFFFFFFFFF4646C18C8CDBEEEEFF8B8BDB4646C1FFFFFF46
          46C18B8BDBEEEEFF8C8CDB4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          4646C19191DB4646C1FFFFFFFFFFFFFFFFFF4646C19191DB4646C1FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4646C1FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      end
      object cb_Item: TColumnComboBox
        Left = 114
        Top = 21
        Width = 258
        Height = 21
        Color = clWindow
        Version = '1.3.1.1'
        Visible = True
        Ctl3D = True
        Columns = <
          item
            Color = clWindow
            ColumnType = ctText
            Width = 258
            Alignment = taLeftJustify
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
          end
          item
            Color = clWindow
            ColumnType = ctText
            Width = 5
            Alignment = taLeftJustify
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
          end>
        ComboItems = <>
        EditColumn = -1
        EditHeight = 15
        DropWidth = 200
        DropHeight = 200
        Enabled = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        GridLines = True
        ItemIndex = -1
        LookupColumn = 0
        ParentCtl3D = False
        ParentFont = False
        SortColumn = 0
        TabOrder = 5
        OnChange = cb_ItemChange
      end
    end
    object RzPanel3: TRzPanel
      Left = 5
      Top = 17
      Width = 100
      Height = 22
      Caption = #44553#50668#44396#48516
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object RzPanel1: TRzPanel
      Left = 260
      Top = 17
      Width = 100
      Height = 22
      Caption = #45824#49345#51649#51333
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
    object bbt_Exit: TBitBtn
      Left = 571
      Top = 5
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      TabOrder = 9
      OnClick = bbt_ExitClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
        C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
        474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
        585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
        D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
        A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
        606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
        C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
        A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
        84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
        D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
        904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
        91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
        D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
        9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
        7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
        DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
        9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
        7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
        E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
        7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
        D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 500
    Width = 668
    Height = 35
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    object bbt_Cancel: TBitBtn
      Left = 97
      Top = 5
      Width = 90
      Height = 25
      Caption = #52712#49548'(&R)'
      ModalResult = 4
      TabOrder = 0
      OnClick = bbt_CancelClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF276C2CFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF2B712F286D2CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFADCDB05A995F357F3B317B374C945149914E286E2DFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF4ED69A96F5BA56375BB7B7E
        C3857CC28279C18077BF7E4A924F296E2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF6FB17669B27187C98F7DC48482C6897FC4877EC3847BC2824D96532C73
        31FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB6DABA69B5728ECC968BCB9388CA8F5D
        A7653D8B4458A05E549D5A337D39FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        6FB97789C9928BCB938BCA92499B5185BA8AFFFFFF3E8C453A8741FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF58B16398D3A196D19E72BA7BA4CFA8FF
        FFFFFFFFFF429149FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        5CB6669CD4A499D3A276BE7EA6D1AAFFFFFFFFFFFFA9CEAC42924A3F8D463B89
        4238843EFFFFFFFFFFFFFFFFFFFFFFFF77C58194D19D96D2A096D19E54AB5EA6
        D2AAA4CFA94B9D5386C78D8CCB947DC0845A9B60FFFFFFFFFFFFFFFFFFFFFFFF
        BDE4C27BC785A0D7A99ED6A797D1A077C08175BC7E8ECC9793CF9B90CE9861AB
        69AFD0B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF82CC8B82CA8CA1D8AB99D4A29C
        D5A69BD4A492D09B96D19E71B8796DAE74FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFEFF9F082CC8C7CC88796D3A1A0D8AA9ED6A790CE9970BA7873B67AEDF5
        EEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEE5C278C6825E
        B9695BB56672BD7BB8DDBCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_Save: TBitBtn
      Left = 6
      Top = 5
      Width = 90
      Height = 25
      Caption = #51200#51109'(&S)'
      TabOrder = 1
      OnClick = bbt_SaveClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
        3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
        0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
        00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
        23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
        FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
        FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
        23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
        3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
  end
  object Pnl_Progress: TPanel
    Left = 149
    Top = 261
    Width = 291
    Height = 61
    BevelInner = bvLowered
    BevelWidth = 2
    TabOrder = 1
    Visible = False
    object Label9: TLabel
      Left = 14
      Top = 12
      Width = 114
      Height = 13
      Caption = #52376#47532#51473#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PgBar: TProgressBar
      Left = 13
      Top = 32
      Width = 265
      Height = 16
      TabOrder = 0
    end
  end
  object lb_List: TListBox
    Left = 394
    Top = 342
    Width = 121
    Height = 97
    TabStop = False
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 12
    TabOrder = 4
    Visible = False
  end
  object Memo1: TMemo
    Left = 56
    Top = 344
    Width = 297
    Height = 81
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 5
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 535
    Width = 668
    Height = 19
    Panels = <>
  end
  object ListBox1: TListBox
    Left = 16
    Top = 352
    Width = 97
    Height = 73
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    ItemHeight = 12
    Items.Strings = (
      #48376#48393'100%        '
      #48376#48393'            '
      #49345#50668#44552'          '
      #53945#48324#49345#50668#44552'      '
      #50668#47492#55092#44032#48708
      #54952#46020#55092#44032#48708'      '
      #51649#52293#49688#45817'        '
      #44032#51313#49688#45817'        '
      #51109#50528#51064#51652#47308#49688#45817
      #51109#50528#51064#51032#45216#54665#49324#49688#45817
      #49345#50668#49688#45817
      #44368#53685#48372#51312#48708'      '
      #51473#44256#54617#51088#44552'      '
      #45824#54617#54617#48708#48372#51312'    '
      #55092#51068#44540#47924#49688#45817
      #49884#44036#50808#49688#45817
      #45800#49884#44036#49884#44036#44553'    '
      #45800#49884#44036#65327#65332#49688#45817'  '
      #44553#50668#51312#51221#50529
      #53685#49345#51076#44552'        '
      #44553#50668#52509#50529'        '
      #44553#50668#44049#44540#49464'      '
      #49345#50668#44049#44540#49464
      #44553#50668#51452#48124#49464'      '
      #49345#50668#51452#48124#49464'      '
      #44148#44053#48372#54744#47308'      '
      #51109#44592#50836#50577#48372#54744
      #44397#48124#50672#44552'        '
      #44256#50857#48372#54744'        '
      #52292#44428#44032#50517#47448'      '
      #49345#51312#54924#48708'        '
      #44592#53440#44277#51228'1       '
      #48708#44284#49464'          '
      #44277#51228#50529#44228)
    TabOrder = 7
    Visible = False
  end
  object ListBox2: TListBox
    Left = 16
    Top = 392
    Width = 97
    Height = 73
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    ItemHeight = 12
    Items.Strings = (
      'PYMT_HUND    '
      'PYMT_BON     '
      'BNS          '
      'SPC_BNS      '
      'STVAC_BON     '
      'TVAC_BON     '
      'DUTY_ALW     '
      'FAMLY_ALW    '
      'OTH5_ALW'
      'SDAY_ALW'
      'BNS_ALW'
      'TRAF_SPRT_M  '
      'TEEN_FEE     '
      'UNIV_SPRT    '
      'HOLI_ALW     '
      'OT_ALW       '
      'PTM_PTMPY    '
      'PTM_OTPY     '
      'OTHER_PY3'
      'NORMAL_SAL   '
      'PY_T_SUM     '
      'PY_GATAX     '
      'BNS_GATAX    '
      'PY_RES_TAX'
      'BNS_RES_TAX  '
      'SPARE_2'
      'SPARE_1'
      'NPEN_MONY    '
      'EMP_INS      '
      'CREDIT_FS    '
      'OTH_INLAB    '
      'OTH_D_MN1    '
      'EXEMPT       '
      'D_MONY_SUM   ')
    TabOrder = 8
    Visible = False
  end
  object DS2: TDataSource
    DataSet = CDSet1
    Left = 81
    Top = 284
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '      SELECT PY_DT,PY_CD,HOSPI_CLS,NM,EDIT_ID,ID,   '
      '             /*'#48376#48393'100%*/              PYMT_HUND,   '
      '             /*'#48376#48393'*/                  PYMT_BON,    '
      '             /*'#51649#52293#49688#45817'*/              DUTY_ALW,    '
      '             /*'#51649#47924#49688#45817'*/              JOB_ALW,     '
      '             /*'#51652#47308#49688#45817'*/              TRT_ALW,     '
      '             /*'#51648#51221#51652#47308#49688#45817'*/          PRTRT_ALW,   '
      '             /*'#44592#49696#49688#45817'*/              TECH_ALW,    '
      '             /*'#52636#45225#49688#45817'*/              MNTR_ALW,    '
      '             /*'#48324#51221#49688#45817'*/              SPEC_ALW,    '
      '             /*'#44048#49324#49688#45817'*/              AUDT_ALW,    '
      '             /*'#48708#49436#49688#45817'*/              SEC_ALW,     '
      '             /*'#48152#51109#49688#45817'*/              LDR_ALW,     '
      '             /*'#51221#50529#49688#45817'*/              FXMN_ALW,    '
      '             /*'#51109#44592#44540#49549#49688#45817'*/          LTERM_ALW,   '
      '             /*'#44032#44228#48372#51312#49688#45817'*/          LVSPRT_ALW,  '
      '             /*'#44553#49885#48372#51312#48708'*/            MEAL_SPRT_M, '
      '             /*'#44368#53685#48372#51312#48708'*/            TRAF_SPRT_M, '
      '             /*'#44032#51313#49688#45817'*/              FAMLY_ALW,   '
      '             /*'#50948#54744#49688#45817'*/              DNGR_ALW,    '
      '             /*'#45824#50864#49688#45817'*/              DWOO_ALW,    '
      '             /*'#44592#53440#49688#45817'1*/             OTH1_ALW,    '
      '             /*'#44592#53440#49688#45817'2*/             OTH2_ALW,    '
      '             /*'#44592#53440#49688#45817'3*/             OTH3_ALW,    '
      '             /*'#51109#50528#51064#51652#47308#49688#45817'*/        OTH5_ALW,    '
      '             /*'#49345#50668#49688#45817'*/               BNS_ALW,'
      '             /*'#51109#50528#51064#51032#45216#54665#49324#49688#45817'*/    SDAY_ALW,    '
      '             /*'#44592#53440#51648#44553'1*/             OTHER_PY1,   '
      '             /*'#44592#53440#51648#44553'2*/             OTHER_PY2,   '
      '             /*'#44592#53440#51648#44553'2*/             OTHER_PY3,   '
      '             /*'#51473#44256#54617#51088#44552'*/            TEEN_FEE,    '
      '             /*'#45824#54617#54617#48708#48372#51312'*/          UNIV_SPRT,   '
      '             /*'#50629#47924#48372#51312#48708'*/            PRMT_ALW,    '
      '             /*'#55092#51068#44540#47924#49688#45817'*/          HOLI_ALW,    '
      '             /*'#49884#44036#50808#49688#45817'*/            OT_ALW,      '
      '             /*'#50556#44036#44540#47924#49688#45817'*/          NGT_ALW,     '
      '             /*'#53685#49345#50556#44540#49688#45817'*/          NNGT_ALW,    '
      '             /*'#49884#44036#51228#49884#44036#44553'*/          PTM_PTMPY,   '
      '             /*'#49884#44036#51228#65327#65332#49688#45817'*/        PTM_OTPY,    '
      '             /*'#49345#50668#44552'*/                BNS,         '
      '             /*'#53945#48324#49345#50668#44552'*/            SPC_BNS,     '
      '             /*'#52404#47141#45800#47144#48708'*/            PTRAIN_MN,   '
      '             /*'#51221#44540#49688#45817'*/              ATT_ALW,     '
      '             /*'#49457#44284#44553'*/                INCNTIV,     '
      '             /*'#50672#50900#52264#49688#45817'*/            NOREST_ALW,  '
      '             /*'#44553#50668#44049#44540#49464'*/            PY_GATAX,    '
      '             /*'#44553#50668#49464#50529#44277#51228'*/          PY_TAX_D,    '
      '             /*'#44553#50668#44592#44552#52636#50672#44552'*/        PY_FUND_MN,  '
      '             /*'#44049#44540#49464#51669#49688#50529'*/          PY_GATAX_C,  '
      '             /*'#44553#50668#51452#48124#49464'*/            PY_RES_TAX,  '
      '             /*'#49345#50668#44049#44540#49464'*/            BNS_GATAX,   '
      '             /*'#49345#50668#49464#50529#44277#51228'*/          BNS_TAX_D,   '
      '             /*'#49345#50668#44592#44552#52636#50672'*/          BNS_FUND_MN, '
      '             /*'#49345#50668#44049#44540#49464#51669#49688'*/        BNS_GATAX_C, '
      '             /*'#49345#50668#51452#48124#49464'*/            BNS_RES_TAX, '
      '             /*'#51116#54805#51200#52629'*/              JAEH_SVG,    '
      '             /*'#44540#47196#51088#51109#44592#51200#52629'*/        WKER_SVG,    '
      '             /*'#45453#50612#52492#53945#48324#49464'*/          RURAL_TAX,   '
      '             /*'#48708#44284#49464'*/                EXEMPT,      '
      '             /*'#44368#50896#44277#51228#44552'*/            TEACH_MN,    '
      '             /*'#44368#50896#44277#51228#45824#52636'*/          TEACH_LND,   '
      '             /*'#44397#48124#50672#44552'*/              NPEN_MONY,   '
      '             /*'#51032#47308#48372#54744#47308'*/            SPARE_2,'
      '             /*'#51032#47308#48372#54744#47308'*/            SPARE_1,'
      '             /*'#47560#51012#44552#44256#49345#54872'*/          VILBNK_RPY,  '
      '             /*'#45432#51312#54924#48708'*/              UNFEE_DED,   '
      '             /*'#44592#49689#49324#48708'*/              DON_DED,     '
      '             /*'#51109#44592#48156#51204#44592#44552'*/          LFUND_DED,   '
      '             /*'#44036#54840#54801#54924#48708'*/            ASCN_DED,    '
      '             /*'#54632#49688#54924#48708'*/              HAMSU_DED,   '
      '             /*'#51452#52264#50836#44552'*/              PARKI_DED,   '
      '             /*'#51008#54665#45824#52636#49345#54872'*/          BNKLN_DED,   '
      '             /*'#44592#48512#44552'*/                DONAT_MONY,  '
      '             /*'#44592#53440#53580#45768#49828'*/            OTH_TENNIS,  '
      '             /*'#44592#53440#51032#44397'*/              OTH_DR,      '
      '             /*'#44592#53440#45236#44284#51076#49345'*/          OTH_INLAB,   '
      '             /*'#44592#53440#44277#51228#44552#50529'1*/         OTH_D_MN1,   '
      '             /*'#44592#53440#44277#51228#44552#50529'2*/         OTH_D_MN2,   '
      '             /*'#51221#49328#50696#52824#44552'*/            DEPOSIT,     '
      '             /*'#46020#49436#51105#51648#45824'*/            BOOK_MAGA,   '
      '             /*'#44256#50857#48372#54744'*/              EMP_INS,     '
      '             /*'#49328#51116#48372#54744'*/              INDI_INS,    '
      '             /*'#44277#51228#50529#44228'*/              D_MONY_SUM,  '
      '             /*'#44553#50668#52509#50529'*/              PY_T_SUM,    '
      '             /*'#49892#49688#47161#50529'*/              NETINCOM,    '
      '             /*'#52292#44428#44032#50517#47448'*/            CREDIT_FS,   '
      '             /*'#45817#51649#48708'*/                ONWTCH_MN,   '
      '             /*'#47749#51208#55092#44032#48708'*/            TVAC_BON,    '
      '             /*'#50668#47492#55092#44032#48708'*/            STVAC_BON,   '
      '             /*'#50672#44396#48372#51312#48708'*/            RSRCH_ALW,   '
      '             /*'#44397#44256#44368#50896#48372#51312'*/          NT_TEACH_S,  '
      '             /*'#51221#50529#44368#50977#51648#50896#48708'*/        FX_EDU_S,    '
      '             /*'#44368#51116#50672#44396#48708'*/            TEXT_RSRCH,  '
      '             /*'#44368#49688#51649#50672#44396#48708'*/          PROF_RSRCH,  '
      '             /*'#44368#49688#51649#52824#44284#49457#44284#44553'*/      PROF_DENBN,  '
      '             /*'#47749#51208#44540#47924#49688#45817'*/          TVAC_WKALW,  '
      '             /*'#48324#51221#51649#52293#49688#45817'*/          SP_C_ALW,    '
      '             /*'#48324#51221#50629#47924#48372#51312#49688#45817'*/      SP_P_ALW,    '
      '             /*'#48324#51221#51204#47928#51649#49688#45817'*/        SP_E_ALW,    '
      '             /*'#53685#49345#51076#44552'*/              NORMAL_SAL,'
      'ISNULL(COO_TRT_ALW,0) COO_TRT_ALW'
      'From    GBMOSALT')
    Left = 40
    Top = 280
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1PYMT_HUND: TFloatField
      FieldName = 'PYMT_HUND'
    end
    object CDSet1PYMT_BON: TFloatField
      FieldName = 'PYMT_BON'
    end
    object CDSet1DUTY_ALW: TFloatField
      FieldName = 'DUTY_ALW'
    end
    object CDSet1JOB_ALW: TFloatField
      FieldName = 'JOB_ALW'
    end
    object CDSet1TRT_ALW: TFloatField
      FieldName = 'TRT_ALW'
    end
    object CDSet1PRTRT_ALW: TFloatField
      FieldName = 'PRTRT_ALW'
    end
    object CDSet1TECH_ALW: TFloatField
      FieldName = 'TECH_ALW'
    end
    object CDSet1MNTR_ALW: TFloatField
      FieldName = 'MNTR_ALW'
    end
    object CDSet1SPEC_ALW: TFloatField
      FieldName = 'SPEC_ALW'
    end
    object CDSet1AUDT_ALW: TFloatField
      FieldName = 'AUDT_ALW'
    end
    object CDSet1SEC_ALW: TFloatField
      FieldName = 'SEC_ALW'
    end
    object CDSet1LDR_ALW: TFloatField
      FieldName = 'LDR_ALW'
    end
    object CDSet1FXMN_ALW: TFloatField
      FieldName = 'FXMN_ALW'
    end
    object CDSet1LTERM_ALW: TFloatField
      FieldName = 'LTERM_ALW'
    end
    object CDSet1LVSPRT_ALW: TFloatField
      FieldName = 'LVSPRT_ALW'
    end
    object CDSet1MEAL_SPRT_M: TFloatField
      FieldName = 'MEAL_SPRT_M'
    end
    object CDSet1TRAF_SPRT_M: TFloatField
      FieldName = 'TRAF_SPRT_M'
    end
    object CDSet1FAMLY_ALW: TFloatField
      FieldName = 'FAMLY_ALW'
    end
    object CDSet1DNGR_ALW: TFloatField
      FieldName = 'DNGR_ALW'
    end
    object CDSet1DWOO_ALW: TFloatField
      FieldName = 'DWOO_ALW'
    end
    object CDSet1OTH1_ALW: TFloatField
      FieldName = 'OTH1_ALW'
    end
    object CDSet1OTH2_ALW: TFloatField
      FieldName = 'OTH2_ALW'
    end
    object CDSet1OTH3_ALW: TFloatField
      FieldName = 'OTH3_ALW'
    end
    object CDSet1OTHER_PY1: TFloatField
      FieldName = 'OTHER_PY1'
    end
    object CDSet1OTHER_PY2: TFloatField
      FieldName = 'OTHER_PY2'
    end
    object CDSet1TEEN_FEE: TFloatField
      FieldName = 'TEEN_FEE'
    end
    object CDSet1UNIV_SPRT: TFloatField
      FieldName = 'UNIV_SPRT'
    end
    object CDSet1PRMT_ALW: TFloatField
      FieldName = 'PRMT_ALW'
    end
    object CDSet1HOLI_ALW: TFloatField
      FieldName = 'HOLI_ALW'
    end
    object CDSet1OT_ALW: TFloatField
      FieldName = 'OT_ALW'
    end
    object CDSet1NGT_ALW: TFloatField
      FieldName = 'NGT_ALW'
    end
    object CDSet1NNGT_ALW: TFloatField
      FieldName = 'NNGT_ALW'
    end
    object CDSet1PTM_PTMPY: TFloatField
      FieldName = 'PTM_PTMPY'
    end
    object CDSet1PTM_OTPY: TFloatField
      FieldName = 'PTM_OTPY'
    end
    object CDSet1BNS: TFloatField
      FieldName = 'BNS'
    end
    object CDSet1SPC_BNS: TFloatField
      FieldName = 'SPC_BNS'
    end
    object CDSet1PTRAIN_MN: TFloatField
      FieldName = 'PTRAIN_MN'
    end
    object CDSet1ATT_ALW: TFloatField
      FieldName = 'ATT_ALW'
    end
    object CDSet1INCNTIV: TFloatField
      FieldName = 'INCNTIV'
    end
    object CDSet1NOREST_ALW: TFloatField
      FieldName = 'NOREST_ALW'
    end
    object CDSet1PY_GATAX: TFloatField
      FieldName = 'PY_GATAX'
    end
    object CDSet1PY_TAX_D: TFloatField
      FieldName = 'PY_TAX_D'
    end
    object CDSet1PY_FUND_MN: TFloatField
      FieldName = 'PY_FUND_MN'
    end
    object CDSet1PY_GATAX_C: TFloatField
      FieldName = 'PY_GATAX_C'
    end
    object CDSet1PY_RES_TAX: TFloatField
      FieldName = 'PY_RES_TAX'
    end
    object CDSet1BNS_GATAX: TFloatField
      FieldName = 'BNS_GATAX'
    end
    object CDSet1BNS_TAX_D: TFloatField
      FieldName = 'BNS_TAX_D'
    end
    object CDSet1BNS_FUND_MN: TFloatField
      FieldName = 'BNS_FUND_MN'
    end
    object CDSet1BNS_GATAX_C: TFloatField
      FieldName = 'BNS_GATAX_C'
    end
    object CDSet1BNS_RES_TAX: TFloatField
      FieldName = 'BNS_RES_TAX'
    end
    object CDSet1JAEH_SVG: TFloatField
      FieldName = 'JAEH_SVG'
    end
    object CDSet1WKER_SVG: TFloatField
      FieldName = 'WKER_SVG'
    end
    object CDSet1RURAL_TAX: TFloatField
      FieldName = 'RURAL_TAX'
    end
    object CDSet1EXEMPT: TFloatField
      FieldName = 'EXEMPT'
    end
    object CDSet1TEACH_MN: TFloatField
      FieldName = 'TEACH_MN'
    end
    object CDSet1TEACH_LND: TFloatField
      FieldName = 'TEACH_LND'
    end
    object CDSet1NPEN_MONY: TFloatField
      FieldName = 'NPEN_MONY'
    end
    object CDSet1VILBNK_RPY: TFloatField
      FieldName = 'VILBNK_RPY'
    end
    object CDSet1UNFEE_DED: TFloatField
      FieldName = 'UNFEE_DED'
    end
    object CDSet1DON_DED: TFloatField
      FieldName = 'DON_DED'
    end
    object CDSet1LFUND_DED: TFloatField
      FieldName = 'LFUND_DED'
    end
    object CDSet1ASCN_DED: TFloatField
      FieldName = 'ASCN_DED'
    end
    object CDSet1HAMSU_DED: TFloatField
      FieldName = 'HAMSU_DED'
    end
    object CDSet1PARKI_DED: TFloatField
      FieldName = 'PARKI_DED'
    end
    object CDSet1BNKLN_DED: TFloatField
      FieldName = 'BNKLN_DED'
    end
    object CDSet1DONAT_MONY: TFloatField
      FieldName = 'DONAT_MONY'
    end
    object CDSet1OTH_TENNIS: TFloatField
      FieldName = 'OTH_TENNIS'
    end
    object CDSet1OTH_DR: TFloatField
      FieldName = 'OTH_DR'
    end
    object CDSet1OTH_INLAB: TFloatField
      FieldName = 'OTH_INLAB'
    end
    object CDSet1OTH_D_MN1: TFloatField
      FieldName = 'OTH_D_MN1'
    end
    object CDSet1OTH_D_MN2: TFloatField
      FieldName = 'OTH_D_MN2'
    end
    object CDSet1DEPOSIT: TFloatField
      FieldName = 'DEPOSIT'
    end
    object CDSet1BOOK_MAGA: TFloatField
      FieldName = 'BOOK_MAGA'
    end
    object CDSet1EMP_INS: TFloatField
      FieldName = 'EMP_INS'
    end
    object CDSet1INDI_INS: TFloatField
      FieldName = 'INDI_INS'
    end
    object CDSet1D_MONY_SUM: TFloatField
      FieldName = 'D_MONY_SUM'
    end
    object CDSet1PY_T_SUM: TFloatField
      FieldName = 'PY_T_SUM'
    end
    object CDSet1NETINCOM: TFloatField
      FieldName = 'NETINCOM'
    end
    object CDSet1CREDIT_FS: TFloatField
      FieldName = 'CREDIT_FS'
    end
    object CDSet1ONWTCH_MN: TFloatField
      FieldName = 'ONWTCH_MN'
    end
    object CDSet1TVAC_BON: TFloatField
      FieldName = 'TVAC_BON'
    end
    object CDSet1RSRCH_ALW: TFloatField
      FieldName = 'RSRCH_ALW'
    end
    object CDSet1NT_TEACH_S: TFloatField
      FieldName = 'NT_TEACH_S'
    end
    object CDSet1FX_EDU_S: TFloatField
      FieldName = 'FX_EDU_S'
    end
    object CDSet1TEXT_RSRCH: TFloatField
      FieldName = 'TEXT_RSRCH'
    end
    object CDSet1PROF_RSRCH: TFloatField
      FieldName = 'PROF_RSRCH'
    end
    object CDSet1PROF_DENBN: TFloatField
      FieldName = 'PROF_DENBN'
    end
    object CDSet1TVAC_WKALW: TFloatField
      FieldName = 'TVAC_WKALW'
    end
    object CDSet1SP_C_ALW: TFloatField
      FieldName = 'SP_C_ALW'
    end
    object CDSet1SP_P_ALW: TFloatField
      FieldName = 'SP_P_ALW'
    end
    object CDSet1SP_E_ALW: TFloatField
      FieldName = 'SP_E_ALW'
    end
    object CDSet1NORMAL_SAL: TFloatField
      FieldName = 'NORMAL_SAL'
    end
    object CDSet1COO_TRT_ALW: TFloatField
      FieldName = 'COO_TRT_ALW'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1OTH5_ALW: TBCDField
      FieldName = 'OTH5_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1STVAC_BON: TBCDField
      FieldName = 'STVAC_BON'
      Precision = 16
      Size = 2
    end
    object CDSet1SDAY_ALW: TBCDField
      FieldName = 'SDAY_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1OTHER_PY3: TBCDField
      FieldName = 'OTHER_PY3'
      Precision = 16
      Size = 2
    end
    object CDSet1SPARE_1: TBCDField
      FieldName = 'SPARE_1'
      Precision = 16
      Size = 2
    end
    object CDSet1SPARE_2: TBCDField
      FieldName = 'SPARE_2'
      Precision = 16
      Size = 2
    end
    object CDSet1BNS_ALW: TBCDField
      FieldName = 'BNS_ALW'
      Precision = 16
      Size = 2
    end
  end
end
