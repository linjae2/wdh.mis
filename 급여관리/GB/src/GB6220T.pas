unit GB6220T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, ComCtrls, Mask, ExtCtrls, Buttons, DBCtrls, Db,ADODB,
  RzPanel, RzRadGrp;

type
  TGB6220S = class(TForm)
    Panel2: TPanel;
    lb_PrintSort: TLabel;
    lb_Temp1: TLabel;
    lb_Temp2: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_Nm: TCheckBox;
    cbx_Ret_Dt: TCheckBox;
    cbx_Ssn: TCheckBox;
    pn_Personal: TPanel;
    lb_Jobtype: TLabel;
    lb_PosrkCd: TLabel;
    lb_NewPystep: TLabel;
    lb_CostUntNm: TLabel;
    lb_Id: TLabel;
    Label81: TLabel;
    lb_Ssn: TLabel;
    Label3: TLabel;
    ed_Id: TEdit;
    bbt_Id: TBitBtn;
    StatusBar1: TStatusBar;
    Label2: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DS1: TDataSource;
    gb_Adjmt: TGroupBox;
    Label1: TLabel;
    dtp_DT: TDateTimePicker;
    gb_Receipt: TGroupBox;
    Label4: TLabel;
    dtp_ReceiptDT: TDateTimePicker;
    gb_Rate: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    ed_Rate: TEdit;
    gb_Select: TGroupBox;
    StatusBar2: TStatusBar;
    bbt_Cancel: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    CDSet_ID: TADOQuery;
    CDSet_IDLu_JikJong: TStringField;
    CDSet_IDLu_JikGub: TStringField;
    CDSet_IDLu_CostUntNm: TStringField;
    CDSet_IDID: TStringField;
    CDSet_IDRET_DT: TStringField;
    CDSet_IDADJMT_DT: TStringField;
    CDSet_IDMID_RET_DT: TStringField;
    CDSet_IDJOBTYPE_CD: TStringField;
    CDSet_IDNM: TStringField;
    CDSet_IDSSN: TStringField;
    CDSet_IDJOBTYPE1_CD: TStringField;
    CDSet_IDPOSRK_CD: TStringField;
    CDSet_IDCOST_UNT_CD: TStringField;
    CDSet_IDCU_DUTY_CD: TStringField;
    CDSet_IDPYSTEP: TStringField;
    CDSet_IDIN_HOSPI_DT: TStringField;
    Memo1: TMemo;
    Panel1: TPanel;
    RzPanel4: TRzPanel;
    rg_Print_Sel: TRzRadioGroup;
    bbt_Exit: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_IdClick(Sender: TObject);
    procedure ed_IdChange(Sender: TObject);
    procedure rg_Print_Sel1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    Index_String : sTRING;
    Procedure CDDataSet_GB6220R_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
    Procedure CDDataSet_GB6221R_CDSet1_Open_Procedure(ADJMT_DT : String);
    Procedure CDDataSet_GB6230R_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
    Procedure CDDataSet_GB6240R_CDSet1_Open_Procedure(ADJMT_DT : String);
    Procedure CDDataSet_GB6250R_CDSet1_Open_Procedure(ADJMT_DT : String);
    Procedure CDDataSet_GB6260R_CDSet1_Open_Procedure(ADJMT_DT : String);
  public
    { Public declarations }
  end;

var
  GB6220S: TGB6220S;

implementation

uses GB6240B, GB6250B, mUtils, GBDMT, GB6220B, GB6230B, GB6221B, GB6260B,
  GASPLHT;

{$R *.DFM}

procedure TGB6220S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_DT.DateTime := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  dtp_ReceiptDT.DateTime := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB6220S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6220S := nil;
  Action := caFree;
end;

