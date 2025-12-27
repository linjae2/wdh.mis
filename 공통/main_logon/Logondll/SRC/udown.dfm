object fDown: TfDown
  Left = 388
  Top = 294
  BorderIcons = []
  BorderStyle = bsNone
  ClientHeight = 49
  ClientWidth = 224
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  WindowState = wsMinimized
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 224
    Height = 49
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = #54872#44221#49444#51221#51473#51077#45768#45796'.'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #46027#50880#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 3
  end
  object UltraGridLocal: TUltraGrid
    Left = 8
    Top = 96
    Width = 297
    Height = 113
    ColCount = 3
    FixedCols = 0
    RowCount = 100
    TabOrder = 0
    Visible = False
    ColWidths = (
      77
      71
      126)
  end
  object UltraGridServer: TUltraGrid
    Left = 336
    Top = 96
    Width = 320
    Height = 113
    ColCount = 3
    FixedCols = 0
    RowCount = 100
    TabOrder = 1
    Visible = False
    ColWidths = (
      56
      100
      134)
  end
  object Button1: TButton
    Left = 280
    Top = 328
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 2
    OnClick = Button1Click
  end
  object StarFtp1: TStarFtp
    FtpServer = '128.13.0.32'
    FtpPort = 21
    UserName = 'wamcnt'
    UserPassword = 'wamc'
    TransferMode = BinaryTransfer
    InitialDirectory = '//wamc/bin'
    OnFtpError = StarFtp1FtpError
    WinsockStarted = False
    Version = 'TFtp 1.4.2'
    OnLoggedIn = StarFtp1LoggedIn
    OnDirectoryChanged = StarFtp1DirectoryChanged
    OnDirectoryCreated = StarFtp1DirectoryCreated
    OnDirectoryDeleted = StarFtp1DirectoryDeleted
    OnFileDeleted = StarFtp1FileDeleted
    OnFileReceived = StarFtp1FileReceived
    OnListingDone = StarFtp1ListingDone
    OnFileRenamed = StarFtp1FileRenamed
    ServerType = ftpstWINDOWSNT
    TimeOutConnect = 30
    TimeOutArp = 30
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 500
    OnTimer = Timer1Timer
    Left = 672
    Top = 8
  end
end
