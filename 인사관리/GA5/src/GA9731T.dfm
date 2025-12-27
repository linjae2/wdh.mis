object GA9731S: TGA9731S
  Left = 12
  Top = 20
  Width = 997
  Height = 680
  ActiveControl = dbgrd_List
  Caption = 'GA9731S '#51649#50896#51312#54924#44208#44284
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object dbgrd_List: TDBGrid
    Left = 0
    Top = 264
    Width = 989
    Height = 389
    Align = alClient
    DataSource = GA9730S.DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnDrawColumnCell = dbgrd_ListDrawColumnCell
    OnDblClick = dbgrd_ListDblClick
    OnTitleClick = dbgrd_ListTitleClick
    Columns = <
      item
        Alignment = taCenter
        Color = 14680063
        Expanded = False
        FieldName = 'Ca_NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 36
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HANMUN_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 114
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOB_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PYSTEP'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 34
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IN_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 96
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BLN_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 108
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'POSRK_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 107
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RET_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_ADDR_ZIP'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_BRANCH_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_ENTR_CLS_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_BOHUN_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_ADDR1_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_RELA_HCD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_RLIGN_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_HOBBY_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_PA_PLACE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ENG_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HANMUN_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BRTH'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'JOBTYPE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POSRK_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD1'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE1'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD2'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE2'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD3'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE3'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD4'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE4'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DUTY_CD5'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'POS_DTE5'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'JOB_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BRANCH_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'COST_UNT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ENTR_CLS_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PYSTEP_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BOHUN_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BOHUN_NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HDC_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HDC_TYPE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR1_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSE_HNM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'RELA_HCD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSEH_NAM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BONKWAN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'RLIGN_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOBBY_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSING_YN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'MRY'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HGHT'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BWT'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ABO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR_ZIP'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HOUSE_TEL'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DEPT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PA_PLACE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PA_FROM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PA_TO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'SUSPN_FROM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'SUSPN_TO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PPTIME_FROM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PPTIME_TO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'INTEL'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PAGER_NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HPHONE_NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ADDR2'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PREV_ID'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'UNION_YN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PTM_WKTM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'LICNO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'REGIT_NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_HDC_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_HDC_TYPE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'BOHUN_ORG'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Lu_COST_UNT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 989
    Height = 239
    Align = alTop
    TabOrder = 0
    object Bevel4: TBevel
      Left = 122
      Top = 206
      Width = 861
      Height = 23
    end
    object Bevel1: TBevel
      Left = 8
      Top = 7
      Width = 107
      Height = 28
      Shape = bsFrame
    end
    object Label1: TLabel
      Left = 33
      Top = 15
      Width = 60
      Height = 13
      Caption = #51312#54924#45236#50857
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel3: TBevel
      Left = 6
      Top = 38
      Width = 111
      Height = 160
    end
    object Bevel2: TBevel
      Left = 6
      Top = 200
      Width = 111
      Height = 35
    end
    object lbl_Order: TLabel
      Left = 132
      Top = 211
      Width = 60
      Height = 13
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object bbt_close: TBitBtn
      Left = 12
      Top = 166
      Width = 98
      Height = 24
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_closeClick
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
    object mm_Result: TMemo
      Left = 122
      Top = 7
      Width = 861
      Height = 193
      TabStop = False
      Color = clGray
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 3
    end
    object bbt_print: TBitBtn
      Left = 12
      Top = 74
      Width = 98
      Height = 27
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_printClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object bbt_find: TBitBtn
      Left = 12
      Top = 45
      Width = 98
      Height = 27
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_findClick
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
    object bbt_Text: TBitBtn
      Left = 12
      Top = 132
      Width = 98
      Height = 27
      Caption = 'TEXT '#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_TextClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000055
        555557777777775F55550FFFFFFFFF0555557F5555555F7FFF5F0FEEEEEE0000
        05007F555555777775770FFFFFF0BFBFB00E7F5F5557FFF557770F0EEEE000FB
        FB0E7F75FF57775555770FF00F0FBFBFBF0E7F57757FFFF555770FE0B00000FB
        FB0E7F575777775555770FFF0FBFBFBFBF0E7F5575FFFFFFF5770FEEE0000000
        FB0E7F555777777755770FFFFF0B00BFB0007F55557577FFF7770FEEEEE0B000
        05557F555557577775550FFFFFFF0B0555557FF5F5F57575F55500F0F0F0F0B0
        555577F7F7F7F7F75F5550707070700B055557F7F7F7F7757FF5507070707050
        9055575757575757775505050505055505557575757575557555}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 12
      Top = 103
      Width = 98
      Height = 27
      Caption = #54637#47785#49440#53469
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555550FF0559
        1950555FF75F7557F7F757000FF055591903557775F75557F77570FFFF055559
        1933575FF57F5557F7FF0F00FF05555919337F775F7F5557F7F700550F055559
        193577557F7F55F7577F07550F0555999995755575755F7FFF7F5570F0755011
        11155557F755F777777555000755033305555577755F75F77F55555555503335
        0555555FF5F75F757F5555005503335505555577FF75F7557F55505050333555
        05555757F75F75557F5505000333555505557F777FF755557F55000000355557
        07557777777F55557F5555000005555707555577777FF5557F55553000075557
        0755557F7777FFF5755555335000005555555577577777555555}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 12
      Top = 205
      Width = 98
      Height = 25
      Caption = #49692' '#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = BitBtn2Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333FF3FF3333333333CC30003333333333773777333333333C33
        3000333FF33337F33777339933333C3333333377F33337F3333F339933333C33
        33003377333337F33377333333333C333300333F333337F33377339333333C33
        3333337FF3333733333F33993333C33333003377FF33733333773339933C3333
        330033377FF73F33337733339933C33333333FF377F373F3333F993399333C33
        330077F377F337F33377993399333C33330077FF773337F33377399993333C33
        33333777733337F333FF333333333C33300033333333373FF7773333333333CC
        3000333333333377377733333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 239
    Width = 989
    Height = 25
    DataSource = GA9730S.DS1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alTop
    Hints.Strings = (
      #52376#51020#51004#47196
      #51060#51204#51004#47196
      #45796#51020#51004#47196
      #47560#51648#47561#51004#47196)
    TabOrder = 2
  end
  object pl_Item: TPanel
    Left = 330
    Top = 16
    Width = 341
    Height = 617
    Caption = 'pl_Item'
    TabOrder = 3
    Visible = False
    object CListBox1: TCheckListBox
      Left = 1
      Top = 31
      Width = 339
      Height = 536
      Align = alTop
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      Items.Strings = (
        #44060#51064#48264#54840
        #49457#47749
        #50689#47928#49457#47749
        #54620#47928#49457#47749
        #51452#48124#46321#47197#48264#54840
        #49373#45380#50900#51068
        #51020#47141#50668#48512
        #54788#51116#51649#51333
        #54788#51116#51649#44553
        #54788#51116#54840#48393
        #54788#51116#51649#52293'1'
        #54788#51116#51649#52293#51068#51088'1'
        #54788#51116#51649#52293#51333#47308#51068'1'
        #54788#51116#51649#52293'2'
        #54788#51116#51649#52293#51068#51088'2'
        #54788#51116#51649#52293#51333#47308#51068'2'
        #54788#51116#51649#52293'3'
        #54788#51116#51649#52293#51068#51088'3           '
        #54788#51116#51649#52293#51333#47308#51068'3         '
        #54788#51116#51649#52293'4           '
        #54788#51116#51649#52293#51068#51088'4           '
        #54788#51116#51649#52293#51333#47308#51068'4         '
        #54788#51116#51649#52293'5'
        #54788#51116#51649#52293#51068#51088'5           '
        #54788#51116#51649#52293#51333#47308#51068'5         '
        #54788#51116#51649#47924'            '
        #48512#47928#49548#49549'            '
        #52293#51076#54924#44228#45800#50948
        #48156#47161#44396#48516
        #54840#48393#49849#44553#44592#51456#50900
        #51077#49324#51068#51088
        #54788#49548#49549#48156#47161#51068#51088'          '
        #54788#51649#44553#48156#47161#51068#51088'          '
        #48372#54984#45824#49345#51088#46321#44553'      '
        #48372#54984#48264#54840'                '
        #48372#54984#51648#52397'                '
        #51109#50528#45824#49345#51088#46321#44553'      '
        #51109#50528#50976#54805'                '
        #53748#51649#51068#51088'                '
        #50896#51201'                '
        #54840#51452#49457#47749'                '
        #54840#51452#50752#51032#44288#44228'        '
        #49464#45824#51452#49457#47749'              '
        #48376#44288'                    '
        #51333#44368'                '
        #52712#48120
        #51452#53469#49548#50976#47924'              '
        #44208#54844#50668#48512'                '
        #49888#51109'                    '
        #52404#51473'                    '
        #54792#50529#54805
        #54788#51452#49548#51648'                '
        #54788#51452#49548#51648#50864#54200#48264#54840'        '
        #44144#51452#51648#51204#54868#48264#54840'          '
        #48512#49436'                '
        #54028#44204#44540#47924#50668#48512'            '
        #54028#44204#51648
        #54028#44204#44540#47924'from            '
        #54028#44204#44540#47924'to'
        #55092#51649#50668#48512
        #55092#51649'from'
        #55092#51649'to'
        #52489#53441#49884#44036#51228#44228#50557#44592#44036'from'
        #52489#53441#49884#44036#51228#44228#50557#44592#44036'to'
        #50896#45236#51204#54868#48264#54840
        #54840#52636#44592#48264#54840
        #55092#45824#54256#48264#54840
        #48376#51201
        #51204#48264#44060#51064#48264#54840
        #45432#51312#44032#51077#50668#48512
        #49884#44036#51228#44228#50557#44540#47924#49884#44036
        #47732#54728#48264#54840
        #51204#44277#51032#46321#47197#48264#54840
        'E-MAIL ADDRESS')
      TabOrder = 0
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 339
      Height = 30
      Align = alTop
      Caption = 'Text'#48320#54872#54624' '#54637#47785#51012' '#49440#53469#54616#49464#50836' !'
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel4: TPanel
      Left = 1
      Top = 567
      Width = 339
      Height = 49
      Align = alClient
      Caption = 'Panel4'
      TabOrder = 2
      object bbt_SelectAll: TBitBtn
        Left = 19
        Top = 11
        Width = 100
        Height = 27
        Caption = #51204#52404#49440#53469
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = bbt_SelectAllClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333333333333333333FFFFFFFFFFF33330000000000
          03333377777777777F33333003333330033333377FF333377F33333300333333
          0333333377FF33337F3333333003333303333333377FF3337333333333003333
          333333333377FF3333333333333003333333333333377FF33333333333330033
          3333333333337733333333333330033333333333333773333333333333003333
          33333333337733333F3333333003333303333333377333337F33333300333333
          03333333773333337F33333003333330033333377FFFFFF77F33330000000000
          0333337777777777733333333333333333333333333333333333}
        NumGlyphs = 2
      end
      object bbt_CancelAll: TBitBtn
        Left = 120
        Top = 11
        Width = 100
        Height = 27
        Caption = #51204#52404#52712#49548
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = bbt_CancelAllClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500005000555
          555557777F777555F55500000000555055557777777755F75555005500055055
          555577F5777F57555555005550055555555577FF577F5FF55555500550050055
          5555577FF77577FF555555005050110555555577F757777FF555555505099910
          555555FF75777777FF555005550999910555577F5F77777775F5500505509990
          3055577F75F77777575F55005055090B030555775755777575755555555550B0
          B03055555F555757575755550555550B0B335555755555757555555555555550
          BBB35555F55555575F555550555555550BBB55575555555575F5555555555555
          50BB555555555555575F555555555555550B5555555555555575}
        NumGlyphs = 2
      end
      object BitBtn4: TBitBtn
        Left = 222
        Top = 11
        Width = 100
        Height = 27
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = BitBtn4Click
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
  end
  object pl_Order: TPanel
    Left = 404
    Top = 191
    Width = 185
    Height = 250
    BevelInner = bvLowered
    BevelWidth = 2
    Caption = 'pl_Order'
    TabOrder = 4
    Visible = False
    object Panel17: TPanel
      Left = 4
      Top = 207
      Width = 177
      Height = 39
      Align = alClient
      Ctl3D = False
      ParentCtl3D = False
      TabOrder = 0
      object BitBtn5: TBitBtn
        Left = 88
        Top = 8
        Width = 80
        Height = 25
        Caption = #54869' '#51064
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = BitBtn5Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          555555555555555555555555555555555555555555FF55555555555559055555
          55555555577FF5555555555599905555555555557777F5555555555599905555
          555555557777FF5555555559999905555555555777777F555555559999990555
          5555557777777FF5555557990599905555555777757777F55555790555599055
          55557775555777FF5555555555599905555555555557777F5555555555559905
          555555555555777FF5555555555559905555555555555777FF55555555555579
          05555555555555777FF5555555555557905555555555555777FF555555555555
          5990555555555555577755555555555555555555555555555555}
        NumGlyphs = 2
      end
      object SpinButton1: TSpinButton
        Left = 17
        Top = 7
        Width = 58
        Height = 25
        DownGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0300E03DE03DE03D
          E03D0000E03DE03DE03DE03DC401E03DE03DE03D000000000000E03DE03DE03D
          C401E03DE03D00000000000000000000E03DE03DE101E03D0000000000000000
          000000000000E03DC781E03DE03DE03DE03DE03DE03DE03DE03DE03D0100}
        TabOrder = 1
        UpGlyph.Data = {
          BA000000424DBA00000000000000420000002800000009000000060000000100
          1000030000007800000000000000000000000000000000000000007C0000E003
          00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0500E03D00000000
          00000000000000000000E03DF703E03DE03D00000000000000000000E03DE03D
          0200E03DE03DE03D000000000000E03DE03DE03D8400E03DE03DE03DE03D0000
          E03DE03DE03DE03DBE00E03DE03DE03DE03DE03DE03DE03DE03DE03D00A0}
        OnDownClick = SpinButton1DownClick
        OnUpClick = SpinButton1UpClick
      end
    end
    object cklbx_Order: TCheckListBox
      Left = 4
      Top = 4
      Width = 177
      Height = 203
      OnClickCheck = cklbx_OrderClickCheck
      Align = alTop
      Ctl3D = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentCtl3D = False
      TabOrder = 1
    end
  end
  object pl_Wait2: TPanel
    Left = 399
    Top = 189
    Width = 196
    Height = 42
    BevelInner = bvLowered
    BevelWidth = 2
    Caption = 'pl_Wait2'
    Color = 8421631
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    Visible = False
    object Label10: TLabel
      Left = 18
      Top = 14
      Width = 160
      Height = 13
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = #53581#49828#53944' '#54028#51068'|*.txt'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Title = 'Text'#48320#54872' '#51200#51109
    Left = 28
    Top = 28
  end
end
