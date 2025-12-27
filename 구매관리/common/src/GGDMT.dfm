object GGDMS: TGGDMS
  OldCreateOrder = False
  OnCreate = GGDMSCreate
  Left = 405
  Top = 130
  Height = 515
  Width = 658
  object DS_B: TDataSource
    DataSet = CDSet_B
    Left = 80
    Top = 8
  end
  object DS_CHK: TDataSource
    DataSet = CDSET_CHK
    Left = 85
    Top = 112
  end
  object DS_CHKDTE: TDataSource
    DataSet = CDSET_CHKDTE
    Left = 285
    Top = 10
  end
  object DS_PRE: TDataSource
    DataSet = CDSET_PRE
    Left = 282
    Top = 71
  end
  object DS_DEPT: TDataSource
    DataSet = CDSET_DEPT
    Left = 88
    Top = 168
  end
  object DS_PS: TDataSource
    DataSet = CDSET_PS
    Left = 90
    Top = 229
  end
  object DS_1040_02: TDataSource
    DataSet = CDSET_1040_02
    Left = 112
    Top = 408
  end
  object DS_RCHK: TDataSource
    DataSet = CDSET_RCHK
    Left = 285
    Top = 124
  end
  object DS_1040_04: TDataSource
    DataSet = CDSET_1040_04
    Left = 88
    Top = 320
  end
  object DS_USER: TDataSource
    DataSet = CDSET_USER
    Left = 288
    Top = 184
  end
  object DS_USE: TDataSource
    DataSet = CDSET_USE
    Left = 288
    Top = 248
  end
  object DS1: TDataSource
    DataSet = CDSET1
    Left = 288
    Top = 304
  end
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis1;Password' +
      '=mis123;User ID=mis;Data Source=mis;Persist Security Info=True'
    DefaultDatabase = 'mis1'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 544
    Top = 16
  end
  object CDSet_B: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_MGTNO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MGTDEPT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'
      ' A.MGTNO           MGTNO,'
      ' B.ACQ_DTE         ACQ_DTE,'
      ' B.MODEL_NM        MODEL_NM,'
      ' B.SZ              SZ,'
      ' A.ACCT_CD         ACCT_CD,'
      ' A.ASSET_OPER_DEPT ASSET_OPER_DEPT,'
      ' E.DEPT_NM         DEPT_NM,'
      ' A.POS_CD          POS_CD,'
      ' B.ACQ_PRC         ACQ_PRC,'
      ' A.ASSET_FRCT_CD   ASSET_FRCT_CD,'
      ' B.ASSET_ACQ_CD    ASSET_ACQ_CD,'
      ' B.MAKER_CD        MAKER_CD,'
      ' B.SERIAL_NO       SERIAL_NO,'
      ' B.VENDOR_CD       VENDOR_CD,'
      ' C.MAKER_NM        MAKER_NM,'
      ' D.VENDOR_NM       VENDOR_NM'
      'from  GCFXASTT A, GCFXASDT B, GEMANCOT C, GEVNDIFT D, CCDEPART E'
      'WHERE   A.MGTNO      = B.MGTNO'
      '  and   B.MAKER_CD   *= C.MAKER_CD'
      '  and   B.VENDOR_CD  *= D.VENDOR_CD'
      '  and   A.ASSET_OPER_DEPT *= E.DEPT_CD'
      
        '  and   B.SEQNO = (select MIN(SEQNO) from GCFXASDT where MGTNO =' +
        ' B.MGTNO)'
      '  and   A.MGTNO = :I_MGTNO'
      '  and   A.ACCT_CD IN (select ACCT_CD from GGEQDPTT'
      '                                  where MGTDEPT = :I_MGTDEPT)')
    Left = 8
    Top = 8
  end
  object CDSET_CHK: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_MGTNO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MGTDEPT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'
      ' A.MGTNO           MGTNO,'
      ' B.ACQ_DTE         ACQ_DTE,'
      ' B.MODEL_NM        MODEL_NM,'
      ' B.SZ              SZ,'
      ' A.ACCT_CD         ACCT_CD,'
      ' A.ASSET_OPER_DEPT ASSET_OPER_DEPT,'
      ' E.DEPT_NM         DEPT_NM,'
      ' A.POS_CD          POS_CD,'
      ' B.ACQ_PRC         ACQ_PRC,'
      ' A.ASSET_FRCT_CD   ASSET_FRCT_CD,'
      ' B.ASSET_ACQ_CD    ASSET_ACQ_CD,'
      ' B.MAKER_CD        MAKER_CD,'
      ' B.SERIAL_NO       SERIAL_NO,'
      ' B.VENDOR_CD       VENDOR_CD,'
      ' C.MAKER_NM        MAKER_NM,'
      ' D.VENDOR_NM       VENDOR_NM'
      'from  GCFXASTT A, GCFXASDT B, GEMANCOT C, GEVNDIFT D, CCDEPART E'
      'WHERE   A.MGTNO      = B.MGTNO'
      '  and   B.MAKER_CD   *= C.MAKER_CD'
      '  and   B.VENDOR_CD  *= D.VENDOR_CD'
      '  and   A.ASSET_OPER_DEPT *= E.DEPT_CD'
      
        '  and   B.SEQNO = (select MIN(SEQNO) from GCFXASDT where MGTNO =' +
        ' B.MGTNO)'
      '  and   A.MGTNO = :I_MGTNO'
      '  and   A.ACCT_CD IN (select ACCT_CD from GGEQDPTT'
      '                                  where MGTDEPT = :I_MGTDEPT)')
    Left = 16
    Top = 112
  end
  object CDSET_DEPT: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_DEPTCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select DEPT_CD,DEPT_NM'
      'from CCDEPART'
      'Where DEPT_CD like :I_DEPTCD'
      'Order By DEPT_CD')
    Left = 16
    Top = 168
  end
  object CDSET_PS: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select  ID, NM'
      'from  GAINSAMV'
      'Where  ID like :I_ID')
    Left = 16
    Top = 224
  end
  object CDSET_1040_04: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_EQUIP_MGTNO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_CHK_SCHDTE'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select EQUIP_MGTNO,CHK_SCHDTE,CHK_DTE'
      'from GGPRCOMT'
      'where EQUIP_MGTNO = :I_EQUIP_MGTNO'
      '  and CHK_SCHDTE like :I_CHK_SCHDTE'
      '  and CHK_DTE In(Null,'#39#39')')
    Left = 24
    Top = 328
  end
  object CDSET_1040_02: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_EQUIP_MGTNO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_CHK_DTE'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select distinct EQUIP_MGTNO,CHK_DTE'
      'from GGPRCOMT'
      'where EQUIP_MGTNO = :I_EQUIP_MGTNO'
      '  and CHK_DTE like :I_CHK_DTE'
      '  and not CHK_DTE is null')
    Left = 16
    Top = 408
  end
  object CDSET_CHKDTE: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_CHK_SCHDTE'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MGTDEPT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select A.EQUIP_MGTNO      EQUIP_MGTNO,'
      '       D.MODEL_NM         MODEL_NM,'
      '       B.ASSET_OPER_DEPT  ASSET_OPER_DEPT,'
      '       C.DEPT_NM          DEPT_NM,'
      '       A.CHK_DTE          CHK_DTE,'
      '       A.REMK             REMK,'
      '       A.WKMA_1           WKMA_1,'
      '       A.WKMA_2           WKMA_2,'
      '       A.WKMA_3           WKMA_3,'
      '       IsNull(A.WKHR_1,0)    WKHR_1,'
      '       IsNull(A.WKHR_2,0)    WKHR_2,'
      '       IsNull(A.WKHR_3,0)    WKHR_3'
      'from GGPRCOMT A, GCFXASTT B, CCDEPART C, GCFXASDT D'
      'where A.EQUIP_MGTNO = B.MGTNO'
      '  and B.MGTNO = D.MGTNO'
      '  and D.SEQNO = 1'
      '  and B.ASSET_OPER_DEPT *= C.DEPT_CD'
      '  and CHK_SCHDTE = :I_CHK_SCHDTE'
      '  and B.ACCT_CD IN (select ACCT_CD from GGEQDPTT'
      '                     where MGTDEPT = :I_MGTDEPT)')
    Left = 216
    Top = 8
  end
  object CDSET_PRE: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_EQUIP_MGTNO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_CHK_SCHDTE'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select EQUIP_MGTNO = A.EQUIP_MGTNO,'
      '       CHK_SCHDTE  = A.CHK_SCHDTE ,'
      '       PM_CD       = A.PM_CD,'
      '       CODNAME     = B.CODNAME,'
      '       CHK_RSLT    = A.CHK_RSLT,'
      '       LINE_NO     =  '#39' '#39
      'from GGPRDETT A,CCCODEST B'
      'where A.PM_CD = B.CCD'
      ' and B.CODEGUBN    = :I_CODEGUBN'
      ' and A.EQUIP_MGTNO = :I_EQUIP_MGTNO'
      ' and A.CHK_SCHDTE  = :I_CHK_SCHDTE')
    Left = 216
    Top = 72
  end
  object CDSET_RCHK: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_EQUIP_MGTNO'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_EQUIP_MGTNO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select CHK_SCHDTE'
      ' from GGPRCOMT'
      ' where CHK_SCHDTE = (select min(CHK_SCHDTE)'
      '                          from GGPRCOMT'
      
        '                         where CHK_SCHDTE >= Convert(VarChar(10)' +
        ',GetDate(),112)'
      '                         and   EQUIP_MGTNO = :I_EQUIP_MGTNO)'
      'and EQUIP_MGTNO =  :I_EQUIP_MGTNO')
    Left = 216
    Top = 128
  end
  object CDSET_USER: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select  WKPERS  ID, TRT_DEPT  DEPT_CD '
      'from CCUSERMT'
      'where WKPERS  =  :I_ID')
    Left = 216
    Top = 184
  end
  object CDSET_USE: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' Select A.DEPT_CD DEPT_CD,'
      '        A.DEPT_NM DEPT_NM'
      ' from CCDEPART A'
      ' ORDER BY DEPT_NM'
      '')
    Left = 216
    Top = 248
  end
  object CDSET1: TADOQuery
    Connection = ADOConnection1
    Parameters = <
      item
        Name = 'I_WKPERS'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select WKPERS,TRT_DEPT'
      'from CCUSERMT'
      'where WKPERS = :I_WKPERS')
    Left = 216
    Top = 304
  end
  object CDSet_Cloned1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 536
    Top = 152
  end
  object CDSet_Cloned: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 536
    Top = 208
  end
  object CDSET_PRE1: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_EQUIP_MGTNO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select '
      '     A.EQUIP_MGTNO  EQUIP_MGTNO,'
      '     A.PM_CD        PM_CD,            '
      '     B.CODNAME      CODNAME,'
      '     A.EDIT_ID      EDIT_ID'
      ' '
      '  from  GGPRSTNT A, CCCODEST B '
      '  WHERE    A.PM_CD = B.CCD'
      '    AND    B.CODEGUBN = :I_CODEGUBN'
      '    AND    A.EQUIP_MGTNO = :I_EQUIP_MGTNO ')
    Left = 352
    Top = 80
  end
  object CDSET_DEPT_1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'Select DEPT_CD,DEPT_NM'
      'from CCDEPART')
    Left = 272
    Top = 392
  end
end
