unit GE9999T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, Grids, DBGrids, Db,  
    Spin, ShellAPI, ComCtrls,     ADODB;

type
  TGE9999S0 = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    BitBtn9: TBitBtn;
    Bbt_Search: TBitBtn;
    rg_Dept: TRadioGroup;
    DS_Use: TDataSource;
    Bbt_Excel: TBitBtn;
    SP_F: TSpinEdit;
    Label1: TLabel;
    SP_T: TSpinEdit;
    Label2: TLabel;
    Label3: TLabel;
    dpt_DteF: TDateTimePicker;
    dpt_DteT: TDateTimePicker;
    Label4: TLabel;
    ed_AcctCd: TEdit;
    Label5: TLabel;
    rg_QtyMony: TRadioGroup;
    CDSet_Use: TADOQuery;
    CDSet_GetBeforeQty: TADOQuery;
    CDSet_GetOutQty: TADOQuery;
    CDSet_GetCurrQty: TADOQuery;
    CDSet_UseASSET_CLS: TStringField;
    CDSet_UseMTR_CD: TStringField;
    CDSet_UseMTR_SUBCD: TStringField;
    CDSet_UseMTR_NM_ENG2: TStringField;
    CDSet_UsePUTIN_QTY: TBCDField;
    CDSet_UsePUTIN_MONY: TBCDField;
    CDSet_UseOUT_QTY: TFloatField;
    CDSet_UseOUT_MONY: TFloatField;
    CDSet_UseBEFORE_QTY: TFloatField;
    CDSet_UseBEFORE_MONY: TFloatField;
    CDSet_UseCURR_STCK_QTY: TFloatField;
    CDSet_UseCURR_STCK_MONY: TFloatField;
    procedure Bbt_SearchClick(Sender: TObject);
    procedure Bbt_ExcelClick(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure rg_DeptClick(Sender: TObject);
  private
      sAdd, sData : String;
      TempStringLst : Tstringlist;

      procedure AddTitle(DataSet : TADOQuery);
      procedure PutData(DataSet : TADOQuery);
      procedure SetQty;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE9999S0: TGE9999S0;

implementation

uses DBT1, GeFunc, GEgValue, DBT0, GEWait;

{$R *.DFM}

procedure TGE9999S0.AddTitle(DataSet : TADOQuery);
var
  i : Integer;
begin
  TempStringLst := TStringList.Create;
  with DataSet do
  begin
    sAdd := '';
    for i := 0 to (FieldCount -1) do
      sAdd := sAdd + (Fields[i].DisplayLabel) + #9 ;

    TempStringLst.Add(sAdd);
  end;
end;

procedure TGE9999S0.PutData(DataSet : TADOQuery);
var
  i, j : Integer;
begin
  with DataSet do
  begin
    First;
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
  end;

  case rg_Dept.ItemIndex of
    0 : begin
          try
           // HideWait;
            TempStringLst.SaveToFile('의약품 입고량 상위품목' + '.xls');
            MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK],0);
          except
            MessageDlg('저장중 에러가 발생했습니다.!!', mtError, [mbOK],0);
            Exit;
          end;
        end;
    1 : begin
          try
         //   HideWait;
            TempStringLst.SaveToFile('진료재료 입고량 상위품목' + '.xls');
            MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK],0);
          except
            MessageDlg('저장중 에러가 발생했습니다.!!', mtError, [mbOK],0);
            Exit;
          end;
        end;
    2 : begin
          try
          //  HideWait;
            TempStringLst.SaveToFile('방사선재료 입고량 상위품목' + '.xls');
            MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK],0);
          except
            MessageDlg('저장중 에러가 발생했습니다.!!', mtError, [mbOK],0);
            Exit;
          end;
        end;
  end;
end;

