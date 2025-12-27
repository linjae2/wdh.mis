object SetAvePrc: TSetAvePrc
  Left = 229
  Top = 112
  Width = 604
  Height = 663
  Caption = 'SetAvePrc - '#47932#54408#48324' '#45800#44032#49483#54021
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 596
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label13: TLabel
      Left = 10
      Top = 15
      Width = 60
      Height = 13
      Caption = #44288#47532#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Combx_MgtDept: TComboBox
      Left = 76
      Top = 11
      Width = 73
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 0
      OnClick = Combx_MgtDeptClick
      OnKeyDown = Combx_MgtDeptKeyDown
    end
    object stx_MgtDeptNm: TStaticText
      Left = 151
      Top = 11
      Width = 127
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Color = 14942207
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object Bbt_Search: TBitBtn
      Left = 296
      Top = 5
      Width = 89
      Height = 31
      Caption = ' '#51312#54924'(&F)'
      TabOrder = 2
      TabStop = False
      OnClick = Bbt_SearchClick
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
    object bbt_Save: TBitBtn
      Left = 400
      Top = 5
      Width = 89
      Height = 31
      Caption = #51200#51109'(&S)'
      TabOrder = 3
      TabStop = False
      OnClick = bbt_SaveClick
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
    object BitBtn1: TBitBtn
      Left = 496
      Top = 5
      Width = 89
      Height = 31
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      TabStop = False
      OnClick = BitBtn1Click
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 626
    Width = 596
    Height = 10
    Align = alBottom
    TabOrder = 1
  end
  object Panel3: TPanel
    Left = 145
    Top = 41
    Width = 451
    Height = 585
    Align = alClient
    Caption = 'Panel3'
    TabOrder = 2
    object Panel5: TPanel
      Left = 1
      Top = 1
      Width = 449
      Height = 38
      Align = alTop
      TabOrder = 0
      object Label2: TLabel
        Left = 10
        Top = 15
        Width = 60
        Height = 13
        Caption = #47932#54408#53076#46300
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label1: TLabel
        Left = 268
        Top = 15
        Width = 60
        Height = 13
        Caption = #44592#51456#51068#51088
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sbt_Go: TSpeedButton
        Left = 153
        Top = 10
        Width = 77
        Height = 22
        Hint = 'Go'
        Caption = #48148#47196#44032#44592
        Flat = True
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333333333333333333333333333333333333333333333FF333333333333
          3000333333FFFFF3F77733333000003000B033333777773777F733330BFBFB00
          E00033337FFF3377F7773333000FBFB0E000333377733337F7773330FBFBFBF0
          E00033F7FFFF3337F7773000000FBFB0E000377777733337F7770BFBFBFBFBF0
          E00073FFFFFFFF37F777300000000FB0E000377777777337F7773333330BFB00
          000033333373FF77777733333330003333333333333777333333333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = sbt_GoClick
      end
      object SpeedButton1: TSpeedButton
        Left = 232
        Top = 3
        Width = 32
        Height = 17
        Flat = True
        Glyph.Data = {
          DE000000424DDE0000000000000076000000280000000D0000000D0000000100
          0400000000006800000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7000777777777777700077770000077770007777066607777000777706660777
          7000777706660777700070000666000070007706666666077000777066666077
          7000777706660777700077777060777770007777770777777000777777777777
          7000}
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Left = 232
        Top = 21
        Width = 32
        Height = 16
        Flat = True
        Glyph.Data = {
          DE000000424DDE0000000000000076000000280000000D0000000D0000000100
          0400000000006800000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7000777777777777700077777707777770007777706077777000777706660777
          7000777066666077700077066666660770007000066600007000777706660777
          7000777706660777700077770666077770007777000007777000777777777777
          7000}
        OnClick = SpeedButton2Click
      end
      object ed_MtrCd: TEdit
        Left = 77
        Top = 10
        Width = 74
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnKeyDown = ed_MtrCdKeyDown
      end
      object dtp_Dte: TDateTimePicker
        Left = 338
        Top = 10
        Width = 95
        Height = 21
        Date = 36160.371228935180000000
        Time = 36160.371228935180000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 39
      Width = 449
      Height = 545
      Align = alClient
      DataSource = DS_AvePrc
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = DBGrid2ColExit
      OnKeyDown = DBGrid2KeyDown
      Columns = <
        item
          Color = clBtnFace
          Expanded = False
          FieldName = 'OCC_DTE'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48156#49373#51068#51088
          Width = 84
          Visible = True
        end
        item
          Color = clBtnFace
          Expanded = False
          FieldName = 'PRC_CLS'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#50668#48512
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'T_STCK'
          Title.Alignment = taCenter
          Title.Caption = #52509#51116#44256
          Width = 79
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'AVE_PRC'
          Title.Alignment = taCenter
          Title.Caption = #51060#46041#54217#44512#45800#44032
          Width = 92
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'T_STCK_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52509#51116#44256#44552#50529
          Width = 100
          Visible = True
        end>
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 41
    Width = 145
    Height = 585
    Align = alLeft
    Caption = 'Panel4'
    TabOrder = 3
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 143
      Height = 583
      Align = alClient
      DataSource = DS_MtrCd
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = 14286847
          Expanded = False
          FieldName = 'MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Width = 121
          Visible = True
        end>
    end
  end
  object DS_MtrCd: TDataSource
    DataSet = CDSet_MtrCd
    OnDataChange = DS_MtrCdDataChange
    Left = 94
    Top = 128
  end
  object DS_AvePrc: TDataSource
    DataSet = CDSet_AvePrc
    Left = 384
    Top = 144
  end
  object CDSet_MtrCd: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select Distinct '
      '        A.ASSET_CLS  ASSET_CLS,'
      '        A.MTR_CD     MTR_CD,   '
      '        A.MTR_SUBCD  MTR_SUBCD'
      '   from'
      '        GEMAVPRT A, GEMTCDIT B'
      '  where A.ASSET_CLS = B.ASSET_CLS'
      '   and  A.MTR_CD    = B.MTR_CD'
      '   and  A.MTR_SUBCD = B.MTR_SUBCD'
      '   and  B.MGT_DEPT  = :DEPT_CD')
    Left = 49
    Top = 129
  end
  object CDSet_AvePrc: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 337
    Top = 145
  end
end
