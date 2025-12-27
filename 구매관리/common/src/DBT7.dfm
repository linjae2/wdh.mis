object DM7: TDM7
  OldCreateOrder = True
  OnCreate = DM7Create
  Left = 191
  Top = 73
  Height = 380
  Width = 213
  object CDS_Vend: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MANA_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select A.VENDOR_CD,A.VENDOR_NM,B.MANA_DEPT_CD'
      'from GEVNDIFT A, GEMDVNDT B'
      '  Where B.VENDOR_CD = A.VENDOR_CD'
      '   And  B.MANA_DEPT_CD = :I_MANA_DEPT_CD')
    Left = 40
    Top = 16
  end
  object CDSet_Vendor: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_VENDOR_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select VENDOR_CD,'
      #9'VENDOR_NM,'
      #9'REG_DEPT_CD,'
      #9'REG_USR,'
      #9'REGDTE,'
      #9'VALID,'
      #9'BIZSNO,'
      #9'PRESI,'
      #9'ADDR,'
      #9'ZIPCODE,'
      #9'PHONE1,'
      #9'PHONE2,'
      #9'FAX1,'
      #9'FAX2,'
      #9'BIZ_CLS,'
      #9'BIZ_TYPE,'
      #9'EMAIL,'
      #9'VENDOR_CLS_CD,'
      #9'CHK1_YN,'
      #9'CHK2_YN,'
      #9'ACCNO,'
      #9'BNK_CD,'
      #9'SVG_OWNR,'
      #9'OLD_VENDOR_CD'
      'from GEVNDIFT'
      'where VENDOR_CD = :I_VENDOR_CD')
    Left = 40
    Top = 64
  end
  object CDS_Cds: TADOQuery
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
      'Select CODEGUBN,'
      '       CCD,'
      '       CODNAME,'
      '       ETC'
      'from CCCODEST'
      'where CODEGUBN = :I_CODEGUBN'
      'and   CCD      = :I_CCD')
    Left = 40
    Top = 120
  end
  object CDDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select Distinct'
      '       B.DEPT_CD,'
      '       B.DEPT_NM'
      'from GEMGTMFT A, CCDEPART B'
      'Where A.MGT_DEPT  = B.DEPT_CD'
      'And   B.GAR_DTE  IS NULL')
    Left = 40
    Top = 168
  end
  object CDAcctNM: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGT_DEPT_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select A.MGT_DEPT_CD,'
      '       A.ACCT_CD,'
      '       B.ACCT_NM'
      'from GEMGTACT A, GCCACCTT B'
      'where A.ACCT_CD   = B.ACCT_CD'
      'and A.MGT_DEPT_CD = :I_MGT_DEPT_CD')
    Left = 40
    Top = 224
  end
  object DS_Vend: TDataSource
    DataSet = CDS_Vend
    Left = 97
    Top = 16
  end
  object DS_Vendor: TDataSource
    DataSet = CDSet_Vendor
    Left = 97
    Top = 64
  end
  object DSDept: TDataSource
    DataSet = CDDept
    Left = 96
    Top = 168
  end
  object DSAcctNM: TDataSource
    DataSet = CDAcctNM
    Left = 94
    Top = 224
  end
end