procedure TGB6220S.bbt_IdClick(Sender: TObject);
begin
//     if Length(ed_ID.Text) <> 5 then
//2015.04.30 사용하지 않던 기능 사용위해
     if Length(ed_ID.Text) <> 7 then
     begin
          ShowMessage('개인번호를 제대로 입력하여 주십시요!');
          exit;
     end;
     {개인의 정보 가져오기}
     (*#+----------------------------------------------------------------------------+
     #|      RPC Name        : gba_sel_GBRETIRT6210_3                              |
     #|      Description     : 퇴직내역테이블을 조회한다.                          |
     #|      Relational Table: GBRETIRT, GBRETMIT                                  |
     #+----------------------------------------------------------------------------+*)
     with CDSet_ID do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('   SELECT       /*개인번호*/		    ID,          ');
               Sql.Add('   			        /*퇴직일자*/		    RET_DT,      ');
               Sql.Add('   			        /*작업일자*/		    ADJMT_DT,    ');
               Sql.Add('   			        /*중간퇴직일자*/	  MID_RET_DT,  ');
               Sql.Add('   			        /*직종코드*/		    JOBTYPE_CD,  ');
               Sql.Add('   			        /*성명*/		        NM,          ');
               Sql.Add('   			        /*주민등록번호*/	  SSN,         ');
               Sql.Add('   			        /*직종구분*/		    JOBTYPE1_CD, ');
               Sql.Add('   			        /*직급코드*/		    POSRK_CD,    ');
               Sql.Add('   			        /*책임회계단위코드*/ COST_UNT_CD, ');
               Sql.Add('   			        /*현재직책코드*/	  CU_DUTY_CD,  ');
               Sql.Add('   			        /*호봉*/		        PYSTEP,      ');
               Sql.Add('   			        /*입사일자*/		    IN_HOSPI_DT, ');
               Sql.Add('   			        /*연락처전화번호*/	TELEPHONE,   ');
               Sql.Add('   			        /*퇴직사유*/		    RET_RSN,     ');
               Sql.Add('   			        /*총근무일수*/		  T_WK_DAYS,   ');
               Sql.Add('   		          /*퇴직금실입금액*/               ');
               Sql.Add('   			        REAL_RET_MN -                    ');
               Sql.Add('   			        CREDIT_ATTMONY		REAL_RET_MN  ');
               Sql.Add('     FROM ( /*퇴직내역*/    ');
               Sql.Add('   	 SELECT               ');
               Sql.Add('   	 					ID,              ');
               Sql.Add('   						RET_DT,          ');
               Sql.Add('   						ADJMT_DT,        ');
               Sql.Add('   						MID_RET_DT,      ');
               Sql.Add('   						JOBTYPE_CD,      ');
               Sql.Add('   						NM,              ');
               Sql.Add('   						SSN,             ');
               Sql.Add('   						JOBTYPE1_CD,     ');
               Sql.Add('   						POSRK_CD,        ');
               Sql.Add('   						COST_UNT_CD,     ');
               Sql.Add('   						CU_DUTY_CD,      ');
               Sql.Add('   						PYSTEP,          ');
               Sql.Add('   						IN_HOSPI_DT,     ');
               Sql.Add('   						TELEPHONE,       ');
               Sql.Add('   						RET_RSN,         ');
               Sql.Add('   						T_WK_DAYS,       ');
               Sql.Add('   						REAL_RET_MN,     ');
               Sql.Add('   						CREDIT_ATTMONY   ');
               Sql.Add('   	  FROM  GBRETIRT      ');
               Sql.Add('   	 WHERE ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)      ');
               Sql.Add('   	   AND ADJMT_DT LIKE ' + '''' + Trim(DateToStr2(dtp_DT.DateTime)) + '%'' ');
               //Sql.Add('   	   AND JOBTYPE_CD = ISNULL($JOBTYPE_CD_i[CHAR],JOBTYPE_CD) ');
               Sql.Add('   	UNION                   ');
               Sql.Add('   	/*중간정산내역*/        ');
               Sql.Add('   	SELECT                  ');
               Sql.Add('   	 					ID,                ');
               Sql.Add('   						MID_RET_DT,        ');
               Sql.Add('   						ADJMT_DT,          ');
               Sql.Add('   						MID_RET_DT,        ');
               Sql.Add('   						JOBTYPE_CD,        ');
               Sql.Add('   						NM,                ');
               Sql.Add('   						SSN,               ');
               Sql.Add('   						JOBTYPE1_CD,       ');
               Sql.Add('   						POSRK_CD,          ');
               Sql.Add('   						COST_UNT_CD,       ');
               Sql.Add('   						CU_DUTY_CD,        ');
               Sql.Add('   						PYSTEP,            ');
               Sql.Add('   						IN_HOSPI_DT,       ');
               Sql.Add('   						TELEPHONE,         ');
               Sql.Add('   						RET_RSN,           ');
               Sql.Add('   						T_WK_DAYS,         ');
               Sql.Add('   						REAL_RET_MN,       ');
               Sql.Add('   						CREDIT_ATTMONY     ');
               Sql.Add('   	  FROM  GBRETMIT        ');
               Sql.Add('   	 WHERE ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)     ');
               Sql.Add('   	   AND ADJMT_DT LIKE ' + '''' + Trim(DateToStr2(dtp_DT.DateTime)) + '%'' ) A ');
               MEMO1.Text := '';
               MEMO1.Text := Sql.Text;
               //Sql.Add('   	   AND JOBTYPE_CD = ISNULL($JOBTYPE_CD_i[CHAR],JOBTYPE_CD))  ');
Sql.SaveToFile('C:\bbt_IdClick.txt');
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
     if CDSet_ID.RecordCount < 1 then
     begin
          ShowMessage('퇴직 내역이 없습니다!');
          Exit;
     end;
end;

procedure TGB6220S.bbt_PrintClick(Sender: TObject);
var
  sDate : String;
begin
     sDate := DateToStr2(dtp_DT.DateTime);
     {개인별 퇴직금 산출내역서}
     if rg_Print_Sel.ItemIndex = 0 then
     begin
          GB6220R := TGB6220R.Create(Application);
          GB6220R.QuickRep1.PreviewInitialState := wsMaximized;
          (*#+----------------------------------------------------------------------------+
          #|      RPC Name        : gba_sel_GBRETIRT6220                                |
          #|      Description     : 퇴직내역테이블을 조회한다.                          |
          #|                        퇴직금 산출내역서 레포트에서 필요                   |
          #|      Relational Table: GBRETIRT, GBRETMIT, GBRETDTT, GBYRADJT              |
          #+----------------------------------------------------------------------------+*)
          CDDataSet_GB6220R_CDSet1_Open_Procedure(ed_ID.Text,sDate);
          if GB6220R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6220R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          //GB6220R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '년 '
          //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '월 '
          //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '일';
          GBDMS.CDSet_Sysdate.Active := False;

          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6220R.QuickRep1.Preview
          else
               GB6220R.QuickRep1.Print;

          GB6220R.Close;
     end
     else if rg_Print_Sel.ItemIndex = 1 then
     {개인별 퇴직금 내역서(발송)}
     begin
          GB6221R := TGB6221R.Create(Application);
          GB6221R.QuickRep1.PreviewInitialState := wsMaximized;

          CDDataSet_GB6221R_CDSet1_Open_Procedure(sDate);

          if GB6221R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6221R.Close;
               Exit;
          end;

          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6221R.QuickRep1.Preview
          else
               GB6221R.QuickRep1.Print;

          GB6221R.Close;
     end
     else if rg_Print_Sel.ItemIndex = 2 then
     {퇴직소득원천징수 영수증}
     begin
          GB6230R := TGB6230R.Create(Application);
          GB6230R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6230R_CDSet1_Open_Procedure(ed_ID.Text,sDate);
          if GB6230R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6230R.Close;
               Exit;
          end;
          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6230R.QuickRep1.Preview
          else
               GB6230R.QuickRep1.Print;

          GB6230R.Close;
     end
     else if rg_Print_Sel.ItemIndex = 3 then
     {퇴직금 지급 명세서}
     begin
          GB6240R := TGB6240R.Create(Application);
          GB6240R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6240R_CDSet1_Open_Procedure(sDate);
          if GB6240R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6240R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6240R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GB6240R.qrlb_Y_M.Caption := fnYYm(sDate) + '분';
          GBDMS.CDSet_Sysdate.Active := False;

          {출력순서를 레포트에 보여주는 부분}
          GB6240R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                          +pn_Seq2.Caption+'  '
                                         +pn_Seq3.Caption;
          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6240R.QuickRep1.Preview
          else
               GB6240R.QuickRep1.Print;
          GB6240R.Close;
     end
     {퇴직보험 퇴직보험금 청구서}
     else if rg_Print_Sel.ItemIndex = 4 then
     begin
          GB6260R := TGB6260R.Create(Application);
          GB6260R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6260R_CDSet1_Open_Procedure(sDate);
          if GB6260R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6260R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6260R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GBDMS.CDSet_Sysdate.Active := False;
          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6260R.QuickRep1.Preview
          else
               GB6260R.QuickRep1.Print;
          GB6260R.Close;
     end
     {지급 조서}
     else if rg_Print_Sel.ItemIndex = 5 then
     begin
          GB6250R := TGB6250R.Create(Application);
          GB6250R.QuickRep1.PreviewInitialState := wsMaximized;
          CDDataSet_GB6250R_CDSet1_Open_Procedure(sDate);
          if GB6250R.CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6250R.Close;
               Exit;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6250R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GBDMS.CDSet_Sysdate.Active := False;

          if TBitBtn(Sender).Name = 'bbt_Preview' then
               GB6250R.QuickRep1.Preview
          else
               GB6250R.QuickRep1.Print;
          GB6250R.Close;
     end;
end;

procedure TGB6220S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked  := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State    := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_Ret_Dt.Checked      := False;  {퇴직일자 Clear}
  cbx_Ret_Dt.State        := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB6220S.bbt_ExitClick(Sender: TObject);
begin
  GB6220S.Close;
end;

procedure TGB6220S.rg_Print_Sel1Click(Sender: TObject);
begin
  gb_Receipt.Visible := False;
  gb_Rate.Visible := False;
  ed_ID.Enabled := False;
  bbt_ID.Enabled := False;
  gb_Select.Enabled := True;

  // 퇴직소득원천징수 영수증
  if rg_Print_Sel.ItemIndex = 2 Then
  begin
    gb_Adjmt.Left := rg_Print_Sel.Left;
    gb_Receipt.Visible := True;
    ed_ID.Enabled := True;
    bbt_ID.Enabled := True;
  end
  else
  // 퇴직보험 퇴직보험금 청구서
  if rg_Print_Sel.ItemIndex = 4 Then
  begin
    gb_Adjmt.Left := rg_Print_Sel.Left;
    gb_Rate.Visible := True;
  end
  else
  begin
    gb_Adjmt.Left := (GB6220S.Width - gb_Adjmt.Width) div 2 ;

    // 개인별 퇴직금 산출내역서
    if rg_Print_Sel.ItemIndex in [0, 1] Then
    begin
      ed_ID.Enabled := True;
      bbt_ID.Enabled := True;
    end;

    // 지급조서
    //if rg_Print_Sel.ItemIndex = 5 Then
    //  gb_Select.Enabled := False;
  end;
end;

procedure TGB6220S.ed_IdChange(Sender: TObject);
begin
  CDSet_ID.Active := False;
end;

procedure TGB6220S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    bbt_IdClick(Sender);
end;

procedure TGB6220S.cbx_Jobtype_CdClick(Sender: TObject);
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
  for i :=1 to 3 do
  begin
          if  (i < 3 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;
end;



Procedure TGB6220S.CDDataSet_GB6230R_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
begin
     (*#+----------------------------------------------------------------------------+
     #|      RPC Name        : gba_sel_GBRETIRT6230                                |
     #|      Description     : 퇴직내역테이블을 조회한다.                          |
     #|                        퇴직금 지급 명세서 레포트에서 필요                  |
     #|      Relational Table: GBRETIRT, GBRETMIT, GBYRADJT, GBSALBCT, GBRETNPT    |
     #+----------------------------------------------------------------------------+)*)
     with GB6230R do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               {퇴직 내역}
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('  SELECT     A.ID			/*개인번호*/				    ID,           ');
                    Sql.Add('  			      A.RET_DT		/*퇴직일자*/				  RET_DT,       ');
                    Sql.Add('  			      A.ADJMT_DT	/*작업일자*/				  ADJMT_DT,     ');
                    Sql.Add('  			      A.MID_RET_DT	/*중간퇴직일자*/		MID_RET_DT,   ');
                    Sql.Add('  			      A.JOBTYPE_CD	/*직종코드*/				JOBTYPE_CD,   ');
                    Sql.Add('  			      A.NM			/*성명*/					      NM,           ');
                    Sql.Add('  			      A.SSN		/*주민등록번호*/			    SSN,          ');
                    Sql.Add('  			      A.JOBTYPE1_CD	/*직종구분*/				JOBTYPE1_CD,  ');
                    Sql.Add('  			      A.POSRK_CD	/*직급코드*/				  POSRK_CD,     ');
                    Sql.Add('  			      A.COST_UNT_CD	/*책임회계단위코드*/ COST_UNT_CD,  ');
                    Sql.Add('  			      A.CU_DUTY_CD	/*현재직책코드*/		CU_DUTY_CD,   ');
                    Sql.Add('  			      A.PYSTEP		/*호봉*/					    PYSTEP,       ');
                    Sql.Add('  			      CASE (CASE A.MID_RET_DT WHEN NULL                          ');
                    Sql.Add('  		                  THEN  ''Y'' ELSE                                    ');
                    Sql.Add('  		                  (CASE A.MID_RET_DT WHEN A.RET_DT THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		                  END ) WHEN ''Y''                                             ');
                    Sql.Add('  		           THEN  A.IN_HOSPI_DT                                                 ');
                    Sql.Add('  		           ELSE  CONVERT(CHAR(4),CONVERT(INTEGER,SUBSTRING(A.MID_RET_DT,1,4)) + 1)||''0101'' ');
                    Sql.Add('  			      END		/*입사일자*/					      IN_HOSPI_DT,    ');
                    Sql.Add('  			      A.TELEPHONE	/*연락처전화번호*/		TELEPHONE,      ');
                    Sql.Add('  			      A.ADDR		/*주소*/					      ADDR,           ');
                    Sql.Add('  			      A.RET_RSN		/*퇴직사유*/				  RET_RSN,        ');
                    Sql.Add('  			      B.RINSU_NO	/*단체퇴직보험번호*/	RINSU_NO,       ');
                    Sql.Add('  			      C.RET_PNO		/*퇴직연금번호*/			RET_PNO,        ');
                    Sql.Add('  			      B.PY_BOOK_1	/*계좌번호*/				  PY_BOOK_1,      ');
                    Sql.Add('  			      A.T_WK_DAYS	/*총근무일수*/				T_WK_DAYS,      ');
                    Sql.Add('  		        A.RET_ALW		/*퇴직수당*/			    RET_ALW,        ');
                    Sql.Add('  		        A.RET_INCM_D	/*퇴직소득공제*/		RET_INCM_D,     ');
                    Sql.Add('  		        A.RET_INCM_T	/*퇴직소득과세표준*/ RET_INCM_T,     ');
                    Sql.Add('  		        A.AVR_TAXST	/*평균과세표준*/		  AVR_TAXST,      ');
                    Sql.Add('  		        A.EXP_WORKAT	/*연평균산출세액*/	EXP_WORKAT,     ');
                    Sql.Add('  		        A.COMPUT_TAX	/*산출세액*/				COMPUT_TAX,     ');
                    Sql.Add('  		        A.TAXD		/*세액공제*/				    TAXD,           ');
                    Sql.Add('  		        A.GATAX		/*갑근세*/				      GATAX,          ');
                    Sql.Add('  		        A.RES_TAX		/*주민세*/				    RES_TAX,        ');
                    Sql.Add('  			      A.DB_MON_CNT	/*감액월수*/				DB_MON_CNT,     ');
                    Sql.Add('  			      A.PA_MON_CNT	/*파견월수*/				PA_MON_CNT,     ');
                    Sql.Add('  			      A.ACCU_MON	/*누적월수*/				  ACCU_MON,       ');
                    Sql.Add('  			      A.ACCU_YR		/*누적년수*/				  ACCU_YR,        ');
                    Sql.Add('  		        A.RETMN_APP	/*퇴직금적용율*/			RETMN_APP,      ');
                    Sql.Add('  			      A.YEAR_YN		/*잔여개월을 1년으로*/ YEAR_YN,        ');
                    Sql.Add('  			      A.HRET_YN		/*명예퇴직여부*/			HRET_YN,        ');
                    Sql.Add('  		        A.HRET_ALW	/*명예퇴직수당*/			HRET_ALW,       ');
                    Sql.Add('  		        A.RINSU_MONY	/*퇴직연금보험금*/	RINSU_MONY,     ');
                    Sql.Add('  		        A.YMVAC		/*년월차*/				      YMVAC,          ');
                    Sql.Add('  		        A.AVR_SALARY	/*평균임금*/				AVR_SALARY,     ');
                    Sql.Add('  		        A.RET_MONY	/*퇴직금*/				    RET_MONY,       ');
                    Sql.Add('  		        A.B_OTH_PY	/*상여금별도지급*/		B_OTH_PY,       ');
                    Sql.Add('  		        CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''              ');
                    Sql.Add('  		                                  WHEN ''4'' THEN ''Y''              ');
                    Sql.Add('  		               ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		               END) WHEN ''Y'' THEN 0 ELSE A.HOLI_PY                    ');
                    Sql.Add('  			      END		/*휴일별도지급*/				    HOLI_PY,           ');
                    Sql.Add('  		        CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                 ');
                    Sql.Add('  		                                  WHEN ''4'' THEN ''Y''                 ');
                    Sql.Add('  		               ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		               END) WHEN ''Y'' THEN 0 ELSE A.OT_PY                      ');
                    Sql.Add('  			      END		/*시간외별도지급*/				  OT_PY,             ');
                    Sql.Add('  		        CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                 ');
                    Sql.Add('  		                                  WHEN ''4'' THEN ''Y''                 ');
                    Sql.Add('  		               ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		               END) WHEN ''Y'' THEN 0 ELSE A.NGT_PY                     ');
                    Sql.Add('  			      END		/*야간별도지급*/				    NGT_PY,            ');
                    Sql.Add('  		        A.NPEN_BON		/*국민연금퇴직전환금본원부담*/     NPEN_BON,');
                    Sql.Add('  		        A.NPEN_PA		     /*국민연금퇴직전환금파견부담*/     NPEN_PA, ');
                    Sql.Add('  		        A.MEAL_SPRT_RET	/*급식비 환입*/				MEAL_SPRT_RET,   ');
                    Sql.Add('  		        A.TRAF_SPRT_RET	/*교통비 환입*/				TRAF_SPRT_RET,   ');
                    Sql.Add('  		        A.NOREST_RET		/*월차수당 환입*/			NOREST_RET,      ');
                    Sql.Add('  		        A.CAREINS_MN		/*의료보험료*/				CAREINS_MN,      ');
                    Sql.Add('  		        A.PY_RET		     /*급여 환입*/				PY_RET,          ');
                    Sql.Add('  		        A.TAX_RET		     /*세액공제(환입)*/		TAX_RET,         ');
                    Sql.Add('  		        A.CREDIT_ATTMONY	/*채권압류금*/			CREDIT_ATTMONY,  ');
                    Sql.Add('  		        A.EMP_INS		     /*고용보험료*/				EMP_INS,         ');
                    Sql.Add('  		        A.NORMAL_SAL		/*통상임금*/					NORMAL_SAL,      ');
                    Sql.Add('  		        A.REAL_RET_MN -                                        ');
                    Sql.Add('  		        A.CREDIT_ATTMONY	/*퇴직금실입금액*/	REAL_RET_MN,     ');
                    Sql.Add('  		        A.RPT_MINUS_MONY	/*감액금액*/				RPT_MINUS_MONY,  ');
                    Sql.Add('  		        A.RPT_BORA_RET_MONY	/*보라매부담 퇴직금*/			    RPT_BORA_RET_MONY,   ');
                    Sql.Add('  		        A.RPT_BORA_HRET_ALW	/*보라매부담 명예퇴직수당*/		RPT_BORA_HRET_ALW,   ');
                    Sql.Add('  		        A.RPT_BORA_RET_ALW	/*보라매부담 퇴직수당*/			  RPT_BORA_RET_ALW,    ');
                    Sql.Add('  			      A.EDIT_DT		/*수정일*/				        EDIT_DT,          ');
                    Sql.Add('  			      A.EDIT_ID								              EDIT_ID           ');
                    Sql.Add('  FROM GBSALBCT B, GBRETNPT C,        ');
                    Sql.Add('  	(/*퇴직내역*/                      ');
                    Sql.Add('  	SELECT  A.*, B.ADDR	ADDR  FROM     ');
                    Sql.Add('  	   ( /*중간정산 내역*/             ');
                    Sql.Add('  		SELECT                        ');
                    Sql.Add('  			''2''	GB,            ');
                    Sql.Add('  					ID,            ');
                    Sql.Add('  			MID_RET_DT	RET_DT,   ');
                    Sql.Add('  					ADJMT_DT,      ');
                    Sql.Add('  					MID_RET_DT,    ');
                    Sql.Add('  					JOBTYPE_CD,    ');
                    Sql.Add('  					NM,            ');
                    Sql.Add('  					SSN,           ');
                    Sql.Add('  					JOBTYPE1_CD,   ');
                    Sql.Add('  					POSRK_CD,      ');
                    Sql.Add('  					COST_UNT_CD,   ');
                    Sql.Add('  					CU_DUTY_CD,    ');
                    Sql.Add('  					PYSTEP,        ');
                    Sql.Add('  					IN_HOSPI_DT,   ');
                    Sql.Add('  					TELEPHONE,     ');
                    Sql.Add('  			ADDR		ADDRESS,       ');
                    Sql.Add('  					RET_RSN,       ');
                    Sql.Add('  					T_WK_DAYS,     ');
                    Sql.Add('  					RET_ALW,       ');
                    Sql.Add('  					RET_INCM_D,    ');
                    Sql.Add('  					RET_INCM_T,    ');
                    Sql.Add('  					AVR_TAXST,     ');
                    Sql.Add('  					EXP_WORKAT,    ');
                    Sql.Add('  					COMPUT_TAX,    ');
                    Sql.Add('  					TAXD,          ');
                    Sql.Add('  					GATAX,         ');
                    Sql.Add('  					RES_TAX,       ');
                    Sql.Add('  					DB_MON_CNT,    ');
                    Sql.Add('  					PA_MON_CNT,    ');
                    Sql.Add('  					ACCU_MON,      ');
                    Sql.Add('  					ACCU_YR,       ');
                    Sql.Add('  					RETMN_APP,     ');
                    Sql.Add('  			''''		YEAR_YN,       ');
                    Sql.Add('  			''''		HRET_YN,       ');
                    Sql.Add('  			0		HRET_ALW,      ');
                    Sql.Add('  					RINSU_MONY,    ');
                    Sql.Add('  					YMVAC,         ');
                    Sql.Add('  					AVR_SALARY,    ');
                    Sql.Add('  					RET_MONY,      ');
                    Sql.Add('  					B_OTH_PY,      ');
                    Sql.Add('  					HOLI_PY,       ');
                    Sql.Add('  					OT_PY,         ');
                    Sql.Add('  					NGT_PY,        ');
                    Sql.Add('  					NPEN_BON,      ');
                    Sql.Add('  					NPEN_PA,       ');
                    Sql.Add('  					MEAL_SPRT_RET, ');
                    Sql.Add('  					TRAF_SPRT_RET, ');
                    Sql.Add('  					NOREST_RET,         ');
                    Sql.Add('  					CAREINS_MN,         ');
                    Sql.Add('  					PY_RET,             ');
                    Sql.Add('  					TAX_RET,            ');
                    Sql.Add('  					CREDIT_ATTMONY,     ');
                    Sql.Add('  					EMP_INS,            ');
                    Sql.Add('  					NORMAL_SAL,         ');
                    Sql.Add('  					REAL_RET_MN,        ');
                    Sql.Add('  					RPT_ACCU_MON,       ');
                    Sql.Add('  					RPT_ACCU_YR,        ');
                    Sql.Add('  					RPT_MON_MONY,       ');
                    Sql.Add('  					RPT_MINUS_MONY,     ');
                    Sql.Add('  			0		RPT_96_TERM,        ');
                    Sql.Add('  			0		RPT_HRET_RMD_MON,   ');
                    Sql.Add('  					RPT_RET_ALW_APP,    ');
                    Sql.Add('  					RPT_BORA_RET_MONY,  ');
                    Sql.Add('  					RPT_BORA_RET_ALW,   ');
                    Sql.Add('  			0		RPT_BORA_HRET_ALW,  ');
                    Sql.Add('  					EDIT_DT,            ');
                    Sql.Add('  					EDIT_ID             ');
                    Sql.Add('  		  FROM  GBRETMIT                   ');
                    Sql.Add('  		 WHERE ID       = ISNULL(' + '''' + Trim(ID) + ''', ID)     ');
                    Sql.Add('  		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''        ');
                    Sql.Add('  		UNION                                                       ');
                    Sql.Add('  		/*퇴직내역*/                                                ');
                    Sql.Add('  		SELECT ''1''	     GB,                ');
                    Sql.Add('  					     ID,            ');
                    Sql.Add('  			MID_RET_DT	RET_DT,   ');
                    Sql.Add('  					ADJMT_DT,      ');
                    Sql.Add('  					MID_RET_DT,    ');
                    Sql.Add('  					JOBTYPE_CD,    ');
                    Sql.Add('  					NM,            ');
                    Sql.Add('  					SSN,           ');
                    Sql.Add('  					JOBTYPE1_CD,   ');
                    Sql.Add('  					POSRK_CD,      ');
                    Sql.Add('  					COST_UNT_CD,   ');
                    Sql.Add('  					CU_DUTY_CD,    ');
                    Sql.Add('  					PYSTEP,        ');
                    Sql.Add('  					IN_HOSPI_DT,   ');
                    Sql.Add('  					TELEPHONE,     ');
                    Sql.Add('  					ADDR,          ');
                    Sql.Add('  					RET_RSN,       ');
                    Sql.Add('  					T_WK_DAYS,     ');
                    Sql.Add('  					RET_ALW,       ');
                    Sql.Add('  					RET_INCM_D,    ');
                    Sql.Add('  					RET_INCM_T,    ');
                    Sql.Add('  					AVR_TAXST,     ');
                    Sql.Add('  					EXP_WORKAT,    ');
                    Sql.Add('  					COMPUT_TAX,    ');
                    Sql.Add('  					TAXD,          ');
                    Sql.Add('  					GATAX,         ');
                    Sql.Add('  					RES_TAX,       ');
                    Sql.Add('  					DB_MON_CNT,    ');
                    Sql.Add('  					PA_MON_CNT,    ');
                    Sql.Add('  					ACCU_MON,      ');
                    Sql.Add('  					ACCU_YR,       ');
                    Sql.Add('  					RETMN_APP,     ');
                    Sql.Add('  					YEAR_YN,       ');
                    Sql.Add('  					HRET_YN,       ');
                    Sql.Add('  					HRET_ALW,      ');
                    Sql.Add('  					RINSU_MONY,    ');
                    Sql.Add('  					YMVAC,         ');
                    Sql.Add('  					AVR_SALARY,    ');
                    Sql.Add('  					RET_MONY,      ');
                    Sql.Add('  					B_OTH_PY,      ');
                    Sql.Add('  					HOLI_PY,       ');
                    Sql.Add('  					OT_PY,         ');
                    Sql.Add('  					NGT_PY,        ');
                    Sql.Add('  					NPEN_BON,      ');
                    Sql.Add('  					NPEN_PA,       ');
                    Sql.Add('  					MEAL_SPRT_RET, ');
                    Sql.Add('  					TRAF_SPRT_RET, ');
                    Sql.Add('  					NOREST_RET,         ');
                    Sql.Add('  					CAREINS_MN,         ');
                    Sql.Add('  					PY_RET,             ');
                    Sql.Add('  					TAX_RET,            ');
                    Sql.Add('  					CREDIT_ATTMONY,     ');
                    Sql.Add('  					EMP_INS,            ');
                    Sql.Add('  					NORMAL_SAL,         ');
                    Sql.Add('  					REAL_RET_MN,        ');
                    Sql.Add('  					RPT_ACCU_MON,       ');
                    Sql.Add('  					RPT_ACCU_YR,        ');
                    Sql.Add('  					RPT_MON_MONY,       ');
                    Sql.Add('  					RPT_MINUS_MONY,     ');
                    Sql.Add('  					RPT_96_TERM,        ');
                    Sql.Add('  					RPT_HRET_RMD_MON,   ');
                    Sql.Add('  					RPT_RET_ALW_APP,    ');
                    Sql.Add('  					RPT_BORA_RET_MONY,  ');
                    Sql.Add('  					RPT_BORA_RET_ALW,   ');
                    Sql.Add('  					RPT_BORA_HRET_ALW,  ');
                    Sql.Add('  					EDIT_DT,            ');
                    Sql.Add('  					EDIT_ID             ');
                    Sql.Add('  		  FROM  GBRETIRT                   ');

                    Sql.Add('  		 WHERE ID       = ISNULL(' + '''' + Trim(ID) + ''', ID)     ');
                    Sql.Add('  		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') A,   ');
                    Sql.Add('  		(/*연말정산 주소*/                                          ');
                    Sql.Add('  		SELECT  DISTINCT ID,  RTRIM(RTRIM(ADDR2))||'' ''||      ');
                    Sql.Add('  				RTRIM(RTRIM(ADDR))		ADDR      ');
                    Sql.Add('  		  FROM GBYRADJT                                             ');
                    Sql.Add('  		 WHERE ID       = ISNULL(' + '''' + Trim(ID) + ''', ID)     ');
                    Sql.Add('  		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') B    ');
                    Sql.Add('  	 WHERE A.ID = B.ID) A       ');
                    Sql.Add('  WHERE A.ID *= B.ID           ');
                    Sql.Add('    AND A.ID *= C.ID           ');
                    if Trim(Index_String) <> '' then
                    Sql.Add('  ORDER BY ' + Index_String);
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


Procedure TGB6220S.CDDataSet_GB6221R_CDSet1_Open_Procedure(ADJMT_DT : String);
begin
     (*#+----------------------------------------------------------------------------+
     #|      RPC Name        : gba_sel_GBRETIRT6240                                |
     #|      Description     : 퇴직내역테이블을 조회한다.                          |
     #|                        퇴직금 지급 명세서 레포트에서 필요                  |
     #|      Relational Table: GBRETIRT, GBRETMIT, GBYRADJT, GBSALBCT, GBRETNPT    |
     #+----------------------------------------------------------------------------+)*)
     with GB6221R do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               {퇴직 내역}
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('  SELECT    A.ID			/*개인번호*/				ID,           ');
                    Sql.Add('  			A.RET_DT		/*퇴직일자*/				RET_DT,       ');
                    Sql.Add('  			A.ADJMT_DT	/*작업일자*/				ADJMT_DT,     ');
                    Sql.Add('  			A.MID_RET_DT	/*중간퇴직일자*/			MID_RET_DT,   ');
                    Sql.Add('  			A.JOBTYPE_CD	/*직종코드*/				JOBTYPE_CD,   ');
                    Sql.Add('  			A.NM			/*성명*/					NM,           ');
                    Sql.Add('  			A.SSN		/*주민등록번호*/			SSN,          ');
                    Sql.Add('  			A.JOBTYPE1_CD	/*직종구분*/				JOBTYPE1_CD,  ');
                    Sql.Add('  			A.POSRK_CD	/*직급코드*/				POSRK_CD,     ');
                    Sql.Add('  			A.COST_UNT_CD	/*책임회계단위코드*/		COST_UNT_CD,  ');
                    Sql.Add('  			A.CU_DUTY_CD	/*현재직책코드*/			CU_DUTY_CD,   ');
                    Sql.Add('  			A.PYSTEP		/*호봉*/					PYSTEP,       ');
                    Sql.Add('  			CASE (CASE A.MID_RET_DT WHEN NULL                          ');
                    Sql.Add('  		            THEN  ''Y'' ELSE                                    ');
                    Sql.Add('  		            (CASE A.MID_RET_DT WHEN A.RET_DT THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		            END ) WHEN ''Y''                                             ');
                    Sql.Add('  		     THEN  A.IN_HOSPI_DT                                                 ');
                    Sql.Add('  		     ELSE  CONVERT(CHAR(4),CONVERT(INTEGER,SUBSTRING(A.MID_RET_DT,1,4)) + 1)||''0101'' ');
                    Sql.Add('  			END		/*입사일자*/					IN_HOSPI_DT,    ');
                    Sql.Add('  			A.TELEPHONE	/*연락처전화번호*/			TELEPHONE,      ');
                    Sql.Add('  			A.ADDR		/*주소*/					ADDR,           ');
                    Sql.Add('  			A.RET_RSN		/*퇴직사유*/				RET_RSN,        ');
                    Sql.Add('  			B.RINSU_NO	/*단체퇴직보험번호*/		RINSU_NO,       ');
                    Sql.Add('  			C.RET_PNO		/*퇴직연금번호*/			RET_PNO,        ');
                    Sql.Add('  			B.PY_BOOK_1	/*계좌번호*/				PY_BOOK_1,      ');
                    Sql.Add('  			A.T_WK_DAYS	/*총근무일수*/				T_WK_DAYS,      ');
                    Sql.Add('  		     A.RET_ALW		/*퇴직수당*/			     RET_ALW,        ');
                    Sql.Add('  		     A.RET_INCM_D	/*퇴직소득공제*/		     RET_INCM_D,     ');
                    Sql.Add('  		     A.RET_INCM_T	/*퇴직소득과세표준*/	     RET_INCM_T,     ');
                    Sql.Add('  		     A.AVR_TAXST	/*평균과세표준*/		     AVR_TAXST,      ');
                    Sql.Add('  		     A.EXP_WORKAT	/*연평균산출세액*/			EXP_WORKAT,     ');
                    Sql.Add('  		     A.COMPUT_TAX	/*산출세액*/				COMPUT_TAX,     ');
                    Sql.Add('  		     A.TAXD		/*세액공제*/				TAXD,           ');
                    Sql.Add('  		     A.GATAX		/*갑근세*/				GATAX,          ');
                    Sql.Add('  		     A.RES_TAX		/*주민세*/				RES_TAX,        ');
                    Sql.Add('  			A.DB_MON_CNT	/*감액월수*/				DB_MON_CNT,     ');
                    Sql.Add('  			A.PA_MON_CNT	/*파견월수*/				PA_MON_CNT,     ');
                    Sql.Add('  			A.ACCU_MON	/*누적월수*/				ACCU_MON,       ');
                    Sql.Add('  			A.ACCU_YR		/*누적년수*/				ACCU_YR,        ');
                    Sql.Add('  		     A.RETMN_APP	/*퇴직금적용율*/			RETMN_APP,      ');
                    Sql.Add('  			A.YEAR_YN		/*잔여개월을 1년으로*/		YEAR_YN,        ');
                    Sql.Add('  			A.HRET_YN		/*명예퇴직여부*/			HRET_YN,        ');
                    Sql.Add('  		     A.HRET_ALW	/*명예퇴직수당*/			HRET_ALW,       ');
                    Sql.Add('  		     A.RINSU_MONY	/*퇴직연금보험금*/			RINSU_MONY,     ');
                    Sql.Add('  		     A.YMVAC		/*년월차*/				YMVAC,          ');
                    Sql.Add('  		     A.AVR_SALARY	/*평균임금*/				AVR_SALARY,     ');
                    Sql.Add('  		     A.RET_MONY	/*퇴직금*/				RET_MONY,       ');
                    Sql.Add('  		     A.B_OTH_PY	/*상여금별도지급*/			B_OTH_PY,       ');
                    Sql.Add('  		     CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''              ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''              ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.HOLI_PY                    ');
                    Sql.Add('  			END		/*휴일별도지급*/				HOLI_PY,           ');
                    Sql.Add('  		     CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                 ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''                 ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.OT_PY                      ');
                    Sql.Add('  			END		/*시간외별도지급*/				OT_PY,             ');
                    Sql.Add('  		     CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                 ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''                 ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.NGT_PY                     ');
                    Sql.Add('  			END		/*야간별도지급*/				NGT_PY,            ');
                    Sql.Add('  		     A.NPEN_BON		/*국민연금퇴직전환금본원부담*/     NPEN_BON,');
                    Sql.Add('  		     A.NPEN_PA		     /*국민연금퇴직전환금파견부담*/     NPEN_PA, ');
                    Sql.Add('  		     A.MEAL_SPRT_RET	/*급식비 환입*/				MEAL_SPRT_RET,   ');
                    Sql.Add('  		     A.TRAF_SPRT_RET	/*교통비 환입*/				TRAF_SPRT_RET,   ');
                    Sql.Add('  		     A.NOREST_RET		/*월차수당 환입*/				NOREST_RET,      ');
                    Sql.Add('  		     A.CAREINS_MN		/*의료보험료*/					CAREINS_MN,      ');
                    Sql.Add('  		     A.PY_RET		     /*급여 환입*/					PY_RET,          ');
                    Sql.Add('  		     A.TAX_RET		     /*세액공제(환입)*/				TAX_RET,         ');
                    Sql.Add('  		     A.CREDIT_ATTMONY	/*채권압류금*/					CREDIT_ATTMONY,  ');
                    Sql.Add('  		     A.EMP_INS		     /*고용보험료*/					EMP_INS,         ');
                    Sql.Add('  		     A.NORMAL_SAL		/*통상임금*/					NORMAL_SAL,      ');
                    Sql.Add('  		     A.REAL_RET_MN -                                                         ');
                    Sql.Add('  		     A.CREDIT_ATTMONY	/*퇴직금실입금액*/				REAL_RET_MN,     ');
                    Sql.Add('  		     A.RPT_MINUS_MONY	/*감액금액*/					RPT_MINUS_MONY,  ');
                    Sql.Add('  		     A.RPT_BORA_RET_MONY	/*보라매부담 퇴직금*/			RPT_BORA_RET_MONY,   ');
                    Sql.Add('  		     A.RPT_BORA_HRET_ALW	/*보라매부담 명예퇴직수당*/		RPT_BORA_HRET_ALW,   ');
                    Sql.Add('  		     A.RPT_BORA_RET_ALW	/*보라매부담 퇴직수당*/			RPT_BORA_RET_ALW,    ');
                    Sql.Add('  		     			/*퇴직충당금*/                                               ');
                    Sql.Add('  		     ((A.RET_MONY + A.HRET_ALW + A.RET_ALW) -                                    ');
                    Sql.Add('  		      (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET_ALW))	RET_MN_DEV, ');
                    Sql.Add('  		     			/*보라매부담금*/                                                   ');
                    Sql.Add('  		     (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET_ALW)	BORA_RET_MN,     ');
                    Sql.Add('  		     			/*총퇴직급여액*/                                      ');
                    Sql.Add('  		     (A.RET_MONY + A.HRET_ALW + A.RET_ALW)				RET_MN_TOT,   ');
                    Sql.Add('  		     			/*개인총지급액*/                                      ');
                    Sql.Add('  		     (A.RET_MONY + A.HRET_ALW + A.RET_ALW +                               ');
                    Sql.Add('  		     (CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                     ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''                      ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)       ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.HOLI_PY + A.OT_PY + A.NGT_PY    ');
                    Sql.Add('  		      END) +                                                              ');
                    Sql.Add('  		      A.YMVAC + A.B_OTH_PY)							RET_MN_TOT2,  ');
                    Sql.Add('  		     			/*공제총액*/                                          ');
                    Sql.Add('  		     (A.GATAX + A.RES_TAX + A.NPEN_BON + A.NPEN_PA + A.CAREINS_MN +       ');
                    Sql.Add('  		      A.EMP_INS + A.TAX_RET + A.PY_RET + A.NOREST_RET + A.MEAL_SPRT_RET + ');
                    Sql.Add('  		      A.TRAF_SPRT_RET + A.CREDIT_ATTMONY + A.RINSU_MONY)			MINUS_MN_TOT, ');
                    Sql.Add('  			A.EDIT_DT		/*수정일*/				EDIT_DT,          ');
                    Sql.Add('  			A.EDIT_ID								EDIT_ID           ');
                    Sql.Add('  FROM GBSALBCT B, GBRETNPT C,        ');
                    Sql.Add('  	(/*퇴직내역*/                      ');
                    Sql.Add('  	SELECT  A.*, B.ADDR	ADDR  FROM     ');
                    Sql.Add('  	   ( /*중간정산 내역*/             ');
                    Sql.Add('  		SELECT                        ');
                    Sql.Add('  			''2''	GB,            ');
                    Sql.Add('  					ID,            ');
                    Sql.Add('  			MID_RET_DT	RET_DT,   ');
                    Sql.Add('  					ADJMT_DT,      ');
                    Sql.Add('  					MID_RET_DT,    ');
                    Sql.Add('  					JOBTYPE_CD,    ');
                    Sql.Add('  					NM,            ');
                    Sql.Add('  					SSN,           ');
                    Sql.Add('  					JOBTYPE1_CD,   ');
                    Sql.Add('  					POSRK_CD,      ');
                    Sql.Add('  					COST_UNT_CD,   ');
                    Sql.Add('  					CU_DUTY_CD,    ');
                    Sql.Add('  					PYSTEP,        ');
                    Sql.Add('  					IN_HOSPI_DT,   ');
                    Sql.Add('  					TELEPHONE,     ');
                    Sql.Add('  			ADDR		ADDR     ,     ');
                    Sql.Add('  					RET_RSN,       ');
                    Sql.Add('  					T_WK_DAYS,     ');
                    Sql.Add('  					RET_ALW,       ');
                    Sql.Add('  					RET_INCM_D,    ');
                    Sql.Add('  					RET_INCM_T,    ');
                    Sql.Add('  					AVR_TAXST,     ');
                    Sql.Add('  					EXP_WORKAT,    ');
                    Sql.Add('  					COMPUT_TAX,    ');
                    Sql.Add('  					TAXD,          ');
                    Sql.Add('  					GATAX,         ');
                    Sql.Add('  					RES_TAX,       ');
                    Sql.Add('  					DB_MON_CNT,    ');
                    Sql.Add('  					PA_MON_CNT,    ');
                    Sql.Add('  					ACCU_MON,      ');
                    Sql.Add('  					ACCU_YR,       ');
                    Sql.Add('  					RETMN_APP,     ');
                    Sql.Add('  			''''		YEAR_YN,       ');
                    Sql.Add('  			''''		HRET_YN,       ');
                    Sql.Add('  			0		HRET_ALW,      ');
                    Sql.Add('  					RINSU_MONY,    ');
                    Sql.Add('  					YMVAC,         ');
                    Sql.Add('  					AVR_SALARY,    ');
                    Sql.Add('  					RET_MONY,      ');
                    Sql.Add('  					B_OTH_PY,      ');
                    Sql.Add('  					HOLI_PY,       ');
                    Sql.Add('  					OT_PY,         ');
                    Sql.Add('  					NGT_PY,        ');
                    Sql.Add('  					NPEN_BON,      ');
                    Sql.Add('  					NPEN_PA,       ');
                    Sql.Add('  					MEAL_SPRT_RET, ');
                    Sql.Add('  					TRAF_SPRT_RET, ');
                    Sql.Add('  					NOREST_RET,         ');
                    Sql.Add('  					CAREINS_MN,         ');
                    Sql.Add('  					PY_RET,             ');
                    Sql.Add('  					TAX_RET,            ');
                    Sql.Add('  					CREDIT_ATTMONY,     ');
                    Sql.Add('  					EMP_INS,            ');
                    Sql.Add('  					NORMAL_SAL,         ');
                    Sql.Add('  					REAL_RET_MN,        ');
                    Sql.Add('  					RPT_ACCU_MON,       ');
                    Sql.Add('  					RPT_ACCU_YR,        ');
                    Sql.Add('  					RPT_MON_MONY,       ');
                    Sql.Add('  					RPT_MINUS_MONY,     ');
                    Sql.Add('  			0		RPT_96_TERM,        ');
                    Sql.Add('  			0		RPT_HRET_RMD_MON,   ');
                    Sql.Add('  					RPT_RET_ALW_APP,    ');
                    Sql.Add('  					RPT_BORA_RET_MONY,  ');
                    Sql.Add('  					RPT_BORA_RET_ALW,   ');
                    Sql.Add('  			0		RPT_BORA_HRET_ALW,  ');
                    Sql.Add('  					EDIT_DT,            ');
                    Sql.Add('  					EDIT_ID             ');
                    Sql.Add('  		  FROM  GBRETMIT                   ');
                    Sql.Add('  		 WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''        ');
                    Sql.Add('  		UNION                                                       ');
                    Sql.Add('  		/*퇴직내역*/                                                ');
                    Sql.Add('  		SELECT ''1''	     GB,               ');
                    Sql.Add('  					     ID,            ');
                    Sql.Add('  			MID_RET_DT	RET_DT,   ');
                    Sql.Add('  					ADJMT_DT,      ');
                    Sql.Add('  					MID_RET_DT,    ');
                    Sql.Add('  					JOBTYPE_CD,    ');
                    Sql.Add('  					NM,            ');
                    Sql.Add('  					SSN,           ');
                    Sql.Add('  					JOBTYPE1_CD,   ');
                    Sql.Add('  					POSRK_CD,      ');
                    Sql.Add('  					COST_UNT_CD,   ');
                    Sql.Add('  					CU_DUTY_CD,    ');
                    Sql.Add('  					PYSTEP,        ');
                    Sql.Add('  					IN_HOSPI_DT,   ');
                    Sql.Add('  					TELEPHONE,     ');
                    Sql.Add('  					ADDR,          ');
                    Sql.Add('  					RET_RSN,       ');
                    Sql.Add('  					T_WK_DAYS,     ');
                    Sql.Add('  					RET_ALW,       ');
                    Sql.Add('  					RET_INCM_D,    ');
                    Sql.Add('  					RET_INCM_T,    ');
                    Sql.Add('  					AVR_TAXST,     ');
                    Sql.Add('  					EXP_WORKAT,    ');
                    Sql.Add('  					COMPUT_TAX,    ');
                    Sql.Add('  					TAXD,          ');
                    Sql.Add('  					GATAX,         ');
                    Sql.Add('  					RES_TAX,       ');
                    Sql.Add('  					DB_MON_CNT,    ');
                    Sql.Add('  					PA_MON_CNT,    ');
                    Sql.Add('  					ACCU_MON,      ');
                    Sql.Add('  					ACCU_YR,       ');
                    Sql.Add('  					RETMN_APP,     ');
                    Sql.Add('  					YEAR_YN,       ');
                    Sql.Add('  					HRET_YN,       ');
                    Sql.Add('  					HRET_ALW,      ');
                    Sql.Add('  					RINSU_MONY,    ');
                    Sql.Add('  					YMVAC,         ');
                    Sql.Add('  					AVR_SALARY,    ');
                    Sql.Add('  					RET_MONY,      ');
                    Sql.Add('  					B_OTH_PY,      ');
                    Sql.Add('  					HOLI_PY,       ');
                    Sql.Add('  					OT_PY,         ');
                    Sql.Add('  					NGT_PY,        ');
                    Sql.Add('  					NPEN_BON,      ');
                    Sql.Add('  					NPEN_PA,       ');
                    Sql.Add('  					MEAL_SPRT_RET, ');
                    Sql.Add('  					TRAF_SPRT_RET, ');
                    Sql.Add('  					NOREST_RET,         ');
                    Sql.Add('  					CAREINS_MN,         ');
                    Sql.Add('  					PY_RET,             ');
                    Sql.Add('  					TAX_RET,            ');
                    Sql.Add('  					CREDIT_ATTMONY,     ');
                    Sql.Add('  					EMP_INS,            ');
                    Sql.Add('  					NORMAL_SAL,         ');
                    Sql.Add('  					REAL_RET_MN,        ');
                    Sql.Add('  					RPT_ACCU_MON,       ');
                    Sql.Add('  					RPT_ACCU_YR,        ');
                    Sql.Add('  					RPT_MON_MONY,       ');
                    Sql.Add('  					RPT_MINUS_MONY,     ');
                    Sql.Add('  					RPT_96_TERM,        ');
                    Sql.Add('  					RPT_HRET_RMD_MON,   ');
                    Sql.Add('  					RPT_RET_ALW_APP,    ');
                    Sql.Add('  					RPT_BORA_RET_MONY,  ');
                    Sql.Add('  					RPT_BORA_RET_ALW,   ');
                    Sql.Add('  					RPT_BORA_HRET_ALW,  ');
                    Sql.Add('  					EDIT_DT,            ');
                    Sql.Add('  					EDIT_ID             ');
                    Sql.Add('  		  FROM  GBRETIRT                   ');
                    Sql.Add('  		 WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') A,   ');
                    Sql.Add('  		(/*연말정산 주소*/                                          ');
                    Sql.Add('  		SELECT  DISTINCT ID,  RTRIM(RTRIM(ADDR2))||'' ''||      ');
                    Sql.Add('  				RTRIM(RTRIM(ADDR))		ADDR      ');
                    Sql.Add('  		  FROM GBYRADJT                                             ');
                    Sql.Add('  		WHERE  ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') B    ');
                    Sql.Add('  	 WHERE A.ID = B.ID) A       ');
                    Sql.Add('  WHERE A.ID *= B.ID           ');
                    Sql.Add('    AND A.ID *= C.ID           ');
                    if Trim(Index_String) <> '' then
                    Sql.Add('  ORDER BY ' + Index_String);
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;

Procedure TGB6220S.CDDataSet_GB6240R_CDSet1_Open_Procedure(ADJMT_DT : String);
begin
     (*#+----------------------------------------------------------------------------+
     #|      RPC Name        : gba_sel_GBRETIRT6240                                |
     #|      Description     : 퇴직내역테이블을 조회한다.                          |
     #|                        퇴직금 지급 명세서 레포트에서 필요                  |
     #|      Relational Table: GBRETIRT, GBRETMIT, GBYRADJT, GBSALBCT, GBRETNPT    |
     #+----------------------------------------------------------------------------+)*)
     with GB6240R do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               {퇴직 내역}
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('  SELECT    A.ID			/*개인번호*/				ID,           ');
                    Sql.Add('  			A.RET_DT		/*퇴직일자*/				RET_DT,       ');
                    Sql.Add('  			A.ADJMT_DT	/*작업일자*/				ADJMT_DT,     ');
                    Sql.Add('  			A.MID_RET_DT	/*중간퇴직일자*/			MID_RET_DT,   ');
                    Sql.Add('  			A.JOBTYPE_CD	/*직종코드*/				JOBTYPE_CD,   ');
                    Sql.Add('  			A.NM			/*성명*/					NM,           ');
                    Sql.Add('  			A.SSN		/*주민등록번호*/			SSN,          ');
                    Sql.Add('  			A.JOBTYPE1_CD	/*직종구분*/				JOBTYPE1_CD,  ');
                    Sql.Add('  			A.POSRK_CD	/*직급코드*/				POSRK_CD,     ');
                    Sql.Add('  			A.COST_UNT_CD	/*책임회계단위코드*/		COST_UNT_CD,  ');
                    Sql.Add('  			A.CU_DUTY_CD	/*현재직책코드*/			CU_DUTY_CD,   ');
                    Sql.Add('  			A.PYSTEP		/*호봉*/					PYSTEP,       ');


                    Sql.Add('   		     CASE ( CASE A.MID_RET_DT WHEN NULL THEN                     ');
                    Sql.Add('   		            ''Y'' ELSE                                           ');
                    Sql.Add('   		            (CASE A.RET_DT WHEN A.MID_RET_DT THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('   		           END )                                                     ');
                    Sql.Add('   		     WHEN ''Y'' THEN A.IN_HOSPI_DT                                   ');
                    Sql.Add('   		     ELSE                                                            ');
                    Sql.Add('   		     CONVERT(CHAR,CONVERT(INTEGER,SUBSTRING(A.MID_RET_DT,1,4)) + 1)||''0101'' END  ');
                    Sql.Add('   		                    			/*입사일자*/		IN_HOSPI_DT,  ');

                    Sql.Add('  			A.TELEPHONE	/*연락처전화번호*/			TELEPHONE,      ');
                    Sql.Add('  			A.ADDR		/*주소*/					ADDR,           ');
                    Sql.Add('  			A.RET_RSN		/*퇴직사유*/				RET_RSN,        ');
                    Sql.Add('  			B.RINSU_NO	/*단체퇴직보험번호*/		RINSU_NO,       ');
                    Sql.Add('  			C.RET_PNO		/*퇴직연금번호*/			RET_PNO,        ');
                    Sql.Add('  			B.PY_BOOK_1	/*계좌번호*/				PY_BOOK_1,      ');
                    Sql.Add('  			A.T_WK_DAYS	/*총근무일수*/				T_WK_DAYS,      ');
                    Sql.Add('  		     A.RET_ALW		/*퇴직수당*/			     RET_ALW,        ');
                    Sql.Add('  		     A.RET_INCM_D	/*퇴직소득공제*/		     RET_INCM_D,     ');
                    Sql.Add('  		     A.RET_INCM_T	/*퇴직소득과세표준*/	     RET_INCM_T,     ');
                    Sql.Add('  		     A.AVR_TAXST	/*평균과세표준*/		     AVR_TAXST,      ');
                    Sql.Add('  		     A.EXP_WORKAT	/*연평균산출세액*/			EXP_WORKAT,     ');
                    Sql.Add('  		     A.COMPUT_TAX	/*산출세액*/				COMPUT_TAX,     ');
                    Sql.Add('  		     A.TAXD		/*세액공제*/				TAXD,           ');
                    Sql.Add('  		     A.GATAX		/*갑근세*/				GATAX,          ');
                    Sql.Add('  		     A.RES_TAX		/*주민세*/				RES_TAX,        ');
                    Sql.Add('  			A.DB_MON_CNT	/*감액월수*/				DB_MON_CNT,     ');
                    Sql.Add('  			A.PA_MON_CNT	/*파견월수*/				PA_MON_CNT,     ');
                    Sql.Add('  			A.ACCU_MON	/*누적월수*/				ACCU_MON,       ');
                    Sql.Add('  			A.ACCU_YR		/*누적년수*/				ACCU_YR,        ');
                    Sql.Add('  		     A.RETMN_APP	/*퇴직금적용율*/			RETMN_APP,      ');
                    Sql.Add('  			A.YEAR_YN		/*잔여개월을 1년으로*/		YEAR_YN,        ');
                    Sql.Add('  			A.HRET_YN		/*명예퇴직여부*/			HRET_YN,        ');
                    Sql.Add('  		     A.HRET_ALW	/*명예퇴직수당*/			HRET_ALW,       ');
                    Sql.Add('  		     A.RINSU_MONY	/*퇴직연금보험금*/			RINSU_MONY,     ');
                    Sql.Add('  		     A.YMVAC		/*년월차*/				YMVAC,          ');
                    Sql.Add('  		     A.AVR_SALARY	/*평균임금*/				AVR_SALARY,     ');
                    Sql.Add('  		     A.RET_MONY	/*퇴직금*/				RET_MONY,       ');
                    Sql.Add('  		     A.B_OTH_PY	/*상여금별도지급*/			B_OTH_PY,       ');
                    Sql.Add('  		     CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''              ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''              ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.HOLI_PY                    ');
                    Sql.Add('  			END		/*휴일별도지급*/				HOLI_PY,           ');
                    Sql.Add('  		     CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                 ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''                 ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.OT_PY                      ');
                    Sql.Add('  			END		/*시간외별도지급*/				OT_PY,             ');
                    Sql.Add('  		     CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                 ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''                 ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.NGT_PY                     ');
                    Sql.Add('  			END		/*야간별도지급*/				NGT_PY,            ');
                    Sql.Add('  		     A.NPEN_BON		/*국민연금퇴직전환금본원부담*/     NPEN_BON,');
                    Sql.Add('  		     A.NPEN_PA		     /*국민연금퇴직전환금파견부담*/     NPEN_PA, ');
                    Sql.Add('  		     A.MEAL_SPRT_RET	/*급식비 환입*/				MEAL_SPRT_RET,   ');
                    Sql.Add('  		     A.TRAF_SPRT_RET	/*교통비 환입*/				TRAF_SPRT_RET,   ');
                    Sql.Add('  		     A.NOREST_RET		/*월차수당 환입*/				NOREST_RET,      ');
                    Sql.Add('  		     A.CAREINS_MN		/*의료보험료*/					CAREINS_MN,      ');
                    Sql.Add('  		     A.PY_RET		     /*급여 환입*/					PY_RET,          ');
                    Sql.Add('  		     A.TAX_RET		     /*세액공제(환입)*/				TAX_RET,         ');
                    Sql.Add('  		     A.CREDIT_ATTMONY	/*채권압류금*/					CREDIT_ATTMONY,  ');
                    Sql.Add('  		     A.EMP_INS		     /*고용보험료*/					EMP_INS,         ');
                    Sql.Add('  		     A.NORMAL_SAL		/*통상임금*/					NORMAL_SAL,      ');
                    Sql.Add('  		     A.REAL_RET_MN -                                                         ');
                    Sql.Add('  		     A.CREDIT_ATTMONY	/*퇴직금실입금액*/				REAL_RET_MN,     ');
                    Sql.Add('  		     A.RPT_MINUS_MONY	/*감액금액*/					RPT_MINUS_MONY,  ');
                    Sql.Add('  		     A.RPT_BORA_RET_MONY	/*보라매부담 퇴직금*/			RPT_BORA_RET_MONY,   ');
                    Sql.Add('  		     A.RPT_BORA_HRET_ALW	/*보라매부담 명예퇴직수당*/		RPT_BORA_HRET_ALW,   ');
                    Sql.Add('  		     A.RPT_BORA_RET_ALW	/*보라매부담 퇴직수당*/			RPT_BORA_RET_ALW,    ');
                    Sql.Add('  		     			/*퇴직충당금*/                                               ');
                    Sql.Add('  		     ((A.RET_MONY + A.HRET_ALW + A.RET_ALW) -                                    ');
                    Sql.Add('  		      (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET_ALW))	RET_MN_DEV, ');
                    Sql.Add('  		     			/*보라매부담금*/                                                   ');
                    Sql.Add('  		     (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET_ALW)	BORA_RET_MN,     ');
                    Sql.Add('  		     			/*총퇴직급여액*/                                      ');
                    Sql.Add('  		     (A.RET_MONY + A.HRET_ALW + A.RET_ALW)				RET_MN_TOT,   ');
                    Sql.Add('  		     			/*개인총지급액*/                                      ');
                    Sql.Add('  		     (A.RET_MONY + A.HRET_ALW + A.RET_ALW +                               ');
                    Sql.Add('  		     (CASE  (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''                     ');
                    Sql.Add('  		                               WHEN ''4'' THEN ''Y''                      ');
                    Sql.Add('  		            ELSE   (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END)       ');
                    Sql.Add('  		            END) WHEN ''Y'' THEN 0 ELSE A.HOLI_PY + A.OT_PY + A.NGT_PY    ');
                    Sql.Add('  		      END) +                                                              ');
                    Sql.Add('  		      A.YMVAC + A.B_OTH_PY)							RET_MN_TOT2,  ');
                    Sql.Add('  		     			/*공제총액*/                                          ');
                    Sql.Add('  		     (A.GATAX + A.RES_TAX + A.NPEN_BON + A.NPEN_PA + A.CAREINS_MN +       ');
                    Sql.Add('  		      A.EMP_INS + A.TAX_RET + A.PY_RET + A.NOREST_RET + A.MEAL_SPRT_RET + ');
                    Sql.Add('  		      A.TRAF_SPRT_RET + A.CREDIT_ATTMONY + A.RINSU_MONY)			MINUS_MN_TOT, ');
                    Sql.Add('  			A.EDIT_DT		/*수정일*/				EDIT_DT,          ');
                    Sql.Add('  			A.EDIT_ID								EDIT_ID           ');
                    Sql.Add('  FROM GBSALBCT B, GBRETNPT C,        ');
                    Sql.Add('  	(/*퇴직내역*/                      ');
                    Sql.Add('  	SELECT  A.*, B.ADDR	ADDR  FROM     ');
                    Sql.Add('  	   ( /*중간정산 내역*/             ');
                    Sql.Add('  		SELECT                        ');
                    Sql.Add('  			''2''	GB,            ');
                    Sql.Add('  					ID,            ');
                    Sql.Add('  			MID_RET_DT	RET_DT,   ');
                    Sql.Add('  					ADJMT_DT,      ');
                    Sql.Add('  					MID_RET_DT,    ');
                    Sql.Add('  					JOBTYPE_CD,    ');
                    Sql.Add('  					NM,            ');
                    Sql.Add('  					SSN,           ');
                    Sql.Add('  					JOBTYPE1_CD,   ');
                    Sql.Add('  					POSRK_CD,      ');
                    Sql.Add('  					COST_UNT_CD,   ');
                    Sql.Add('  					CU_DUTY_CD,    ');
                    Sql.Add('  					PYSTEP,        ');
                    Sql.Add('  					IN_HOSPI_DT,   ');
                    Sql.Add('  					TELEPHONE,     ');
                    Sql.Add('  			ADDR		ADDRESS,       ');
                    Sql.Add('  					RET_RSN,       ');
                    Sql.Add('  					T_WK_DAYS,     ');
                    Sql.Add('  					RET_ALW,       ');
                    Sql.Add('  					RET_INCM_D,    ');
                    Sql.Add('  					RET_INCM_T,    ');
                    Sql.Add('  					AVR_TAXST,     ');
                    Sql.Add('  					EXP_WORKAT,    ');
                    Sql.Add('  					COMPUT_TAX,    ');
                    Sql.Add('  					TAXD,          ');
                    Sql.Add('  					GATAX,         ');
                    Sql.Add('  					RES_TAX,       ');
                    Sql.Add('  					DB_MON_CNT,    ');
                    Sql.Add('  					PA_MON_CNT,    ');
                    Sql.Add('  					ACCU_MON,      ');
                    Sql.Add('  					ACCU_YR,       ');
                    Sql.Add('  					RETMN_APP,     ');
                    Sql.Add('  			''''		YEAR_YN,       ');
                    Sql.Add('  			''''		HRET_YN,       ');
                    Sql.Add('  			0		HRET_ALW,      ');
                    Sql.Add('  					RINSU_MONY,    ');
                    Sql.Add('  					YMVAC,         ');
                    Sql.Add('  					AVR_SALARY,    ');
                    Sql.Add('  					RET_MONY,      ');
                    Sql.Add('  					B_OTH_PY,      ');
                    Sql.Add('  					HOLI_PY,       ');
                    Sql.Add('  					OT_PY,         ');
                    Sql.Add('  					NGT_PY,        ');
                    Sql.Add('  					NPEN_BON,      ');
                    Sql.Add('  					NPEN_PA,       ');
                    Sql.Add('  					MEAL_SPRT_RET, ');
                    Sql.Add('  					TRAF_SPRT_RET, ');
                    Sql.Add('  					NOREST_RET,         ');
                    Sql.Add('  					CAREINS_MN,         ');
                    Sql.Add('  					PY_RET,             ');
                    Sql.Add('  					TAX_RET,            ');
                    Sql.Add('  					CREDIT_ATTMONY,     ');
                    Sql.Add('  					EMP_INS,            ');
                    Sql.Add('  					NORMAL_SAL,         ');
                    Sql.Add('  					REAL_RET_MN,        ');
                    Sql.Add('  					RPT_ACCU_MON,       ');
                    Sql.Add('  					RPT_ACCU_YR,        ');
                    Sql.Add('  					RPT_MON_MONY,       ');
                    Sql.Add('  					RPT_MINUS_MONY,     ');
                    Sql.Add('  			0		RPT_96_TERM,        ');
                    Sql.Add('  			0		RPT_HRET_RMD_MON,   ');
                    Sql.Add('  					RPT_RET_ALW_APP,    ');
                    Sql.Add('  					RPT_BORA_RET_MONY,  ');
                    Sql.Add('  					RPT_BORA_RET_ALW,   ');
                    Sql.Add('  			0		RPT_BORA_HRET_ALW,  ');
                    Sql.Add('  					EDIT_DT,            ');
                    Sql.Add('  					EDIT_ID             ');
                    Sql.Add('  		  FROM  GBRETMIT                   ');
                    Sql.Add('  		  WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''        ');
                    Sql.Add('  		UNION                                                       ');
                    Sql.Add('  		/*퇴직내역*/                                                ');
                    Sql.Add('  		SELECT ''1''	GB,                ');
                    Sql.Add('  					     ID,            ');
                    Sql.Add('  			MID_RET_DT	RET_DT,   ');
                    Sql.Add('  					ADJMT_DT,      ');
                    Sql.Add('  					MID_RET_DT,    ');
                    Sql.Add('  					JOBTYPE_CD,    ');
                    Sql.Add('  					NM,            ');
                    Sql.Add('  					SSN,           ');
                    Sql.Add('  					JOBTYPE1_CD,   ');
                    Sql.Add('  					POSRK_CD,      ');
                    Sql.Add('  					COST_UNT_CD,   ');
                    Sql.Add('  					CU_DUTY_CD,    ');
                    Sql.Add('  					PYSTEP,        ');
                    Sql.Add('  					IN_HOSPI_DT,   ');
                    Sql.Add('  					TELEPHONE,     ');
                    Sql.Add('  					ADDR,          ');
                    Sql.Add('  					RET_RSN,       ');
                    Sql.Add('  					T_WK_DAYS,     ');
                    Sql.Add('  					RET_ALW,       ');
                    Sql.Add('  					RET_INCM_D,    ');
                    Sql.Add('  					RET_INCM_T,    ');
                    Sql.Add('  					AVR_TAXST,     ');
                    Sql.Add('  					EXP_WORKAT,    ');
                    Sql.Add('  					COMPUT_TAX,    ');
                    Sql.Add('  					TAXD,          ');
                    Sql.Add('  					GATAX,         ');
                    Sql.Add('  					RES_TAX,       ');
                    Sql.Add('  					DB_MON_CNT,    ');
                    Sql.Add('  					PA_MON_CNT,    ');
                    Sql.Add('  					ACCU_MON,      ');
                    Sql.Add('  					ACCU_YR,       ');
                    Sql.Add('  					RETMN_APP,     ');
                    Sql.Add('  					YEAR_YN,       ');
                    Sql.Add('  					HRET_YN,       ');
                    Sql.Add('  					HRET_ALW,      ');
                    Sql.Add('  					RINSU_MONY,    ');
                    Sql.Add('  					YMVAC,         ');
                    Sql.Add('  					AVR_SALARY,    ');
                    Sql.Add('  					RET_MONY,      ');
                    Sql.Add('  					B_OTH_PY,      ');
                    Sql.Add('  					HOLI_PY,       ');
                    Sql.Add('  					OT_PY,         ');
                    Sql.Add('  					NGT_PY,        ');
                    Sql.Add('  					NPEN_BON,      ');
                    Sql.Add('  					NPEN_PA,       ');
                    Sql.Add('  					MEAL_SPRT_RET, ');
                    Sql.Add('  					TRAF_SPRT_RET, ');
                    Sql.Add('  					NOREST_RET,         ');
                    Sql.Add('  					CAREINS_MN,         ');
                    Sql.Add('  					PY_RET,             ');
                    Sql.Add('  					TAX_RET,            ');
                    Sql.Add('  					CREDIT_ATTMONY,     ');
                    Sql.Add('  					EMP_INS,            ');
                    Sql.Add('  					NORMAL_SAL,         ');
                    Sql.Add('  					REAL_RET_MN,        ');
                    Sql.Add('  					RPT_ACCU_MON,       ');
                    Sql.Add('  					RPT_ACCU_YR,        ');
                    Sql.Add('  					RPT_MON_MONY,       ');
                    Sql.Add('  					RPT_MINUS_MONY,     ');
                    Sql.Add('  					RPT_96_TERM,        ');
                    Sql.Add('  					RPT_HRET_RMD_MON,   ');
                    Sql.Add('  					RPT_RET_ALW_APP,    ');
                    Sql.Add('  					RPT_BORA_RET_MONY,  ');
                    Sql.Add('  					RPT_BORA_RET_ALW,   ');
                    Sql.Add('  					RPT_BORA_HRET_ALW,  ');
                    Sql.Add('  					EDIT_DT,            ');
                    Sql.Add('  					EDIT_ID             ');
                    Sql.Add('  		  FROM  GBRETIRT                   ');
                    Sql.Add('  		  WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') A,   ');
                    Sql.Add('  		(/*연말정산 주소*/                                          ');
                    Sql.Add('  		SELECT  DISTINCT ID,  RTRIM(RTRIM(ADDR2))||'' ''||      ');
                    Sql.Add('  				RTRIM(RTRIM(ADDR))		ADDR      ');
                    Sql.Add('  		  FROM GBYRADJT                                             ');
                    Sql.Add('  		  WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') B    ');
                    Sql.Add('  	 WHERE A.ID = B.ID) A       ');
                    Sql.Add('  WHERE A.ID *= B.ID           ');
                    Sql.Add('    AND A.ID *= C.ID           ');
                    if Trim(Index_String) <> '' then
                    Sql.Add('  ORDER BY ' + Index_String);
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


Procedure TGB6220S.CDDataSet_GB6220R_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
begin
     (*#+----------------------------------------------------------------------------+
     #|      RPC Name        : gba_sel_GBRETIRT6220                                |
     #|      Description     : 퇴직내역테이블을 조회한다.                          |
     #|                        퇴직금 산출내역서 레포트에서 필요                   |
     #|      Relational Table: GBRETIRT, GBRETMIT, GBRETDTT, GBYRADJT              |
     #+----------------------------------------------------------------------------+*)
     with GB6220R do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               {퇴직 내역}
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('   SELECT  A.ID						/*개인번호*/		ID,            ');
                    Sql.Add('   		A.ADJMT_DT				/*작업일자*/		ADJMT_DT,      ');
                    Sql.Add('   		A.HALF_DATE				/*작업일자*/		HALF_DATE,      ');
                    Sql.Add('   		MAX(A.RET_DT)				/*퇴직일자*/		RET_DT,        ');
                    Sql.Add('   		MAX(A.MID_RET_DT)			/*중간퇴직일자*/	MID_RET_DT,    ');
                    Sql.Add('   		MAX(A.JOBTYPE_CD)			/*직종코드*/		JOBTYPE_CD,    ');
                    Sql.Add('   		MAX(A.NM)					/*성명*/		     NM,            ');
                    Sql.Add('   		MAX(A.SSN)				/*주민등록번호*/	SSN,           ');
                    Sql.Add('   		MAX(A.JOBTYPE1_CD)			/*직종구분*/		JOBTYPE1_CD,   ');
                    Sql.Add('   		MAX(A.POSRK_CD)			/*직급코드*/		POSRK_CD,      ');
                    Sql.Add('   		MAX(A.COST_UNT_CD)			/*책임회계단위코드*/COST_UNT_CD,   ');
                    Sql.Add('   		MAX(A.CU_DUTY_CD)			/*현재직책코드*/	CU_DUTY_CD,    ');
                    Sql.Add('   		MAX(A.PYSTEP)				/*호봉*/		     PYSTEP,        ');
                    Sql.Add('   		MAX( CASE ( CASE A.MID_RET_DT WHEN NULL THEN                     ');
                    Sql.Add('   		            ''Y'' ELSE                                           ');
                    Sql.Add('   		            (CASE A.RET_DT WHEN A.MID_RET_DT THEN ''Y'' ELSE ''N'' END)  ');
                    Sql.Add('   		           END )                                                     ');
                    Sql.Add('   		     WHEN ''Y'' THEN A.IN_HOSPI_DT                                   ');
                    Sql.Add('   		     ELSE                                                            ');
                    Sql.Add('   		     CONVERT(CHAR,CONVERT(INTEGER,SUBSTRING(A.MID_RET_DT,1,4)) + 1)||''0101'' END ) ');
                    Sql.Add('   		                    			/*입사일자*/		IN_HOSPI_DT,  ');
                    Sql.Add('   		MAX(A.TELEPHONE)				/*연락처전화번호*/	TELEPHONE,    ');
                    Sql.Add('   		MAX(A.ADDR)					/*주소*/		ADDR,              ');
                    Sql.Add('   		MAX(A.RET_RSN)					/*퇴직사유*/		RET_RSN,      ');
                    Sql.Add('   		MAX(A.T_WK_DAYS)				/*총근무일수*/		T_WK_DAYS,    ');
                    Sql.Add('   		MAX(A.RET_ALW)					/*퇴직수당*/		RET_ALW,      ');
                    Sql.Add('   		MAX(A.RET_INCM_D)				/*퇴직소득공제*/	RET_INCM_D,   ');
                    Sql.Add('   		MAX(A.RET_INCM_T)				/*퇴직소득과세표준*/RET_INCM_T,   ');
                    Sql.Add('   		MAX(A.AVR_TAXST)				/*평균과세표준*/	AVR_TAXST,    ');
                    Sql.Add('   		MAX(A.EXP_WORKAT)				/*연평균산출세액*/	EXP_WORKAT,   ');
                    Sql.Add('   		MAX(A.COMPUT_TAX)				/*산출세액*/		COMPUT_TAX,   ');
                    Sql.Add('   		MAX(A.TAXD)					/*세액공제*/		TAXD,         ');
                    Sql.Add('   		MAX(A.GATAX)					/*갑근세*/		GATAX,        ');
                    Sql.Add('   		MAX(A.RES_TAX)					/*주민세*/		RES_TAX,      ');
                    Sql.Add('   		MAX(A.DB_MON_CNT)				/*감액월수*/		DB_MON_CNT,   ');
                    Sql.Add('   		MAX(A.PA_MON_CNT)				/*파견월수*/		PA_MON_CNT,   ');
                    Sql.Add('   		MAX(A.ACCU_MON)				/*누적월수*/		ACCU_MON,     ');
                    Sql.Add('   		MAX(A.ACCU_YR)					/*누적년수*/		ACCU_YR,      ');
                    Sql.Add('   		MAX(A.RETMN_APP)				/*퇴직금적용율*/	RETMN_APP,    ');
                    Sql.Add('   		MAX(A.YEAR_YN)					/*잔여개월을 1년으로*/	YEAR_YN, ');
                    Sql.Add('   		MAX(A.HRET_YN)					/*명예퇴직여부*/	HRET_YN,      ');
                    Sql.Add('   		MAX(A.HRET_ALW)				/*명예퇴직수당*/	HRET_ALW,     ');
                    Sql.Add('   		MAX(A.RINSU_MONY)				/*단체퇴직보험금*/	RINSU_MONY,   ');
                    Sql.Add('   		MAX(A.YMVAC)					/*년월차*/		YMVAC,        ');
                    Sql.Add('   		MAX(A.AVR_SALARY)				/*평균임금*/		AVR_SALARY,   ');
                    Sql.Add('   		MAX(A.RET_MONY)				/*퇴직금*/		RET_MONY,     ');
                    Sql.Add('   		MAX(A.B_OTH_PY)				/*상여금별도지급*/	B_OTH_PY,     ');
                    Sql.Add('   		MAX(A.HOLI_PY)					/*휴일별도지급*/	HOLI_PY,      ');
                    Sql.Add('   		MAX(A.OT_PY)					/*시간외별도지급*/	OT_PY,        ');
                    Sql.Add('   		MAX(A.NGT_PY)					/*야간별도지급*/	NGT_PY,       ');
                    Sql.Add('   		MAX(A.NPEN_BON)				/*전환금본원부담*/	NPEN_BON,     ');
                    Sql.Add('   		MAX(A.NPEN_PA)					/*전환금파견부담*/	NPEN_PA,      ');
                    Sql.Add('   		MAX(A.MEAL_SPRT_RET)			/*급식비 환입*/	MEAL_SPRT_RET,');
                    Sql.Add('   		MAX(A.TRAF_SPRT_RET)			/*교통비 환입*/	TRAF_SPRT_RET,');
                    Sql.Add('   		MAX(A.NOREST_RET)				/*월차수당 환입*/	NOREST_RET,   ');
                    Sql.Add('   		MAX(A.CAREINS_MN)				/*의료보험료*/		CAREINS_MN,   ');
                    Sql.Add('   		MAX(A.PY_RET)					/*급여 환입*/		PY_RET,       ');
                    Sql.Add('   		MAX(A.TAX_RET)					/*세액공제(환입)*/	TAX_RET,      ');
                    Sql.Add('   		MAX(A.CREDIT_ATTMONY)			/*채권압류금*/		CREDIT_ATTMONY,    ');
                    Sql.Add('   		MAX(A.EMP_INS)					/*고용보험료*/		EMP_INS,           ');
                    Sql.Add('   		MAX(A.NORMAL_SAL)				/*통상임금*/		NORMAL_SAL,        ');
                    Sql.Add('   		MAX(A.REAL_RET_MN - A.CREDIT_ATTMONY) /*퇴직금실입금액*/	REAL_RET_MN,  ');
                    Sql.Add('   		MAX(A.RPT_ACCU_MON)				/*원천징수용 누적월수*/	RPT_ACCU_MON, ');
                    Sql.Add('   		MAX(A.RPT_ACCU_YR)				/*원천징수용 누적년수*/	RPT_ACCU_YR,  ');
                    Sql.Add('   		MAX(A.RPT_MINUS_MONY)			/*감액금액*/		RPT_MINUS_MONY,    ');
                    Sql.Add('   		MAX(A.RPT_MON_MONY)				/*잔여개월분 금액*/	RPT_MON_MONY,      ');
                    Sql.Add('   		MAX(A.RPT_96_TERM)				/*96년이후 근무일수*/	RPT_96_TERM,  ');
                    Sql.Add('   		MAX(A.RPT_HRET_RMD_MON)			/*정년까지의 월수*/	RPT_HRET_RMD_MON,  ');
                    Sql.Add('   		MAX(A.RPT_RET_ALW_APP)			/*퇴직수당 적용율*/	RPT_RET_ALW_APP,   ');
                    Sql.Add('   		MAX(A.RPT_BORA_RET_MONY)			/*보라매부담 퇴직금*/	RPT_BORA_RET_MONY, ');
                    Sql.Add('   		MAX(A.RPT_BORA_RET_ALW)			/*보라매부담 퇴직수당*/	RPT_BORA_RET_ALW,  ');
                    Sql.Add('   		MAX(A.RPT_BORA_HRET_ALW)			/*보라매부담 명퇴수당*/	RPT_BORA_HRET_ALW, ');
                    Sql.Add('   		MAX( A.RPT_BORA_RET_MONY                                                       ');
                    Sql.Add('                + A.RPT_BORA_HRET_ALW                                                     ');
                    Sql.Add('                + A.RPT_BORA_RET_ALW)	          /*보라매부담 총액*/	RPT_BORA_RET_TOT,  ');

                    Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10) * POWER(10,2)/POWER(10,2))*10)	/*퇴직금1*/		RPT_RET_MONY1,    ');
                    Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10)  * POWER(10,2)/POWER(10,2)) *10 +                                         ');
                    Sql.Add('   		         RPT_MON_MONY)	/*퇴직금+잔여개월금*/	          RPT_RET_MONY_TOT1,');
                    Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10)  * POWER(10,2)/POWER(10,2)) *10 +                                         ');
                    Sql.Add('   		         RPT_MON_MONY  - RPT_MINUS_MONY)/*퇴직금+잔여-감액*/RPT_RET_MONY_TOT2,');
                    Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RPT_96_TERM/365+5)/10)  * POWER(10,2)/POWER(10,2)) *10)	/*퇴직금2*/	RPT_RET_MONY2,    ');
                    Sql.Add('   		     MAX(CONVERT(INTEGER,(ACCU_MON / 12)  * POWER(10,2)/POWER(10,2)))	/*누적월수 / 12 */	     ACCU_MON_DIV,               ');
                    Sql.Add('   			MAX(A.ACCU_MON - CEILING(A.ACCU_MON / 12))		/*?/12후 잔여개월수*/	ACCU_MON_RMDR,         ');


