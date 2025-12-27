object GC9000S: TGC9000S
  Left = 52
  Top = 90
  BorderStyle = bsNone
  Caption = 'GC9000 - 계정과목관리'
  ClientHeight = 588
  ClientWidth = 950
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 950
    Height = 63
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 40
      Top = 11
      Width = 70
      Height = 13
      Caption = '신계정코드'
    end
    object Label3: TLabel
      Left = 245
      Top = 11
      Width = 70
      Height = 13
      Caption = '구계정코드'
    end
    object Label5: TLabel
      Left = 40
      Top = 37
      Width = 70
      Height = 13
      Caption = '계      정'
      Visible = False
    end
    object Label6: TLabel
      Left = 301
      Top = 37
      Width = 14
      Height = 13
      Caption = '관'
      Visible = False
    end
    object Label7: TLabel
      Left = 459
      Top = 37
      Width = 14
      Height = 13
      Caption = '항'
      Visible = False
    end
    object Label8: TLabel
      Left = 586
      Top = 37
      Width = 14
      Height = 13
      Caption = '목'
      Visible = False
    end
    object Label9: TLabel
      Left = 712
      Top = 37
      Width = 28
      Height = 13
      Caption = '세목'
      Visible = False
    end
    object CBox1: TComboBox
      Left = 112
      Top = 34
      Width = 89
      Height = 21
      ImeName = '한국어(한글)'
      ItemHeight = 13
      TabOrder = 0
      Text = 'CBox1'
      Visible = False
    end
    object CBox2: TComboBox
      Left = 317
      Top = 34
      Width = 97
      Height = 21
      ImeName = '한국어(한글)'
      ItemHeight = 13
      TabOrder = 1
      Text = 'CBox2'
      Visible = False
    end
    object CBox3: TComboBox
      Left = 475
      Top = 34
      Width = 97
      Height = 21
      ImeName = '한국어(한글)'
      ItemHeight = 13
      TabOrder = 2
      Text = 'CBox3'
      Visible = False
    end
    object CBox4: TComboBox
      Left = 602
      Top = 34
      Width = 97
      Height = 21
      ImeName = '한국어(한글)'
      ItemHeight = 13
      TabOrder = 3
      Text = 'CBox4'
      Visible = False
    end
    object CBox5: TComboBox
      Left = 744
      Top = 34
      Width = 97
      Height = 21
      ImeName = '한국어(한글)'
      ItemHeight = 13
      TabOrder = 4
      Text = 'CBox5'
      Visible = False
    end
    object Edit1: TEdit
      Left = 112
      Top = 8
      Width = 65
      Height = 21
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 5
      OnKeyPress = Edit1KeyPress
    end
    object Edit2: TEdit
      Left = 317
      Top = 8
      Width = 65
      Height = 21
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 6
    end
    object BitBtnSel: TBitBtn
      Left = 857
      Top = 6
      Width = 85
      Height = 30
      Hint = '조건에 맞는 자료를 조회하고 없으면 신규등록할수 있습니다.'
      Caption = '조회(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 63
    Width = 950
    Height = 484
    Align = alClient
    TabOrder = 1
    object Label10: TLabel
      Left = 491
      Top = 71
      Width = 98
      Height = 13
      Caption = '차변 자금 코드'
    end
    object Label2: TLabel
      Left = 491
      Top = 291
      Width = 61
      Height = 13
      Caption = '입력항목'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 491
      Top = 376
      Width = 61
      Height = 13
      Caption = '관리항목'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 491
      Top = 22
      Width = 56
      Height = 13
      Caption = '기 표 명'
    end
    object Label23: TLabel
      Left = 732
      Top = 46
      Width = 56
      Height = 13
      Caption = '구 코 드'
    end
    object Label24: TLabel
      Left = 732
      Top = 71
      Width = 98
      Height = 13
      Caption = '대변 자금 코드'
    end
    object Label26: TLabel
      Left = 491
      Top = 46
      Width = 56
      Height = 13
      Caption = '계정코드'
    end
    object Label12: TLabel
      Left = 491
      Top = 202
      Width = 91
      Height = 13
      Caption = '예산관련항목'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 491
      Top = 110
      Width = 91
      Height = 13
      Caption = '결산관련항목'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 491
      Top = 428
      Width = 84
      Height = 13
      Caption = '차변대체계정'
    end
    object Label15: TLabel
      Left = 491
      Top = 452
      Width = 84
      Height = 13
      Caption = '대변대체계정'
    end
    object Label16: TLabel
      Left = 491
      Top = 229
      Width = 56
      Height = 13
      Caption = '편성구분'
    end
    object Label17: TLabel
      Left = 729
      Top = 229
      Width = 56
      Height = 13
      Caption = '배정방법'
    end
    object TreeView1: TTreeView
      Left = 1
      Top = 1
      Width = 476
      Height = 482
      Align = alLeft
      Indent = 19
      TabOrder = 0
      OnChange = TreeView1Change
      OnChanging = TreeView1Changing
      OnClick = TreeView1Click
    end
    object Panel4: TPanel
      Left = 640
      Top = 425
      Width = 282
      Height = 21
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 1
      object DBText1: TDBText
        Left = 1
        Top = 3
        Width = 264
        Height = 16
        Color = 14342874
        DataField = 'LuD_ACCT_CD'
        DataSource = DS1
        ParentColor = False
      end
    end
    object Panel5: TPanel
      Left = 640
      Top = 449
      Width = 282
      Height = 21
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 2
      object DBText2: TDBText
        Left = 3
        Top = 3
        Width = 261
        Height = 16
        Color = 14342874
        DataField = 'LuC_ACCT_CD'
        DataSource = DS1
        ParentColor = False
      end
    end
    object DBEdit2: TDBEdit
      Left = 552
      Top = 19
      Width = 383
      Height = 21
      DataField = 'ACCT_NM'
      DataSource = DS1
      ImeName = '한국어(한글)'
      MaxLength = 30
      TabOrder = 3
      OnExit = DBEdit2Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit1: TDBEdit
      Left = 552
      Top = 43
      Width = 161
      Height = 21
      DataField = 'ACCT_CD'
      DataSource = DS1
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 4
      OnExit = DBEdit1Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit3: TDBEdit
      Left = 792
      Top = 43
      Width = 143
      Height = 21
      DataField = 'OLD_CD'
      DataSource = DS1
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 592
      Top = 67
      Width = 122
      Height = 21
      DataSource = DS1
      ImeName = '한국어(한글)'
      TabOrder = 6
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object DBLookupComboBox2: TDBLookupComboBox
      Left = 832
      Top = 67
      Width = 103
      Height = 21
      DataSource = DS1
      ImeName = '한국어(한글)'
      TabOrder = 7
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox1: TDBCheckBox
      Left = 491
      Top = 132
      Width = 105
      Height = 17
      Caption = '입력계정여부'
      DataField = 'IN_ACCT_YN'
      DataSource = DS1
      TabOrder = 8
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnClick = DBCheckBox1Click
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox8: TDBCheckBox
      Left = 610
      Top = 132
      Width = 105
      Height = 17
      Caption = '감가상각여부'
      DataField = 'DPRC_YN'
      DataSource = DS1
      TabOrder = 9
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox14: TDBCheckBox
      Left = 729
      Top = 132
      Width = 121
      Height = 17
      Caption = '미정산계정여부'
      DataField = 'NOFX_ACCT_YN'
      DataSource = DS1
      TabOrder = 10
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox2: TDBCheckBox
      Left = 491
      Top = 154
      Width = 97
      Height = 17
      Caption = '대차대조표'
      DataField = 'BS_YN'
      DataSource = DS1
      TabOrder = 11
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox3: TDBCheckBox
      Left = 610
      Top = 154
      Width = 97
      Height = 17
      Caption = '손익계산서'
      DataField = 'PL_YN'
      DataSource = DS1
      TabOrder = 12
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox4: TDBCheckBox
      Left = 729
      Top = 154
      Width = 97
      Height = 17
      Caption = '현금흐름표'
      DataField = 'CFLOW_YN'
      DataSource = DS1
      TabOrder = 13
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox5: TDBCheckBox
      Left = 845
      Top = 154
      Width = 90
      Height = 17
      Caption = '잔액시산표'
      DataSource = DS1
      TabOrder = 14
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox03: TDBLookupComboBox
      Left = 550
      Top = 226
      Width = 155
      Height = 21
      DataField = 'BUD_CD'
      DataSource = DS1
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS03
      TabOrder = 15
      OnKeyPress = EnterKeyPress
    end
    object DBLookupComboBox3: TDBLookupComboBox
      Left = 790
      Top = 226
      Width = 143
      Height = 21
      DataField = 'BUD_CALC'
      DataSource = DS1
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS20
      TabOrder = 16
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox7: TDBCheckBox
      Left = 729
      Top = 252
      Width = 105
      Height = 17
      Caption = '예산합의여부'
      DataField = 'BUD_AGRE_YN'
      DataSource = DS1
      TabOrder = 17
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox6: TDBCheckBox
      Left = 491
      Top = 252
      Width = 105
      Height = 17
      Caption = '예산편성여부'
      DataField = 'BUD_CD'
      DataSource = DS1
      TabOrder = 18
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      Visible = False
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox9: TDBCheckBox
      Left = 491
      Top = 314
      Width = 100
      Height = 17
      Caption = '상대처'
      DataField = 'VENDOR_YN'
      DataSource = DS1
      TabOrder = 19
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox10: TDBCheckBox
      Left = 610
      Top = 314
      Width = 100
      Height = 17
      Caption = '은행'
      DataField = 'BNK_YN'
      DataSource = DS1
      TabOrder = 20
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox11: TDBCheckBox
      Left = 729
      Top = 314
      Width = 100
      Height = 17
      Caption = '계좌번호'
      DataField = 'ACCNO_YN'
      DataSource = DS1
      TabOrder = 21
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox12: TDBCheckBox
      Left = 845
      Top = 314
      Width = 100
      Height = 17
      Caption = '관리번호'
      DataField = 'MGTNO_YN'
      DataSource = DS1
      TabOrder = 22
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox13: TDBCheckBox
      Left = 491
      Top = 334
      Width = 100
      Height = 17
      Caption = '환율'
      DataField = 'EXC_RAT_YN'
      DataSource = DS1
      TabOrder = 23
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox15: TDBCheckBox
      Left = 610
      Top = 334
      Width = 100
      Height = 17
      Caption = '시작일자'
      DataField = 'SDTE_YN'
      DataSource = DS1
      TabOrder = 24
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBCheckBox16: TDBCheckBox
      Left = 729
      Top = 334
      Width = 100
      Height = 17
      Caption = '종료일자'
      DataField = 'EDTE_YN'
      DataSource = DS1
      TabOrder = 25
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox22: TDBLookupComboBox
      Left = 491
      Top = 397
      Width = 137
      Height = 21
      DataField = 'MGTITEM1_NM'
      DataSource = DS1
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS22
      TabOrder = 26
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox221: TDBLookupComboBox
      Left = 642
      Top = 397
      Width = 137
      Height = 21
      DataField = 'MGTITEM2_NM'
      DataSource = DS1
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS22
      TabOrder = 27
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox222: TDBLookupComboBox
      Left = 786
      Top = 397
      Width = 137
      Height = 21
      DataField = 'MGTITEM3_NM'
      DataSource = DS1
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS22
      TabOrder = 28
      OnKeyPress = EnterKeyPress
    end
    object DBEdit4: TDBEdit
      Left = 581
      Top = 425
      Width = 59
      Height = 21
      DataField = 'D_ACCT_CD'
      DataSource = DS1
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 29
      OnKeyPress = EnterKeyPress
    end
    object DBEdit5: TDBEdit
      Left = 581
      Top = 449
      Width = 59
      Height = 21
      DataField = 'C_ACCT_CD'
      DataSource = DS1
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 30
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 547
    Width = 950
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnUnd: TBitBtn
      Left = 685
      Top = 6
      Width = 85
      Height = 30
      Hint = '수정한 내용을 저장합니다.'
      Caption = '취소(&C)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnUndClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333333333333333333FFF33FF333FFF339993370733
        999333777FF37FF377733339993000399933333777F777F77733333399970799
        93333333777F7377733333333999399933333333377737773333333333990993
        3333333333737F73333333333331013333333333333777FF3333333333910193
        333333333337773FF3333333399000993333333337377737FF33333399900099
        93333333773777377FF333399930003999333337773777F777FF339993370733
        9993337773337333777333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtnSav: TBitBtn
      Left = 771
      Top = 6
      Width = 85
      Height = 30
      Hint = '수정한 내용을 저장합니다.'
      Caption = '저장(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnSavClick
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
    object BitBtnEnd: TBitBtn
      Left = 857
      Top = 6
      Width = 85
      Height = 30
      Hint = '작업을 종료합니다.'
      Caption = '종료(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object BitBtnNew: TBitBtn
      Left = 513
      Top = 6
      Width = 85
      Height = 30
      Hint = '수정한 내용을 저장합니다.'
      Caption = '추가(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnNewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtnDel: TBitBtn
      Left = 599
      Top = 6
      Width = 85
      Height = 30
      Hint = '수정한 내용을 저장합니다.'
      Caption = '삭제(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = BitBtnDelClick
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
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP9000_1'
    Left = 152
    Top = 145
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSet1ACCT_BLN: TIntegerField
      FieldName = 'ACCT_BLN'
    end
    object CDSet1LEVL: TIntegerField
      FieldName = 'LEVL'
    end
    object CDSet1ACCT1: TIntegerField
      FieldName = 'ACCT1'
    end
    object CDSet1ACCT2: TIntegerField
      FieldName = 'ACCT2'
    end
    object CDSet1ACCT3: TIntegerField
      FieldName = 'ACCT3'
    end
    object CDSet1ACCT4: TIntegerField
      FieldName = 'ACCT4'
    end
    object CDSet1ACCT5: TIntegerField
      FieldName = 'ACCT5'
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
    end
    object CDSet1VALID: TStringField
      FieldName = 'VALID'
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
    end
    object CDSet1UPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
    end
    object CDSet1UPDTPS: TStringField
      FieldName = 'UPDTPS'
    end
    object CDSet1OLD_CD: TStringField
      FieldName = 'OLD_CD'
    end
    object CDSet1CD_YN: TStringField
      FieldName = 'CD_YN'
    end
    object CDSet1D_MONY_CD: TStringField
      FieldName = 'D_MONY_CD'
    end
    object CDSet1C_MONY_CD: TStringField
      FieldName = 'C_MONY_CD'
    end
    object CDSet1BIL_CD: TStringField
      FieldName = 'BIL_CD'
    end
    object CDSet1SUP_ACCT_CD: TStringField
      FieldName = 'SUP_ACCT_CD'
    end
    object CDSet1IN_ACCT_YN: TStringField
      FieldName = 'IN_ACCT_YN'
    end
    object CDSet1BS_YN: TStringField
      FieldName = 'BS_YN'
    end
    object CDSet1PL_YN: TStringField
      FieldName = 'PL_YN'
    end
    object CDSet1CFLOW_YN: TStringField
      FieldName = 'CFLOW_YN'
    end
    object CDSet1TB_YN: TStringField
      FieldName = 'TB_YN'
    end
    object CDSet1BUD_CD: TStringField
      FieldName = 'BUD_CD'
    end
    object CDSet1BUD_AGRE_YN: TStringField
      FieldName = 'BUD_AGRE_YN'
    end
    object CDSet1VENDOR_YN: TStringField
      FieldName = 'VENDOR_YN'
    end
    object CDSet1BNK_YN: TStringField
      FieldName = 'BNK_YN'
    end
    object CDSet1ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
    end
    object CDSet1MGTNO_YN: TStringField
      FieldName = 'MGTNO_YN'
    end
    object CDSet1EXC_RAT_YN: TStringField
      FieldName = 'EXC_RAT_YN'
    end
    object CDSet1NOFX_ACCT_YN: TStringField
      FieldName = 'NOFX_ACCT_YN'
    end
    object CDSet1SDTE_YN: TStringField
      FieldName = 'SDTE_YN'
    end
    object CDSet1EDTE_YN: TStringField
      FieldName = 'EDTE_YN'
    end
    object CDSet1MGTITEM1_NM: TStringField
      FieldName = 'MGTITEM1_NM'
    end
    object CDSet1MGTITEM2_NM: TStringField
      FieldName = 'MGTITEM2_NM'
    end
    object CDSet1MGTITEM3_NM: TStringField
      FieldName = 'MGTITEM3_NM'
    end
    object CDSet1D_ACCT_CD: TStringField
      Alignment = taCenter
      FieldName = 'D_ACCT_CD'
    end
    object CDSet1C_ACCT_CD: TStringField
      Alignment = taCenter
      FieldName = 'C_ACCT_CD'
    end
    object CDSet1DPRC_YN: TStringField
      FieldName = 'DPRC_YN'
    end
    object CDSet1BUD_CALC: TStringField
      FieldName = 'BUD_CALC'
    end
    object CDSet1MSTER_CD: TStringField
      FieldName = 'MSTER_CD'
    end
    object CDSet1LuC_ACCT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuC_ACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'C_ACCT_CD'
      Size = 30
      Lookup = True
    end
    object CDSet1LuD_ACCT_CD: TStringField
      FieldKind = fkCalculated
      FieldName = 'LuD_ACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'D_ACCT_CD'
      Size = 30
      Calculated = True
    end
  end
  object EP9000_1: TEnteraProvider
    DeleteRPC.Index = 197
    DeleteRPC.Name = 'gca_del_GCCACCTT'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_CD'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 57
    InsertRPC.Name = 'gca_ins_GCCACCTT'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_BLN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT1'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT2'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT3'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT4'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VALID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REG_USR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UPDT_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UPDTPS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CD_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'LEVL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_MONY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_MONY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BIL_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUP_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_ACCT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BS_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PL_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CFLOW_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TB_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_AGRE_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VENDOR_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BNK_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCNO_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTNO_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXC_RAT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NOFX_ACCT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SDTE_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDTE_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM1_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM2_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM3_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DPRC_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CALC'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MSTER_CD'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 4
    SelectRPC.Name = 'gca_sel_GCCACCTT1'
    SelectRPC.Params = <
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT_BLN'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'LEVL'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT1'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT2'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT3'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT4'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT5'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VALID'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGDTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REG_USR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UPDT_DTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UPDTPS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CD_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_MONY_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_MONY_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BIL_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUP_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_ACCT_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BS_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PL_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CFLOW_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TB_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_AGRE_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VENDOR_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BNK_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCNO_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTNO_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXC_RAT_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NOFX_ACCT_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SDTE_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDTE_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM1_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM2_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM3_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DPRC_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CALC'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MSTER_CD'
        ParamType = ptColumn
      end>
    Server = GC1DMS.ECGC1
    UpdateRPC.Index = 162
    UpdateRPC.Name = 'gca_upd_GCCACCTT'
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_BLN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT1'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT2'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT3'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT4'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VALID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REG_USR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UPDTPS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CD_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'LEVL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_MONY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_MONY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BIL_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUP_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_ACCT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BS_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PL_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CFLOW_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TB_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_AGRE_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VENDOR_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BNK_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCNO_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTNO_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXC_RAT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NOFX_ACCT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SDTE_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDTE_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM1_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM2_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM3_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DPRC_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CALC'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_CD'
        ParamType = ptOldValue
      end>
    Left = 128
    Top = 145
  end
  object CDSet2: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 88
    Top = 57
  end
  object CDSet3: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 224
    Top = 57
  end
  object CDSet4: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 368
    Top = 57
  end
  object CDSet5: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 512
    Top = 57
  end
  object CDSet6: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 648
    Top = 57
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 112
    Top = 57
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 248
    Top = 57
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 392
    Top = 57
  end
  object DS5: TDataSource
    DataSet = CDSet5
    Left = 528
    Top = 57
  end
  object DS6: TDataSource
    DataSet = CDSet5
    Left = 664
    Top = 57
  end
  object CDSet9: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP9000_9'
    Left = 152
    Top = 177
  end
  object EP9000_9: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 4
    SelectRPC.Name = 'gca_sel_GCCACCTT1'
    SelectRPC.Params = <
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT_BLN'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'LEVL'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT1'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT2'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT3'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT4'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ACCT5'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VALID'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGDTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REG_USR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UPDT_DTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UPDTPS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CD_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_MONY_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_MONY_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BIL_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUP_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_ACCT_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BS_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PL_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CFLOW_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TB_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_AGRE_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VENDOR_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BNK_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCNO_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTNO_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXC_RAT_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NOFX_ACCT_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SDTE_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDTE_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM1_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM2_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTITEM3_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'D_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'C_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DPRC_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUD_CALC'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MSTER_CD'
        ParamType = ptColumn
      end>
    Server = GC1DMS.ECGC1
    Left = 136
    Top = 177
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 176
    Top = 145
  end
end
