unit GB5207T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, Buttons, ComCtrls, ExtCtrls, DB, ADODB;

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
    ed_CARDSIN_S: TEdit;
    ed_CARDSIN_J: TEdit;
    ed_CARDSIN_G: TEdit;
    edt_CRIPPLE_KB: TEdit;
    cbo_name: TComboBox;
    ed_CARDJIK_S: TEdit;
    ed_CARDJIK_J: TEdit;
    ed_CARDJIK_G: TEdit;
    ed_CARDSUN_S: TEdit;
    ed_CARDSUN_J: TEdit;
    ed_CARDSUN_G: TEdit;
    ed_CARDJIRO_S: TEdit;
    ed_CARDJIRO_J: TEdit;
    ed_CARDJIRO_G: TEdit;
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
    ed_id: TEdit;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_updateClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure bbt_refreshClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure cbo_nameClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5207S: TGB5207S;

implementation

uses GBDMT;

{$R *.dfm}

procedure TGB5207S.FormShow(Sender: TObject);
var
  sString : String;


begin
  Try
    Screen.Cursor := crHourGlass;
    CDSet2.Close;
    CDSet2.SQL.Clear;
    sString := '   SELECT FAMLY_NM, SSN,CRIPPLE_YN, FAMLY_CD '
              +' FROM GAFAMLYT '
              +' WHERE ID = ''' + trim(ed_id.Text) +''' ';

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
  finally
    Screen.Cursor := crDefault;
  end;
end;
procedure TGB5207S.bbt_QueryClick(Sender: TObject);
var
  sString : String;

begin
  Try
    Screen.Cursor := crHourGlass;
    //

    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := '   SELECT * '
              +' FROM GBYRCARD  '
              +' WHERE ID = ''' + trim(ed_id.Text) + ''''
              +'  and  YEAR_DT = ''' + trim(edt_YEAR_DT.Text) + '''';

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
  sCARDTOT_G, sCARDTOT_J, sCARDTOT_S : longint;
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
         sCARDTOT_S := strtoint(ed_CARDSIN_S.text) + strtoint(ed_CARDJIK_S.text) + strtoint(ed_CARDSUN_S.text) + strtoint(ed_CARDJIRO_S.text);
         sCARDTOT_J := strtoint(ed_CARDSIN_J.text) + strtoint(ed_CARDJIK_J.text) + strtoint(ed_CARDSUN_J.text) + strtoint(ed_CARDJIRO_J.text);
         sCARDTOT_G := strtoint(ed_CARDSIN_G.text) + strtoint(ed_CARDJIK_G.text) + strtoint(ed_CARDSUN_G.text) + strtoint(ed_CARDJIRO_G.text);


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
                           +'         ' + trim(ed_CARDSIN_S.text) + ' , '
                           +'         ' + trim(ed_CARDSIN_J.text) + ' , '
                           +'         ' + trim(ed_CARDSIN_G.text) + ' , '
                           +'         ' + trim(ed_CARDJIK_S.text) + ' , '
                           +'         ' + trim(ed_CARDJIK_J.text) + ' , '
                           +'         ' + trim(ed_CARDJIK_G.text) + ' , '
                           +'         ' + trim(ed_CARDSUN_S.text) + ' , '
                           +'         ' + trim(ed_CARDSUN_J.text) + ' , '
                           +'         ' + trim(ed_CARDSUN_G.text) + ' , '
                           +'         ' + trim(ed_CARDJIRO_S.text) + ' , '
                           +'         ' + trim(ed_CARDJIRO_J.text) + ' , '
                           +'         ' + trim(ed_CARDJIRO_G.text) + ' , '
                           +'         ' + inttostr(sCARDTOT_S) + ' , '
                           +'         ' + inttostr(sCARDTOT_J) + ' , '
                           +'         ' + inttostr(sCARDTOT_G) + ' )';
                           Memo1.text :='';
                           Memo1.text := sString;
                           wQuery.SQL.Text := sString;
                           wQuery.ExecSQL;
//                           ShowMessage('저장하였습니다. !');

        end
    except
         ShowMessage('저장에 실패하였습니다. !');
         wQuery.Destroy;
         Exit;
    end;
    bbt_QueryClick(Sender);
end;
procedure TGB5207S.bbt_updateClick(Sender: TObject);
var
  sString : string;
  wQuery  : TADOQuery;
   sCARDTOT_G, sCARDTOT_J, sCARDTOT_S : longint;
begin
  try
      begin
          //금액정리
          bbt_refreshClick(Sender);
          //카드사용액합/카드제외액합/카드공제액합
         sCARDTOT_S := strtoint(ed_CARDSIN_S.text) + strtoint(ed_CARDJIK_S.text) + strtoint(ed_CARDSUN_S.text) + strtoint(ed_CARDJIRO_S.text);
         sCARDTOT_J := strtoint(ed_CARDSIN_J.text) + strtoint(ed_CARDJIK_J.text) + strtoint(ed_CARDSUN_J.text) + strtoint(ed_CARDJIRO_J.text);
         sCARDTOT_G := strtoint(ed_CARDSIN_G.text) + strtoint(ed_CARDJIK_G.text) + strtoint(ed_CARDSUN_G.text) + strtoint(ed_CARDJIRO_G.text);

          wQuery := TADOQuery.Create(Application);
          wQuery.Connection := GBDMS.ADOConnection1;
          wQuery.SQL.Clear;
           sString := ' UPDATE GBYRCARD '
              + ' SET     CARDSIN_S =  ' + trim(ed_CARDSIN_S.text) + ',      '
              +'          CARDSIN_J = ' + trim(ed_CARDSIN_J.text) + ',     '
              +'          CARDSIN_G = ' + trim(ed_CARDSIN_G.text) + ',     '
              +'          CARDJIK_S = ' + trim(ed_CARDJIK_S.text) + ',      '
              +'          CARDJIK_J = ' + trim(ed_CARDJIK_J.text) + ' ,     '
              +'          CARDJIK_G = ' + trim(ed_CARDJIK_G.text) + ',     '
              +'          CARDSUN_S = ' + trim(ed_CARDSUN_S.text) + ' ,      '
              +'          CARDSUN_J = ' + trim(ed_CARDSUN_J.text) + ' ,     '
              +'          CARDSUN_G = ' + trim(ed_CARDSUN_G.text) + ',     '
              +'          CARDJIRO_S = ' + trim(ed_CARDJIRO_S.text) + ',      '
              +'          CARDJIRO_J = ' + trim(ed_CARDJIRO_J.text) + ',     '
              +'          CARDJIRO_G = ' + trim(ed_CARDJIRO_G.text) + ',     '
              +'          CARDTOT_S  = ' + inttostr(sCARDTOT_S) + ' ,      '
              +'          CARDTOT_J =  ' + inttostr(sCARDTOT_J) + ',     '
              +'          CARDTOT_G =  ' + inttostr(sCARDTOT_G) + ' '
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
                  +' AND  SSN = ''' + trim(edt_SSN.text) + ''' ';

                  Memo1.text :='';
                  Memo1.text := sString;
                  wQuery.SQL.Text := sString;
                  wQuery.ExecSQL;
                  bbt_QueryClick(Sender);
end;


procedure TGB5207S.bbt_clearClick(Sender: TObject);
var
  i : Integer;
begin
    edt_SSN.text := '';
    edt_CRIPPLE_KB.text := '';
    edt_FAMLY_CD.text := '';
    //
    ed_CARDSIN_S.text := '';
    ed_CARDSIN_J.text := '' ;
    ed_CARDSIN_G.text := '';
    //직불카드
    ed_CARDJIK_S.text :='' ;
    ed_CARDJIK_J.text :='' ;
    ed_CARDJIK_G.text := '';
    //선불카드
    ed_CARDSUN_S.text :='' ;
    ed_CARDSUN_J.text :='';
    ed_CARDSUN_G.text := '';
    //지로
    ed_CARDJIRO_S.text :='';
    ed_CARDJIRO_J.text :='';
    ed_CARDJIRO_G.text := '';

    cbo_name.ItemIndex := -1;

    cbo_name.Enabled :=true;
    bbt_save.Enabled :=true;
    bbt_update.Enabled :=false;
end;
procedure TGB5207S.bbt_refreshClick(Sender: TObject);
begin
//신용카드
         if trim(ed_CARDSIN_S.text)='' then ed_CARDSIN_S.text := '0';
         if trim(ed_CARDSIN_J.text)='' then ed_CARDSIN_J.text := '0';
         ed_CARDSIN_G.text := inttostr(strtoint(ed_CARDSIN_S.text) - strtoint(ed_CARDSIN_J.text));
         //직불카드
         if trim(ed_CARDJIK_S.text)='' then ed_CARDJIK_S.text := '0';
         if trim(ed_CARDJIK_J.text)='' then ed_CARDJIK_J.text := '0';
         ed_CARDJIK_G.text := inttostr(strtoint(ed_CARDJIK_S.text) - strtoint(ed_CARDJIK_J.text));
         //선불카드
         if trim(ed_CARDSUN_S.text)='' then ed_CARDSUN_S.text := '0';
         if trim(ed_CARDSUN_J.text)='' then ed_CARDSUN_J.text := '0';
         ed_CARDSUN_G.text := inttostr(strtoint(ed_CARDSUN_S.text) - strtoint(ed_CARDSUN_J.text));
         //지로
         if trim(ed_CARDJIRO_S.text)='' then ed_CARDJIRO_S.text := '0';
         if trim(ed_CARDJIRO_J.text)='' then ed_CARDJIRO_J.text := '0';
         ed_CARDJIRO_G.text := inttostr(strtoint(ed_CARDJIRO_S.text) - strtoint(ed_CARDJIRO_J.text));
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
    if  trim(copy( cbo_name.text,Length(cbo_name.text)-2,1)) = 'Y' then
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

          ed_CARDSIN_S.text:=trim(CDSet1.FieldByName('CARDSIN_S').AsString);
          ed_CARDSIN_J.text:=trim(CDSet1.FieldByName('CARDSIN_J').AsString);
          ed_CARDSIN_G.text:=trim(CDSet1.FieldByName('CARDSIN_G').AsString);
          ed_CARDJIK_S.text:=trim(CDSet1.FieldByName('CARDJIK_S').AsString);
          ed_CARDJIK_J.text:=trim(CDSet1.FieldByName('CARDJIK_J').AsString);
          ed_CARDJIK_G.text:=trim(CDSet1.FieldByName('CARDJIK_G').AsString);
          ed_CARDSUN_S.text:=trim(CDSet1.FieldByName('CARDSUN_S').AsString);
          ed_CARDSUN_J.text:=trim(CDSet1.FieldByName('CARDSUN_J').AsString);
          ed_CARDSUN_G.text:=trim(CDSet1.FieldByName('CARDSUN_G').AsString);
          ed_CARDJIRO_S.text:=trim(CDSet1.FieldByName('CARDJIRO_S').AsString);
          ed_CARDJIRO_J.text:=trim(CDSet1.FieldByName('CARDJIRO_J').AsString);
          ed_CARDJIRO_G.text:=trim(CDSet1.FieldByName('CARDJIRO_G').AsString);


          cbo_name.Enabled :=false;
          bbt_save.Enabled :=false;
          bbt_update.Enabled :=true;
        end;
  except

  end;
end;

end.
