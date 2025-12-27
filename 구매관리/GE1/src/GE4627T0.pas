//--------------------------------------------------------------------------------//
//  Form Id     : GE4627S0
//  Description : 재고 출력관리 물품재고조정명세출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//--------------------------------------------------------------------------------//
unit GE4627T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ShellAPI;

type
  TGE4627S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label11: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    BitBtn9: TBitBtn;
    Label2: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4627S0: TGE4627S0;

implementation

uses GE4627B0, DBT1, GEWait, GeFunc;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4627S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4627S0 := nil;
end;

procedure TGE4627S0.BitBtn1Click(Sender: TObject);
begin
  close;
end;

procedure TGE4627S0.Bbt_PreviewClick(Sender: TObject);
var sXLS :String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4627R0 := TGE4627R0.Create(Application);
  with GE4627R0 do
  begin
    CDSet_Adj.Active := False;
    CDSet_Adj.SQL.Clear;
    CDSet_Adj.SQL.Text :=  ' select distinct                                        '
                        +  '        A.TOUT_CLS               A_TOUT_CLS           , '
                        +  '        A.DEPT_CD                A_DEPT_CD            , '
                        +  '        A.YR                     A_YR                 , '
                        +  '        A.SEQ                    A_SEQ                , '
                        +  '        B.TOUT_DTE               B_TOUT_DTE           , '
                        +  '        A.ASSET_CLS              A_ASSET_CLS          , '
                        +  '        A.MTR_CD                 A_MTR_CD             , '
                        +  '        A.MTR_SUBCD              A_MTR_SUBCD          , '
                        +  '        C.MGT_DEPT               C_MGT_DEPT           , '
                        +  '        C.MTR_NM_KOR             C_MTR_NM_KOR         , '
                        +  '        C.SZ                     C_SZ                 , '
                        +  '        C.UNT                    C_UNT                , '
                        +  '        isnull(D.AVE_PRC, 0)     D_AVE_PRC            , '
                        +  '        isnull(A.QTY, 0)         A_QTY                , '
                        +  '        E.B_M_STCK_QTY           E_B_M_STCK_QTY       , '
                        +  '        E.PUTIN_SUM_QTY          E_PUTIN_SUM_QTY      , '
                        +  '        E.TOUT_SUM_QTY           E_TOUT_SUM_QTY       , '
                        +  '        E.BACK_PUTIN_SUM_QTY     E_BACK_PUTIN_SUM_QTY , '
                        +  '        E.BACK_POUT_SUM_QTY      E_BACK_POUT_SUM_QTY  , '
                        +  '        E.ADJ_SUM_QTY            E_ADJ_SUM_QTY          '
                        +  '   from                                                 '
                        +  '        GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GEMTSTDT E, GEMAVPRT D  '
                        +  '  Where A.TOUT_CLS     = B.TOUT_CLS                     '
                        +  '   And  A.DEPT_CD      = B.DEPT_CD                      '
                        +  '   And  A.YR           = B.YR                           '
                        +  '   And  A.SEQ          = B.SEQ                          '
                        +  '   And  C.ASSET_CLS    = A.ASSET_CLS                    '
                        +  '   And  C.MTR_CD       = A.MTR_CD                       '
                        +  '   And  C.MTR_SUBCD    = A.MTR_SUBCD                    '
                        +  '   And  C.BUY_REQ_YN   = ''Y''                          '
                        +  '   And  E.ASSET_CLS    = A.ASSET_CLS                    '
                        +  '   And  E.MTR_CD       = A.MTR_CD                       '
                        +  '   And  E.MTR_SUBCD    = A.MTR_SUBCD                    '
                        +  '   And  D.ASSET_CLS    = A.ASSET_CLS                    '
                        +  '   And  D.MTR_CD       = A.MTR_CD                       '
                        +  '   And  D.MTR_SUBCD    = A.MTR_SUBCD                    '
                        +  '   And  D.OCC_DTE      = B.TOUT_DTE                     '
                        +  '   And  A.TOUT_CLS     = ''D''                          '
                        +  '   And  B.DEPT_CD      = :I_MGT_DEPT                    '
                        +  '   And  B.TOUT_DTE between :TOUT_DTE_F and :TOUT_DTE_T  ';


    CDSet_Adj.Parameters.ParamByName('I_MGT_DEPT').value := combx_MgtDept.Text;
    CDSet_Adj.Parameters.ParamByName('TOUT_DTE_F').value := FormatDateTime('YYYY-MM-DD', GE4627S0.DTP_F.Date);
    CDSet_Adj.Parameters.ParamByName('TOUT_DTE_T').value := FormatDateTime('YYYY-MM-DD', GE4627S0.DTP_T.Date);

    CDSet_Adj.Active := True;
    HideWait;
    if CDSet_Adj.RecordCount < 1 then
    begin
       Showmessage('조회자료가 없습니다');
       GE4627R0.Close;
       Exit;
    end;
  end;


  if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
       AddTitle(GE4627R0.CDSet_Adj);

       sXLS := '물품재고 조정명세 출력';

       PutData(GE4627R0.CDSet_Adj, sXLS);
       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end
    else if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4627R0.QuickRep1.PreviewModal
  else
     GE4627R0.QuickRep1.Print;

   GE4627R0.Close;

end;

procedure TGE4627S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4627S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_onlymgtdept do
    begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;
end;

procedure TGE4627S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

  with DM1 do
    begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
      CDSet_Eqal.Active := True;
      stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    end;
end;

procedure TGE4627S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

end.
