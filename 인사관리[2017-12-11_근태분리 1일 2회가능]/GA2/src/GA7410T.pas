//------------------------------------------------------------------------------
// 프로그램명 : 인턴배치관리(GA7400S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA7410T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Spin, Grids, DBGridEH, Buttons, ExtCtrls, AxCtrls, OleCtrls, Variants,
   vcf1, Db, DBClient, DBGrids, ComCtrls, ADODB, Excels;

type
   TGA7410S = class(TForm)
      DS1: TDataSource;
      GroupBox1: TGroupBox;
      bbt_close: TBitBtn;
      CDSet1: TADOQuery;
      Panel1: TPanel;
      Shape1: TShape;
      Shape2: TShape;
      Label1: TLabel;
      Label3: TLabel;
      Shape3: TShape;
      Label4: TLabel;
      Shape4: TShape;
      Shape7: TShape;
      Shape8: TShape;
      Label7: TLabel;
      Label8: TLabel;
      Shape9: TShape;
      Label6: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Shape5: TShape;
      Shape10: TShape;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      cbx_1: TComboBox;
      Shape6: TShape;
      Label5: TLabel;
      Label15: TLabel;
      cbx_2: TComboBox;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Label22: TLabel;
      Label23: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      cbx_3: TComboBox;
      cbx_4: TComboBox;
      Label26: TLabel;
      Label27: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      Label33: TLabel;
      Label34: TLabel;
      Label35: TLabel;
      Label36: TLabel;
      Label37: TLabel;
      Label38: TLabel;
      Label39: TLabel;
      Shape11: TShape;
      Label40: TLabel;
      Label41: TLabel;
      cbx_5: TComboBox;
      Label42: TLabel;
      Label43: TLabel;
      Label44: TLabel;
      Label45: TLabel;
      Label46: TLabel;
      Shape12: TShape;
      Label47: TLabel;
      Label48: TLabel;
      Label49: TLabel;
      Shape13: TShape;
      cbx_6: TComboBox;
      Label50: TLabel;
      Label51: TLabel;
      Label52: TLabel;
      Label53: TLabel;
      Label54: TLabel;
      Shape14: TShape;
      Label55: TLabel;
      bbt_search: TBitBtn;
      cbx_7: TComboBox;
      Label56: TLabel;
      Label57: TLabel;
      Label58: TLabel;
      Label59: TLabel;
      Shape15: TShape;
      Shape16: TShape;
      Label60: TLabel;
      Label61: TLabel;
      Label62: TLabel;
      Label63: TLabel;
      Label64: TLabel;
      Label65: TLabel;
      Label2: TLabel;
      Label66: TLabel;
      Label67: TLabel;
      Label68: TLabel;
      Shape17: TShape;
      Shape18: TShape;
      Shape19: TShape;
      Label69: TLabel;
      lbl_ID: TLabel;
      lbl_YYMM: TLabel;
      lbl_MASTER: TLabel;
      lbl_NM: TLabel;
      lbl_DEPT: TLabel;
      bbt_save: TBitBtn;
      lbl_DEPT_CD: TLabel;
      CDSet1ID: TStringField;
      CDSet1DEPT_CD: TStringField;
      lbl_TOT: TLabel;
      Shape20: TShape;
      bbt_Insert: TBitBtn;
      BitBtn1: TBitBtn;
      CDSet7400: TADOQuery;
      CDSet1YR_MON: TStringField;
      CDSet1R13: TBCDField;
      CDSet1R22: TBCDField;
      CDSet1R32: TBCDField;
      CDSet1R42: TBCDField;
      CDSet1R52: TBCDField;
      CDSet1R62: TBCDField;
      CDSet1R72: TBCDField;
      CDSet1RKNG2: TBCDField;
      CDSet1T_PT2: TBCDField;
      CDSet1AVR2: TBCDField;
      CDSet7400ID: TStringField;
      CDSet7400YR_MON: TStringField;
      CDSet7400DEPT_CD: TStringField;
      CDSet7400R1: TBCDField;
      CDSet7400R2: TBCDField;
      CDSet7400R3: TBCDField;
      CDSet7400R4: TBCDField;
      CDSet7400R5: TBCDField;
      CDSet7400R6: TBCDField;
      CDSet7400R7: TBCDField;
      CDSet7400RKNG: TBCDField;
      CDSet7400T_PT: TBCDField;
      CDSet7400AVR: TBCDField;
      CDSet7400GRD_ID: TStringField;
      CDSet7400EDIT_DTE: TStringField;
      CDSet7400EDIT_ID: TStringField;
      CDSet7400DEPT_GUBN: TStringField;
      CDSet7400NM: TStringField;
      CDSet7400DEPT_NAME: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_searchClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbt_InsertClick(Sender: TObject);
   private
    { Private declarations }
      b_state: Boolean;
      FieldString1, FieldString2: string;
      procedure CDSet_Open_Procedure;
   public
    { Public declarations }
      procedure CDSet7400_Open_Procedure(sID: string);
   end;

