unit GB5207T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, Buttons, ComCtrls, ExtCtrls, DB, ADODB,
  NumEdit;

type
  TGB5207S = class(TForm)
    Panel2: TPanel;
    Panel9: TPanel;
    up_YR: TUpDown;
    edt_YEAR_DT: TEdit;
    DBGrid1: TDBGrid;
    Memo1: TMemo;
    Panel1: TPanel;
    edt_FAMLY_CD: TEdit;
    edt_SSN: TEdit;
    edt_CRIPPLE_KB: TEdit;
    cbo_name: TComboBox;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel10: TPanel;
    Panel11: TPanel;
    Panel12: TPanel;
    Panel13: TPanel;
    bbt_refresh: TButton;
    Panel3: TPanel;
    bbt_update: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_clear: TBitBtn;
    bbt_printlist: TBitBtn;
    bbt_save: TBitBtn;
    CDSet2: TADOQuery;
    CDSet1: TADOQuery;
    DS1: TDataSource;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    ed_CARDSIN_S: TNumEdit;
    ed_CARDSIN_J: TNumEdit;
    ed_CARDSIN_G: TNumEdit;
    ed_CARDJIK_S: TNumEdit;
    ed_CARDJIK_J: TNumEdit;
    ed_CARDJIK_G: TNumEdit;
    ed_CARDSUN_S: TNumEdit;
    ed_CARDSUN_J: TNumEdit;
    ed_CARDSUN_G: TNumEdit;
    ed_CARDJIRO_S: TNumEdit;
    ed_CARDJIRO_J: TNumEdit;
    ed_CARDJIRO_G: TNumEdit;
    Panel14: TPanel;
    ed_id: TEdit;
    Panel15: TPanel;
    ed_NM: TEdit;
    ed_SSN: TEdit;
    ed_CostUnt: TEdit;
    Panel16: TPanel;
    ed_Jobtype: TEdit;
    Panel17: TPanel;
    CDSet1ID: TStringField;
    CDSet1YEAR_DT: TStringField;
    CDSet1FAMLY_NM: TStringField;
    CDSet1FAMLY_CD: TStringField;
    CDSet1SSN: TStringField;
    CDSet1CARDSIN_S: TBCDField;
    CDSet1CARDSIN_J: TBCDField;
    CDSet1CARDSIN_G: TBCDField;
    CDSet1CARDJIK_S: TBCDField;
    CDSet1CARDJIK_J: TBCDField;
    CDSet1CARDJIK_G: TBCDField;
    CDSet1CARDSUN_S: TBCDField;
    CDSet1CARDSUN_J: TBCDField;
    CDSet1CARDSUN_G: TBCDField;
    CDSet1CARDJIRO_S: TBCDField;
    CDSet1CARDJIRO_J: TBCDField;
    CDSet1CARDJIRO_G: TBCDField;
    CDSet1CARDTOT_S: TBCDField;
    CDSet1CARDTOT_J: TBCDField;
    CDSet1CARDTOT_G: TBCDField;
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_updateClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure bbt_refreshClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure cbo_nameClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_printlistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure family_comboset;
  end;

var
  GB5207S: TGB5207S;

implementation

uses GBDMT, GB5200T, GB5207B;

{$R *.dfm}


procedure TGB5207S.bbt_QueryClick(Sender: TObject);
var
  sString : String;

