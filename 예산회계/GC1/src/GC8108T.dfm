object GC8108S: TGC8108S
  Left = 295
  Top = 225
  Width = 482
  Height = 404
  ActiveControl = ed_keyword
  Caption = #44553#50668' '#44228#51340' '#51312#54924
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poOwnerFormCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 474
    Height = 377
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object ed_keyword: TEdit
      Left = 141
      Top = 80
      Width = 189
      Height = 18
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = ed_keywordKeyDown
    end
    object rb_opt: TRadioGroup
      Left = 19
      Top = 14
      Width = 108
      Height = 95
      Caption = ' '#51312#54924#51312#44148' '
      ItemIndex = 1
      Items.Strings = (
        #49324#48264
        #51060#47492
        #51452#48124#46321#47197#48264#54840)
      TabOrder = 1
      OnClick = rb_optClick
    end
    object bbtn_find: TBitBtn
      Left = 351
      Top = 68
      Width = 103
      Height = 39
      Caption = #52286#44592'(&F)'
      TabOrder = 2
      OnClick = bbtn_findClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object Panel3: TPanel
      Left = 9
      Top = 117
      Width = 456
      Height = 251
      Align = alBottom
      BevelInner = bvLowered
      BorderWidth = 8
      TabOrder = 3
      object sg_PayBankInfo: TStringGrid
        Left = 10
        Top = 10
        Width = 436
        Height = 231
        Align = alClient
        BorderStyle = bsNone
        DefaultRowHeight = 18
        FixedCols = 0
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goColMoving]
        TabOrder = 0
        ColWidths = (
          56
          61
          83
          66
          141)
      end
    end
    object BitBtn1: TBitBtn
      Left = 351
      Top = 18
      Width = 103
      Height = 39
      Caption = #45803#44592'(&C)'
      TabOrder = 4
      OnClick = BitBtn1Click
      Kind = bkClose
    end
  end
end
