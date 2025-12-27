unit GA3060T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, DB, ADODB, ComCtrls, Gauges, ExtCtrls, Grids, BaseGrid,
   AdvGrid;

type
   TGA3060S = class(TForm)
      sg_Grid: TAdvStringGrid;
      Panel1: TPanel;
      Gauge1: TGauge;
      Label4: TLabel;
      Label5: TLabel;
      Animate1: TAnimate;
      StatusBar1: TStatusBar;
      GroupBox1: TGroupBox;
      Label1: TLabel;
      DTP1: TDateTimePicker;
      bbt_close: TBitBtn;
      btn_EXCEL: TBitBtn;
      bbt_Delete: TBitBtn;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      SearchQuery: TADOQuery;
    OpenDialog1: TOpenDialog;
    Svdlg_File: TSaveDialog;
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
    procedure FormShow(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GA3060S: TGA3060S;

implementation

uses GADMCOT, mUtils;

{$R *.dfm}

procedure TGA3060S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3060S.BitBtn1Click(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc, nRow: Integer;
begin

   case MessageDlg('일괄 신규개인번호를 등록하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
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
                     Sql.Add(' INSERT INTO GAINSAMT  ( ');
                     Sql.Add('   ID             ,NM             ,ENG_NM         ,SSN             ');
                     Sql.Add('  ,BRTH           ,SEX_CLS        ,JOBTYPE_CD     ,POSRK_CD       ');
                     Sql.Add('  ,COST_UNT_CD    ,IN_DTE         ,DEPT_CD        ,HPHONE_NO      ,ADDR ,EMAIL_ADDR           ');
                     Sql.Add('  ,EDIT_DTE       ,EDIT_ID        ,PWD            ) VALUES ( ');
                     Sql.Add('   :ID             ,:NM           ,:ENG_NM         ,:SSN             ');
                     Sql.Add('  ,:BRTH           ,:SEX_CLS      ,''16''          ,''25''           ');
                     Sql.Add('  ,''23AO''        ,:IN_DTE       ,''23AO''        ,:HPHONE_NO      ,:ADDR2 ,:EMAIL_ADDR          ');
                     Sql.Add('  ,CONVERT(CHAR(8),GETDATE(),112)       ,:EDIT_ID        ,:PWD    )  ');
                     Sql.EndUpdate;
                     Parameters.ParamByName('ID').Value := Trim(Cells[1, nRow]);
                     Parameters.ParamByName('NM').Value := Trim(Cells[2, nRow]);
                     Parameters.ParamByName('ENG_NM').Value := Trim(Cells[3, nRow]);
                     Parameters.ParamByName('SSN').Value := Trim(Cells[4, nRow]);
                     Parameters.ParamByName('BRTH').Value := '19' + Copy(Trim(Cells[4, nRow]), 1, 6);
                     if Copy(Trim(Cells[4, nRow]), 7, 1) = '1' then
                        Parameters.ParamByName('SEX_CLS').Value := '1'
                     else
                        Parameters.ParamByName('SEX_CLS').Value := '2';
                     Parameters.ParamByName('IN_DTE').Value := DateToStr2(DTP1.Date);
                     Parameters.ParamByName('HPHONE_NO').Value := Trim(Cells[6, nRow]);
                     Parameters.ParamByName('ADDR2').Value := Trim(Cells[5, nRow]);
                     Parameters.ParamByName('EDIT_ID').Value := s_UserId;
                     Parameters.ParamByName('PWD').Value := '1';
                     Parameters.ParamByName('EMAIL_ADDR').Value := Trim(Cells[7, nRow]);
                     ExecSql;

                     SearchQuery.SQL.Clear;
                     SearchQuery.SQL.Text := ' SELECT ISNULL(MAX(SEQ),0) SEQ FROM GAAPOINT '
                        + ' WHERE ID = ' + QuotedStr(Trim(Cells[1, nRow])) + ' '
                        + '   AND DTE = ' + QuotedStr(DateToStr2(DTP1.Date)) + ' ';

                     SearchQuery.Open;

                     wQuery.SQL.Clear;
                     wQuery.SQL.Text := ' INSERT INTO GAAPOINT( '
                        + ' ID, SEQ, DTE, CLS_CD, JOBTYPE_CD,  '
                        + ' POSRK_CD, PYSTEP, BLN_CD, '
                        + ' WKAT_CD, JOB_CD, EDIT_DTE, EDIT_ID  ) '
                        + ' VALUES ( '
                        + '  RTRIM(' + QuotedStr(Trim(Cells[1, nRow])) + ') '
                        + '  , ' + IntToStr(SearchQuery.FieldByName('SEQ').AsInteger + 1) + ''
                        + '  , RTRIM(''' + DateToStr2(DTP1.Date) + ''') '
                        + '  , ''12''    '
                        + '  , ''16''    '
                        + '  , ''25''    '
                        + '  , NULL      '
                        + '  , ''23AO''  '
                        + '  , ''23AO''  '
                        + '  , NULL      '
                        + '  , CONVERT(VARCHAR(8), GETDATE(), 112) '
                        + '  , RTRIM(''' + s_UserID + ''')) ';
                     wQuery.ExecSQL;

                     wQuery.SQL.Clear;
                     wQuery.SQL.Text := ' EXEC PRC_GAAPOINT ' + QuotedStr(Trim(Cells[1, nRow])) + ' ';
                     wQuery.ExecSQL;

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

procedure TGA3060S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3060S := nil;
   Action := CaFree;
end;

procedure TGA3060S.bbt_DeleteClick(Sender: TObject);
begin
   sg_Grid.RemoveRows(sg_Grid.Row, 1);
   AutoCountRowNumDisplayGrid1(sg_Grid);
end;

procedure TGA3060S.sg_GridCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
begin
   AutoCountRowNumDisplayGrid1(sg_Grid);
   //   AutoSizeGridColumnSync(sg_Grid, ACol);
end;

procedure TGA3060S.sg_GridKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA3060S.sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   if (ARow = 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGA3060S.BitBtn2Click(Sender: TObject);
begin
   if OpenDialog1.Execute then
   begin
      if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
         sg_Grid.LoadFromXLS(OpenDialog1.FileName)
      else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
         sg_Grid.LoadFromCSV(OpenDialog1.FileName);
   end;

end;

procedure TGA3060S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := True;
   DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   GADMCOS.CDSet_Sysdate.Active := False;
end;

procedure TGA3060S.btn_EXCELClick(Sender: TObject);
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

