object GA1850S: TGA1850S
  Left = 300
  Top = 260
  BorderStyle = bsSingle
  Caption = 'GA1850S '#44033#51333#51064#49324#54788#54889#51064#49604
  ClientHeight = 469
  ClientWidth = 671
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
  object gb_1: TGroupBox
    Left = 187
    Top = 36
    Width = 485
    Height = 313
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Label1: TLabel
      Left = 34
      Top = 57
      Width = 50
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #49548'        '#49549
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 36
      Top = 93
      Width = 48
      Height = 15
      Alignment = taRightJustify
      Caption = #51649'        '#51333
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 256
      Top = 57
      Width = 50
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51649'       '#44553
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 256
      Top = 93
      Width = 50
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51649'       '#47924
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 199
      Top = 128
      Width = 7
      Height = 15
      Caption = '~'
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 199
      Top = 158
      Width = 7
      Height = 15
      Caption = '~'
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 28
      Top = 191
      Width = 56
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51109#50528#50976#54805
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 250
      Top = 191
      Width = 56
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51109#50528#46321#44553
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 236
      Top = 264
      Width = 7
      Height = 15
      Caption = '~'
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 7
      Top = 267
      Width = 107
      Height = 14
      Alignment = taRightJustify
      AutoSize = False
      Caption = #49884#44036#51228#44228#50557#51333#47308#51068#51088
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 7
      Top = 225
      Width = 76
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51088#44201#47732#54728#51333#47448
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object cbb_Dept: TComboBox
      Left = 92
      Top = 54
      Width = 143
      Height = 23
      Color = 14548991
      DropDownCount = 30
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 15
      ParentFont = False
      TabOrder = 1
      TabStop = False
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object DBLCBox099: TDBLookupComboBox
      Left = 91
      Top = 54
      Width = 145
      Height = 23
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 0
      OnEnter = DBLCBox099Enter
      OnKeyDown = DBLCBox099KeyDown
    end
    object DBLCBox005: TDBLookupComboBox
      Left = 91
      Top = 89
      Width = 145
      Height = 23
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005
      ParentFont = False
      TabOrder = 2
      OnClick = DBLCBox005Click
      OnExit = DBLCBox005Click
      OnKeyDown = DBLCBox005KeyDown
    end
    object DBLCBox0507: TDBLookupComboBox
      Left = 312
      Top = 54
      Width = 145
      Height = 23
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'POSRK_CD'
      ListField = 'NM'
      ListSource = GADMCOS.DS0507
      ParentFont = False
      TabOrder = 3
      OnKeyDown = DBLCBox0507KeyDown
    end
    object DBLCBox009: TDBLookupComboBox
      Left = 312
      Top = 89
      Width = 145
      Height = 23
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS009
      ParentFont = False
      TabOrder = 4
      OnKeyDown = DBLCBox009KeyDown
    end
    object DTP_indate1: TDateTimePicker
      Left = 91
      Top = 124
      Width = 97
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 6
    end
    object DTP_indate2: TDateTimePicker
      Left = 215
      Top = 124
      Width = 97
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
    end
    object DTP_retdate1: TDateTimePicker
      Left = 91
      Top = 156
      Width = 97
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 9
    end
    object DTP_retdate2: TDateTimePicker
      Left = 215
      Top = 156
      Width = 97
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
    end
    object cbx_indate: TCheckBox
      Left = 32
      Top = 126
      Width = 57
      Height = 17
      Caption = #51077#49324#51068
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = cbx_indateClick
    end
    object cbx_retdate: TCheckBox
      Left = 32
      Top = 158
      Width = 57
      Height = 17
      Caption = #53748#49324#51068
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = cbx_retdateClick
    end
    object DBLCBox045: TDBLookupComboBox
      Left = 91
      Top = 187
      Width = 145
      Height = 23
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS045
      ParentFont = False
      TabOrder = 11
      OnKeyDown = DBLCBox045KeyDown
    end
    object DBLCBox043: TDBLookupComboBox
      Left = 312
      Top = 187
      Width = 145
      Height = 23
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS043
      ParentFont = False
      TabOrder = 12
      OnKeyDown = DBLCBox043KeyDown
    end
    object DTP21: TDateTimePicker
      Left = 132
      Top = 264
      Width = 97
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 13
    end
    object DTP22: TDateTimePicker
      Left = 252
      Top = 264
      Width = 97
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 14
    end
    object DBLCBox024: TDBLookupComboBox
      Left = 91
      Top = 221
      Width = 193
      Height = 23
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS024
      ParentFont = False
      TabOrder = 15
      OnKeyDown = DBLCBox024KeyDown
    end
    object CheckBox1: TCheckBox
      Left = 312
      Top = 225
      Width = 97
      Height = 17
      Caption = #51204#52404#49440#53469
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 16
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 671
    Height = 34
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 566
      Top = 4
      Width = 100
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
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
    object bbt_print: TBitBtn
      Tag = 2
      Left = 105
      Top = 4
      Width = 100
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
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
    object BitBtn1: TBitBtn
      Left = 205
      Top = 4
      Width = 100
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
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
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 5
      Top = 4
      Width = 100
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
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
  object rg_1: TRadioGroup
    Left = 0
    Top = 36
    Width = 187
    Height = 433
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    Items.Strings = (
      #51109#50528#51064#44256#50857#47749#45800
      #49884#44036#51228#54644#50557#51088#47749#45800
      #48372#54984#45824#49345#51088#47749#45800
      #51088#44201#48143#47732#54728#51613#48372#50976#54788#54889)
    ParentFont = False
    TabOrder = 1
    OnClick = rg_1Click
  end
  object gbx_3401B: TGroupBox
    Left = 187
    Top = 351
    Width = 485
    Height = 118
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label9: TLabel
      Left = 322
      Top = 72
      Width = 102
      Height = 15
      Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 77
      Top = 72
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 155
      Top = 72
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 232
      Top = 72
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object cbx_Jobtype_Cd: TCheckBox
      Left = 107
      Top = 35
      Width = 54
      Height = 17
      Hint = 'JOBTYPE_CD'
      Caption = #51649' '#51333
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Nm: TCheckBox
      Left = 200
      Top = 35
      Width = 70
      Height = 17
      Hint = 'NM'
      Caption = #49457' '#47749
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Id: TCheckBox
      Left = 293
      Top = 35
      Width = 75
      Height = 17
      Hint = 'ID'
      Caption = #44060#51064#48264#54840
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq1: TPanel
      Left = 14
      Top = 70
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object pn_Seq3: TPanel
      Left = 170
      Top = 70
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object cbx_Dept_cd: TCheckBox
      Left = 15
      Top = 35
      Width = 60
      Height = 17
      Hint = 'DEPT_CD'
      Caption = #48512#49436#47749
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Posrk_cd: TCheckBox
      Left = 390
      Top = 35
      Width = 54
      Height = 17
      Hint = 'POSRK_CD'
      Caption = #51649' '#44553
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq4: TPanel
      Left = 247
      Top = 70
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object pn_Seq2: TPanel
      Left = 92
      Top = 70
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
  end
  object Panel5: TPanel
    Left = 1
    Top = 35
    Width = 120
    Height = 19
    BevelOuter = bvNone
    Caption = #52636#47141#47932#44396#48516
    Color = clNavy
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object Panel1: TPanel
    Left = 187
    Top = 35
    Width = 120
    Height = 19
    BevelOuter = bvNone
    Caption = #51312#54924#51312#44148
    Color = clNavy
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
  end
  object Panel3: TPanel
    Left = 187
    Top = 348
    Width = 120
    Height = 19
    BevelOuter = bvNone
    Caption = #52636#47141#49692' '#49440#53469
    Color = clNavy
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 97
    Top = 112
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 97
    Top = 324
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 97
    Top = 418
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 97
    Top = 220
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    OnCalcFields = CDSet1tmpCalcFields
    Parameters = <>
    Left = 57
    Top = 112
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1Lu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet_jobtype
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1Lu_HDC_CD: TStringField
      DisplayLabel = #51109#50528#45824#49345#51088#46321#44553#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_CD'
      LookupDataSet = GADMCOS.CDSet043
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_CD'
      Lookup = True
    end
    object CDSet1Lu_HDC_TYPE: TStringField
      DisplayLabel = #51109#50528#50976#54805#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_TYPE'
      LookupDataSet = GADMCOS.CDSet045
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_TYPE'
      Lookup = True
    end
    object CDSet1HDC_CD: TStringField
      FieldName = 'HDC_CD'
    end
    object CDSet1HDC_TYPE: TStringField
      FieldName = 'HDC_TYPE'
    end
    object CDSet1A: TStringField
      FieldKind = fkCalculated
      FieldName = 'A'
      Calculated = True
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    OnCalcFields = CDSet2CalcFields
    Parameters = <
      item
        Name = 'IN_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_JOBTYPE_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_POSRK_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_JOB_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_DTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_DTE2'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_PPTIME_TO1'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_PPTIME_TO2'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '    ID,'
      '    NM,'
      '    SSN,'
      '    DEPT_CD,'
      '    IN_DTE,'
      '    PPTIME_TO,'
      '    ADDR,'
      '    ADDR_ZIP,'
      '    JOBTYPE_CD,'
      '    POSRK_CD'
      'FROM GAINSAMT'
      'WHERE PPTIME_TO BETWEEN IN_PPTIME_TO1 AND :IN_PPTIME_TO2'
      
        'AND ISNULL(DEPT_CD,'#39'NIL'#39') = ISNULL(:IN_DEPT_CD, ISNULL(DEPT_CD,'#39 +
        'NIL'#39'))'
      
        'AND ISNULL(JOBTYPE_CD,'#39'NIL'#39') = ISNULL(:IN_JOBTYPE_CD, ISNULL(JOB' +
        'TYPE_CD,'#39'NIL'#39'))'
      
        'AND ISNULL(POSRK_CD,'#39'NIL'#39') = ISNULL(:IN_POSRK_CD, ISNULL(POSRK_C' +
        'D,'#39'NIL'#39'))'
      
        'AND ISNULL(JOB_CD,'#39'NIL'#39') = ISNULL(:IN_JOB_CD, ISNULL(JOB_CD,'#39'NIL' +
        #39'))'
      
        'AND IN_DTE BETWEEN ISNULL(:IN_DTE1, IN_DTE) AND ISNULL(:IN_DTE2,' +
        ' IN_DTE)'
      
        'AND ISNULL(RET_DTE,'#39'NIL'#39') BETWEEN ISNULL(:IN_RET_DTE1, ISNULL(RE' +
        'T_DTE,'#39'NIL'#39'))'
      '          AND     ISNULL(:IN_RET_DTE2, ISNULL(RET_DTE,'#39'NIL'#39'))')
    Left = 57
    Top = 220
    object CDSet2Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet2ID: TStringField
      FieldName = 'ID'
    end
    object CDSet2NM: TStringField
      FieldName = 'NM'
    end
    object CDSet2SSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2IN_DTE: TStringField
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet2PPTIME_TO: TStringField
      FieldName = 'PPTIME_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet2ADDR: TStringField
      DisplayWidth = 100
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet2Lu_ADDR_ZIP: TStringField
      DisplayLabel = #51452#49548#46041
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet2ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0;_'
    end
    object CDSet2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet2Ca_ADDRESS: TStringField
      DisplayWidth = 200
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDRESS'
      Size = 200
      Calculated = True
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <
      item
        Name = 'IN_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_JOBTYPE_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_POSRK_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_JOB_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_DTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_DTE2'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_RET_DTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'IN_RET_DTE2'
        Size = -1
        Value = Null
      end
      item
        Name = 'MFIELD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '    A.ID ID,'
      '    A.DEPT_CD DEPT_CD,'
      '    A.JOBTYPE_CD JOBTYPE_CD,'
      '    A.POSRK_CD POSRK_CD,'
      '    A.NM NM,'
      '    A.SSN SSN,'
      '    A.BOHUN_NO BOHUN_NO,'
      '    A.BOHUN_CD BOHUN_CD,'
      '    A.BOHUN_ORG BOHUN_ORG,'
      '    A.IN_DTE IN_DTE,'
      '    B.SCHOLAR_CLS_CD SCHOLAR_CLS_CD'
      'FROM GAINSAMT A,'
      '     GASCHOLT B'
      'WHERE A.BOHUN_CD IS NOT NULL'
      'AND A.ID = B.ID'
      
        'AND ISNULL(DEPT_CD,'#39'NIL'#39')    = ISNULL(:IN_DEPT_CD, ISNULL(DEPT_C' +
        'D,'#39'NIL'#39'))'
      
        'AND ISNULL(JOBTYPE_CD,'#39'NIL'#39') = ISNULL(:IN_JOBTYPE_CD, ISNULL(JOB' +
        'TYPE_CD,'#39'NIL'#39'))'
      
        'AND ISNULL(POSRK_CD,'#39'NIL'#39')   = ISNULL(:IN_POSRK_CD, ISNULL(POSRK' +
        '_CD,'#39'NIL'#39'))'
      
        'AND ISNULL(JOB_CD,'#39'NIL'#39')     = ISNULL(:IN_JOB_CD, ISNULL(JOB_CD,' +
        #39'NIL'#39'))'
      
        'AND IN_DTE BETWEEN ISNULL(:IN_DTE1, IN_DTE) AND ISNULL(:IN_DTE2,' +
        ' IN_DTE)'
      
        'AND ISNULL(RET_DTE,'#39'NIL'#39') BETWEEN ISNULL(:IN_RET_DTE1, ISNULL(RE' +
        'T_DTE,'#39'NIL'#39'))'
      '          AND ISNULL(:IN_RET_DTE2, ISNULL(RET_DTE,'#39'NIL'#39'))'
      '  :MFIELD'
      
        'AND B.SCHOLAR_SDTE = (SELECT MAX(SCHOLAR_SDTE) FROM GASCHOLT WHE' +
        'RE ID =A.ID )'
      ''
      'UNION'
      ''
      'SELECT'
      '    A.ID ID,'
      '    A.DEPT_CD DEPT_CD,'
      '    A.JOBTYPE_CD JOBTYPE_CD,'
      '    A.POSRK_CD POSRK_CD,'
      '    A.NM NM,'
      '    A.SSN SSN,'
      '    A.BOHUN_NO UN_NO,'
      '    A.BOHUN_CD BOHUN_CD,'
      '    A.BOHUN_ORG BOHUN_ORG,'
      '    A.IN_DTE IN_DTE,'
      '    '#39#39' SCHOLAR_CLS_CD'
      'FROM GAINSAMT A,'
      '     GASCHOLT B'
      'WHERE A.BOHUN_CD IS NOT NULL'
      
        'AND ISNULL(DEPT_CD,'#39'NIL'#39')    = ISNULL(:IN_DEPT_CD, ISNULL(DEPT_C' +
        'D,'#39'NIL'#39'))'
      
        'AND ISNULL(JOBTYPE_CD,'#39'NIL'#39') = ISNULL(:IN_JOBTYPE_CD, ISNULL(JOB' +
        'TYPE_CD,'#39'NIL'#39'))'
      
        'AND ISNULL(POSRK_CD,'#39'NIL'#39')   = ISNULL(:IN_POSRK_CD, ISNULL(POSRK' +
        '_CD,'#39'NIL'#39'))'
      
        'AND ISNULL(JOB_CD,'#39'NIL'#39')     = ISNULL(:IN_JOB_CD, ISNULL(JOB_CD,' +
        #39'NIL'#39'))'
      
        'AND IN_DTE BETWEEN ISNULL(:IN_DTE1, IN_DTE) AND ISNULL(:IN_DTE2,' +
        ' IN_DTE)'
      
        'AND ISNULL(RET_DTE,'#39'NIL'#39') BETWEEN ISNULL(:IN_RET_DTE1, ISNULL(RE' +
        'T_DTE,'#39'NIL'#39'))'
      '          AND     ISNULL(:IN_RET_DTE2, ISNULL(RET_DTE,'#39'NIL'#39'))'
      '  :MFIELD'
      'AND A.ID NOT IN (SELECT A.ID'
      '                   FROM GAINSAMT A, GASCHOLT B'
      '                   WHERE (A.BOHUN_CD IS NOT NULL)'
      '                   AND A.ID = B.ID'
      
        '                   AND B.SCHOLAR_SDTE = (SELECT MAX(SCHOLAR_SDTE' +
        ') FROM GASCHOLT WHERE ID =A.ID ))')
    Left = 57
    Top = 324
    object CDSet3ID: TStringField
      FieldName = 'ID'
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet3JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet3NM: TStringField
      FieldName = 'NM'
    end
    object CDSet3SSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet3BOHUN_NO: TStringField
      FieldName = 'BOHUN_NO'
    end
    object CDSet3BOHUN_CD: TStringField
      FieldName = 'BOHUN_CD'
    end
    object CDSet3BOHUN_ORG: TStringField
      FieldName = 'BOHUN_ORG'
    end
    object CDSet3IN_DTE: TStringField
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet3SCHOLAR_CLS_CD: TStringField
      FieldName = 'SCHOLAR_CLS_CD'
    end
    object CDSet3Lu_Scholar_Cls_Cd: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_Scholar_Cls_Cd'
      LookupDataSet = GADMCOS.CDSet021
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SCHOLAR_CLS_CD'
      Lookup = True
    end
    object CDSet3Lu_BOHUN_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_BOHUN_CD'
      LookupDataSet = GADMCOS.CDSet042
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BOHUN_CD'
      Lookup = True
    end
    object CDSet3Lu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet_jobtype
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet3Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet3POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 57
    Top = 418
    object CDSet4Lu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet_jobtype
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet4Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet4Lu_LIC_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_LIC_CD'
      LookupDataSet = GADMCOS.CDSet024
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'LIC_CD'
      Lookup = True
    end
    object CDSet4DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet4JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet4NM: TStringField
      FieldName = 'NM'
    end
    object CDSet4LIC_CD: TStringField
      FieldName = 'LIC_CD'
    end
    object CDSet4LIC_NO: TStringField
      FieldName = 'LIC_NO'
    end
    object CDSet4LIC_ACQ_DTE: TStringField
      FieldName = 'LIC_ACQ_DTE'
      EditMask = '0000-00-00;0;_'
    end
    object CDSet4Lu_ORGN_CD: TStringField
      DisplayLabel = #48156#54665#44592#44288
      FieldKind = fkLookup
      FieldName = 'Lu_ORGN_CD'
      LookupDataSet = GADMCOS.CDSet032
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ORGN_CD'
      Lookup = True
    end
    object CDSet4ORGN_CD: TStringField
      FieldName = 'ORGN_CD'
    end
    object CDSet4ID: TStringField
      FieldName = 'ID'
    end
    object CDSet4POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
  end
end
