object fUploadMain: TfUploadMain
  Left = 133
  Top = 221
  Width = 972
  Height = 592
  Caption = 'fUploadMain'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 964
    Height = 565
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object Splitter2: TSplitter
      Left = 331
      Top = 4
      Width = 6
      Height = 557
      Beveled = True
    end
    object Panel2: TPanel
      Left = 4
      Top = 4
      Width = 327
      Height = 557
      Align = alLeft
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 0
      object Panel10: TPanel
        Left = 6
        Top = 46
        Width = 315
        Height = 141
        Align = alTop
        TabOrder = 0
        object Label2: TLabel
          Left = 13
          Top = 14
          Width = 60
          Height = 12
          Caption = 'Ftp Server'
        end
        object Label3: TLabel
          Left = 13
          Top = 37
          Width = 24
          Height = 12
          Caption = 'User'
        end
        object Label4: TLabel
          Left = 13
          Top = 63
          Width = 48
          Height = 12
          Caption = 'Password'
        end
        object Label5: TLabel
          Left = 13
          Top = 88
          Width = 48
          Height = 12
          Caption = 'Home Dir'
        end
        object Label7: TLabel
          Left = 213
          Top = 14
          Width = 72
          Height = 12
          Caption = '$FTP_SERVER$'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 30444
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object Label8: TLabel
          Left = 213
          Top = 37
          Width = 36
          Height = 12
          Caption = '$USER$'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 30444
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object Label9: TLabel
          Left = 213
          Top = 63
          Width = 60
          Height = 12
          Caption = '$PASSWORD$'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 30444
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object Label10: TLabel
          Left = 213
          Top = 88
          Width = 60
          Height = 12
          Caption = '$HOME_DIR$'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 30444
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object Label11: TLabel
          Left = 13
          Top = 112
          Width = 42
          Height = 12
          Caption = 'Sub Dir'
        end
        object Edit2: TEdit
          Left = 85
          Top = 10
          Width = 121
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 0
          Text = 'app.snudh.org'
        end
        object Edit3: TEdit
          Left = 85
          Top = 34
          Width = 121
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 1
          Text = 'app_manager'
        end
        object Edit4: TEdit
          Left = 85
          Top = 58
          Width = 121
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          PasswordChar = '*'
          TabOrder = 2
          Text = 'Manager'
        end
        object ComboBox1: TComboBox
          Left = 85
          Top = 106
          Width = 121
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          ItemIndex = 0
          TabOrder = 3
          Text = '/bin'
          Items.Strings = (
            '/bin'
            '/cfg'
            '/dll'
            '/media'
            '/notice')
        end
        object ComboBox3: TComboBox
          Left = 85
          Top = 82
          Width = 121
          Height = 20
          Style = csDropDownList
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          ItemIndex = 0
          TabOrder = 4
          Text = '/var/SNUDH_App/mis'
          OnChange = ComboBox3Change
          Items.Strings = (
            '/var/SNUDH_App/mis'
            '/var/SNUDH_App/ocs')
        end
      end
      object Panel11: TPanel
        Left = 6
        Top = 364
        Width = 315
        Height = 187
        Align = alClient
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        BorderWidth = 8
        Color = clWindow
        ParentBiDiMode = False
        TabOrder = 1
        object Memo2: TMemo
          Left = 8
          Top = 8
          Width = 299
          Height = 171
          Align = alClient
          BorderStyle = bsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 10485760
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentFont = False
          ScrollBars = ssVertical
          TabOrder = 0
        end
      end
      object Panel12: TPanel
        Left = 6
        Top = 324
        Width = 315
        Height = 40
        Align = alTop
        Alignment = taLeftJustify
        BorderWidth = 12
        Caption = #49892#54665#44208#44284
        TabOrder = 2
        object Label12: TLabel
          Left = 146
          Top = 13
          Width = 156
          Height = 14
          Align = alRight
          Caption = '('#51204#49569#44208#44284#47484' '#54869#51064#54616#49464#50836'!!!)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
      end
      object Panel13: TPanel
        Left = 6
        Top = 227
        Width = 315
        Height = 97
        Align = alTop
        BevelOuter = bvNone
        BorderWidth = 8
        Color = clWindow
        TabOrder = 3
        object Memo1: TMemo
          Left = 8
          Top = 8
          Width = 299
          Height = 81
          Align = alClient
          BorderStyle = bsNone
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Lines.Strings = (
            'open $FTP_SERVER$'
            'user'
            '$USER$'
            '$PASSWORD$'
            'cd $HOME_DIR$')
          ScrollBars = ssVertical
          TabOrder = 0
        end
      end
      object Panel14: TPanel
        Left = 6
        Top = 187
        Width = 315
        Height = 40
        Align = alTop
        Caption = 'Ftp Command Templet'
        TabOrder = 4
      end
      object Panel15: TPanel
        Left = 6
        Top = 6
        Width = 315
        Height = 40
        Align = alTop
        Caption = 'Ftp Connection Info.'
        TabOrder = 5
      end
    end
    object Panel3: TPanel
      Left = 337
      Top = 4
      Width = 623
      Height = 557
      Align = alClient
      BorderWidth = 4
      TabOrder = 1
      object Splitter1: TSplitter
        Left = 245
        Top = 85
        Width = 6
        Height = 467
        Beveled = True
      end
      object Panel6: TPanel
        Left = 5
        Top = 85
        Width = 240
        Height = 467
        Align = alLeft
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 0
        object Panel4: TPanel
          Left = 6
          Top = 6
          Width = 228
          Height = 30
          Align = alTop
          TabOrder = 0
          object DriveComboBox1: TDriveComboBox
            Left = 7
            Top = 6
            Width = 213
            Height = 18
            DirList = DirectoryListBox1
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            TabOrder = 0
          end
        end
        object Panel5: TPanel
          Left = 6
          Top = 36
          Width = 228
          Height = 425
          Align = alClient
          BorderWidth = 4
          TabOrder = 1
          object DirectoryListBox1: TDirectoryListBox
            Left = 5
            Top = 5
            Width = 218
            Height = 415
            Align = alClient
            BevelInner = bvLowered
            BevelOuter = bvRaised
            Ctl3D = True
            DirLabel = Label6
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 16
            ParentCtl3D = False
            TabOrder = 0
            OnChange = DirectoryListBox1Change
          end
        end
      end
      object Panel7: TPanel
        Left = 251
        Top = 85
        Width = 367
        Height = 467
        Align = alClient
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 1
        object Panel9: TPanel
          Left = 6
          Top = 6
          Width = 355
          Height = 30
          Align = alTop
          Alignment = taLeftJustify
          BorderWidth = 8
          Caption = 'Filter'
          TabOrder = 0
          object ComboBox2: TComboBox
            Left = 61
            Top = 5
            Width = 289
            Height = 20
            Style = csDropDownList
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 12
            TabOrder = 0
            OnChange = ComboBox2Change
            Items.Strings = (
              
                'All files                                                       ' +
                '                 |*.*'
              
                #50696#49328#54924#44228' Exe files                                                  ' +
                '             |GC*.exe'
              
                #51064#49324#44288#47532' Exe files                                                  ' +
                '             |GA*.exe'
              
                #44553#50668#44288#47532' Exe files                                                  ' +
                '             |GB*.exe'
              
                #44396#47588#51116#44256' Exe files                                                  ' +
                '             |GE*.exe'
              
                #51068#48152#44288#47532'(MIS) Exe files                                             ' +
                '             |G*.exe'
              
                #44048#50684#44288#47532' Exe files                                                  ' +
                '             |SLG*.exe'
              
                #51076#49345#44160#49324' Exe files                                                  ' +
                '             |SLX*.*'
              
                'Exe files                                                       ' +
                '                 |*.exe'
              
                'Query files                                                     ' +
                '                 |*.sql'
              
                'Config files                                                    ' +
                '                 |*.cfg'
              
                'Text files                                                      ' +
                '                 |*.txt'
              
                'Library files                                                   ' +
                '                 |*.dll')
          end
        end
        object Panel16: TPanel
          Left = 6
          Top = 411
          Width = 355
          Height = 50
          Align = alBottom
          TabOrder = 1
          object BitBtn3: TBitBtn
            Left = 149
            Top = 7
            Width = 100
            Height = 35
            Caption = '&Upload'
            TabOrder = 0
            OnClick = BitBtn3Click
          end
          object BitBtn1: TBitBtn
            Left = 248
            Top = 7
            Width = 100
            Height = 35
            Caption = '&Close'
            TabOrder = 1
            OnClick = BitBtn1Click
          end
          object CheckBox2: TCheckBox
            Left = 6
            Top = 17
            Width = 139
            Height = 17
            Caption = #50629#47196#46300' '#50756#47308#54980' '#51333#47308'?'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 21503
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
        end
        object FileListBox1: TFileList
          Left = 6
          Top = 36
          Width = 355
          Height = 375
          Align = alClient
          BorderStyle = bsNone
          OnDblClick = FileListBox1DblClick
          ReadOnly = True
          MultiSelect = True
          SortType = stText
          TabOrder = 2
          ViewStyle = vsReport
          OnKeyDown = FileListBox1KeyDown
          AcceptFiles = True
          FileTypes = [ftArchive, ftReadonly, ftSystem, ftHidden, ftTemporary, ftAll]
          DisplayParentDir = False
          Mask = '*.*'
          SortColumn = fiModified
          ViewColumns = [fiName, fiSize, fiType, fiModified, fiCreated, fiLastAccess, fiAttributes, fiDosName, fiDosExt, fiPath, fiAll]
        end
      end
      object GroupBox1: TGroupBox
        Left = 5
        Top = 5
        Width = 613
        Height = 60
        Align = alTop
        TabOrder = 2
        object Label1: TLabel
          Left = 19
          Top = 27
          Width = 48
          Height = 12
          Caption = 'UPX Path'
        end
        object Edit1: TEdit
          Left = 83
          Top = 23
          Width = 348
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 0
          Text = 'C:\WINDOWS\UPX.EXE'
        end
        object BitBtn2: TBitBtn
          Left = 437
          Top = 22
          Width = 22
          Height = 21
          Caption = '...'
          TabOrder = 1
          OnClick = BitBtn2Click
        end
      end
      object Panel8: TPanel
        Left = 5
        Top = 65
        Width = 613
        Height = 20
        Align = alTop
        BevelOuter = bvNone
        BorderWidth = 4
        TabOrder = 3
        object Label6: TLabel
          Left = 4
          Top = 4
          Width = 605
          Height = 12
          Align = alClient
          AutoSize = False
          Caption = 'D:\dev\src\mis\'#44288#47532#46020#44396'\upr'
        end
      end
      object CheckBox1: TCheckBox
        Left = 19
        Top = 4
        Width = 97
        Height = 17
        Caption = 'UPX Use?'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = CheckBox1Click
      end
    end
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '*.exe'
    FileName = 'upx.exe'
    Filter = 'UPX Compress file|*.exe'
    Title = 'UPX Program Path?'
    Left = 452
    Top = 252
  end
  object ShellChangeNotifier1: TShellChangeNotifier
    NotifyFilters = [nfFileNameChange, nfDirNameChange, nfSizeChange, nfWriteChange]
    Root = 'C:\'
    WatchSubTree = True
    OnChange = ShellChangeNotifier1Change
    Left = 457
    Top = 321
  end
end