{
                    Sql.Add('   			MAX(A.ACCU_MON % 12)		/*?/12후 잔여개월수*/	ACCU_MON_RMDR,         ');
                    Sql.Add('   		MAX(TRUNC((A.AVR_SALARY * A.RETMN_APP+5)/10)*10)	/*퇴직금1*/RPT_RET_MONY1,    ');
                    Sql.Add('   		MAX(TRUNC((A.AVR_SALARY*A.RETMN_APP+5)/10)*10 +                                ');
                    Sql.Add('   		                                RPT_MON_MONY)	/*퇴직금+잔여개월금*/RPT_RET_MONY_TOT1,');
                    Sql.Add('   		MAX(TRUNC((A.AVR_SALARY*A.RETMN_APP+5)/10)*10 +                                          ');
                    Sql.Add('   		                                RPT_MON_MONY  -                                          ');
                    Sql.Add('   		                                RPT_MINUS_MONY)	/*퇴직금+잔여-감액*/RPT_RET_MONY_TOT2, ');
                    Sql.Add('   		MAX(TRUNC((A.AVR_SALARY*A.RPT_96_TERM/365+5)/10)*10)	/*퇴직금2*/	RPT_RET_MONY2,     ');
                    Sql.Add('   		MAX(TRUNC(ACCU_MON / 12,2))	/*누적월수 / 12 */	     ACCU_MON_DIV,    ');
                    Sql.Add('   		MAX(A.ACCU_MON % 12))		/*?/12후 잔여개월수*/	ACCU_MON_RMDR,   ');

                    Sql.Add('   		0		/*?/12후 잔여개월수*/	ACCU_MON_RMDR,   ');
}                    Sql.Add('   		SUM(B.BASIC_PY  + B.DUTY_ALW    + B.JOB_ALW    +                        ');
                    Sql.Add('   	         B.TECH_ALW  + B.LTERM_ALW   + B.SPEC_ALW   +                        ');
                    Sql.Add('   	         B.DNGR_ALW  + B.TRAF_SPRT_M + B.TRT_ALW    +                        ');
                    Sql.Add('   	         B.PRTRT_ALW + B.MEAL_SPRT_M + B.LVSPRT_ALW +                        ');
                    Sql.Add('   	         B.FXMN_ALW  + B.HOLI_ALW    + B.OT_ALW     +                        ');
                    Sql.Add('   	         B.NGT_ALW   + B.FX_EDU_S)	/*3개월치급여합계*/	PY_TOT,               ');
                    Sql.Add('   		SUM(B.BNS       + B.NOREST_ALW  + B.SPC_BNS    +                        ');
                    Sql.Add('   	         B.PTRAIN_MN + B.ATT_ALW     + B.TVAC_BON   +                        ');
                    Sql.Add('   	         B.TEXT_RSRCH)				/*1년치상여합계*/	BNS_TOT,         ');
                    Sql.Add('   		(CASE B.GB WHEN 1 THEN B.PY_YM ELSE ''0'' END)		/*1급여지급년월*/	PY_YM_1,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.BASIC_PY ELSE 0 END)		/*1기본급여*/		BASIC_PY_1,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.DUTY_ALW ELSE 0 END)		/*1직책수당*/		DUTY_ALW_1,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.JOB_ALW ELSE 0 END)		/*1대우/전문수당*/	JOB_ALW_1,   ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.TECH_ALW ELSE 0 END)		/*1기술수당*/		TECH_ALW_1,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.LTERM_ALW ELSE 0 END)		/*1장기근속수당*/	LTERM_ALW_1, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.SPEC_ALW ELSE 0 END)		/*1별정수당*/		SPEC_ALW_1,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.DNGR_ALW ELSE 0 END)		/*1위험수당*/		DNGR_ALW_1,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.TRAF_SPRT_M ELSE 0 END)	/*1교통보조비*/	TRAF_SPRT_M_1, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.TRT_ALW ELSE 0 END)		/*1진료수당*/		TRT_ALW_1,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.PRTRT_ALW ELSE 0 END)		/*1지정진료수당*/	PRTRT_ALW_1,   ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.MEAL_SPRT_M ELSE 0 END)	/*1급식보조비*/	MEAL_SPRT_M_1, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.LVSPRT_ALW ELSE 0 END)	/*1가계보조수당*/	LVSPRT_ALW_1,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.FXMN_ALW ELSE 0 END)		/*1정액수당*/		FXMN_ALW_1,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.HOLI_ALW ELSE 0 END)		/*1휴일근무수당*/	HOLI_ALW_1,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.OT_ALW ELSE 0 END)		/*1시간외/연구보조*/OT_ALW_1,      ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.NGT_ALW ELSE 0 END)		/*1야근+통양/국고*/	NGT_ALW_1,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.BNS ELSE 0 END)			/*1상여금*/		BNS_1,         ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.NOREST_ALW ELSE 0 END)	/*1연월차수당*/	NOREST_ALW_1,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.SPC_BNS ELSE 0 END)		/*1특별상여금*/	SPC_BNS_1,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.PTRAIN_MN ELSE 0 END)		/*1체력단련비+성과급*/PTRAIN_MN_1, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.ATT_ALW ELSE 0 END)		/*1정근수당*/		ATT_ALW_1,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.TVAC_BON ELSE 0 END)		/*1명절휴가비*/	TVAC_BON_1,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.FX_EDU_S ELSE 0 END)		/*1정액교육지원비*/	FX_EDU_S_1,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 1 THEN B.TEXT_RSRCH ELSE 0 END)	/*1교재연구비*/	TEXT_RSRCH_1,  ');
                    Sql.Add('   		(CASE B.GB WHEN 2 THEN B.PY_YM ELSE ''0'' END)		/*2급여지급년월*/	PY_YM_2,       ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.BASIC_PY ELSE 0 END)		/*2기본급여*/		BASIC_PY_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.DUTY_ALW ELSE 0 END)		/*2직책수당*/		DUTY_ALW_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.JOB_ALW ELSE 0 END)		/*2대우/전문수당*/	JOB_ALW_2,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.TECH_ALW ELSE 0 END)		/*2기술수당*/		TECH_ALW_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.LTERM_ALW ELSE 0 END)		/*2장기근속수당*/	LTERM_ALW_2,   ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.SPEC_ALW ELSE 0 END)		/*2별정수당*/		SPEC_ALW_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.DNGR_ALW ELSE 0 END)		/*2위험수당*/		DNGR_ALW_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.TRAF_SPRT_M ELSE 0 END)	/*2교통보조비*/	TRAF_SPRT_M_2, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.TRT_ALW ELSE 0 END)		/*2진료수당*/		TRT_ALW_2,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.PRTRT_ALW ELSE 0 END)		/*2지정진료수당*/	PRTRT_ALW_2,   ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.MEAL_SPRT_M ELSE 0 END)	/*2급식보조비*/	MEAL_SPRT_M_2, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.LVSPRT_ALW ELSE 0 END)	/*2가계보조수당*/	LVSPRT_ALW_2,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.FXMN_ALW ELSE 0 END)		/*2정액수당*/		FXMN_ALW_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.HOLI_ALW ELSE 0 END)		/*2휴일근무수당*/	HOLI_ALW_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.OT_ALW ELSE 0 END)		/*2시간외/연구보조*/OT_ALW_2,      ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.NGT_ALW ELSE 0 END)		/*2야근+통양/국고*/	NGT_ALW_2,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.BNS ELSE 0 END)			/*2상여금*/		BNS_2,         ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.NOREST_ALW ELSE 0 END)	/*2연월차수당*/	NOREST_ALW_2,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.SPC_BNS ELSE 0 END)		/*2특별상여금*/	SPC_BNS_2,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.PTRAIN_MN ELSE 0 END)		/*2체력단련비+성과급*/PTRAIN_MN_2, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.ATT_ALW ELSE 0 END)		/*2정근수당*/		ATT_ALW_2,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.TVAC_BON ELSE 0 END)		/*2명절휴가비*/	TVAC_BON_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.FX_EDU_S ELSE 0 END)		/*2정액교육지원비*/	FX_EDU_S_2,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 2 THEN B.TEXT_RSRCH ELSE 0 END)	/*2교재연구비*/	TEXT_RSRCH_2,  ');
                    Sql.Add('   		(CASE B.GB WHEN 3 THEN B.PY_YM ELSE ''0'' END)		/*3급여지급년월*/	PY_YM_3,       ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.BASIC_PY ELSE 0 END)		/*3기본급여*/		BASIC_PY_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.DUTY_ALW ELSE 0 END)		/*3직책수당*/		DUTY_ALW_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.JOB_ALW ELSE 0 END)		/*3대우/전문수당*/	JOB_ALW_3,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.TECH_ALW ELSE 0 END)		/*3기술수당*/		TECH_ALW_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.LTERM_ALW ELSE 0 END)		/*3장기근속수당*/	LTERM_ALW_3,   ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.SPEC_ALW ELSE 0 END)		/*3별정수당*/		SPEC_ALW_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.DNGR_ALW ELSE 0 END)		/*3위험수당*/		DNGR_ALW_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.TRAF_SPRT_M ELSE 0 END)	/*3교통보조비*/	TRAF_SPRT_M_3, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.TRT_ALW ELSE 0 END)		/*3진료수당*/		TRT_ALW_3,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.PRTRT_ALW ELSE 0 END)		/*3지정진료수당*/	PRTRT_ALW_3,   ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.MEAL_SPRT_M ELSE 0 END)	/*3급식보조비*/	MEAL_SPRT_M_3, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.LVSPRT_ALW ELSE 0 END)	/*3가계보조수당*/	LVSPRT_ALW_3,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.FXMN_ALW ELSE 0 END)		/*3정액수당*/		FXMN_ALW_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.HOLI_ALW ELSE 0 END)		/*3휴일근무수당*/	HOLI_ALW_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.OT_ALW ELSE 0 END)		/*3시간외/연구보조*/OT_ALW_3,      ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.NGT_ALW ELSE 0 END)		/*3야근+통양/국고*/	NGT_ALW_3,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.BNS ELSE 0 END)			/*3상여금*/		BNS_3,         ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.NOREST_ALW ELSE 0 END)	/*3연월차수당*/	NOREST_ALW_3,  ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.SPC_BNS ELSE 0 END)		/*3특별상여금*/	SPC_BNS_3,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.PTRAIN_MN ELSE 0 END)		/*3체력단련비+성과급*/PTRAIN_MN_3, ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.ATT_ALW ELSE 0 END)		/*3정근수당*/		ATT_ALW_3,     ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.TVAC_BON ELSE 0 END)		/*3명절휴가비*/	TVAC_BON_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.FX_EDU_S ELSE 0 END)		/*3정액교육지원비*/	FX_EDU_S_3,    ');
                    Sql.Add('   		SUM(CASE B.GB WHEN 3 THEN B.TEXT_RSRCH ELSE 0 END)	/*3교재연구비*/	TEXT_RSRCH_3,   ');
                    Sql.Add('   		SUM(ACCU_RET_M1_YR )   ACCU_RET_M1_YR  ,   ');
                    Sql.Add('   		SUM(ACCU_RET_M1_MON)   ACCU_RET_M1_MON ,  ');
                    Sql.Add('   		SUM(ACCU_RET_M2_YR )   ACCU_RET_M2_YR  ,   ');
                    Sql.Add('   		SUM(ACCU_RET_M2_MON)   ACCU_RET_M2_MON ,  ');
                    Sql.Add('   		SUM(ACCU_RET_M3_YR )   ACCU_RET_M3_YR  ,   ');
                    Sql.Add('   		SUM(ACCU_RET_M3_MON)   ACCU_RET_M3_MON    ');

                    Sql.Add('   FROM                                         ');
                    Sql.Add('   	(/*퇴직내역*/                             ');
                    Sql.Add('   	  SELECT A.*, B.ADDR  ADDR  FROM          ');
                    Sql.Add('   	  (/*중간정산 내역*/                      ');
                    Sql.Add('   	    SELECT          ID,                   ');
                    Sql.Add('             MID_RET_DT	RET_DT,               ');
                    Sql.Add('                          ADJMT_DT,             ');
                    Sql.Add('                          MID_RET_DT,           ');
                    Sql.Add('                          JOBTYPE_CD,           ');
                    Sql.Add('   			          NM,                   ');
                    Sql.Add('                          SSN,                  ');
                    Sql.Add('                          JOBTYPE1_CD,          ');
                    Sql.Add('                          POSRK_CD,             ');
                    Sql.Add('                          COST_UNT_CD,          ');
                    Sql.Add('                          CU_DUTY_CD,           ');
                    Sql.Add('   			          PYSTEP,               ');
                    Sql.Add('                          IN_HOSPI_DT,          ');
                    Sql.Add('                          TELEPHONE,            ');
                    Sql.Add('                    ADDR	ADDR,                 ');
                    Sql.Add('                          RET_RSN,              ');
                    Sql.Add('   			          T_WK_DAYS,            ');
                    Sql.Add('   					RET_ALW,              ');
                    Sql.Add('   					RET_INCM_D,           ');
                    Sql.Add('   					RET_INCM_T,           ');
                    Sql.Add('   					AVR_TAXST,            ');
                    Sql.Add('   					EXP_WORKAT,           ');
                    Sql.Add('   					COMPUT_TAX,           ');
                    Sql.Add('   					TAXD,                 ');
                    Sql.Add('   					GATAX,                ');
                    Sql.Add('   					RES_TAX,              ');
                    Sql.Add('   					DB_MON_CNT,           ');
                    Sql.Add('   					PA_MON_CNT,           ');
                    Sql.Add('   					ACCU_MON,             ');
                    Sql.Add('   					ACCU_YR,              ');
                    Sql.Add('   					RETMN_APP,            ');
                    Sql.Add('   			  ''''	YEAR_YN,              ');
                    Sql.Add('   			  ''''	HRET_YN,              ');
                    Sql.Add('   			  0		HRET_ALW,             ');
                    Sql.Add('   					RINSU_MONY,           ');
                    Sql.Add('   					YMVAC,                ');
                    Sql.Add('   					AVR_SALARY,           ');
                    Sql.Add('   					RET_MONY,             ');
                    Sql.Add('   					B_OTH_PY,             ');
                    Sql.Add('   					HOLI_PY,              ');
                    Sql.Add('   					OT_PY,                ');
                    Sql.Add('   					NGT_PY,               ');
                    Sql.Add('   					NPEN_BON,             ');
                    Sql.Add('   					NPEN_PA,              ');
                    Sql.Add('   					MEAL_SPRT_RET,        ');
                    Sql.Add('   					TRAF_SPRT_RET,        ');
                    Sql.Add('   					NOREST_RET,           ');
                    Sql.Add('   					CAREINS_MN,           ');
                    Sql.Add('   					PY_RET,               ');
                    Sql.Add('   					TAX_RET,              ');
                    Sql.Add('   					CREDIT_ATTMONY,       ');
                    Sql.Add('   					EMP_INS,              ');
                    Sql.Add('   					NORMAL_SAL,           ');
                    Sql.Add('   					REAL_RET_MN,          ');
                    Sql.Add('   					RPT_ACCU_MON,         ');
                    Sql.Add('   					RPT_ACCU_YR,          ');
                    Sql.Add('   					RPT_MON_MONY,         ');
                    Sql.Add('   					RPT_MINUS_MONY,       ');
                    Sql.Add('   			  0		RPT_96_TERM,          ');
                    Sql.Add('   			  0		RPT_HRET_RMD_MON,     ');
                    Sql.Add('   					RPT_RET_ALW_APP,      ');
                    Sql.Add('   					RPT_BORA_RET_MONY,    ');
                    Sql.Add('   					RPT_BORA_RET_ALW,     ');
                    Sql.Add('   			  0		RPT_BORA_HRET_ALW,    ');
                    Sql.Add('   			  ''''		HALF_DATE,    ');
                    Sql.Add('   					0 ACCU_RET_M1_YR,   ');
                    Sql.Add('   					0 ACCU_RET_M1_MON,  ');
                    Sql.Add('   					0 ACCU_RET_M2_YR,   ');
                    Sql.Add('   					0 ACCU_RET_M2_MON,  ');
                    Sql.Add('   					0 ACCU_RET_M3_YR,   ');
                    Sql.Add('   					0 ACCU_RET_M3_MON,  ');
                    Sql.Add('   					EDIT_DT,              ');
                    Sql.Add('   					EDIT_ID               ');
                    Sql.Add('   		  FROM  GBRETMIT                     ');
                    Sql.Add('   		 WHERE ID    = ISNULL(' + '''' + Trim(ID) + ''', ID)');
                    Sql.Add('   		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' ');
                    Sql.Add('   		UNION                                               ');
                    Sql.Add('   		/*퇴직내역*/                                        ');
                    Sql.Add('   	    SELECT          ID,                   ');
                    Sql.Add('             MID_RET_DT	RET_DT,               ');
                    Sql.Add('                          ADJMT_DT,             ');
                    Sql.Add('                          MID_RET_DT,           ');
                    Sql.Add('                          JOBTYPE_CD,           ');
                    Sql.Add('   			          NM,                   ');
                    Sql.Add('                          SSN,                  ');
                    Sql.Add('                          JOBTYPE1_CD,          ');
                    Sql.Add('                          POSRK_CD,             ');
                    Sql.Add('                          COST_UNT_CD,          ');
                    Sql.Add('                          CU_DUTY_CD,           ');
                    Sql.Add('   			          PYSTEP,               ');
                    Sql.Add('                          IN_HOSPI_DT,          ');
                    Sql.Add('                          TELEPHONE,            ');
                    Sql.Add('                      	ADDR,                 ');
                    Sql.Add('                          RET_RSN,              ');
                    Sql.Add('   			          T_WK_DAYS,            ');
                    Sql.Add('   					RET_ALW,              ');
                    Sql.Add('   					RET_INCM_D,           ');
                    Sql.Add('   					RET_INCM_T,           ');
                    Sql.Add('   					AVR_TAXST,            ');
                    Sql.Add('   					EXP_WORKAT,           ');
                    Sql.Add('   					COMPUT_TAX,           ');
                    Sql.Add('   					TAXD,                 ');
                    Sql.Add('   					GATAX,                ');
                    Sql.Add('   					RES_TAX,              ');
                    Sql.Add('   					DB_MON_CNT,           ');
                    Sql.Add('   					PA_MON_CNT,           ');
                    Sql.Add('   					ACCU_MON,             ');
                    Sql.Add('   					ACCU_YR,              ');
                    Sql.Add('   					RETMN_APP,            ');
                    Sql.Add('   			  		YEAR_YN,              ');
                    Sql.Add('   			  		HRET_YN,              ');
                    Sql.Add('   			     	HRET_ALW,             ');
                    Sql.Add('   					RINSU_MONY,           ');
                    Sql.Add('   					YMVAC,                ');
                    Sql.Add('   					AVR_SALARY,           ');
                    Sql.Add('   					RET_MONY,             ');
                    Sql.Add('   					B_OTH_PY,             ');
                    Sql.Add('   					HOLI_PY,              ');
                    Sql.Add('   					OT_PY,                ');
                    Sql.Add('   					NGT_PY,               ');
                    Sql.Add('   					NPEN_BON,             ');
                    Sql.Add('   					NPEN_PA,              ');
                    Sql.Add('   					MEAL_SPRT_RET,        ');
                    Sql.Add('   					TRAF_SPRT_RET,        ');
                    Sql.Add('   					NOREST_RET,           ');
                    Sql.Add('   					CAREINS_MN,           ');
                    Sql.Add('   					PY_RET,               ');
                    Sql.Add('   					TAX_RET,              ');
                    Sql.Add('   					CREDIT_ATTMONY,       ');
                    Sql.Add('   					EMP_INS,              ');
                    Sql.Add('   					NORMAL_SAL,           ');
                    Sql.Add('   					REAL_RET_MN,          ');
                    Sql.Add('   					RPT_ACCU_MON,         ');
                    Sql.Add('   					RPT_ACCU_YR,          ');
                    Sql.Add('   					RPT_MON_MONY,         ');
                    Sql.Add('   					RPT_MINUS_MONY,       ');
                    Sql.Add('   			  		RPT_96_TERM,          ');
                    Sql.Add('   			  		RPT_HRET_RMD_MON,     ');
                    Sql.Add('   					RPT_RET_ALW_APP,      ');
                    Sql.Add('   					RPT_BORA_RET_MONY,    ');
                    Sql.Add('   					RPT_BORA_RET_ALW,     ');
                    Sql.Add('   			  		RPT_BORA_HRET_ALW,    ');
                    Sql.Add('   			    	HALF_DATE,    ');
                    Sql.Add('   					 ACCU_RET_M1_YR,   ');
                    Sql.Add('   					 ACCU_RET_M1_MON,  ');
                    Sql.Add('   					 ACCU_RET_M2_YR,   ');
                    Sql.Add('   					 ACCU_RET_M2_MON,  ');
                    Sql.Add('   					 ACCU_RET_M3_YR,   ');
                    Sql.Add('   					 ACCU_RET_M3_MON,  ');
                    Sql.Add('   					EDIT_DT,              ');
                    Sql.Add('   					EDIT_ID               ');
                    Sql.Add('   					FROM  GBRETIRT                          ');
                    Sql.Add('   		 WHERE ID   = ISNULL(' + '''' + Trim(ID) + ''', ID)');
                    Sql.Add('   		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') A,   ');
                    Sql.Add('   		(  /*연말정산 주소*/                                ');
                    Sql.Add('   		  SELECT  ID,                                       ');
                    Sql.Add('   			     RTRIM(RTRIM(ADDR2))||'' ''||              ');
                    Sql.Add('   			     RTRIM(RTRIM(ADDR))  ADDR                  ');
                    Sql.Add('   		  FROM GBYRADJT                                     ');
                    Sql.Add('   		  WHERE ID       = ISNULL(' + '''' + Trim(ID) + ''', ID)');
                    Sql.Add('   		    AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') B   ');
                    Sql.Add('   	 WHERE A.ID = B.ID) A,                                   ');
                    Sql.Add('   	( /*퇴직금세부내역*/                                     ');
                    Sql.Add('         SELECT                                                ');
                    Sql.Add('   		 CASE PY_YM WHEN B.MAX_YM THEN 1                ');
                    Sql.Add('   		            WHEN B.MIN_YM THEN 3                ');
                    Sql.Add('                         ELSE 2 END	GB, A.*               ');
                    Sql.Add('   	  FROM  GBRETDTT A,                                      ');
                    Sql.Add('   	   (  /*개인별 급여년월의 처음, 마지막 년월 구하기*/     ');
                    Sql.Add('   		SELECT       ID,                                    ');
                    Sql.Add('   			MAX(PY_YM)	MAX_YM,                         ');
                    Sql.Add('   			MIN(PY_YM)	MIN_YM                          ');
                    Sql.Add('   	         FROM GBRETDTT                                   ');
                    Sql.Add('   		WHERE ADJMT_DT LIKE  ' + '''' + Trim(ADJMT_DT) + '%'' ');
                    Sql.Add('   	     GROUP BY ID) B                                      ');
                    Sql.Add('   	WHERE A.ADJMT_DT LIKE  ' + '''' + Trim(ADJMT_DT) + '%''  ');
                    Sql.Add('   	  AND A.ID       = B.ID                                  ');
                    Sql.Add('   	  AND A.ID       = ISNULL(' + '''' + Trim(ID) + ''', A.ID)) B          ');
                    Sql.Add('    WHERE A.ADJMT_DT  *= B.ADJMT_DT                            ');
                    Sql.Add('      AND A.ID        *= B.ID                                   ');
                    Sql.Add('    GROUP BY A.ID, A.ADJMT_DT                                  ');
                    if Trim(Index_String) <> '' then
                    Sql.Add('   ORDER BY ' + Index_String);;
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;



{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBRETIRT6250                                |
#|      Description     : 퇴직내역테이블을 조회한다.                          |
#|                        퇴직금 지급 조서 레포트에서 필요                    |
#|      Relational Table: GBRETIRT, GBRETMIT                                  |
#+----------------------------------------------------------------------------+}
Procedure TGB6220S.CDDataSet_GB6250R_CDSet1_Open_Procedure(ADJMT_DT : String);
begin
     with GB6250R do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               {퇴직 내역}
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('  SELECT	   						 /*작업일자*/		ADJMT_DT,      ');
                    Sql.Add('  		SUM(A.RET_MONY)				/*퇴직금*/	RET_MONY,      ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.RET_MONY,0)) WHEN 1 THEN 1 ELSE 0 END)	RET_MONY_CNT,  ');
                    Sql.Add('  		SUM(A.RET_ALW)				/*퇴직수당*/		RET_ALW,       ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.RET_ALW,0)) WHEN 1 THEN 1 ELSE 0 END)		RET_ALW_CNT,   ');
                    Sql.Add('  		SUM(A.HRET_ALW)				/*명예퇴직수당*/HRET_ALW,     ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.HRET_ALW,0)) WHEN 1 THEN 1 ELSE 0 END)	HRET_ALW_CNT,  ');
                    Sql.Add('  		SUM(A.RET_MONY+A.HRET_ALW+A.RET_ALW)	/*퇴직급여액*/RET_TOT,   ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.RET_MONY,0) +                           ');
                    Sql.Add('  		                ISNULL(A.HRET_ALW,0) +                           ');
                    Sql.Add('  		                ISNULL(A.RET_ALW ,0)) WHEN 1 THEN 1 ELSE 0 END)	RET_TOT_CNT,   ');
                    Sql.Add('  		SUM(A.RET_INCM_D)			/*퇴직소득공제*/	RET_INCM_D,    ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.RET_INCM_D,0)) WHEN 1 THEN 1 ELSE 0 END)	RET_INCM_D_CNT,');
                    Sql.Add('  		SUM(A.RET_INCM_T)			/*퇴직소득과세표준*/RET_INCM_T,    ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.RET_INCM_T,0)) WHEN 1 THEN 1 ELSE 0 END)	RET_INCM_T_CNT,');
                    Sql.Add('  		SUM(A.AVR_TAXST)			/*연평균과세표준*/	AVR_TAXST,     ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.AVR_TAXST,0)) WHEN 1 THEN 1 ELSE 0 END)	AVR_TAXST_CNT, ');
                    Sql.Add('  		SUM(A.EXP_WORKAT)			/*연평균산출세액*/	EXP_WORKAT,    ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.EXP_WORKAT,0)) WHEN 1 THEN 1 ELSE 0 END)	EXP_WORKAT_CNT,');
                    Sql.Add('  		SUM(A.COMPUT_TAX)			/*산출세액*/		COMPUT_TAX,    ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.COMPUT_TAX,0)) WHEN 1 THEN 1 ELSE 0 END)	COMPUT_TAX_CNT,');
                    Sql.Add('  		SUM(A.TAXD)				/*세액공제*/		TAXD,          ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.TAXD,0)) WHEN 1 THEN 1 ELSE 0 END)		TAXD_CNT,      ');
                    Sql.Add('  		SUM(A.GATAX)				/*갑근세*/		GATAX,         ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.GATAX,0)) WHEN 1 THEN 1 ELSE 0 END)		GATAX_CNT,     ');
                    Sql.Add('  		SUM(A.RES_TAX)				/*주민세*/		RES_TAX,       ');
                    Sql.Add('  		SUM(CASE SIGN(ISNULL(A.RES_TAX,0)) WHEN 1 THEN 1 ELSE 0 END)		RES_TAX_CNT,   ');
                    Sql.Add('  		MAX(B.NM)							NM                       ');
                    Sql.Add('    FROM                      ');
                    Sql.Add('  	(/*퇴직내역*/           ');
                    Sql.Add('  	SELECT                  ');
                    Sql.Add('  		ADJMT_DT,          ');
                    Sql.Add('  		ID,                ');
                    Sql.Add('  		RET_MONY,          ');
                    Sql.Add('  		RET_ALW,           ');
                    Sql.Add('  		HRET_ALW,          ');
                    Sql.Add('  		RET_INCM_D,        ');
                    Sql.Add('  		RET_INCM_T,        ');
                    Sql.Add('  		AVR_TAXST,         ');
                    Sql.Add('  		EXP_WORKAT,        ');
                    Sql.Add('  		COMPUT_TAX,        ');
                    Sql.Add('  		TAXD,              ');
                    Sql.Add('  		GATAX,             ');
                    Sql.Add('  		RES_TAX            ');
                    Sql.Add('  	  FROM  GBRETIRT        ');
                    Sql.Add('  	 WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''  ');
                    Sql.Add('  	UNION                    ');
                    Sql.Add('  	/*중간정산내역*/         ');
                    Sql.Add('  	SELECT                   ');
                    Sql.Add('  		ADJMT_DT,           ');
                    Sql.Add('  		ID,                 ');
                    Sql.Add('  		RET_MONY,           ');
                    Sql.Add('  		RET_ALW,            ');
                    Sql.Add('  		0,                  ');
                    Sql.Add('  		RET_INCM_D,         ');
                    Sql.Add('  		RET_INCM_T,         ');
                    Sql.Add('  		AVR_TAXST,          ');
                    Sql.Add('  		EXP_WORKAT,         ');
                    Sql.Add('  		COMPUT_TAX,         ');
                    Sql.Add('  		TAXD,               ');
                    Sql.Add('  		GATAX,              ');
                    Sql.Add('  		RES_TAX             ');
                    Sql.Add('  	  FROM  GBRETMIT         ');
                    Sql.Add('  	 WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') A,    ');
                    Sql.Add('  	(/*개인번호가 제일 빠른사람의 성명*/               ');
                    Sql.Add('  	SELECT  NM  from                                   ');
                    Sql.Add('  	  	(SELECT ID, NM FROM  GBRETIRT                 ');
                    Sql.Add('  		 WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''   ');
                    Sql.Add('  		UNION                                         ');
                    Sql.Add('  		SELECT ID, NM FROM  GBRETMIT                     ');
                    Sql.Add('  		 WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') A,  ');
                    Sql.Add('  	  	(/*개인번호가 제일 빠른사람*/                    ');
                    Sql.Add('  	  	 SELECT MIN(ID)		ID                      ');
                    Sql.Add('  		  FROM                                           ');
                    Sql.Add('  			( SELECT MIN(ID)		ID                 ');
                    Sql.Add('  			   FROM  GBRETIRT                           ');
                    Sql.Add('  			  WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''');
                    Sql.Add('  			  UNION                                     ');
                    Sql.Add('  			  SELECT MIN(ID)		ID                 ');
                    Sql.Add('  			   FROM  GBRETMIT                           ');
                    Sql.Add('  			 WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') F ) B ');
                    Sql.Add('  	 WHERE A.ID = B.ID) B             ');
                    Sql.Add('   GROUP BY A.ADJMT_DT                  ');
                    if Trim(Index_String) <> '' then
                    Sql.Add('  ORDER BY ' + Index_String);
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;



{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBRETIRT6260                                |
#|      Description     : 퇴직내역테이블을 조회한다.                          |
#|                        퇴직보험 퇴직보험금 청구서 레포트에서 필요          |
#|      Relational Table: GBRETIRT, GBRETMIT, GBYRADJT, GBRETNPT, GBSALBCT    |
#+----------------------------------------------------------------------------+}
Procedure TGB6220S.CDDataSet_GB6260R_CDSet1_Open_Procedure(ADJMT_DT : String);
begin
     with GB6260R do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               {퇴직 내역}
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('  SELECT   A.ADJMT_DT/*작업일자*/			ADJMT_DT,  ');
                    Sql.Add('  		B.RET_PNO	/*퇴직연금(가입자)번호*/	RET_PNO,   ');
                    Sql.Add('  		A.ID		/*개인번호*/			ID,        ');
                    Sql.Add('  		A.NM		/*성명*/			     NM,        ');
                    Sql.Add('  		A.SSN	/*주민등록번호*/		SSN,       ');
                    Sql.Add('  		A.JOBTYPE_CD	/*직종*/			JOBTYPE_CD,');
                    Sql.Add('  		A.RET_DT	/*퇴직(정산)일자*/		RET_DT,    ');
                    Sql.Add('  		A.RET_TOT	/*퇴직금총액*/			RET_TOT,   ');
                    Sql.Add('  		A.NPEN	/*국민연금전환금*/		NPEN,      ');
                    Sql.Add('  		A.GATAX	/*소득세*/			GATAX,     ');
                    Sql.Add('  		B.C_MONY	/*추계액*/			C_MONY,    ');
                    Sql.Add('  		B.RET_PMONY	/*퇴직연금*/		RET_PMONY, ');
                    Sql.Add('  		C.PY_BNK_CD1	/*은행코드*/		PY_BNK_CD1,');
                    Sql.Add('  		C.PY_BOOK_1	/*계좌번호*/		PY_BOOK_1, ');
                    Sql.Add('  		A.ADDR		/*주소*/			ADDR       ');
                    Sql.Add('    FROM                                                 ');
                    Sql.Add('  	( /*퇴직내역*/                                     ');
                    Sql.Add('  	 SELECT A.*, B.ADDR	ADDR  FROM                     ');
                    Sql.Add('  		( /*퇴직내역 Table*/                          ');
                    Sql.Add('  		 SELECT                  ADJMT_DT,            ');
                    Sql.Add('  				               RET_DT,              ');
                    Sql.Add('  				               ID,                  ');
                    Sql.Add('  				               NM,                  ');
                    Sql.Add('  				               SSN,                 ');
                    Sql.Add('  				               JOBTYPE_CD,          ');
                    Sql.Add('  			(RET_ALW + HRET_ALW + RET_MONY)	RET_TOT,  ');
                    Sql.Add('  			(NPEN_BON + NPEN_PA)                     ');
                    Sql.Add('                                     NPEN,              ');
                    Sql.Add('  				               GATAX,              ');
                    Sql.Add('  				               RINSU_MONY          ');
                    Sql.Add('  		  FROM GBRETIRT                              ');
                    Sql.Add('  		 WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''  ');
                    Sql.Add('  		 UNION                                       ');
                    Sql.Add('  		 /*중간정산내역 Table*/                      ');
                    Sql.Add('  		 SELECT                                      ');
                    Sql.Add('  							ADJMT_DT,           ');
                    Sql.Add('  			MID_RET_DT		RET_DT,             ');
                    Sql.Add('  							ID,                 ');
                    Sql.Add('  							NM,                 ');
                    Sql.Add('  							SSN,                ');
                    Sql.Add('  							JOBTYPE_CD,         ');
                    Sql.Add('  			(RET_ALW + RET_MONY)	RET_TOT,       ');
                    Sql.Add('  			(NPEN_BON + NPEN_PA)	NPEN,          ');
                    Sql.Add('  							GATAX,              ');
                    Sql.Add('  							RINSU_MONY          ');
                    Sql.Add('  		  FROM GBRETMIT                              ');
                    Sql.Add('  		 WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''') A,      ');
                    Sql.Add('  		(/*연말정산 주소*/                           ');
                    Sql.Add('  		SELECT   ID, RTRIM(RTRIM(ADDR2))||'' ''|| ');
                    Sql.Add('  			RTRIM(RTRIM(ADDR))		ADDR   ');
                    Sql.Add('  		  FROM GBYRADJT                            ');
                    Sql.Add('  		 WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''') B     ');
                    Sql.Add('  	 WHERE A.ID = B.ID) A, GBRETNPT B, GBSALBCT C   ');
                    Sql.Add('   WHERE A.ID = B.ID                                  ');
                    Sql.Add('     AND A.ID = C.ID                                  ');
                    if Trim(Index_String) <> '' then
                      Sql.Add('  ORDER BY ' + Index_String)
                    else
                      Sql.Add('   ORDER BY A.NM                                      ');
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


procedure TGB6220S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
