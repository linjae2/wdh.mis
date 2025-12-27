object DM1: TDM1
  OldCreateOrder = True
  Left = 260
  Top = 156
  Height = 679
  Width = 795
  object CDPrc: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_SUBCD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_PRC_CLS'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'
      'OCC_DTE,'
      #9'T_STCK,'
      #9'T_STCK_MONY'
      'from'
      #9'GEMAVPRT'
      'where'
      '        ASSET_CLS =  :I_ASSET_CLS'
      '    and MTR_CD    = :I_MTR_CD'
      '    and MTR_SUBCD = :I_MTR_SUBCD'
      '    and PRC_CLS   = :I_PRC_CLS')
    Left = 40
    Top = 16
  end
  object CDSet_IdDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_WKPERS'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' Select     TRT_DEPT, DEPT_CD,'
      #9'    WK_GRD'
      '   from    CCUSERMT'
      ' Where     WKPERS = :I_WKPERS')
    Left = 40
    Top = 76
  end
  object CDSet_VndrCdNm: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_VENDOR_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '
      ' '#9#9'A.VENDOR_NM VENDOR_NM'
      '   from'
      #9'GEVNDIFT A'
      '  Where A.VENDOR_CD = :I_VENDOR_CD')
    Left = 40
    Top = 136
  end
  object CDSet_MakerNmQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MAKER_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '#9'MAKER_CD,'
      #9#9'MAKER_NM'
      '   from'
      #9'GEMANCOT'
      '  Where MAKER_CD = :I_MAKER_CD')
    Left = 40
    Top = 196
  end
  object CDSet_MgtQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select distinct'
      '        '#9'MGT_DEPT'
      '   from'
      '  '#9'GEMTCDIT'
      '  Where MGT_DEPT is not null and BUY_REQ_YN   = '#39'Y'#39)
    Left = 40
    Top = 257
  end
  object CDSet_onlyMgtDept: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT MGT_DEPT_CD, DEPT_NM'
      '  FROM '#9'GEMGTACT, CCDEPART'
      'WHERE MGT_DEPT_CD *= DEPT_CD')
    Left = 216
    Top = 138
  end
  object CDSet_ACCT_CD: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_MGT_DEPT_CD'
        DataType = ftString
        Size = 4
        Value = '22BB'
      end
      item
        Name = 'I_ASSET_CLS'
        DataType = ftString
        Size = 4
        Value = 'Null'
      end>
    SQL.Strings = (
      'SELECT DISTINCT A.MGT_DEPT_CD , A.ACCT_CD, B.ACCT_NM'
      '   FROM GEMGTACT A, GCCACCTT B'
      ' WHERE  A.ACCT_CD = B.ACCT_CD'
      
        '      AND  A.MGT_DEPT_CD LIKE ISNULL(RTRIM(:I_MGT_DEPT_CD), A.MG' +
        'T_DEPT_CD)'
      
        '      AND A.ASSET_CLS LIKE ISNULL(RTRIM(:I_ASSET_CLS), A.ASSET_C' +
        'LS)'
      'ORDER BY A.ACCT_CD')
    Left = 216
    Top = 196
  end
  object CDSet_MGT_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      '  Select  distinct /*+index_asc(B CCDEPART_PK)*/'
      '  '#9#9'    A.MGT_DEPT,'
      '                    B.DEPT_NM DEPT_NM,'
      '                    C.STR_MTR'
      '   from   GEMTCDIT A, CCDEPART B, GEMGTMFT C'
      '  where   A.MGT_DEPT = B.DEPT_CD'
      '    And   A.MGT_DEPT = C.MGT_DEPT'
      '    And   A.BUY_REQ_YN   = '#39'Y'#39)
    Left = 216
    Top = 16
  end
  object CDSet_Vendor: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MANA_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select  /*+index_asc(A GEVNDIFT_PK)*/'
      ' '#9#9'A.VENDOR_CD,'
      #9#9'A.VENDOR_NM,'
      #9#9'B.MANA_DEPT_CD'
      '   from'
      #9'GEVNDIFT A, GEMDVNDT B'
      '  Where B.VENDOR_CD = A.VENDOR_CD'
      '   And  B.MANA_DEPT_CD = :I_MANA_DEPT_CD'
      'order by A.VENDOR_NM')
    Left = 392
    Top = 257
  end
  object CDSet_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' Select    /*+index_asc(A CCDEPART_PK)*/'
      ' '#9'    A.DEPT_CD DEPT_CD, '
      '            A.DEPT_NM DEPT_NM'
      '   from    CCDEPART A')
    Left = 216
    Top = 76
  end
  object CDSet_Maker: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGT_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select  /*+index_asc(A pk_GEMDMKRT)*/'
      #9#9'A.MGT_DEPT_CD,'
      #9#9'A.MAKER_CD,'
      #9#9'B.MAKER_NM'
      '   from'
      #9'GEMDMKRT A, GEMANCOT B'
      '  Where A.MAKER_CD = B.MAKER_CD'
      '   And  A.MGT_DEPT_CD = :I_MGT_DEPT_CD')
    Left = 216
    Top = 257
  end
  object CDSet_CdQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_CCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' Select     A.CCD,'
      '            A.CODNAME'
      '   from    CCCODEST A, CCCODELT B'
      '  Where    A.CODEGUBN = B.CODEGUBN'
      '   And     B.CLASS = '#39'G'#39' '
      '   And     A.CODEGUBN = :I_CODEGUBN '
      '   And     A.CCD = :I_CCD')
    Left = 392
    Top = 320
  end
  object CDSet_CdNmQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_CODNAME'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' Select     A.CCD,'
      '            A.CODNAME'
      '   from    CCCODEST A, CCCODELT B'
      '  Where    A.CODEGUBN = B.CODEGUBN'
      '   And     B.CLASS = '#39'G'#39' '
      '   And     A.CODEGUBN = :I_CODEGUBN '
      '   And     A.CODNAME LIKE :I_CODNAME')
    Left = 224
    Top = 320
  end
  object CDSet_IDNM: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' Select    ID, '
      '            NM'
      '   from    GAINSAMT')
    Left = 392
    Top = 196
  end
  object CDSet_Eqal: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DEPTCD'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'Select  DEPT_CD,DEPT_NM'
      'FROM CCDEPART'
      'Where DEPT_CD = :DEPTCD')
    Left = 392
    Top = 136
  end
  object CDSet_Maker_Nm: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'MAKER_CD,'
      #9#9'MAKER_NM'
      '   from'
      #9'GEMANCOT')
    Left = 392
    Top = 76
  end
  object CDSet_2402: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'I_BUY_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      ' select'
      '         A.BUY_CLS              A_BUY_CLS         '
      '       , A.DEPT_CD              A_DEPT_CD     '
      '       , A.YR                   A_YR          '
      '       , A.SEQ                  A_SEQ         '
      '       , A.DTE                  A_DTE         '
      '       , A.TOT_MONY             A_TOT_MONY    '
      '       , A.MTR_CNT              A_MTR_CNT     '
      '       , A.BUY_REQ_RSN          A_BUY_REQ_RSN '
      '       , C.DEPT_NM              C_DEPT_NM     '
      '       , B.ASSET_CLS            B_ASSET_CLS   '
      '       , B.MTR_CD               B_MTR_CD      '
      '       , B.MTR_SUBCD            B_MTR_SUBCD   '
      '       , B.REQ_DTE              B_REQ_DTE     '
      '       , B.AUTH_QTY             B_REQ_QTY'
      '       , B.MAYB_PRC             B_MAYB_PRC    '
      '       , B.MONY                 B_MONY       '
      '       , D.MTR_NM_KOR           D_MTR_NM_KOR '
      '       , D.MTR_NM_ENG2          D_MTR_NM_ENG2'
      '       , D.SZ                   D_SZ         '
      '       , D.UNT                  D_UNT        '
      '       , D.ACCT_CD              D_ACCT_CD    '
      '       , D.INS_CLS              D_INS_CLS    '
      '       , D.INP_LIST_CD          D_INP_LIST_CD'
      '       , E.MAKER_NM             E_MAKER_NM   '
      '       , convert(varchar,'#39#39')    Maker1'
      '       , convert(varchar,'#39#39')    Maker2'
      '       , convert(varchar,'#39#39')    Maker3'
      '       , convert(varchar,'#39#39')    Maker4'
      '       , convert(varchar,'#39#39')    Maker5'
      '   from '
      '        GEBRCMST A, GEBRDEST B, CCDEPART C, GEMTCDIT D'
      '    left outer join GEMANCOT E on D.MAKER_CD  = E.MAKER_CD'
      '  where '
      '        A.DEPT_CD   = C.DEPT_CD'
      '    and A.BUY_CLS   = B.BUY_CLS'
      '    and A.DEPT_CD   = B.DEPT_CD'
      '    and A.YR        = B.YR'
      '    and A.SEQ       = B.SEQ'
      '    and B.ASSET_CLS = D.ASSET_CLS'
      '    and B.MTR_CD    = D.MTR_CD'
      '    and B.MTR_SUBCD = D.MTR_SUBCD'
      '    and D.BUY_REQ_YN = '#39'Y'#39
      '    and A.BUY_CLS   = :I_BUY_CLS'
      '    and A.DEPT_CD   = :I_DEPT_CD'
      '    and A.YR        = :I_YR'
      '    and A.SEQ       = :I_SEQ')
    Left = 128
    Top = 136
  end
  object CDSet_2402_1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_SUBCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select distinct'
      #9'  A.MAKER_CD,'
      #9'  B.MAKER_NM'
      '   from'
      #9'GEDRGCPT A, GEMANCOT B'
      '  where'
      '        A.MAKER_CD  = B.MAKER_CD'
      '    and A.ASSET_CLS = :I_ASSET_CLS'
      '    and A.MTR_CD    = :I_MTR_CD'
      '    and A.MTR_SUBCD = :I_MTR_SUBCD')
    Left = 128
    Top = 196
  end
  object CDSet_FrctCls: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGT_DEPT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select    MGT_DEPT,'
      '           MTR_FRCT_CLS,'
      '           MTR_FRCT_NM'
      '   FROM '
      '        GESTMTST'
      '  WHERE'
      '        MGT_DEPT = :I_MGT_DEPT'
      '  ORDER BY MGT_DEPT, MTR_FRCT_CLS')
    Left = 128
    Top = 257
  end
  object CDSet_FrcClsNm: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MTR_FRCT_CLS'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '
      '           MTR_FRCT_CLS,'
      '           MTR_FRCT_NM'
      '   FROM '
      '        GESTMTST'
      '  WHERE'
      '        MTR_FRCT_CLS = :I_MTR_FRCT_CLS')
    Left = 128
    Top = 16
  end
  object CDSet_VendorNm: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      ' select '#9'DISTINCT VENDOR_CD,'
      #9'    '#9'VENDOR_NM'
      '   from'
      #9'GEVNDIFT'
      'order by VENDOR_NM, VENDOR_CD')
    Left = 392
    Top = 16
  end
  object CDSet4619: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_PUTIN_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_PUTIN_DTE_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_PUTIN_DTE_T'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'
      #9'  isnull(C.MTR_NM_ENG2, C.MTR_NM_KOR) MTR_NM_ENG2,'
      #9'  C.SZ SZ,'
      #9'  A.PUTIN_DTE PUTIN_DTE,'
      #9'  B.MTR_CD MTR_CD,'
      #9' sum(B.QTY) QTY,'
      #9' B.PRC PRC,'
      #9' sum(B.PUTIN_MONY) PUTIN_MONY,'
      #9'  C.UNT UNT,'
      #9'  D.MAKER_NM MAKER_NM,'
      #9'  E.VENDOR_NM VENDOR_NM,'
      #9'   0 Cnt'
      '   from'
      #9'GEMDPICT A, GEMDPIDT B, GEMTCDIT C, GEMANCOT D, GEVNDIFT E'
      '  where'
      #9'B.PUTIN_CLS = A.PUTIN_CLS'
      '    and B.DEPT_CD   = A.DEPT_CD'
      '    and B.YR        = A.YR'
      '    and B.SEQ       = A.SEQ'
      '    and C.ASSET_CLS = B.ASSET_CLS'
      '    and C.MTR_CD    = B.MTR_CD'
      '    and C.MTR_SUBCD = B.MTR_SUBCD'
      '    and C.BUY_REQ_YN = '#39'Y'#39
      '    and D.MAKER_CD  = B.MAKER_CD'
      '    and E.VENDOR_CD = C.VENDOR_CD'
      '    and A.PUTIN_CLS = :I_PUTIN_CLS'
      '    and A.DEPT_CD   = :I_DEPT_CD'
      '    and A.PUTIN_DTE between :I_PUTIN_DTE_F and :I_PUTIN_DTE_T'
      
        '   group by isnull(C.MTR_NM_ENG2, C.MTR_NM_KOR), C.SZ, B.MTR_CD,' +
        ' A.PUTIN_DTE, B.PRC, C.UNT, D.MAKER_NM, E.VENDOR_NM')
    Left = 128
    Top = 76
  end
  object DS_onlyMgtDept: TDataSource
    DataSet = CDSet_onlyMgtDept
    Left = 308
    Top = 136
  end
  object DS_ACCT_CD: TDataSource
    DataSet = CDSet_ACCT_CD
    Left = 304
    Top = 196
  end
  object DS_MGT_Dept: TDataSource
    DataSet = CDSet_MGT_Dept
    Left = 304
    Top = 16
  end
  object DS_Vendor: TDataSource
    DataSet = CDSet_Vendor
    Left = 480
    Top = 257
  end
  object DS_Dept: TDataSource
    DataSet = CDSet_Dept
    Left = 304
    Top = 76
  end
  object DS_CdQry: TDataSource
    DataSet = CDSet_CdQry
    Left = 480
    Top = 320
  end
  object DS_CdNmQry: TDataSource
    DataSet = CDSet_CdNmQry
    Left = 304
    Top = 320
  end
  object DS_IDNM: TDataSource
    DataSet = CDSet_IDNM
    Left = 480
    Top = 196
  end
  object DS164: TDataSource
    DataSet = CDS164
    Left = 604
    Top = 282
  end
  object DS_Maker: TDataSource
    DataSet = CDSet_Maker
    Left = 304
    Top = 257
  end
  object DS_Maker_Nm: TDataSource
    DataSet = CDSet_Maker_Nm
    Left = 480
    Top = 76
  end
  object DS_Eqal: TDataSource
    DataSet = CDSet_Eqal
    Left = 480
    Top = 136
  end
  object DS_VendorNm: TDataSource
    DataSet = CDSet_VendorNm
    Left = 480
    Top = 16
  end
  object CDSet_Back: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet_BackCalcFields
    Parameters = <
      item
        Name = 'I_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_YR'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_SEQ'
        DataType = ftInteger
        Size = -1
        Value = 0
      end>
    SQL.Strings = (
      
        'Select A.TOUT_CLS               CLS,                            ' +
        '              '
      
        '       A.DEPT_CD                MGT_DEPT,                       ' +
        '              '
      
        '       A.YR                     YR,                             ' +
        '              '
      
        '       A.SEQ                    SEQ,                            ' +
        '              '
      
        '       A.LINE_NO                LINE_NO,                        ' +
        '              '
      
        '       A.ASSET_CLS              ASSET_CLS,                      ' +
        '              '
      
        '       A.MTR_CD                 MTR_CD,                         ' +
        '              '
      
        '       A.MTR_SUBCD              MTR_SUBCD,                      ' +
        '              '
      
        '       A.QTY                    QTY,                            ' +
        '              '
      
        '       D.TOUT_DTE               DTE,                            ' +
        '              '
      
        '       D.RECE_DEPT_CD           USE_DEPT,                       ' +
        '              '
      
        '       E.DEPT_NM                USE_DEPT_NM,                    ' +
        '              '
      
        '       C.MTR_NM_KOR             MTR_NM_KOR,                     ' +
        '              '
      
        '       isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG2,          ' +
        '                     '
      
        '       C.FRM_CLS                FRM_CLS,                        ' +
        '              '
      
        '       C.DRUG_CLS               DRUG_CLS,                       ' +
        '              '
      
        '       C.SZ                     SZ,                             ' +
        '              '
      
        '       C.UNT                    UNT,                            ' +
        '              '
      
        '       C.ACCT_CD                ACCT_CD,                        ' +
        '              '
      
        '       isnull(B.B_M_STCK_QTY,0)         CURR_QTY,               ' +
        '              '
      
        '       D.BACK_RSN                       BACK_RSN                ' +
        '              '
      
        ' From  GEMDPODT A, GEMTSTDT B, GEMTCDIT C, GEMDPOCT D, CCDEPART ' +
        'E             '
      
        'Where  A.ASSET_CLS    = B.ASSET_CLS                             ' +
        '              '
      
        '  And  A.MTR_CD       = B.MTR_CD                                ' +
        '              '
      
        '  And  A.MTR_SUBCD    = B.MTR_SUBCD                             ' +
        '              '
      
        '  And  A.ASSET_CLS    = C.ASSET_CLS                             ' +
        '              '
      
        '  And  A.MTR_CD       = C.MTR_CD                                ' +
        '              '
      
        '  And  A.MTR_SUBCD    = C.MTR_SUBCD                             ' +
        '              '
      
        '  And  C.BUY_REQ_YN   = '#39'Y'#39'                                     ' +
        '              '
      
        '  And  A.TOUT_CLS     = D.TOUT_CLS                              ' +
        '            '
      
        '  And  A.DEPT_CD      = D.DEPT_CD                               ' +
        '              '
      
        '  And  A.YR           = D.YR                                    ' +
        '              '
      
        '  And  A.SEQ          = D.SEQ                                   ' +
        '              '
      
        '  And  D.RECE_DEPT_CD = E.DEPT_CD                               ' +
        '              '
      
        '  And  A.TOUT_CLS     = '#39'C'#39'                                     ' +
        '              '
      
        '  And  A.DEPT_CD      = :I_DEPT_CD                              ' +
        '              '
      
        '  And  A.YR           = :I_YR                                   ' +
        '              '
      
        '  And  A.SEQ          = :I_SEQ                                  ' +
        '              '
      
        '  And  B.DTE          = (select Max(AA.DTE)                     ' +
        '              '
      
        '                           from GEMTSTDT AA                     ' +
        '              '
      
        '                          Where AA.ASSET_CLS  = A.ASSET_CLS     ' +
        '              '
      
        '                            And AA.MTR_CD     = A.MTR_CD        ' +
        '              '
      
        '                            And AA.MTR_SUBCD  = A.MTR_SUBCD     ' +
        '              '
      
        '                            And AA.DTE       <= D.TOUT_DTE )    ' +
        '   ')
    Left = 600
    Top = 400
    object CDSet_BackCaNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaNo'
      Calculated = True
    end
    object CDSet_BackLuDeptNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDeptNm'
      LookupDataSet = CDSet_Dept
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'MGT_DEPT'
      LookupCache = True
      Lookup = True
    end
    object CDSet_BackLuBackNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuBackNm'
      LookupDataSet = CDS164
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BACK_RSN'
      LookupCache = True
      Lookup = True
    end
    object CDSet_BackCLS: TStringField
      FieldName = 'CLS'
      Size = 1
    end
    object CDSet_BackMGT_DEPT: TStringField
      FieldName = 'MGT_DEPT'
      Size = 5
    end
    object CDSet_BackYR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet_BackSEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet_BackLINE_NO: TIntegerField
      FieldName = 'LINE_NO'
    end
    object CDSet_BackASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_BackMTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_BackMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_BackQTY: TBCDField
      FieldName = 'QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_BackDTE: TStringField
      FieldName = 'DTE'
      Size = 10
    end
    object CDSet_BackUSE_DEPT: TStringField
      FieldName = 'USE_DEPT'
      Size = 5
    end
    object CDSet_BackUSE_DEPT_NM: TStringField
      FieldName = 'USE_DEPT_NM'
    end
    object CDSet_BackMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_BackMTR_NM_ENG2: TStringField
      FieldName = 'MTR_NM_ENG2'
      Size = 50
    end
    object CDSet_BackFRM_CLS: TStringField
      FieldName = 'FRM_CLS'
      Size = 4
    end
    object CDSet_BackDRUG_CLS: TStringField
      FieldName = 'DRUG_CLS'
      Size = 1
    end
    object CDSet_BackSZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_BackUNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet_BackACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 5
    end
    object CDSet_BackCURR_QTY: TBCDField
      FieldName = 'CURR_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_BackBACK_RSN: TStringField
      FieldName = 'BACK_RSN'
      Size = 1
    end
  end
  object CDS164: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' Select  CODEGUBN,'
      '         CCD,'
      '         CODNAME,'
      '         ETC'
      '   from CCCODEST'
      '  Where CODEGUBN = '#39'164'#39)
    Left = 608
    Top = 344
  end
  object CDSet_onlyMgtDept2: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DEPT_CD + '#39' - '#39' + DEPT_NM AS '#39'DEPT_CD'#39
      ' FROM CCDEPART'
      'WHERE DEPT_CD IN (SELECT MGT_DEPT_CD'
      '                                FROM GEMGTACT'
      '                         GROUP BY MGT_DEPT_CD)')
    Left = 220
    Top = 380
  end
  object DS_onlyMgtDept2: TDataSource
    DataSet = CDSet_onlyMgtDept2
    Left = 326
    Top = 380
  end
  object DS_ACCT_CD2: TDataSource
    DataSet = CDSet_ACCT_CD2
    Left = 324
    Top = 506
  end
  object CDSet_ACCT_CD2: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGT_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_ASSET_CLS'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' SELECT A.ACCT_CD + '#39' - '#39' + B.ACCT_NM AS '#39'ACCT_CD'#39
      '   FROM GEMGTACT A, GCCACCTT B'
      ' WHERE A.MGT_DEPT_CD = :I_MGT_DEPT_CD'
      '      AND A.ACCT_CD = B.ACCT_CD'
      
        '      AND A.ASSET_CLS  LIKE ISNULL(RTRIM(:I_ASSET_CLS),A.ASSET_C' +
        'LS)')
    Left = 223
    Top = 507
  end
  object CDSet_UseDept: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DEPT_CD + '#39' - '#39' + DEPT_NM AS '#39'DEPT_CD'#39
      '  FROM CCDEPART'
      'WHERE DEPT_CD IN (SELECT USE_DEPT_CD'
      '                                FROM GEUSDLDT'
      '                          GROUP BY USE_DEPT_CD)'
      'ORDER BY DEPT_CD')
    Left = 220
    Top = 438
  end
  object DS_UseDept: TDataSource
    DataSet = CDSet_UseDept
    Left = 326
    Top = 438
  end
end
