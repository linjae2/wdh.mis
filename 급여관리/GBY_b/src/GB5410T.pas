unit GB5410T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin,
   DBGrids, Db, DBClient, ADODB, Excels;

type
   TGB5410S = class(TForm)
      bbt_Exit: TBitBtn;
      bbt_Print: TBitBtn;
      rg_Jobtype: TRadioGroup;
      Panel1: TPanel;
      GroupBox1: TGroupBox;
      Label5: TLabel;
      Label2: TLabel;
      dtp_Adj_Dt: TDateTimePicker;
      dtp_Rep_Dt: TDateTimePicker;
      gbx_ReAdjmt_Id: TGroupBox;
      pn_PersonAct: TPanel;
      lb_Id: TLabel;
      bbt_Id_Insert: TBitBtn;
      bbt_Id_Delete: TBitBtn;
      ed_Id2: TEdit;
      bbt_Clear: TBitBtn;
      DBGrid1: TDBGrid;
      DS_Id: TDataSource;
      DS2: TDataSource;
      gbx_1310B: TGroupBox;
      lb_PrintSort: TLabel;
      lb_Temp1: TLabel;
      lb_Temp2: TLabel;
      cbx_Jobtype_Cd: TCheckBox;
      cbx_Id: TCheckBox;
      pn_Seq1: TPanel;
      pn_Seq2: TPanel;
      pn_Seq3: TPanel;
      cbx_New_Pystep: TCheckBox;
      cbx_Cost_Unt_Cd: TCheckBox;
      cbx_Ssn: TCheckBox;
      bbt_Cancel: TBitBtn;
      bbt_Preview: TBitBtn;
      StatusBar1: TStatusBar;
      Label1: TLabel;
      ed_Id: TEdit;
      CDSet_Id: TADOQuery;
      CDSet_IdID: TStringField;
      CDSet_IdNM: TStringField;
      CDSet_IdLu_JikJong: TStringField;
      CDSet_IdLu_JikGub: TStringField;
      CDSet_IdNEW_PYSTEP: TStringField;
      CDSet_IdIN_HOSPI_DT: TStringField;
      CDSet_IdLu_CostUntCd: TStringField;
      CDSet_IdLu_Lg_Jobtype: TStringField;
      CDSet_IdJOBTYPE_CD: TStringField;
      CDSet_IdJOBTYPE1_CD: TStringField;
      CDSet_IdPOSRK_CD: TStringField;
      CDSet_IdCOST_UNT_CD: TStringField;
      CDSet_IdSSN: TStringField;
      CDSet2: TADOQuery;
      CDSet2ID: TStringField;
      CDSet2NM: TStringField;
      CDSet2Lu_JikJong: TStringField;
      CDSet2Lu_JikGub: TStringField;
      CDSet2NEW_PYSTEP: TStringField;
      CDSet2IN_HOSPI_DT: TStringField;
      CDSet2Lu_CostUntCd: TStringField;
      CDSet2Lu_Lg_Jobtype: TStringField;
      CDSet2JOBTYPE_CD: TStringField;
      CDSet2JOBTYPE1_CD: TStringField;
      CDSet2POSRK_CD: TStringField;
      CDSet2COST_UNT_CD: TStringField;
      CDSet2SSN: TStringField;
      Memo1: TMemo;
      BitBtn1: TBitBtn;
      AdvExcel1: TAdvExcel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure cbx_Jobtype_CdClick(Sender: TObject);
      procedure bbt_CancelClick(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn1Click(Sender: TObject);
   private
      { Private declarations }
      SeqCaption, SeqName: string; {출력순서를 받기위한 변수}
      gJobtype, Index_String: string; {처리 직종을 위한 변수}
      procedure CDDataSet_Open_Procedure(ADJMT_DT, ID, JOBTYPE1_CD: string);
   public
      { Public declarations }
   end;

var
   GB5410S: TGB5410S;

implementation

uses GBDMT, mUtils, GASPLHT, GB5410_2005B, GB5410_2007B;

{$R *.DFM}

procedure TGB5410S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Adj_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '1231');
   dtp_Rep_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GBDMS.CDSet_Sysdate.Active := False;
   Index_String := 'JOBTYPE_CD,DEPT_NM,NM';
