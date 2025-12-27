unit gby_py_01;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
   DBClient, DBCtrls, Mask, Clipbrd, Variants;

var
   mListBox: TListBox;
   PAY_DT: string;
   JOBTYPE1_CD: string;
   ID_CALC: string;

function gby_calc01_proc(
   ipay_dt: string;
   ijobtype1_cd: string;
   ROW_CNT: Variant;
   ITEM_LIST: Variant): Integer;

function Calc_YearMonth_pay(): Integer;
procedure Clear_all_variables();

implementation

uses mUtils, GADMCOT;

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 일반직 급여계산
 *----------------------------------------------------------------------------*}

function gby_calc01_proc(
   ipay_dt: string;
   ijobtype1_cd: string;
   ROW_CNT: Variant;
   ITEM_LIST: Variant): Integer;
var
   i, count: Integer;
   wADOQuery: TADOQuery;
   wRc: Integer;
   fail_sum: Integer;
begin
   Result := 0;

   PAY_DT := ipay_dt;
   JOBTYPE1_CD := ijobtype1_cd;

   //* 급여계산에 사용되는 변수를 모두 지운다 */
   Clear_all_variables();

   count := StrToInt(ROW_CNT);

   // 개인번호 갯수 만큼 루프를 돌린다 */
   if Count > 0 then
   begin
      for i := 0 to count - 1 do
      begin
         ID_CALC := ''; //    개인번호 clear      */
         ID_CALC := Copy(ITEM_LIST[i], 1, 5); //작업할 개인번호*/
         if ID_CALC <> '' then
         begin
            fail_sum := calc_YearMonth_pay();
         end;
      end;
   end
   else
      fail_sum := calc_YearMonth_pay();

   result := fail_sum;
end;

function Calc_YearMonth_pay(): integer;
var
   mQuery: TADOQuery;
begin
   mQuery := TADOQuery.Create(Application);
   mQuery.Connection := GADMCOS.ADOConn;
   try
      with mQuery do
      begin
         Sql.Clear;
         Sql.Add(' SELECT A.ID,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.DEPT_CD FROM GAINSAMT A, GBSALBCT B ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND A.ID = B.ID ');
         if Trim(ID_CALC) <> '' then
            Sql.Add('   AND A.ID = ' + QuotedStr(ID_CALC) + ' ');
         if Trim(JOBTYPE1_CD) <> '' then
            Sql.Add('   AND JOBTYPE1_CD = ' + QuotedStr(JOBTYPE1_CD) + ' ');
         Open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               Next;
            end;
         end;
      end;
   finally
      mQuery.Destroy;
   end;

end;

procedure Clear_all_variables();
begin
end;

end.

{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   연월차 계산    ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}