begin
  Try
    Screen.Cursor := crHourGlass;
    //
    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := '   SELECT a.*,LEFT(b.CODNAME,8) as CODNAME '
              +' FROM GBYRCARD a, CCCODEST b '
              +' WHERE a.FAMLY_CD = b.CCD '
              +'    AND CODEGUBN = ''012'''
              +'   AND a.ID = ''' + trim(ed_id.Text) + ''''
              +'   AND a.YEAR_DT = ''' + trim(edt_YEAR_DT.Text) + '''';

    CDSet1.SQL.Text := sString;
    Memo1.text :='';
    Memo1.text := sString;

    CDSet1.Open;


  finally
    Screen.Cursor := crDefault;
  end;
end;
procedure TGB5207S.bbt_saveClick(Sender: TObject);
var
  sString : String;
  wQuery,ADOQuery  : TADOQuery;
  sCARDTOT_G, sCARDTOT_J, sCARDTOT_S : Double;
begin
  wQuery := TADOQuery.Create(Application);
  wQuery.Connection := GBDMS.ADOConnection1;
  wQuery.SQL.Clear;

  ADOQuery:= TADOQuery.Create(Application);
  ADOQuery.Connection := GBDMS.ADOConnection1;
  ADOQuery.SQL.Clear;

    try
        begin
         //금액정리
          bbt_refreshClick(Sender);
         //카드사용액합/카드제외액합/카드공제액합
         sCARDTOT_S := ed_CARDSIN_S.value + ed_CARDJIK_S.value + ed_CARDSUN_S.value + ed_CARDJIRO_S.value;
         sCARDTOT_J := ed_CARDSIN_J.value + ed_CARDJIK_J.value + ed_CARDSUN_J.value + ed_CARDJIRO_J.value;
         sCARDTOT_G := ed_CARDSIN_G.value + ed_CARDJIK_G.value + ed_CARDSUN_G.value + ed_CARDJIRO_G.value;


         ADOQuery.Active := False;
         sString := ' SELECT  FAMLY_NM FROM GBYRCARD '
            + ' where ID =''' + trim(ed_id.Text) + ''' '
            + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
            + '  and SSN = ''' + trim(edt_SSN.text) + ''' ';


        ADOQuery.SQL.Text := sString;
        Memo1.text :='';
        Memo1.text := sString;
        ADOQuery.Active := True;
        if  ADOQuery.RecordCount > 0 then
          begin
              ShowMessage('중복자료입니다. 합산해주시기 바랍니다. !');
              ADOQuery.Destroy;
              exit;
          end;
          ADOQuery.Destroy;
          sString := 'INSERT INTO GBYRCARD(   '
                           +'          ID	, '
                           +'          YEAR_DT 	, '
                           +'          FAMLY_NM,       '
                           +'          FAMLY_CD,      '
                           +'          SSN,      '
                           +'          CARDSIN_S,      '
                           +'          CARDSIN_J,     '
                           +'          CARDSIN_G,     '
                           +'          CARDJIK_S,      '
                           +'          CARDJIK_J,     '
                           +'          CARDJIK_G,     '
                           +'          CARDSUN_S,      '
                           +'          CARDSUN_J,     '
                           +'          CARDSUN_G,     '
                           +'          CARDJIRO_S,      '
                           +'          CARDJIRO_J,     '
                           +'          CARDJIRO_G,     '
                           +'          CARDTOT_S,      '
                           +'          CARDTOT_J,     '
                           +'          CARDTOT_G )     '
                           +' VALUES ( '
                           +'         ''' + trim(ed_id.Text) + ''' , '
                           +'         ''' + edt_YEAR_DT.text + ''' , '
                           +'         ''' + Trim(copy(cbo_name.text,1, 10)) + ''' , '
                           +'         ''' + trim(edt_FAMLY_CD.text) + ''' , '
                           +'         ''' + trim(edt_SSN.text) + ''' , '
                           +'         ' + FloatToStr(ed_CARDSIN_S.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDSIN_J.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDSIN_G.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDJIK_S.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDJIK_J.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDJIK_G.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDSUN_S.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDSUN_J.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDSUN_G.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDJIRO_S.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDJIRO_J.value) + ' , '
                           +'         ' + FloatToStr(ed_CARDJIRO_G.value) + ' , '
                           +'         ' + FloatToStr(sCARDTOT_S) + ' , '
                           +'         ' + FloatToStr(sCARDTOT_J) + ' , '
                           +'         ' + FloatToStr(sCARDTOT_G) + ' )';
                           Memo1.text :='';
                           Memo1.text := sString;
                           wQuery.SQL.Text := sString;
                           wQuery.ExecSQL;
//                           ShowMessage('저장하였습니다. !');
                           bbt_QueryClick(Sender);

        end
    except
         ShowMessage('저장에 실패하였습니다. !');
         wQuery.Destroy;
         Exit;
    end;

    bbt_clearClick(Sender);
    cbo_name.SetFocus;
end;
procedure TGB5207S.bbt_updateClick(Sender: TObject);
var
  sString : string;
  wQuery  : TADOQuery;
   sCARDTOT_G, sCARDTOT_J, sCARDTOT_S : Double	;
begin
  try
      begin
          //금액정리
          bbt_refreshClick(Sender);
          //카드사용액합/카드제외액합/카드공제액합
         sCARDTOT_S := ed_CARDSIN_S.value + ed_CARDJIK_S.value + ed_CARDSUN_S.value + ed_CARDJIRO_S.value;
         sCARDTOT_J := ed_CARDSIN_J.value + ed_CARDJIK_J.value + ed_CARDSUN_J.value + ed_CARDJIRO_J.value;
         sCARDTOT_G := ed_CARDSIN_G.value + ed_CARDJIK_G.value + ed_CARDSUN_G.value + ed_CARDJIRO_G.value;

          wQuery := TADOQuery.Create(Application);
          wQuery.Connection := GBDMS.ADOConnection1;
          wQuery.SQL.Clear;
           sString := ' UPDATE GBYRCARD '
              + ' SET     CARDSIN_S =  ' + FloatToStr(ed_CARDSIN_S.value) + ',      '
              +'          CARDSIN_J = ' + FloatToStr(ed_CARDSIN_J.value) + ',     '
              +'          CARDSIN_G = ' + FloatToStr(ed_CARDSIN_G.value) + ',     '
              +'          CARDJIK_S = ' + FloatToStr(ed_CARDJIK_S.value) + ',      '
              +'          CARDJIK_J = ' + FloatToStr(ed_CARDJIK_J.value) + ' ,     '
              +'          CARDJIK_G = ' + FloatToStr(ed_CARDJIK_G.value) + ',     '
              +'          CARDSUN_S = ' + FloatToStr(ed_CARDSUN_S.value) + ' ,      '
              +'          CARDSUN_J = ' + FloatToStr(ed_CARDSUN_J.value) + ' ,     '
              +'          CARDSUN_G = ' + FloatToStr(ed_CARDSUN_G.value) + ',     '
              +'          CARDJIRO_S = ' + FloatToStr(ed_CARDJIRO_S.value) + ',      '
              +'          CARDJIRO_J = ' + FloatToStr(ed_CARDJIRO_J.value) + ',     '
              +'          CARDJIRO_G = ' + FloatToStr(ed_CARDJIRO_G.value) + ',     '
              +'          CARDTOT_S  = ' + FloatToStr(sCARDTOT_S) + ' ,      '
              +'          CARDTOT_J =  ' + FloatToStr(sCARDTOT_J) + ',     '
              +'          CARDTOT_G =  ' + FloatToStr(sCARDTOT_G) + ' '
              + ' where ID =''' + trim(ed_id.Text) + ''' '
              + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
              + '  and SSN = ''' + trim(edt_SSN.text) + ''' ';

          Memo1.text :='';
          Memo1.text := sString;
          wQuery.SQL.Text := sString;
          wQuery.ExecSQL;
          ShowMessage('수정하였습니다. !');
      end;
      bbt_QueryClick(Sender);
      bbt_clearClick(Sender);
      cbo_name.SetFocus;
   except
   end;
end;

procedure TGB5207S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
  wQuery  : TADOQuery;
begin
  wQuery:= TADOQuery.Create(Application);
  wQuery.Connection := GBDMS.ADOConnection1;
  wQuery.SQL.Clear;
  sString := 'DELETE   FROM GBYRCARD '
                  +' WHERE  ID = ''' + trim(ed_id.text) + ''' '
                  +' AND  YEAR_DT	= '''+  Trim(edt_YEAR_DT.text) + ''' '
                  +' AND  SSN = ''' + trim(CDSet1.FieldByName('SSN').AsString) + ''' ';

      Memo1.text :='';
      Memo1.text := sString;
      wQuery.SQL.Text := sString;
      wQuery.ExecSQL;
      bbt_QueryClick(Sender);
      bbt_clearClick(Sender);
      cbo_name.SetFocus;
end;


procedure TGB5207S.bbt_clearClick(Sender: TObject);
var
  i : Integer;
begin

    //
    ed_CARDSIN_S.value := 0;
    ed_CARDSIN_J.value := 0 ;
    ed_CARDSIN_G.value := 0;
    //직불카드
    ed_CARDJIK_S.value :=0 ;
    ed_CARDJIK_J.value :=0 ;
    ed_CARDJIK_G.value := 0;
    //선불카드
    ed_CARDSUN_S.value :=0 ;
    ed_CARDSUN_J.value :=0;
    ed_CARDSUN_G.value := 0;
    //지로
    ed_CARDJIRO_S.value :=0;
    ed_CARDJIRO_J.value :=0;
    ed_CARDJIRO_G.value := 0;


    cbo_name.Enabled :=true;
    bbt_save.Enabled :=true;
    bbt_update.Enabled :=false;
end;
procedure TGB5207S.bbt_refreshClick(Sender: TObject);
begin
//신용카드
         ed_CARDSIN_G.Value := ed_CARDSIN_S.Value - ed_CARDSIN_J.Value;
         //직불카드
         ed_CARDJIK_G.Value := ed_CARDJIK_S.Value - ed_CARDJIK_J.Value;
         //선불카드
         ed_CARDSUN_G.Value := ed_CARDSUN_S.Value - ed_CARDSUN_J.Value;
         //지로
         ed_CARDJIRO_G.Value := ed_CARDJIRO_S.Value - ed_CARDJIRO_J.Value;
end;
procedure TGB5207S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5207S.Close;
end;
procedure TGB5207S.cbo_nameClick(Sender: TObject);
var
  stringBuf, sCRIPPLE_KB  : string;
  iNai,iSsn,iYr : integer;
begin
    stringBuf := trim(copy(cbo_name.text,12,13));
    edt_SSN.text := stringBuf;
    iSsn := StrToInt(Copy(stringBuf,1,2));
    iYr  := StrToInt( Copy(edt_YEAR_DT.text,3,2));
    iNai := iYr - iSsn;
    if iNai < 0 then
    begin
     iNai := iNai + 100;
    end;
    sCRIPPLE_KB := ' ';
    if  trim(copy( cbo_name.text,Length(cbo_name.text)-3,1)) = 'Y' then
      sCRIPPLE_KB := 'A';
    if iNai >= 65 then
      sCRIPPLE_KB := 'B';

    edt_CRIPPLE_KB.text := sCRIPPLE_KB;
    edt_FAMLY_CD.text := trim(copy( cbo_name.text,length(cbo_name.text)-1,2));

end;


procedure TGB5207S.DBGrid1DblClick(Sender: TObject);
var
  k : integer;
  sStr : String;
begin
  Try


        FOR k := 0 to cbo_name.Items.Count -1 do
        begin
          sStr  := Copy(cbo_name.Items[k],12, 13);

          if trim(sStr) = Trim(CDSet1.FieldByName('SSN').AsString) then //주민번호
             begin
               cbo_name.ItemIndex := k;
               cbo_nameClick(Sender);
              // exit;
             end;

          ed_CARDSIN_S.value:=CDSet1.FieldByName('CARDSIN_S').AsFloat;
          ed_CARDSIN_J.value:=CDSet1.FieldByName('CARDSIN_J').AsFloat;
          ed_CARDSIN_G.value:=CDSet1.FieldByName('CARDSIN_G').AsFloat;
          ed_CARDJIK_S.value:=CDSet1.FieldByName('CARDJIK_S').AsFloat;
          ed_CARDJIK_J.value:=CDSet1.FieldByName('CARDJIK_J').AsFloat;
          ed_CARDJIK_G.value:=CDSet1.FieldByName('CARDJIK_G').AsFloat;
          ed_CARDSUN_S.value:=CDSet1.FieldByName('CARDSUN_S').AsFloat;
          ed_CARDSUN_J.value:=CDSet1.FieldByName('CARDSUN_J').AsFloat;
          ed_CARDSUN_G.value:=CDSet1.FieldByName('CARDSUN_G').AsFloat;
          ed_CARDJIRO_S.value:=CDSet1.FieldByName('CARDJIRO_S').AsFloat;
          ed_CARDJIRO_J.value:=CDSet1.FieldByName('CARDJIRO_J').AsFloat;
          ed_CARDJIRO_G.value:=CDSet1.FieldByName('CARDJIRO_G').AsFloat;


          cbo_name.Enabled :=false;
          bbt_save.Enabled :=false;
          bbt_update.Enabled :=true;
        end;
  except

  end;
end;

procedure TGB5207S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GB5207S := nil;
    Action := caFree;
end;
procedure TGB5207S.family_comboset;
var
  sString : String;


begin
  Try
    Screen.Cursor := crHourGlass;
   // cbo_name.items.add(copy(ed_NM.text + '         ',1,10) +  '|' + ed_SSN.text + '|'+ 'N'  + '|' + '01');
    CDSet2.Close;
    CDSet2.SQL.Clear;
    sString := '   SELECT FAMLY_NM, SSN,CRIPPLE_YN, FAMLY_CD '
              +' FROM GAFAMLYT '
              +' WHERE ID = ''' + trim(ed_id.Text) +''' '
              +' ORDER BY FAMLY_CD' ;

    CDSet2.SQL.Text := sString;
    Memo1.text :='';
    Memo1.text := sString;

    CDSet2.Open;
    CDSet2.First;
    While Not CDSet2.EOF Do
       begin

         cbo_name.items.add(copy(CDSet2.FieldByName('FAMLY_NM').AsString + '          ',1,10) +  '|' + CDSet2.FieldByName('SSN').AsString + '|'+ copy(CDSet2.FieldByName('CRIPPLE_YN').AsString + '   ',1,1)  + '|' + CDSet2.FieldByName('FAMLY_CD').AsString);
         CDSet2.Next;
       end;
       CDSet2.close;
     cbo_name.ItemIndex := 0;
  finally
    Screen.Cursor := crDefault;
  end;
end;
procedure TGB5207S.FormShow(Sender: TObject);
begin
  edt_YEAR_DT.text := copy(datetostr(GB5200S.dtp_DT.Date),1,4);
  ed_ID.Text :=       GB5200S.ed_id.Text;
  ed_NM.Text :=       GB5200S.dbed_NM.Text;
  ed_SSN.Text :=      GB5200S.dbed_SSN.Text;
  ed_Jobtype.Text :=  GB5200S.dbed_Jobtype.Text;
  ed_CostUnt.Text :=  GB5200S.dbed_CostUnt.Text;
  bbt_QueryClick(Sender);
  family_comboset;
  cbo_name.SetFocus;
  cbo_nameClick(Sender);
end;

procedure TGB5207S.bbt_printlistClick(Sender: TObject);
var
  sString, sString1, sString2 : String;
 // wQuery  : TADOQuery;
begin
  Try
    Screen.Cursor := crHourGlass;
    //
    GB5207R := TGB5207R.create(Application);

    GB5207R.rpt_NM.Caption := ed_NM.text;
    GB5207R.rpt_NM3.Caption := ed_NM.text;
    GB5207R.rpt_SSN.Caption := copy(ed_SSN.text,1,6) + '-' + copy(ed_SSN.text,7,7);
    if length(GB5200S.dbed_ZIP.text) >3 then
      begin
          sString := '(' +  copy(GB5200S.dbed_ZIP.text,1,3) + '-' + copy(GB5200S.dbed_ZIP.text,4,3) +')   ';
          sString := sString + GB5200S.dbed_ADDR2.text +  GB5200S.dbed_ADDR.text ;
      end
    else
          sString := GB5200S.dbed_ADDR.text ;

    GB5207R.rpt_ADDR.Caption := sString;
    sString := '';
    (*
    wQuery := TADOQuery.Create(Application);
    wQuery.Connection := GBDMS.ADOConnection1;
    wQuery.SQL.Clear;

     wQuery.Active := False;
     *)
     sString1 := ' SELECT  SUM(CARDTOT_S - CARDJIRO_S) CARDTOT_S,'
                    + '  SUM(CARDJIRO_S) CARDJIRO_S, '
                    + '  SUM(CARDTOT_J) CARDTOT_J, '
                    + '  SUM(CARDTOT_G - CARDJIRO_G) CARDTOT_G,  '
                    + '  SUM(CARDJIRO_G) CARDJIRO_G,  '
                    + '  SUM(CARDTOT_G) CARDTOT_T '
                    + '  from GBYRCARD '
                    + ' where ID =''' + trim(ed_id.Text) + ''' '
                    + ' AND YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' ';
//      wQuery.SQL.Text := sString;
      sString := sString1;
      Memo1.text :='';
      Memo1.text := sString;
      (*
      ADOQuery.Active := True;
      if  ADOQuery.RecordCount > 0 then
          BEGIN

          END;
      *)
    GB5207R.CDSet1.Close;
    GB5207R.CDSet1.Active :=true;
    GB5207R.CDSet1.SQL.Clear;
    GB5207R.CDSet1.SQL.Text := sString;
    GB5207R.CDSet1.Open;
//본인
    sString2 := ' AND  FAMLY_CD IN (''01'') ';
    sString := sString1  + sString2;
    Memo1.text :='';
    Memo1.text := sString;
    GB5207R.CDSet2.Close;
    GB5207R.CDSet2.Active :=true;
    GB5207R.CDSet2.SQL.Clear;
    GB5207R.CDSet2.SQL.Text := sString;
    GB5207R.CDSet2.Open;
    if GB5207R.CDSet2.recordcount > 0 then
      GB5207R.rpt_NM2.Caption := ed_NM.text;
//배우자
    sString2 := ' AND  FAMLY_CD IN (''02'',''07'') ';
    sString := sString1  + sString2;
    Memo1.text :='';
    Memo1.text := sString;
    GB5207R.CDSet3.Close;
    GB5207R.CDSet3.Active :=true;
    GB5207R.CDSet3.SQL.Clear;
    GB5207R.CDSet3.SQL.Text := sString;
    GB5207R.CDSet3.Open;

    if GB5207R.CDSet3.recordcount > 0 then

      begin
          CDSet1.First;
          while not CDSet1.eof do
            begin
                if (CDSet1.FieldByName('FAMLY_CD').AsString = '02') OR  (CDSet1.FieldByName('FAMLY_CD').AsString = '07') then
                   GB5207R.rpt_BNM.Caption := CDSet1.FieldByName('FAMLY_NM').AsString;
                CDSet1.Next;
            end;
      end;


//직계존속
    sString2 := ' AND  FAMLY_CD IN (''03'', ''04'', ''10'', ''11'', ''12'', ''13'', ''18'', ''19'', ''50'', ''51'', ''52'', ''53'', ''54'', ''55'', ''56'', ''57'', ''58'', ''59'', ''65'', ''66'', ''78'', ''79'', ''A1'', ''A2'', ''A3'', ''A4'', ''A8'', ''A9'') ';
    sString := sString1  + sString2;
    Memo1.text :='';
    Memo1.text := sString;
    GB5207R.CDSet4.Close;
    GB5207R.CDSet4.Active :=true;
    GB5207R.CDSet4.SQL.Clear;
    GB5207R.CDSet4.SQL.Text := sString;
    GB5207R.CDSet4.Open;
 //직계비속
    sString2 := ' AND  FAMLY_CD IN (''05'',''40'',''43'',''45'',''47'',''76'')';


    sString := sString1  + sString2;
    Memo1.text :='';
    Memo1.text := sString;
    GB5207R.CDSet5.Close;
    GB5207R.CDSet5.Active :=true;
    GB5207R.CDSet5.SQL.Clear;
    GB5207R.CDSet5.SQL.Text := sString;
    GB5207R.CDSet5.Open;
   
    Screen.Cursor := crDefault ;//모래시계끝
    GB5207R.QuickRep1.preview;
    GB5207R.Free;
  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
