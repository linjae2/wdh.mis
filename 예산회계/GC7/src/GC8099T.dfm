object GC8099S: TGC8099S
  Left = 175
  Top = 125
  Width = 667
  Height = 350
  Caption = 'GC8000S  '#44208#51032#50836#52397#49436' '#44208#51116#46972#51064
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 264
    Width = 651
    Height = 47
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    object Label19: TLabel
      Left = 23
      Top = 17
      Width = 325
      Height = 12
      Caption = #49440#53469#49324#54637#51012' '#52712#49548#54616#49884#47140#47732' [Delete] '#53412#47484' '#45572#47476#49901#49884#50724'.'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 33023
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtnOK: TBitBtn
      Left = 414
      Top = 4
      Width = 100
      Height = 35
      Caption = #54869#51064
      Default = True
      ModalResult = 6
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnOKClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 542
      Top = 4
      Width = 100
      Height = 35
      Cancel = True
      Caption = #52712#49548
      ModalResult = 2
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object pl_approve1: TPanel
    Left = 0
    Top = 0
    Width = 651
    Height = 91
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 1
    object Panel3: TPanel
      Left = 5
      Top = 5
      Width = 41
      Height = 81
      Align = alLeft
      BorderWidth = 14
      TabOrder = 0
      object lbl_title1: TLabel
        Left = 15
        Top = 15
        Width = 11
        Height = 51
        Align = alClient
        Caption = #51064' '#44228' '#48512' '#49436
        WordWrap = True
      end
    end
    object Panel4: TPanel
      Left = 46
      Top = 5
      Width = 600
      Height = 81
      Align = alClient
      BorderWidth = 8
      TabOrder = 1
      object Label1: TLabel
        Left = 9
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44228
      end
      object Label2: TLabel
        Left = 129
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44228#51109#44553
      end
      object Label3: TLabel
        Left = 249
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44284#51109#44553
      end
      object Label4: TLabel
        Left = 369
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #9733#9733#9733
      end
      object Label5: TLabel
        Left = 489
        Top = 9
        Width = 99
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #51652#47308#52376#51109#44553
      end
      object ComboBox1: TComboBox
        Tag = 1
        Left = 8
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 0
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #44228
          #54016#50896)
      end
      object ComboBox2: TComboBox
        Tag = 1
        Left = 129
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 1
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #44228#51109
          #54016#51109
          #51204#45812
          #51032#47924#51109
          #49688#44036#54840#49324
          #49688#49437#44592#49324
          #49688#49437#50948#49373#49324)
      end
      object ComboBox3: TComboBox
        Tag = 1
        Left = 250
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 2
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #51652#47308#44284#51109
          #49468#53552#51109
          #51032#47308#51221#48372' '#45812#45817
          #45824#50808#54801#47141' '#45812#45817
          #44284#51109
          #44592#49324#51109
          #54016#51109
          #49892#51109)
      end
      object ComboBox4: TComboBox
        Tag = 1
        Left = 371
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 3
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #45800#51109
          #44368#50977#50672#44396' '#49892#51109
          #54861#48372#49892#51109
          #51076#49345#52824#51032#54617' '#50672#44396#49548#51109
          #51473#50521#44592#44277' '#49892#51109
          #48512#51109
          #51652#47308#52376#51109
          #44288#47532#48512#51109)
      end
      object ComboBox5: TComboBox
        Tag = 1
        Left = 492
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 4
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #50896#51109
          #44048#49324)
      end
    end
  end
  object pl_approve3: TPanel
    Left = 0
    Top = 182
    Width = 651
    Height = 82
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 2
    object Panel6: TPanel
      Left = 5
      Top = 5
      Width = 41
      Height = 72
      Align = alLeft
      BorderWidth = 4
      TabOrder = 0
      object lbl_title3: TLabel
        Left = 12
        Top = 5
        Width = 24
        Height = 62
        Align = alClient
        Caption = #51088'  '#49328'  '#44288'  '#47532'  '#48512'  '#49436
        WordWrap = True
      end
      object Label20: TLabel
        Left = 5
        Top = 5
        Width = 7
        Height = 62
        Align = alLeft
        AutoSize = False
      end
    end
    object Panel7: TPanel
      Left = 46
      Top = 5
      Width = 600
      Height = 72
      Align = alClient
      BorderWidth = 8
      TabOrder = 1
      object Label8: TLabel
        Left = 9
        Top = 9
        Width = 120
        Height = 54
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44228
      end
      object Label9: TLabel
        Left = 129
        Top = 9
        Width = 120
        Height = 54
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44228#51109#44553
      end
      object Label10: TLabel
        Left = 249
        Top = 9
        Width = 120
        Height = 54
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44284#51109#44553
      end
      object Label11: TLabel
        Left = 369
        Top = 9
        Width = 120
        Height = 54
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #9733#9733#9733
      end
      object Label12: TLabel
        Left = 489
        Top = 9
        Width = 104
        Height = 54
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #51652#47308#52376#51109#44553
      end
      object ComboBox21: TComboBox
        Tag = 3
        Left = 8
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 0
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #44228
          #54016#50896)
      end
      object ComboBox22: TComboBox
        Tag = 3
        Left = 129
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 1
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #44228#51109
          #54016#51109
          #51204#45812
          #51032#47924#51109
          #49688#44036#54840#49324
          #49688#49437#44592#49324
          #49688#49437#50948#49373#49324)
      end
      object ComboBox23: TComboBox
        Tag = 3
        Left = 250
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 2
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #51652#47308#44284#51109
          #49468#53552#51109
          #51032#47308#51221#48372' '#45812#45817
          #45824#50808#54801#47141' '#45812#45817
          #44284#51109
          #44592#49324#51109
          #54016#51109
          #49892#51109)
      end
      object ComboBox24: TComboBox
        Tag = 3
        Left = 371
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 3
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #45800#51109
          #44368#50977#50672#44396' '#49892#51109
          #54861#48372#49892#51109
          #51076#49345#52824#51032#54617' '#50672#44396#49548#51109
          #51473#50521#44592#44277' '#49892#51109
          #48512#51109
          #51652#47308#52376#51109
          #44288#47532#48512#51109)
      end
      object ComboBox25: TComboBox
        Tag = 3
        Left = 492
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 4
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #50896#51109
          #44048#49324)
      end
    end
  end
  object pl_approve2: TPanel
    Left = 0
    Top = 91
    Width = 651
    Height = 91
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 3
    object Panel9: TPanel
      Left = 5
      Top = 5
      Width = 41
      Height = 81
      Align = alLeft
      BorderWidth = 14
      TabOrder = 0
      object lbl_title2: TLabel
        Left = 15
        Top = 15
        Width = 11
        Height = 51
        Align = alClient
        Caption = #51064' '#49688' '#48512' '#49436
        WordWrap = True
      end
    end
    object Panel10: TPanel
      Left = 46
      Top = 5
      Width = 600
      Height = 81
      Align = alClient
      BorderWidth = 8
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44228
      end
      object Label15: TLabel
        Left = 129
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44228#51109#44553
      end
      object Label16: TLabel
        Left = 249
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #44284#51109#44553
      end
      object Label17: TLabel
        Left = 369
        Top = 9
        Width = 120
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #9733#9733#9733
      end
      object Label18: TLabel
        Left = 489
        Top = 9
        Width = 100
        Height = 63
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = #51652#47308#52376#51109#44553
      end
      object ComboBox11: TComboBox
        Tag = 2
        Left = 8
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 0
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #44228
          #54016#50896)
      end
      object ComboBox12: TComboBox
        Tag = 2
        Left = 129
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 1
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #44228#51109
          #54016#51109
          #51204#45812
          #51032#47924#51109
          #49688#44036#54840#49324
          #49688#49437#44592#49324
          #49688#49437#50948#49373#49324)
      end
      object ComboBox13: TComboBox
        Tag = 2
        Left = 250
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 2
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #51652#47308#44284#51109
          #49468#53552#51109
          #51032#47308#51221#48372' '#45812#45817
          #45824#50808#54801#47141' '#45812#45817
          #44284#51109
          #44592#49324#51109
          #54016#51109
          #49892#51109)
      end
      object ComboBox14: TComboBox
        Tag = 2
        Left = 371
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 3
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #45800#51109
          #44368#50977#50672#44396' '#49892#51109
          #54861#48372#49892#51109
          #51076#49345#52824#51032#54617' '#50672#44396#49548#51109
          #51473#50521#44592#44277' '#49892#51109
          #48512#51109
          #51652#47308#52376#51109
          #44288#47532#48512#51109)
      end
      object ComboBox15: TComboBox
        Tag = 2
        Left = 492
        Top = 28
        Width = 110
        Height = 31
        Style = csOwnerDrawFixed
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 25
        ParentFont = False
        TabOrder = 4
        OnKeyDown = ComboBox1KeyDown
        Items.Strings = (
          #50896#51109
          #44048#49324)
      end
    end
  end
end
