object GA8040S: TGA8040S
  Left = 497
  Top = 205
  BorderStyle = bsSingle
  Caption = 'GA8040S '#51221#54788#50896#54364' '#51064#49604
  ClientHeight = 199
  ClientWidth = 444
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
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel4: TBevel
    Left = 23
    Top = 43
    Width = 94
    Height = 24
    Shape = bsFrame
  end
  object Label2: TLabel
    Left = 44
    Top = 47
    Width = 60
    Height = 13
    Caption = #44592#51456#51068#51088
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 73
    Width = 444
    Height = 107
    Align = alBottom
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object Label1: TLabel
      Left = 273
      Top = 62
      Width = 9
      Height = 16
      Caption = ','
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtp_Date2: TDateTimePicker
      Left = 283
      Top = 51
      Width = 98
      Height = 21
      Date = 36291.000000000000000000
      Time = 36291.000000000000000000
      DateFormat = dfLong
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
      TabStop = False
      OnCloseUp = dtp_Date2CloseUp
      OnEnter = dtp_Date2Enter
    end
    object dtp_Date1: TDateTimePicker
      Left = 174
      Top = 51
      Width = 98
      Height = 21
      Date = 36291.000000000000000000
      Time = 36291.000000000000000000
      DateFormat = dfLong
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
      TabStop = False
      OnCloseUp = dtp_Date1CloseUp
      OnEnter = dtp_Date1Enter
    end
    object rb1: TRadioButton
      Left = 13
      Top = 14
      Width = 113
      Height = 17
      Caption = #51221#54788#50896#54364
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object rb2: TRadioButton
      Left = 13
      Top = 34
      Width = 127
      Height = 17
      Caption = #48512#47928#48324#51221#54788#50896#54364
      TabOrder = 1
    end
    object rb3: TRadioButton
      Left = 13
      Top = 55
      Width = 157
      Height = 17
      Caption = #51068#51088#48324#51221#54788#50896#48708#44368#54364
      TabOrder = 2
    end
    object rb4: TRadioButton
      Left = 13
      Top = 77
      Width = 113
      Height = 17
      Caption = #48512#47928#48324#52636#47141
      TabOrder = 3
    end
    object me_Date1: TMaskEdit
      Left = 173
      Top = 51
      Width = 80
      Height = 21
      EditMask = '!9999-99-99;0; '
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      ParentFont = False
      TabOrder = 4
    end
    object me_Date2: TMaskEdit
      Left = 282
      Top = 51
      Width = 80
      Height = 21
      EditMask = '!9999-99-99;0; '
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      ParentFont = False
      TabOrder = 6
    end
  end
  object dtp_Date: TDateTimePicker
    Left = 127
    Top = 45
    Width = 151
    Height = 21
    Date = 36291.873493287040000000
    Time = 36291.873493287040000000
    DateFormat = dfLong
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 4
    TabStop = False
    OnCloseUp = dtp_DateCloseUp
    OnEnter = dtp_DateEnter
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 444
    Height = 41
    Align = alTop
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 107
      Top = 7
      Width = 80
      Height = 27
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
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
    object bbt_print: TBitBtn
      Left = 26
      Top = 7
      Width = 80
      Height = 27
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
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
  end
  object me_Date: TMaskEdit
    Left = 126
    Top = 46
    Width = 133
    Height = 21
    EditMask = '!9999-99-99;0; '
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 10
    TabOrder = 1
  end
  object lb_Dept: TListBox
    Left = 26
    Top = 238
    Width = 121
    Height = 10
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 2
    Visible = False
  end
  object lb_JungWon: TListBox
    Left = 164
    Top = 240
    Width = 121
    Height = 10
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 3
    Visible = False
  end
  object Edit1: TEdit
    Left = 516
    Top = 96
    Width = 121
    Height = 21
    Color = 16185078
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 8
    Text = 'Edit1'
    Visible = False
  end
  object lb_Posrk: TListBox
    Left = 448
    Top = 124
    Width = 121
    Height = 97
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 10
    Visible = False
  end
  object Button1: TButton
    Left = 492
    Top = 60
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 6
    Visible = False
  end
  object pl_Wait: TPanel
    Left = 116
    Top = 88
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 7
    Visible = False
    object Label6: TLabel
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
    Top = 180
    Width = 444
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 120
    Top = 31
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 246
    Top = 31
  end
  object DataSource1: TDataSource
    DataSet = CDSet3
    Left = 40
    Top = 70
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 172
    Top = 91
  end
  object DS5: TDataSource
    DataSet = CDSet5
    Left = 330
    Top = 49
  end
  object DS6: TDataSource
    DataSet = CDSet6
    Left = 336
    Top = 102
  end
  object DS7: TDataSource
    DataSet = CDSet7
    Left = 312
    Top = 178
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 80
    Top = 32
    object CDSet1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet1CAPA_CNT: TIntegerField
      FieldName = 'CAPA_CNT'
    end
    object CDSet1IDCNT: TIntegerField
      FieldName = 'IDCNT'
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 208
    Top = 32
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet2CAPA_CNT: TIntegerField
      FieldName = 'CAPA_CNT'
    end
    object CDSet2IDCNT: TIntegerField
      FieldName = 'IDCNT'
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   A.JOBTYPE_CD            JOBTYPE_CD,'
      '   A.POSRK_CD              POSRK_CD,'
      '   ISNULL(A.TOTALIDCNT,0)  TOTALIDCNT,'
      '   ISNULL(A.TOTALCNT,0)    TOTALCNT,'
      '   ISNULL(B.BONWONIDCNT,0) BONWONIDCNT,'
      '   ISNULL(B.BONWONCNT,0)   BONWONCNT,'
      '   ISNULL(C.BORAIDCNT,0)   BORAIDCNT,'
      '   ISNULL(C.BORACNT,0) '#9'   BORACNT'
      'FROM'
      '('
      
        #9'SELECT B.JOBTYPE_CD,B.POSRK_CD,COUNT(A.ID) TOTALIDCNT, B.CAPA_C' +
        'NT TOTALCNT'
      #9'FROM GAINSAMT A,'
      #9'('
      
        #9#9'SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, A.CAPA_CN' +
        'T CAPA_CNT'
      #9#9'FROM'
      #9#9'('
      #9#9#9'SELECT A.JOBTYPE_CD, A.POSRK_CD'
      #9#9#9'FROM GACAPADT A'
      
        #9#9#9'WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39','#39'99'#39 +
        ','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      #9#9#9'UNION'
      #9#9#9'SELECT'#9'A.JOBTYPE_CD, A.POSRK_CD'
      #9#9#9'FROM GAINSAMT A'
      
        #9#9' WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39','#39'99'#39 +
        ','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      #9#9#9'AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      #9#9') B,'
      #9#9'('
      
        #9#9'SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, A.CAPA_CN' +
        'T CAPA_CNT'
      #9#9'FROM GACAPADT A,'
      #9#9'( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX'
      '    FROM GACAPADT'
      '    WHERE DTE <= '#39'20040701'#39
      '    GROUP BY JOBTYPE_CD,POSRK_CD) B'
      #9#9'  WHERE A.JOBTYPE_CD = B.JOBTYPE_CD'
      #9#9'  AND'#9'  A.POSRK_CD = B.POSRK_CD'
      '    AND   A.DTE = B.DTEMAX'
      '  ) A'
      #9#9'WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD'
      #9#9'AND'#9'  A.POSRK_CD   =* B.POSRK_CD'
      #9') B, GACAPADT C'
      #9'WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD'
      #9'AND'#9'  A.POSRK_CD   =* B.POSRK_CD'
      #9'AND'#9'  B.JOBTYPE_CD *= C.JOBTYPE_CD'
      #9'AND'#9'  B.POSRK_CD   *= C.POSRK_CD'
      #9'AND'#9'  (A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      #9'GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT'
      ') A,'
      '('
      
        #9'SELECT B.JOBTYPE_CD,B.POSRK_CD,COUNT(A.ID) BONWONIDCNT, B.CAPA_' +
        'CNT BONWONCNT'
      #9'FROM GAINSAMT A,'
      #9'('
      
        #9#9'SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA_CN' +
        'T CAPA_CNT'
      #9#9'FROM'
      #9#9'('
      #9#9#9'SELECT A.JOBTYPE_CD, A.POSRK_CD'
      #9#9#9'FROM GACAPACT A'
      
        #9'  WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39','#39'99'#39 +
        ','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      #9#9#9'AND A.DEPT_CD <> '#39'BOH'#39
      #9#9#9'UNION'
      #9#9#9'SELECT'#9'A.JOBTYPE_CD, A.POSRK_CD'
      #9#9#9'FROM GAINSAMT A'
      
        '  '#9'WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39','#39'99'#39 +
        ','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      #9#9#9'AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      #9#9') B,'
      #9#9'(SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT'
      #9#9' FROM GACAPACT A,'
      #9#9'     ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX'
      #9#9'       FROM GACAPACT'
      #9#9'       WHERE DTE <= '#39'20040701'#39
      #9#9'       GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) C'
      #9#9' WHERE A.JOBTYPE_CD = C.JOBTYPE_CD'
      #9#9' AND A.POSRK_CD = C.POSRK_CD'
      #9#9' AND A.DEPT_CD = C.DEPT_CD'
      #9#9' AND A.DTE = C.DTEMAX'
      #9#9' AND A.DEPT_CD <> '#39'BOH'#39
      #9'     GROUP BY A.JOBTYPE_CD,A.POSRK_CD'
      #9#9') C'
      #9#9'WHERE C.JOBTYPE_CD =* B.JOBTYPE_CD'
      #9' AND   C.POSRK_CD   =* B.POSRK_CD'
      #9') B'
      #9'WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD'
      #9'AND'#9'  A.POSRK_CD   =* B.POSRK_CD'
      #9'AND'#9'  A.DEPT_CD  <> '#39'BOH'#39
      #9'AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      #9'AND'#9'A.IN_DTE <= '#39'20040701'#39
      #9'GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT'
      ') B,'
      '('
      
        #9'SELECT B.JOBTYPE_CD,B.POSRK_CD,COUNT(A.ID) BORAIDCNT, B.CAPA_CN' +
        'T BORACNT'
      #9'FROM GAINSAMT A,'
      #9'('
      
        #9#9'SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA_CN' +
        'T CAPA_CNT'
      #9#9'FROM'
      #9#9'('
      #9#9#9'SELECT A.JOBTYPE_CD, A.POSRK_CD'
      #9#9#9'FROM GACAPACT A'
      
        #9'  WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39','#39'99'#39 +
        ','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      #9#9#9'UNION'
      #9#9#9'SELECT'#9'A.JOBTYPE_CD, A.POSRK_CD'
      #9#9#9'FROM GAINSAMT A'
      
        #9'  WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39','#39'99'#39 +
        ','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      #9#9#9'AND A.DEPT_CD = '#39'BOH'#39
      #9#9#9'AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      #9#9') B,'
      #9#9'(SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT'
      #9#9' FROM GACAPACT A,'
      #9#9'     ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX'
      #9#9'       FROM GACAPACT WHERE DTE <= '#39'20040701'#39
      #9#9'       GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) C'
      #9#9' WHERE A.JOBTYPE_CD = C.JOBTYPE_CD'
      #9#9' AND A.POSRK_CD = C.POSRK_CD'
      #9#9' AND A.DEPT_CD = C.DEPT_CD'
      #9#9' AND A.DTE = C.DTEMAX'
      #9#9' AND A.DEPT_CD = '#39'BOH'#39
      '   GROUP BY A.JOBTYPE_CD,A.POSRK_CD'
      #9#9') C'
      #9#9'WHERE C.JOBTYPE_CD =* B.JOBTYPE_CD'
      #9' AND   C.POSRK_CD   =* B.POSRK_CD'
      #9') B'
      #9'WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD'
      #9'AND'#9'  A.POSRK_CD   =* B.POSRK_CD'
      #9'AND'#9'  A.DEPT_CD = '#39'BOH'#39
      #9'AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      #9'AND'#9'A.IN_DTE <= '#39'20040701'#39
      #9'GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT'
      ') C'
      'WHERE A.JOBTYPE_CD *= B.JOBTYPE_CD'
      'AND'#9'  A.POSRK_CD   *= B.POSRK_CD'
      'AND'#9'  A.JOBTYPE_CD *= C.JOBTYPE_CD'
      'AND'#9'  A.POSRK_CD   *= C.POSRK_CD')
    Left = 78
    Top = 69
    object CDSet3Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet3Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet3JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet3POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet3TOTALIDCNT: TIntegerField
      FieldName = 'TOTALIDCNT'
    end
    object CDSet3TOTALCNT: TBCDField
      FieldName = 'TOTALCNT'
      Precision = 12
      Size = 0
    end
    object CDSet3BONWONIDCNT: TIntegerField
      FieldName = 'BONWONIDCNT'
    end
    object CDSet3BONWONCNT: TBCDField
      FieldName = 'BONWONCNT'
      Precision = 32
      Size = 0
    end
    object CDSet3BORAIDCNT: TIntegerField
      FieldName = 'BORAIDCNT'
    end
    object CDSet3BORACNT: TBCDField
      FieldName = 'BORACNT'
      Precision = 32
      Size = 0
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    E.JOBTYPE_CD JOBTYPE_CD,'
      '    E.POSRK_CD POSRK_CD,'
      '    E.CAPA_CNT CAPA_CNT,'
      '    E.CAPA_CNT1 CAPA_CNT1'
      'FROM'
      '('
      #9'SELECT'
      #9#9'B.JOBTYPE_CD JOBTYPE_CD,'
      #9#9'B.POSRK_CD POSRK_CD,'
      #9#9'ISNULL(A.CAPA_CNT,0) CAPA_CNT,'
      #9#9'ISNULL(B.CAPA_CNT,0) CAPA_CNT1'
      #9'FROM'
      #9'  ('
      
        #9'  SELECT C.JOBTYPE_CD,C.POSRK_CD,C.DTE,C.CAPA_CNT CAPA_CNT FROM' +
        ' GACAPADT C,'
      
        '        '#9'( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX FROM GACAP' +
        'ADT'
      '          '#9'WHERE DTE <= '#39'20030101'#39
      '          '#9'GROUP BY JOBTYPE_CD,POSRK_CD'
      '         '#9') D'
      '  '#9'  WHERE C.JOBTYPE_CD = D.JOBTYPE_CD'
      #9'  AND C.POSRK_CD = D.POSRK_CD'
      #9'  AND C.DTE = D.DTEMAX'
      #9'  ) A,'
      #9'  ('
      
        #9'  SELECT C.JOBTYPE_CD,C.POSRK_CD,C.DTE,C.CAPA_CNT CAPA_CNT FROM' +
        ' GACAPADT C,'
      
        '      '#9'  ( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX FROM GACAP' +
        'ADT'
      '          '#9'WHERE DTE <='#39'20030101'#39
      '        '#9'GROUP BY JOBTYPE_CD,POSRK_CD'
      '      '#9'  ) D'
      #9'  WHERE C.JOBTYPE_CD = D.JOBTYPE_CD'
      #9'  AND C.POSRK_CD = D.POSRK_CD'
      #9'  AND C.DTE = D.DTEMAX'
      #9'  ) B'
      #9'WHERE B.JOBTYPE_CD = A.JOBTYPE_CD'
      #9'AND   B.POSRK_CD = A.POSRK_CD'
      ') E'
      
        'WHERE E.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39','#39'99'#39','#39'Z' +
        '01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')')
    Left = 212
    Top = 88
    object CDSet4Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet4Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet4JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet4POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet4CAPA_CNT: TBCDField
      FieldName = 'CAPA_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet4CAPA_CNT1: TBCDField
      FieldName = 'CAPA_CNT1'
      Precision = 12
      Size = 0
    end
  end
  object CDSet5: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   ISNULL(A.TOTALCNT, 0)'#9'TOTALCNT,'
      '   ISNULL(B.BONWONCNT,0)'#9'BONWONCNT,'
      '   ISNULL(C.BORACNT,  0)'#9'BORACNT'
      'FROM'
      '('
      ' SELECT B.JOBTYPE_CD,B.POSRK_CD,SUM(B.CAPA_CNT) TOTALCNT'
      ' FROM'
      ' ('
      
        '     SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, A.CAPA' +
        '_CNT CAPA_CNT, C.DTEMAX'
      '     FROM GACAPADT A,'
      '     ('
      '       SELECT A.JOBTYPE_CD, A.POSRK_CD'
      '       FROM GACAPADT A'
      
        '       WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39',' +
        #39'99'#39','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      '       UNION'
      '       SELECT A.JOBTYPE_CD, A.POSRK_CD'
      '       FROM GAINSAMT A'
      
        '       WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39',' +
        #39'99'#39','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      '       AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      '     ) B,'
      
        '     ( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX FROM GACAPADT ' +
        'WHERE DTE <=   '#39'20040701'#39'   GROUP BY JOBTYPE_CD,POSRK_CD) C'
      '     WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD'
      '     AND'#9'  A.POSRK_CD   =* B.POSRK_CD'
      '     AND   C.JOBTYPE_CD =* B.JOBTYPE_CD'
      '     AND   C.POSRK_CD   =* B.POSRK_CD'
      ' ) B, GACAPADT C'
      ' WHERE B.JOBTYPE_CD *= C.JOBTYPE_CD'
      ' AND'#9'  B.POSRK_CD   *= C.POSRK_CD'
      ' AND   B.DTEMAX     *= C.DTE'
      ' GROUP BY B.JOBTYPE_CD,B.POSRK_CD'
      ') A,'
      '('
      ' SELECT B.JOBTYPE_CD,B.POSRK_CD, B.CAPA_CNT BONWONCNT'
      ' FROM'
      ' ('
      
        '     SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA' +
        '_CNT CAPA_CNT'
      '     FROM'
      '     ('
      '       SELECT A.JOBTYPE_CD, A.POSRK_CD'
      '       FROM GACAPACT A'
      
        '       WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39',' +
        #39'99'#39','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      '       AND A.DEPT_CD <> '#39'BOH'#39
      '       UNION'
      '       SELECT A.JOBTYPE_CD, A.POSRK_CD'
      '       FROM GAINSAMT A'
      
        '       WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91'#39',' +
        #39'99'#39','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      '       AND A.DEPT_CD <> '#39'BOH'#39
      '       AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      '     ) B,'
      '     (SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT'
      '      FROM GACAPACT A,'
      
        '          ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX F' +
        'ROM GACAPACT WHERE DTE <=   '#39'20040701'#39'    GROUP BY JOBTYPE_CD,PO' +
        'SRK_CD,DEPT_CD) C'
      '      WHERE A.JOBTYPE_CD = C.JOBTYPE_CD'
      '      AND A.POSRK_CD = C.POSRK_CD'
      '      AND A.DEPT_CD = C.DEPT_CD'
      '      AND A.DTE = C.DTEMAX'
      '      AND A.DEPT_CD <> '#39'BOH'#39
      '      GROUP BY A.JOBTYPE_CD,A.POSRK_CD'
      '     ) C'
      '     WHERE C.JOBTYPE_CD =* B.JOBTYPE_CD'
      '     AND   C.POSRK_CD   =* B.POSRK_CD'
      ' ) B'
      ' GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT'
      ') B,'
      '('
      ' SELECT B.JOBTYPE_CD,B.POSRK_CD, B.CAPA_CNT BORACNT'
      ' FROM'
      ' ('
      
        '     SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA' +
        '_CNT CAPA_CNT'
      '     FROM'
      '     ('
      '         SELECT A.JOBTYPE_CD, A.POSRK_CD'
      '         FROM GACAPACT A'
      
        '           WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39 +
        '91'#39','#39'99'#39','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      '         AND A.DEPT_CD = '#39'BOH'#39
      '         UNION'
      '         SELECT A.JOBTYPE_CD, A.POSRK_CD'
      '         FROM GAINSAMT A'
      
        '         WHERE A.JOBTYPE_CD NOT IN ('#39'11'#39','#39'12'#39','#39'20'#39','#39'23'#39','#39'61'#39','#39'91' +
        #39','#39'99'#39','#39'Z01'#39','#39'Z02'#39','#39'Z03'#39','#39'Z04'#39','#39'Z05'#39')'
      '         AND A.DEPT_CD = '#39'BOH'#39
      '         AND'#9'(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)'
      '       ) B,'
      '       (SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT'
      '        FROM GACAPACT A,'
      
        '            ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX' +
        ' FROM GACAPACT WHERE DTE <=   '#39'20040701'#39'   GROUP BY JOBTYPE_CD,P' +
        'OSRK_CD,DEPT_CD) C'
      '        WHERE A.JOBTYPE_CD = C.JOBTYPE_CD'
      '        AND A.POSRK_CD = C.POSRK_CD'
      '        AND A.DEPT_CD = C.DEPT_CD'
      '        AND A.DTE = C.DTEMAX'
      '        AND A.DEPT_CD = '#39'BOH'#39
      '          GROUP BY A.JOBTYPE_CD,A.POSRK_CD'
      '       ) C'
      '       WHERE C.JOBTYPE_CD *= B.JOBTYPE_CD'
      '       AND   C.POSRK_CD   *= B.POSRK_CD'
      ' ) B'
      ' GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT'
      ') C'
      'WHERE A.JOBTYPE_CD *= B.JOBTYPE_CD'
      'AND'#9'A.POSRK_CD   *= B.POSRK_CD'
      'AND'#9'A.JOBTYPE_CD *= C.JOBTYPE_CD'
      'AND'#9'A.POSRK_CD   *= C.POSRK_CD'
      'AND ( A.TOTALCNT > 0 OR B.BONWONCNT > 0 OR C.BORACNT > 0 )')
    Left = 368
    Top = 48
    object CDSet5TOTALCNT: TBCDField
      FieldName = 'TOTALCNT'
      Precision = 32
      Size = 0
    end
    object CDSet5BONWONCNT: TBCDField
      FieldName = 'BONWONCNT'
      Precision = 32
      Size = 0
    end
    object CDSet5BORACNT: TBCDField
      FieldName = 'BORACNT'
      Precision = 32
      Size = 0
    end
  end
  object CDSet6: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 369
    Top = 101
    object CDSet6JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet6JOBTYPE_NM: TStringField
      FieldName = 'JOBTYPE_NM'
    end
    object CDSet6POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet6POSRK_NM: TStringField
      FieldName = 'POSRK_NM'
    end
    object CDSet6DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet6DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet6CAPA_CNT: TIntegerField
      FieldName = 'CAPA_CNT'
    end
    object CDSet6IDCNT: TIntegerField
      FieldName = 'IDCNT'
    end
  end
  object CDSet7: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 350
    Top = 176
  end
end