procedure TGE9999S0.SetQty;
begin
  with CDSet_Use do begin
    DisableControls;
    First;
    while not(EOF) do begin
      with CDSet_GetBeforeQty do
      begin
         Active := False;
         (*물품재고현황월통계 테이블을 조회한다.(물품의 특정시점의 이월재고수량 조회)*)
         SQL.Clear;
         SQL.Text := ' Select isnull(A.B_M_STCK_QTY,0) BEFORE_QTY,                     '
                   + '        round(isnull(A.B_M_STCK_QTY,0)*B.AVE_PRC, 0) BEFORE_MONY '
                   + '  From GEMTSTDT A, GEMAVPRT B                                    '
                   + ' Where A.ASSET_CLS = B.ASSET_CLS                                 '
                   + '   And A.MTR_CD    = B.MTR_CD                                    '
                   + '   And A.MTR_SUBCD = B.MTR_SUBCD                                 '
                   + '   And A.ASSET_CLS = :I_ASSET_CLS                                '
                   + '   And A.MTR_CD    = :I_MTR_CD                                   '
                   + '   And A.MTR_SUBCD = :I_MTR_SUBCD                                '
                   + '   And A.DTE       = (Select Max(AA.DTE)                         '
                   + '                         From GEMTSTDT AA                        '
                   + '                        Where  AA.ASSET_CLS  = A.ASSET_CLS       '
                   + '                          And  AA.MTR_CD     = A.MTR_CD          '
                   + '                          And  AA.MTR_SUBCD  = A.MTR_SUBCD       '
                   + '                          And  AA.DTE        < :I_DTE )          '
                   + '   And B.OCC_DTE = (Select MAX(BB.OCC_DTE)                       '
                   + '                      From GEMAVPRT BB                           '
                   + '                     Where BB.ASSET_CLS = B.ASSET_CLS            '
                   + '                       And BB.MTR_CD    = B.MTR_CD               '
                   + '                       And BB.MTR_SUBCD = B.MTR_SUBCD            '
                   + '                       And BB.OCC_DTE   <= :I_DTE1   )           ';


         parameters.ParamByName('I_ASSET_CLS').Value := CDSet_Use.FieldByName('ASSET_CLS').AsString;
         parameters.ParamByName('I_MTR_CD').Value    := CDSet_Use.FieldByName('MTR_CD').AsString;
         parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_Use.FieldByName('MTR_SUBCD').AsString;
         parameters.ParamByName('I_DTE').Value       := FormatDateTime('YYYY-MM-',dpt_DteF.Date)+'01' ;
         parameters.ParamByName('I_DTE1').Value       := FormatDateTime('YYYY-MM-',dpt_DteF.Date)+'01' ;         

         Active := True;
         CDSet_Use.Edit;
         if RecordCount > 0 then
         begin
           CDSet_Use.FieldByName('BEFORE_QTY').Value := FieldByName('BEFORE_QTY').Value;
           CDSet_Use.FieldByName('BEFORE_MONY').Value := FieldByName('BEFORE_MONY').Value;
         end
         else begin
           CDSet_Use.FieldByName('BEFORE_QTY').Value := 0;
           CDSet_Use.FieldByName('BEFORE_MONY').Value := 0;
         end;
      end;

      with CDSet_GetCurrQty do
      begin
         Active := False;
         (*물품재고현황월통계 테이블을 조회한다.(물품의 특정시점의 현재고량 조회)*)
         SQL.Clear;
         SQL.Text := ' Select  isnull(A.B_M_STCK_QTY,0) CURR_STCK_QTY,                      '
                   + '         ROUND(isnull(A.B_M_STCK_QTY,0)*B.AVE_PRC, 0) CURR_STCK_MONY  '
                   + '  From GEMTSTDT A, GEMAVPRT B                                         '
                   + ' Where A.ASSET_CLS = B.ASSET_CLS                                      '
                   + '   And A.MTR_CD    = B.MTR_CD                                         '
                   + '   And A.MTR_SUBCD = B.MTR_SUBCD                                      '
                   + '   AND A.ASSET_CLS = :I_ASSET_CLS                                     '
                   + '   And A.MTR_CD    = :I_MTR_CD                                        '
                   + '   And A.MTR_SUBCD = :I_MTR_SUBCD                                     '
                   + '   And A.DTE       = (select Max(AA.DTE)                              '
                   + '                        from GEMTSTDT AA                              '
                   + '                       Where AA.ASSET_CLS  = A.ASSET_CLS              '
                   + '                         And AA.MTR_CD     = A.MTR_CD                 '
                   + '                         And AA.MTR_SUBCD  = A.MTR_SUBCD              '
                   + '                         And AA.DTE       <= :I_DTE31 )               '
                   + '  AND  B.OCC_DTE = (SELECT MAX(BB.OCC_DTE)                            '
                   + '                      FROM GEMAVPRT BB                                '
                   + '                     WHERE BB.ASSET_CLS = B.ASSET_CLS                 '
                   + '                       AND BB.MTR_CD    = B.MTR_CD                    '
                   + '                       AND BB.MTR_SUBCD = B.MTR_SUBCD                 '
                   + '                       AND BB.OCC_DTE  <= :I_DTE31_1)                 ';

         parameters.ParamByName('I_ASSET_CLS').Value := CDSet_Use.FieldByName('ASSET_CLS').AsString;
         parameters.ParamByName('I_MTR_CD').Value    := CDSet_Use.FieldByName('MTR_CD').AsString;
         parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_Use.FieldByName('MTR_SUBCD').AsString;
         parameters.ParamByName('I_DTE31').Value     := FormatDateTime('YYYY-MM-', dpt_DteT.Date)+'31' ;
         parameters.ParamByName('I_DTE31_1').Value   := FormatDateTime('YYYY-MM-', dpt_DteT.Date)+'31' ;
         Active := True;
         CDSet_Use.Edit;
         if RecordCount > 0 then
         begin
           CDSet_Use.FieldByName('CURR_STCK_QTY').Value := FieldByName('CURR_STCK_QTY').Value;
           CDSet_Use.FieldByName('CURR_STCK_MONY').Value := FieldByName('CURR_STCK_MONY').Value;
         end
         else begin
           CDSet_Use.FieldByName('CURR_STCK_QTY').Value := 0;
           CDSet_Use.FieldByName('CURR_STCK_MONY').Value := 0;
         end;
      end;

      { 불출량 셋팅 }
      with CDSet_GetOutQty do
      begin
         Active := False;

         (*물품재고현황월통계 테이블을 조회한다.(물품의 특정기간의 불출량 조회)*)
         SQL.Clear;
         SQL.Text := ' SELECT /*+RULE*/                                                 '
                   + '       isnull(SUM(A.TOUT_SUM_QTY),0)                              '
                   + '      +isnull(SUM(A.BACK_POUT_SUM_QTY),0)                         '
                   + '      +isnull(SUM(A.ADJ_SUM_QTY),0)                    OUT_QTY,   '
                   + '       isnull( SUM(Round(A.TOUT_SUM_QTY*B.AVE_PRC,0)              '
                   + '                  +Round(A.BACK_POUT_SUM_QTY*B.AVE_PRC,0)         '
                   + '                  +Round(A.ADJ_SUM_QTY*B.AVE_PRC,0)),0)  OUT_MONY '
                   + '  FROM GEMTSTDT A, GEMAVPRT B                                     '
                   + ' WHERE A.ASSET_CLS = B.ASSET_CLS                                  '
                   + '   AND A.MTR_CD    = B.MTR_CD                                     '
                   + '   AND A.MTR_SUBCD = B.MTR_SUBCD                                  '
                   + '   AND A.DTE       = B.OCC_DTE                                    '
                   + '   AND A.ASSET_CLS = :I_ASSET_CLS                                 '
                   + '   AND A.MTR_CD    = :I_MTR_CD                                    '
                   + '   AND A.MTR_SUBCD = :I_MTR_SUBCD                                 '
                   + '   AND A.DTE BETWEEN :I_DTE_F AND :I_DTE_T                        ';

         parameters.ParamByName('I_ASSET_CLS').Value := CDSet_Use.FieldByName('ASSET_CLS').AsString;
         parameters.ParamByName('I_MTR_CD').Value    := CDSet_Use.FieldByName('MTR_CD').AsString;
         parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_Use.FieldByName('MTR_SUBCD').AsString;
         parameters.ParamByName('I_DTE_F').Value     := FormatDateTime('YYYY-MM-',dpt_DteF.Date)+'01' ;
         parameters.ParamByName('I_DTE_T').Value     := FormatDateTime('YYYY-MM-',dpt_DteT.Date)+'31' ;

         Active := True;
         CDSet_Use.Edit;
         if RecordCount > 0 then
         begin
            CDSet_Use.FieldByName('OUT_QTY').Value := FieldByName('OUT_QTY').Value;
            CDSet_Use.FieldByName('OUT_MONY').Value := FieldByName('OUT_MONY').Value;
         end
         else
         begin
            CDSet_Use.FieldByName('OUT_QTY').Value := 0;
            CDSet_Use.FieldByName('OUT_MONY').Value := 0;
         end;
      end;
      Next;
    end;
    EnableControls;
  end;
