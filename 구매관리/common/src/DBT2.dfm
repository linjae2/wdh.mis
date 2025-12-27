object DM2: TDM2
  OldCreateOrder = True
  Left = 354
  Top = 213
  Height = 568
  Width = 425
  object CDSet0: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select  CODEGUBN,'
      '        CCD,'
      '        CODNAME,'
      '        ETC      '
      'from   CCCODEST')
    Left = 40
    Top = 32
  end
  object CDSet01: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select  ACCT_CD, '
      '        ACCT_NM        '
      'from   GCCACCTT')
    Left = 40
    Top = 88
  end
  object CDSet02: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGT_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select  A.MGT_DEPT_CD,'
      '         A.ACCT_CD,'
      '         B.ACCT_NM'
      '   from'
      #9'GEMGTACT A, GCCACCTT B'
      '  where'
      '        A.ACCT_CD     = B.ACCT_CD'
      '    and A.MGT_DEPT_CD = :I_MGT_DEPT_CD')
    Left = 40
    Top = 136
  end
  object CDSet03: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select  A.MGT_DEPT MGT_DEPT_CD,  '#9
      #9' A.STR_MTR ASSET_SMTR,        '
      #9' A.STR_MTR ASSET_EMTR,'
      #9' B.DEPT_NM MGT_DEPT_NM'
      '   from'
      #9'GEMGTMFT A, CCDEPART B'
      '  where '
      '        A.MGT_DEPT = B.DEPT_CD')
    Left = 40
    Top = 192
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'MAKER_CD,  '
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
      #9'GEMANCOT'
      '  order by 1')
    Left = 40
    Top = 248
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
      end>
    SQL.Strings = (
      ' select '#9'MGT_DEPT,'
      #9#9'ACCT_CD,'
      #9#9'MTR_NM_KOR,'
      #9#9'SZ,'
      #9#9'UNT'
      '   from'
      '        GEMTCDIT'
      '  where '
      '       (ASSET_CLS          = :I_ASSET_CLS)'
      '   and (MTR_CD             = :I_MTR_CD)'
      '   and (MTR_SUBCD          = :I_MTR_SUBCD)'
      '   and (BUY_REQ_YN         = '#39'Y'#39')')
    Left = 40
    Top = 304
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DEPTCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select   DEPT_CD, '
      '         DEPT_NM'
      'from    CCDEPART'
      'Where   DEPT_CD  = :DEPTCD '
      'And     GAR_DTE IS NULL')
    Left = 40
    Top = 360
  end
  object CDS_Maker: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'MAKER_CD,  '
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
      #9'GEMANCOT'
      '  order by 1')
    Left = 192
    Top = 32
  end
  object CDS_Vend: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'VENDOR_CD,'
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
    Left = 192
    Top = 88
  end
  object CDS_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select    DEPT_CD, '
      '          DEPT_NM'
      'from   CCDEPART'
      'Where  GAR_DTE IS NULL'
      'order  by DEPT_CD')
    Left = 192
    Top = 136
  end
  object CDS_MgtDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select Distinct'
      '         A.MGT_DEPT_CD,'
      '         B.DEPT_NM'
      '   from'
      #9'GEMGTACT A, CCDEPART B'
      '  Where'
      '        A.MGT_DEPT_CD = B.DEPT_CD')
    Left = 192
    Top = 192
  end
  object CDS_MgtMaker: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGT_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '#9'A.MGT_DEPT_CD,'
      #9#9'A.MAKER_CD A_MAKER_CD,'
      #9#9'B.MAKER_NM'
      '   from'
      #9'GEMDMKRT A, GEMANCOT B'
      '  Where '
      '        A.MAKER_CD = B.MAKER_CD'
      '--   And  A.MGT_DEPT_CD = :I_MGT_DEPT_CD')
    Left = 192
    Top = 248
  end
  object CDS_MgtVend: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MANA_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select'#9#9'A.VENDOR_CD,'
      #9#9'A.VENDOR_NM,'
      #9#9'B.MANA_DEPT_CD'
      '   from'
      #9'GEVNDIFT A, GEMDVNDT B'
      '  Where '
      '        B.VENDOR_CD    = A.VENDOR_CD'
      '    And B.MANA_DEPT_CD = :I_MANA_DEPT_CD')
    Left = 192
    Top = 304
  end
  object DS0: TDataSource
    DataSet = CDSet0
    Left = 88
    Top = 32
  end
  object DS01: TDataSource
    DataSet = CDSet01
    Left = 88
    Top = 88
  end
  object DS02: TDataSource
    DataSet = CDSet02
    Left = 86
    Top = 136
  end
  object DS03: TDataSource
    DataSet = CDSet03
    Left = 88
    Top = 192
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 86
    Top = 248
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 86
    Top = 304
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 86
    Top = 363
  end
  object DS_MgtVend: TDataSource
    DataSet = CDS_MgtVend
    Left = 268
    Top = 304
  end
  object DS_MgtMaker: TDataSource
    DataSet = CDS_MgtMaker
    Left = 268
    Top = 248
  end
  object DS_MgtDept: TDataSource
    DataSet = CDS_MgtDept
    Left = 268
    Top = 192
  end
  object DS_Dept: TDataSource
    Left = 268
    Top = 136
  end
  object DS_Vend: TDataSource
    DataSet = CDS_Vend
    Left = 272
    Top = 88
  end
  object DS_Maker: TDataSource
    DataSet = CDS_Maker
    Left = 272
    Top = 32
  end
end
