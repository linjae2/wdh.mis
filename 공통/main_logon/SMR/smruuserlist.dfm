object SMRFUSERLIST: TSMRFUSERLIST
  Left = 427
  Top = 135
  Width = 493
  Height = 552
  Caption = 'SMRFUSERLIST - '#49324#50857#51088' '#49440#53469
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 485
    Height = 44
    Align = alTop
    TabOrder = 0
    object EditSEARCH: TEdit
      Left = 107
      Top = 9
      Width = 132
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
      OnKeyPress = EditSEARCHKeyPress
    end
    object Panel4: TPanel
      Left = 10
      Top = 9
      Width = 96
      Height = 21
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = #49324#50857#51088#47749
      TabOrder = 1
    end
    object BitBtnSEARCH: TBitBtn
      Left = 241
      Top = 3
      Width = 80
      Height = 37
      Caption = #51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtnSEARCHClick
    end
    object BitBtnSELECT: TBitBtn
      Left = 320
      Top = 3
      Width = 80
      Height = 37
      Caption = #49440#53469
      Default = True
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ModalResult = 1
      ParentFont = False
      TabOrder = 4
    end
    object BitBtn1: TBitBtn
      Left = 399
      Top = 3
      Width = 80
      Height = 37
      Cancel = True
      Caption = #51333#47308
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ModalResult = 2
      ParentFont = False
      TabOrder = 3
    end
  end
  object UltraGridMEDDEPT: TUltraGrid
    Left = 0
    Top = 44
    Width = 154
    Height = 481
    Align = alLeft
    ColCount = 3
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 1
    OnClick = UltraGridMEDDEPTClick
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -12
    FixedFont.Name = #44404#47548
    FixedFont.Style = []
    FixedAlignment = taCenter
    Title = #48512#49436
    ColWidths = (
      133
      64
      64)
  end
  object UltraGridUSER: TUltraGrid
    Left = 154
    Top = 44
    Width = 331
    Height = 481
    Align = alClient
    ColCount = 2
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 2
    OnDblClick = UltraGridUSERDblClick
    OnSelectCell = UltraGridUSERSelectCell
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -12
    FixedFont.Name = #44404#47548
    FixedFont.Style = []
    FixedAlignment = taCenter
    Title = #49324#50857#51088'ID|'#49324#50857#51088#47749
    ColWidths = (
      112
      197)
  end
end
