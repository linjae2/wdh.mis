object GA0900S: TGA0900S
  Left = 249
  Top = 138
  BorderStyle = bsSingle
  Caption = 'GA0900S_'#44277#53685#53076#46300' '#51312#54924
  ClientHeight = 523
  ClientWidth = 840
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object StatusBar1: TStatusBar
    Left = 0
    Top = 504
    Width = 840
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 187
    Top = 0
    Width = 653
    Height = 504
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 5
    TabOrder = 1
    object GroupBox2: TGroupBox
      Left = 5
      Top = 5
      Width = 643
      Height = 494
      Align = alClient
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object DBGrid2: TDBGrid
        Left = 2
        Top = 72
        Width = 639
        Height = 420
        Align = alBottom
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnColExit = DBGrid2ColExit
        OnKeyPress = DBGrid2KeyPress
        Columns = <
          item
            Color = clWhite
            Expanded = False
            FieldName = 'CCD'
            ImeMode = imSAlpha
            Title.Alignment = taCenter
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CODNAME'
            ImeMode = imSHanguel
            Title.Alignment = taCenter
            Width = 153
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ETC'
            ImeMode = imSHanguel
            Title.Alignment = taCenter
            Width = 173
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SORT'
            Title.Alignment = taCenter
            Title.Caption = #49548#53944#49692#49436
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'YN'
            ImeMode = imSAlpha
            PickList.Strings = (
              'Y'
              'N')
            Title.Alignment = taCenter
            Width = 66
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CODNM2'
            Title.Alignment = taCenter
            Width = 81
            Visible = True
          end>
      end
      object DBEditCCD: TDBEdit
        Left = 4
        Top = 40
        Width = 49
        Height = 20
        Color = clSilver
        DataField = 'CODEGUBN'
        DataSource = DSga1code
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
      end
      object DBEditCODNAME: TDBEdit
        Left = 56
        Top = 40
        Width = 209
        Height = 20
        Color = clSilver
        DataField = 'CODNAME'
        DataSource = DSga1code
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
      end
      object BitBtn6: TBitBtn
        Left = 531
        Top = 18
        Width = 90
        Height = 25
        Caption = #51333#47308
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = BitBtn6Click
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
          C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
          474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
          585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
          D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
          A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
          606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
          C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
          A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
          84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
          D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
          904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
          91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
          D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
          9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
          7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
          DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
          9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
          7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
          E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
          7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
          D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
      end
      object RzPanel1: TRzPanel
        Left = 0
        Top = 0
        Width = 90
        Height = 22
        Caption = #53076#46300
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object bbt_input: TBitBtn
        Left = 350
        Top = 18
        Width = 90
        Height = 25
        Caption = #52628#44032'(&N)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Visible = False
        OnClick = bbt_inputClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
          CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C96B977B22703E196B
          3722703E77A286FFFFFFFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
          FCFCFCFCFC86B196288C5364BA8D95D2B264BA8D288C5381AE91FEFEFEC9C9C9
          FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC22713F62BA8B60BA87FFFF
          FF60B98767BC8F20703DFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
          FBFBFBFBFB317B4C9CD4B6FFFFFFFFFFFFFFFFFF95D2B2196B37FEFEFEC9C9C9
          FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFBFBFBFAFAFA4A8B6290D3B192D6B1FFFF
          FF65BC8C67BC8F20703DFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFB
          FBFBFBFBFBA5C4B161AB8195D4B4BAE6D06ABB8F2D8F5781AE91FEFEFEC9C9C9
          FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBABC8B66099754F8E
          664A8A617EA18BFEFEFEFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC
          FCFCFCFCFCFAFAFAF9F9F9F6F6F6F6F6F6FCFCFCC9C9C9FEFEFEFEFEFEC9C9C9
          FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBF8F8F8F6F6F6F3F3F3F2F2
          F2FCFCFCC9C9C9FEFEFEFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
          FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FEFEFEFEFEFEC9C9C9
          FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
          E6FCFCFCC9C9C9FEFEFEFEFEFEC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
          F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FEFEFEFEFEFEC9C9C9
          FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
          F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
          F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFDFDFDFFFFFFFFFFFFCCCCCC
          F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
          DFFDFDFDFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
          C9C9C9C9C9C9C9C9C9C9C9DFDFDFFDFDFDFFFFFFFFFFFFFFFFFF}
      end
      object bbt_save: TBitBtn
        Left = 441
        Top = 18
        Width = 90
        Height = 25
        Caption = #51200#51109'(&S)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Visible = False
        OnClick = bbt_saveClick
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
          3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
          1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
          F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
          0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
          3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
          00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
          23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
          F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
          3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
          FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
          FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
          23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
          3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 187
    Height = 504
    Align = alLeft
    BevelOuter = bvNone
    BorderWidth = 5
    TabOrder = 2
    object GroupBox1: TGroupBox
      Left = 5
      Top = 5
      Width = 177
      Height = 494
      Align = alClient
      TabOrder = 0
      object DBGrid1: TDBGrid
        Left = 2
        Top = 31
        Width = 173
        Height = 461
        Align = alBottom
        DataSource = DSga1code
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnCellClick = DBGrid1CellClick
        Columns = <
          item
            Expanded = False
            FieldName = 'CODNAME'
            Width = 158
            Visible = True
          end>
      end
      object RzPanel2: TRzPanel
        Left = -1
        Top = 0
        Width = 90
        Height = 22
        Caption = #53076#46300#44396#48516
        Color = clHotLight
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 120
    Top = 72
  end
  object DSga1code: TDataSource
    DataSet = CDSetga1code
    Left = 48
    Top = 72
  end
  object CDSetga1code: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT CODEGUBN,CODNAME FROM CCCODELT'
      
        '           WHERE CODEGUBN in ('#39'003'#39','#39'005'#39','#39'006'#39','#39'007'#39','#39'008'#39','#39'009' +
        #39','#39'010'#39','
      '           '#39'012'#39','#39'013'#39','#39'014'#39','#39'015'#39','#39'016'#39','#39'017'#39','#39'018'#39','#39'019'#39','
      
        '          '#39'021'#39','#39'022'#39','#39'023'#39','#39'024'#39','#39'025'#39','#39'026'#39','#39'027'#39','#39'028'#39','#39'029'#39',' +
        #39'030'#39','
      
        '          '#39'031'#39','#39'032'#39','#39'033'#39','#39'040'#39','#39'041'#39','#39'042'#39','#39'043'#39','#39'044'#39','#39'045'#39',' +
        #39'054'#39','#39'055'#39
      '         )'
      '          ORDER BY CODNAME')
    Left = 16
    Top = 72
    object CDSetga1codeCODEGUBN: TStringField
      DisplayLabel = #53076#46300#44396#48516
      FieldName = 'CODEGUBN'
    end
    object CDSetga1codeCODNAME: TStringField
      DisplayLabel = #53076#46300#47749
      FieldName = 'CODNAME'
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Filtered = True
    BeforePost = CDSet1BeforePost
    DataSource = DSga1code
    Parameters = <>
    SQL.Strings = (
      'SELECT CCD,  CODEGUBN,'
      
        '          CODNAME, ETC,ISNULL(SORT,0) SORT, YN, CODNM2 FROM CCCO' +
        'DEST'
      'ORDER BY CCD')
    Left = 89
    Top = 72
    object CDSet1CCD: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'CCD'
    end
    object CDSet1CODEGUBN: TStringField
      DisplayLabel = #53076#46300#44396#48516
      FieldName = 'CODEGUBN'
    end
    object CDSet1CODNAME: TStringField
      DisplayLabel = #53076#46300#47749
      DisplayWidth = 50
      FieldName = 'CODNAME'
      Size = 50
    end
    object CDSet1SORT: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object CDSet1ETC: TStringField
      DisplayLabel = #44592#53440
      DisplayWidth = 100
      FieldName = 'ETC'
      Size = 100
    end
    object CDSet1YN: TStringField
      DisplayLabel = #49324#50857#50668#48512
      FieldName = 'YN'
    end
    object CDSet1CODNM2: TStringField
      DisplayLabel = #50557#50612
      FieldName = 'CODNM2'
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM CCCODEST')
    Left = 273
    Top = 560
    object StringField1: TStringField
      DisplayWidth = 4
      FieldName = 'CCD'
      Size = 4
    end
    object StringField2: TStringField
      FieldName = 'CODEGUBN'
      Size = 3
    end
    object StringField3: TStringField
      FieldName = 'CODNAME'
      Size = 100
    end
    object StringField4: TStringField
      DisplayWidth = 50
      FieldName = 'ETC'
      Size = 50
    end
    object BCDField1: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object StringField5: TStringField
      FieldName = 'YN'
      Size = 1
    end
    object StringField6: TStringField
      FieldName = 'CODNM2'
      Size = 50
    end
  end
end
