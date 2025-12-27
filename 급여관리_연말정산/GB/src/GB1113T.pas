unit GB1113T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Mask, ComCtrls, DBGridEH,
  Db, DBClient, ADODB, BaseGrid, AdvGrid;

type
  TGB1113S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_Query: TBitBtn;
    GroupBox1: TGroupBox;
    med_SSN: TMaskEdit;
    rb_Nm: TRadioButton;
    rb_Ssn: TRadioButton;
    ed_Nm: TEdit;
    cbx_CostNm: TComboBox;
    rb_Dept: TRadioButton;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1RET_DTE: TStringField;
    stgd_Data: TAdvStringGrid;
    BitBtn1: TBitBtn;
    Svdlg_File: TSaveDialog;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_NmClick(Sender: TObject);
    procedure med_SSNClick(Sender: TObject);
    procedure rb_NmClick(Sender: TObject);
    procedure rb_SsnClick(Sender: TObject);
    procedure ed_NmEnter(Sender: TObject);
    procedure med_SSNEnter(Sender: TObject);
    procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
    procedure med_SSNKeyPress(Sender: TObject; var Key: Char);
    procedure rb_DeptClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
    procedure cbx_CostNmClick(Sender: TObject);
    procedure cbx_CostNmEnter(Sender: TObject);
    procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    procedure CDDataSet_CDSet1_Open_Procedure(NM,SSN,DEPT_CD : String);
  public
    { Public declarations }
  end;

var
  GB1113S: TGB1113S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB1113S.FormShow(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;

  if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
  With GBDMS.CDSet098 do
  begin
    First;
    While Not Eof do
    begin
       cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
       st_DeptCd.Add(FieldByName('CCD').AsString);
       Next;
    end;
  end;

  cbx_CostNm.ItemIndex := -1;
  GBDMS.CDSet098.Active := False;
end;

procedure TGB1113S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB1113S := nil;
   Action := caFree;
end;

procedure TGB1113S.bbt_closeClick(Sender: TObject);
begin
   GB1113S.Close;
   GB1113S.Free;
end;

procedure TGB1113S.bbt_QueryClick(Sender: TObject);
var
  i_Row,i : Integer;
begin
{
     if (ed_Nm.text = '') and
        (med_SSN.Text = '') and
        (cbx_CostNm.Text = '' ) then
     begin
          ShowMessage('조회조건을 입력하십시요.');
          CDSet1.Active := False;
          ed_Nm.setfocus;
          exit;
     end;
}
     if rb_Nm.Checked = True then
          CDDataSet_CDSet1_Open_Procedure(ed_Nm.Text,'','');

     if rb_Ssn.Checked = true then
          CDDataSet_CDSet1_Open_Procedure('',trim(med_SSN.Text),'');

     if rb_Dept.Checked = true then
     begin
          if ( cbx_CostNm.ItemIndex < 0 ) then
          begin
               ShowMessage('부서명을 정확히 입력하십시요.');
               Exit;
          end;
          CDDataSet_CDSet1_Open_Procedure('','',st_DeptCD[cbx_CostNm.ItemIndex]);
     end;
     //해당자료가 없을시 메시지
     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 직원이 없습니다.');
          CDSet1.Active := False;
          ed_Nm.setfocus;
     end;
     
     with CDSet1 do
     begin
        for i := 0 to FieldCount - 1 do
        begin
          if CDSet1.Fields.Fields[i].Tag = 1 then
          begin
                stgd_Data.Cells[i + 1,0] := Trim(Fields[i].DisplayName);
          end;
        end;

        i_Row := 1;
        First;
        While Not Eof do
        begin
            stgd_Data.Cells[0,i_Row] := IntToStr(i_Row);
            for i := 0 to FieldCount - 1 do
            begin
              if CDSet1.Fields.Fields[i].Tag = 1 then
              begin
                    stgd_Data.Cells[i + 1,i_Row] := Trim(Fields[i].AsString)
              end;
            end;
            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
        end;
     end;
      For i := 0 to stgd_Data.ColCount - 1 do
      begin
          AutoSizeGridColumnSync(stgd_Data,i)
      end;

end;

procedure TGB1113S.ed_NmClick(Sender: TObject);
begin
   rb_Nm.Checked := True ;
   rb_Ssn.Checked := False ;
   rb_Dept.Checked := False ;
end;

procedure TGB1113S.med_SSNClick(Sender: TObject);
begin
   rb_Nm.Checked := False ;
   rb_Ssn.Checked := True ;
   rb_Dept.Checked := False ;
end;

procedure TGB1113S.cbx_CostNmClick(Sender: TObject);
begin
   rb_Nm.Checked := False ;
   rb_Ssn.Checked := False ;
   rb_Dept.Checked := True ;
end;

procedure TGB1113S.rb_NmClick(Sender: TObject);
begin
   ed_Nm.SetFocus;
end;

procedure TGB1113S.rb_SsnClick(Sender: TObject);
begin
   med_SSN.setfocus;
end;

procedure TGB1113S.rb_DeptClick(Sender: TObject);
begin
   cbx_CostNm.SetFocus;
end;

procedure TGB1113S.ed_NmEnter(Sender: TObject);
begin
   ed_Nm.Clear;
   med_SSN.Clear;
   cbx_CostNm.ItemIndex := -1;
   cbx_CostNm.Text := '';
   rb_Nm.Checked := True ;
   rb_Ssn.Checked := false ;
   rb_Dept.Checked := False;
end;

procedure TGB1113S.med_SSNEnter(Sender: TObject);
begin
   ed_Nm.Clear;
   med_SSN.Clear;
   cbx_CostNm.ItemIndex := -1;
   cbx_CostNm.Text := '';
   rb_Ssn.Checked := True ;
   rb_Nm.Checked := false ;
   rb_Dept.Checked := False;
end;

procedure TGB1113S.cbx_CostNmEnter(Sender: TObject);
begin
   ed_Nm.Clear;
   med_SSN.Clear;
   rb_Ssn.Checked := False ;
   rb_Nm.Checked := False ;
   rb_Dept.Checked := True;
end;

procedure TGB1113S.ed_NmKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      bbt_QueryClick(sender);
end;

procedure TGB1113S.med_SSNKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      bbt_QueryClick(sender);
end;

procedure TGB1113S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_CostNm.Text)) = 0 then
         Exit;

      if cbx_CostNm.DroppedDown then
      begin
        cbx_CostNm.DroppedDown := False;
        bbt_QueryClick(Sender);
      end
      else
      begin
        cbx_CostNm.DroppedDown := True;
        Key := #0 ;
      end;
   end;
