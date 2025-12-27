unit GC9004T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   DB,
   Grids,
   DBGrids,
   ADODB,
   ComCtrls,
   ExtCtrls,
   DBCtrls,
   StdCtrls,
   Mask,
   Buttons,
   Menus;

type
   TGC9004S = class(TForm)
      Panel1: TPanel;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      Panel4: TPanel;
      Panel3: TPanel;
      ADOQuery1: TADOQuery;
      DBGrid1: TDBGrid;
      DataSource1: TDataSource;
      Panel8: TPanel;
      DBNavigator1: TDBNavigator;
      Panel5: TPanel;
      Panel7: TPanel;
      DBGrid2: TDBGrid;
      Panel9: TPanel;
      DBNavigator2: TDBNavigator;
      ADOQuery2: TADOQuery;
      DataSource2: TDataSource;
      ADOQuery1ACCT_CD: TStringField;
      ADOQuery1REG_DTE: TStringField;
      ADOQuery1RATIO: TBCDField;
      ADOQuery1USE_CD: TStringField;
      ADOQuery1UPT_DTE: TStringField;
      ADOQuery2VENDOR_CD: TStringField;
      ADOQuery2REG_DTE: TStringField;
      ADOQuery2RATIO: TBCDField;
      ADOQuery2USE_CD: TStringField;
      ADOQuery2UPT_DTE: TStringField;
      Panel10: TPanel;
      BitBtn1: TBitBtn;
      ADOQuery1lu_acct_cd: TStringField;
      ADOQuery2lu_vendor_cd: TStringField;
      ADOQuery2BIZSNO: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure DBGridTitleClick(Column: TColumn);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9004S: TGC9004S;

implementation

uses
   GCCMNDMT,
   GCCommon;

{$R *.dfm}

procedure TGC9004S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC9004S.FormDestroy(Sender: TObject);
begin
   GC9004S := nil;
end;

procedure TGC9004S.FormShow(Sender: TObject);
begin
   if not GCCmnDMS.CDSetAC.Active then
      GCCmnDMS.CDSetAC.Open;
   if not GCCmnDMS.CDSetVC.Active then
      GCCmnDMS.CDSetVC.Open;

   self.ADOQuery1.Open;
   self.ADOQuery2.Open;
end;

procedure TGC9004S.DBGridTitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