end;

procedure TGE9999S0.Bbt_SearchClick(Sender: TObject);
var
  iStart, iEnd, i : Integer;
  fSumMonyStart, fSumMonyEnd : Real;
  Qty_Index, Mony_Index, PUTIN_QTY, PUTIN_MONY : String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  with CDSet_Use do
  begin
    Active := False;
    Filter := '';
    Filtered := False;
    (*품목별 일통계 테이블을 조회*)
    SQL.Clear;
    SQL.Text := ' SELECT /*+RULE*/                                             '
              + '        B.ASSET_CLS             ASSET_CLS,                    '
              + '        B.MTR_CD                MTR_CD,                       '
              + '        B.MTR_SUBCD             MTR_SUBCD,                    '
              + '        C.MTR_NM_ENG2           MTR_NM_ENG2,                  '
              + '        SUM(B.QTY)              PUTIN_QTY,                    '
              + '        SUM(B.PUTIN_MONY)       PUTIN_MONY,                   '
              + '        convert(float, 0)       OUT_QTY,                      '
              + '        convert(float, 0)       OUT_MONY,                     '
              + '        convert(float, 0)       BEFORE_QTY,                   '
              + '        convert(float, 0)       BEFORE_MONY,                  '
              + '        convert(float, 0)       CURR_STCK_QTY,                '
              + '        convert(float, 0)       CURR_STCK_MONY                '
              + '     FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C                  '
              + '    WHERE A.PUTIN_CLS = B.PUTIN_CLS                           '
              + '      AND A.DEPT_CD   = B.DEPT_CD                             '
              + '      AND A.YR        = B.YR                                  '
              + '      AND A.SEQ       = B.SEQ                                 '
              + '      AND A.PUTIN_DTE BETWEEN :I_DTE_F                        '
              + '                          AND :I_DTE_T                        '
              + '      AND C.MGT_DEPT  = :I_DEPT_CD                            '
              + '      AND B.ASSET_CLS = C.ASSET_CLS                           '
              + '      AND B.MTR_CD    = C.MTR_CD                              '
              + '      AND B.MTR_SUBCD = C.MTR_SUBCD                           '
              + '      AND C.ACCT_CD   = isnull(rtrim( :I_ACCT_CD ) , C.ACCT_CD) '
              + '    GROUP BY B.MTR_CD, B.ASSET_CLS, B.MTR_SUBCD,C.MTR_NM_ENG2   ';

    case rg_QtyMony.ItemIndex of
      0 : SQL.Add(' ORDER BY PUTIN_QTY  DESC');
      1 : SQL.Add(' ORdER BY PUTIN_MONY DESC'); // 금액을 내림차순으로 정렬
    end;

    parameters.ParamByName('I_DTE_F').Value := Copy(DateToStr(dpt_DteF.Date),1,8)+'01' ;
    parameters.ParamByName('I_DTE_T').Value := Copy(DateToStr(dpt_DteT.Date),1,8)+'31' ;
    parameters.ParamByName('I_ACCT_CD').Value := ed_AcctCd.Text;

    case rg_Dept.ItemIndex of
      0 : parameters.ParamByName('I_DEPT_CD').Value := gsPHM;  //약제과 SVPH
      1 : parameters.ParamByName('I_DEPT_CD').Value := gsDG;   //진료재료
      2 : parameters.ParamByName('I_DEPT_CD').Value := gsDG;   //방사선재료
    end;

    Active := True;

    { 범위설정.}
    iStart := SP_F.Value;
    iend   := SP_T.Value;

    First;
    MoveBy(iStart-1);
    case rg_QtyMony.ItemIndex of
      0 : fSumMonystart := FieldByName('PUTIN_QTY').AsFloat; { 시작값 }
      1 : fSumMonystart := FieldByName('PUTIN_MONY').AsFloat; { 시작값 }
    end;

    if RecNo <= SP_T.Value then MoveBy(iEnd-iStart)
                           else Last;

    case rg_QtyMony.ItemIndex of
      0 : fSumMonyEnd := FieldByName('PUTIN_QTY').AsFloat;   { 끝 값 }
      1 : fSumMonyEnd := FieldByName('PUTIN_MONY').AsFloat;   { 끝 값 }
    end;

    case rg_QtyMony.ItemIndex of
      0 : Filter := 'PUTIN_QTY <= '+ FloatToStr(fSumMonyStart)+ ' and ' + 'PUTIN_QTY >= ' + FloatToStr(fSumMonyEnd);
      1 : Filter := 'PUTIN_MONY <= '+ FloatToStr(fSumMonyStart)+ ' and ' + 'PUTIN_MONY >= ' + FloatToStr(fSumMonyEnd);
    end;

    Filtered := True;

    HideWait;
    { 전년도 잔고량 및 기준년도말 잔고량 셋팅   }
    SetQty;
  end;
