object DM3: TDM3
  OldCreateOrder = True
  Left = 255
  Top = 102
  Height = 588
  Width = 423
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'MAKER_CD,  '#9'/* Y */'
      #9#9'MAKER_NM,'
      #9#9'NAT_YN,'
      #9#9'BIZNO,'
      #9#9'PRESI,'
      #9'  ZIPCODE,'
      #9#9'ADDR,'
      #9#9'EMAIL,'
      #9#9'PHONE1,'
      #9#9'PHONE2,'
      #9#9'FAX1,'
      #9#9'FAX2,'
      #9#9'BIZ_CLS,'
      #9#9'BIZ_TYPE,'
      #9#9'ID,'
      #9#9'USER_DATE'
      '   from'
      #9'GEMANCOT')
    Left = 16
    Top = 16
  end
  object CDSet2: TADOQuery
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
        Name = 'DTE'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '
      ' '#9#9#39#39#9#9#9'MgtDept,'
      #9#9#39#39#9#9#9'MtrKor,'
      #9#9#39#39#9#9#9'Sz,'
      #9#9'B.UNT'#9#9#9'Unt,'
      #9' isnull(C.SOME_STCK, 0)'#9'SomeStck,'
      #9'  '#39#39#9#9#9'ConvUnt,'
      #9'  '#39#39#9#9#9'UseFlg,'
      #9'  '#39#39#9#9#9'SelfProd,'
      #9' isnull(A.B_M_STCK_QTY, 0)'#9'StckQty'
      '   from'
      '        GEMTSTDT A, GEMTCDIT B, GEMDPSRT C'
      '  where '
      #9'B.ASSET_CLS = A.ASSET_CLS'
      '    and B.MTR_CD    = A.MTR_CD'
      '    and B.MTR_SUBCD = A.MTR_SUBCD'
      '    and C.ASSET_CLS = A.ASSET_CLS'
      '    and C.MTR_CD    = A.MTR_CD'
      '    and C.MTR_SUBCD = A.MTR_SUBCD'
      '    and A.ASSET_CLS = :I_ASSET_CLS'
      '    and A.MTR_CD    = :I_MTR_CD'
      '    and A.MTR_SUBCD = :I_MTR_SUBCD'
      '    and A.DTE       = (select'#9'max(EE.DTE)  from'#9'GEMTSTDT EE'
      #9#9' where '#9'EE.ASSET_CLS = A.ASSET_CLS'
      #9#9'    and EE.MTR_CD    = A.MTR_CD'
      #9#9'    and EE.MTR_SUBCD = A.MTR_SUBCD'
      #9#9'    and EE.DTE       <= :DTE'
      #9#9')')
    Left = 16
    Top = 141
  end
  object CDCCDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' Select  DEPT_CD, '
      '         DEPT_NM'
      '   from'
      '        CCDEPART')
    Left = 16
    Top = 267
  end
  object CDDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' Select distinct'
      ' '#9' B.DEPT_CD, '
      '         B.DEPT_NM'
      '  from '
      #9'CCDEPART B, GEMGTMFT C'
      '  Where'
      '    C.MGT_DEPT = B.DEPT_CD')
    Left = 16
    Top = 330
  end
  object CDTact: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select'
      #9'  distinct A.MGT_DEPT_CD,'
      #9'  B.DEPT_NM'
      'from'
      #9'GEMGTACT A, CCDEPART B'
      'where'
      #9'B.DEPT_CD = A.MGT_DEPT_CD')
    Left = 16
    Top = 393
  end
  object CDGcc: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select  ACCT_CD,'
      '        ACCT_NM'
      'from'
      '        GCCACCTT')
    Left = 187
    Top = 16
  end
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
      'select '
      '          OCC_DTE,'
      #9#9'T_STCK,'
      #9#9'T_STCK_MONY'
      'from'
      #9'GEMAVPRT'
      'where'
      '        ASSET_CLS = :I_ASSET_CLS'
      '    and MTR_CD    = :I_MTR_CD'
      '    and MTR_SUBCD = :I_MTR_SUBCD'
      '    and PRC_CLS   = :I_PRC_CLS')
    Left = 238
    Top = 16
  end
  object CDDeptNM: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DEPTCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' Select  DEPT_CD, '
      '         DEPT_NM'
      '   from'
      '        CCDEPART'
      '  Where'
      '        (DEPT_CD = :DEPTCD )')
    Left = 289
    Top = 16
  end
  object CDAcctNM: TADOQuery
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
      'select '
      #9'  A.ACCT_CD,'
      #9'  B.ACCT_NM'
      'from'
      #9'GEMGTACT A, GCCACCTT B'
      'where'
      '        B.ACCT_CD     = A.ACCT_CD'
      '    and A.MGT_DEPT_CD = :I_MGT_DEPT_CD'
      '    and A.ASSET_CLS   = :I_ASSET_CLS')
    Left = 16
    Top = 456
  end
  object CDVen: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'VENDOR_CD,'#9#9'/* Y */'
      #9#9'VENDOR_NM,'
      #9#9'REG_DEPT_CD,'
      #9#9'REG_USR,'
      #9#9'REGDTE,'
      #9#9'VALID,'
      #9#9'BIZSNO,'
      #9#9'PRESI,'
      #9#9'ADDR,'
      #9#9'ZIPCODE,'
      #9#9'PHONE1,'
      #9#9'PHONE2,'
      #9#9'FAX1,'
      #9#9'FAX2,'
      #9#9'BIZ_CLS,'
      #9#9'BIZ_TYPE,'
      #9#9'EMAIL,'
      #9#9'VENDOR_CLS_CD,'
      #9#9'CHK1_YN,'
      #9#9'CHK2_YN,'
      #9#9'ACCNO,'
      #9#9'BNK_CD,'
      #9#9'SVG_OWNR,'
      #9#9'OLD_VENDOR_CD'
      '   from'
      #9'GEVNDIFT')
    Left = 136
    Top = 267
  end
  object CDMaker: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'MAKER_CD,  '#9'/* Y */'
      #9#9'MAKER_NM'
      '   from'
      #9'GEMANCOT')
    Left = 16
    Top = 78
  end
  object CDS178: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' Select  CODEGUBN,'
      '         CCD,'
      '         CODNAME,'
      '         ETC      '
      '   from '
      '        CCCODEST')
    Left = 16
    Top = 204
  end
  object CDInsa: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select '
      #9'  ID,'
      #9'  NM,'
      #9'  ENG_NM,'
      #9'  HANMUN_NM'
      'from'
      '        GAINSAMV')
    Left = 187
    Top = 78
  end
  object CDStck: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'USE_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'MANA_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'MTR_SUBCD'
        Size = -1
        Value = Null
      end
      item
        Name = 'DTE'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'#9'  A.B_M_STCK_QTY'
      'from '#9'GEUSDLDT A'
      'where'
      #9'A.USE_DEPT_CD  = :USE_DEPT_CD'
      '    and A.MANA_DEPT_CD = :MANA_DEPT_CD'
      '    and A.ASSET_CLS    = :ASSET_CLS'
      '    and A.MTR_CD       = :MTR_CD'
      '    and A.MTR_SUBCD    = :MTR_SUBCD'
      '    and A.DTE          = '
      #9#9'(select max(EE.DTE)'
      #9#9' from'#9'GEUSDLDT EE'
      #9#9' where '
      #9#9' '#9'EE.USE_DEPT_CD  = A.USE_DEPT_CD'
      #9#9'    and EE.MANA_DEPT_CD = A.MANA_DEPT_CD'
      #9#9'    and EE.ASSET_CLS    = A.ASSET_CLS'
      #9#9'    and EE.MTR_CD       = A.MTR_CD'
      #9#9'    and EE.MTR_SUBCD    = A.MTR_SUBCD'
      #9#9'    and EE.DTE         <= :DTE'
      #9#9')')
    Left = 238
    Top = 78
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
      'Select'#9' TRT_DEPT DEPT_CD '
      'from'#9'CCUSERMT'
      'Where'#9'WKPERS = :I_WKPERS')
    Left = 289
    Top = 78
  end
  object CDSet_Eqal: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DEPTCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' Select  DEPT_CD, '
      '         DEPT_NM'
      '   from'
      '        CCDEPART'
      '  Where '
      '        (DEPT_CD like  :DEPTCD ||'#39'%'#39')')
    Left = 136
    Top = 330
  end
  object CDSet_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select    /*+index_asc(A CCDEPART_PK)*/'
      ' '#9'    A.DEPT_CD DEPT_CD, '
      '            A.DEPT_NM DEPT_NM'
      'from    CCDEPART A')
    Left = 194
    Top = 330
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_BUY_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '
      '        '#9'A.BUY_CLS,        /* Y */'
      #9#9'A.DEPT_CD,        /* Y */'
      #9#9'A.YR,             /* Y */'
      #9#9'A.SEQ,            /* Y */'
      #9#9'A.DTE,'
      #9#9'A.TOT_MONY,'
      #9#9'A.MTR_CNT,'
      #9#9'A.BUY_REQ_RSN,'
      #9'  D.DEPT_NM,'
      #9'  B.ASSET_CLS,'
      #9'  B.MTR_CD,'
      #9'  B.MTR_SUBCD,'
      #9#9'B.REQ_DTE,'
      #9#9'B.AUTH_QTY B_REQ_QTY,'
      #9' B.MAYB_PRC,'
      #9' B.MONY,'
      #9'  C.MTR_NM_KOR,'
      #9'  C.MTR_NM_ENG1,'
      #9'  C.SZ,'
      #9'  C.UNT,'
      #9'  C.ACCT_CD,'
      #9'  E.MAKER_NM'
      '   from '
      
        '        GEBRCMST A, GEBRDEST B, GEMTCDIT C, CCDEPART D, GEMANCOT' +
        ' E'
      '  where '
      '        A.DEPT_CD   = D.DEPT_CD'
      '    and A.BUY_CLS   = B.BUY_CLS'
      '    and A.DEPT_CD   = B.DEPT_CD'
      '    and A.YR        = B.YR'
      '    and A.SEQ       = B.SEQ'
      '    and B.ASSET_CLS = C.ASSET_CLS'
      '    and B.MTR_CD    = C.MTR_CD'
      '    and B.MTR_SUBCD = C.MTR_SUBCD'
      '    and C.MAKER_CD  = E.MAKER_CD'
      '    and C.BUY_REQ_YN = '#39'Y'#39
      '    and A.BUY_CLS   = :I_BUY_CLS'
      '    and A.DEPT_CD   = :I_DEPT_CD'
      '    and A.YR        = :I_YR'
      '    and A.SEQ       = :I_SEQ')
    Left = 136
    Top = 78
  end
  object CDSet4: TADOQuery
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
      ' select '
      #9'  A.MAKER_CD,'
      #9'  B.MAKER_NM'
      '   from'
      #9'GEDRGCPT A, GEMANCOT B'
      '  where'
      '        A.MAKER_CD  = B.MAKER_CD'
      '    and A.ASSET_CLS = :I_ASSET_CLS'
      '    and A.MTR_CD    = :I_MTR_CD'
      '    and A.MTR_SUBCD = :I_MTR_SUBCD')
    Left = 136
    Top = 16
  end
  object CDStock: TADOQuery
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
        Name = 'I_DTE_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE_T'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE_ED'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE_ST'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE_NW'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'
      #9' isnull(sum(B_M_STCK_QTY + '
      #9#9'        (PUTIN_SUM_QTY + BACK_PUTIN_SUM_QTY) - '
      
        #9#9'        (TOUT_SUM_QTY + BACK_POUT_SUM_QTY + ADJ_SUM_QTY)), 0) ' +
        'TotStck'
      'from'
      #9'GEMTSTDT'
      'where'
      #9'ASSET_CLS = :I_ASSET_CLS'
      '    and MTR_CD    = :I_MTR_CD'
      '    and MTR_SUBCD = :I_MTR_SUBCD'
      '    and DTE between :I_DTE_F and :I_DTE_T'
      '    and (DTE like :I_DTE_ED'
      '      or DTE like :I_DTE_ST'
      '      or DTE like :I_DTE_NW)')
    Left = 194
    Top = 141
  end
  object CDSet2203: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_CONT_SEND_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ1'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ2'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select '
      
        #9'  A.CONT_SEND_CD || '#39'-'#39' || A.DEPT_CD || '#39'-'#39' || A.YR || '#39'-'#39' || A' +
        '.SEQ CONT_M_NO,    '
      '          A.CONT_SEND_CD, '
      '          A.DEPT_CD,'
      '          A.YR, '
      '           A.SEQ, '
      '         A.CONT_MONY, '
      '           A.MTR_CNT,'
      '          A.VENDOR_CD,'
      '          A.CONT_DTE,'
      '          A.CONT_SDTE,'
      '          A.CONT_EDTE,'
      '          B.VENDOR_NM,'
      '          C.DEPT_NM'
      'from '
      #9'GECDCMNT A, GEVNDIFT B, CCDEPART C'
      'Where  '
      #9'C.DEPT_CD      = A.DEPT_CD'
      '    and B.VENDOR_CD    = A.VENDOR_CD                  '
      '    and A.CONT_SEND_CD = :I_CONT_SEND_CD'
      '    and A.DEPT_CD      = :I_DEPT_CD'
      '    and A.YR           = :I_YR'
      '    and A.SEQ between :I_SEQ1 and :I_SEQ2')
    Left = 289
    Top = 141
  end
  object CDSet2203_1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_CONT_SEND_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_SEQ'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select '
      #9'  A.ACCT_CD || A.SEQ'#9'OrdNum,'
      #9'   A.SEQ,'
      '           A.LINE_NO,'
      #9'  A.ASSET_CLS,'
      #9'  A.MTR_CD,'
      #9'  A.MTR_SUBCD,'
      #9'  A.ACCT_CD,'
      #9'  C.CASE_UNT A_CASE_UNT,'
      #9' nvl(A.CONV_QTY,1) A_CONV_QTY,'
      #9' A.CONT_POINT_QTY,'
      '         A.PRC,'
      #9' A.MONY,'
      #9' E.CONT_MONY TOT_MONY,'
      #9'  B.MAKER_NM,'
      #9'  C.MTR_NM_KOR,'
      #9'  C.MTR_NM_ENG2,'
      #9'  C.SZ,'
      #9'  C.UNT,'
      #9'  D.ACCT_NM'
      'from '
      #9'GECDDETT A,  GEMTCDIT C, GCCACCTT D, GECDCMNT E'
      'left outer join GEMANCOT B on  A.MAKER_CD = B.MAKER_CD'
      'Where'
      #9'D.ACCT_CD      = A.ACCT_CD'
      '    And A.ASSET_CLS    = C.ASSET_CLS'
      '    And A.MTR_CD       = C.MTR_CD'
      '    And A.MTR_SUBCD    = C.MTR_SUBCD'
      '    and C.BUY_REQ_YN = '#39'Y'#39
      '    And A.CONT_SEND_CD = E.CONT_SEND_CD'
      '    And A.DEPT_CD      = E.DEPT_CD'
      '    And A.YR           = E.YR'
      '    And A.SEQ          = E.SEQ'
      '    And A.CONT_SEND_CD = :I_CONT_SEND_CD'
      '    And A.DEPT_CD      = :I_DEPT_CD'
      '    And A.YR           = :I_YR'
      '    And A.SEQ          = :I_SEQ')
    Left = 194
    Top = 267
  end
  object CDSet6316: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_PROD_KND_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select '
      #9'   A.PROD_ODR_CD,'
      #9'   A.PROD_ODR_SUBCD,'
      #9'   B.MTR_NM_KOR,'
      #9'   B.SZ,'
      #9'   B.UNT, '
      #9'   B.FRM_CLS,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'01'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon1,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'02'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon2,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'03'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon3,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'04'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon4,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'05'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon5,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'06'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon6,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'07'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon7,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'08'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon8,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'09'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon9,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'10'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon10,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'11'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon11,'
      
        #9' isnull(sum(case when substring(A.PROD_DTE, 6, 2)='#39'12'#39' then A.P' +
        'LAN_STCK else 0 end),  0) mon12,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'01'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou1,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'02'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou2,'
      
        #9' Count(case when substring(A.PROD_DTE, 6, 2)='#39'03'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou3,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'04'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou4,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'05'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou5,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'06'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou6,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'07'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou7,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'08'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou8,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'09'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou9,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'10'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou10,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'11'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou11,'
      
        #9' count(case when substring(A.PROD_DTE, 6, 2)='#39'12'#39' then A.PROD_O' +
        'DR_CD else NULL end) cou12'
      'from'#9'GEPDTORT A, GEMTCDIT B'
      'where'#9'A.PROD_KND_CD   = :I_PROD_KND_CD'
      'and     A.YR            = :I_DTE'
      'and     B.ASSET_CLS     = A.ASSET_CLS'
      'and     B.MTR_CD        = A.PROD_ODR_CD'
      'and     B.MTR_SUBCD     = A.PROD_ODR_SUBCD'
      'and     B.BUY_REQ_YN    = '#39'Y'#39
      
        'group   by A.PROD_ODR_CD, A.PROD_ODR_SUBCD, B.MTR_NM_KOR, B.SZ, ' +
        'B.UNT, B.FRM_CLS')
    Left = 249
    Top = 267
  end
  object CD630: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DEPTCD'
        Size = -1
        Value = Null
      end
      item
        Name = 'DTE_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'DTE_T'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select '
      
        ' '#9#9'A.PROD_CLS || '#39'-'#39' || A.DEPT_CD || '#39'-'#39' || A.YR || '#39'-'#39' || A.SEQ' +
        #9'PRODNUM,'
      
        ' '#9'   A.SEQ                                                      ' +
        '     SEQ,'
      ' '#9#9'A.PROD_ODR_CD'#9#9#9#9#9#9#9'MTRCD,'
      ' '#9#9'A.PROD_ODR_SUBCD'#9#9#9#9#9#9'SUBCD,'
      ' '#9#9'A.MAK_DTE'#9#9#9#9#9#9#9'MAKDTE,'
      ' '#9#9'A.PROD_DTE'#9#9#9#9#9#9#9'PRODDTE,'
      ' '#9' A.PLAN_STCK'#9#9#9#9#9#9#9'PLANSTCK,'
      ' '#9' A.REAL_PROD'#9#9#9#9#9#9#9'REALPROD,'
      ' '#9#9'B.MTR_NM_KOR'#9#9#9#9#9#9#9'NMKOR,'
      ' '#9'  B.SZ'#9#9#9#9#9#9#9#9'SZ,'
      ' '#9'  B.FRM_CLS'#9#9#9#9#9#9#9'FRMCLS,'
      ' '#9#9'C.NM'#9#9#9#9#9#9#9#9'NM,'
      ' '#9'  D.UNT'#9#9#9#9#9#9#9#9'UNT'
      'from'
      #9'GEPDTORT A, GEMTCDIT B, GAINSAMV C, GEUSDSTT D'
      'where '
      '        A.DEPT_CD     = :DEPTCD'
      '    And A.PROD_DTE between :DTE_F and :DTE_T'
      '    And B.ASSET_CLS   = A.ASSET_CLS'
      '    And B.MTR_CD      = A.PROD_ODR_CD'
      '    And B.MTR_SUBCD   = A.PROD_ODR_SUBCD'
      '    And C.ID          = A.PROD_MGT_PERS'
      '    And D.USE_DEPT_CD = A.DEPT_CD'
      '    And D.ASSET_CLS   = A.ASSET_CLS'
      '    And D.MTR_CD      = A.PROD_ODR_CD'
      '    And D.MTR_SUBCD   = A.PROD_ODR_SUBCD')
    Left = 289
    Top = 267
  end
  object CDSet3509: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_WIN_CLS_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_APP_DTE_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_APP_DTE_T'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select '
      #9'  A.APP_VEN_NO,'
      #9'  C.VENDOR_NM,'
      #9' count(A.APP_VEN_NO) APP_VEN_NO,'
      #9' isnull(sum(B.WIN_MONY), 0) WIN_MONY'
      'from '
      #9'GEAPPCCT A, GEAPPCDT B, GEVNDIFT C'
      'where   C.VENDOR_CD  = A.APP_VEN_NO'
      #9'and B.APP_VEN_NO = A.APP_VEN_NO'
      #9'and B.BID_CLS    = A.BID_CLS'
      #9'and B.DEPT_CD    = A.DEPT_CD'
      #9'and B.YR         = A.YR'
      #9'and B.SEQ        = A.SEQ'
      #9'and B.WIN_CLS_CD = :I_WIN_CLS_CD'
      #9'and A.APP_DTE between :I_APP_DTE_F and :I_APP_DTE_T'
      'group by A.APP_VEN_NO, C.VENDOR_NM')
    Left = 136
    Top = 141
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
      ' select'
      #9'  A.PUTIN_DTE,'
      #9'  B.MTR_CD,'
      #9' B.QTY,'
      #9' B.PRC,'
      #9' B.PUTIN_MONY,'
      #9'  C.MTR_NM_KOR,'
      #9'  C.SZ,'
      #9'  C.UNT,'
      #9'  D.MAKER_NM,'
      #9'  E.VENDOR_NM'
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
      '    and A.PUTIN_DTE between :I_PUTIN_DTE_F and :I_PUTIN_DTE_T')
    Left = 136
    Top = 200
  end
  object CDSet1107: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DMD_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'YR'
        Size = -1
        Value = Null
      end
      item
        Name = 'SEQ_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'SEQ_T'
        Size = -1
        Value = Null
      end
      item
        Name = 'DTE_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'DTE_T'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'
      
        #9'  A.DMD_CLS || '#39'-'#39' || A.DEPT_CD || '#39'-'#39' || A.YR || '#39'-'#39' || conver' +
        't(char, A.SEQ) '#9'DmdNum,'
      #9'  A.RECE_DEPT_CD'#9#9#9#9'ReceDeptCd,'
      #9'  A.DMD_DTE'#9#9#9#9'DmdDte,'
      #9'  E.DEPT_NM'#9#9#9#9'ReceDept,'
      #9'  B.ASSET_CLS'#9#9#9#9'AssetCls,'
      #9'  B.MTR_CD'#9#9#9#9'MtrCd,'
      #9'  B.MTR_SUBCD'#9#9#9#9'MtrSubCd,'
      #9' B.DMD_QTY'#9#9#9#9'DmdQty,'
      #9' isnull(B.TOUT_ACCU_QTY, 0)'#9#9#9'ToutAccuQty,'
      #9'  C.MTR_NM_KOR'#9#9#9#9'MtrKor,'
      #9'  C.MTR_NM_ENG2'#9#9#9#9'MtrEng,'
      #9'  C.SZ'#9#9#9#9#9'Sz,'
      #9'  C.UNT'#9#9#9#9#9'Unt,'
      #9' D.B_M_STCK_QTY'#9#9#9#9'CurrQty,'
      #9'  '#39#39#9#9#9#9#9'ToutDte'
      'from'
      #9'GEREQCMT A, GEREQDET B, GEMTCDIT C, GEUSDLDT D, CCDEPART E'
      'where'
      #9'B.DMD_CLS      = A.DMD_CLS'
      '    and B.DEPT_CD      = A.DEPT_CD'
      '    and B.YR           = A.YR'
      '    and B.SEQ          = A.SEQ'
      '    and E.DEPT_CD      = A.RECE_DEPT_CD'
      '    and C.ASSET_CLS    = B.ASSET_CLS'
      '    and C.MTR_CD       = B.MTR_CD'
      '    and C.MTR_SUBCD    = B.MTR_SUBCD'
      '    and C.BUY_REQ_YN   = '#39'Y'#39
      '    and D.USE_DEPT_CD  = A.DEPT_CD'
      '    and D.MANA_DEPT_CD = C.MGT_DEPT'
      '    and D.ASSET_CLS    = B.ASSET_CLS'
      '    and D.MTR_CD       = B.MTR_CD'
      '    and D.MTR_SUBCD    = B.MTR_SUBCD'
      '    and D.DTE          = '
      #9#9'(select'#9'max(E.DTE)'
      #9#9' from'#9'GEUSDLDT E'
      #9#9' where'
      #9#9' '#9'E.USE_DEPT_CD  = A.DEPT_CD'
      #9#9'    and E.MANA_DEPT_CD = C.MGT_DEPT'
      #9#9'    and E.ASSET_CLS    = B.ASSET_CLS'
      #9#9'    and E.MTR_CD       = B.MTR_CD'
      #9#9'    and E.MTR_SUBCD    = B.MTR_SUBCD'
      #9#9'    and E.DTE          <= A.DMD_DTE'
      #9#9')'
      '    and A.DMD_CLS like :DMD_CLS'
      '    and A.DEPT_CD like :DEPT_CD'
      '    and A.YR      like :YR'
      '    and A.SEQ between :SEQ_F and :SEQ_T'
      '    and A.DMD_DTE between :DTE_F and :DTE_T'
      
        '    order by  C.MTR_NM_KOR, A.DMD_CLS, A.DEPT_CD, A.YR, A.SEQ, B' +
        '.LINE_NO')
    Left = 194
    Top = 200
  end
  object CDSet4502: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_ACCTF'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_ACCTT'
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
      #9'  A.SUB_DOC_NO,'
      #9'  A.PUTIN_DTE,'
      #9' A.MTR_CNT,'
      #9' B.PUTIN_MONY,'
      #9'  C.MTR_NM_KOR,'
      #9'  C.MTR_NM_ENG2,'
      #9'  C.ACCT_CD,'
      #9'  C.VENDOR_CD,'
      #9'  D.VENDOR_NM,'
      #9'  E.ACCT_NM'
      'from'
      #9'GEMDPICT A, GEMDPIDT B, GEMTCDIT C, GEVNDIFT D, GCCACCTT E'
      'where'
      #9'B.PUTIN_CLS    = A.PUTIN_CLS'
      '    and B.DEPT_CD      = A.DEPT_CD'
      '    and B.YR           = A.YR'
      '    and B.SEQ          = A.SEQ'
      '    and C.ASSET_CLS    = B.ASSET_CLS'
      '    and C.MTR_CD       = B.MTR_CD'
      '    and C.MTR_SUBCD    = B.MTR_SUBCD'
      '    and C.BUY_REQ_YN = '#39'Y'#39
      '    and D.VENDOR_CD(+) = C.VENDOR_CD'
      '    and E.ACCT_CD      = C.ACCT_CD'
      '    and C.ACCT_CD between :I_ACCTF and :I_ACCTT'
      '    and A.DEPT_CD      = :I_DEPT_CD'
      '    and A.PUTIN_DTE between :I_PUTIN_DTE_F and :I_PUTIN_DTE_T')
    Left = 249
    Top = 141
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
      ' select'
      '           MTR_FRCT_CLS,'
      '           MTR_FRCT_NM'
      '   FROM'
      '        GESTMTST'
      '  WHERE'
      '        MTR_FRCT_CLS = :I_MTR_FRCT_CLS')
    Left = 240
    Top = 200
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
      '   FROM'
      '        GESTMTST'
      '  WHERE'
      '        MGT_DEPT = :I_MGT_DEPT'
      '  ORDER BY MGT_DEPT, MTR_FRCT_CLS')
    Left = 289
    Top = 200
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 63
    Top = 16
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 63
    Top = 141
  end
  object DSCCDept: TDataSource
    DataSet = CDCCDept
    Left = 63
    Top = 267
  end
  object DSDept: TDataSource
    DataSet = CDDept
    Left = 63
    Top = 330
  end
  object DSTact: TDataSource
    DataSet = CDTact
    Left = 63
    Top = 393
  end
  object DSAcctNM: TDataSource
    DataSet = CDAcctNM
    Left = 63
    Top = 456
  end
  object DS178: TDataSource
    DataSet = CDS178
    Left = 63
    Top = 204
  end
  object DSMaker: TDataSource
    DataSet = CDMaker
    Left = 63
    Top = 78
  end
  object CDS_Unit: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'USE_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'MTR_SUBCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select  UNT'
      'From GEUSDSTT'
      'Where USE_DEPT_CD  = :USE_DEPT_CD'
      '  And ASSET_CLS    = :ASSET_CLS'
      '  And MTR_CD       = :MTR_CD'
      '  And MTR_SUBCD    = :MTR_SUBCD')
    Left = 288
    Top = 376
  end
end
