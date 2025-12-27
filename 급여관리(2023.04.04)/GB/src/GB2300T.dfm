object GB2300S: TGB2300S
  Left = 1454
  Top = 169
  BorderStyle = bsSingle
  Caption = 'GB2300S-'#44553#50668'DATA '#44060#51064#48324' '#44552#50529' '#48320#44221
  ClientHeight = 652
  ClientWidth = 695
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label14: TLabel
    Left = 315
    Top = 208
    Width = 72
    Height = 12
    Caption = #55092#51068#44540#47924#49884#44036
  end
  object stgd_Data: TAdvStringGrid
    Left = 0
    Top = 233
    Width = 695
    Height = 358
    Cursor = crDefault
    Align = alClient
    ColCount = 10
    DefaultRowHeight = 21
    RowCount = 102
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 5
    OnDrawCell = stgd_DataDrawCell
    OnGetAlignment = stgd_DataGetAlignment
    OnClickCell = stgd_DataClickCell
    OnCanEditCell = stgd_DataCanEditCell
    OnCellValidate = stgd_DataCellValidate
    OnCheckBoxClick = stgd_DataCheckBoxClick
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'MS Sans Serif'
    ActiveCellFont.Style = [fsBold]
    AutoNumAlign = True
    ControlLook.FixedGradientHoverFrom = clGray
    ControlLook.FixedGradientHoverTo = clWhite
    ControlLook.FixedGradientDownFrom = clGray
    ControlLook.FixedGradientDownTo = clSilver
    ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
    ControlLook.DropDownHeader.Font.Color = clWindowText
    ControlLook.DropDownHeader.Font.Height = -11
    ControlLook.DropDownHeader.Font.Name = 'Tahoma'
    ControlLook.DropDownHeader.Font.Style = []
    ControlLook.DropDownHeader.Visible = True
    ControlLook.DropDownHeader.Buttons = <>
    ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
    ControlLook.DropDownFooter.Font.Color = clWindowText
    ControlLook.DropDownFooter.Font.Height = -11
    ControlLook.DropDownFooter.Font.Name = 'MS Sans Serif'
    ControlLook.DropDownFooter.Font.Style = []
    ControlLook.DropDownFooter.Visible = True
    ControlLook.DropDownFooter.Buttons = <>
    Filter = <>
    FilterDropDown.Font.Charset = DEFAULT_CHARSET
    FilterDropDown.Font.Color = clWindowText
    FilterDropDown.Font.Height = -11
    FilterDropDown.Font.Name = 'MS Sans Serif'
    FilterDropDown.Font.Style = []
    FilterDropDownClear = '(All)'
    FixedColWidth = 25
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FloatFormat = ' %.0n'
    Look = glClassic
    PrintSettings.DateFormat = 'dd/mm/yyyy'
    PrintSettings.Font.Charset = DEFAULT_CHARSET
    PrintSettings.Font.Color = clWindowText
    PrintSettings.Font.Height = -11
    PrintSettings.Font.Name = 'MS Sans Serif'
    PrintSettings.Font.Style = []
    PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
    PrintSettings.FixedFont.Color = clWindowText
    PrintSettings.FixedFont.Height = -11
    PrintSettings.FixedFont.Name = 'MS Sans Serif'
    PrintSettings.FixedFont.Style = []
    PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
    PrintSettings.HeaderFont.Color = clWindowText
    PrintSettings.HeaderFont.Height = -11
    PrintSettings.HeaderFont.Name = 'MS Sans Serif'
    PrintSettings.HeaderFont.Style = []
    PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
    PrintSettings.FooterFont.Color = clWindowText
    PrintSettings.FooterFont.Height = -11
    PrintSettings.FooterFont.Name = 'MS Sans Serif'
    PrintSettings.FooterFont.Style = []
    PrintSettings.PageNumSep = '/'
    ScrollWidth = 16
    SearchFooter.FindNextCaption = 'Find &next'
    SearchFooter.FindPrevCaption = 'Find &previous'
    SearchFooter.Font.Charset = DEFAULT_CHARSET
    SearchFooter.Font.Color = clWindowText
    SearchFooter.Font.Height = -11
    SearchFooter.Font.Name = 'MS Sans Serif'
    SearchFooter.Font.Style = []
    SearchFooter.HighLightCaption = 'Highlight'
    SearchFooter.HintClose = 'Close'
    SearchFooter.HintFindNext = 'Find next occurence'
    SearchFooter.HintFindPrev = 'Find previous occurence'
    SearchFooter.HintHighlight = 'Highlight occurences'
    SearchFooter.MatchCaseCaption = 'Match case'
    Version = '5.8.7.0'
    ColWidths = (
      25
      64
      64
      64
      64
      64
      64
      64
      64
      64)
  end
  object Panel1: TPanel
    Left = 0
    Top = 591
    Width = 695
    Height = 42
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object bbt_Cancel: TBitBtn
      Left = 220
      Top = 7
      Width = 90
      Height = 25
      Caption = #52712#49548'(&R)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ModalResult = 4
      ParentFont = False
      TabOrder = 0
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
      Left = 130
      Top = 7
      Width = 90
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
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
    object bbt_Insert: TBitBtn
      Left = 7
      Top = 7
      Width = 122
      Height = 25
      Caption = #50900#48324#44553#50668#51077#47141'(&I)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ModalResult = 4
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_InsertClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFF18435A2B62894C8ABE70A9CCE3EDF5FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2E678594C7F991C9F941
        85C9276BAED8E6F2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF4389AAE0F2FF549AD81A7ABE4998C5498FC7DCEAF7FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF4DA3EA469EE83E9AE72C84C97AB6D590B7D155
        C9E45BDFF578D0ED3C92DB0A7FDF0079DFFFFFFFFFFFFFFFFFFFFFFFFF55A7EB
        B6E6F995D1F14BA7E845A1DA73B8D7C2F6FD63DFF75DE2F879D3F04798DC087F
        E1FFFFFFFFFFFFFFFFFFFFFFFF5DABEBB4E3F8329FE63BABE9A8E9F83CA8D977
        CBE7C7F7FD5EDCF55AE1F77BD4F13F94DCD6E8F7FFFFFFFFFFFFFFFFFF5DACEC
        55ADEB47AFEBACE9F9ADEAFA56BBEB4FCDED79D3EEC7F7FD5FDCF55BE2F77AD6
        F251A2E2DCEAF6FFFFFFFFFFFF5EADEB83C3F0D3F3FCD1F3FCB2EDFA5BBCED6C
        DAF450CFEF7CD4EEC4F6FD6CDDF66DCAED63A3D769A2D5E5EFF7FFFFFF71B6EE
        9ED1F478CAF072C7F06EC6F060BEED76DDF56CDBF44ECDEE7DD5EEB2E3F98BC0
        E7AED3F6C4E0FC6BA2D4FFFFFF79B9F0DBF6FC9CE7F895E5F88FE3F786E1F77E
        DFF576DDF56DDBF44CCDEE77BEE7B4D2F0E5F3FFACD2EF5996CCFFFFFF8CC5F4
        DDF7FDA2E8F89DE7F895E5F88FE3F787E1F77FDFF677DDF56DDBF494DBF258A5
        D885B1DB469DD0B1D8EEFFFFFF93C8F5E1F7FDAAEAF9A3E8F99DE7F896E5F890
        E3F788E1F780DFF677DDF5C8F1FB409EEBFFFFFFFFFFFFFFFFFFFFFFFF97CCF6
        F9FDFFF0FBFEF0FBFEF0FCFEEEFBFDEFFBFDEFFBFDF0FBFDF0FBFDF7FDFE4AA3
        EDFFFFFFFFFFFFFFFFFFFFFFFFB2DCFDFAFEFFFAFEFFFAFEFFFAFEFFFAFEFFFA
        FDFEFAFDFFFAFEFFFAFEFFFAFDFF53A8EEFFFFFFFFFFFFFFFFFFFFFFFFB6DFFE
        A2D2FA9CD1F997CDF892CAF78CC6F685C2F57EBFF476BAF46EB6F165B2F05DAD
        F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_Delete: TBitBtn
      Left = 595
      Top = 7
      Width = 90
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ModalResult = 4
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_DeleteClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7178C83B45CB5F67
        C5A2A6D7FFFFFFFFFFFFFFFFFFCC9966CC9966CC9966CC9966A2A6D7A2A6D7CC
        9966CC9966979BD3404BD94850C83D47D16E74C8FFFFFFFFFFFFFFFFFFCC9966
        F9F9FCF9F9FCA2A6D76C73D06B72D3646BC5E7E8F4686FCC3741CCFFFFFF7A81
        CC3A43C7A2A6D7FFFFFFFFFFFFCC9966F9F9FCE5E5E54A53C64A53CF5962C53F
        4ADD555DC0515AC23C46C9FFFFFF9095D13741C8A2A6D7FFFFFFFFFFFFCC9966
        F9F9FCF9F9FC414BC76870C7FFFFFF767CCB4250D2CBA376414FD67076C6525A
        CB4851C6FFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5757BCA3B46CCC7C9E6AE
        B2DB3B48D4DBBD9CEECCA6404CDE3A43D19CA0D5FFFFFFFFFFFFFFFFFFCC9966
        F9F9FCF9F9FCF9F9FC4D55C43C46CF3D48CD3F4CD7D8BC9AF6EAE1CCAD83CC99
        66FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5767DCA55
        5DC87F85CAC9AD87F0E0D0C7AA83CC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966
        F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD5BFA2F6EADDE1CDB4C5AA
        86FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5E5E5E5
        E5E5E5E5E5D6C1A5F1E2D4D0B593F5EBE0FFFFFFFFFFFFFFFFFFFFFFFFCC9966
        F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD7C2A6EEDFCED6C2A7CBB0
        8FE9D8C5D6C3AAFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5E5E5E5
        E5E5F9F9FCD8C5AAE7D5C1EDE5D9F3EEE6CAAF8FDAC4A9E3D5C3FFFFFFCC9966
        F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD9C6ACDEC9AFCC9966FFFF
        FFEFE7DCC8AB86C4A783FFFFFFCC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9
        F9FCF9F9FCDAC8AFD7BFA2FFFFFFFFFFFFFFFFFFEDE5D9BB9A70FFFFFFCC9966
        CC9966CC9966CC9966CC9966CC9966CC9966CC9966DBC9B1D2BA99FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFECE3D5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
  end
  object Pnl_Progress: TPanel
    Left = 173
    Top = 277
    Width = 291
    Height = 61
    BevelInner = bvLowered
    BevelWidth = 2
    TabOrder = 2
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 695
    Height = 233
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 0
    object Label6: TLabel
      Left = 367
      Top = 132
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#44553#48337#50896
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object Label1: TLabel
      Left = 47
      Top = 90
      Width = 48
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44553#50668#51068#51088
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label2: TLabel
      Left = 235
      Top = 90
      Width = 48
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51648#44553#53076#46300
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label10: TLabel
      Left = 430
      Top = 90
      Width = 48
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44060#51064#48264#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object rg_JobType: TRzRadioGroup
      Left = 279
      Top = 32
      Width = 405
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
      TabOrder = 12
    end
    object rg_File: TRzRadioGroup
      Left = 5
      Top = 32
      Width = 267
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
        #50900#48324'DATA ')
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 10
      OnClick = rg_File1Click
    end
    object bbt_Query: TBitBtn
      Left = 503
      Top = 6
      Width = 90
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_QueryClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
        CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9
        C993ABBE598FBD508ABAFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCB5CADE6C9ECC92B9DE5088B9FFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F3EEEEDBCBE6C6ABE6C5A9DFBB9CB6A3
        979CB8D36397C8B6CCE0FFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE7
        D3C1F2DCC9F8E3CEF7E0C7F8E2CBF3D1B3B2A39997ADC3FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE5C4A8F5E5D6F4DAC1F3D8BDF3D8BDF8E3
        CCD9B69AC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE0
        BD9EF8EADCF4DDC6F4DCC4F3D8BDF8E2CDE4C1A4C9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE6C6AAF3E4D6F6E0CAF5DEC6F5DEC5F8E6
        D3E0C2A8C9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE1
        D2C2E9CDB4F5E7DBF8ECDFF2DDC9EBD0B8E2CFBDC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFCFCE2D3C1DAC6ACE1BFA0E5C4A7E3CD
        B6F5F9FAC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
        FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
        E6FCFCFCC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
        F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
        F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
        F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFFFFFFFFFFFFFFFFFFCCCCCC
        F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
        DFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
        C9C9C9C9C9C9C9C9C9C9C9DFDFDFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object ed_Id: TEdit
      Left = 481
      Top = 90
      Width = 64
      Height = 20
      CharCase = ecUpperCase
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      ParentFont = False
      TabOrder = 0
      OnChange = ed_IdChange
      OnKeyDown = ed_IdKeyDown
    end
    object dtp_Pydt: TDateTimePicker
      Left = 98
      Top = 90
      Width = 111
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
      TabOrder = 1
      OnChange = dtp_PydtChange
    end
    object ed_Name: TEdit
      Left = 546
      Top = 90
      Width = 76
      Height = 20
      TabStop = False
      Color = clBtnFace
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 5
    end
    object dblcbx_Pycd: TDBLookupComboBox
      Left = 286
      Top = 90
      Width = 118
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
      TabOrder = 2
    end
    object dblcbx_Hospi_Cls: TDBLookupComboBox
      Left = 499
      Top = 148
      Width = 141
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GBDMS.DataSource101
      ParentFont = False
      TabOrder = 3
      Visible = False
    end
    object gbx_Py_T_Sum: TGroupBox
      Left = 8
      Top = 131
      Width = 221
      Height = 64
      Caption = #44553#50668#52509#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      object Label3: TLabel
        Left = 41
        Top = 17
        Width = 48
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48320#44221#51204
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label4: TLabel
        Left = 41
        Top = 38
        Width = 48
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48320#44221#54980
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_py_bef: TLabel
        Left = 94
        Top = 16
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = 15269887
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_py_aft: TLabel
        Left = 94
        Top = 38
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = 15269887
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
    end
    object gbx_D_Mony_Sum: TGroupBox
      Left = 236
      Top = 131
      Width = 221
      Height = 64
      Caption = #44277#51228#52509#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      object Label5: TLabel
        Left = 43
        Top = 17
        Width = 48
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48320#44221#51204
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label7: TLabel
        Left = 43
        Top = 39
        Width = 48
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48320#44221#54980
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_d_bef: TLabel
        Left = 95
        Top = 16
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = 15269887
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_d_aft: TLabel
        Left = 95
        Top = 39
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = 15269887
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
    end
    object gbx_Netincom: TGroupBox
      Left = 465
      Top = 131
      Width = 221
      Height = 64
      Caption = #49892#49688#47161#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      object Label8: TLabel
        Left = 43
        Top = 17
        Width = 48
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48320#44221#51204
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label11: TLabel
        Left = 43
        Top = 39
        Width = 48
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #48320#44221#54980
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_net_bef: TLabel
        Left = 95
        Top = 16
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = 15269887
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_net_aft: TLabel
        Left = 95
        Top = 39
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = 15269887
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
    end
    object RzPanel3: TRzPanel
      Left = 5
      Top = 19
      Width = 85
      Height = 22
      Caption = #44553#50668#44396#48516
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
    object RzPanel1: TRzPanel
      Left = 279
      Top = 19
      Width = 85
      Height = 22
      Caption = #45824#49345#51649#51333
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
    end
    object bbt_Exit: TBitBtn
      Left = 593
      Top = 6
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 13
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
    object cbx_SENDGB: TCheckBox
      Left = 484
      Top = 209
      Width = 165
      Height = 14
      Caption = #49436#50872#45824#52824#44284#48337#50896#48156#49373#44553#50668
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clFuchsia
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
    end
    object Panel3: TPanel
      Left = 32
      Top = 200
      Width = 321
      Height = 49
      Caption = 'Panel3'
      TabOrder = 15
      Visible = False
      object CheckBox2: TCheckBox
        Left = 144
        Top = 19
        Width = 125
        Height = 14
        Caption = #45432#51312#54924#48708#51116#44228#49328
        TabOrder = 0
        Visible = False
      end
      object CheckBox1: TCheckBox
        Left = 23
        Top = 19
        Width = 125
        Height = 14
        Caption = #44256#50857#48372#54744#51116#44228#49328
        TabOrder = 1
        Visible = False
      end
    end
  end
  object Memo1: TMemo
    Left = 360
    Top = 432
    Width = 321
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 633
    Width = 695
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 122
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        '  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBT' +
        'YPE1_CD   , '
      '             /*'#48376#48393'100%*/              PYMT_HUND,   '
      '             /*'#48376#48393'*/                  PYMT_BON,    '
      '             /*'#51649#52293#49688#45817'*/              DUTY_ALW,    '
      '             /*'#51649#47924#49688#45817'*/              JOB_ALW,     '
      '             /*'#51652#47308#49688#45817'*/              TRT_ALW,     '
      '             /*'#51648#51221#51652#47308#49688#45817'*/          PRTRT_ALW,   '
      '             /*'#44592#49696#49688#45817'*/              TECH_ALW,'
      '             /*'#51204#45812#49688#45817'*/              JD_ALW,                 '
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
      '             /*'#44592#53440#51648#44553'1*/             OTHER_PY1,   '
      '             /*'#44592#53440#51648#44553'2*/             OTHER_PY2,   '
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
      '             /*'#44032#44228#51648#50896#48708'*/            PTRAIN_MN,   '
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
      '             /*'#51032#47308#48372#54744#47308'*/            CAREINS_MN,  '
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
      '             /*'#50672#44396#48372#51312#48708'*/            RSRCH_ALW,   '
      '             /*'#44397#44256#44368#50896#48372#51312'*/          NT_TEACH_S,  '
      '             /*'#51221#50529#44368#50977#51648#50896#48708'*/        FX_EDU_S,    '
      '             /*'#44368#51116#50672#44396#48708'*/            TEXT_RSRCH,  '
      '             /*'#44368#49688#51649#50672#44396#48708'*/          PROF_RSRCH,  '
      '             /*'#44368#49688#51649#52824#44284#49457#44284#44553'*/      PROF_DENBN,  '
      '             /*'#47749#51208#44540#47924#49688#45817'*/          TVAC_WKALW,  '
      '             /*'#48324#51221#51649#52293#49688#45817'*/          SP_C_ALW,    '
      '             /*'#48324#51221#50629#47924#48372#51312#49688#45817'*/      SP_P_ALW,'
      '                                       OTH_TENNIS,'
      '             /*'#48324#51221#51204#47928#51649#49688#45817'*/        SP_E_ALW,    '
      '             /*'#53685#49345#51076#44552'*/              NORMAL_SAL,  '
      
        '             /*'#47749#51208#44540#47924#49688#45817'*/          ISNULL(COO_TRT_ALW,0) COO_TRT_A' +
        'LW,  '
      
        '             EDIT_ID   , isnull(SEND_GB,'#39'N'#39')  SEND_GB  FROM GBMO' +
        'SALT              '
      '   WHERE PY_DT = '#39'20041017'#39'             '
      '     AND PY_CD = '#39'1'#39'  '
      '     AND HOSPI_CLS = '#39'1'#39'   '
      '     AND JOBTYPE1_CD = '#39'1'#39'   '
      '     AND ID = ISNULL('#39'02370'#39' , ID) ')
    Left = 91
  end
  object UpdateQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 153
  end
  object AQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 182
  end
  object BQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 209
  end
  object CQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 240
  end
  object DQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 271
  end
end