end;



{#+------------------------------------------------------------------------------+
#|	RPC Name	: gaa_sel_GAINSAMT1300					|
#|	Description	: 성명및주민등록번호로 직원을 조회한다.			|
#|	Relational Table: GAINSAMT,	 					|
#+------------------------------------------------------------------------------+}
procedure TGB1113S.CDDataSet_CDSet1_Open_Procedure(NM,SSN,DEPT_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with CDset1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT   ID,        /*Y*/             ');
               Sql.Add('  		NM,	      /*성명*/          ');
               Sql.Add('  		HANMUN_NM, /*한문성명*/      ');
               Sql.Add('  		SSN,		 /*주민등록번호*/  ');
               Sql.Add('  		JOBTYPE_CD,/*현재직종코드*/  ');
               Sql.Add('  		POSRK_CD,	 /*현재직급코드*/  ');
               Sql.Add('  		DEPT_CD,	 /*부서코드*/      ');
               Sql.Add('  		IN_DTE,	 /*입사일자*/      ');
               Sql.Add('  		RET_DTE    /*퇴직일자*/      ');
               Sql.Add('   FROM GAINSAMT                        ');
               Sql.Add('  WHERE 1    =   1                      ');
               if Trim(NM) <> '' then
               begin
                Sql.Add('    AND (NM  LIKE ''%''||ISNULL(' + '''' + Trim(NM) + ''',  NM )||''%''  ');
                Sql.Add('     OR  ID  LIKE ''%''||ISNULL(' + '''' + Trim(NM) + ''',  ID )||''%'')  ');
               end;
               if Trim(SSN) <> '' then
               Sql.Add('    AND SSN LIKE ISNULL(' + '''' + Trim(SSN) + ''', SSN)||''%''         ');
               if Trim(DEPT_CD) <> '' then
               Sql.Add('    AND DEPT_CD = ISNULL(' + '''' + Trim(DEPT_CD) + ''', DEPT_CD )      ');
               Sql.Add('  ORDER BY NM, RET_DTE DESC,JOBTYPE_CD ASC,POSRK_CD,ID ASC              ');
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;



procedure TGB1113S.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  if (ARow >= 0) and ((ACol > 0)) then
  begin
    StringGrid_DrawCell(Sender,ACol, ARow,Rect,1);
  end;

end;

procedure TGB1113S.BitBtn1Click(Sender: TObject);
var
  FileName : String;
begin
  if Svdlg_File.Execute then
  begin
     FileName := Svdlg_File.FileName;
     stgd_Data.SaveToCSV(FileName + '.csv');
     ShowMessage('완료되었습니다.');
  end;
end;

end.
