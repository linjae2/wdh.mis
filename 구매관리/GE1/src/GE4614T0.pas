{==============================================================================
   화일이름 : GE4614T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 출력관리 장기적체 및 저율품 명세 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 장기적체  기준일 - 최종입(출)고일 = 1년 이상
          저율품    기준일 - 최종 출고일 = 3개월
 ==============================================================================}
unit GE4614T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ShellAPI;

type
  TGE4614S0 = class(TForm)
    Panel1: TPanel;
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    DTP1: TDateTimePicker;
    rg2: TRadioGroup;
    Label1: TLabel;
    bbtPrint: TBitBtn;
    bbtPreview: TBitBtn;
    BitBtn9: TBitBtn;
    Combx_MgtDept: TComboBox;
    St_Mgt_nm: TStaticText;
    gbx1: TGroupBox;
    Label2: TLabel;
    ed1: TEdit;
    Label5: TLabel;
    ed2: TEdit;
    rg1: TRadioGroup;
    Label3: TLabel;
    RG_koeg: TRadioGroup;
    Label4: TLabel;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbtPreviewClick(Sender: TObject);
    procedure Combx_MgtDeptChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rg1Click(Sender: TObject);
  private
    { Private declarations }
  public
   St_Dept_cd : String;
    { Public declarations }
  end;

var
  GE4614S0: TGE4614S0;

implementation

uses GE4614B0, DBT3, DBT1, GEFunc, GEgValue, DBT2, GEWait;

{$R *.DFM}

procedure TGE4614S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE4614S0 := nil;
end;

procedure TGE4614S0.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4614S0 := nil;
end;

procedure TGE4614S0.bbtPreviewClick(Sender: TObject);
var
  sAnd, sXLS : String;