end;

procedure TGE9999S0.Bbt_ExcelClick(Sender: TObject);
begin
   if not(CDSet_Use.Active) then
   begin
     MessageDlg('먼저 조회를 하십시요.!!', mtWarning, [mbOK],0);
     Exit;
   end;

   AddTitle(CDSet_Use);
   PutData(CDSet_Use);
   case rg_Dept.ItemIndex of
     0 :  if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
             ShellExecute(handle, PChar('OPEN'),PChar('의약품 입고량 상위품목' + '.xls'), '','',SW_SHOW );
     1 :  if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
             ShellExecute(handle, PChar('OPEN'),PChar('진료재료 입고량 상위품목' + '.xls'), '','',SW_SHOW );
     2 :  if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
             ShellExecute(handle, PChar('OPEN'),PChar('방사선재료 입고량 상위품목' + '.xls'), '','',SW_SHOW );
   end;
end;

procedure TGE9999S0.BitBtn9Click(Sender: TObject);
begin
  Close;
end;

procedure TGE9999S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE9999S0 := nil;
end;

procedure TGE9999S0.FormShow(Sender: TObject);
begin
  Width := 960;
end;

procedure TGE9999S0.rg_DeptClick(Sender: TObject);
begin
  (*2004-08-25*)
   case rg_Dept.ItemIndex of
     1 : ed_AcctCd.Text := '11320';    //진료재료
     2 : ed_AcctCd.Text := '11321';    //방사선재료
   end;  
end;

end.
