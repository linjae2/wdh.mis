unit GA3070T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, DB, ADODB, ComCtrls, Gauges, ExtCtrls, Grids, BaseGrid,
   AdvGrid;

type
   TGA3070S = class(TForm)
      sg_Grid: TAdvStringGrid;
      Panel1: TPanel;
      Gauge1: TGauge;
      Label4: TLabel;
      Label5: TLabel;
      Animate1: TAnimate;
      StatusBar1: TStatusBar;
      GroupBox1: TGroupBox;
      bbt_close: TBitBtn;
      btn_EXCEL: TBitBtn;
      bbt_Delete: TBitBtn;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      SearchQuery: TADOQuery;
    OpenDialog1: TOpenDialog;
    Svdlg_File: TSaveDialog;
    rg1: TGroupBox;
    ch1: TRadioButton;
    ch2: TRadioButton;
      procedure bbt_closeClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure sg_GridCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_GridKeyPress(Sender: TObject; var Key: Char);
      procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
    procedure BitBtn2Click(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GA3070S: TGA3070S;

implementation

uses GADMCOT, mUtils;

{$R *.dfm}

procedure TGA3070S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3070S.BitBtn1Click(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc, nRow: Integer;
   sDept_cd : String;
begin

   case MessageDlg('면허번호를 일괄 등록하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
      mrNo: Exit;
   end;

   try
      Panel1.Visible := True;
      Gauge1.Progress := 0;
      Gauge1.MaxValue := sg_Grid.RowCount;

      //sysDelay(1);
      with sg_Grid do
      begin
         try
            wQuery := TADOQuery.Create(Application);
            wQuery.Connection := GADMCOS.ADOConn;
            wRc := begin_work(wQuery);
            Application.ProcessMessages;
            Gauge1.Progress := 0;
            Gauge1.MaxValue := sg_Grid.RowCount - 1;
            for nRow := 1 to sg_Grid.RowCount - 1 do
            begin
               if Trim(Cells[1, nRow]) <> '' then
               begin
                  with wQuery do
                  begin
                     Sql.BeginUpdate;
                     Sql.Clear;
                     Sql.Add(' UPDATE GAINSAMT  SET ');
                     if ch1.Checked then
                       Sql.Add('   LICNO     = :LICNO     ');
                     if ch2.Checked then
                       Sql.Add('   REGIT_NO  = :REGIT_NO  ');
                     Sql.Add(' WHERE ID = :ID ');
                     Sql.EndUpdate;
                     Parameters.ParamByName('ID').Value := Trim(Cells[1, nRow]);
                     if ch1.Checked then
                        Parameters.ParamByName('LICNO').Value := Trim(Cells[4, nRow]);
                     if ch2.Checked then
                        Parameters.ParamByName('REGIT_NO').Value := Trim(Cells[4, nRow]);
                     ExecSql;

                     if ch1.Checked then
                     begin
                           Try
                               wQuery.SQL.Clear;
                               wQuery.SQL.ADD( ' SELECT DEPT_CD FROM GAINSAMT WHERE ID = :ID '  );
                               Parameters.ParamByName('ID').Value := Trim(Cells[1, nRow]);
                               Open;
                               sDept_cd := Fields[0].AsString;
                               if Trim(sDept_cd) <> '' then
                               begin
                                   wQuery.SQL.Clear;
                                   wQuery.SQL.ADD( ' INSERT INTO GAQULICT ( '  );
                                   wQuery.SQL.ADD( ' ID,LIC_CD,LIC_ACQ_DTE,LIC_NO,ORGN_CD,EDIT_DTE,EDIT_ID ) '  );
                                   wQuery.SQL.ADD( ' VALUES ( :ID,:LIC_CD,:LIC_ACQ_DTE,:LIC_NO,:ORGN_CD,CONVERT(CHAR(8),GETDATE(),112),' + QuotedStr(s_UserID) + ' ) ');
                                   Parameters.ParamByName('ID').Value := Trim(Cells[1, nRow]);
                                   if sDept_cd <> '13CA' then
                                      Parameters.ParamByName('LIC_CD').Value := '122'
                                   else
                                      Parameters.ParamByName('LIC_CD').Value := '128';
                                   Parameters.ParamByName('LIC_ACQ_DTE').Value := Trim(Cells[5, nRow]);
                                   Parameters.ParamByName('LIC_NO').Value := Trim(Cells[4, nRow]);
                                   Parameters.ParamByName('ORGN_CD').Value := '323';
                                   wQuery.ExecSQL;
                               end;
                           Except on E : Exception do
                             begin
                               Continue;
                             end;
                           end;
                     end;
                     
                  end;
               end;
               Gauge1.Progress := Gauge1.Progress + 1;
            end;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wQuery);
               Panel1.Visible := False;
               Screen.Cursor := crDefault;
               wQuery.Destroy;
               ShowMessage('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
      wRc := commit_work(wQuery);
      ShowMessage(' 신규 등록을 완료하였습니다.');
   finally
      Panel1.Visible := False;
      wQuery.Destroy
   end;
end;

procedure TGA3070S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3070S := nil;
   Action := CaFree;
end;

procedure TGA3070S.bbt_DeleteClick(Sender: TObject);
begin
   sg_Grid.RemoveRows(sg_Grid.Row, 1);
   AutoCountRowNumDisplayGrid1(sg_Grid);
end;

procedure TGA3070S.sg_GridCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
begin
   AutoCountRowNumDisplayGrid1(sg_Grid);
   //   AutoSizeGridColumnSync(sg_Grid, ACol);
end;

procedure TGA3070S.sg_GridKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA3070S.sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   if (ARow = 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGA3070S.BitBtn2Click(Sender: TObject);
begin
   if OpenDialog1.Execute then
   begin
      if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
         sg_Grid.LoadFromXLS(OpenDialog1.FileName)
      else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
         sg_Grid.LoadFromCSV(OpenDialog1.FileName);
   end;

end;

procedure TGA3070S.btn_EXCELClick(Sender: TObject);
var
  s_FileName : String;
begin
   Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
   Svdlg_File.Filter := 'XLS files (*.xls)|*.xls';
   Svdlg_File.FilterIndex := 1;

   if Svdlg_File.Execute then
   begin
      s_FileName := Svdlg_File.FileName;
      sg_Grid.SaveToXLS(s_FileName + '.xls');
      MessageDlg('조회내용의 PC저장을 완료하였습니다.', mtInformation, [mbOK], 0);
   end;
end;

end.

