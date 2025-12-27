object FileEditDlg: TFileEditDlg
  Left = 209
  Top = 174
  BorderStyle = bsDialog
  Caption = 'Edit file with capitalization of identifiers'
  ClientHeight = 349
  ClientWidth = 563
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label1: TLabel
    Left = 24
    Top = 10
    Width = 126
    Height = 12
    Caption = 'Select identifier(s):'
  end
  object FileNameLabel: TLabel
    Left = 25
    Top = 324
    Width = 6
    Height = 12
  end
  object Label2: TLabel
    Left = 297
    Top = 9
    Width = 72
    Height = 12
    Caption = 'Change into:'
  end
  object ItemsList: TListBox
    Left = 24
    Top = 57
    Width = 213
    Height = 262
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    ItemHeight = 12
    MultiSelect = True
    TabOrder = 0
    OnClick = ItemsListClick
  end
  object SearchEdit: TEdit
    Left = 24
    Top = 30
    Width = 215
    Height = 20
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    TabOrder = 1
    OnChange = SearchEditChange
    OnKeyDown = SearchEditKeyDown
  end
  object ChangeEdit: TEdit
    Left = 297
    Top = 29
    Width = 204
    Height = 20
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    TabOrder = 2
    OnChange = ChangeEditChange
  end
  object Button1: TButton
    Left = 297
    Top = 67
    Width = 120
    Height = 35
    Caption = 'UpperCase'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 297
    Top = 105
    Width = 120
    Height = 35
    Caption = 'LowerCase'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 297
    Top = 143
    Width = 120
    Height = 35
    Caption = 'First Char Up'
    TabOrder = 5
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 297
    Top = 181
    Width = 120
    Height = 35
    Caption = 'First Char Low'
    TabOrder = 6
    OnClick = Button4Click
  end
  object BitBtn1: TBitBtn
    Left = 436
    Top = 296
    Width = 100
    Height = 35
    TabOrder = 7
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 436
    Top = 258
    Width = 100
    Height = 35
    TabOrder = 8
    Kind = bkCancel
  end
  object Button5: TButton
    Left = 297
    Top = 219
    Width = 120
    Height = 35
    Caption = 'Add Identifier'
    TabOrder = 9
    OnClick = Button5Click
  end
  object Button6: TButton
    Left = 297
    Top = 258
    Width = 120
    Height = 35
    Caption = 'Delete'
    TabOrder = 10
    OnClick = Button6Click
  end
  object Button7: TButton
    Left = 297
    Top = 296
    Width = 120
    Height = 35
    Caption = 'Toggle comment'
    TabOrder = 11
    OnClick = Button7Click
  end
  object HelpBtn: TBitBtn
    Left = 436
    Top = 220
    Width = 100
    Height = 35
    TabOrder = 12
    OnClick = HelpBtnClick
    Kind = bkHelp
  end
end
