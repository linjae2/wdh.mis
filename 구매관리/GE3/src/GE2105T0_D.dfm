object GE2105S0_D: TGE2105S0_D
  Left = 356
  Top = 217
  Width = 618
  Height = 308
  Caption = #47932#54408#53076#46300' '#49440#53469
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 610
    Height = 281
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 9
      Top = 50
      Width = 592
      Height = 167
      Align = alClient
      BorderStyle = bsNone
      DataSource = GE2105S0.DS_MtrQry
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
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
          Alignment = taCenter
          Expanded = False
          FieldName = 'ASSET_CLS'
          Title.Alignment = taCenter
          Title.Caption = #51088#49328
          Width = 28
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Width = 88
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'MTR_SUBCD'
          Title.Alignment = taCenter
          Title.Caption = 'SUB'
          Width = 26
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MTR_NM_KOR'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 140
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 91
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'UNT'
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 35
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#44284#47785
          Width = 57
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LST_PRC'
          Title.Alignment = taCenter
          Title.Caption = #45800#44032
          Width = 84
          Visible = True
        end>
    end
    object pl_msg: TPanel
      Left = 9
      Top = 9
      Width = 592
      Height = 41
      Align = alTop
      BorderWidth = 8
      TabOrder = 1
      object lbl_msg: TLabel
        Left = 9
        Top = 9
        Width = 574
        Height = 23
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4227072
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object Panel2: TPanel
      Left = 9
      Top = 217
      Width = 592
      Height = 55
      Align = alBottom
      BorderWidth = 8
      TabOrder = 2
      object Label1: TLabel
        Left = 9
        Top = 9
        Width = 208
        Height = 37
        Align = alLeft
        Caption = #54788#51116#51089#50629#51012' '#52712#49548#54616#44256' '#51088#49328#44396#48516#51012' '#48320#44221#54980' '#45796#49884' '#51089#50629#54616#49884#44192#49845#45768#44620'?'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        WordWrap = True
      end
      object BitBtn1: TBitBtn
        Left = 292
        Top = 10
        Width = 137
        Height = 39
        Caption = #50696
        TabOrder = 0
        OnClick = BitBtn1Click
      end
      object BitBtn2: TBitBtn
        Left = 437
        Top = 9
        Width = 127
        Height = 40
        Caption = #50500#45768#50724
        TabOrder = 1
        OnClick = BitBtn2Click
      end
    end
  end
end
