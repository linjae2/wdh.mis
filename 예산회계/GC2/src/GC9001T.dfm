object GC9001S: TGC9001S
  Left = 318
  Top = 129
  BorderStyle = bsSingle
  Caption = 'GC9001S '#44228#51221#44284#47785#51312#54924
  ClientHeight = 522
  ClientWidth = 372
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 372
    Height = 522
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 5
      Top = 54
      Width = 362
      Height = 463
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS_Acct
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGrid1DblClick
      OnKeyDown = DBGrid1KeyDown
      Columns = <
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 61
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_NM'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#47749
          Width = 266
          Visible = True
        end>
    end
    object Panel1: TPanel
      Left = 5
      Top = 5
      Width = 362
      Height = 49
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 13
        Top = 26
        Width = 36
        Height = 12
        Alignment = taCenter
        Caption = #44160#49353#50612
        Color = clBtnFace
        ParentColor = False
      end
      object Label2: TLabel
        Left = 13
        Top = 6
        Width = 228
        Height = 12
        Caption = #44228#51221#44284#47785' '#53076#46300#46608#45716' '#47749#52845#51012' '#51077#47141#54616#49901#49884#50724'.'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 33023
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object BitBtn1: TBitBtn
        Left = 255
        Top = 7
        Width = 100
        Height = 35
        Caption = #51312#54924
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = BitBtn1Click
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
      object Edit1: TEdit
        Left = 58
        Top = 22
        Width = 158
        Height = 20
        Hint = #52286#51012' '#47928#51088#50676' '#52395#44544#51088#47484' '#51077#47141#54616#44256' Enter '#47484' '#52824#49901#49884#50836'.'
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnKeyDown = Edit1KeyDown
      end
    end
  end
  object DS_Acct: TDataSource
    DataSet = CDSet_Acct
    Left = 92
    Top = 138
  end
  object CDSet_Acct: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GCCACCTT')
    Left = 36
    Top = 140
  end
end
