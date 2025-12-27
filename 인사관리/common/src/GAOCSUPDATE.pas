unit GAOCSUPDATE;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ExtCtrls, ComCtrls, sButtonControl, sCustomButton, DB, ADODB,
   Grids, DBGrids, Gauges, StdCtrls;

type
   TGAOCSUP = class(TForm)
      StatusBar1: TStatusBar;
      Panel1: TPanel;
      Panel2: TPanel;
      sBitBtn8: TsBitBtn;
      sBitBtn1: TsBitBtn;
      sClose: TsBitBtn;
      DBGrid1: TDBGrid;
      CDSet1: TADOQuery;
      DataSource1: TDataSource;
      ADOQuery2: TADOQuery;
      ocs_master: TADOQuery;
      DBGrid2: TDBGrid;
      DataSource2: TDataSource;
      Panel3: TPanel;
      Gauge1: TGauge;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    rg1: TRadioButton;
    rg2: TRadioButton;
    rg3: TRadioButton;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
      procedure sCloseClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure sBitBtn8Click(Sender: TObject);
      procedure sBitBtn1Click(Sender: TObject);
    procedure rg1Click(Sender: TObject);
   private
      { Private declarations }
      function Insert_OcsMasterData(sid: string): Integer;
   public
      { Public declarations }
   end;

var
   GAOCSUP: TGAOCSUP;

implementation

{$R *.dfm}

uses GADMCOT, mutils;

procedure TGAOCSUP.sCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGAOCSUP.FormShow(Sender: TObject);
begin
   if CDSet1.Active = False then
      CDSet1.Active := True;
   if ocs_master.Active = False then
      ocs_master.Active := True;
end;

procedure TGAOCSUP.sBitBtn8Click(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;
   with CDSet1 do
   begin
      begin_work(ADOQuery2);
      try
         Gauge1.Progress := 0;
         Gauge1.MaxValue := CDSet1.RecordCount;
         First;
         while not Eof do
         begin
            with ADOQuery2 do
            begin
               sql.Clear;
               Sql.Add(' EXEC ocsmaster_update ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ');
               ExecSql;
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            Next;
         end;
      except on E: Exception do
         begin
            rollback_work(ADOQuery2);
            Showmessage('실패');
            Exit;
         end;
      end;
      commit_work(ADOQuery2);
      Showmessage('환료');
      ocs_master.Refresh;
   end;
end;

function TGAOCSUP.Insert_OcsMasterData(sid: string): Integer;
var
   iResult: Integer;
   aQuery: TADOQuery;
   mdeptcd, wdeptcd, wardno, groupw, groupb, yyyymmdd, nurselvl, nurse: string;
begin
   iResult := 1;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GADMCOS.ADOConn;
      with aQuery do
      begin
         Sql.Clear;
         Sql.Add('SELECT ID,NM,DEPT_CD,COST_UNT_CD,JOBTYPE_CD,POSRK_CD,DUTY_CD1,RET_DT FROM GAINSAMT');
         Sql.Add('WHERE ID = ' + QuotedStr(sid) + ' ');
         Open;
         if RecordCount > 0 then
         begin
            mdeptcd := '';
            wdeptcd := '';
            wardno := '';
            groupw := '';
            groupb := '';
            yyyymmdd := '';
            nurselvl := '';
            nurse := '';

         end;
      end;
   except on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   aQuery.Destroy;
   Result := iResult;
end;

procedure TGAOCSUP.sBitBtn1Click(Sender: TObject);
begin
   with CDSet1 do
   begin
      Sql.BeginUpdate;
      Sql.Clear;
      Sql.Add('SELECT * FROM GAINSAMT A');
      Sql.Add('WHERE 1 = 1  ');
      if CheckBox3.Checked = True then
      Sql.Add('  AND RTRIM(RET_DTE) IS NOT NULL ');
      if CheckBox1.Checked = True then
      Sql.Add('  AND RTRIM(RET_DTE) IS NULL ');
      if CheckBox2.Checked = True then
      Sql.Add('  AND ID NOT IN (select userid from ocs..cousermt)  ');

      if rg1.Checked then
      Sql.Add('  AND JOBTYPE_CD IN (''16'',''97'') ')
      else if rg2.Checked then
      Sql.Add('  AND JOBTYPE_CD IN (''20'',''21'',''22'') ')
      else if rg3.Checked then
      Sql.Add('  AND JOBTYPE_CD NOT IN (''16'',''97'',''20'',''21'',''22'') ');
      Sql.EndUpdate;
      Open;
   end;
end;

procedure TGAOCSUP.rg1Click(Sender: TObject);
begin
  sBitBtn1Click(nil);
end;

end.