begin
   if Trim(Combx_MgtDept.Text) = '' then
   begin
     MessageDlg('관리부서를 입력하십시요.!!', mtWarning, [mbOK],0);
     Combx_MgtDept.SetFocus;
     Exit;
   end;

  GE4614R0 := TGE4614R0.Create(Application);
  ShowWait(1);
  Application.ProcessMessages;

  with GE4614R0, CDSet_4614 do begin
    Filter   := '';
    sAnd     := '';
    Filtered := False;

    Active := False;
    with SQL do begin
    	Clear;
      ADD('select                                                ');
      ADD('     A.ASSET_CLS           A_ASSET_CLS,               ');
      ADD('     A.MTR_CD              A_MTR_CD,                  ');
      ADD('     A.MTR_SUBCD           A_MTR_SUBCD,               ');
      ADD('     A.MTR_NM_KOR          A_MTR_NM_KOR,              ');
      ADD('     A.MTR_NM_ENG2          A_MTR_NM_ENG2,            ');
      ADD('     A.SZ                  A_SZ,                      ');
      ADD('     A.UNT                 A_UNT,                     ');
      ADD('     A.ACCT_CD             A_ACCT_CD,                 ');
      ADD('     A.REQ_PERS_NO         A_REQ_PERS_NO,             ');
      ADD('     C.LST_PUTIN_DTE       C_LST_PUTIN_DTE,           ');
      ADD('     C.LST_TOUT_DTE        C_LST_TOUT_DTE,            ');
      ADD('     isnull(B.T_STCK, 0)      QTY,                    ');
      ADD('     isnull(B.T_STCK_MONY, 0) MONY,                   ');
      ADD('     isnull(B.AVE_PRC, 0)     PRC,                    ');
      ADD('  	  convert(float, 0.0)      DAY,                    ');
      ADD('     '' ''                    GUBUN                    ');
      ADD(' from GEMTCDIT A, GEMAVPRT B, GEMDPSRT C               ');
      ADD(' Where A.ASSET_CLS  = B.ASSET_CLS                      ');
      ADD('   And A.MTR_CD     = B.MTR_CD                         ');
      ADD('   And A.MTR_SUBCD  = B.MTR_SUBCD                      ');
      ADD('   And A.ASSET_CLS  = C.ASSET_CLS                      ');
      ADD('   And A.MTR_CD     = C.MTR_CD                         ');
      ADD('   And A.MTR_SUBCD  = C.MTR_SUBCD                      ');
      ADD('   and A.BUY_REQ_YN = ''Y''                            ');
      ADD('   and A.MGT_DEPT   = '''+Combx_MgtDept.Text+'''       ');
      ADD('   and B.OCC_DTE    = (Select Max(OCC_DTE)             ');	
      ADD('                      from GEMAVPRT                   ');
      ADD('                      Where OCC_DTE   <= '''+FormatDateTime('yyyy-mm-dd',DTP1.Date)+'''   ');
      ADD('                        And ASSET_CLS =  A.ASSET_CLS  ');
      ADD('                        And MTR_CD    =  A.MTR_CD     ');
      ADD('                        And MTR_SUBCD =  A.MTR_SUBCD) ');
      case RG_koeg.ItemIndex of
        0: ADD(' order by A_ACCT_CD, A_MTR_NM_KOR, A_MTR_CD      ');
        1: ADD(' order by A_ACCT_CD, A_MTR_NM_ENG2, A_MTR_CD     ');
      end;
    end;
    Active := True;

    First;
//    showmessage(CDSet_4614.FieldByName('C_LST_TOUT_DTE').AsString);
    while not EOF do begin
      Edit;
      if Trim(CDSet_4614.FieldByName('C_LST_TOUT_DTE').AsString) <> '' then begin
        FieldByName('DAY').AsFloat
          := trunc(DTP1.Date - StrToDate(CDSet_4614.FieldByName('C_LST_TOUT_DTE').AsString));

        if FieldByName('DAY').AsFloat > 365
        then FieldByName('GUBUN').AsString := '장기'
        else if (FieldByName('DAY').AsFloat > 183)
             and (FieldByName('DAY').AsFloat <= 365)
        then FieldByName('GUBUN').AsString := '저율';
      end;
      Next;
    end;

    if (rg1.ItemIndex = 1) then begin// 계정과목
      Filter := 'A_ACCT_CD >= ' + ed1.Text + ' And A_ACCT_CD <= ' + ed2.Text;
      sAnd   := ' and ';
    end;

    if Combx_MgtDept.Text = gsPHM then begin  //약무정보계일때
       case rg2.ItemIndex of
            0 : Filter := Filter + sAnd + 'DAY > 365' + ' and QTY > 0'; // 장기적체
            1 : Filter := Filter + sAnd + 'DAY > 183' + ' and DAY <= 365' + ' and QTY > 0';// 저율
            2 : Filter := Filter + sAnd + 'QTY > 0'; // 전체
       end;
    end
    else begin
       case rg2.ItemIndex of
            0 : Filter := Filter + sAnd + 'DAY > 365'; // 장기적체
            1 : Filter := Filter + sAnd + 'DAY > 183'+ ' and DAY <= 365';// 저율
       end;
    end;

    Filtered := True;

    case RG_koeg.ItemIndex of
      0: begin
        QRDBT4.DataField := 'A_MTR_NM_KOR';
//        CDSet_4614.IndexFieldNames
//          := 'A_ACCT_CD;A_MTR_NM_KOR;A_MTR_CD';
      end;
      1: begin
        QRDBT4.DataField := 'A_MTR_NM_ENG2';
//        CDSet_4614.IndexFieldNames
//          := 'A_ACCT_CD;A_MTR_NM_ENG2;A_MTR_CD';
      end;
    end;

    if RecordCount < 1 then begin
      MessageDlg('출력할 자료가 없습니다.!!', mtInformation, [mbOK],0);
      HideWait;
      exit;
    end;
    HideWait;

    QRLb9.Caption  := St_Mgt_nm.Caption;     // 부서
    QRLb10.Caption := DateToStr(DTP1.Date);  // 기준일

    if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
       AddTitle(GE4614R0.CDSet_4614);

       sXLS := '장기적체 및 저율품 명세 출력';

       PutData(GE4614R0.CDSet_4614, sXLS);
       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end
    else if (TBitBtn(Sender).Name = 'bbtPreview') then QuickRep1.PreviewModal //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
                                             else QuickRep1.Print;
  end;

  GE4614R0.Free;
end;

procedure TGE4614S0.Combx_MgtDeptChange(Sender: TObject);
begin
  DM2.CDSet3.Active := False;
  with DM2.CDSet3.Parameters do begin
    ParamByName('DEPTCD').value    := Combx_MgtDept.Text;
  end; { with end }
  DM2.CDSet3.Active := True;

  // 발신부서 명을 가져온다.
  St_Mgt_nm.Caption := DM2.CDSet3.FieldByName('DEPT_NM').AsString;

  if Combx_MgtDept.Text = gsPHM then RG_koeg.ItemIndex := 1

end;

procedure TGE4614S0.FormCreate(Sender: TObject);
begin
  DTP1.Date          := Date;

  DM2.CDSet03.Active := False;
  DM2.CDSet03.Active := True;

  with DM1.CDSet_onlymgtdept do begin
    if not(Active) then Open;
    First;
    while not EOF do begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;
//  Combx_MgtDept.Text := St_Dept_cd;
//  Combx_MgtDeptChange(Sender);

  combx_MgtDept.Text := s_DeptCD;
  Combx_MgtDeptChange(Sender);
end;

procedure TGE4614S0.rg1Click(Sender: TObject);
begin
  gbx1.Visible := (rg1.ItemIndex = 1);
end;

end.
