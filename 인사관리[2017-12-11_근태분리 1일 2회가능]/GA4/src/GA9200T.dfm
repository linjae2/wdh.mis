object GA9200S: TGA9200S
  Left = 345
  Top = 27
  Width = 918
  Height = 686
  Caption = 'GA9200S '#45817#51649#51088#44288#47532'( '#51032#49324#51649')'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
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
  TextHeight = 13
  object Panel3: TPanel
    Left = 208
    Top = 41
    Width = 701
    Height = 597
    BevelOuter = bvNone
    Caption = 'Panel3'
    TabOrder = 0
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 701
      Height = 37
      Align = alTop
      TabOrder = 6
      object Bevel11: TBevel
        Left = 365
        Top = 6
        Width = 109
        Height = 26
        Shape = bsFrame
      end
      object Bevel3: TBevel
        Left = 480
        Top = 6
        Width = 73
        Height = 26
        Shape = bsFrame
      end
      object Bevel1: TBevel
        Left = 6
        Top = 5
        Width = 72
        Height = 26
        Shape = bsFrame
      end
      object Label10: TLabel
        Left = 488
        Top = 13
        Width = 60
        Height = 13
        Caption = #45817#51649#45380#50900
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label1: TLabel
        Left = 617
        Top = 14
        Width = 15
        Height = 13
        Caption = #45380
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 678
        Top = 14
        Width = 15
        Height = 13
        Caption = #50900
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object spbn_Dang: TSpeedButton
        Left = 88
        Top = 6
        Width = 50
        Height = 25
        GroupIndex = 1
        Caption = #49689#51649
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object spbn_Il: TSpeedButton
        Left = 139
        Top = 6
        Width = 50
        Height = 25
        GroupIndex = 1
        Caption = #51068#51649
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 14
        Top = 12
        Width = 60
        Height = 13
        Caption = #51077#47141#51333#47448
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object spbn_Hae: TSpeedButton
        Left = 190
        Top = 6
        Width = 50
        Height = 25
        GroupIndex = 1
        Caption = #52712#49548
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label14: TLabel
        Left = 378
        Top = 12
        Width = 85
        Height = 15
        Caption = #51025#44553#49892#44540#47924
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clFuchsia
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object se_Year: TSpinEdit
        Left = 560
        Top = 8
        Width = 56
        Height = 22
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        MaxValue = 2099
        MinValue = 1990
        ParentFont = False
        TabOrder = 1
        Value = 2004
        OnChange = se_YearChange
        OnExit = se_YearExit
        OnKeyPress = se_YearKeyPress
      end
      object se_Month: TSpinEdit
        Left = 637
        Top = 8
        Width = 40
        Height = 22
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        MaxLength = 2
        MaxValue = 12
        MinValue = 1
        ParentFont = False
        TabOrder = 2
        Value = 6
        OnChange = se_MonthChange
        OnExit = se_MonthExit
        OnKeyPress = se_MonthKeyPress
      end
      object rg_Holi: TRadioGroup
        Left = 248
        Top = 1
        Width = 110
        Height = 31
        Columns = 2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ItemIndex = 0
        Items.Strings = (
          #54217#51068
          #55092#51068)
        ParentFont = False
        TabOrder = 0
      end
    end
    object Panel5: TPanel
      Left = 0
      Top = 416
      Width = 701
      Height = 90
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel5'
      TabOrder = 4
      object ListBox29: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 90
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox30: TListBox
        Left = 100
        Top = 0
        Width = 100
        Height = 90
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox31: TListBox
        Left = 200
        Top = 0
        Width = 100
        Height = 90
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox32: TListBox
        Left = 300
        Top = 0
        Width = 100
        Height = 90
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox33: TListBox
        Left = 400
        Top = 0
        Width = 100
        Height = 90
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 4
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox34: TListBox
        Left = 500
        Top = 0
        Width = 100
        Height = 90
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 5
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox35: TListBox
        Left = 600
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 6
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object Memo1: TMemo
        Left = 64
        Top = 16
        Width = 569
        Height = 49
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        Lines.Strings = (
          'Memo1')
        TabOrder = 7
        Visible = False
      end
    end
    object Panel6: TPanel
      Left = 0
      Top = 326
      Width = 701
      Height = 90
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel6'
      TabOrder = 3
      object ListBox22: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox23: TListBox
        Left = 100
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox24: TListBox
        Left = 200
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox25: TListBox
        Left = 300
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox26: TListBox
        Left = 400
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 4
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox27: TListBox
        Left = 500
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 5
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox28: TListBox
        Left = 600
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 6
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
    end
    object Panel7: TPanel
      Left = 0
      Top = 236
      Width = 701
      Height = 90
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel7'
      TabOrder = 2
      object ListBox15: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox16: TListBox
        Left = 100
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox17: TListBox
        Left = 200
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox18: TListBox
        Left = 300
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox19: TListBox
        Left = 400
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 4
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox20: TListBox
        Left = 500
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 5
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox21: TListBox
        Left = 600
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 6
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
    end
    object Panel8: TPanel
      Left = 0
      Top = 146
      Width = 701
      Height = 90
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel8'
      TabOrder = 1
      object ListBox8: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox9: TListBox
        Left = 100
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox10: TListBox
        Left = 200
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox11: TListBox
        Left = 300
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox12: TListBox
        Left = 400
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 4
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox13: TListBox
        Left = 500
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 5
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox14: TListBox
        Left = 600
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 6
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
    end
    object Panel9: TPanel
      Left = 0
      Top = 56
      Width = 701
      Height = 90
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel9'
      TabOrder = 0
      object ListBox2: TListBox
        Left = 100
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox3: TListBox
        Left = 200
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox4: TListBox
        Left = 300
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox5: TListBox
        Left = 400
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox6: TListBox
        Left = 500
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 4
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox7: TListBox
        Left = 600
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 5
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox1: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 6
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
        OnMouseUp = ListBox1MouseUp
      end
    end
    object Panel11: TPanel
      Left = 0
      Top = 506
      Width = 701
      Height = 90
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel11'
      TabOrder = 5
      object ListBox36: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox37: TListBox
        Left = 100
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox38: TListBox
        Left = 200
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox39: TListBox
        Left = 300
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 3
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox40: TListBox
        Left = 400
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 4
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox41: TListBox
        Left = 500
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 5
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
      object ListBox42: TListBox
        Left = 600
        Top = 0
        Width = 100
        Height = 90
        TabStop = False
        Style = lbOwnerDrawVariable
        Align = alLeft
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 6
        OnDrawItem = ListBox1DrawItem
        OnExit = ListBox1Exit
        OnMouseDown = ListBox1MouseDown
        OnMouseMove = ListBox1MouseMove
      end
    end
    object Panel10: TPanel
      Left = 0
      Top = 596
      Width = 701
      Height = 1
      Align = alClient
      BevelOuter = bvNone
      Caption = 'Panel10'
      Color = clBlack
      TabOrder = 7
    end
    object Panel13: TPanel
      Left = 0
      Top = 37
      Width = 701
      Height = 19
      Align = alTop
      Color = clSilver
      TabOrder = 8
      object Bevel10: TBevel
        Left = 101
        Top = 1
        Width = 100
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Bevel5: TBevel
        Left = 1
        Top = 1
        Width = 100
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Bevel4: TBevel
        Left = 601
        Top = 1
        Width = 100
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Label5: TLabel
        Left = 47
        Top = 3
        Width = 15
        Height = 13
        Caption = #26085
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 145
        Top = 3
        Width = 15
        Height = 13
        Caption = #26376
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Bevel6: TBevel
        Left = 501
        Top = 1
        Width = 100
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Bevel7: TBevel
        Left = 401
        Top = 1
        Width = 100
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Bevel8: TBevel
        Left = 301
        Top = 1
        Width = 100
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Bevel9: TBevel
        Left = 201
        Top = 1
        Width = 100
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Label8: TLabel
        Left = 245
        Top = 3
        Width = 15
        Height = 13
        Caption = #28779
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label9: TLabel
        Left = 345
        Top = 3
        Width = 15
        Height = 13
        Caption = #27700
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 444
        Top = 3
        Width = 15
        Height = 13
        Caption = #26408
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label12: TLabel
        Left = 543
        Top = 3
        Width = 15
        Height = 13
        Caption = #63754
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 645
        Top = 3
        Width = 15
        Height = 13
        Caption = #22303
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object sg_List: TStringGrid
      Left = 37
      Top = 104
      Width = 632
      Height = 218
      ColCount = 11
      FixedCols = 0
      RowCount = 1
      FixedRows = 0
      TabOrder = 9
      Visible = False
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 910
    Height = 41
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object bbt_close: TBitBtn
      Left = 345
      Top = 8
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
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
    object bbt_save: TBitBtn
      Left = 92
      Top = 8
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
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
    object bbt_print: TBitBtn
      Tag = 2
      Left = 264
      Top = 8
      Width = 80
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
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
    object bbt_find: TBitBtn
      Left = 11
      Top = 8
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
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
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 173
      Top = 8
      Width = 90
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_printClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
        000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
        0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
        FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
        FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
        FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
        00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
      NumGlyphs = 2
    end
  end
  object lbx_Count: TListBox
    Left = 332
    Top = 212
    Width = 121
    Height = 97
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 2
    Visible = False
  end
  object pl_Wait: TPanel
    Left = 409
    Top = 214
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 3
    Visible = False
    object Label17: TLabel
      Left = 77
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
  object StatusBar1: TStatusBar
    Left = 0
    Top = 640
    Width = 910
    Height = 19
    Panels = <>
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 207
    Height = 56
    Locked = True
    TabOrder = 5
    object Panel12: TPanel
      Left = 1
      Top = 1
      Width = 205
      Height = 54
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object Bevel2: TBevel
        Left = 9
        Top = 2
        Width = 183
        Height = 26
        Shape = bsFrame
      end
      object Label4: TLabel
        Left = 50
        Top = 9
        Width = 108
        Height = 13
        Caption = #49548'  '#49549'  '#48512'  '#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object cb_deptcd: TColumnComboBox
        Left = 9
        Top = 29
        Width = 184
        Height = 22
        Color = clWindow
        Ctl3D = True
        Columns = <
          item
            Color = clWindow
            ColumnType = ctText
            Width = 125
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
        DropWidth = 184
        DropHeight = 200
        Etched = False
        Flat = False
        FlatParentColor = True
        FlatLineColor = clBlack
        FocusBorder = False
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
        ShowItemHint = False
        SortColumn = 0
        Sorted = False
        TabOrder = 0
        OnChange = cb_deptcdChange
        OnKeyPress = cb_deptcdKeyPress
      end
    end
  end
  object lb_List: TAdvStringGrid
    Left = -1
    Top = 98
    Width = 208
    Height = 540
    Cursor = crDefault
    ColCount = 7
    DefaultRowHeight = 21
    DefaultDrawing = False
    FixedCols = 1
    RowCount = 5
    FixedRows = 1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    GridLineWidth = 1
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
    ParentFont = False
    TabOrder = 6
    OnDrawCell = lb_ListDrawCell
    GridLineColor = clSilver
    ActiveCellShow = False
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'MS Sans Serif'
    ActiveCellFont.Style = [fsBold]
    ActiveCellColor = clGray
    Bands.PrimaryColor = clInfoBk
    Bands.PrimaryLength = 1
    Bands.SecondaryColor = clWindow
    Bands.SecondaryLength = 1
    Bands.Print = False
    AutoNumAlign = False
    AutoSize = False
    VAlignment = vtaTop
    EnhTextSize = False
    EnhRowColMove = True
    SizeWithForm = False
    Multilinecells = False
    OnClickCell = lb_ListClickCell
    OnCanEditCell = lb_ListCanEditCell
    OnCheckBoxClick = lb_ListCheckBoxClick
    DragDropSettings.OleAcceptFiles = True
    DragDropSettings.OleAcceptText = True
    SortSettings.AutoColumnMerge = False
    SortSettings.Column = 0
    SortSettings.Show = False
    SortSettings.IndexShow = False
    SortSettings.IndexColor = clYellow
    SortSettings.Full = True
    SortSettings.SingleColumn = False
    SortSettings.IgnoreBlanks = False
    SortSettings.BlankPos = blFirst
    SortSettings.AutoFormat = True
    SortSettings.Direction = sdAscending
    SortSettings.InitSortDirection = sdAscending
    SortSettings.FixedCols = False
    SortSettings.NormalCellsOnly = False
    SortSettings.Row = 0
    SortSettings.UndoSort = False
    FloatingFooter.Color = clBtnFace
    FloatingFooter.Column = 0
    FloatingFooter.FooterStyle = fsFixedLastRow
    FloatingFooter.Visible = False
    ControlLook.Color = clBlack
    ControlLook.CheckSize = 15
    ControlLook.RadioSize = 10
    ControlLook.ControlStyle = csWinXP
    ControlLook.DropDownAlwaysVisible = False
    ControlLook.FlatButton = False
    ControlLook.ProgressMarginX = 2
    ControlLook.ProgressMarginY = 2
    ControlLook.ProgressXP = False
    EnableBlink = False
    EnableHTML = True
    EnableWheel = True
    Flat = False
    Look = glXP
    HintColor = clInfoBk
    SelectionColor = 15387318
    SelectionTextColor = clBlack
    SelectionRectangle = False
    SelectionResizer = False
    SelectionRTFKeep = False
    HintShowCells = False
    HintShowLargeText = False
    HintShowSizing = False
    PrintSettings.FooterSize = 0
    PrintSettings.HeaderSize = 0
    PrintSettings.Time = ppNone
    PrintSettings.Date = ppNone
    PrintSettings.DateFormat = 'dd/mm/yyyy'
    PrintSettings.PageNr = ppNone
    PrintSettings.Title = ppNone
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
    PrintSettings.Borders = pbSingle
    PrintSettings.BorderStyle = psSolid
    PrintSettings.Centered = True
    PrintSettings.RepeatFixedRows = False
    PrintSettings.RepeatFixedCols = False
    PrintSettings.LeftSize = 0
    PrintSettings.RightSize = 0
    PrintSettings.ColumnSpacing = 0
    PrintSettings.RowSpacing = 0
    PrintSettings.TitleSpacing = 0
    PrintSettings.Orientation = poPortrait
    PrintSettings.PageNumberOffset = 0
    PrintSettings.MaxPagesOffset = 0
    PrintSettings.FixedWidth = 0
    PrintSettings.FixedHeight = 0
    PrintSettings.UseFixedHeight = False
    PrintSettings.UseFixedWidth = False
    PrintSettings.FitToPage = fpNever
    PrintSettings.PageNumSep = '/'
    PrintSettings.NoAutoSize = False
    PrintSettings.NoAutoSizeRow = False
    PrintSettings.PrintGraphics = False
    PrintSettings.UseDisplayFont = True
    HTMLSettings.Width = 100
    HTMLSettings.XHTML = False
    Navigation.AdvanceDirection = adLeftRight
    Navigation.InsertPosition = pInsertBefore
    Navigation.HomeEndKey = heFirstLastColumn
    Navigation.TabToNextAtEnd = False
    Navigation.TabAdvanceDirection = adLeftRight
    ColumnSize.Location = clRegistry
    CellNode.Color = clSilver
    CellNode.ExpandOne = False
    CellNode.NodeColor = clBlack
    CellNode.NodeIndent = 12
    CellNode.ShowTree = True
    MaxEditLength = 0
    Grouping.HeaderColor = clNone
    Grouping.HeaderColorTo = clNone
    Grouping.HeaderTextColor = clNone
    Grouping.MergeHeader = False
    Grouping.MergeSummary = False
    Grouping.Summary = False
    Grouping.SummaryColor = clNone
    Grouping.SummaryColorTo = clNone
    Grouping.SummaryTextColor = clNone
    IntelliPan = ipVertical
    URLColor = clBlue
    URLShow = False
    URLFull = False
    URLEdit = False
    ScrollType = ssNormal
    ScrollColor = clNone
    ScrollWidth = 16
    ScrollSynch = False
    ScrollProportional = False
    ScrollHints = shNone
    OemConvert = False
    FixedFooters = 0
    FixedRightCols = 0
    FixedColWidth = 15
    FixedRowHeight = 21
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FixedAsButtons = False
    FloatFormat = '%.2f'
    IntegralHeight = False
    WordWrap = True
    Lookup = False
    LookupCaseSensitive = False
    LookupHistory = False
    BackGround.Top = 0
    BackGround.Left = 0
    BackGround.Display = bdTile
    BackGround.Cells = bcNormal
    Filter = <>
    ColWidths = (
      15
      64
      64
      64
      64
      64
      64)
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 238
    Top = 186
  end
  object pm_Delete: TPopupMenu
    OnPopup = pm_DeletePopup
    Left = 79
    Top = 245
    object mi_ListDel: TMenuItem
      Caption = #49325#51228
      Enabled = False
      OnClick = mi_ListDelClick
    end
    object mi_ListAllDel: TMenuItem
      Caption = #51204#52404#49325#51228
      Enabled = False
      OnClick = mi_ListAllDelClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Caption = #51025#44553#49892
      OnClick = N3Click
    end
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 462
    Top = 110
  end
  object pm_1: TPopupMenu
    OnPopup = pm_1Popup
    Left = 190
    Top = 245
    object N1: TMenuItem
      Caption = #51025#44553#49892
      OnClick = N1Click
    end
    object N4: TMenuItem
      Caption = #49325#51228
      OnClick = N4Click
    end
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 65
    Top = 181
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 200
    Top = 185
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1Lu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Size = 50
      Lookup = True
    end
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT  ID,  NM, JOBTYPE_CD,   POSRK_CD,  DEPT_CD, '
      '             PWD, INSA_CLS, RET_DTE  FROM GAINSAMT')
    Left = 24
    Top = 177
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSetnmLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSetnmRET_DTE: TStringField
      FieldName = 'RET_DTE'
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet2BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT A.*, B.NM NM FROM GADANGPT A, GAINSAMT B'
      'WHERE '#9'A.ID = B.ID')
    Left = 387
    Top = 107
    object CDSet2ONWTCH_DTE: TStringField
      FieldName = 'ONWTCH_DTE'
    end
    object CDSet2ID: TStringField
      FieldName = 'ID'
    end
    object CDSet2NM: TStringField
      FieldName = 'NM'
    end
    object CDSet2ONWTCH_CD: TStringField
      FieldName = 'ONWTCH_CD'
    end
    object CDSet2HOLI_YN: TStringField
      FieldName = 'HOLI_YN'
    end
    object CDSet2EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
    end
    object CDSet2EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet2ONWTCH_PLC: TStringField
      FieldName = 'ONWTCH_PLC'
    end
    object CDSet2ONWTCH_FLAG: TStringField
      FieldName = 'ONWTCH_FLAG'
    end
    object CDSet2JOB_GB: TStringField
      FieldName = 'JOB_GB'
      Size = 1
    end
    object CDSet2SEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
  object UpdateQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 287
    Top = 280
  end
end
