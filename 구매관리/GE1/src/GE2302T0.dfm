object GE2302S0: TGE2302S0
  Left = 202
  Top = 144
  BorderStyle = bsSingle
  Caption = 'GE2302S0-'#44228#50557#54788#54889' '#51312#54924
  ClientHeight = 518
  ClientWidth = 895
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 90
    Width = 895
    Height = 428
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 1
    OnChange = PageControl1Change
    OnExit = PageControl1Exit
    object TabSheet1: TTabSheet
      Caption = #44228#50557#52404#44208#54788#54889
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 887
        Height = 400
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object DBGrid1: TDBGrid
          Left = 2
          Top = 2
          Width = 883
          Height = 396
          Align = alClient
          DataSource = DS_Conted
          FixedColor = 12176070
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'A_CONT_DTE'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#51068
              Width = 89
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CaConNo'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#48264#54840
              Width = 104
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'C_MTR_CD'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#53076#46300
              Width = 82
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'C_MTR_NM_KOR'
              Title.Alignment = taCenter
              Title.Caption = #47932#54408#47749
              Width = 132
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'C_SZ'
              Title.Alignment = taCenter
              Title.Caption = #44508#44201
              Width = 167
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'C_UNT'
              Title.Alignment = taCenter
              Title.Caption = #45800#50948
              Width = 51
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'B_CONT_POINT_QTY'
              Title.Alignment = taCenter
              Title.Caption = #49688#47049
              Width = 66
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'B_PRC'
              Title.Alignment = taCenter
              Title.Caption = #45800#44032
              Width = 70
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'B_MONY'
              Title.Alignment = taCenter
              Title.Caption = #44552#50529
              Width = 92
              Visible = True
            end>
        end
        object Memo1: TMemo
          Left = 128
          Top = 176
          Width = 689
          Height = 177
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Lines.Strings = (
            'Memo1')
          TabOrder = 1
          Visible = False
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #44228#50557#51060#54665#54788#54889
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 887
        Height = 400
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object DBGrid2: TDBGrid
          Left = 2
          Top = 2
          Width = 883
          Height = 396
          Align = alClient
          DataSource = DS_ContOn
          FixedColor = 12176070
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Expanded = False
              FieldName = 'CaConNo'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#48264#54840
              Width = 111
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_CONT_DTE'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#51068#51088
              Width = 83
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_CONT_EDTE'
              Title.Alignment = taCenter
              Title.Caption = #45225#54408#51068
              Width = 83
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'D_VENDOR_NM'
              Title.Alignment = taCenter
              Title.Caption = #44277#44553#52376
              Width = 137
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_PUTIN_NO'
              Title.Alignment = taCenter
              Title.Caption = #51077#44256#48264#54840
              Width = 92
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'C_PUTIN_DTE'
              Title.Alignment = taCenter
              Title.Caption = #44160#49688#51068
              Width = 90
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'A_EXP_NM'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#44148#47749
              Width = 108
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'B_CONT_POINT_QTY'
              Title.Alignment = taCenter
              Title.Caption = #44228#50557#49688#47049
              Width = 69
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'E_QTY'
              Title.Alignment = taCenter
              Title.Caption = #44160#49688#49688#47049
              Width = 81
              Visible = True
            end>
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 895
    Height = 90
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label2: TLabel
      Left = 7
      Top = 12
      Width = 62
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44228#50557#51068#51088
    end
    object Label4: TLabel
      Left = 184
      Top = 13
      Width = 7
      Height = 13
      Alignment = taRightJustify
      Caption = '~'
    end
    object Label5: TLabel
      Left = 8
      Top = 44
      Width = 61
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #47932#54408#53076#46300
    end
    object Label3: TLabel
      Left = 13
      Top = 66
      Width = 56
      Height = 13
      Caption = #44228#51221#44284#47785
    end
    object Label1: TLabel
      Left = 188
      Top = 69
      Width = 7
      Height = 13
      Caption = '~'
    end
    object DTP_F: TDateTimePicker
      Left = 76
      Top = 9
      Width = 100
      Height = 21
      Date = 36116.429973148150000000
      Time = 36116.429973148150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object DTP_T: TDateTimePicker
      Left = 203
      Top = 9
      Width = 100
      Height = 21
      Date = 36116.429973148150000000
      Time = 36116.429973148150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object Edit_Asset: TEdit
      Left = 76
      Top = 40
      Width = 21
      Height = 21
      HideSelection = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 2
      OnKeyUp = Edit_AssetKeyUp
    end
    object Edit_MtrCd: TEdit
      Left = 100
      Top = 40
      Width = 60
      Height = 21
      HideSelection = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 3
      OnKeyUp = Edit_MtrCdKeyUp
    end
    object Edit_SubCd: TEdit
      Left = 164
      Top = 40
      Width = 29
      Height = 21
      HideSelection = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 4
    end
    object rg_Contract: TRadioGroup
      Left = 440
      Top = 8
      Width = 118
      Height = 57
      Caption = #44228#50557#44396#48516
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#44228#50557'(1)'
        #45800#44032#44228#50557'(2)')
      ParentColor = False
      ParentFont = False
      TabOrder = 5
    end
    object rg_Sort: TRadioGroup
      Left = 583
      Top = 8
      Width = 104
      Height = 58
      Caption = #51221#47148
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #44228#50557#51068#51088#49692
        #47932#54408#53076#46300#49692)
      ParentFont = False
      TabOrder = 6
    end
    object bbt_Query: TBitBtn
      Left = 708
      Top = 8
      Width = 88
      Height = 54
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      OnClick = bbt_QueryClick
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
    object bbt_Exit: TBitBtn
      Left = 799
      Top = 7
      Width = 88
      Height = 54
      Caption = #51333#47308'(&X)'
      TabOrder = 8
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
    object combx_acct_f: TComboBox
      Left = 76
      Top = 63
      Width = 105
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 9
    end
    object combx_acct_t: TComboBox
      Left = 203
      Top = 63
      Width = 105
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 10
    end
  end
  object DS_Conted: TDataSource
    DataSet = CDSet_Conted
    Left = 356
    Top = 177
  end
  object DS_ContOn: TDataSource
    DataSet = CDSet_ContOn
    Left = 356
    Top = 257
  end
  object CDSet_Conted: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet_ContedCalcFields
    Parameters = <
      item
        Name = 'I_CONT_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_ASSET_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_MTR_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_MTR_SUBCD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'CONT_DTE_F'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'CONT_DTE_T'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      ' select  A.CONT_DTE           A_CONT_DTE      '
      '       , A.CONT_SEND_CD       A_CONT_SEND_CD  '
      '       , A.DEPT_CD            A_DEPT_CD       '
      '       , A.YR                 A_YR            '
      '       , A.SEQ                A_SEQ           '
      '       , C.ASSET_CLS          C_ASSET_CLS     '
      '       , C.MTR_CD             C_MTR_CD        '
      '       , C.MTR_SUBCD          C_MTR_SUBCD     '
      '       , C.MTR_NM_KOR         C_MTR_NM_KOR    '
      '       , C.SZ                 C_SZ            '
      '       , C.UNT                C_UNT           '
      '       , B.CONT_POINT_QTY     B_CONT_POINT_QTY'
      '       , B.PRC                B_PRC           '
      '       , B.MONY               B_MONY          '
      '   from'
      '        GECDCMNT A, GECDDETT B, GEMTCDIT C '
      ' Where  A.CONT_SEND_CD = B.CONT_SEND_CD'
      '  And   A.DEPT_CD      = B.DEPT_CD     '
      '  And   A.YR           = B.YR          '
      '  And   A.SEQ          = B.SEQ         '
      '  And   B.ASSET_CLS    = C.ASSET_CLS'
      '  And   B.MTR_CD       = C.MTR_CD  '
      '  And   B.MTR_SUBCD    = C.MTR_SUBCD'
      '  And   C.BUY_REQ_YN   = '#39'Y'#39'     '
      '  And   A.CONT_CLS     = :I_CONT_CLS '
      '  And   B.ASSET_CLS    = :I_ASSET_CLS        '
      '  And   B.MTR_CD       = :I_MTR_CD        '
      '  And   B.MTR_SUBCD    = :I_MTR_SUBCD     '
      '  And   A.CONT_DTE between :CONT_DTE_F  and :CONT_DTE_T ')
    Left = 464
    Top = 185
    object CDSet_ContedA_CONT_DTE: TStringField
      FieldName = 'A_CONT_DTE'
      Size = 10
    end
    object CDSet_ContedA_CONT_SEND_CD: TStringField
      FieldName = 'A_CONT_SEND_CD'
      Size = 1
    end
    object CDSet_ContedA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
      Size = 5
    end
    object CDSet_ContedA_YR: TStringField
      FieldName = 'A_YR'
      Size = 4
    end
    object CDSet_ContedA_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDSet_ContedC_ASSET_CLS: TStringField
      FieldName = 'C_ASSET_CLS'
      Size = 1
    end
    object CDSet_ContedC_MTR_CD: TStringField
      FieldName = 'C_MTR_CD'
      Size = 7
    end
    object CDSet_ContedC_MTR_SUBCD: TStringField
      FieldName = 'C_MTR_SUBCD'
      Size = 2
    end
    object CDSet_ContedC_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_ContedC_SZ: TStringField
      FieldName = 'C_SZ'
      Size = 40
    end
    object CDSet_ContedC_UNT: TStringField
      FieldName = 'C_UNT'
      Size = 4
    end
    object CDSet_ContedB_CONT_POINT_QTY: TBCDField
      FieldName = 'B_CONT_POINT_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_ContedB_PRC: TBCDField
      FieldName = 'B_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 17
      Size = 3
    end
    object CDSet_ContedB_MONY: TBCDField
      FieldName = 'B_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_ContedCaConNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaConNo'
      Size = 30
      Calculated = True
    end
    object CDSet_ContedCaMtrCd: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaMtrCd'
      Size = 30
      Calculated = True
    end
  end
  object CDSet_ContOn: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet_ContOnCalcFields
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_MTR_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'I_MTR_SUBCD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'CONT_DTE_F'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'CONT_DTE_T'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      ' select   A.CONT_SEND_CD       A_CONT_SEND_CD  '
      '       ,  A.DEPT_CD            A_DEPT_CD       '
      '       ,  A.YR                 A_YR            '
      '       ,  A.SEQ                A_SEQ           '
      '       ,  A.CONT_DTE           A_CONT_DTE      '
      '       ,  A.CONT_EDTE          A_CONT_EDTE     '
      '       ,  D.VENDOR_NM          D_VENDOR_NM     '
      '       ,  A.PUTIN_NO           A_PUTIN_NO      '
      '       ,  C.PUTIN_DTE          C_PUTIN_DTE     '
      '       ,  A.EXP_NM             A_EXP_NM        '
      '       ,  B.CONT_POINT_QTY     B_CONT_POINT_QTY'
      '       ,  E.QTY                E_QTY           '
      '   from'
      
        '        GECDCMNT A, GECDDETT B, GEMDPICT C, GEVNDIFT D, GEMDPIDT' +
        ' E'
      ' Where  A.CONT_SEND_CD = B.CONT_SEND_CD'
      '  And   A.DEPT_CD      = B.DEPT_CD     '
      '  And   A.YR           = B.YR          '
      '  And   A.SEQ          = B.SEQ   '
      '  And   C.PUTIN_CLS    = E.PUTIN_CLS'
      '  and   C.DEPT_CD      = E.DEPT_CD'
      '  AND   C.SEQ          = E.SEQ'
      '  AND   B.ASSET_CLS    = E.ASSET_CLS'
      '  AND   B.MTR_CD       = E.MTR_CD'
      '  AND   B.MTR_SUBCD    = E.MTR_SUBCD'
      '  And   substring(A.PUTIN_NO,1,1) = C.PUTIN_CLS'
      
        '  And   rtrim(Str_replace(substring(A.PUTIN_NO,2,5),'#39'-'#39','#39#39'))= C.' +
        'DEPT_CD'
      '  And   substring(A.PUTIN_NO,7,4)                = C.YR'
      '  And   convert(int, substring(A.PUTIN_NO,11,5)) = C.SEQ'
      '  And   A.VENDOR_CD    = D.VENDOR_CD'
      '  And   B.ASSET_CLS    = :I_ASSET_CLS        '
      '  And   B.MTR_CD       = :I_MTR_CD        '
      '  And   B.MTR_SUBCD    = :I_MTR_SUBCD     '
      '  And   A.CONT_DTE between :CONT_DTE_F  and :CONT_DTE_T ')
    Left = 480
    Top = 265
    object CDSet_ContOnA_CONT_SEND_CD: TStringField
      FieldName = 'A_CONT_SEND_CD'
      Size = 1
    end
    object CDSet_ContOnA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
      Size = 5
    end
    object CDSet_ContOnA_YR: TStringField
      FieldName = 'A_YR'
      Size = 4
    end
    object CDSet_ContOnA_SEQ: TIntegerField
      FieldName = 'A_SEQ'
    end
    object CDSet_ContOnA_CONT_DTE: TStringField
      FieldName = 'A_CONT_DTE'
      Size = 10
    end
    object CDSet_ContOnA_CONT_EDTE: TStringField
      FieldName = 'A_CONT_EDTE'
      Size = 10
    end
    object CDSet_ContOnD_VENDOR_NM: TStringField
      FieldName = 'D_VENDOR_NM'
      Size = 40
    end
    object CDSet_ContOnA_PUTIN_NO: TStringField
      FieldName = 'A_PUTIN_NO'
      Size = 15
    end
    object CDSet_ContOnC_PUTIN_DTE: TStringField
      FieldName = 'C_PUTIN_DTE'
      Size = 10
    end
    object CDSet_ContOnA_EXP_NM: TStringField
      FieldName = 'A_EXP_NM'
      Size = 50
    end
    object CDSet_ContOnB_CONT_POINT_QTY: TBCDField
      FieldName = 'B_CONT_POINT_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_ContOnE_QTY: TBCDField
      FieldName = 'E_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_ContOnCaConNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaConNo'
      Size = 30
      Calculated = True
    end
  end
end
