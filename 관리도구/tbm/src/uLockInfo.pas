unit uLockInfo;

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
   DB,
   ADODB,
   Grids,
   DBGrids,
   ExtCtrls,
   Buttons;

type
   TfrmLockInfo = class(TForm)
      DataSource1: TDataSource;
      ADOQuery1: TADOQuery;
      DataSource2: TDataSource;
      ADOQuery2: TADOQuery;
      Panel1: TPanel;
      ADOQuery3: TADOQuery;
      DataSource3: TDataSource;
      SpeedButton1: TSpeedButton;
      SpeedButton2: TSpeedButton;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    DBGrid3: TDBGrid;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    ADOQuery3TNAME: TStringField;
    ADOQuery3TCOMMENT: TStringField;
    ADOQuery3COLUMNID: TSmallintField;
    ADOQuery3CNAME: TStringField;
    ADOQuery3COMMENT: TStringField;
    ADOQuery3DATATYPE: TStringField;
    ADOQuery3LENGTH: TIntegerField;
    ADOQuery3PREC: TWordField;
    ADOQuery3SCALE: TWordField;
    ADOQuery3STATUS: TWordField;
    ADOQuery3NULLYN: TStringField;
    ADOQuery3PK: TStringField;
    ADOQuery3FLAG: TStringField;
    ADOQuery2name: TStringField;
    ADOQuery2id: TIntegerField;
    ADOQuery2uid: TIntegerField;
    ADOQuery2type: TStringField;
    ADOQuery2userstat: TSmallintField;
    ADOQuery2sysstat: TSmallintField;
    ADOQuery2indexdel: TSmallintField;
    ADOQuery2schemacnt: TSmallintField;
    ADOQuery2sysstat2: TIntegerField;
    ADOQuery2crdate: TDateTimeField;
    ADOQuery2expdate: TDateTimeField;
    ADOQuery2deltrig: TIntegerField;
    ADOQuery2instrig: TIntegerField;
    ADOQuery2updtrig: TIntegerField;
    ADOQuery2seltrig: TIntegerField;
    ADOQuery2ckfirst: TIntegerField;
    ADOQuery2cache: TSmallintField;
    ADOQuery2audflags: TIntegerField;
    ADOQuery2objspare: TIntegerField;
    ADOQuery2versionts: TVarBytesField;
    ADOQuery2loginame: TStringField;
    ADOQuery1fid: TSmallintField;
    ADOQuery1spid: TSmallintField;
    ADOQuery1loid: TIntegerField;
    ADOQuery1locktype: TStringField;
    ADOQuery1table_id: TIntegerField;
    ADOQuery1page: TIntegerField;
    ADOQuery1row: TSmallintField;
    ADOQuery1dbname: TStringField;
    ADOQuery1class: TStringField;
    ADOQuery1context: TStringField;
      procedure SpeedButton2Click(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   frmLockInfo: TfrmLockInfo;

implementation
uses
   uMainMDI;

{$R *.dfm}

procedure TfrmLockInfo.SpeedButton2Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmLockInfo.SpeedButton1Click(Sender: TObject);
begin
   self.ADOQuery1.Close;
   self.ADOQuery1.Open;
end;

procedure TfrmLockInfo.DBGrid1DblClick(Sender: TObject);
begin
   self.ADOQuery2.Close;
   self.ADOQuery3.Close;

   self.ADOQuery2.Parameters.ParamByName('table_id').Value := self.ADOQuery1.fieldbyname('table_id').AsInteger;
   self.ADOQuery3.Parameters.ParamByName('table_id').Value := self.ADOQuery1.fieldbyname('table_id').AsInteger;
   self.ADOQuery3.Parameters.ParamByName('table_id2').Value := self.ADOQuery1.fieldbyname('table_id').AsInteger;

   self.ADOQuery2.Open;
   self.ADOQuery3.Open;
end;

procedure TfrmLockInfo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfrmLockInfo.FormDestroy(Sender: TObject);
begin
frmLockInfo := nil;
end;

end.

