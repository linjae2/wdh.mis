object frmQuery: TfrmQuery
  Left = 248
  Top = 171
  Width = 870
  Height = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 862
    Height = 613
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 9
      Top = 225
      Width = 844
      Height = 6
      Cursor = crVSplit
      Align = alTop
      Beveled = True
    end
    object Panel2: TPanel
      Left = 9
      Top = 57
      Width = 844
      Height = 168
      Align = alTop
      BevelOuter = bvNone
      BorderWidth = 8
      TabOrder = 0
      object PageControl1: TPageControl
        Left = 8
        Top = 8
        Width = 828
        Height = 152
        ActivePage = TabSheet1
        Align = alClient
        Style = tsFlatButtons
        TabOrder = 0
        object TabSheet1: TTabSheet
          Caption = 'Query 1'
          object Memo1: TMemo
            Left = 0
            Top = 0
            Width = 820
            Height = 122
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
        object TabSheet2: TTabSheet
          Caption = 'Query 2'
          ImageIndex = 1
          object Memo2: TMemo
            Left = 0
            Top = 0
            Width = 820
            Height = 122
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
        object TabSheet3: TTabSheet
          Caption = 'Query 3'
          ImageIndex = 2
          object Memo3: TMemo
            Left = 0
            Top = 0
            Width = 820
            Height = 122
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
        object TabSheet4: TTabSheet
          Caption = 'Query 4'
          ImageIndex = 3
          object Memo4: TMemo
            Left = 0
            Top = 0
            Width = 820
            Height = 122
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
        object TabSheet5: TTabSheet
          Caption = 'Query 5'
          ImageIndex = 4
          object Memo5: TMemo
            Left = 0
            Top = 0
            Width = 820
            Height = 122
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
        object TabSheet6: TTabSheet
          Caption = 'Query 6'
          ImageIndex = 5
          object Memo6: TMemo
            Left = 0
            Top = 0
            Width = 820
            Height = 122
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
        object TabSheet7: TTabSheet
          Caption = 'Query 7'
          ImageIndex = 6
          object Memo7: TMemo
            Left = 0
            Top = 0
            Width = 820
            Height = 122
            Align = alClient
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
      end
    end
    object Panel3: TPanel
      Left = 9
      Top = 231
      Width = 844
      Height = 323
      Align = alClient
      BevelInner = bvLowered
      BevelOuter = bvNone
      BorderWidth = 8
      TabOrder = 1
      object DBGrid1: TDBGrid
        Left = 9
        Top = 50
        Width = 826
        Height = 264
        Align = alClient
        BorderStyle = bsNone
        DataSource = DataSource1
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnTitleClick = DBGrid1TitleClick
      end
      object Panel6: TPanel
        Left = 9
        Top = 9
        Width = 826
        Height = 41
        Align = alTop
        TabOrder = 1
        object Label1: TLabel
          Left = 519
          Top = 14
          Width = 294
          Height = 12
          Caption = #54200#51665#51473#51064' '#45936#51060#53552#45716' Database'#50640' '#49892#49884#44036' '#48152#50689#51473#51077#45768#45796'.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object BitBtn6: TBitBtn
          Left = 4
          Top = 3
          Width = 100
          Height = 35
          Caption = 'Modify'
          TabOrder = 0
          OnClick = BitBtn6Click
        end
        object BitBtn7: TBitBtn
          Left = 141
          Top = 3
          Width = 100
          Height = 35
          Caption = #54596#46300#47749'('#54620'/'#50689')'
          TabOrder = 1
          OnClick = BitBtn7Click
        end
      end
    end
    object Panel5: TPanel
      Left = 9
      Top = 554
      Width = 844
      Height = 50
      Align = alBottom
      TabOrder = 2
      object Gauge: TGauge
        Left = 11
        Top = 15
        Width = 169
        Height = 22
        BackColor = clBtnFace
        Progress = 0
      end
      object BitBtn5: TBitBtn
        Left = 191
        Top = 8
        Width = 100
        Height = 35
        Caption = 'Excel '#51200#51109
        TabOrder = 0
        OnClick = BitBtn5Click
      end
    end
    object Panel4: TPanel
      Left = 9
      Top = 9
      Width = 844
      Height = 48
      Align = alTop
      TabOrder = 3
      object BitBtn2: TBitBtn
        Left = 735
        Top = 6
        Width = 100
        Height = 35
        Caption = #45803#44592
        TabOrder = 1
        OnClick = BitBtn2Click
      end
      object BitBtn3: TBitBtn
        Left = 6
        Top = 6
        Width = 100
        Height = 35
        Caption = #50676#44592
        TabOrder = 2
        OnClick = BitBtn3Click
      end
      object BitBtn4: TBitBtn
        Left = 105
        Top = 6
        Width = 100
        Height = 35
        Caption = #51200#51109
        TabOrder = 3
        OnClick = BitBtn4Click
      end
      object BitBtn1: TBitBtn
        Left = 204
        Top = 6
        Width = 100
        Height = 35
        Caption = #49892#54665
        TabOrder = 0
        OnClick = BitBtn1Click
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 241
    Top = 286
  end
  object ADOQuery1: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    AfterOpen = ADOQuery1AfterOpen
    Parameters = <>
    Left = 352
    Top = 284
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '.sql'
    Filter = 'Query File|.sql'
    Title = 'XML'#47196' '#45236#48372#45236#44592
    Left = 158
    Top = 373
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '.sql'
    Filter = 'Query File|.sql'
    Title = 'SQL File Open...'
    Left = 226
    Top = 366
  end
  object XlsWriter: TXlsWriter
    Left = 144
    Top = 312
  end
  object SaveDialog2: TSaveDialog
    DefaultExt = '.xls'
    Filter = 'Excel File|.xls'
    Title = 'Excel '#54028#51068#47196' '#51200#51109#54616#44592
    Left = 166
    Top = 461
  end
end
