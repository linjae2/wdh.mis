object GB1111S: TGB1111S
  Left = 520
  Top = 191
  AutoSize = True
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #51649#50896' '#49324#51652
  ClientHeight = 378
  ClientWidth = 348
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object DBImage1: TDBImage
    Left = 0
    Top = 0
    Width = 348
    Height = 378
    Cursor = crHandPoint
    Align = alClient
    DataField = 'PHOTO'
    DataSource = DS1
    TabOrder = 0
    OnDblClick = DBImage1DblClick
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 96
    Top = 32
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 56
    Top = 32
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1PHOTO: TBlobField
      FieldName = 'PHOTO'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
end
