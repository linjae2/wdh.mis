object DM4: TDM4
  OldCreateOrder = False
  Left = 282
  Top = 157
  Height = 496
  Width = 527
  object CDSet_IdDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT TRT_DEPT DEPT_CD'#9'   '
      'FROM CCUSERMT'
      'WHERE WKPERS = :I_WKPERS')
    Left = 400
    Top = 78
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
      'SELECT'#9'VENDOR_NM'
      'FROM GEVNDIFT'
      'WHERE VENDOR_CD =  :I_VENDOR_CD')
    Left = 400
    Top = 133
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
      'SELECT'#9'MAKER_CD,MAKER_NM'
      'FROM GEMANCOT'
      'WHERE MAKER_CD = :I_MAKER_CD')
    Left = 400
    Top = 187
  end
  object CDSet_MgtQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select distinct MGT_DEPT'
      'from GEMTCDIT'
      'Where BUY_REQ_YN  = '#39'Y'#39'  ')
    Left = 400
    Top = 242
  end
  object CDSet_onlyMgtDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select distinct MGT_DEPT_CD'
      'from GEMGTACT')
    Left = 400
    Top = 297
  end
  object CDPrc: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select distinct MGT_DEPT_CD'
      'from GEMGTACT')
    Left = 400
    Top = 24
  end
  object CDSet_VendorNm: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select  VENDOR_CD,VENDOR_NM'
      'from GEVNDIFT')
    Left = 222
    Top = 24
  end
  object CDSet_Eqal: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'deptnm_p||'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select DEPT_CD,DEPT_NM'
      'from CCDEPART'
      'where  DEPT_NM like :deptnm_p|| '#39'%'#39)
    Left = 222
    Top = 78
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
      'Select  A.CCD,A.CODNAME'
      'from CCCODEST A, CCCODELT B'
      'Where    A.CODEGUBN = B.CODEGUBN'
      '  And  B.CLASS = '#39'G'#39' '
      '  And  A.CODEGUBN = :I_CODEGUBN'
      '  And  A.CCD = :I_CCD')
    Left = 222
    Top = 133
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
      'Select  A.CCD,A.CODNAME'
      'from  CCCODEST A, CCCODELT B'
      'Where  A.CODEGUBN = B.CODEGUBN'
      '   And   B.CLASS = '#39'G'#39' '
      '   And   A.CODEGUBN = :I_CODEGUBN'
      '   And   A.CODNAME LIKE :I_CODNAME')
    Left = 222
    Top = 187
  end
  object CDTact: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select distinct A.MGT_DEPT_CD,B.DEPT_NM'
      'from GEMGTACT A, CCDEPART B'
      'where B.DEPT_CD = A.MGT_DEPT_CD')
    Left = 222
    Top = 297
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
      'select A.ACCT_CD, B.ACCT_NM'
      'from GEMGTACT A, GCCACCTT B'
      'where B.ACCT_CD  = A.ACCT_CD'
      '    and A.MGT_DEPT_CD = :I_MGT_DEPT_CD')
    Left = 222
    Top = 242
  end
  object CDSet_MGT_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select  distinct A.MGT_DEPT,B.DEPT_NM,C.STR_MTR'
      'from GEMTCDIT A, CCDEPART B, GEMGTMFT C'
      'where   A.MGT_DEPT = B.DEPT_CD'
      '  And   A.MGT_DEPT = C.MGT_DEPT'
      '  And   A.BUY_REQ_YN   = '#39'Y'#39' ')
    Left = 56
    Top = 24
  end
  object CDSet_ACCT_CD: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'mgtdeptcd_p'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT MGT_DEPT_CD,ACCT_CD'
      'FROM GEMGTACT'
      'WHERE MGT_DEPT_CD = :mgtdeptcd_p')
    Left = 56
    Top = 78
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
      'select  A.VENDOR_CD,A.VENDOR_NM,B.MANA_DEPT_CD'
      'from GEVNDIFT A, GEMDVNDT B'
      '  Where B.VENDOR_CD = A.VENDOR_CD'
      '   And  B.MANA_DEPT_CD = :I_MANA_DEPT_CD')
    Left = 56
    Top = 133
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
      'select A.MGT_DEPT_CD,A.MAKER_CD,B.MAKER_NM'
      'from GEMDMKRT A, GEMANCOT B'
      '  Where A.MAKER_CD = B.MAKER_CD'
      '   And  A.MGT_DEPT_CD = :I_MGT_DEPT_CD')
    Left = 56
    Top = 188
  end
  object CDSet_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select DEPT_CD DEPT_CD, DEPT_NM DEPT_NM'
      'from  CCDEPART')
    Left = 56
    Top = 242
  end
  object CDSet_Maker_Nm: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select MAKER_CD,MAKER_NM'
      'from GEMANCOT')
    Left = 56
    Top = 297
  end
  object CDSet_IDNM: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select ID,NM'
      'from GAINSAMT')
    Left = 56
    Top = 352
  end
  object DS_MGT_Dept: TDataSource
    DataSet = CDSet_MGT_Dept
    Left = 139
    Top = 24
  end
  object DS_ACCT_CD: TDataSource
    DataSet = CDSet_ACCT_CD
    Left = 139
    Top = 78
  end
  object DS_Vendor: TDataSource
    DataSet = CDSet_Vendor
    Left = 139
    Top = 133
  end
  object DS_Maker: TDataSource
    DataSet = CDSet_Maker
    Left = 139
    Top = 188
  end
  object DS_Dept: TDataSource
    DataSet = CDSet_Dept
    Left = 139
    Top = 242
  end
  object DS_Maker_Nm: TDataSource
    DataSet = CDSet_Maker_Nm
    Left = 139
    Top = 297
  end
  object DS_IDNM: TDataSource
    DataSet = CDSet_IDNM
    Left = 139
    Top = 352
  end
  object DSAcctNM: TDataSource
    DataSet = CDAcctNM
    Left = 305
    Top = 242
  end
  object DSTact: TDataSource
    DataSet = CDTact
    Left = 305
    Top = 297
  end
  object DS_CdNmQry: TDataSource
    DataSet = CDSet_CdNmQry
    Left = 305
    Top = 187
  end
  object DS_CdQry: TDataSource
    DataSet = CDSet_CdQry
    Left = 305
    Top = 133
  end
  object DS_Eqal: TDataSource
    DataSet = CDSet_Eqal
    Left = 305
    Top = 78
  end
  object DS_VendorNm: TDataSource
    DataSet = CDSet_VendorNm
    Left = 305
    Top = 24
  end
end
