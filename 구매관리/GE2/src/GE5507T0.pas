{==============================================================================
   화일이름 : GE5507T0.PAS
   작 성 일 : 
   작 성 자 :
   화일설명 : 구매/재고 사용부서 재고 출력관리 사용부서 장기적체 및 저율품 명세
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE5507T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db, Dialogs,
      StdCtrls, ComCtrls, Buttons, ExtCtrls, ShellAPI;

type
  TGE5507S0 = class(TForm)
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    Label3: TLabel;
    Label2: TLabel;
    Bevel1: TBevel;
    dtpFrom: TDateTimePicker;
    edtDept: TEdit;
    stxDeptNM: TStaticText;
    rg_kind: TRadioGroup;
    dtpTo: TDateTimePicker;
    Label1: TLabel;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_CloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
  private
      sAdd, sData : String;
      TempStringLst : Tstringlist;
  
//      procedure AddTitle(DataSet : TClientDataSet);
//      procedure PutData(DataSet : TClientDataSet; ATitle : String);

    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5507S0: TGE5507S0;

implementation

uses
  DBT1, GE5507B0, GEFunc, GEWait, GEgValue;

{$R *.DFM}
{
procedure TGE5507S0.AddTitle(DataSet : TClientDataSet);
var
  i : Integer;
begin
  TempStringLst := TStringList.Create;
  with DataSet do
  begin
    sAdd := '';
    for i := 0 to (FieldCount -1) do
    begin
      sAdd := sAdd + (Fields[i].DisplayLabel) + #9 ;
    end;
    TempStringLst.Add(sAdd);
  end;
end;

procedure TGE5507S0.PutData(DataSet : TClientDataSet; ATitle : String);
var
  i, j : Integer;
begin
  with DataSet do
  begin
    First;
    DisableControls;
    for j := 0 to (RecordCount-1) do
    begin
      sData := '';
      for i := 0 to (FieldCount -1) do
      begin
        sData := sData + (Fields[i].AsString) + #9 ;
      end;
      TempStringLst.Add(SData);
      Next;
    end;
    EnableControls;
    TempStringLst.SaveToFile(ATitle);
    MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK],0);
  end;
end;

}
procedure TGE5507S0.FormCreate(Sender: TObject);
begin
   edtDept.Text := s_DeptCD;
   stxDeptNM.Caption := s_DeptNM;
   dtpFrom.Date := Date;
   dtpTo.Date   := Date;
end;

procedure TGE5507S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE5507S0 := nil;
end;

procedure TGE5507S0.bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5507S0.bbt_PreviewClick(Sender: TObject);
var
   bIsData : Boolean;
   sXLS    : String;
   lsDTE_F , lsDTE_T, lsUSE_DEPT_CD, lsMANA_DEPT_CD : String;
begin
   if (stxDeptNM.Caption = '') then begin
      MessageBox(Self.Handle, '부서를 정확히 입력하세요.', '출력', mb_IconInformation);
      Exit;
   end;

   ShowWait(7);
   Application.ProcessMessages;

   GE5507R0 := TGE5507R0.Create(Application);
   with GE5507R0, CDSet1 do
   begin
      QRLabel17.Caption := '부    서 : ' + stxDeptNM.Caption;
      QRLabel4.Caption  := '사용기간 : ' + DateToStr(dtpFrom.Date) +
                           ' ~ ' + DateToStr(dtpTo.Date);
      CDSet1.Active := False;
