object GC7341S: TGC7341S
  Left = 103
  Top = 150
  Width = 1064
  Height = 600
  Caption = 'GC7341S - '#44256#51221#51088#49328#44288#47532#50672#48372
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1048
    Height = 84
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 215
      Top = 27
      Width = 48
      Height = 12
      Caption = #44288#47532#48512#49436
    end
    object Label5: TLabel
      Left = 38
      Top = 20
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 227
      Top = 51
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 275
      Top = 22
      Width = 189
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      TabOrder = 0
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 905
      Top = 22
      Width = 100
      Height = 40
      Caption = #51312#54924
      TabOrder = 1
      OnClick = BitBtnSelClick
      OnKeyPress = EnterKeyPress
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
    object ed_year: TEdit
      Left = 101
      Top = 16
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      Text = '1999'
    end
    object UpDown2: TUpDown
      Left = 142
      Top = 16
      Width = 15
      Height = 20
      Associate = ed_year
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 3
      Thousands = False
    end
    object DBLCBOXHOSPI: TDBLookupComboBox
      Left = 275
      Top = 46
      Width = 189
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS07
      TabOrder = 4
      OnKeyDown = DBLCBOXHOSPIKeyDown
    end
    object GroupBox1: TGroupBox
      Left = 489
      Top = 3
      Width = 353
      Height = 74
      TabOrder = 5
      object Label3: TLabel
        Left = 15
        Top = 27
        Width = 150
        Height = 36
        Caption = #48372#44256#49436#50640' '#52636#47141' '#45936#51060#53552#50640#49436' '#49440#53469#46108' '#44228#51221#50640' '#54644#45817#54616#45716' '#47932#54408#51012' '#52636#47141#54616#51648' '#50506#49845#45768#45796'.'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 21503
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object CheckListBox1: TCheckListBox
        Left = 182
        Top = 9
        Width = 168
        Height = 60
        BorderStyle = bsNone
        Color = clBtnFace
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 12
        Items.Strings = (
          '11325  '#51032#47308#49548#47784#54408
          '11341  '#49324#47924#50857#54408
          '12310  '#53664#51648
          '12442  '#44288#49328#50857#46041#12685#49885#47932
          '12443  '#48120#49696#54408#48143#44264#46041#54408)
        TabOrder = 0
      end
    end
    object CheckBox1: TCheckBox
      Left = 501
      Top = 1
      Width = 97
      Height = 17
      Caption = #52636#47141#51228#50808#44228#51221
      TabOrder = 6
      OnClick = CheckBox1Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 84
    Width = 1048
    Height = 423
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 1
    TabOrder = 1
    object Panel9: TPanel
      Left = 3
      Top = 3
      Width = 1042
      Height = 18
      Align = alTop
      TabOrder = 5
    end
    object Panel4: TPanel
      Left = 140
      Top = 0
      Width = 424
      Height = 21
      Caption = #51088#49328
      TabOrder = 0
    end
    object Panel5: TPanel
      Left = 564
      Top = 0
      Width = 356
      Height = 21
      Caption = #44048#44032#49345#44033#52649#45817#44552
      TabOrder = 1
    end
    object DBGrid1: TDBGrid
      Left = 3
      Top = 21
      Width = 1042
      Height = 399
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 50
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'HOSPI_NM'
          Width = 73
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRE_MONY'
          Title.Alignment = taCenter
          Title.Caption = #51204#44592#47568
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45817#44592#51613#44032
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEAL_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45817#44592#44048#49548
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Title.Caption = #45817#44592#47568
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRE_DPRC'
          Title.Alignment = taCenter
          Title.Caption = #51204#44592#47568
          Width = 93
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'M_DPRC'
          Title.Alignment = taCenter
          Title.Caption = #45817#44592#51613#44032
          Width = 92
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RED_DPRC'
          Title.Alignment = taCenter
          Title.Caption = #45817#44592#44048#49548
          Width = 91
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DPRC'
          Title.Alignment = taCenter
          Title.Caption = #45817#44592#47568
          Width = 77
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CAREMAINDER'
          Title.Alignment = taCenter
          Title.Caption = #48120#49345#44033#51092#50529
          Width = 113
          Visible = True
        end>
    end
    object Panel6: TPanel
      Left = 3
      Top = 0
      Width = 63
      Height = 38
      Caption = #44228#51221
      TabOrder = 3
    end
    object Panel7: TPanel
      Left = 66
      Top = 0
      Width = 74
      Height = 38
      Caption = #49324#50629#51109
      TabOrder = 4
    end
    object Panel8: TPanel
      Left = 920
      Top = 0
      Width = 135
      Height = 38
      Caption = #48120#49345#44033#51092#50529
      TabOrder = 6
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 507
    Width = 1048
    Height = 54
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 931
      Top = 11
      Width = 100
      Height = 40
      Caption = #51333#47308
      TabOrder = 0
      OnClick = BitBtnEndClick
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
    object Bbt_Preview: TBitBtn
      Left = 11
      Top = 8
      Width = 100
      Height = 40
      Caption = #48120#47532#48372#44592
      TabOrder = 1
      OnClick = Bbt_PreviewClick
      Glyph.Data = {
        4E010000424D4E01000000000000760000002800000012000000120000000100
        040000000000D800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000D000000000000DD00D000000D0FF
        FFFFFFFF0D000D000000D0FFFFFFF0000800DD000000D0FFFFFF0877808DDD00
        0000D0FFFFF0877E880DDD000000D0FFFFF07777870DDD000000D0FFFFF07E77
        870DDD000000D0FFFFF08EE7880DDD000000D0FFFFFF087780DDDD000000D0FF
        FFFFF0000DDDDD000000D0FFFFFFFFFF0DDDDD000000D0FFFFFFF0000DDDDD00
        0000D0FFFFFFF070DDDDDD000000D0FFFFFFF00DDDDDDD000000DD00000000DD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
    end
    object Bbt_Print: TBitBtn
      Left = 111
      Top = 8
      Width = 100
      Height = 40
      Caption = #52636#47141
      TabOrder = 2
      OnClick = Bbt_PreviewClick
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 208
    Top = 153
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select ACCT_CD'
      '     , HOSPI'
      '     , HOSPI_NM'
      '     , PRE_CNT'
      '     , PRE_MONY'
      '     , ACQ_CNT'
      '     , ACQ_MONY'
      '     , DEAL_CNT'
      '     , DEAL_MONY'
      '     , PRE_MONY + ACQ_MONY - DEAL_MONY   MONY'
      '     , PRE_DPRC'
      '     , M_DPRC'
      '     , RED_DPRC'
      '     , PRE_DPRC + M_DPRC - RED_DPRC      DPRC'
      
        '     , (PRE_MONY + ACQ_MONY - DEAL_MONY) - (PRE_DPRC + M_DPRC - ' +
        'RED_DPRC) CAREMAINDER'
      '  from ('
      
        '          select A.ACCT_CD                                      ' +
        '                                                    ACCT_CD'
      
        '                ,B.HOSPI                                        ' +
        '                                                    HOSPI'
      
        '                ,B.CODNAME                                      ' +
        '                                                    HOSPI_NM'
      
        '                ,count(distinct (case when sign(2004 - B.ACQ_YR)' +
        ' = 1 then B.MGTNO else null end))                   PRE_CNT'
      
        '                ,sum( (case when sign(2004 - B.ACQ_YR) = 1 then ' +
        'ACQ_PRC else 0 end))                                PRE_MONY'
      
        '                ,count(distinct (case when sign(2004 - B.ACQ_YR)' +
        ' = 0 then B.MGTNO else null end))                   ACQ_CNT'
      
        '                ,sum( (case when sign(2004 - B.ACQ_YR) = 0 then ' +
        'B.ACQ_PRC else 0 end))                              ACQ_MONY'
      
        '                ,count(distinct (case when sign(2004 - B.DEAL_YR' +
        ') = 0 then B.MGTNO else null end))                  DEAL_CNT'
      
        '                ,sum( (case when sign(2004 - B.DEAL_YR) = 0 then' +
        ' B.ACQ_PRC else 0 end))                             DEAL_MONY'
      
        '                ,isnull( sum( C.PRE_DPRC_SUM ), 0)              ' +
        '                                                    PRE_DPRC'
      
        '                ,isnull( sum(C.DPRC ) ,0)                       ' +
        '                                                    M_DPRC'
      
        '                ,isnull( sum((case when sign(2004 - B.DEAL_YR) =' +
        ' 0 then C.PRE_DPRC_SUM + C.DPRC else 0 end))  ,0)   RED_DPRC'
      '            from GCFXMGDT A,'
      '                (select  A.MGTNO,'
      '                         A.SEQNO,'
      '                         A.ACQ_PRC,'
      
        '                         convert(int, substring(A.ACQ_DTE, 1,4))' +
        ' ACQ_YR,'
      
        '                         convert(int, isnull(substring(A.DEAL_DT' +
        'E, 1,4), '#39'9999'#39')) DEAL_YR,'
      '                         A.ACCT_CD,'
      '                         B.HOSPI,'
      '                         C.CODNAME'
      '                    from GCFXASDT A, GCFXASTT B, CCCODEST C'
      
        '                   where (A.DEAL_DTE is null or A.DEAL_DTE >= '#39'2' +
        '004'#39' || '#39'0101'#39')'
      '                     and A.ACQ_DTE <= '#39'2004'#39' || '#39'1231'#39
      '                     and B.MGTNO = A.MGTNO'
      
        '                     and B.HOSPI  like isnull( rtrim('#39#39'), B.HOSP' +
        'I )'
      '                     and C.CODEGUBN = '#39'101'#39
      '                     and C.CCD      = B.HOSPI     ) B,'
      '                  '
      '                 (select MGTNO,'
      '                         SEQNO,'
      '                         PRE_DPRC_SUM,'
      
        '                         isnull(DPRC01+DPRC02+DPRC03+DPRC04+DPRC' +
        '05+DPRC06+DPRC07+'
      
        '                                DPRC08+DPRC09+DPRC10+DPRC11+DPRC' +
        '12, 0)     DPRC'
      '                    from GCFADYDT'
      '                   where FIS_YR = '#39'2004'#39' ) C'
      '           where A.COST_UNT LIKE  rtrim( '#39#39' ) || '#39'%'#39
      
        '             AND A.ACCT_CD NOT IN ('#39'11325'#39', '#39'11341'#39', '#39'12442'#39', '#39'1' +
        '2310'#39', '#39'12443'#39')   '
      '             and B.ACCT_CD  =  A.ACCT_CD'
      '             and C.MGTNO    =* B.MGTNO'
      '             and C.SEQNO    =* B.SEQNO'
      '          group by A.ACCT_CD, B.HOSPI, B.CODNAME'
      ') AA'
      ''
      '')
    Left = 160
    Top = 153
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 20
      FieldName = 'ACCT_CD'
    end
    object CDSet1HOSPI_NM: TStringField
      FieldName = 'HOSPI_NM'
      Size = 100
    end
    object CDSet1PRE_CNT: TIntegerField
      FieldName = 'PRE_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_MONY: TBCDField
      FieldName = 'PRE_MONY'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1ACQ_CNT: TIntegerField
      FieldName = 'ACQ_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1ACQ_MONY: TBCDField
      FieldName = 'ACQ_MONY'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1DEAL_CNT: TIntegerField
      FieldName = 'DEAL_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1DEAL_MONY: TBCDField
      FieldName = 'DEAL_MONY'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1PRE_DPRC: TBCDField
      FieldName = 'PRE_DPRC'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1M_DPRC: TBCDField
      FieldName = 'M_DPRC'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1RED_DPRC: TBCDField
      FieldName = 'RED_DPRC'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1DPRC: TBCDField
      FieldName = 'DPRC'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1CAREMAINDER: TBCDField
      FieldName = 'CAREMAINDER'
      DisplayFormat = '#,##0'
      Precision = 3
      Size = 2
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
  end
end