end;

procedure TGB5410S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5410S := nil;
   Action := caFree;
end;

procedure TGB5410S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB5410S.Close;
end;

procedure TGB5410S.cbx_Jobtype_CdClick(Sender: TObject);
var
   i, j: Shortint;
   arr_Pn: array[1..3, 1..2] of string; {출력순서를 저장하는 배열}
begin
   SeqCaption := (Sender as TCheckBox).Caption;
   SeqName := (Sender as TCheckBox).Hint;
   arr_Pn[1, 1] := pn_Seq1.Caption;
   arr_Pn[1, 2] := pn_Seq1.Hint;
   arr_Pn[2, 1] := pn_Seq2.Caption;
   arr_Pn[2, 2] := pn_Seq2.Hint;
   arr_Pn[3, 1] := pn_Seq3.Caption;
   arr_Pn[3, 2] := pn_Seq3.Hint;

 
   if ((Sender as TCheckBox).Checked) then
   begin
      {선택된 출력순서를 배열에 저장}
      for i := 1 to 3 do
         if arr_Pn[i, 1] = '' then
         begin
            arr_Pn[i, 1] := SeqCaption;
            arr_Pn[i, 2] := SeqName;

            break;
         end;

      if i = 4 then
         (Sender as TCheckBox).Checked := False;
   end
   else
   begin
      {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
      for i := 1 to 3 do
         if arr_Pn[i, 1] = SeqCaption then
         begin
            for j := i to 2 do
            begin
               arr_Pn[j, 1] := arr_Pn[j + 1, 1];
               arr_Pn[j, 2] := arr_Pn[j + 1, 2];
            end;

            arr_Pn[3, 1] := '';
            arr_Pn[3, 2] := '';

            break;
         end;
   end;

   pn_Seq1.Caption := arr_Pn[1, 1];
   pn_Seq1.Hint := arr_Pn[1, 2];
   pn_Seq2.Caption := arr_Pn[2, 1];
   pn_Seq2.Hint := arr_Pn[2, 2];
   pn_Seq3.Caption := arr_Pn[3, 1];
   pn_Seq3.Hint := arr_Pn[3, 2];
   Index_String := '';
   for i := 1 to 3 do
   begin
      if (i < 3) and (arr_Pn[i + 1, 2] <> '') then
         Index_String := Index_String + arr_Pn[i, 2] + ','
      else
         Index_String := Index_String + arr_Pn[i, 2];
   end;
end;

procedure TGB5410S.bbt_CancelClick(Sender: TObject);
begin
   cbx_Jobtype_Cd.Checked := False; {직    종 Clear}
   cbx_Jobtype_Cd.State := cbUnchecked;
   cbx_New_Pystep.Checked := False; {호    봉 Clear}
   cbx_New_Pystep.State := cbUnchecked;
   cbx_Ssn.Checked := False; {주민번호 Clear}
   cbx_Ssn.State := cbUnchecked;
   cbx_Id.Checked := False; {개인번호 Clear}
   cbx_Id.State := cbUnchecked;
   cbx_Cost_Unt_Cd.Checked := False; {회계단위 Clear}
   cbx_Cost_Unt_Cd.State := cbUnchecked;
   pn_Seq1.Caption := '';
   pn_Seq1.Hint := '';
   pn_Seq2.Caption := '';
   pn_Seq2.Hint := '';
   pn_Seq3.Caption := '';
   pn_Seq3.Hint := '';
end;

procedure TGB5410S.bbt_PreviewClick(Sender: TObject);
var
   sDate: string;
   s_RepDt: string;
begin
   sDate := DateToStr2(dtp_Adj_Dt.Date);
   s_RepDt := DateToStr2(dtp_Rep_Dt.Date);
   gJobtype := JobType1Check(rg_Jobtype.ItemIndex);



   if (Copy(sDate, 1, 4) = '2005') or (Copy(sDate, 1, 4) = '2006') then
   begin
     GB5410_2005R := TGB5410_2005R.Create(Application);
     with GB5410_2005R do
     begin
        GB5410_2005R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2005R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
        begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2005R.Close;
           GB5410_2005R.Free;
           Exit;
        end
        else
        begin
           GB5410_2005R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
           GB5410_2005R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2005R.QuickRep1.Preview
           else
              GB5410_2005R.QuickRep1.Print;

           GB5410_2005R.Close;
        end;
     end;
   end
   else if (Copy(sDate, 1, 4) = '2007') or (Copy(sDate, 1, 4) = '2008') or (Copy(sDate, 1, 4) = '2009') then
   begin
     GB5410_2007R := TGB5410_2007R.Create(Application);
     with GB5410_2007R do
     begin
        GB5410_2007R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2007R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
        begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2007R.Close;
           GB5410_2007R.Free;
           Exit;
        end
        else
        begin
           GB5410_2007R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
           GB5410_2007R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2007R.QuickRep1.Preview
           else
              GB5410_2007R.QuickRep1.Print;

           GB5410_2007R.Close;
        end;
     end;
   end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5410                                |
#|      Description     : 년말정산테이블을 조회한다.(근로소득원천징수영수증용)|
#|      AUTHOR          :                                                     |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}

procedure TGB5410S.CDDataSet_Open_Procedure(ADJMT_DT, ID, JOBTYPE1_CD: string);
begin
   try
      GASPLHS := TGASPLHS.Create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      if (Copy(Trim(ADJMT_DT),1,4) = '2005') or (Copy(Trim(ADJMT_DT),1,4) = '2006') then
      begin
        with GB5410_2005R.CDSet1 do
        begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
           // 중간정산자들의 연말정산 내역을 엑셀로 내려받기 위한 일시적 쿼리(2007-02-14 신정선 요청)
           // Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if Trim(JOBTYPE1_CD) <> '' then
              Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');

           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
        end;
      end
      else if (Copy(Trim(ADJMT_DT),1,4) = '2007') or (Copy(Trim(ADJMT_DT),1,4) = '2008') or (Copy(Trim(ADJMT_DT),1,4) = '2009') then
      begin
        with GB5410_2007R.CDSet1 do
        begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
           // 중간정산자들의 연말정산 내역을 엑셀로 내려받기 위한 일시적 쿼리(2007-02-14 신정선 요청)
           // Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if Trim(JOBTYPE1_CD) <> '' then
              Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');

           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
        end;
      end;
    finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;
end;

procedure TGB5410S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB5410S.BitBtn1Click(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
   sDate, gJobtype: string;
   s_YMD, sOrder: string;
   s_RepDt: string;
begin
   try
      AdvExcel1.Connect;
      if not AdvExcel1.Connected then
      begin
         MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
         Exit;
      end;

      AdvExcel1.StartTable;
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      sDate := DateToStr2(dtp_Adj_Dt.Date);
      s_RepDt := DateToStr2(dtp_Rep_Dt.Date);
      gJobtype := JobType1Check(rg_Jobtype.ItemIndex);

      if (Copy(sDate, 1, 4) = '2005') or (Copy(sDate, 1, 4) = '2006') then
      begin
          GB5410_2005R := TGB5410_2005R.Create(Application);
          CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
          with GB5410_2005R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
      end
      else if (Copy(sDate, 1, 4) = '2007') or (Copy(sDate, 1, 4) = '2008') or (Copy(sDate, 1, 4) = '2009') then
      begin
          GB5410_2007R := TGB5410_2007R.Create(Application);
          CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
          with GB5410_2007R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
      end;
   finally
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
   end;
end;

end.