//      CDSet1.Filtered := False;
//      CDSet1.Filter := '';

      lsDTE_F   := FormatDateTime('YYYY-MM-DD',dtpFrom.Date);
      lsDTE_T   := FormatDateTime('YYYY-MM-DD',dtpTo.Date);
      lsUSE_DEPT_CD := edtDept.Text;
      lsMANA_DEPT_CD := gsPHM;
      //ge2_d_01.sql GEU_SEL_GEUSDSTT_02:
      SQL.Clear;
      SQL.Text := ' SELECT  D.MTR_CD          A_MTR_CD       ,                                                                   '
                + '         E.B_M_STCK_QTY    A_CURR_STCK_QTY,                                                                   '
                + '         D.LAST_OUT_DTE    A_FST_TOUT_DTE ,                                                                   '
                + '         D.LAST_PUTIN_DTE  LAST_PUTIN_DTE ,                                                                   '
                + '         D.LAST_OUT_QTY    A_DMD_1        ,                                                                   '
                + '         B.MTR_NM_KOR      B_MTR_NM_KOR,                                                                      '
                + '         B.SZ              B_SZ,                                                                              '
                + '         B.UNT             B_UNT,                                                                             '
                + '         B.REQ_PERS_NO     B_REQ_PERS_NO,                                                                     '
                + '         C.PRC             C_PRC                                                                              '
                + ' FROM                                                                                                         '
                + '         GEMTCDIT B, GEMDPSRT C,GEUSDLDT E,                                                                   '
                + '         (SELECT A.USE_DEPT_CD   , A.MANA_DEPT_CD, A.ASSET_CLS,                                               '
                + '                 A.MTR_CD        , A.MTR_SUBCD   , A.LAST_OUT_DTE,                                            '
                + '                 A.DTE           , B.TOUT_SUM_QTY  LAST_OUT_QTY,                                              '
                + '                 A.LAST_PUTIN_DTE, A.TOUT_QTY    , A.KBN                                                      '
                + '            FROM GEUSDLDT B ,                                                                                 '
                + '                 (SELECT USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD,                             '
                + '                         MAX((CASE WHEN ISNULL(TOUT_SUM_QTY ,0)=0 THEN '''' ELSE DTE END) ) LAST_OUT_DTE ,    '
                + '                         MAX((CASE WHEN ISNULL(PUTIN_SUM_QTY,0)=0 THEN '''' ELSE DTE END) ) LAST_PUTIN_DTE ,  '
                + '                         MAX(DTE)                                   DTE          ,                            '
                + '                         MAX((CASE WHEN DATEDIFF(DAY,CONVERT(DATETIME,DTE), CONVERT(DATETIME, ''' + lsDTE_F + ''')) > 0 THEN ''''                                                    '
                + '                                   ELSE (CASE WHEN DATEDIFF(DAY,CONVERT(DATETIME,''' + lsDTE_T + '''), CONVERT(DATETIME,DTE )) > 0 THEN '''' ELSE ''1'' END) END)) KBN,              '
                + '                                                                                                                                                                                     '
                + '                         SUM((CASE WHEN DATEDIFF(DAY,CONVERT(DATETIME,DTE), CONVERT(DATETIME, ''' + lsDTE_F + ''')) > 0 THEN 0                                                       '
                + '                                   ELSE (CASE WHEN DATEDIFF(DAY,CONVERT(DATETIME,''' + lsDTE_T + '''), CONVERT(DATETIME,DTE )) > 0 THEN 0 ELSE TOUT_SUM_QTY END) END))    TOUT_QTY   '
                + '                    FROM GEUSDLDT                                                                             '
                + '                   WHERE DTE            <= ''' + lsDTE_T + '''                                                '
                + '                      AND USE_DEPT_CD    = ''' + lsUSE_DEPT_CD + '''                                          '
//2005-01-15                + '                      AND MANA_DEPT_CD   = ''' + lsMANA_DEPT_CD + '''                                         '
                + '                      AND DTE         NOT LIKE ''%-00''                                                       '
                + '                 GROUP BY USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD) A                          '
                + '           WHERE B.ASSET_CLS    = A.ASSET_CLS                                                                 '
                + '             AND B.MTR_CD       = A.MTR_CD                                                                    '
                + '             AND B.MTR_SUBCD    = A.MTR_SUBCD                                                                 '
                + '             AND B.DTE          = ISNULL(A.LAST_OUT_DTE,A.DTE)                                                '
//2005-01-15                + '             AND B.MANA_DEPT_CD = A.MANA_DEPT_CD                                                              '
                + '             AND B.USE_DEPT_CD  = A.USE_DEPT_CD ) D                                                           '
                + ' WHERE B.ASSET_CLS    = D.ASSET_CLS                                                                           '
                + '   AND B.MTR_CD       = D.MTR_CD                                                                              '
                + '   AND B.MTR_SUBCD    = D.MTR_SUBCD                                                                           '
//2005-01-15                + '   AND B.MGT_DEPT     = D.MANA_DEPT_CD                                                                        '
                + '   AND B.BUY_REQ_YN   = ''Y''                                                                                 '
                + '   AND D.USE_DEPT_CD  = ''' + lsUSE_DEPT_CD + '''                                                             '
                + '   AND D.KBN          = ''1''                                                                                 '
                + '   AND C.ASSET_CLS    = D.ASSET_CLS                                                                           '
                + '   AND C.MTR_CD       = D.MTR_CD                                                                              '
                + '   AND C.MTR_SUBCD    = D.MTR_SUBCD                                                                           '
                + '   AND D.TOUT_QTY     = 0                                                                                     '
                + '   AND E.USE_DEPT_CD  = D.USE_DEPT_CD                                                                         '
//2005-01-15                + '   AND E.MANA_DEPT_CD = D.MANA_DEPT_CD                                                                        '
                + '   AND E.ASSET_CLS    = D.ASSET_CLS                                                                           '
                + '   AND E.MTR_CD       = D.MTR_CD                                                                              '
                + '   AND E.MTR_SUBCD    = D.MTR_SUBCD                                                                           '
                + '   AND E.B_M_STCK_QTY > 0                                                                                     '
                + '   AND E.DTE          = (SELECT MAX(AA.DTE)                                                                   '
                + '                           FROM GEUSDLDT AA                                                                   '
                + '                          WHERE AA.USE_DEPT_CD  =  E.USE_DEPT_CD                                              '
//2005-01-15                + '                            AND AA.MANA_DEPT_CD =  E.MANA_DEPT_CD                                             '
                + '                            AND AA.ASSET_CLS    =  E.ASSET_CLS                                                '
                + '                            AND AA.MTR_CD       =  E.MTR_CD                                                   '
                + '                            AND AA.MTR_SUBCD    =  E.MTR_SUBCD                                                '
                + '                            AND AA.DTE          <= ''' + lsDTE_T + ''')                                       ';





      CDSet1.Active := True;
{      case rg_kind.ItemIndex of
       0 : CDSet1.Filter := 'Day > 365';
       1 : CDSet1.Filter := 'Day > 183'+' and Day <= 365';
      end;
      CDSet1.Filtered := True; }
     bIsData := (CDSet1.RecordCount > 0);
     HideWait;
     if bIsData then
     begin
       if TBitBtn(Sender).Name = 'Bbt_Excel' then
       begin{ 엑셀저장버튼클릭시... }
          AddTitle(CDSet1);
          sXLS := edtDept.Text;
          sXLS := sXLS + '_장기적제및저율품명세';

          PutData(CDSet1, sXLS);
          if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
             ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
       end
       else if (TBitBtn(Sender).Name = 'bbt_Preview') then GE5507R0.QuickRep1.PreviewModal
       else GE5507R0.QuickRep1.Print;
     end
     else
        MessageBox(Self.Handle, '출력할 자료가 없습니다.', '확인', MB_ICONINFORMATION);

     Close;
   end;
end;

procedure TGE5507S0.edtDeptExit(Sender: TObject);
begin
   stxDeptNM.Caption := GetDeptNM(edtDept.Text);
end;

end.
