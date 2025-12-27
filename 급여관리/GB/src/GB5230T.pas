unit GB5230T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Mask, Buttons, Spin;

type
  TGB5230S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    rg_Jobtype1: TRadioGroup;
    gbx_1310B: TGroupBox;
    Label4: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label1: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_PosrkCd: TCheckBox;
    cbx_New_Pystep: TCheckBox;
    pn_Seq4: TPanel;
    Label6: TLabel;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Cancel: TBitBtn;
    dtp_Adj_Dt: TDateTimePicker;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Index_String : String;
  public
    { Public declarations }
  end;

var
  GB5230S: TGB5230S;

implementation

uses GB5230B, mUtils, GBDMT, GASPLHT;

{$R *.DFM}

procedure TGB5230S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Adj_Dt.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5230S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5230S := nil;
  Action := caFree;
end;

procedure TGB5230S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5230S.Close;
end;

procedure TGB5230S.cbx_Jobtype_CdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
     SeqCaption := (Sender as TCheckBox).Caption;
     SeqName    := (Sender as TCheckBox).Hint;
     arr_Pn[1,1]:=pn_Seq1.Caption;
     arr_Pn[1,2]:=pn_Seq1.Hint;
     arr_Pn[2,1]:=pn_Seq2.Caption;
     arr_Pn[2,2]:=pn_Seq2.Hint;
     arr_Pn[3,1]:=pn_Seq3.Caption;
     arr_Pn[3,2]:=pn_Seq3.Hint;
     arr_Pn[4,1]:=pn_Seq4.Caption;
     arr_Pn[4,2]:=pn_Seq4.Hint;

     if ( (Sender as TCheckBox).Checked ) then
     begin
       {선택된 출력순서를 배열에 저장}
       for i:=1 to 4 do
          if arr_Pn[i,1]='' then
          begin
               arr_Pn[i,1]:=SeqCaption;
               arr_Pn[i,2]:=SeqName;

               break;
          end;

          if i=5 then
               (Sender as TCheckBox).Checked := False;
     end
     else
     begin
          {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
          for i:=1 to 4 do
               if arr_Pn[i,1]=SeqCaption then
               begin
                    for j:=i to 3 do
                    begin
                         arr_Pn[j,1]:=arr_Pn[j+1,1];
                         arr_Pn[j,2]:=arr_Pn[j+1,2];
                    end;

                    arr_Pn[4,1]:='';
                    arr_Pn[4,2]:='';

                    break;
               end;
     end;


    Index_String := '';
    for i :=1 to 4 do
    begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
    end;
     pn_Seq1.Caption := arr_Pn[1,1];
     pn_Seq1.Hint    := arr_Pn[1,2];
     pn_Seq2.Caption := arr_Pn[2,1];
     pn_Seq2.Hint    := arr_Pn[2,2];
     pn_Seq3.Caption := arr_Pn[3,1];
     pn_Seq3.Hint    := arr_Pn[3,2];
     pn_Seq4.Caption := arr_Pn[4,1];
     pn_Seq4.Hint    := arr_Pn[4,2];
end;

procedure TGB5230S.bbt_PreviewClick(Sender: TObject);
var
  sDate:string;
  s_job_kind, sOrder : String;
begin
     s_job_kind := JobType1Check(rg_Jobtype1.ItemIndex );
     sDate := DateToStr2( dtp_Adj_Dt.Date );
     GB5230R := TGB5230R.Create(Application);
     GB5230R.QuickRep1.PreviewInitialState := wsMaximized;

     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with GB5230R do
          begin
               CDSet1.Active := False;
               CDSet1.Sql.Clear;
               CDset1.Sql.Add('select                                                      ');
               CDset1.Sql.Add('        ID,                                                 ');         //* Y */ /*개인번호*/            
               CDset1.Sql.Add('        ADJMT_DT,                                           ');         //* Y */ /*정산일자*/
               CDset1.Sql.Add('        PRWRK_SEQ,                                          ');         //* Y */ /*전근무지순번*/        
               CDset1.Sql.Add('        PRWRK_CD,                                           ');         //*전근무지코드*/                
               CDset1.Sql.Add('        BUISNO,                                             ');         //*사업자등록번호*/              
               CDset1.Sql.Add('        CO_NM,                                              ');         //*사업자명*/                    
               CDset1.Sql.Add('        JOBTYPE_CD,                                         ');         //*직종코드*/                    
               CDset1.Sql.Add('        NM,                                                 ');         //*성명*/                        
               CDset1.Sql.Add('        SSN,                                                ');         //*주민등록번호*/                
               CDset1.Sql.Add('        JOBTYPE1_CD,                                        ');         //*직종구분*/                    
               CDset1.Sql.Add('        POSRK_CD,                                           ');         //*직급코드*/                    
               CDset1.Sql.Add('        NEW_PYSTEP,                                         ');         //*최신호봉*/                    
               CDset1.Sql.Add('        OLD_PYSTEP,                                         ');         //*구호봉*/                      
               CDset1.Sql.Add('        CU_DUTY_CD,                                         ');         //*현재직책코드*/                
               CDset1.Sql.Add('        COST_UNT_CD,                                        ');         //*책임회계단위코드*/            
               CDset1.Sql.Add('        IN_HOSPI_DT,                                        ');         //*입사일자*/                    
               CDset1.Sql.Add('        PY_SUM,                                             ');         //*급여총액*/                    
               CDset1.Sql.Add('        BNS_SUM,                                            ');         //*상여총액*/                    
               CDset1.Sql.Add('        INSMONY,                                            ');         //*보험료*/                      
               CDset1.Sql.Add('        CARE_MONY,                                          ');         //*의료비*/                      
               CDset1.Sql.Add('        EDU_MONY,                                           ');         //*교육비*/
               CDset1.Sql.Add('        NEEDMNY1,                                           ');         //*필요경비１*/                  
               CDset1.Sql.Add('        NEEDMNY2,                                           ');         //*필요경비２*/                  
               CDset1.Sql.Add('        WKINCM,                                             ');         //*근로소득*/                    
               CDset1.Sql.Add('        FND_OUTGO,                                          ');         //*기금출연*/                    
               CDset1.Sql.Add('        HOUSE_FND,                                          ');         //*주택자금*/                    
               CDset1.Sql.Add('        SSVING,                                             ');         //*증권저축*/                    
               CDset1.Sql.Add('        PENS_SVG,                                           ');         //*연금저축*/
               CDset1.Sql.Add('        TAX_D_1,                                            ');         //*세액공제1*/
               CDset1.Sql.Add('        TAX_D_2,                                            ');         //*세액공제２*/
               CDset1.Sql.Add('        INCOM_TAX,                                          ');         //*소득세*/
               CDset1.Sql.Add('        RESID_TAX,                                          ');         //*주민세*/
               CDset1.Sql.Add('        SPARE_1,                                            ');         //*여분1*/
               CDset1.Sql.Add('        SPARE_2,                                            ');         //*여분2*/
               CDset1.Sql.Add('        SPARE_3,                                            ');         //*여분3*/
               CDset1.Sql.Add('        SPARE_4,                                            ');         //*여분4*/
               CDset1.Sql.Add('        EDIT_DT,                                            ');         //*수정일*/
               CDset1.Sql.Add('        EDIT_ID                                             ');
               CDset1.Sql.Add(' from GBBFWKPT                                              ');
               CDset1.Sql.Add('where JOBTYPE1_CD = isnull(ltrim(rtrim('''+s_job_kind+''')), JOBTYPE1_CD )  ');
               CDset1.Sql.Add('  and ADJMT_DT = '''+sDate+'''                                         ');

               {출력순서를 지정함}
               sOrder := '';
               if pn_Seq1.Hint <> '' then
                    sOrder := pn_Seq1.Hint;

               if pn_Seq2.Hint <> '' then
               begin
                    if sOrder <> '' then
                         sOrder := sOrder+','+pn_Seq2.Hint
                    else
                         sOrder := pn_Seq2.Hint;
               end;

               if pn_Seq3.Hint <> '' then
               begin
                    if sOrder <> '' then
                         sOrder := sOrder+','+pn_Seq3.Hint
                    else
                         sOrder := pn_Seq3.Hint;
               end;

               if pn_Seq4.Hint <> '' then
               begin
                    if sOrder <> '' then
                         sOrder := sOrder+','+pn_Seq4.Hint
                    else
                         sOrder := pn_Seq4.Hint;
               end;

               if sOrder <> '' then
                    CDset1.Sql.Add('order by '+sOrder);

               CDSet1.Active := True;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

     if GB5230R.CDSet1.RecordCount < 1 then
     begin
          ShowMessage('자료가 없습니다.');
          GB5230R.Close;
          GB5230R.Free;
          Exit;
     end;

     {system-date를 가져와서 레포트에 찍는 루틴}
     GBDMS.CDSet_Sysdate.Active := True;
     GB5230R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     GB5230R.qrlb_YYYY.Caption := copy( DateToStr2(dtp_Adj_Dt.Date),1,4);
     GBDMS.CDSet_Sysdate.Active := False;

     {출력순서를 레포트에 보여주는 부분}
     GB5230R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                    + pn_Seq2.Caption+'  '
                                    + pn_Seq3.Caption+'  '
                                    + pn_Seq4.Caption;

     if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
          GB5230R.QuickRep1.Preview
     else
          GB5230R.QuickRep1.Print;

     GB5230R.Close;
end;

procedure TGB5230S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;  {대분직종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_PosrkCd.Checked     := False;  {직    급 Clear}
  cbx_PosrkCd.State       := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
(*  cbx_Cost_Unt_Cd.Checked := False;  {회계단위 Clear}
  cbx_Cost_Unt_Cd.State   := cbUnchecked;*)
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

end.
