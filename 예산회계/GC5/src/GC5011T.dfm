object GC5011S: TGC5011S
  Left = 200
  Top = 133
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = #48512#49436#48324' '#49324#50896#51312#54924
  ClientHeight = 455
  ClientWidth = 720
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label1: TLabel
    Left = 24
    Top = 424
    Width = 282
    Height = 12
    Caption = #49324#50896#47484' '#49440#53469#54980' '#45908#48660#53364#47533#54616#44144#45208' ENTER '#53412#47484' '#52824#49464#50836'.'
  end
  object Label12: TLabel
    Left = 14
    Top = 9
    Width = 80
    Height = 19
    Alignment = taCenter
    AutoSize = False
    BiDiMode = bdLeftToRight
    Caption = #49324#50896#48264#54840
    ParentBiDiMode = False
    Layout = tlCenter
  end
  object Label2: TLabel
    Left = 177
    Top = 10
    Width = 80
    Height = 19
    Alignment = taCenter
    AutoSize = False
    BiDiMode = bdLeftToRight
    Caption = #49457'   '#47749
    ParentBiDiMode = False
    Layout = tlCenter
  end
  object Label7: TLabel
    Left = 367
    Top = 10
    Width = 80
    Height = 19
    Alignment = taCenter
    AutoSize = False
    BiDiMode = bdLeftToRight
    Caption = #49548#49549#48512#49436
    ParentBiDiMode = False
    Layout = tlCenter
  end
  object Label5: TLabel
    Left = 14
    Top = 38
    Width = 80
    Height = 19
    Alignment = taCenter
    AutoSize = False
    BiDiMode = bdLeftToRight
    Caption = 'Sort'#49692#49436
    ParentBiDiMode = False
    Layout = tlCenter
  end
  object bbt_close: TBitBtn
    Left = 608
    Top = 416
    Width = 103
    Height = 25
    Caption = #51333#47308'(&X)'
    TabOrder = 0
    OnClick = bbt_closeClick
    Glyph.Data = {
      6E040000424D6E04000000000000360000002800000013000000120000000100
      1800000000003804000000000000000000000000000000000000BFBFBFBFBFBF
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
  object bbt_find: TBitBtn
    Tag = 3
    Left = 595
    Top = 35
    Width = 119
    Height = 28
    Caption = #51312#54924'(&Enter)'
    TabOrder = 1
    OnClick = bbt_findClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      0400000000000001000000000000000000001000000010000000000000000000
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
  object DBGrid1: TDBGrid
    Left = 8
    Top = 72
    Width = 705
    Height = 333
    DataSource = DSzip
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    OnKeyDown = DBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        Title.Caption = #49324#50896#48264#54840
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Title.Caption = #49324#50896#47749
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Title.Caption = #51452#48124#48264#54840
        Width = 102
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DEPTCD'
        Title.Caption = #49548#49549#48512#49436
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'luDEPTCD'
        Title.Alignment = taCenter
        Title.Caption = #49548#49549#48512#49436
        Width = 358
        Visible = True
      end>
  end
  object ed_EMPLNO: TEdit
    Left = 98
    Top = 9
    Width = 77
    Height = 20
    ImeMode = imSAlpha
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    MaxLength = 5
    TabOrder = 3
    OnKeyPress = ed_srchKeyPress
  end
  object ed_EMPKNM: TEdit
    Left = 258
    Top = 9
    Width = 108
    Height = 20
    ImeMode = imSHanguel
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    MaxLength = 10
    TabOrder = 4
    OnKeyPress = ed_srchKeyPress
  end
  object ed_DEPTCD: TEdit
    Left = 448
    Top = 9
    Width = 77
    Height = 20
    ImeMode = imSAlpha
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    MaxLength = 5
    TabOrder = 6
    OnChange = ed_DEPTCDChange
    OnDblClick = ed_DEPTCDDblClick
    OnKeyPress = ed_srchKeyPress
  end
  object ed_DEPTCDNM: TEdit
    Left = 525
    Top = 9
    Width = 190
    Height = 20
    Color = 14149610
    ImeMode = imSAlpha
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    MaxLength = 5
    ReadOnly = True
    TabOrder = 7
    OnKeyPress = ed_srchKeyPress
  end
  object Panel1: TPanel
    Left = 96
    Top = 37
    Width = 177
    Height = 24
    BevelOuter = bvNone
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 5
    object RadioGroup1: TRadioGroup
      Left = 2
      Top = -6
      Width = 174
      Height = 31
      Columns = 2
      Ctl3D = True
      ItemIndex = 0
      Items.Strings = (
        #49457#47749#49692
        #49324#48264#49692)
      ParentCtl3D = False
      TabOrder = 0
    end
  end
  object DSzip: TDataSource
    DataSet = CDSetSerch
    Left = 320
    Top = 240
  end
  object CDSetSerch: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9#9'     A.ID       ID ,'
      #9'      A.NM       NM,'
      #9'      A.SSN      SSN,'
      #9'      A.DEPT_CD  DEPTCD,'
      #9'      B.DEPT_NM  luDEPTCD'
      '  FROM GAINSAMT A, CCDEPART B'
      ' WHERE A.DEPT_CD *= B.DEPT_CD'
      '   AND A.ID LIKE '#39'%'#39
      '   AND A.NM LIKE '#39'%'#39
      '   AND A.DEPT_CD LIKE '#39'%'#39)
    Left = 280
    Top = 240
    object CDSetSerchluDEPTCD: TStringField
      DisplayWidth = 50
      FieldName = 'luDEPTCD'
      Size = 50
    end
    object CDSetSerchID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSetSerchNM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSetSerchSSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSetSerchDEPTCD: TStringField
      FieldName = 'DEPTCD'
      Size = 10
    end
  end
end
