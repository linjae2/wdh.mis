object GA9100S: TGA9100S
  Left = 5
  Top = 82
  Width = 1017
  Height = 708
  Caption = 'GA9100S '#45817#51649#51088#44288#47532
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 307
    Top = 41
    Width = 702
    Height = 640
    Align = alRight
    BevelOuter = bvNone
    Caption = 'Panel3'
    TabOrder = 0
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 702
      Height = 37
      Align = alTop
      Caption = 'Panel4'
      TabOrder = 6
      object Bevel3: TBevel
        Left = 434
        Top = 6
        Width = 86
        Height = 26
        Shape = bsFrame
      end
      object Bevel1: TBevel
        Left = 6
        Top = 5
        Width = 76
        Height = 26
        Shape = bsFrame
      end
      object Label10: TLabel
        Left = 448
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
        Left = 593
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
        Left = 668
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
        Width = 73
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
        Left = 161
        Top = 6
        Width = 73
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
        Left = 17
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
        Left = 234
        Top = 6
        Width = 73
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
      object se_Year: TSpinEdit
        Left = 526
        Top = 7
        Width = 62
        Height = 26
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        MaxValue = 3000
        MinValue = 1900
        ParentFont = False
        TabOrder = 1
        Value = 1999
        OnChange = se_YearChange
        OnExit = se_YearExit
        OnKeyPress = se_YearKeyPress
      end
      object se_Month: TSpinEdit
        Left = 622
        Top = 7
        Width = 43
        Height = 26
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        MaxLength = 2
        MaxValue = 12
        MinValue = 1
        ParentFont = False
        TabOrder = 2
        Value = 12
        OnChange = se_MonthChange
        OnExit = se_MonthExit
        OnKeyPress = se_MonthKeyPress
      end
      object rg_Holi: TRadioGroup
        Left = 317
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
      Top = 448
      Width = 702
      Height = 98
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel5'
      TabOrder = 4
      object ListBox29: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
    object Panel6: TPanel
      Left = 0
      Top = 350
      Width = 702
      Height = 98
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel6'
      TabOrder = 3
      object ListBox22: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
      Top = 252
      Width = 702
      Height = 98
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel7'
      TabOrder = 2
      object ListBox15: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
      Top = 154
      Width = 702
      Height = 98
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel8'
      TabOrder = 1
      object ListBox8: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
      Width = 702
      Height = 98
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel9'
      TabOrder = 0
      object ListBox2: TListBox
        Left = 100
        Top = 0
        Width = 100
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
    object Panel11: TPanel
      Left = 0
      Top = 546
      Width = 702
      Height = 98
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel11'
      TabOrder = 5
      object ListBox36: TListBox
        Left = 0
        Top = 0
        Width = 100
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
        Height = 98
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
      Top = 644
      Width = 702
      Height = 3
      Align = alClient
      BevelOuter = bvNone
      Caption = 'Panel10'
      Color = clBlack
      TabOrder = 7
    end
    object Panel13: TPanel
      Left = 0
      Top = 37
      Width = 702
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
        Left = 600
        Top = 1
        Width = 99
        Height = 17
        Align = alLeft
        Shape = bsFrame
        Style = bsRaised
      end
      object Label5: TLabel
        Left = 45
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
        Left = 146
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
        Width = 99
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
        Left = 244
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
        Left = 446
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
        Left = 642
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
      Left = 29
      Top = 340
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
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 307
    Height = 640
    Align = alClient
    Caption = 'Panel2'
    TabOrder = 1
    object Panel12: TPanel
      Left = 1
      Top = 1
      Width = 305
      Height = 37
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel12'
      TabOrder = 0
      object Bevel2: TBevel
        Left = 9
        Top = 5
        Width = 76
        Height = 26
        Shape = bsFrame
      end
      object Label4: TLabel
        Left = 26
        Top = 12
        Width = 46
        Height = 13
        Caption = #48512'  '#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object cbb_Part: TComboBox
        Left = 94
        Top = 8
        Width = 200
        Height = 21
        Enabled = False
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 0
        OnClick = cbb_PartClick
        OnKeyPress = cbb_PartKeyPress
      end
    end
    object lb_List: TListBox
      Left = 1
      Top = 56
      Width = 305
      Height = 583
      Align = alClient
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 1
    end
    object HeaderControl1: THeaderControl
      Left = 1
      Top = 38
      Width = 305
      Height = 18
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      Sections = <
        item
          AllowClick = False
          ImageIndex = -1
          Text = #44060#51064#48264#54840
          Width = 100
        end
        item
          ImageIndex = -1
          Text = #49457#47749
          Width = 207
        end>
      ParentFont = False
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1009
    Height = 41
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object bbt_close: TBitBtn
      Left = 441
      Top = 7
      Width = 100
      Height = 27
      Caption = #51333#47308'(&X)'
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
      Left = 120
      Top = 7
      Width = 100
      Height = 27
      Caption = #51200#51109'(&S)'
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
      Left = 329
      Top = 7
      Width = 100
      Height = 27
      Caption = #51064#49604'(&P)'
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
      Top = 7
      Width = 100
      Height = 27
      Caption = #51312#54924'(&F)'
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
      Left = 229
      Top = 7
      Width = 100
      Height = 27
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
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
  object pl_Wait: TPanel
    Left = 431
    Top = 254
    Width = 196
    Height = 42
    BevelInner = bvLowered
    BevelWidth = 2
    Caption = 'pl_Wait'
    Color = 8421631
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
    object Label6: TLabel
      Left = 18
      Top = 14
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
  end
  object lbx_Count: TListBox
    Left = 332
    Top = 212
    Width = 121
    Height = 97
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 4
    Visible = False
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP1'
    Left = 62
    Top = 128
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 102
    Top = 130
  end
  object pm_Delete: TPopupMenu
    Left = 151
    Top = 133
    object mi_ListDel: TMenuItem
      Caption = #49325#51228
      Enabled = False
      OnClick = mi_ListDelClick
    end
  end
  object CDSet2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP2'
    Left = 382
    Top = 110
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
  end
  object DataSource1: TDataSource
    DataSet = CDSet2
    Left = 422
    Top = 110
  end
end
