object GA5800S: TGA5800S
  Left = 190
  Top = 263
  BorderStyle = bsSingle
  Caption = 'GA5800S '#44540#47924#54788#54889#51216#44160#54364#51312#54924'('#44540#53468#51665#44228')'
  ClientHeight = 577
  ClientWidth = 1122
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object dbgd_1: TDBGrid
    Left = 0
    Top = 117
    Width = 1122
    Height = 460
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnDblClick = dbgd_1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'Ca_No'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 42
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 109
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 74
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE21'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE22'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE04'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE02'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE01'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE07'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE23'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE30'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE24'
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1122
    Height = 59
    Align = alTop
    TabOrder = 1
    object GroupBox1: TGroupBox
      Left = 1
      Top = 6
      Width = 760
      Height = 49
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label14: TLabel
        Left = 208
        Top = 22
        Width = 48
        Height = 12
        AutoSize = False
        Caption = #49548#49549#48512#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 495
        Top = 22
        Width = 48
        Height = 12
        AutoSize = False
        Caption = #44592#44036#49440#53469
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 642
        Top = 22
        Width = 6
        Height = 12
        Caption = '~'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object rg_2: TRadioGroup
        Left = 11
        Top = 7
        Width = 174
        Height = 34
        Columns = 2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #51204#52404#51312#54924
          #48512#49436#51312#54924)
        ParentFont = False
        TabOrder = 0
        OnClick = rg_2Click
      end
      object cb_deptcd: TColumnComboBox
        Left = 259
        Top = 17
        Width = 216
        Height = 22
        Color = clWindow
        Version = '1.3.1.1'
        Visible = True
        Ctl3D = True
        Columns = <
          item
            Color = clWindow
            ColumnType = ctText
            Width = 160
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
            Width = 30
            Alignment = taLeftJustify
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
          end>
        ComboItems = <>
        EditColumn = -1
        EditHeight = 16
        DropWidth = 239
        DropHeight = 200
        Enabled = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        GridLines = True
        ItemIndex = -1
        LookupColumn = 0
        ParentCtl3D = False
        ParentFont = False
        SortColumn = 0
        TabOrder = 1
      end
      object SDTE: TDateTimePicker
        Left = 546
        Top = 18
        Width = 92
        Height = 20
        Date = 38345.674990671290000000
        Time = 38345.674990671290000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        ParentFont = False
        TabOrder = 2
      end
      object EDTE: TDateTimePicker
        Left = 654
        Top = 18
        Width = 92
        Height = 20
        Date = 38345.674990671290000000
        Time = 38345.674990671290000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        ParentFont = False
        TabOrder = 3
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 3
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
      TabOrder = 1
    end
    object bbt_find: TBitBtn
      Left = 772
      Top = 22
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_findClick
      Glyph.Data = {
        36060000424D3606000000000000360400002800000020000000100000000100
        08000000000000020000830E0000830E00000001000000000000000000003300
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
        E8E8E8E8E8E8E8820982E8E8E8E8E8E8E8E8E8E8E8E8E8AC81ACE85E5E5E5E5E
        5E5E5E5E5E5E82090909E88181818181818181818181AC818181E85ED7D7D7D7
        D7D7D7D7D7DF09090982E881E8E8E8E8E8E8E8E8E8DF818181ACE85ED7E3E3E3
        E3E3DFDFDF09090982E8E881E8ACACACACACDFDFDF818181ACE8E85ED7D7D7D7
        E35DB3B3D7880982E8E8E881E8E8E8E8AC81E3E3D7E381ACE8E8E85ED7E3E3E3
        81E6B3B3B3D756E8E8E8E881E8ACACAC81E3E3E3E3D756E8E8E8E85ED7D7D7D7
        81E6D7E6B3B356E8E8E8E881E8E8E8E881E3D7E3E3E356E8E8E8E85ED7E3E3E3
        81E6D7D7E6B356E8E8E8E881E8ACACAC81E3D7D7E3E356E8E8E8E85ED7D7D7D7
        D781E6E6E65DDFE8E8E8E881E8E8E8E8E881E3E3E381DFE8E8E8E85ED7E3E3E3
        E3E3818181E35EE8E8E8E881E8ACACACACAC818181E381E8E8E8E85ED7D7D7D7
        D7D7D7D7D7D75EE8E8E8E881E8E8E8E8E8E8E8E8E8E881E8E8E8E85ED7E3E3E3
        E3E3D75E5E5E5EE8E8E8E881E8ACACACACACE881818181E8E8E8E85ED7D7D7D7
        D7D7D75EE35EE8E8E8E8E881E8E8E8E8E8E8E881E381E8E8E8E8E85ED7D7D7D7
        D7D7D75E5EE8E8E8E8E8E881E8E8E8E8E8E8E88181E8E8E8E8E8E85E5E5E5E5E
        5E5E5E5EE8E8E8E8E8E8E8818181818181818181E8E8E8E8E8E8E8E8E8E8E8E8
        E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8}
      NumGlyphs = 2
    end
    object bbt_close: TBitBtn
      Left = 932
      Top = 22
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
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
    object BitBtn1: TBitBtn
      Left = 852
      Top = 22
      Width = 80
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = BitBtn1Click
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
  object pl_Wait2: TPanel
    Left = 373
    Top = 214
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 2
    Visible = False
    object Label17: TLabel
      Left = 60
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
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 97
    Width = 1122
    Height = 20
    DataSource = DS1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alTop
    Hints.Strings = (
      #52395#48264#51704#47196
      #51060#51204#51004#47196
      #45796#51020#51004#47196
      #47560#51648#47561#51004#47196)
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
  end
  object Panel1: TPanel
    Left = 0
    Top = 59
    Width = 1122
    Height = 38
    Align = alTop
    TabOrder = 4
    object rg_1: TRadioGroup
      Left = 67
      Top = 1
      Width = 398
      Height = 33
      Columns = 5
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51204'  '#52404
        #51032#47308#51649
        #49324#47924#51649
        #44036#54840#183#48372#44148#51649)
      ParentFont = False
      TabOrder = 0
    end
    object Panel3: TPanel
      Left = 1
      Top = 7
      Width = 65
      Height = 26
      BevelOuter = bvNone
      Caption = #44396'   '#48516
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object bbt_print: TBitBtn
      Tag = 2
      Left = 804
      Top = 6
      Width = 80
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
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
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 724
      Top = 6
      Width = 80
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = bbt_printClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F4F994A9
        CBF9FAFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFB6C7E0335CA54880B94B73B3EFF2F8FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8C9E15184BC7DB5D77FB5
        D65691C34572B1F5F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFB9CBE2588EC18FC5DFA0D3E793C7E0619BC9466197F7F9FCFFFFFFFFFFFF
        D8E5F183ABD15A8FC14D87BE4C85BD5286BB4C81BB87BFDBA3D5E8A5D7E980BB
        DA3F65ACEDF1F7FFFFFFFFFFFFB9D1E6609AC86FA0CAA6C3DEE2EBF4E2EBF4A4
        BEDC538DC179B4D699CCE38DC4DE4F83BCEDF1F8FFFFFFFFFFFFD9E7F2659FCA
        A3C4DEFEFBF9FCF8F3FBF5EFFBF5EFFCF8F4FEFCFA5894C46FABD24073BEBBCD
        E3FFFFFFFFFFFFFFFFFF8BB9D876AAD1FDFBF9FBF5EFFAF4ECFAF4ECFAF4EDFA
        F4EDFBF6F0FEFCFA4F85BB6B95C5FFFFFFFFFFFFFFFFFFFFFFFF68A7CDACCCE4
        FCF7F1FAF3EBFAF3EBFAF3EBFAF4ECFAF4ECFAF4EDFCF8F3A5BFDC5589BEFFFF
        FFFFFFFFFFFFFFFFFFFF62A6CDE4EFF6FAF3ECFAF2EAFAF2EAFAF3EBFAF3EBFA
        F3ECFAF4ECFBF5EFE2EBF44D87BEFFFFFFFFFFFFFFFFFFFFFFFF63A8CFE5EFF7
        FAF3EBFAF2E9FAF2EAFAF2EAFAF3EBFAF3EBFAF3ECFBF5EEE2EBF4508BBFFFFF
        FFFFFFFFFFFFFFFFFFFF6CADD2AED1E6FBF6F0F9F1E8F9F2E9FAF2E9FAF2EAFA
        F3EBFAF3EBFCF7F2A7C4DF5B92C3FFFFFFFFFFFFFFFFFFFFFFFF91C2DD7DB6D7
        FDFAF7FAF3EBF9F1E8F9F2E9FAF2E9FAF2EAFBF5EEFDFBF971A4CD84AED2FFFF
        FFFFFFFFFFFFFFFFFFFFDCECF470B0D4A9CFE5FDFAF7FBF5EFFAF2EAFAF3EBFB
        F6F1FDFBF9A3C5DF639BC9D8E6F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFDCEC
        70B0D47DB7D7AFD1E6E5F0F7E4EFF6ACCEE477ADD267A1CCBAD3E7FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCECF491C3DD6DAED265A9CF63A7CE6A
        A8D08CBBD9DAE8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
  end
  object Memo1: TMemo
    Left = 88
    Top = 312
    Width = 825
    Height = 169
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 5
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 208
    Top = 180
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD,'
      '     A.POSRK_CD POSRK_CD, A.NM NM, A.ID ID,'
      '     ISNULL(SUM(DTE21),0)       DTE21,'
      '     ISNULL(SUM(DTE22),0)       DTE22,'
      '     ISNULL(SUM(DTE04),0)       DTE04,'
      '     ISNULL(SUM(DTE02),0)       DTE02,'
      '     ISNULL(SUM(DTE01),0)       DTE01,'
      '     ISNULL(SUM(DTE07),0)       DTE07,'
      '     ISNULL(SUM(DTE23),0)       DTE23,'
      '     ISNULL(SUM(DTE30),0)       DTE30,'
      '     ISNULL(SUM(DTE23),0)       DTE24'
      ' FROM'
      
        ' ( SELECT A.*,B.NM,B.JOBTYPE_CD,B.POSRK_CD,B.COST_UNT_CD DEPT_CD' +
        ' FROM'
      ' ('
      '  SELECT GAWRKSAT.ID ID,'
      '      SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'21'#39' THEN 1 END)    DTE21,'
      '      SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'22'#39' THEN 1 END)    DTE22,'
      '      SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'04'#39' THEN 1 END)    DTE04,'
      '      SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'02'#39' THEN 1 END)    DTE02,'
      '      SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'01'#39' THEN 1 END)    DTE01,'
      '      SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'07'#39' THEN 1 END)    DTE07,'
      '      SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'23'#39' THEN 1 END)    DTE23'
      '      0                                                 DTE30,'
      '     SUM(CASE GAWRKSDT.CLS_CD WHEN '#39'24'#39' THEN 1 END)    DTE24'
      '  FROM GAWRKSAT, GAWRKSDT'
      '  WHERE GAWRKSAT.ID = GAWRKSDT.ID'
      '  AND GAWRKSAT.SDTE = GAWRKSDT.SDTE'
      ' AND (GAWRKSDT.DTE >= '#39'20130101'#39' AND GAWRKSDT.DTE <= '#39'20131231'#39')'
      ' and  GAWRKSAT.ID ='#39'2005024'#39
      ' GROUP BY GAWRKSAT.ID ) A, GBSALBCT B'
      ' WHERE A.ID = B.ID'
      '  AND B.RET_DT IS NULL'
      '  AND SUBSTRING(RTRIM(B.JOBTYPE_CD),1,1) <> '#39'6'#39
      ' UNION'
      ' SELECT  A.ID ID,'
      '     0  DTE21,'
      '     0  DTE22,'
      '     0  DTE04,'
      '     0  DTE02,'
      '     0  DTE01,'
      '     0  DTE07,'
      '     0  DTE23,'
      '     0  DTE30,'
      '     0  DTE24,'
      '     A.NM  NM,A.JOBTYPE_CD JOBTYPE_CD,'
      '     A.POSRK_CD POSRK_CD,A.DEPT_CD DEPT_CD'
      ' FROM GAINSAMT A, GBSALBCT B'
      ' WHERE RET_DTE IS NULL'
      '   AND A.ID = B.ID'
      '   AND SUBSTRING(RTRIM(B.JOBTYPE_CD),1,1) <> '#39'6'#39
      ' GROUP BY A.ID,A.DEPT_CD'
      ' union'
      '  SELECT  A.ID ID,'
      '     0  DTE21,'
      '     0  DTE22,'
      '     0  DTE04,'
      '     0  DTE02,'
      '     0  DTE01,'
      '     0  DTE07,'
      '     0  DTE23,'
      '     COUNT(*) DTE30 ,'
      '     0  DTE24,'
      '     A.NM  NM,A.JOBTYPE_CD JOBTYPE_CD,'
      '     A.POSRK_CD POSRK_CD,A.DEPT_CD DEPT_CD'
      ' FROM GAINSAMT A, GBSALBCT B ,GASPWRKT C'
      ' WHERE RET_DTE IS NULL'
      '   AND A.ID = B.ID'
      '   AND SUBSTRING(RTRIM(B.JOBTYPE_CD),1,1) <> '#39'6'#39
      '   AND A.ID =C.ID'
      '   AND C.DTE >='#39'20140101'#39
      '   AND C.DTE <='#39'20140228'#39
      ' GROUP BY A.ID,A.DEPT_CD'
      ' ) A'
      ' GROUP BY A.DEPT_CD , A.JOBTYPE_CD , A.POSRK_CD , A.NM , A.ID'
      ' ORDER BY A.DEPT_CD, A.ID')
    Left = 140
    Top = 180
    object CDSet1Ca_No: TIntegerField
      Tag = 1
      DisplayLabel = #49692#49436
      FieldKind = fkCalculated
      FieldName = 'Ca_No'
      Calculated = True
    end
    object CDSet1Lu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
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
      Lookup = True
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1DTE21: TIntegerField
      Tag = 1
      DisplayLabel = #53945#48324#55092#44032
      FieldName = 'DTE21'
    end
    object CDSet1DTE22: TIntegerField
      Tag = 1
      DisplayLabel = #48152#52264
      FieldName = 'DTE22'
    end
    object CDSet1DTE04: TIntegerField
      Tag = 1
      DisplayLabel = #45380#52264
      DisplayWidth = 20
      FieldName = 'DTE04'
    end
    object CDSet1DTE02: TIntegerField
      Tag = 1
      DisplayLabel = #52397#44032
      FieldName = 'DTE02'
    end
    object CDSet1DTE01: TIntegerField
      Tag = 1
      DisplayLabel = #48337#44032
      FieldName = 'DTE01'
    end
    object CDSet1DTE07: TIntegerField
      Tag = 1
      DisplayLabel = #51312#53748
      FieldName = 'DTE07'
    end
    object CDSet1DTE23: TIntegerField
      Tag = 1
      DisplayLabel = #52636#51109
      FieldName = 'DTE23'
    end
    object CDSet1DTE30: TIntegerField
      DisplayLabel = #49884#44036#50808
      FieldName = 'DTE30'
    end
    object CDSet1DTE24: TIntegerField
      DisplayLabel = #53468#50500#44160#51652
      FieldName = 'DTE24'
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 176
    Top = 180
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet3DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
  end
end
