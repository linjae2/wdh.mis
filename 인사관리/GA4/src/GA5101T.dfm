object GA5101S: TGA5101S
  Left = 256
  Top = 268
  BorderStyle = bsSingle
  Caption = '[GA5101S] '#48512#49436#48324' '#44540#53468' '#51077#47141' '#50724#47448' '#54869#51064
  ClientHeight = 473
  ClientWidth = 752
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object StatusBar1: TStatusBar
    Left = 0
    Top = 454
    Width = 752
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 752
    Height = 50
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label10: TLabel
      Left = 9
      Top = 16
      Width = 40
      Height = 13
      AutoSize = False
      Caption = #49457'    '#47749
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object SDTE: TDateTimePicker
      Left = 313
      Top = 14
      Width = 97
      Height = 23
      Date = 38200.000000000000000000
      Time = 38200.000000000000000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object Edit1: TEdit
      Left = 50
      Top = 12
      Width = 88
      Height = 23
      CharCase = ecUpperCase
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeMode = imHanguel
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 0
      OnKeyDown = Edit1KeyDown
    end
    object Edit_id: TEdit
      Left = 138
      Top = 12
      Width = 76
      Height = 23
      Color = clSilver
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      TabOrder = 2
    end
    object bbt_find2: TBitBtn
      Left = 543
      Top = 14
      Width = 100
      Height = 25
      Caption = #51312#54924
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_find2Click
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
    object bbt_close: TBitBtn
      Left = 644
      Top = 14
      Width = 100
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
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
    object CheckBox1: TCheckBox
      Left = 235
      Top = 16
      Width = 76
      Height = 17
      Caption = #44540#53468#51068#51088
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 5
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 50
    Width = 752
    Height = 404
    Align = alClient
    BevelOuter = bvLowered
    TabOrder = 2
    object Panel3: TPanel
      Left = 447
      Top = 1
      Width = 304
      Height = 402
      Align = alClient
      BevelOuter = bvLowered
      TabOrder = 0
      object Panel6: TPanel
        Left = 1
        Top = 1
        Width = 302
        Height = 41
        Align = alTop
        TabOrder = 0
        object BitBtn1: TBitBtn
          Tag = 1
          Left = 196
          Top = 7
          Width = 100
          Height = 25
          Caption = #49325#51228'(&D)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = BitBtn1Click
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
      object sg_Grid2: TAdvStringGrid
        Left = 1
        Top = 42
        Width = 302
        Height = 359
        Cursor = crDefault
        Align = alClient
        ColCount = 4
        DefaultRowHeight = 18
        RowCount = 5
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goRowSelect]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          ''
          #44540#53468#51068#51088
          #44540#53468#49884#51089#51068#51088
          #44540#53468#44396#48516)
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
        FixedRowHeight = 18
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = #44404#47548
        FixedFont.Style = []
        FloatFormat = '%.2f'
        Look = glStandard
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
          63
          86
          118)
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 446
      Height = 402
      Align = alLeft
      BevelOuter = bvLowered
      TabOrder = 1
      object Panel5: TPanel
        Left = 1
        Top = 1
        Width = 444
        Height = 40
        Align = alTop
        TabOrder = 0
        object Label1: TLabel
          Left = 8
          Top = 5
          Width = 337
          Height = 13
          AutoSize = False
          Caption = #44540#53468' '#49324#54637' '#51077#47141#49884' '#51077#47141#49345' '#50724#47448' '#45936#51060#53552#44032' '#51316#51116#54624' '#44221#50864#47564
          Font.Charset = ANSI_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 3
          Top = 21
          Width = 193
          Height = 13
          AutoSize = False
          Caption = ' '#49324#50857#54616#49884#44592' '#48148#46989#45768#45796'.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object bbt_delete: TBitBtn
          Tag = 1
          Left = 339
          Top = 7
          Width = 100
          Height = 25
          Caption = #49325#51228'(&D)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = bbt_deleteClick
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
      object sg_Grid1: TAdvStringGrid
        Left = 1
        Top = 41
        Width = 444
        Height = 360
        Cursor = crDefault
        Align = alClient
        ColCount = 6
        DefaultRowHeight = 18
        RowCount = 5
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goRowSelect]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        OnClickCell = sg_Grid1ClickCell
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          ''
          #49884#51089#51068#51088
          #51333#47308#51068#51088
          #44540#53468#44396#48516
          #48708#44256
          #51068#49688)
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
        FixedRowHeight = 18
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = #44404#47548
        FixedFont.Style = []
        FloatFormat = '%.2f'
        Look = glStandard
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
          73
          69
          60
          175
          36)
      end
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 377
    Top = 142
  end
end
