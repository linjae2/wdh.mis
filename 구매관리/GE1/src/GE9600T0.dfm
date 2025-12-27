object GE9600S: TGE9600S
  Left = 219
  Top = 219
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'GE9600S'
  ClientHeight = 632
  ClientWidth = 915
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 915
    Height = 87
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object gbox_RqPrd: TGroupBox
      Left = 307
      Top = 41
      Width = 401
      Height = 41
      TabOrder = 1
      object Label4: TLabel
        Left = 34
        Top = 16
        Width = 60
        Height = 13
        Caption = #52397#44396#44592#44036
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 212
        Top = 17
        Width = 7
        Height = 13
        Caption = '~'
      end
      object DTP_F: TDateTimePicker
        Left = 109
        Top = 12
        Width = 97
        Height = 21
        Date = 36193.428685763880000000
        Time = 36193.428685763880000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object DTP_T: TDateTimePicker
        Left = 226
        Top = 12
        Width = 95
        Height = 21
        Date = 36193.428685763880000000
        Time = 36193.428685763880000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
    end
    object gbox_Rqno: TGroupBox
      Left = 307
      Top = 41
      Width = 400
      Height = 41
      TabOrder = 2
      Visible = False
      object Label7: TLabel
        Left = 10
        Top = 17
        Width = 52
        Height = 15
        Caption = #52397#44396#48264#54840
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 174
        Top = 14
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label12: TLabel
        Left = 108
        Top = 15
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 237
        Top = 15
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label14: TLabel
        Left = 305
        Top = 16
        Width = 9
        Height = 16
        Caption = '~'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object cbDMD_CLS: TComboBox
        Left = 71
        Top = 13
        Width = 35
        Height = 21
        BevelInner = bvSpace
        BevelKind = bkFlat
        Style = csDropDownList
        Ctl3D = False
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 13
        ItemIndex = 0
        ParentCtl3D = False
        TabOrder = 0
        Text = 'E'
        Items.Strings = (
          'E'
          'C')
      end
      object Edit_seq_f: TEdit
        Left = 251
        Top = 12
        Width = 49
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 1
      end
      object Edit_seq_t: TEdit
        Left = 319
        Top = 12
        Width = 49
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 2
      end
      object stc_dept: TEdit
        Left = 121
        Top = 12
        Width = 49
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 3
      end
      object stc_sys: TEdit
        Left = 190
        Top = 12
        Width = 49
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 4
      end
    end
    object RGp_work: TRadioGroup
      Left = 18
      Top = 9
      Width = 89
      Height = 66
      Caption = #49440#53469
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #44592#44036' '#48324
        #48264#54840' '#48324)
      ParentFont = False
      TabOrder = 0
      OnClick = RGp_workClick
    end
    object Bbt_Query: TBitBtn
      Left = 716
      Top = 10
      Width = 90
      Height = 27
      Caption = #51312#54924
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = Bbt_QueryClick
      Glyph.Data = {
        46050000424D4605000000000000360000002800000012000000120000000100
        20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
        A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
        C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
        FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
        65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
        FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BF
        FFFF6383A5FF182F43FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
        FFFF55BFFFFFAADFFFFF000079FF000079FF000079FF000079FF000079FF55BF
        FFFF55BFFFFF55BFFFFF45728DFF8CBFDDFF425D7AFFFFFFFF00FFFFFF006383
        A5FF55BFFFFF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFF000079FFAADFFFFF55BFFFFF8CBFDDFF8CBFDDFF8CBFDDFF182F
        43FFFFFFFF006383A5FF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000079FFAADFFFFF8CBFDDFF182F
        43FF8CBFDDFF182F43FF6383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFF182F43FF8CBFDDFF182F43FF6383A5FFAADFFFFF0099E9FF0099
        E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099
        E9FF107DB6FF547485FF43474AFF627684FF36475CFF182F43FF6383A5FFAADF
        FFFF0099E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFF266281FFA1ACB2FFFEFEFEFFFEFEFEFFDAD9D8FFAAA8A6FFABAB
        ABFF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADF
        FFFFAADFFFFF64565AFF181818FF5A5D5FFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
        FEFFFEFEFEFF595959FF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
        00FFAADFFFFFAADFFFFFAADFFFFF64565AFF535353FFFEFEFEFFFEFEFEFFA7A7
        A7FFFEFEFEFFFEFEFEFFFEFEFEFF717171FF6383A5FFAADFFFFFAADFFFFFAADF
        FFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF848484FFFEFE
        FEFFFEFEFEFF4C4C4CFFFEFEFEFFFEFEFEFFFEFEFEFF565656FFFFFFFF006383
        A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFF7A7A7AFFFEFEFEFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFF5656
        56FFFFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFF7A7A7AFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
        FEFFFCFCFCFF565656FFFFFFFF00FFFFFF00000000FFAADFFFFFAADFFFFF0000
        00FFAADFFFFFAADFFFFFAADFFFFF000000FF535353FFFEFEFEFFFEFEFEFF6666
        66FFF4F4F4FF6C6C6CFFFEFEFEFF565656FFFFFFFF00FFFFFF00FFFFFF000000
        00FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF5353
        53FFFEFEFEFF565656FFF9F9F9FF808080FFFEFEFEFF808080FFFFFFFF00FFFF
        FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFF55BFFFFF535353FFFEFEFEFF404040FFF9F9F9FF808080FF404040FFFFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
        A5FF6383A5FF6383A5FF6383A5FF6383A5FF535353FFF1F1F1FF404040FFFFFF
        FF00FFFFFF00FFFFFF00}
    end
    object GroupBox1: TGroupBox
      Left = 188
      Top = 9
      Width = 111
      Height = 66
      Caption = #51064#49688#54788#54889' '#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      object CheckBox1: TCheckBox
        Left = 13
        Top = 20
        Width = 91
        Height = 17
        Caption = #48520#52636' '#45236#50669
        Checked = True
        State = cbChecked
        TabOrder = 0
      end
      object CheckBox2: TCheckBox
        Left = 13
        Top = 40
        Width = 89
        Height = 17
        Caption = #48120#48520#52636' '#45236#50669
        Checked = True
        State = cbChecked
        TabOrder = 1
      end
    end
    object GroupBox2: TGroupBox
      Left = 307
      Top = 2
      Width = 400
      Height = 41
      TabOrder = 5
      object Label1: TLabel
        Left = 12
        Top = 17
        Width = 52
        Height = 15
        Caption = #52397#44396#48512#49436
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object spb1: TSpeedButton
        Left = 142
        Top = 14
        Width = 21
        Height = 20
        Hint = #48512#49436#51312#54924
        Flat = True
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
        ParentShowHint = False
        ShowHint = True
        OnClick = spb1Click
      end
      object lb_count: TLabel
        Left = 364
        Top = 17
        Width = 26
        Height = 15
        Alignment = taRightJustify
        Caption = #44148#49688
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object combx_Dept: TComboBox
        Left = 71
        Top = 13
        Width = 69
        Height = 21
        Style = csSimple
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        MaxLength = 5
        TabOrder = 0
        OnChange = combx_DeptChange
        OnExit = combx_DeptExit
        OnKeyDown = combx_DeptKeyDown
        OnKeyPress = combx_DeptKeyPress
      end
      object Combx_Deptnm: TComboBox
        Left = 167
        Top = 12
        Width = 161
        Height = 21
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        OnClick = Combx_DeptnmClick
      end
      object ed1: TEdit
        Left = 202
        Top = 12
        Width = 49
        Height = 21
        Color = 13041663
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
        Visible = False
      end
    end
    object Bbt_save: TBitBtn
      Left = 716
      Top = 38
      Width = 90
      Height = 27
      Caption = #51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = Bbt_saveClick
      Glyph.Data = {
        46050000424D4605000000000000360000002800000012000000120000000100
        20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
        A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
        C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF000079FF000079FF0000
        79FF000079FF000079FF000079FF55BFFFFF6383A5FF6383A5FF605B65FF605B
        65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF000079FF99A4
        C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF000079FF55BFFFFF55BF
        FFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF0000
        79FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4
        C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383
        A5FF000079FF99A4C5FFFEFEFEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFE
        FEFFFEFEFEFF99A4C5FF99A4C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFF
        FF00FFFFFF006383A5FF000079FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFFFEFE
        FEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFF000079FF55BFFFFF55BF
        FFFF6383A5FFFFFFFF006383A5FF55BFFFFF000079FF000079FF000079FF0000
        79FF000079FF000079FF000079FF000079FF000079FF99A4C5FFFEFEFEFFFEFE
        FEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFF000079FFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
        79FF000079FFFEFEFEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFF000079FF000079FF55BFFFFF55BFFFFF6383
        A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF99CCFFFFAADFFFFFAADF
        FFFF99CCFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099
        E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
        00FF99CCFFFFAADFFFFF000000FF000000FFAADFFFFFAADFFFFFAADFFFFF0099
        E9FF0099E9FF0099E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFF0000
        00FF000000FF605B65FFAADFFFFFAADFFFFFAADFFFFF605B65FF000000FF0000
        00FF000000FFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
        A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
        FF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
        FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF000000FFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF55BF
        FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E5D
        79FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF0000
        00FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
        A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00}
    end
    object GroupBox3: TGroupBox
      Left = 110
      Top = 9
      Width = 75
      Height = 66
      Caption = #51064#49688#50668#48512
      TabOrder = 7
      object rb_1: TCheckBox
        Left = 9
        Top = 17
        Width = 59
        Height = 17
        Caption = #49849'   '#51064
        Checked = True
        State = cbChecked
        TabOrder = 0
      end
      object rb_2: TCheckBox
        Left = 9
        Top = 42
        Width = 59
        Height = 17
        Caption = #48120#49849#51064
        Checked = True
        State = cbChecked
        TabOrder = 1
      end
    end
    object btn_excel: TBitBtn
      Left = 806
      Top = 10
      Width = 90
      Height = 27
      Caption = 'excel'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = btn_excelClick
      Glyph.Data = {
        46050000424D4605000000000000360000002800000012000000120000000100
        20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
        A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
        C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
        FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
        65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
        FFFF003C7CFF000079FF000079FF000079FF000079FF55BFFFFF55BFFFFF55BF
        FFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
        FFFF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADFFFFF003C7CFF0000
        79FF55BFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383
        A5FF55BFFFFF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFF003C7CFF000079FF55BFFFFF55BFFFFF55BFFFFF6383A5FFFFFF
        FF00FFFFFF006383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
        FFFF6383A5FFFFFFFF006383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFF6456
        5AFF64565AFF64565AFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADF
        FFFF64565AFFFEFEFEFF000000FF000000FF64565AFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099E9FF55BFFFFF6383
        A5FF6383A5FFAADFFFFF64565AFFFEFEFEFF000000FF000000FF64565AFFAADF
        FFFFAADFFFFF000000FFAADFFFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099
        E9FF55BFFFFF6383A5FF6383A5FFAADFFFFF64565AFFFEFEFEFF64565AFF0000
        00FF64565AFFAADFFFFFAADFFFFFAADFFFFF000000FF000000FF000000FFAADF
        FFFFAADFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFF64565AFFFEFE
        FEFFFEFEFEFFFEFEFEFF64565AFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
        A5FFAADFFFFF64565AFF64565AFF64565AFFAADFFFFFAADFFFFFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
        FF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFF000000FFAADFFFFFAADF
        FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
        FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FFAADFFFFF000000FF6F62
        68FFAADFFFFFAADFFFFF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BF
        FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006F62
        68FF6F6268FFAADFFFFFAADFFFFFAADFFFFF6F6268FF000000FF000000FF0000
        00FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFF6F62
        68FF6F6268FF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
        A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00}
    end
    object btn_close: TBitBtn
      Left = 806
      Top = 38
      Width = 90
      Height = 27
      Caption = #51333#47308
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnClick = btn_closeClick
      Glyph.Data = {
        46050000424D4605000000000000360000002800000012000000120000000100
        20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00006699FF006699FF006699FF0066
        99FF006699FF006699FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
        C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00006699FF006699FF000079FF0000
        79FF000079FF000079FF000079FF000079FF006699FF006699FF605B65FF605B
        65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF00006699FFAADFFFFFAADF
        FFFF000079FF8089E3FF8089E3FF8089E3FF8089E3FF000079FFAADFFFFFAADF
        FFFF006699FF928789FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF00006699FFAADF
        FFFFAADFFFFFAADFFFFF000079FF8089E3FF8089E3FF8089E3FF8089E3FF0000
        79FFAADFFFFFAADFFFFFAADFFFFF006699FFFFFFFF00FFFFFF00FFFFFF000066
        99FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000079FF000079FF0000
        79FF000079FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF006699FFFFFF
        FF00FFFFFF00006699FF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8
        FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF97C7
        FDFF006699FFFFFFFF00006699FF95C1FBFF95C1FBFF605B65FF605B65FF605B
        65FF95C1FBFF95C1FBFF95C1FBFF95C1FBFF95C1FBFF95C1FBFF605B65FF605B
        65FF605B65FF95C1FBFF95C1FBFF006699FF006699FF92B9F8FF605B65FFFEFE
        FEFFFEFEFEFFFEFEFEFF605B65FF92B9F8FF92B9F8FF92B9F8FF92B9F8FF605B
        65FFFEFEFEFFFEFEFEFFFEFEFEFF605B65FF92B9F8FF006699FF006699FF605B
        65FFFEFEFEFFFEFEFEFFABA4A7FFFEFEFEFFFEFEFEFF605B65FF8EB1F4FF8EB1
        F4FF605B65FFFEFEFEFFFEFEFEFFABA4A7FFFEFEFEFFFEFEFEFF605B65FF0066
        99FF006699FF605B65FFFEFEFEFFABA4A7FF000000FFABA4A7FFFEFEFEFF605B
        65FF8BA8F0FF8BA8F0FF605B65FFFEFEFEFFABA4A7FF000000FFABA4A7FFFEFE
        FEFF605B65FF006699FF006699FF605B65FFFEFEFEFFFEFEFEFFABA4A7FFFEFE
        FEFFFEFEFEFF605B65FF889FEDFF889FEDFF605B65FFFEFEFEFFFEFEFEFFABA4
        A7FFFEFEFEFFFEFEFEFF605B65FF006699FF006699FF8597E8FF605B65FFFEFE
        FEFFFEFEFEFFFEFEFEFF605B65FF828FE5FF828FE5FF828FE5FF828FE5FF605B
        65FFFEFEFEFFFEFEFEFF7B4200FF7B4200FF7B4200FF006699FFFFFFFF000066
        99FF828FE6FF605B65FF605B65FF605B65FF828FE5FF828FE5FF828FE5FF828F
        E5FF828FE5FF828FE5FF605B65FF7B4200FFF6B72BFFFBD191FFF3F2F2FF7B42
        00FFFFFFFF00006699FF7F89E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089
        E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF7B4200FFFBD191FFF3F2
        F2FFFBD191FF7B4200FFFFFFFF00FFFFFF00006699FF8089E3FF8089E3FF8089
        E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF7B42
        00FFF6B72BFFFBD191FFF6B72BFF7B4200FFFFFFFF00FFFFFF00000000FF0066
        99FF7E84E1FF7E84E1FF000000FF7E84E1FF7E84E1FF7E84E1FF7E84E1FF0000
        00FF7E84E1FF7E84E1FF7B4200FFF6B72BFF7B4200FFFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00000000FF000000FF000000FF8089E3FF7E84E1FF7E84E1FF7E84
        E1FF7E84E1FF7E84E1FF000000FF000000FF000000FF7B4200FFFFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00006699FF0066
        99FF006699FF006699FF006699FF006699FFFFFFFF00FFFFFF00FFFFFF007B42
        00FFFFFFFF00FFFFFF00}
    end
  end
  object PageControl2: TPageControl
    Left = 0
    Top = 87
    Width = 915
    Height = 545
    ActivePage = TabSheet1
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnChange = PageControl2Change
    object TabSheet1: TTabSheet
      Caption = #52397#44396#51613' '#51064#49688#50668#48512
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      object Panel36: TPanel
        Left = 0
        Top = 0
        Width = 907
        Height = 234
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object StringGrid1: TAdvColumnGrid
          Left = 0
          Top = 0
          Width = 907
          Height = 234
          Cursor = crDefault
          Align = alClient
          ColCount = 12
          DefaultRowHeight = 21
          FixedColor = 15132390
          FixedCols = 0
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          OnDblClick = StringGrid1DblClick
          OnGetCellColor = StringGrid1GetCellColor
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            ''
            #52397#44396#51068#51088
            #52397#44396#48512#49436
            #52397#44396#48264#54840
            #47932#54408#44148#49688
            'DMD_CLS'
            'DEPT_CD'
            'YR'
            'SEQ'
            'RECE_DEPT_CD'
            #52397#44396#51613' '#51064#49688#50668#48512
            'GW_STEP')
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
          FilterDropDown.Height = 200
          FilterDropDown.Width = 200
          FilterDropDownClear = '(All)'
          FixedColWidth = 50
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -11
          FixedFont.Name = 'Tahoma'
          FixedFont.Style = [fsBold]
          FloatFormat = '%.2f'
          Look = glSoft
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
          SelectionColor = 12937281
          SelectionTextColor = clWhite
          SortSettings.AutoColumnMerge = True
          SortSettings.Show = True
          Version = '3.1.2.2'
          Columns = <
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edDataCheckBox
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = DEFAULT_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -11
              PrintFont.Name = 'Tahoma'
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 50
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              ComboItems.Strings = (
                'Y'
                'N')
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #52397#44396#51068#51088
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -11
              PrintFont.Name = 'Tahoma'
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 100
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #52397#44396#48512#49436
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = DEFAULT_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -11
              PrintFont.Name = 'Tahoma'
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 148
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #52397#44396#48264#54840
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 277
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #47932#54408#44148#49688
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 134
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'DMD_CLS'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'DEPT_CD'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'YR'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'SEQ'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'RECE_DEPT_CD'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clCaptionText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #52397#44396#51613' '#51064#49688#50668#48512
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 118
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taLeftJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'GW_STEP'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end>
          ColWidths = (
            50
            100
            148
            277
            134
            0
            0
            0
            0
            0
            118
            0)
          object BtAll: TButton
            Left = -1
            Top = -1
            Width = 50
            Height = 21
            Caption = #49440#53469
            Font.Charset = ANSI_CHARSET
            Font.Color = clCream
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnClick = BtAllClick
          end
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 234
        Width = 907
        Height = 284
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object StringGrid11: TAdvColumnGrid
          Left = 0
          Top = 0
          Width = 907
          Height = 284
          Cursor = crDefault
          Align = alClient
          ColCount = 13
          DefaultRowHeight = 21
          FixedColor = 15132390
          FixedCols = 0
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #47932#54408#48264#54840
            'SUBCD'
            #47932#54408#47749
            #44508#44201
            #45800#50948
            #52397#44396#47049
            #48520#52636#47049
            'USER_REQ'
            'DMD_CLS'
            'DEPT_CD'
            'ASSET_CLS'
            'YR'
            'SEQ')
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
          FilterDropDown.Height = 200
          FilterDropDown.Width = 200
          FilterDropDownClear = '(All)'
          FixedColWidth = 131
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -11
          FixedFont.Name = 'Tahoma'
          FixedFont.Style = [fsBold]
          FloatFormat = '%.2f'
          Look = glSoft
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
          SelectionColor = 12937281
          SelectionTextColor = clWhite
          SortSettings.AutoColumnMerge = True
          SortSettings.Show = True
          Version = '3.1.2.2'
          Columns = <
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              ComboItems.Strings = (
                'Y'
                'N')
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #47932#54408#48264#54840
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -11
              PrintFont.Name = 'Tahoma'
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 131
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'SUBCD'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = DEFAULT_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -11
              PrintFont.Name = 'Tahoma'
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 59
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #47932#54408#47749
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 280
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44508#44201
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 77
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #45800#50948
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 70
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #52397#44396#47049
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 106
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #48520#52636#47049
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 126
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'USER_REQ'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'DMD_CLS'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clCaptionText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taCenter
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'DEPT_CD'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clCaptionText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taLeftJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'ASSET_CLS'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clCaptionText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taLeftJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'YR'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clCaptionText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taLeftJustify
              Borders = []
              BorderPen.Color = clSilver
              CheckFalse = 'N'
              CheckTrue = 'Y'
              Color = clWindow
              ColumnPopupType = cpFixedCellsRClick
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'SEQ'
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end>
          ColWidths = (
            131
            59
            280
            77
            70
            106
            126
            0
            0
            0
            0
            0
            0)
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #52397#44396#47932#54408' '#51064#49688#54788#54889
      ImageIndex = 2
      object StringGrid2: TAdvColumnGrid
        Left = 0
        Top = 0
        Width = 907
        Height = 518
        Cursor = crDefault
        Align = alClient
        ColCount = 11
        DefaultRowHeight = 21
        FixedColor = 15132390
        FixedCols = 0
        RowCount = 2
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
        OnGetCellColor = StringGrid2GetCellColor
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #52397#44396#51068#51088
          #52397#44396#48512#49436
          #52397#44396#48264#54840
          #47932#54408#53076#46300
          #47932#54408#47749
          #44508#44201
          #45800#50948
          #52397#44396#47049
          #51064#49688#47049
          'USER_REQ'
          'DMD_YN')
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
        FilterDropDown.Height = 200
        FilterDropDown.Width = 200
        FilterDropDownClear = '(All)'
        FixedColWidth = 72
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
        Look = glSoft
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
        SelectionColor = 12937281
        SelectionTextColor = clWhite
        SortSettings.AutoColumnMerge = True
        SortSettings.Show = True
        Version = '3.1.2.2'
        Columns = <
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            ComboItems.Strings = (
              'Y'
              'N')
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #52397#44396#51068#51088
            HeaderAlignment = taLeftJustify
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 72
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #52397#44396#48512#49436
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = DEFAULT_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -11
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = True
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 134
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #52397#44396#48264#54840
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = True
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 122
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #47932#54408#53076#46300
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = True
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 85
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #47932#54408#47749
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = True
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 234
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #44508#44201
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = True
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 50
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #45800#50948
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = True
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 48
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #52397#44396#47049
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = True
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 74
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = #51064#49688#47049
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clCaptionText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 80
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taCenter
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = 'USER_REQ'
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clCaptionText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 0
          end
          item
            AutoMinSize = 0
            AutoMaxSize = 0
            Alignment = taLeftJustify
            Borders = []
            BorderPen.Color = clSilver
            CheckFalse = 'N'
            CheckTrue = 'Y'
            Color = clWindow
            ColumnPopupType = cpFixedCellsRClick
            DropDownCount = 8
            EditLength = 0
            Editor = edNormal
            FilterCaseSensitive = False
            Fixed = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            Header = 'DMD_YN'
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Arial'
            HeaderFont.Style = [fsBold]
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clCaptionText
            PrintFont.Height = -13
            PrintFont.Name = #44404#47548#52404
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 0
          end>
        ColWidths = (
          72
          134
          122
          85
          234
          50
          48
          74
          80
          0
          0)
      end
    end
  end
  object CDSet_Cd: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <>
    Left = 80
    Top = 224
  end
  object CDSet_Prd: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '               SELECT   A.DMD_CLS           DMD_CLS,'
      '                        A.DEPT_CD           DEPT_CD,'
      '                        A.ASSET_CLS         ASSET_CLS,'
      '                        A.YR                YR,'
      '                        A.SEQ               SEQ,'
      '                        A.MTR_CD            MTR_CD,'
      '                        A.MTR_SUBCD         MTR_SUBCD,'
      '                        B.MTR_NM_KOR        MTR_NM_KOR,'
      '                        B.SZ                SZ,'
      '                        B.UNT               UNT,'
      '                       A.DMD_QTY           DMD_QTY,'
      '                        A.TOUT_ACCU_QTY     TOUT_ACCU_QTY,'
      '                        A.USER_REQ      USER_REQ'
      '                 FROM GEREQDET A, GEMTCDIT B'
      '                WHERE A.ASSET_CLS    = B.ASSET_CLS'
      '                  AND A.MTR_CD       = B.MTR_CD'
      '                  AND A.MTR_SUBCD    = B.MTR_SUBCD'
      '                  AND A.DMD_CLS      = '#39'E'#39
      '                  AND A.DEPT_CD      = '#39'14AA'#39
      '                  AND A.YR           = '#39'2005'#39
      '                  AND A.SEQ          > 1')
    Left = 112
    Top = 224
    object CDSet_PrdDMD_CLS: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'DMD_CLS'
      Size = 1
    end
    object CDSet_PrdDEPT_CD: TStringField
      DisplayLabel = #52397#44396#48512#49436
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet_PrdASSET_CLS: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_PrdYR: TStringField
      DisplayLabel = #50672#46020
      FieldName = 'YR'
      Size = 4
    end
    object CDSet_PrdSEQ: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object CDSet_PrdMTR_CD: TStringField
      DisplayLabel = #47932#54408#48264#54840
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_PrdMTR_SUBCD: TStringField
      DisplayLabel = 'SUBCD'
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_PrdMTR_NM_KOR: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_PrdSZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_PrdUNT: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet_PrdDMD_QTY: TBCDField
      DisplayLabel = #52397#44396#47049
      FieldName = 'DMD_QTY'
      Precision = 12
      Size = 2
    end
    object CDSet_PrdTOUT_ACCU_QTY: TBCDField
      DisplayLabel = #48520#52636#47049
      FieldName = 'TOUT_ACCU_QTY'
      Precision = 12
      Size = 2
    end
    object CDSet_PrdUSER_REQ: TStringField
      DisplayLabel = #49464#48512#51077#47141' '#45236#50857
      FieldName = 'USER_REQ'
      Size = 200
    end
  end
  object CDSet_Prd1: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT   A.DMD_CLS || '#39'-'#39' || A.DEPT_CD || '#39'-'#39' || A.YR || '#39'-'#39' || ' +
        'CONVERT(VARCHAR, A.SEQ)  DMD_NO,'
      '         A.DMD_CLS           DMD_CLS,'
      '         A.DEPT_CD           DEPT_CD,'
      '         A.ASSET_CLS         ASSET_CLS,'
      '         C.DMD_DTE           DMD_DTE,'
      '         A.YR                YR,'
      '         A.SEQ               SEQ,'
      '         A.MTR_CD            MTR_CD,'
      '         A.MTR_SUBCD         MTR_SUBCD,'
      '         B.MTR_NM_KOR        MTR_NM_KOR,'
      '         B.SZ                SZ,'
      '         B.UNT               UNT,'
      '         A.DMD_QTY           DMD_QTY,'
      '         A.TOUT_ACCU_QTY     TOUT_ACCU_QTY,'
      '         A.USER_REQ     USER_REQ,'
      
        '         CASE WHEN (ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0' +
        ')) = 0 THEN '#39'N'#39' ELSE '#39'Y'#39' END DMD_YN'
      '  FROM GEREQDET A, GEMTCDIT B, GEREQCMT C'
      ' WHERE A.ASSET_CLS    = B.ASSET_CLS'
      '   AND A.MTR_CD       = B.MTR_CD'
      '   AND A.MTR_SUBCD    = B.MTR_SUBCD'
      '   AND A.DMD_CLS      = C.DMD_CLS'
      '   AND A.DEPT_CD      = C.DEPT_CD'
      '   AND A.YR           = C.YR'
      '   AND A.SEQ          = C.SEQ'
      '   AND A.DMD_CLS      = '#39'E'#39
      '   AND A.DEPT_CD      = '#39'12BAB'#39
      '   AND A.YR           = '#39'2012'#39
      '   AND A.SEQ          = 119')
    Left = 144
    Top = 224
    object StringField1: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'DMD_CLS'
      Size = 1
    end
    object StringField2: TStringField
      DisplayLabel = #52397#44396#48512#49436
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object StringField3: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object StringField4: TStringField
      DisplayLabel = #50672#46020
      FieldName = 'YR'
      Size = 4
    end
    object IntegerField1: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object StringField5: TStringField
      DisplayLabel = #47932#54408#48264#54840
      FieldName = 'MTR_CD'
      Size = 7
    end
    object StringField6: TStringField
      DisplayLabel = 'SUBCD'
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object StringField7: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object StringField8: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 40
    end
    object StringField9: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
      Size = 4
    end
    object BCDField1: TBCDField
      DisplayLabel = #52397#44396#47049
      FieldName = 'DMD_QTY'
      Precision = 12
      Size = 2
    end
    object BCDField2: TBCDField
      DisplayLabel = #48520#52636#47049
      FieldName = 'TOUT_ACCU_QTY'
      Precision = 12
      Size = 2
    end
    object StringField10: TStringField
      DisplayLabel = #49464#48512#51077#47141' '#45236#50857
      FieldName = 'USER_REQ'
      Size = 200
    end
    object CDSet_PrdDMD_DTE: TStringField
      FieldName = 'DMD_DTE'
      Size = 10
    end
    object CDSet_PrdDMD_NO: TStringField
      FieldName = 'DMD_NO'
      Size = 43
    end
    object CDSet_PrdDMD_YN: TStringField
      FieldName = 'DMD_YN'
      Size = 1
    end
    object CDSet_Prd1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
  end
  object b_Query: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '               SELECT   A.DMD_CLS           DMD_CLS,'
      '                        A.DEPT_CD           DEPT_CD,'
      '                        A.ASSET_CLS         ASSET_CLS,'
      '                        A.YR                YR,'
      '                        A.SEQ               SEQ,'
      '                        A.MTR_CD            MTR_CD,'
      '                        A.MTR_SUBCD         MTR_SUBCD,'
      '                        B.MTR_NM_KOR        MTR_NM_KOR,'
      '                        B.SZ                SZ,'
      '                        B.UNT               UNT,'
      '                       A.DMD_QTY           DMD_QTY,'
      '                        A.TOUT_ACCU_QTY     TOUT_ACCU_QTY,'
      '                        A.USER_REQ      USER_REQ'
      '                 FROM GEREQDET A, GEMTCDIT B'
      '                WHERE A.ASSET_CLS    = B.ASSET_CLS'
      '                  AND A.MTR_CD       = B.MTR_CD'
      '                  AND A.MTR_SUBCD    = B.MTR_SUBCD'
      '                  AND A.DMD_CLS      = '#39'E'#39
      '                  AND A.DEPT_CD      = '#39'14AA'#39
      '                  AND A.YR           = '#39'2005'#39
      '                  AND A.SEQ          > 1')
    Left = 192
    Top = 224
    object StringField11: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'DMD_CLS'
      Size = 1
    end
    object StringField12: TStringField
      DisplayLabel = #52397#44396#48512#49436
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object StringField13: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object StringField14: TStringField
      DisplayLabel = #50672#46020
      FieldName = 'YR'
      Size = 4
    end
    object IntegerField2: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object StringField15: TStringField
      DisplayLabel = #47932#54408#48264#54840
      FieldName = 'MTR_CD'
      Size = 7
    end
    object StringField16: TStringField
      DisplayLabel = 'SUBCD'
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object StringField17: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object StringField18: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 40
    end
    object StringField19: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
      Size = 4
    end
    object BCDField3: TBCDField
      DisplayLabel = #52397#44396#47049
      FieldName = 'DMD_QTY'
      Precision = 12
      Size = 2
    end
    object BCDField4: TBCDField
      DisplayLabel = #48520#52636#47049
      FieldName = 'TOUT_ACCU_QTY'
      Precision = 12
      Size = 2
    end
    object StringField20: TStringField
      DisplayLabel = #49464#48512#51077#47141' '#45236#50857
      FieldName = 'USER_REQ'
      Size = 200
    end
  end
end
