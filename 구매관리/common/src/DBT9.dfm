object DM9: TDM9
  OldCreateOrder = False
  Left = 589
  Top = 237
  Height = 482
  Width = 371
  object CDSet_OnlyMgtDept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'select distinct'#9'MGT_DEPT_CD'
      'from GEMGTACT')
    Left = 80
    Top = 24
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
      'Select DEPT_CD,'
      '       DEPT_NM'
      'from CCDEPART'
      'Where  DEPT_CD like :DEPTCD || '#39'%'#39
      '')
    Left = 152
    Top = 88
  end
  object CDSet_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select  DEPT_CD, '
      '           DEPT_NM'
      'from CCDEPART'
      'order by DEPT_CD'
      '')
    Left = 152
    Top = 152
  end
  object CDSET_ACC: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DEPTCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select ACCT_CD'
      'from GEMGTACT'
      'Where MGT_DEPT_CD = :DEPTCD')
    Left = 152
    Top = 200
  end
  object DS_OnlyMgtDept: TDataSource
    DataSet = CDSet_OnlyMgtDept
    Left = 201
    Top = 21
  end
  object DS_Eqal: TDataSource
    DataSet = CDSet_Eqal
    Left = 200
    Top = 80
  end
  object DS_Dept: TDataSource
    DataSet = CDSet_Dept
    Left = 200
    Top = 137
  end
  object DS_ACC: TDataSource
    DataSet = CDSET_ACC
    Left = 202
    Top = 200
  end
  object ADOQuery1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'DEPTCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select DEPT_CD,'
      '       DEPT_NM'
      'from CCDEPART'
      'Where  DEPT_CD = :DEPTCD')
    Left = 64
    Top = 200
  end
end
