object GA1251S: TGA1251S
  Left = 225
  Top = 217
  Width = 1004
  Height = 670
  Caption = 'GA1251S '#51649#50896#51312#54924#44208#44284
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object dbgrd_List: TDBGrid
    Left = 0
    Top = 271
    Width = 988
    Height = 361
    Align = alClient
    DataSource = GA1250S.DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 4
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnDrawColumnCell = dbgrd_ListDrawColumnCell
    OnDblClick = dbgrd_ListDblClick
    OnTitleClick = dbgrd_ListTitleClick
    Columns = <
      item
        Alignment = taCenter
        Color = 14680063
        Expanded = False
        FieldName = 'Ca_NO'
        Title.Alignment = taCenter
        Width = 36
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Title.Alignment = taCenter
        Width = 114
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Title.Alignment = taCenter
        Width = 116
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        Title.Alignment = taCenter
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID'
        Title.Alignment = taCenter
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ENG_NM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HANMUN_NM'
        Title.Alignment = taCenter
        Width = 79
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Title.Alignment = taCenter
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PYSTEP'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PYSTEP_DTE'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'IN_DTE'
        Title.Alignment = taCenter
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BLN_DTE'
        Title.Alignment = taCenter
        Width = 108
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'POSRK_DTE'
        Title.Alignment = taCenter
        Width = 107
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDTE'
        Title.Alignment = taCenter
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_BOHUN_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BOHUN_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BOHUN_NO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HDC_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HDC_TYPE'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'RET_DTE'
        Title.Alignment = taCenter
        Width = 83
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_ADDR_ZIP'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_BRANCH_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_ENTR_CLS_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_ADDR1_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_RELA_HCD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_JOB_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Ca_DUTY'
        Title.Alignment = taCenter
        Width = 135
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_RLIGN_NM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_HOBBY_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_PA_PLACE_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BRTH'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'JOBTYPE_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POSRK_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD1'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE1'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD2'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE2'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD3'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE3'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD4'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE5'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE4'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD5'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'JOB_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BRANCH_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'COST_UNT_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ENTR_CLS_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR1_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSE_HNM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'RELA_HCD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSEH_NAM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BONKWAN'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'RLIGN_NM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOBBY_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSING_YN'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'MRY'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HGHT'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BWT'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ABO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR_ZIP'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSE_TEL'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DEPT_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PA_PLACE_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PA_FROM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PA_TO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'SUSPN_FROM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'SUSPN_TO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PPTIME_FROM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PPTIME_TO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'INTEL'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PAGER_NO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HPHONE_NO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR2'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PREV_ID'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'UNION_YN'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PTM_WKTM'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'LICNO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'REGIT_NO'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_HDC_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_HDC_TYPE'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BOHUN_ORG'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_COST_UNT_CD'
        Title.Alignment = taCenter
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PTM_WKTM'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'SCOOL_NM'
        Title.Alignment = taCenter
        Width = 200
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'SUBJECT'
        Title.Alignment = taCenter
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PTM_WKTM'
        Visible = True
      end>
  end
  object stgd_Data: TAdvStringGrid
    Left = 40
    Top = 320
    Width = 897
    Height = 185
    Cursor = crDefault
    DefaultRowHeight = 21
    RowCount = 5
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 7
    Visible = False
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'MS Sans Serif'
    ActiveCellFont.Style = [fsBold]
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
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FloatFormat = '%.2f'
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
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 251
    Width = 988
    Height = 20
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alTop
    Hints.Strings = (
      #52376#51020#51004#47196
      #51060#51204#51004#47196
      #45796#51020#51004#47196
      #47560#51648#47561#51004#47196)
    TabOrder = 3
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 988
    Height = 251
    Align = alTop
    TabOrder = 0
    object Bevel4: TBevel
      Left = 122
      Top = 223
      Width = 861
      Height = 23
    end
    object Bevel1: TBevel
      Left = 8
      Top = 7
      Width = 107
      Height = 28
      Shape = bsFrame
    end
    object Label1: TLabel
      Left = 33
      Top = 15
      Width = 60
      Height = 13
      Caption = #51312#54924#45236#50857
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel3: TBevel
      Left = 6
      Top = 38
      Width = 111
      Height = 209
    end
    object lbl_Order: TLabel
      Left = 132
      Top = 228
      Width = 60
      Height = 13
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object bbt_close: TBitBtn
      Left = 14
      Top = 90
      Width = 95
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_closeClick
      Glyph.Data = {
        36060000424D3606000000000000360400002800000020000000100000000100
        08000000000000020000730B0000730B00000001000000000000000000003300
        00006600000099000000CC000000FF0000000033000033330000663300009933
        0000CC330000FF33000000660000336600006666000099660000CC660000FF66
        000000990000339900006699000099990000CC990000FF99000000CC000033CC
        000066CC000099CC0000CCCC0000FFCC000000FF000033FF000066FF000099FF
        0000CCFF0000FFFF000000003300330033006600330099003300CC003300FF00
        330000333300333333006633330099333300CC333300FF333300006633003366
        33006666330099663300CC663300FF6633000099330033993300669933009999
        3300CC993300FF99330000CC330033CC330066CC330099CC3300CCCC3300FFCC
        330000FF330033FF330066FF330099FF3300CCFF3300FFFF3300000066003300
        66006600660099006600CC006600FF0066000033660033336600663366009933
        6600CC336600FF33660000666600336666006666660099666600CC666600FF66
        660000996600339966006699660099996600CC996600FF99660000CC660033CC
        660066CC660099CC6600CCCC6600FFCC660000FF660033FF660066FF660099FF
        6600CCFF6600FFFF660000009900330099006600990099009900CC009900FF00
        990000339900333399006633990099339900CC339900FF339900006699003366
        99006666990099669900CC669900FF6699000099990033999900669999009999
        9900CC999900FF99990000CC990033CC990066CC990099CC9900CCCC9900FFCC
        990000FF990033FF990066FF990099FF9900CCFF9900FFFF99000000CC003300
        CC006600CC009900CC00CC00CC00FF00CC000033CC003333CC006633CC009933
        CC00CC33CC00FF33CC000066CC003366CC006666CC009966CC00CC66CC00FF66
        CC000099CC003399CC006699CC009999CC00CC99CC00FF99CC0000CCCC0033CC
        CC0066CCCC0099CCCC00CCCCCC00FFCCCC0000FFCC0033FFCC0066FFCC0099FF
        CC00CCFFCC00FFFFCC000000FF003300FF006600FF009900FF00CC00FF00FF00
        FF000033FF003333FF006633FF009933FF00CC33FF00FF33FF000066FF003366
        FF006666FF009966FF00CC66FF00FF66FF000099FF003399FF006699FF009999
        FF00CC99FF00FF99FF0000CCFF0033CCFF0066CCFF0099CCFF00CCCCFF00FFCC
        FF0000FFFF0033FFFF0066FFFF0099FFFF00CCFFFF00FFFFFF00000080000080
        000000808000800000008000800080800000C0C0C00080808000191919004C4C
        4C00B2B2B200E5E5E500C8AC2800E0CC6600F2EABF00B59B2400D8E9EC009933
        6600D075A300ECC6D900646F710099A8AC00E2EFF10000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000E8E8E8E8E8E8
        EEE8E8E8E8E8E8E8E8E8E8E8E8E8E8E8EEE8E8E8E8E8E8E8E8E8E8E8E8EEE3AC
        E3EEE8E8E8E8E8E8E8E8E8E8E8EEE8ACE3EEE8E8E8E8E8E8E8E8E8EEE3E28257
        57E2ACE3EEE8E8E8E8E8E8EEE8E2818181E2ACE8EEE8E8E8E8E8E382578282D7
        578181E2E3E8E8E8E8E8E881818181D7818181E2E8E8E8E8E8E857828989ADD7
        57797979EEE8E8E8E8E88181DEDEACD781818181EEE8E8E8E8E857898989ADD7
        57AAAAA2D7ADE8E8E8E881DEDEDEACD781DEDE81D7ACE8E8E8E857898989ADD7
        57AACEA3AD10E8E8E8E881DEDEDEACD781DEAC81AC81E8E8E8E85789825EADD7
        57ABCFE21110E8E8E8E881DE8181ACD781ACACE28181E8E8E8E8578957D7ADD7
        57ABDE101010101010E881DE56D7ACD781ACDE818181818181E857898257ADD7
        57E810101010101010E881DE8156ACD781E381818181818181E857898989ADD7
        57E882101010101010E881DEDEDEACD781E381818181818181E857898989ADD7
        57ACEE821110E8E8E8E881DEDEDEACD781ACEE818181E8E8E8E857898989ADD7
        57ABE8AB8910E8E8E8E881DEDEDEACD781ACE3ACDE81E8E8E8E857828989ADD7
        57ACE8A3E889E8E8E8E88181DEDEACD781ACE381E8DEE8E8E8E8E8DE5E8288D7
        57A2A2A2E8E8E8E8E8E8E8DE8181DED781818181E8E8E8E8E8E8E8E8E8AC8257
        57E8E8E8E8E8E8E8E8E8E8E8E8AC818181E8E8E8E8E8E8E8E8E8}
      NumGlyphs = 2
    end
    object mm_Result: TMemo
      Left = 122
      Top = 7
      Width = 861
      Height = 212
      TabStop = False
      Color = clGray
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 3
    end
    object bbt_print: TBitBtn
      Left = 14
      Top = 145
      Width = 95
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = bbt_printClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFC89662CA9865CA9765CA9765CA9765CA9764C99764C99764CA9865C895
        62FFFFFFFFFFFFFFFFFFA1A1A17A7A7A585858C79561F9F7F6F9F1ECF9F1EBF8
        F0E9F7EDE6F4EAE1F2E8DEFAF8F6C794612424244B4B4B9696966B6B6BA7A7A7
        B5B5B5818181AFACAAC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDADAAA82C2C
        2CB5B5B59B9B9B232323707070B5B5B5B5B5B59595958181818181817979796E
        6E6E6161615252524343434242426E6E6EB5B5B5B5B5B5252525757575BBBBBB
        BBBBBB8D8D8DD4D4D4B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9D3D3D38383
        83BBBBBBBBBBBB2A2A2A7A7A7AD7D7D7D7D7D7979797D8D8D8BFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFD7D7D78E8E8ED7D7D7D7D7D73F3F3F7E7E7EF9F9F9
        F9F9F9ABABABDFDFDFCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBDFDFDFA3A3
        A3F9F9F9F9F9F9616161848484FCFCFCFCFCFCCBCBCBF2F2F2F2F2F2F2F2F2F2
        F2F2F2F2F2F2F2F2F2F2F2F2F2F2C6C6C6FCFCFCFCFCFC717171979797D2D2D2
        E8E8E87D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D
        7DE8E8E8C4C4C46D6D6DDDDDDD9A9A9ACCCCCCC78B4EF9F4EDFEE8D8FEE8D7FD
        E5D3FCE4D1FAE0C7F9DDC3FAF4EDC7854AC3C3C3747474CDCDCDFFFFFFCECECE
        878787C5894CF9F4EFFEE7D7FDE7D5FCE6D2FBE1CCF8DCC2F6DABDFAF4EFC483
        48616161BCBCBCFFFFFFFFFFFFFFFFFFFBFBFBC68C4FF9F4F0FCE6D3FDE7D3FB
        E3CDFAE0C8F5D6BBF3D4B5F8F4F0C4854AF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC88D51F9F5F1FCE3CFFCE4CFFAE1CAF9DDC4F4E9DFF7F2ECF5EFE9C380
        48FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC88D52F9F5F1FCE3CDFBE3CDF9
        E0C8F8DCC2FDFBF8FCE6CDE2B684D5A884FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC5884DF7F2ECF8F4EEF8F3EDF8F3EDF8F2ECF2E6D7E2B27DDB9569FDFB
        FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8CEB9D7AA7CC88C50C88C4FCA
        9155CB9055C5894DDDAF8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_find: TBitBtn
      Left = 14
      Top = 40
      Width = 95
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_findClick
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
    object bbt_Text: TBitBtn
      Left = 14
      Top = 195
      Width = 95
      Height = 25
      Caption = 'TEXT '#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnClick = bbt_TextClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000055
        555557777777775F55550FFFFFFFFF0555557F5555555F7FFF5F0FEEEEEE0000
        05007F555555777775770FFFFFF0BFBFB00E7F5F5557FFF557770F0EEEE000FB
        FB0E7F75FF57775555770FF00F0FBFBFBF0E7F57757FFFF555770FE0B00000FB
        FB0E7F575777775555770FFF0FBFBFBFBF0E7F5575FFFFFFF5770FEEE0000000
        FB0E7F555777777755770FFFFF0B00BFB0007F55557577FFF7770FEEEEE0B000
        05557F555557577775550FFFFFFF0B0555557FF5F5F57575F55500F0F0F0F0B0
        555577F7F7F7F7F75F5550707070700B055557F7F7F7F7757FF5507070707050
        9055575757575757775505050505055505557575757575557555}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 14
      Top = 170
      Width = 95
      Height = 25
      Caption = #54637#47785#49440#53469
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Visible = False
      OnClick = BitBtn1Click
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
    object BitBtn2: TBitBtn
      Left = 14
      Top = 115
      Width = 95
      Height = 25
      Caption = #49692' '#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = BitBtn2Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333FF3FF3333333333CC30003333333333773777333333333C33
        3000333FF33337F33777339933333C3333333377F33337F3333F339933333C33
        33003377333337F33377333333333C333300333F333337F33377339333333C33
        3333337FF3333733333F33993333C33333003377FF33733333773339933C3333
        330033377FF73F33337733339933C33333333FF377F373F3333F993399333C33
        330077F377F337F33377993399333C33330077FF773337F33377399993333C33
        33333777733337F333FF333333333C33300033333333373FF7773333333333CC
        3000333333333377377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtn6: TBitBtn
      Left = 14
      Top = 65
      Width = 95
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      OnClick = BitBtn6Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF5786585786585786585786585786585786585786
        58578658578658578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658EC
        F4EDEBF3ECE9F2E8E7F0E6E0ECE0D9E8DADAE9DBD8E7D9578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658E1FEE4E3FAE4E2F8E5E0F6E378B27B1E59
        27304E35D0EED5578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658E4
        FFE7768D77354B38354B38326C3556915F3B5940D0EED5578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658F3F9F4F1F7F26296676AB16F75C4812764
        328BAA8DD3F2D5578658FFFFFF52483E52483E52483E52483E52483E578658F8
        FBF9F7FAF8DBFFDC44834B569D5EBDFFBEE3EEE4E0EBE1578658FFFFFF52483E
        D1B8A8D1B8A8D1B8A8D1B8A8578658FAFDFBF9FCFA57865895D49C3C83440E5C
        0FE5F0E6E3EEE4578658FFFFFF52483EFFEBDBFFFAE9A38873FFEBDB578658E7
        FFE97DA37F6BA87066A36BDBFFE0478A4C578257D5FED8578658FFFFFF52483E
        FDEDE0FFFAE9A38873FDEDE0578658FFFEFFFDFCFEFEFEFEFCFCFCF6F9F77646
        2EEEF5EEECF3EC578658FFFFFF52483EFFF2E5C4AB9B98877AFFF2E557865857
        865857865857865857865876462E76462E76462E578658578658FFFFFF52483E
        FFFFF7FFFEFEFFFEFDFFFDFDFFFEFEFFF6E252483EFFFFFF76462EFBAE87FBAE
        87FBAE8776462EFFFFFFFFFFFF52483EFFFFF7FFFEFDFFFCF952483E52483E52
        483E52483E76462E76462E76462EFBAE8776462E76462E76462EFFFFFF52483E
        FFFFF8DDCFC3FFFDF652483EF3DECFE7D5C452483EFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483EFFFFF9FFFFF4FFFDF652483EF3DECF52
        483EFFFFFFFFFFFFFFFFFFFBAE87FBAE8776462EFFFFFFFFFFFFFFFFFF52483E
        FFFFF7FFFFF7FFFEF252483E52483EFFFFFFFFFFFFFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483E52483E52483E52483E52483EFFFFFFFF
        FFFF76462E76462E76462E76462E76462EFFFFFFFFFFFFFFFFFF}
    end
    object BitBtn7: TBitBtn
      Left = 14
      Top = 220
      Width = 95
      Height = 25
      Caption = '&CSV'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Visible = False
      OnClick = BitBtn7Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF5786585786585786585786585786585786585786
        58578658578658578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658EC
        F4EDEBF3ECE9F2E8E7F0E6E0ECE0D9E8DADAE9DBD8E7D9578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658E1FEE4E3FAE4E2F8E5E0F6E378B27B1E59
        27304E35D0EED5578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658E4
        FFE7768D77354B38354B38326C3556915F3B5940D0EED5578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658F3F9F4F1F7F26296676AB16F75C4812764
        328BAA8DD3F2D5578658FFFFFF52483E52483E52483E52483E52483E578658F8
        FBF9F7FAF8DBFFDC44834B569D5EBDFFBEE3EEE4E0EBE1578658FFFFFF52483E
        D1B8A8D1B8A8D1B8A8D1B8A8578658FAFDFBF9FCFA57865895D49C3C83440E5C
        0FE5F0E6E3EEE4578658FFFFFF52483EFFEBDBFFFAE9A38873FFEBDB578658E7
        FFE97DA37F6BA87066A36BDBFFE0478A4C578257D5FED8578658FFFFFF52483E
        FDEDE0FFFAE9A38873FDEDE0578658FFFEFFFDFCFEFEFEFEFCFCFCF6F9F77646
        2EEEF5EEECF3EC578658FFFFFF52483EFFF2E5C4AB9B98877AFFF2E557865857
        865857865857865857865876462E76462E76462E578658578658FFFFFF52483E
        FFFFF7FFFEFEFFFEFDFFFDFDFFFEFEFFF6E252483EFFFFFF76462EFBAE87FBAE
        87FBAE8776462EFFFFFFFFFFFF52483EFFFFF7FFFEFDFFFCF952483E52483E52
        483E52483E76462E76462E76462EFBAE8776462E76462E76462EFFFFFF52483E
        FFFFF8DDCFC3FFFDF652483EF3DECFE7D5C452483EFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483EFFFFF9FFFFF4FFFDF652483EF3DECF52
        483EFFFFFFFFFFFFFFFFFFFBAE87FBAE8776462EFFFFFFFFFFFFFFFFFF52483E
        FFFFF7FFFFF7FFFEF252483E52483EFFFFFFFFFFFFFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483E52483E52483E52483E52483EFFFFFFFF
        FFFF76462E76462E76462E76462E76462EFFFFFFFFFFFFFFFFFF}
    end
  end
  object pl_Item: TPanel
    Left = 350
    Top = 1
    Width = 349
    Height = 617
    TabOrder = 1
    Visible = False
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 347
      Height = 30
      Align = alTop
      Caption = 'Text'#48320#54872#54624' '#54637#47785#51012' '#49440#53469#54616#49464#50836' !'
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel4: TPanel
      Left = 1
      Top = 567
      Width = 347
      Height = 49
      Align = alClient
      TabOrder = 2
      object bbt_SelectAll: TBitBtn
        Left = 12
        Top = 11
        Width = 80
        Height = 27
        Caption = #51204#52404#49440#53469
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = bbt_SelectAllClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333333333333333333FFFFFFFFFFF33330000000000
          03333377777777777F33333003333330033333377FF333377F33333300333333
          0333333377FF33337F3333333003333303333333377FF3337333333333003333
          333333333377FF3333333333333003333333333333377FF33333333333330033
          3333333333337733333333333330033333333333333773333333333333003333
          33333333337733333F3333333003333303333333377333337F33333300333333
          03333333773333337F33333003333330033333377FFFFFF77F33330000000000
          0333337777777777733333333333333333333333333333333333}
        NumGlyphs = 2
      end
      object bbt_CancelAll: TBitBtn
        Left = 92
        Top = 11
        Width = 80
        Height = 27
        Caption = #51204#52404#52712#49548
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = bbt_CancelAllClick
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
      object BitBtn4: TBitBtn
        Left = 255
        Top = 11
        Width = 80
        Height = 27
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = BitBtn4Click
        Glyph.Data = {
          36060000424D3606000000000000360400002800000020000000100000000100
          08000000000000020000730B0000730B00000001000000000000000000003300
          00006600000099000000CC000000FF0000000033000033330000663300009933
          0000CC330000FF33000000660000336600006666000099660000CC660000FF66
          000000990000339900006699000099990000CC990000FF99000000CC000033CC
          000066CC000099CC0000CCCC0000FFCC000000FF000033FF000066FF000099FF
          0000CCFF0000FFFF000000003300330033006600330099003300CC003300FF00
          330000333300333333006633330099333300CC333300FF333300006633003366
          33006666330099663300CC663300FF6633000099330033993300669933009999
          3300CC993300FF99330000CC330033CC330066CC330099CC3300CCCC3300FFCC
          330000FF330033FF330066FF330099FF3300CCFF3300FFFF3300000066003300
          66006600660099006600CC006600FF0066000033660033336600663366009933
          6600CC336600FF33660000666600336666006666660099666600CC666600FF66
          660000996600339966006699660099996600CC996600FF99660000CC660033CC
          660066CC660099CC6600CCCC6600FFCC660000FF660033FF660066FF660099FF
          6600CCFF6600FFFF660000009900330099006600990099009900CC009900FF00
          990000339900333399006633990099339900CC339900FF339900006699003366
          99006666990099669900CC669900FF6699000099990033999900669999009999
          9900CC999900FF99990000CC990033CC990066CC990099CC9900CCCC9900FFCC
          990000FF990033FF990066FF990099FF9900CCFF9900FFFF99000000CC003300
          CC006600CC009900CC00CC00CC00FF00CC000033CC003333CC006633CC009933
          CC00CC33CC00FF33CC000066CC003366CC006666CC009966CC00CC66CC00FF66
          CC000099CC003399CC006699CC009999CC00CC99CC00FF99CC0000CCCC0033CC
          CC0066CCCC0099CCCC00CCCCCC00FFCCCC0000FFCC0033FFCC0066FFCC0099FF
          CC00CCFFCC00FFFFCC000000FF003300FF006600FF009900FF00CC00FF00FF00
          FF000033FF003333FF006633FF009933FF00CC33FF00FF33FF000066FF003366
          FF006666FF009966FF00CC66FF00FF66FF000099FF003399FF006699FF009999
          FF00CC99FF00FF99FF0000CCFF0033CCFF0066CCFF0099CCFF00CCCCFF00FFCC
          FF0000FFFF0033FFFF0066FFFF0099FFFF00CCFFFF00FFFFFF00000080000080
          000000808000800000008000800080800000C0C0C00080808000191919004C4C
          4C00B2B2B200E5E5E500C8AC2800E0CC6600F2EABF00B59B2400D8E9EC009933
          6600D075A300ECC6D900646F710099A8AC00E2EFF10000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000E8E8E8E8E8E8
          EEE8E8E8E8E8E8E8E8E8E8E8E8E8E8E8EEE8E8E8E8E8E8E8E8E8E8E8E8EEE3AC
          E3EEE8E8E8E8E8E8E8E8E8E8E8EEE8ACE3EEE8E8E8E8E8E8E8E8E8EEE3E28257
          57E2ACE3EEE8E8E8E8E8E8EEE8E2818181E2ACE8EEE8E8E8E8E8E382578282D7
          578181E2E3E8E8E8E8E8E881818181D7818181E2E8E8E8E8E8E857828989ADD7
          57797979EEE8E8E8E8E88181DEDEACD781818181EEE8E8E8E8E857898989ADD7
          57AAAAA2D7ADE8E8E8E881DEDEDEACD781DEDE81D7ACE8E8E8E857898989ADD7
          57AACEA3AD10E8E8E8E881DEDEDEACD781DEAC81AC81E8E8E8E85789825EADD7
          57ABCFE21110E8E8E8E881DE8181ACD781ACACE28181E8E8E8E8578957D7ADD7
          57ABDE101010101010E881DE56D7ACD781ACDE818181818181E857898257ADD7
          57E810101010101010E881DE8156ACD781E381818181818181E857898989ADD7
          57E882101010101010E881DEDEDEACD781E381818181818181E857898989ADD7
          57ACEE821110E8E8E8E881DEDEDEACD781ACEE818181E8E8E8E857898989ADD7
          57ABE8AB8910E8E8E8E881DEDEDEACD781ACE3ACDE81E8E8E8E857828989ADD7
          57ACE8A3E889E8E8E8E88181DEDEACD781ACE381E8DEE8E8E8E8E8DE5E8288D7
          57A2A2A2E8E8E8E8E8E8E8DE8181DED781818181E8E8E8E8E8E8E8E8E8AC8257
          57E8E8E8E8E8E8E8E8E8E8E8E8AC818181E8E8E8E8E8E8E8E8E8}
        NumGlyphs = 2
      end
      object BitBtn3: TBitBtn
        Left = 174
        Top = 11
        Width = 80
        Height = 27
        Caption = #44592#48376#49440#53469
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = BitBtn3Click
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
    end
    object CListBox1: TCheckListBox
      Left = 1
      Top = 31
      Width = 347
      Height = 536
      Align = alTop
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      Items.Strings = (
        #44060#51064#48264#54840
        #49457#47749
        #50689#47928#49457#47749
        #54620#47928#49457#47749
        #51452#48124#46321#47197#48264#54840
        #49892#51228#49373#45380#50900#51068
        #51020#47141#50668#48512
        #54788#51116#51649#51333
        #54788#51116#51649#44553
        #54788#51116#54840#48393
        #54788#51116#51649#52293'1'
        #54788#51116#51649#52293#51068#51088'1'
        #54788#51116#51649#52293#51333#47308#51068'1'
        #54788#51116#51649#52293'2'
        #54788#51116#51649#52293#51068#51088'2'
        #54788#51116#51649#52293#51333#47308#51068'2'
        #54788#51116#51649#52293'3'
        #54788#51116#51649#52293#51068#51088'3           '
        #54788#51116#51649#52293#51333#47308#51068'3         '
        #54788#51116#51649#52293'4           '
        #54788#51116#51649#52293#51068#51088'4           '
        #54788#51116#51649#52293#51333#47308#51068'4         '
        #54788#51116#51649#52293'5'
        #54788#51116#51649#52293#51068#51088'5           '
        #54788#51116#51649#52293#51333#47308#51068'5         '
        #54788#51116#51649#47924'            '
        #48512#47928#49548#49549'            '
        #52293#51076#54924#44228#45800#50948
        #48156#47161#44396#48516
        #54840#48393#49849#44553#44592#51456#50900
        #51077#49324#51068#51088
        #54788#49548#49549#48156#47161#51068#51088'          '
        #54788#51649#44553#48156#47161#51068#51088'          '
        #48372#54984#45824#49345#51088#46321#44553'      '
        #48372#54984#48264#54840'                '
        #48372#54984#51648#52397'                '
        #51109#50528#45824#49345#51088#46321#44553'      '
        #51109#50528#50976#54805'                '
        #53748#51649#51068#51088'                '
        #50896#51201'                '
        #54840#51452#49457#47749'                '
        #54840#51452#50752#51032#44288#44228'        '
        #49464#45824#51452#49457#47749'              '
        #48376#44288'                    '
        #51333#44368'                '
        #52712#48120
        #51452#53469#49548#50976#47924'              '
        #44208#54844#50668#48512'                '
        #49888#51109'                    '
        #52404#51473'                    '
        #54792#50529#54805
        #54788#51452#49548#51648'                '
        #54788#51452#49548#51648#50864#54200#48264#54840'        '
        #44144#51452#51648#51204#54868#48264#54840'          '
        #48512#49436'                '
        #54028#44204#44540#47924#50668#48512'            '
        #54028#44204#51648
        #54028#44204#44540#47924'from            '
        #54028#44204#44540#47924'to'
        #55092#51649#50668#48512
        #55092#51649'from'
        #55092#51649'to'
        #52489#53441#49884#44036#51228#44228#50557#44592#44036'from'
        #52489#53441#49884#44036#51228#44228#50557#44592#44036'to'
        #50896#45236#51204#54868#48264#54840
        #54840#52636#44592#48264#54840
        #55092#45824#54256#48264#54840
        #48376#51201
        #51204#48264#44060#51064#48264#54840
        #45432#51312#44032#51077#50668#48512
        #49884#44036#51228#44228#50557#44540#47924#49884#44036
        #47732#54728#48264#54840
        #51204#44277#51032#46321#47197#48264#54840
        'E-MAIL ADDRESS')
      TabOrder = 0
    end
  end
  object pl_Order: TPanel
    Left = 486
    Top = 148
    Width = 185
    Height = 250
    BevelInner = bvLowered
    BevelWidth = 2
    Caption = 'pl_Order'
    TabOrder = 2
    Visible = False
    object Panel17: TPanel
      Left = 4
      Top = 207
      Width = 177
      Height = 39
      Align = alClient
      Ctl3D = False
      ParentCtl3D = False
      TabOrder = 0
      object BitBtn5: TBitBtn
        Left = 88
        Top = 8
        Width = 80
        Height = 25
        Caption = #54869' '#51064
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = BitBtn5Click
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
      object SpinButton1: TSpinButton
        Left = 17
        Top = 7
        Width = 58
        Height = 25
        DownGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0300E03DE03DE03D
          E03D0000E03DE03DE03DE03DC401E03DE03DE03D000000000000E03DE03DE03D
          C401E03DE03D00000000000000000000E03DE03DE101E03D0000000000000000
          000000000000E03DC781E03DE03DE03DE03DE03DE03DE03DE03DE03D0100}
        TabOrder = 1
        UpGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0500E03D00000000
          00000000000000000000E03DF703E03DE03D00000000000000000000E03DE03D
          0200E03DE03DE03D000000000000E03DE03DE03D8400E03DE03DE03DE03D0000
          E03DE03DE03DE03DBE00E03DE03DE03DE03DE03DE03DE03DE03DE03D00A0}
        OnDownClick = SpinButton1DownClick
        OnUpClick = SpinButton1UpClick
      end
    end
    object cklbx_Order: TCheckListBox
      Left = 4
      Top = 4
      Width = 177
      Height = 203
      OnClickCheck = cklbx_OrderClickCheck
      Align = alTop
      Ctl3D = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentCtl3D = False
      TabOrder = 1
    end
  end
  object pl_Wait2: TPanel
    Left = 372
    Top = 205
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 5
    Visible = False
    object Label17: TLabel
      Left = 56
      Top = 23
      Width = 160
      Height = 13
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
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
      Width = 272
      Height = 60
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 1
    end
  end
  object Memo1: TMemo
    Left = 72
    Top = 360
    Width = 217
    Height = 185
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 6
    Visible = False
  end
  object SaveDialog1: TSaveDialog
    Filter = #53581#49828#53944' '#54028#51068'|*.txt'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Title = 'Text'#48320#54872' '#51200#51109
    Left = 228
    Top = 68
  end
  object Svdlg_File: TSaveDialog
    Filter = 'Text_File(*.txt)|*.txt|*.TXT'
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 258
    Top = 68
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '  SELECT A.*'
      
        '      ,case when isnull(A.SEX_CLS,'#39#39') ='#39#39' and  substring(A.SSN,7' +
        ',1) in ('#39'1'#39','#39'3'#39','#39'5'#39','#39'7'#39') then '#39'M'#39
      
        '       when isnull(A.SEX_CLS,'#39#39') ='#39#39' and  substring(A.SSN,7,1) i' +
        'n ('#39'2'#39','#39'4'#39','#39'6'#39','#39'8'#39') then '#39'M'#39
      '       when A.SEX_CLS ='#39'1'#39' then '#39'M'#39' else '#39'F'#39' end  SEX'
      '      ,K.UNIONY  UNIONY'
      
        '      ,case when isnull(A.MRY,'#39'0'#39') = '#39'1'#39' then '#39'Y'#39' else '#39'N'#39' end  ' +
        'MRYYN'
      
        '      ,case when isnull(A.HOUSING_YN,'#39'0'#39') = '#39'1'#39' then '#39'Y'#39' else '#39'N' +
        #39' end  HOUSING'
      '      ,SCHOOL_NM_CD SCOOL_NM,E.CODNAME SUBJECT, H.EDTE'
      '      ,case when len(A.ADDR_ZIP) =6 then Y.ZIPNM'
      
        '            when len(A.ADDR_ZIP) =5 then A.JUSO else '#39#39' end  JUS' +
        'O'
      ''
      ' FROM ('
      ' SELECT *, C.SORT SSORT, NULL CHK_YN FROM GAINSAMT'
      
        '  left   join CCCODEST B    on JOBTYPE_CD = B.CCD and B.CODEGUBN' +
        ' = '#39'005'#39
      
        '  left   join CCCODEST C    on POSRK_CD   = C.CCD and C.CODEGUBN' +
        ' = '#39'007'#39
      ' WHERE  (datalength(RET_DTE) = 0 or RET_DTE is null) ) A,'
      ' (SELECT A.ID,A.SCHOOL_NM_CD,SUBJECT_CD FROM GASCHOLT A,'
      '   (SELECT  ID,MAX(SCHOLAR_SDTE) SCHOLAR_SDTE FROM GASCHOLT'
      '     GROUP BY ID) B'
      '   WHERE A.ID =  B.ID'
      '     AND A.SCHOLAR_SDTE = B.SCHOLAR_SDTE'
      
        '  ) C ,/*(SELECT        CCD,    CODNAME FROM CCCODEST  WHERE COD' +
        'EGUBN = '#39'001'#39' ) D,*/'
      
        '  (SELECT       CCD,    CODNAME FROM CCCODEST  WHERE CODEGUBN = ' +
        #39'023'#39' ) E,('
      '      SELECT F.ID, F.EDTE FROM GAAPOINT F,('
      '   SELECT ID, MAX(DTE) DTE, MAX(SEQ) SEQ FROM GAAPOINT'
      '  WHERE 1=1'
      '  GROUP BY ID ) G'
      '  WHERE F.ID = G.ID'
      '    AND F.DTE = G.DTE'
      '    AND F.SEQ = G.SEQ ) H'
      
        ', (SELECT ID,case when isnull(UNFEE_DEDCD,'#39#39') ='#39'T'#39' then '#39'Y'#39' else' +
        ' '#39'N'#39' end UNIONY FROM GBSALBCT ) K'
      
        ', (select ZIPCODE ,ZIPNM from GAZIPNOT group by ZIPCODE ,ZIPNM )' +
        ' Y'
      ' WHERE A.ID *= C.ID'
      '   /*AND C.SCHOOL_NM_CD *= D.CCD*/'
      '   AND C.SUBJECT_CD   *= E.CCD'
      '   AND A.ID *= H.ID'
      '   AND A.ID *= K.ID'
      '   AND A.ADDR_ZIP *= Y.ZIPCODE'
      '  AND substring(A.ID,1,1) not in ('#39'T'#39','#39'Y'#39','#39'U'#39')'
      '  AND isnull(A.CLNC_ACT_YN,'#39#39') <> '#39#52636#44540#44288#47532#50857#39
      ''
      ' ORDER BY A.ID'
      '')
    Left = 418
    Top = 65534
    object CDSet1Ca_NO: TIntegerField
      DisplayLabel = 'NO'
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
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
    object CDSet1ENG_NM: TStringField
      Tag = 1
      DisplayLabel = #50689#47928#49457#47749
      FieldName = 'ENG_NM'
      Size = 50
    end
    object CDSet1HANMUN_NM: TStringField
      Tag = 1
      DisplayLabel = #54620#47928#49457#47749
      FieldName = 'HANMUN_NM'
      Size = 50
    end
    object CDSet1SSN: TStringField
      Tag = 1
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet1BRTH: TStringField
      Tag = 1
      DisplayLabel = #49373#45380#50900#51068
      FieldName = 'BRTH'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1BRTH_CLS: TStringField
      DisplayLabel = #51020'/'#50577
      FieldName = 'BRTH_CLS'
    end
    object CDSet1PYSTEP: TStringField
      Tag = 1
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object CDSet1PYSTEP_DTE: TStringField
      Tag = 1
      DisplayLabel = #54840#48393#49849#44553#44592#51456#50900
      FieldName = 'PYSTEP_DTE'
      EditMask = '9999-99;0;_'
    end
    object CDSet1IN_DTE: TStringField
      Tag = 1
      DisplayLabel = #51077#49324#51068#51088
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1BLN_DTE: TStringField
      Tag = 1
      DisplayLabel = #54788#49548#49549#48156#47161#51068#51088
      FieldName = 'BLN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1POSRK_DTE: TStringField
      Tag = 1
      DisplayLabel = #54788#51649#44553#48156#47161#51068#51088
      FieldName = 'POSRK_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1EDTE: TStringField
      DisplayLabel = #48156#47161#51333#47308#51068
      DisplayWidth = 10
      FieldName = 'EDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1Lu_BOHUN_CD: TStringField
      Tag = 1
      DisplayLabel = #48372#54984#46321#44553
      FieldKind = fkLookup
      FieldName = 'Lu_BOHUN_CD'
      LookupDataSet = GADMCOS.CDSet042
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BOHUN_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1BOHUN_NO: TStringField
      Tag = 1
      DisplayLabel = #48372#54984#48264#54840
      FieldName = 'BOHUN_NO'
    end
    object CDSet1BOHUN_ORG: TStringField
      Tag = 1
      DisplayLabel = #48372#54984#51648#52397
      FieldName = 'BOHUN_ORG'
      Size = 50
    end
    object CDSet1RET_DTE: TStringField
      Tag = 1
      DisplayLabel = #53748#51649#51068#51088
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SCOOL_NM: TStringField
      Tag = 1
      DisplayLabel = #52572#51333#54617#44368
      FieldName = 'SCOOL_NM'
      Size = 100
    end
    object CDSet1SUBJECT: TStringField
      Tag = 1
      DisplayLabel = #51204#44277#54617#44284
      FieldName = 'SUBJECT'
      Size = 100
    end
    object CDSet1DUTY_CD1: TStringField
      Tag = 1
      DisplayLabel = #51649#52293#53076#46300'1'
      FieldName = 'DUTY_CD1'
    end
    object CDSet1Lu_DUTY_CD1: TStringField
      DisplayLabel = #51649#52293'1'
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD1'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE1: TStringField
      DisplayLabel = #51649#52293#48156#47161#51068#51088'1'
      FieldName = 'POS_DTE1'
    end
    object CDSet1POS_EDTE1: TStringField
      DisplayLabel = #51649#52293#51333#47308#51068#51088'1'
      FieldName = 'POS_EDTE1'
    end
    object CDSet1DUTY_CD2: TStringField
      Tag = 1
      DisplayLabel = #51649#52293#53076#46300'2'
      FieldName = 'DUTY_CD2'
    end
    object CDSet1Lu_DUTY_CD2: TStringField
      DisplayLabel = #51649#52293'2'
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD2'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD2'
      LookupCache = True
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE2: TStringField
      DisplayLabel = #51649#52293#48156#47161#51068#51088'2'
      FieldName = 'POS_DTE2'
    end
    object CDSet1POS_EDTE2: TStringField
      DisplayLabel = #51649#52293#51333#47308#51068#51088'2'
      FieldName = 'POS_EDTE2'
    end
    object CDSet1DUTY_CD3: TStringField
      Tag = 1
      DisplayLabel = #51649#52293#53076#46300'3'
      FieldName = 'DUTY_CD3'
    end
    object CDSet1Lu_DUTY_CD3: TStringField
      DisplayLabel = #51649#52293'3'
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD3'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD3'
      LookupCache = True
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE3: TStringField
      DisplayLabel = #51649#52293#48156#47161#51068#51088'3'
      FieldName = 'POS_DTE3'
    end
    object CDSet1POS_EDTE3: TStringField
      DisplayLabel = #51649#52293#51333#47308#51068#51088'3'
      FieldName = 'POS_EDTE3'
    end
    object CDSet1DUTY_CD4: TStringField
      Tag = 1
      DisplayLabel = #51649#52293#53076#46300'4'
      FieldName = 'DUTY_CD4'
    end
    object CDSet1Lu_DUTY_CD4: TStringField
      DisplayLabel = #51649#52293'4'
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD4'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD4'
      LookupCache = True
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE4: TStringField
      DisplayLabel = #51649#52293#48156#47161#51068#51088'4'
      FieldName = 'POS_DTE4'
    end
    object CDSet1POS_EDTE4: TStringField
      DisplayLabel = #51649#52293#51333#47308#51068#51088'4'
      FieldName = 'POS_EDTE4'
    end
    object CDSet1DUTY_CD5: TStringField
      Tag = 1
      DisplayLabel = #51649#52293#53076#46300'5'
      FieldName = 'DUTY_CD5'
    end
    object CDSet1Lu_DUTY_CD5: TStringField
      DisplayLabel = #51649#52293'5'
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD5'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD5'
      LookupCache = True
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE5: TStringField
      DisplayLabel = #51649#52293#48156#47161#51068#51088'5'
      FieldName = 'POS_DTE5'
    end
    object CDSet1POS_EDTE5: TStringField
      DisplayLabel = #51649#52293#51333#47308#51068#51088'5'
      FieldName = 'POS_EDTE5'
    end
    object CDSet1Lu_JOB_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#47924
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_BRANCH_CD: TStringField
      Tag = 1
      DisplayLabel = #48512#47928#49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_BRANCH_CD'
      LookupDataSet = GADMCOS.CDSet011
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BRANCH_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_COST_UNT_CD: TStringField
      Tag = 1
      DisplayLabel = #44540#47924#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_ENTR_CLS_CD: TStringField
      Tag = 1
      DisplayLabel = #48156#47161#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_ENTR_CLS_CD'
      LookupDataSet = GADMCOS.CDSet010
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ENTR_CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_HDC_CD: TStringField
      Tag = 1
      DisplayLabel = #51109#50528#45824#49345#51088#46321#44553#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_CD'
      LookupDataSet = GADMCOS.CDSet043
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_HDC_TYPE: TStringField
      Tag = 1
      DisplayLabel = #51109#50528#50976#54805#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_TYPE'
      LookupDataSet = GADMCOS.CDSet045
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_TYPE'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_ADDR1_CD: TStringField
      Tag = 1
      DisplayLabel = #50896#51201
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR1_CD'
      LookupDataSet = GADMCOS.CDSet040
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ADDR1_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1HOUSE_HNM: TStringField
      Tag = 1
      DisplayLabel = #54840#51452#49457#47749
      FieldName = 'HOUSE_HNM'
    end
    object CDSet1Lu_RELA_HCD: TStringField
      Tag = 1
      DisplayLabel = #54840#51452#50752#51032#44288#44228
      FieldKind = fkLookup
      FieldName = 'Lu_RELA_HCD'
      LookupDataSet = GADMCOS.CDSet012
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'RELA_HCD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1HOUSEH_NAM: TStringField
      Tag = 1
      DisplayLabel = #49464#45824#51452#49457#47749
      FieldName = 'HOUSEH_NAM'
    end
    object CDSet1BONKWAN: TStringField
      Tag = 1
      DisplayLabel = #48376#44288
      FieldName = 'BONKWAN'
      Size = 50
    end
    object CDSet1Lu_RLIGN_NM: TStringField
      Tag = 1
      DisplayLabel = #51333#44368
      FieldKind = fkLookup
      FieldName = 'Lu_RLIGN_NM'
      LookupDataSet = GADMCOS.CDSet027
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'RLIGN_NM'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_HOBBY_CD: TStringField
      Tag = 1
      DisplayLabel = #52712#48120
      FieldKind = fkLookup
      FieldName = 'Lu_HOBBY_CD'
      LookupDataSet = GADMCOS.CDSet028
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOBBY_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1HOUSING_YN: TStringField
      Tag = 1
      DisplayLabel = #51452#53469#49548#50976#47924
      FieldName = 'HOUSING_YN'
    end
    object CDSet1MRY: TStringField
      Tag = 1
      DisplayLabel = #44208#54844#50668#48512
      FieldName = 'MRY'
    end
    object CDSet1ABO: TStringField
      Tag = 1
      DisplayLabel = #54792#50529#54805
      FieldName = 'ABO'
    end
    object CDSet1JUSO1: TStringField
      DisplayLabel = #51452#49548#46041
      FieldName = 'JUSO1'
      Size = 200
    end
    object CDSet1ADDR: TStringField
      Tag = 1
      DisplayLabel = #54788#51452#49548#51648
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet1Lu_ADDR_ZIP: TStringField
      Tag = 1
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      LookupCache = True
      Size = 100
      Lookup = True
    end
    object CDSet1HOUSE_TEL: TStringField
      Tag = 1
      DisplayLabel = #44144#51452#51648#51204#54868#48264#54840
      FieldName = 'HOUSE_TEL'
    end
    object CDSet1PA_DUTY_YN: TStringField
      Tag = 1
      DisplayLabel = #54028#44204#44540#47924#50668#48512
      FieldName = 'PA_DUTY_YN'
    end
    object CDSet1Lu_PA_PLACE_CD: TStringField
      Tag = 1
      DisplayLabel = #54028#44204#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_PA_PLACE_CD'
      LookupDataSet = GADMCOS.CDSet041
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'PA_PLACE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1PA_FROM: TStringField
      Tag = 1
      DisplayLabel = #54028#44204#44540#47924#49884#51089#51068#51088
      FieldName = 'PA_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PA_TO: TStringField
      Tag = 1
      DisplayLabel = #54028#44204#44540#47924#51333#47308#51068#51088
      FieldName = 'PA_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SUSPN_YN: TStringField
      Tag = 1
      DisplayLabel = #55092#51649#50668#48512
      FieldName = 'SUSPN_YN'
    end
    object CDSet1SUSPN_FROM: TStringField
      Tag = 1
      DisplayLabel = #55092#51649#49884#51089#51068#51088
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SUSPN_TO: TStringField
      Tag = 1
      DisplayLabel = #55092#51649#51333#47308#51068#51088
      FieldName = 'SUSPN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PPTIME_FROM: TStringField
      Tag = 1
      DisplayLabel = #49884#44036#51228#44228#50557#49884#51089#51068#51088
      FieldName = 'PPTIME_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PPTIME_TO: TStringField
      Tag = 1
      DisplayLabel = #49884#44036#51228#44228#50557#51333#47308#51068#51088
      FieldName = 'PPTIME_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1INTEL: TStringField
      Tag = 1
      DisplayLabel = #50896#45236#51204#54868#48264#54840
      FieldName = 'INTEL'
    end
    object CDSet1PAGER_NO: TStringField
      Tag = 1
      DisplayLabel = #54840#52636#44592#48264#54840
      FieldName = 'PAGER_NO'
    end
    object CDSet1HPHONE_NO: TStringField
      Tag = 1
      DisplayLabel = #55092#45824#54256#48264#54840
      FieldName = 'HPHONE_NO'
    end
    object CDSet1ADDR2: TStringField
      Tag = 1
      DisplayLabel = #48376#51201
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet1PREV_ID: TStringField
      Tag = 1
      DisplayLabel = #51204#48264#44060#51064#48264#54840
      FieldName = 'PREV_ID'
    end
    object CDSet1UNION_YN: TStringField
      Tag = 1
      DisplayLabel = #45432#51312#44032#51077#50668#48512
      FieldName = 'UNION_YN'
    end
    object CDSet1LICNO: TStringField
      Tag = 1
      DisplayLabel = #47732#54728#48264#54840
      FieldName = 'LICNO'
    end
    object CDSet1REGIT_NO: TStringField
      Tag = 1
      DisplayLabel = #51204#44277#51032#46321#47197#48264#54840
      FieldName = 'REGIT_NO'
    end
    object CDSet1EMAIL_ADDR: TStringField
      Tag = 1
      DisplayLabel = #47700#51068#51452#49548
      FieldName = 'EMAIL_ADDR'
      Size = 100
    end
    object CDSet1JOB_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#47749#53076#46300
      FieldName = 'JOB_CD'
    end
    object CDSet1BRANCH_CD: TStringField
      Tag = 1
      DisplayLabel = #48512#47928#49548#49549#53076#46300
      FieldName = 'BRANCH_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      Tag = 1
      DisplayLabel = #44540#47924#51648#53076#46300
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1ENTR_CLS_CD: TStringField
      Tag = 1
      DisplayLabel = #48156#47161#44396#48516#53076#46300
      FieldName = 'ENTR_CLS_CD'
    end
    object CDSet1BOHUN_CD: TStringField
      Tag = 1
      DisplayLabel = #48372#54984#46181#44553#53076#46300
      FieldName = 'BOHUN_CD'
    end
    object CDSet1HDC_CD: TStringField
      Tag = 1
      DisplayLabel = #51109#50528#46321#44553#53076#46300
      FieldName = 'HDC_CD'
    end
    object CDSet1HDC_TYPE: TStringField
      Tag = 1
      DisplayLabel = #51109#50528#50976#54805#53076#46300
      FieldName = 'HDC_TYPE'
    end
    object CDSet1ADDR1_CD: TStringField
      Tag = 1
      DisplayLabel = #50896#51201#53076#46300
      FieldName = 'ADDR1_CD'
    end
    object CDSet1RELA_HCD: TStringField
      Tag = 1
      DisplayLabel = #54840#51452#50752#51032#44288#44228#53076#46300
      FieldName = 'RELA_HCD'
    end
    object CDSet1RLIGN_NM: TStringField
      Tag = 1
      DisplayLabel = #51333#44368#53076#46300
      FieldName = 'RLIGN_NM'
    end
    object CDSet1HOBBY_CD: TStringField
      Tag = 1
      DisplayLabel = #52712#48120#53076#46300
      FieldName = 'HOBBY_CD'
    end
    object CDSet1HGHT: TBCDField
      DisplayLabel = #49888#51109
      FieldName = 'HGHT'
      Precision = 12
      Size = 0
    end
    object CDSet1DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #49548#49549#48512#49436#53076#46300
      FieldName = 'DEPT_CD'
    end
    object CDSet1JIK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#47749
      FieldName = 'JIK_CD'
    end
    object CDSet1ADDR_ZIP: TStringField
      Tag = 1
      DisplayLabel = #50864#54200#48264#54840
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0;_'
    end
    object CDSet1JOBTYPE_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#51333#53076#46300
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553#53076#46300
      FieldName = 'POSRK_CD'
    end
    object CDSet1PA_PLACE_CD: TStringField
      Tag = 1
      DisplayLabel = #54028#44204#51648#53076#46300
      FieldName = 'PA_PLACE_CD'
    end
    object CDSet1Ca_DUTY: TStringField
      Tag = 1
      DisplayLabel = #51649#47924'/'#51649#52293
      FieldKind = fkCalculated
      FieldName = 'Ca_DUTY'
      Size = 100
      Calculated = True
    end
    object CDSet1SEX_CLS: TStringField
      DisplayLabel = #49457#48324
      FieldName = 'SEX_CLS'
    end
    object CDSet1BWT: TBCDField
      DisplayLabel = #47800#47924#44172
      FieldName = 'BWT'
      Precision = 12
      Size = 0
    end
    object CDSet1PTM_WKTM: TBCDField
      DisplayLabel = #49884#44036#51228#44540#47924#49884#44036
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
  end
end
