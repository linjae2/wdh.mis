object GC5100S6: TGC5100S6
  Left = 72
  Top = 69
  BorderStyle = bsSingle
  Caption = 'GC5100S6 '#51032#47308#44592#44592' '#50672#44036#44592#48376#50696#49328' '#49345#49464#45236#50669' '
  ClientHeight = 510
  ClientWidth = 1019
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsStayOnTop
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1019
    Height = 51
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 9
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 156
      Top = 9
      Width = 24
      Height = 12
      Caption = #48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 115
      Top = 9
      Width = 13
      Height = 12
      Caption = #45380
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 156
      Top = 30
      Width = 24
      Height = 12
      Caption = #44228#51221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 499
      Top = 9
      Width = 60
      Height = 12
      Caption = #52509#50836#44396#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 527
      Top = 30
      Width = 36
      Height = 12
      Caption = #48176#51221#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object StaticText1: TStaticText
      Left = 820
      Top = 34
      Width = 79
      Height = 14
      AutoSize = False
      Caption = '('#45800#50948' : '#52380#50896')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object pn_YR: TPanel
      Left = 75
      Top = 7
      Width = 37
      Height = 17
      BevelOuter = bvLowered
      Caption = '2001'
      Color = clBtnHighlight
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object sttxt_dept: TStaticText
      Left = 187
      Top = 7
      Width = 256
      Height = 17
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'sttxt_dept'
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 2
    end
    object sttxt_acct: TStaticText
      Left = 187
      Top = 28
      Width = 256
      Height = 17
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'sttxt_dept'
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 3
    end
    object sttxt_BudSum: TStaticText
      Left = 572
      Top = 7
      Width = 149
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'sttxt_BudSum'
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 4
    end
    object sttxt_Bud: TStaticText
      Left = 572
      Top = 28
      Width = 149
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'sttxt_BudSum'
      Color = clBtnHighlight
      ParentColor = False
      TabOrder = 5
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 467
    Width = 1019
    Height = 43
    Align = alBottom
    TabOrder = 1
    object bbt_save: TBitBtn
      Left = 641
      Top = 6
      Width = 85
      Height = 30
      Caption = #51200#51109'(&S)'
      Enabled = False
      TabOrder = 0
      OnClick = bbt_saveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
    end
    object bbt_delete: TBitBtn
      Left = 726
      Top = 6
      Width = 85
      Height = 30
      Caption = #49325#51228'(&D)'
      TabOrder = 1
      OnClick = bbt_deleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333FF3333333333333003333333333333377F33333333333307
        733333FFF333337773333C003333307733333777FF333777FFFFC0CC03330770
        000077777FF377777777C033C03077FFFFF077FF77F777FFFFF7CC00000F7777
        777077777777777777773CCCCC00000000003777777777777777333330030FFF
        FFF03333F77F7F3FF3F7333C0C030F00F0F03337777F7F77373733C03C030FFF
        FFF03377F77F7F3F333733C03C030F0FFFF03377F7737F733FF733C000330FFF
        0000337777F37F3F7777333CCC330F0F0FF0333777337F737F37333333330FFF
        0F03333333337FFF7F7333333333000000333333333377777733}
      NumGlyphs = 2
    end
    object bbt_Exit: TBitBtn
      Left = 811
      Top = 6
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_ExitClick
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
    Top = 51
    Width = 1019
    Height = 416
    Align = alClient
    TabOrder = 2
    object pn_pldept: TPanel
      Left = 1
      Top = 1
      Width = 1017
      Height = 152
      Align = alTop
      TabOrder = 0
      object Panel6: TPanel
        Left = 1
        Top = 1
        Width = 1015
        Height = 23
        Align = alTop
        Caption = '<<<'#50696#49328#48512#49436' '#51312#51221#45236#50669'>>>'
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object Panel7: TPanel
        Left = 1
        Top = 24
        Width = 1015
        Height = 127
        Align = alClient
        Caption = 'Panel7'
        TabOrder = 1
        object dbg_ManageDept: TDBGrid
          Left = 1
          Top = 1
          Width = 1013
          Height = 125
          Align = alClient
          DataSource = ds_MedBud
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Alignment = taCenter
              Color = 14342874
              Expanded = False
              FieldName = 'CaSEQ_NO'
              Title.Alignment = taCenter
              Title.Caption = #49692#48264
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'COMMENTS_T'
              Title.Alignment = taCenter
              Title.Caption = #49328#52636#45236#50669
              Width = 364
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'REQ_MONY_T'
              Title.Alignment = taCenter
              Title.Caption = #44552#50529
              Width = 194
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CHG_RSN_T'
              Title.Alignment = taCenter
              Title.Caption = #51613#44048#49324#50976
              Width = 303
              Visible = True
            end>
        end
      end
    end
    object pn_etcdept: TPanel
      Left = 1
      Top = 153
      Width = 1017
      Height = 262
      Align = alClient
      Caption = '<<<'#49324#50857#48512#49436' '#49328#52636#45236#50669'>>>'
      TabOrder = 1
      object Panel8: TPanel
        Left = 1
        Top = 1
        Width = 1015
        Height = 23
        Align = alTop
        Caption = '<<<'#49324#50857#48512#49436' '#50836#44396#45236#50669'>>>'
        Color = clSilver
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object dbg_UseDept: TDBGrid
        Left = 1
        Top = 24
        Width = 1015
        Height = 237
        Align = alClient
        Color = 14342874
        DataSource = ds_MedBud
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'COST_UNT'
            Title.Alignment = taCenter
            Title.Caption = #48512#49436
            Width = 40
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuCOST_UNT'
            Title.Alignment = taCenter
            Width = 108
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'MED_EQUIP_NM'
            Title.Alignment = taCenter
            Title.Caption = #51109#48708#47749
            Width = 271
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRIOR_SEQ'
            Title.Alignment = taCenter
            Title.Caption = #49888#52397#46321#44553
            Width = 58
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'QTY'
            Title.Alignment = taCenter
            Title.Caption = #49688#47049
            Width = 37
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuCUR_CD'
            Title.Alignment = taCenter
            Width = 29
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'REQ_MONY'
            Title.Alignment = taCenter
            Title.Caption = #49888#52397#44552#50529
            Width = 104
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'FORIN_AMT'
            Title.Alignment = taCenter
            Title.Caption = #50808#54868#44552#50529
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuREQ_CD'
            Title.Alignment = taCenter
            Width = 101
            Visible = True
          end>
      end
    end
  end
  object ds_MedBud: TDataSource
    DataSet = CDsetMedBud
    OnDataChange = DS2DataChange
    Left = 161
    Top = 117
  end
  object CDsetMedBud: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDsetMedBudAfterOpen
    BeforeInsert = CDsetMedBudBeforeInsert
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT  A.FIS_YR                                            FIS' +
        '_YR,'
      
        '  '#9'      A.HOSPI                                             HOS' +
        'PI,'
      
        ' '#9'      A.COST_UNT                                          COST' +
        '_UNT,'
      
        ' '#9'      A.SEQNO                                             SEQN' +
        'O,'
      
        ' '#9'      A.PRIOR_SEQ                                         PRIO' +
        'R_SEQ,'
      
        ' '#9'      A.RQDTE                                             RQDT' +
        'E,'
      
        '      '#9'  A.VALID                                             VAL' +
        'ID,'
      
        '      '#9'  A.REGDTE                                            REG' +
        'DTE,'
      
        '      '#9'  A.REG_USR                                           REG' +
        '_USR,'
      
        ' '#9'      A.BUD_IN_YN                                         BUD_' +
        'IN_YN,'
      
        ' '#9'      A.CHK_YN                                            CHK_' +
        'YN,'
      
        ' '#9'      A.EQUIP_FRCT_CD                                     EQUI' +
        'P_FRCT_CD,'
      
        ' '#9'      A.MED_EQUIP_NM                                      MED_' +
        'EQUIP_NM ,'
      ' '#9'      CONVERT(NUMERIC(10), ISNULL(A.QTY,0))               QTY,'
      
        '         ISNULL(A.ALLO_MONY, 0)                              ALL' +
        'O_MONY,'
      
        ' '#9'      A.CUR_CD                                            CUR_' +
        'CD'#9','
      
        '         A.REQ_MONY/1000                                     REQ' +
        '_MONY,'
      
        '         A.FORIN_AMT                                         FOR' +
        'IN_AMT,'
      
        ' '#9'      A.REQ_CD                                            REQ_' +
        'CD,'
      
        ' '#9'      A.FUNDS_KND_CD                                      FUND' +
        'S_KND_CD,'
      
        ' '#9'      A.CONT_CD                                           CONT' +
        '_CD ,'
      
        '     '#9'  A.PURPOSE                                           PURP' +
        'OSE ,'
      
        ' '#9'      A.BUD_AGRE_NO                                       BUD_' +
        'AGRE_NO ,'
      
        '     '#9'  A.CONT_NO                                           CONT' +
        '_NO ,'
      
        ' '#9'      A.FXASSET_MGTNO                                     FXAS' +
        'SET_MGTNO,'
      
        '     '#9'  A.CONT_KND_CD                                       CONT' +
        '_KND_CD  ,'
      
        ' '#9'      A.RNK                                               RNK'#9 +
        '   ,'
      
        ' '#9'      A.COMMENTS                                          COMM' +
        'ENTS     ,'
      
        ' '#9'      A.REASON                                            REAS' +
        'ON       ,'
      
        '      '#9'  A.SINGLE_YN                                         SIN' +
        'GLE_YN    ,'
      
        '      '#9'  A.RPLC_FXASSET_NO                                   RPL' +
        'C_FXASSET_NO,'
      
        ' '#9'      B.DEPT_NM                                           COST' +
        '_NM      ,'
      
        ' '#9'      C.CODNAME                                           HOSP' +
        'I_NM     ,'
      
        ' '#9'      A.BUY_REQ_NO                                        BUY_' +
        'REQ_NO,'
      '                  '#39'Q'#39'      RECORD_TYPE,'
      '                  E.COMMENTS_T       COMMENTS_T,'
      '                  E.REQ_MONY        REQ_MONY_T,'
      '                  E.CHG_RSN_T       CHG_RSN_T,'
      '                  E.SEQNO         SEQNO_1'
      
        '    FROM GCBMBADT A, CCDEPART B, CCCODEST C, CCDEPART_CON D, GCB' +
        'GBGDT E'
      '   WHERE A.FIS_YR = '#39'2004'#39
      '     AND A.HOSPI  = '#39'1'#39
      '     AND A.COST_UNT = D.DEPT_CD'
      '     AND E.ACCT_CD = '#39'12350'#39
      '     AND A.FIS_YR *= E.FIS_YR'
      '     AND A.HOSPI *= E.HOSPI'
      '     AND A.COST_UNT *= E.COST_UNT'
      
        '     AND '#39'BE'#39' IN (D.DEPT1, D.DEPT2, D.DEPT3, D.DEPT4, D.DEPT5, D' +
        '.DEPT6)'
      '     AND A.COST_UNT LIKE '#39'BE'#39
      '     AND B.DEPT_CD  = A.COST_UNT'
      '     AND C.CODEGUBN = '#39'101'#39
      '     AND C.CCD      = A.HOSPI'
      '     ORDER BY A.COST_UNT, A.PRIOR_SEQ'
      '')
    Left = 68
    Top = 116
    object CDsetMedBudLuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDsetMedBudLuREQ_CD: TStringField
      DisplayLabel = #46020#51077#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuREQ_CD'
      LookupDataSet = GC7DMS.CDSet21
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'REQ_CD'
      LookupCache = True
      Lookup = True
    end
    object CDsetMedBudLuCUR_EXCRAT: TStringField
      DisplayLabel = #54872#50984
      FieldKind = fkLookup
      FieldName = 'LuCUR_EXCRAT'
      LookupDataSet = GC7DMS.CDSet12
      LookupKeyFields = 'CCD'
      LookupResultField = 'ETC'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDsetMedBudLuFUNDS_KND_CD: TStringField
      DisplayLabel = #54924#44228#51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuFUNDS_KND_CD'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_KND_CD'
      LookupCache = True
      Visible = False
      Lookup = True
    end
    object CDsetMedBudLuCONT_CD: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuCONT_CD'
      LookupDataSet = GC7DMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CONT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDsetMedBudLuCUR_CD: TStringField
      DisplayLabel = #54868#54224
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuCUR_CD'
      LookupDataSet = GC7DMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDsetMedBudFIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDsetMedBudHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDsetMedBudCOST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDsetMedBudSEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDsetMedBudPRIOR_SEQ: TIntegerField
      FieldName = 'PRIOR_SEQ'
    end
    object CDsetMedBudRQDTE: TStringField
      FieldName = 'RQDTE'
      Size = 8
    end
    object CDsetMedBudVALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDsetMedBudREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDsetMedBudREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDsetMedBudBUD_IN_YN: TStringField
      FieldName = 'BUD_IN_YN'
      Size = 1
    end
    object CDsetMedBudCHK_YN: TStringField
      FieldName = 'CHK_YN'
      Size = 1
    end
    object CDsetMedBudEQUIP_FRCT_CD: TStringField
      FieldName = 'EQUIP_FRCT_CD'
      Size = 6
    end
    object CDsetMedBudMED_EQUIP_NM: TStringField
      FieldName = 'MED_EQUIP_NM'
      Size = 100
    end
    object CDsetMedBudQTY: TBCDField
      FieldName = 'QTY'
      Precision = 10
      Size = 0
    end
    object CDsetMedBudALLO_MONY: TBCDField
      FieldName = 'ALLO_MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDsetMedBudCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDsetMedBudREQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      DisplayFormat = '\#,##0'
      Precision = 27
      Size = 13
    end
    object CDsetMedBudFORIN_AMT: TBCDField
      FieldName = 'FORIN_AMT'
      Precision = 16
      Size = 2
    end
    object CDsetMedBudREQ_CD: TStringField
      FieldName = 'REQ_CD'
      Size = 2
    end
    object CDsetMedBudFUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDsetMedBudCONT_CD: TStringField
      FieldName = 'CONT_CD'
      Size = 2
    end
    object CDsetMedBudPURPOSE: TStringField
      FieldName = 'PURPOSE'
      Size = 10
    end
    object CDsetMedBudBUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDsetMedBudCONT_NO: TStringField
      FieldName = 'CONT_NO'
      Size = 19
    end
    object CDsetMedBudFXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 8
    end
    object CDsetMedBudCONT_KND_CD: TIntegerField
      FieldName = 'CONT_KND_CD'
    end
    object CDsetMedBudRNK: TStringField
      FieldName = 'RNK'
      Size = 1
    end
    object CDsetMedBudCOMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDsetMedBudREASON: TStringField
      FieldName = 'REASON'
      Size = 800
    end
    object CDsetMedBudSINGLE_YN: TStringField
      FieldName = 'SINGLE_YN'
      Size = 1
    end
    object CDsetMedBudRPLC_FXASSET_NO: TStringField
      FieldName = 'RPLC_FXASSET_NO'
      Size = 50
    end
    object CDsetMedBudCOST_NM: TStringField
      FieldName = 'COST_NM'
      Size = 50
    end
    object CDsetMedBudHOSPI_NM: TStringField
      FieldName = 'HOSPI_NM'
      Size = 100
    end
    object CDsetMedBudBUY_REQ_NO: TStringField
      FieldName = 'BUY_REQ_NO'
      Size = 15
    end
    object CDsetMedBudCOMMENTS_T: TStringField
      FieldName = 'COMMENTS_T'
      Size = 200
    end
    object CDsetMedBudREQ_MONY_T: TBCDField
      FieldName = 'REQ_MONY_T'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDsetMedBudCHG_RSN_T: TStringField
      FieldName = 'CHG_RSN_T'
      Size = 100
    end
    object CDsetMedBudRECORD_TYPE: TStringField
      FieldName = 'RECORD_TYPE'
      Size = 1
    end
    object CDsetMedBudSEQNO_1: TIntegerField
      FieldName = 'SEQNO_1'
    end
  end
end
