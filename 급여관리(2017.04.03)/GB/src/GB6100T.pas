unit GB6100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Grids, DBGridEH, Buttons, ExtCtrls, Spin, ComCtrls, Db,
  ADODB;

type
  TGB6100S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel2: TPanel;
    gbx_1310B: TGroupBox;
    lb_PrintSort: TLabel;
    lb_Temp1: TLabel;
    lb_Temp2: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_Nm: TCheckBox;
    cbx_Pystep: TCheckBox;
    cbx_Ssn: TCheckBox;
    rg_Report: TRadioGroup;
    Label1: TLabel;
    sped_Year: TSpinEdit;
    cb_List: TComboBox;
    StatusBar1: TStatusBar;
    bbt_Cancel: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    CDSet_List: TADOQuery;
    CDSet_ListPSE_RET_DT: TStringField;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sped_YearChange(Sender: TObject);
    procedure cb_ListChange(Sender: TObject);
    procedure cb_ListEnter(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    Index_String  : String;
    procedure CDDataSet_CDSet_List_Open_Procedure(PSE_RET_YR : String);
    procedure CDDataSet_GB6130R_CDSet1_Open_Procedure(PSE_RET_DT : String);
    procedure CDDataSet_GB6100R_CDSet1_Open_Procedure(PSE_RET_DT,JOBTYPE1_CD,ID : String);
    procedure CDDataSet_GB6110R_CDSet1_Open_Procedure(PSE_RET_DT : String);
    procedure CDDataSet_GB6120R_CDSet1_Open_Procedure(YEAR : String);
  public
    { Public declarations }
  end;

var
  GB6100S: TGB6100S;

implementation

uses GB6100B, mUtils, GBDMT, GB6130B, GB6110B, GB6120B, GASPLHT;

{$R *.DFM}

procedure TGB6100S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB6100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6100S := nil;
  Action := caFree;
end;

procedure TGB6100S.bbt_ExitClick(Sender: TObject);
begin
  GB6100S.Close;
end;

procedure TGB6100S.bbt_PrintClick(Sender: TObject);
begin
     if rg_Report.ItemIndex <> 3 Then
     begin
          if Length(cb_List.Text) = 0 Then
          begin
               ShowMessage('산정일자를 선택해 주십시요!');
               exit;
          end;
     end;


     // 퇴직금 산정 총괄표
     if rg_Report.ItemIndex = 0 Then
     begin
          GB6130R := TGB6130R.Create(Application);
          GB6130R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6130R_CDSet1_Open_Procedure(sped_Year.Text +
                                                  Copy(cb_List.Text,1,2) +
                                                  Copy(cb_List.Text,4,2));


          if GB6130R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6130R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6130R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GBDMS.CDSet_Sysdate.Active := False;


          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6130R.QuickRep1.Preview
          else
               GB6130R.QuickRep1.Print;

          GB6130R.Close;
     end
     // 퇴직금 산정 명세서
     else if rg_Report.ItemIndex = 1 Then
     begin
          GB6100R := TGB6100R.Create(Application);
          GB6100R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6100R_CDSet1_Open_Procedure(sped_Year.Text +
                                                  Copy(cb_List.Text,1,2) +
                                                  Copy(cb_List.Text,4,2),'','');

          if GB6100R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6100R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6100R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GBDMS.CDSet_Sysdate.Active := False;

          {출력순서를 레포트에 보여주는 부분}
          GB6100R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                         + pn_Seq2.Caption+'  '
                                         + pn_Seq3.Caption;


          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6100R.QuickRep1.Preview
          else
               GB6100R.QuickRep1.Print;

          GB6100R.Close;
     end
     // 퇴직금 산정 보라매 부담금 명세서
     else if rg_Report.ItemIndex = 2 Then
     begin
          GB6110R := TGB6110R.Create(Application);
          GB6110R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6110R_CDSet1_Open_Procedure(sped_Year.Text +
                                                  Copy(cb_List.Text,1,2) +
                                                  Copy(cb_List.Text,4,2));

          if GB6110R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6110R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6110R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GBDMS.CDSet_Sysdate.Active := False;

          {출력순서를 레포트에 보여주는 부분}
          GB6110R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                         + pn_Seq2.Caption+'  '
                                         + pn_Seq3.Caption;


          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6110R.QuickRep1.Preview
          else
               GB6110R.QuickRep1.Print;

          GB6110R.Close;
     end
     // 보라매 연월차 산출 명세서
     else if rg_Report.ItemIndex = 3 Then
     begin
          GB6120R := TGB6120R.Create(Application);
          GB6120R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6120R_CDSet1_Open_Procedure(sped_Year.Text);

          if GB6120R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6120R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6120R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GBDMS.CDSet_Sysdate.Active := False;

          {출력순서를 레포트에 보여주는 부분}
          GB6120R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                         + pn_Seq2.Caption+'  '
                                         + pn_Seq3.Caption;

          GB6120R.qrlb_Year.Caption := sped_Year.Text + '년';


          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6120R.QuickRep1.Preview
          else
               GB6120R.QuickRep1.Print;

          GB6120R.Close;
     end;
end;

procedure TGB6100S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked  := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State    := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  cbx_Pystep.Checked      := False;  {호    봉 Clear}
  cbx_Pystep.State        := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB6100S.cbx_Jobtype_CdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;
  i,j : Shortint;
  arr_Pn : Array[1..3, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 3 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=4 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 3 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 2 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[3,1]:='';
        arr_Pn[3,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  Index_String := '';
  for i :=1 to 4 do
  begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGB6100S.sped_YearChange(Sender: TObject);
begin
  cb_List.DroppedDown := False;
  cb_List.Clear;
end;

procedure TGB6100S.cb_ListChange(Sender: TObject);
begin
  if cb_List.Text <> '' then
    CDSet_List.RecNo := cb_List.ItemIndex + 1;
end;

procedure TGB6100S.cb_ListEnter(Sender: TObject);
begin
     Screen.Cursor := crSQLWait;
     {해당 지급내역 가져오기}
     CDDataSet_CDSet_List_Open_Procedure(sped_Year.Text);
     cb_List.DroppedDown := False;
     cb_List.Clear;

     Screen.Cursor := crDefault;

     if CDSet_List.RecordCount < 1 then
     begin
          ShowMessage('산정 내역이 없습니다.');
          CDSet_List.Active := False;
          sped_Year.SelectAll;
          exit;
     end;

     while CDSet_List.Eof = False do
     begin
          with CDSet_List do
          begin
               cb_List.Items.Add(Copy(InsertBar(CDSet_ListPSE_RET_DT.Value),6,5));
               Next;
          end;
     end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBREMNCT6100_list                           |
#|      Description     : 가상퇴직테이블을 조회한다.                          |
#|      Relational Table: GBREMNCT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB6100S.CDDataSet_CDSet_List_Open_Procedure(PSE_RET_YR : String);
begin
     with CDSet_List do
     begin
          Sql.Clear;
          Sql.Add('  SELECT DISTINCT  /*산정일자*/		PSE_RET_DT   ');
          Sql.Add('    FROM GBREMNCT                                     ');
          Sql.Add('   WHERE PSE_RET_DT LIKE ' + '''' + Trim(PSE_RET_YR) + '%'' ');
          Open;
     end;
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBREMNCT6130                                |
#|      Description     : 가상퇴직내역테이블을 조회                           |
#|                        퇴직금 산정 총괄표                                  |
#|      Relational Table: GBREMNCT, GBBORAMT                                  |
#+----------------------------------------------------------------------------+}
procedure TGB6100S.CDDataSet_GB6130R_CDSet1_Open_Procedure(PSE_RET_DT : String);
begin
     with GB6130R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.Create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               Sql.Clear;
               Sql.Add('   SELECT    /*직종*/                                             ');
               Sql.Add('   		A.JOBTYPE_CD						JOBTYPE_CD,    ');
               Sql.Add('   			/*인원수*/                                        ');
               Sql.Add('   		COUNT(A.ID)						CNT,           ');
               Sql.Add('   		/*퇴직금산정액*/                                       ');
               Sql.Add('   		SUM(A.RET_PY + A.RET_ALW + A.HRET_ALW)	RET_TOT,       ');
               Sql.Add('   		/*본원부담금*/                                         ');
               Sql.Add('   		CEILING(SUM((A.RET_PY + A.RET_ALW + A.HRET_ALW) *        ');
               Sql.Add('   		          ((((A.RG_YEAR * 12) + A.RG_MON) - ISNULL(B.A_MON,0)) /  ');
               Sql.Add('   		           ((A.RG_YEAR * 12) + A.RG_MON))))	RET_BON,       ');
               Sql.Add('   		/*보라매부담금*/                                       ');
               Sql.Add('   		CEILING(SUM( CASE B.A_MON WHEN  NULL THEN 0              ');
               Sql.Add('   		           ELSE  (A.RET_PY + A.RET_ALW + A.HRET_ALW) * ');
               Sql.Add('   		           (ISNULL(B.A_MON,1) / ((A.RG_YEAR * 12) + A.RG_MON))END )) ');
               Sql.Add('   		                          			RET_PA         ');
               Sql.Add('     FROM  GBREMNCT A,                           ');
               Sql.Add('   	(/* 보라매 내역 */                         ');
               Sql.Add('   	 SELECT                  ID,               ');
               Sql.Add('   		  SUM(WORK_MM)		A_MON             ');
               Sql.Add('   	  FROM  GBBORAMT                           ');
               Sql.Add('   	 WHERE END_DT IS NOT NULL                  ');
               Sql.Add('   	   AND END_DT <= ' + '''' + Trim(PSE_RET_DT) + '''   ');
               Sql.Add('   	 GROUP BY ID) B                            ');
               Sql.Add('    WHERE A.PSE_RET_DT = ' + '''' + Trim(PSE_RET_DT) + '''     ');
               Sql.Add('      AND A.ID *= B.ID                           ');
               Sql.Add('    GROUP BY A.JOBTYPE_CD                        ');
               Memo1.Text := Sql.Text;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBREMNCT                                    |
#|      Description     : 가상퇴직테이블을 조회한다.                          |
#|      Relational Table: GBREMNCT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB6100S.CDDataSet_GB6100R_CDSet1_Open_Procedure(PSE_RET_DT,JOBTYPE1_CD,ID : String);
begin
     with GB6100R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.Create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               Sql.Clear;
               Sql.Add(' SELECT    /*가상퇴직일자*/	PSE_RET_DT,    ');
               Sql.Add('   	     /*개인번호*/		ID,            ');
               Sql.Add('   	     /*직종코드*/		JOBTYPE_CD,    ');
               Sql.Add('   	     /*성명*/		     NM,            ');
               Sql.Add('   	     /*주민등록번호*/	SSN,           ');
               Sql.Add('   	     /*직종구분*/		JOBTYPE1_CD,   ');
               Sql.Add('   	     /*직급코드*/		POSRK_CD,      ');
               Sql.Add('   	     /*책임회계단위코드*/COST_UNT_CD,   ');
               Sql.Add('   	     /*최신호봉*/		NEW_PYSTEP,    ');
               Sql.Add('   	     /*입사일자*/		IN_HOSPI_DT,   ');
               Sql.Add('   	     /*파견구분*/		PA_CLS,        ');
               Sql.Add('   	     /*파견일자*/		PA_DT,         ');
               Sql.Add('           /*평균급여액*/		T_SALARY,      ');
               Sql.Add('   	     /*총급여월수*/		T_PY_MON,      ');
               Sql.Add('           /*평균상여액*/		T_B,           ');
               Sql.Add('   	     /*총상여월수*/		T_B_MON,       ');
               Sql.Add('           /*평균임금*/		AVR_SALARY,    ');
               Sql.Add('   	     /*누진년수*/		RG_YEAR,          ');
               Sql.Add('   	     /*누진월수*/		RG_MON,         ');
               Sql.Add('           /*명예퇴직수당*/	HRET_ALW,      ');
               Sql.Add('           /*퇴직수당*/		RET_ALW,       ');
               Sql.Add('           /*퇴직급여*/		RET_PY,        ');
               Sql.Add('           /*퇴직금적용율*/	RETMN_APP,     ');
               Sql.Add('   	     /*퇴직수당지급율*/	RET_ALW_APP,   ');
               Sql.Add('   	     /*수정일자*/		EDIT_DT,       ');
               Sql.Add('   	     			     EDIT_ID        ');
               Sql.Add('   FROM GBREMNCT                              ');
               Sql.Add('   WHERE PSE_RET_DT  LIKE ' + '''' + Trim(PSE_RET_DT) + '%''      ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('     AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''', JOBTYPE1_CD) ');
               if Trim(ID) <> '' then
               Sql.Add('     AND ID          = ISNULL(' + '''' + Trim(ID) + ''', ID)   ');
               memo1.Text := '';
               memo1.Text := sql.Text;
               //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint+pn_Seq3.Hint;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;




{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBREMNCT6110                                |
#|      Description     : 가상퇴직 및 보라매 테이블을 조회한다.               |
#|                        퇴직금 산정 보라매 부담금 명세서                    |
#|      Relational Table: GBREMNCT, GBBORAMT                                  |
#+----------------------------------------------------------------------------+}
procedure TGB6100S.CDDataSet_GB6110R_CDSet1_Open_Procedure(PSE_RET_DT : String);
begin
     with GB6110R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.Create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               Sql.Clear;
               Sql.Add(' SELECT    A.PSE_RET_DT	/*가상퇴직일자*/	PSE_RET_DT,  ');
               Sql.Add(' 		A.ID			/*개인번호*/		ID,          ');
               Sql.Add(' 		A.JOBTYPE_CD	/*직종*/			JOBTYPE_CD,  ');
               Sql.Add(' 		A.NM			/*성명*/			NM,          ');
               Sql.Add(' 		A.SSN		/*주민번호*/		SSN,         ');
               Sql.Add(' 		A.POSRK_CD	/*직급*/			POSRK_CD,    ');
               Sql.Add(' 		A.NEW_PYSTEP	/*호봉*/			NEW_PYSTEP,  ');
               Sql.Add(' 		A.IN_HOSPI_DT	/*입사일자*/		IN_HOSPI_DT, ');
               Sql.Add(' 		A.A_YR		/*누적년수*/		A_YR,        ');
               Sql.Add(' 		A.A_MON		/*누적월수*/		A_MON,       ');
               Sql.Add(' 		B.BEGIN_DT	/*파견시작일자*/	BEGIN_DT,    ');
               Sql.Add(' 		B.END_DT		/*파견종료일자*/	END_DT,      ');
               Sql.Add(' 		B.A_MON		/*보라매근무월수*/	PA_MON,      ');
               Sql.Add(' 		A.AVR_SALARY	/*평균임금*/		AVR_SALARY,  ');
               Sql.Add(' 		/*퇴직금산정액*/                                ');
               Sql.Add(' 		A.RET_PY + A.RET_ALW + A.HRET_ALW	RET_TOT,     ');
               Sql.Add(' 		/*본원부담금*/                                  ');
               Sql.Add(' 		CEILING((A.RET_PY + A.RET_ALW + A.HRET_ALW) *     ');
               Sql.Add(' 		      ((((A.A_YR * 12) + A.A_MON) - ISNULL(B.A_MON,0)) /  ');
               Sql.Add(' 		       ((A.A_YR * 12) + A.A_MON)))	RET_BON,      ');
               Sql.Add(' 		/*보라매부담금*/                                 ');
               Sql.Add(' 		CEILING(CASE B.A_MON WHEN  NULL THEN 0             ');
               Sql.Add(' 			 ELSE  (A.RET_PY + A.RET_ALW + A.HRET_ALW) *     ');
               Sql.Add(' 	       	(ISNULL(B.A_MON,1) / ((A.A_YR * 12) + A.A_MON)) END)  ');
               Sql.Add(' 		                          		RET_PA  ');
               Sql.Add('   FROM  GBREMNCT A,                         ');
               Sql.Add(' 	(/*보라매 내역*/                       ');
               Sql.Add(' 	 SELECT                  ID,           ');
               Sql.Add(' 		MAX(BEGIN_DT)		BEGIN_DT,     ');
               Sql.Add(' 		MAX(END_DT)		END_DT,       ');
               Sql.Add(' 		SUM(WORK_MM)		A_MON         ');
               Sql.Add(' 	  FROM  GBBORAMT                       ');
               Sql.Add(' 	 WHERE END_DT IS NOT NULL              ');
               Sql.Add(' 	   AND END_DT <= ' + '''' + Trim(PSE_RET_DT) + '''  ');
               Sql.Add(' 	 GROUP BY ID) B                        ');
               Sql.Add('  WHERE A.PSE_RET_DT = ' + '''' + Trim(PSE_RET_DT) + '''   ');
               Sql.Add('    AND A.ID = B.ID                          ');
               Sql.Add('  ORDER BY ID                                ');
               memo1.Text := '';
               memo1.Text := sql.Text;
               //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint+pn_Seq3.Hint;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;



{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBNOREST6120                                |
#|      Description     : 연월차, 보라매 테이블을 조회한다.                   |
#|                        보라매 연월차 산출 명세서                           |
#|      Relational Table: GBNOREST, GBBORAMT, GBSALBCT                        |
#+----------------------------------------------------------------------------+}
procedure TGB6100S.CDDataSet_GB6120R_CDSet1_Open_Procedure(YEAR : String);
begin
     with GB6120R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.Create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               Sql.Clear;
               Sql.Add('  SELECT   A.ID		/*개인번호*/	     ID,          ');
               Sql.Add('  		A.JOBTYPE_CD	/*직종*/		JOBTYPE_CD,  ');
               Sql.Add('  		A.NM			/*성명*/		NM,          ');
               Sql.Add('  		A.POSRK_CD	/*직급*/		POSRK_CD,    ');
               Sql.Add('  		A.NEW_PYSTEP	/*최신호봉*/	NEW_PYSTEP,  ');
               Sql.Add('  		A.SSN		/*주민번호*/	SSN,         ');
               Sql.Add('  		D.NORMAL_SAL	/*통상임금*/	NORMAL_SAL,  ');
               Sql.Add('  		D.NOREST_ALW	/*연월차수당*/	NOREST_ALW,  ');
               Sql.Add('  		B.YMVAC_OCCR	/*월차*/		YMVAC_OCCR,  ');
               Sql.Add('  		B.YRVAC_OCCR	/*년차*/		YRVAC_OCCR,  ');
               Sql.Add('  		B.A_YRV_OCCR	/*누진*/		A_YRV_OCCR,  ');
               Sql.Add('  		B.YR_TOT		/*누계*/		YR_TOT,      ');
               Sql.Add('  		C.CREATE_M	/*보라매월차*/	CREATE_M,    ');
               Sql.Add('  		C.CREATE_Y	/*보라매년차*/	CREATE_Y,    ');
               Sql.Add('  		C.CREATE_N	/*보라매누진*/	CREATE_N,    ');
               Sql.Add('  		C.CREATE_TOT	/*보라매누계*/	CREATE_TOT,  ');
               Sql.Add('  		C.BEGIN_DT	/*파견시작일자*/BEGIN_DT,   ');
               Sql.Add('  		C.END_DT		/*파견종료일자*/END_DT,     ');
               Sql.Add('  				/*보라매부담금*/                 ');
               Sql.Add('  		CASE SIGN(B.YR_TOT - C.CREATE_TOT) WHEN 1  ');
               Sql.Add('  		THEN CEILING((CEILING(D.NOREST_ALW / B.YR_TOT) *    ');
               Sql.Add('  		             C.CREATE_TOT + 5) / 10) * 10           ');
               Sql.Add('  		ELSE  D.NOREST_ALW END		PA_AMT,               ');
               Sql.Add('  					/*본원부담금*/                       ');
               Sql.Add('  		CASE SIGN(B.YR_TOT - C.CREATE_TOT) WHEN 1           ');
               Sql.Add('  		THEN D.NOREST_ALW - (CEILING((CEILING(D.NOREST_ALW / B.YR_TOT) * ');
               Sql.Add('  		                     C.CREATE_TOT + 5) / 10) * 10)   ');
               Sql.Add('  		ELSE 0 END			BON_AMT                     ');
               Sql.Add('    FROM  GBSALBCT A,                                           ');
               Sql.Add('  	(/*연월차 내역*/                                          ');
               Sql.Add('  	 SELECT                       ID,                         ');
               Sql.Add('  							YMVAC_OCCR,                 ');
               Sql.Add('  							YRVAC_OCCR,                 ');
               Sql.Add('  							A_YRV_OCCR,                 ');
               Sql.Add('  		YMVAC_OCCR + YRVAC_OCCR + A_YRV_OCCR	YR_TOT       ');
               Sql.Add('  	  FROM  GBNOREST                                          ');
               Sql.Add('  	 WHERE YR = CONVERT(CHAR,CONVERT(INTEGER, '+ '''' + Trim(YEAR) + ''') - 1)) B, ');
               Sql.Add('  	(/*보라매 내역*/                                           ');
               Sql.Add('  	 SELECT                       ID,                          ');
               Sql.Add('  		MAX(BEGIN_DT)			BEGIN_DT,                    ');
               Sql.Add('  		MAX(END_DT)			END_DT,                      ');
               Sql.Add('  		SUM(CREATE_M)			CREATE_M,                    ');
               Sql.Add('  		SUM(CREATE_Y)			CREATE_Y,                    ');
               Sql.Add('  		SUM(CREATE_N)			CREATE_N,                    ');
               Sql.Add('  		SUM(CREATE_M + CREATE_Y + CREATE_N)	CREATE_TOT    ');
               Sql.Add('  	  FROM  GBBORAMT                                           ');
               Sql.Add('  	 WHERE (CREATE_M + CREATE_Y + CREATE_N) > 0                ');
               Sql.Add('  	 GROUP BY ID) C,                                           ');
               Sql.Add('  	(/*월별급여 내역*/                                         ');
               Sql.Add('  	 SELECT                       ID,                          ');
               Sql.Add('  		SUM(NOREST_ALW)		NOREST_ALW,                  ');
               Sql.Add('  		SUM(NORMAL_SAL)		NORMAL_SAL                   ');
               Sql.Add('  	  FROM  GBMOSALT                                           ');
               Sql.Add('  	 WHERE PY_DT LIKE ' + '''' + Trim(YEAR) + '01%''           ');
               Sql.Add('  	 GROUP BY ID) D                                            ');
               Sql.Add('   WHERE A.ID = B.ID                                             ');
               Sql.Add('     AND A.ID = C.ID                                             ');
               Sql.Add('     AND A.ID = D.ID                                             ');
               Sql.Add('     AND A.JOBTYPE_CD IN (''02'',''04'',''14'',''31'',''32'',''33'',''34'',''35'',''36'', ');
               Sql.Add('                          ''37'',''38'',''40'',''43'',''45'',''46'',''47'',''48'',''49'', ');
               Sql.Add('                          ''71'',''72'',''73'',''74'',''75'',''76'',''77'',''81'')        ');
               Sql.Add('   ORDER BY A.ID          ');
               memo1.Text := '';
               memo1.Text := sql.Text;
               //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint+pn_Seq3.Hint;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;
procedure TGB6100S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