var
   GA7410S: TGA7410S;


implementation

uses
   GADMCOT,
   mUtils
   ;

{$R *.DFM}

procedure TGA7410S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7410S := nil;
   Action := caFree;
end;

procedure TGA7410S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7410S.bbt_searchClick(Sender: TObject);
var
   sString: string;
begin
   try
      Screen.Cursor := crHourGlass;
      cbx_1.ItemIndex := -1;
      cbx_2.ItemIndex := -1;
      cbx_3.ItemIndex := -1;
      cbx_4.ItemIndex := -1;
      cbx_5.ItemIndex := -1;
      cbx_6.ItemIndex := -1;
      cbx_7.ItemIndex := -1;
      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT ID,YR_MON,DEPT_CD,ISNULL(R1,0) R1,ISNULL(R2,0) R2,ISNULL(R3,0) R3,ISNULL(R4,0) R4, ');
         Sql.Add(' ISNULL(R5,0) R5,ISNULL(R6,0) R6,ISNULL(R7,0) R7,ISNULL(RKNG,0) RKNG,ISNULL(AVR,0) AVR,ISNULL(T_PT,0) T_PT  FROM GAINRTPTT');
         Sql.Add(' WHERE  ID = ' + '''' + Trim(lbl_ID.Caption) + ''' ');
         Sql.Add('   AND YR_MON LIKE ''' + Copy(lbl_YYMM.Caption, 1, 4) + Copy(lbl_YYMM.Caption, 6, 2) + '%'' ');
         Sql.Add('   AND DEPT_CD = ''' + lbl_DEPT_CD.Caption + ''' ');
         Open;
      end;
      if CDSet1.IsEmpty then
      begin
         b_state := True;
      end
      else
      begin
         b_state := False;
         lbl_TOT.Caption := CDSet1.FieldByName('R1').Value +
            CDSet1.FieldByName('R2').Value +
            CDSet1.FieldByName('R3').Value +
            CDSet1.FieldByName('R4').Value +
            CDSet1.FieldByName('R5').Value +
            CDSet1.FieldByName('R6').Value +
            CDSet1.FieldByName('R7').Value;

         cbx_1.ItemIndex := cbx_1.Items.IndexOf(CDSet1.FieldByName('R1').AsString);
         cbx_2.ItemIndex := cbx_2.Items.IndexOf(CDSet1.FieldByName('R2').AsString);
         cbx_3.ItemIndex := cbx_3.Items.IndexOf(CDSet1.FieldByName('R3').AsString);
         cbx_4.ItemIndex := cbx_4.Items.IndexOf(CDSet1.FieldByName('R4').AsString);
         cbx_5.ItemIndex := cbx_5.Items.IndexOf(CDSet1.FieldByName('R5').AsString);
         cbx_6.ItemIndex := cbx_6.Items.IndexOf(CDSet1.FieldByName('R6').AsString);
         cbx_7.ItemIndex := cbx_7.Items.IndexOf(CDSet1.FieldByName('R7').AsString);
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA7410S.FormCreate(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;
end;

procedure TGA7410S.bbt_saveClick(Sender: TObject);
var
   sString, T_String: string;
begin
   if (lbl_ID.Caption = '') or (lbl_DEPT.Caption = '') then
   begin
      ShowMessage('인턴대상자 또는 전공을 다시 지정하십시오.');
      exit;
   end;

   if cbx_1.ItemIndex = -1 then
   begin
      ShowMessage('전문지식의 평가점수를 선택하십시오. !');
      cbx_1.SetFocus;
      exit;
   end;

   if cbx_2.ItemIndex = -1 then
   begin
      ShowMessage('업무의질 평가점수를 선택하십시오. !');
      cbx_2.SetFocus;
      exit;
   end;

   if cbx_3.ItemIndex = -1 then
   begin
      ShowMessage('협동심의 평가점수를 선택하십시오. !');
      cbx_3.SetFocus;
      exit;
   end;

   if cbx_4.ItemIndex = -1 then
   begin
      ShowMessage('출퇴근의 평가점수를 선택하십시오. !');
      cbx_4.SetFocus;
      exit;
   end;

   if cbx_5.ItemIndex = -1 then
   begin
      ShowMessage('환자관계및 품행의 평가점수를 선택하십시오. !');
      cbx_5.SetFocus;
      exit;
   end;

   if cbx_6.ItemIndex = -1 then
   begin
      ShowMessage('책임감의 평가점수를 선택하십시오. !');
      cbx_6.SetFocus;
      exit;
   end;

   if cbx_7.ItemIndex = -1 then
   begin
      ShowMessage('실행력의 평가점수를 선택하십시오. !');
      cbx_7.SetFocus;
      exit;
   end;

   try
      Screen.Cursor := crHourGlass;
      T_String := IntToStr(StrToIntDef(cbx_1.Text, 0) +
         StrToIntDef(cbx_2.Text, 0) +
         StrToIntDef(cbx_3.Text, 0) +
         StrToIntDef(cbx_4.Text, 0) +
         StrToIntDef(cbx_5.Text, 0) +
         StrToIntDef(cbx_6.Text, 0) +
         StrToIntDef(cbx_7.Text, 0));
      CDSet1.SQL.Clear;
      sString := 'UPDATE GAINRTPTT SET '
         + ' R1 = ' + cbx_1.Text + ', '
         + ' R2 = ' + cbx_2.Text + ', '
         + ' R3 = ' + cbx_3.Text + ', '
         + ' R4 = ' + cbx_4.Text + ', '
         + ' R5 = ' + cbx_5.Text + ', '
         + ' R6 = ' + cbx_6.Text + ', '
         + ' R7 = ' + cbx_7.Text + ', '
         + ' T_PT = ' + T_String + ', '
         + ' AVR  = ' + FloatToStr(Trunc(StrToInt(T_String) / 7)) + ','
         + ' EDIT_DTE = CONVERT(VARCHAR(8), GETDATE(), 112), '
         + ' EDIT_ID = LTRIM(RTRIM(''' + s_UserID + ''')) '
         + ' WHERE ID = ''' + lbl_ID.Caption + ''' '
         + '   AND YR_MON  = ''' + Copy(lbl_YYMM.Caption, 1, 4) + Copy(lbl_YYMM.Caption, 6, 2) + ''' '
         + '   AND DEPT_CD = ''' + lbl_DEPT_CD.Caption + ''' ';

      CDSet1.SQL.Text := sString;
      CDSet1.ExecSQL;
      b_state := False;
      ShowMessage('저장하였습니다.');
      bbt_searchClick(Sender);

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA7410S.CDSet7400_Open_Procedure(sID: string);
begin
   with CDSet7400 do
   begin
      Sql.Clear;

      Sql.Add(' SELECT A.*,B.NM,B.JOBTYPE_NAME,POSRK_NAME,DEPT_NM DEPT_NAME,IN_DTE FROM GAINRTPTT A,GAINSAMT_VIEW B,CCDEPART C, GAINSAMT D');
      Sql.Add(' WHERE 1 = 1 ');
      Sql.ADD(' AND YR_MON  = ''' + Copy(lbl_YYMM.Caption, 1, 4) + Copy(lbl_YYMM.Caption, 6, 2) + ''' ');
      Sql.Add('   AND A.ID = B.ID  ');
      Sql.Add('   AND A.ID = D.ID  ');
      Sql.Add('   AND A.DEPT_CD *= C.DEPT_CD  ');
      Sql.Add('   ORDER BY A.DEPT_CD,A.ID ');

    //Sql.ADD(' AND A.DEPT_CD = ''' + lbl_DEPT_CD.Caption + ''' ');
      Open;
      if CDSet7400.Locate('ID;YR_MON;DEPT_CD', VarArrayOf([Trim(sID), Copy(lbl_YYMM.Caption, 1, 4) + Copy(lbl_YYMM.Caption, 6, 2), Trim(lbl_DEPT_CD.Caption)]), [loPartialKey]) then
      begin
         lbl_ID.Caption := FieldByName('ID').AsString;
         lbl_NM.Caption := FieldByName('NM').AsString;
         lbl_DEPT.Caption := FieldByName('DEPT_NAME').AsString;
         lbl_DEPT_CD.Caption := FieldByName('DEPT_CD').AsString;
      end;
   end;
end;


procedure TGA7410S.CDSet_Open_Procedure;
begin
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT ISNULL(R1,0) R1,ISNULL(R2,0) R2,ISNULL(R3,0) R3,ISNULL(R4,0) R4, ');
      Sql.Add(' ISNULL(R5,0) R5,ISNULL(R6,0) R6,ISNULL(R7,0) R7  FROM GAINRTPTT');
      Sql.Add(' WHERE  ID = ' + '''' + Trim(lbl_ID.Caption) + ''' ');
      Sql.Add('   AND YR_MON = ''' + Copy(lbl_YYMM.Caption, 1, 4) + Copy(lbl_YYMM.Caption, 6, 2) + '''  ');
      Sql.Add('   AND DEPT_CD = ''' + lbl_DEPT_CD.Caption + ''' ');
      showmessage(sql.Text);
      Open;
      if RecordCount > 0 then
      begin
         cbx_1.Text := FieldByName('R1').AsString;
         cbx_2.Text := FieldByName('R2').AsString;
         cbx_3.Text := FieldByName('R3').AsString;
         cbx_4.Text := FieldByName('R4').AsString;
         cbx_5.Text := FieldByName('R5').AsString;
         cbx_6.Text := FieldByName('R6').AsString;
         cbx_7.Text := FieldByName('R7').AsString;
      end;
   end;
end;


procedure TGA7410S.FormShow(Sender: TObject);
begin
 //CDSet7400_Open_Procedure(Trim(lbl_ID.Caption));
end;

procedure TGA7410S.BitBtn1Click(Sender: TObject);
begin
   if CDSet7400.Active then
   begin
      if CDSet7400.Bof then
      begin
         ShowMessage('처음 자료입니다.');
         exit;
      end
      else
      begin
         CDSet7400.Prior;
         lbl_ID.Caption := CDSet7400.FieldByName('ID').AsString;
         lbl_NM.Caption := CDSet7400.FieldByName('NM').AsString;
         lbl_DEPT.Caption := CDSet7400.FieldByName('DEPT_NAME').AsString;
         lbl_DEPT_CD.Caption := CDSet7400.FieldByName('DEPT_CD').AsString;
         bbt_searchClick(nil);
      end;
   end;
end;

procedure TGA7410S.bbt_InsertClick(Sender: TObject);
begin
   if CDSet7400.Active then
   begin
      if CDSet7400.Eof then
      begin
         ShowMessage('마지막 자료입니다.');
         exit;
      end
      else
      begin
         CDSet7400.Next;
         lbl_ID.Caption := CDSet7400.FieldByName('ID').AsString;
         lbl_NM.Caption := CDSet7400.FieldByName('NM').AsString;
         lbl_DEPT.Caption := CDSet7400.FieldByName('DEPT_NAME').AsString;
         lbl_DEPT_CD.Caption := CDSet7400.FieldByName('DEPT_CD').AsString;
         bbt_searchClick(nil);
      end;
   end;

end;

end.

