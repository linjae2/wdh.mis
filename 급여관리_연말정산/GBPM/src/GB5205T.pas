unit GB5205T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, Grids, DBGrids, ExtCtrls, Buttons, Mask,
  ComCtrls, NumEdit;

type
  TGB5205S = class(TForm)
    Panel1: TPanel;
    cbo_name: TComboBox;
    GroupBox1: TGroupBox;
    edt_FAMLY_CD: TEdit;
    edt_SSN: TEdit;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    CDSet1: TADOQuery;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    CDSet2: TADOQuery;
    Memo1: TMemo;
    edt_J_NM: TEdit;
    edt_CONTENT: TEdit;
    edt_J_NO: TMaskEdit;
    Panel2: TPanel;
    Panel9: TPanel;
    up_YR: TUpDown;
    edt_YEAR_DT: TEdit;
    edt_CRIPPLE_KB: TEdit;
    Panel3: TPanel;
    bbt_update: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_clear: TBitBtn;
    bbt_printlist: TBitBtn;
    bbt_save: TBitBtn;
    ed_id: TEdit;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    edt_MONEY: TNumEdit;
    edt_GUNSU: TNumEdit;
    Panel4: TPanel;
    ed_SSN: TEdit;
    Panel6: TPanel;
    Panel7: TPanel;
    ed_Jobtype: TEdit;
    ed_CostUnt: TEdit;
    Panel8: TPanel;
    ed_NM: TEdit;
    CDSet1ID: TStringField;
    CDSet1FAMLY_NM: TStringField;
    CDSet1FAMLY_CD: TStringField;
    CDSet1SSN: TStringField;
    CDSet1CRIPPLE_KB: TStringField;
    CDSet1J_NO: TStringField;
    CDSet1J_NM: TStringField;
    CDSet1GUNSU: TIntegerField;
    CDSet1J_MONEY: TBCDField;
    CDSet1CONTENT: TStringField;
    CDSet1CODNAME: TStringField;
    procedure Button1Click(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);

    procedure edt_YEAR_DTKeyPress(Sender: TObject; var Key: Char);
    procedure cbo_nameClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure bbt_updateClick(Sender: TObject);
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
  GB5205S: TGB5205S;

implementation

uses GB5200T, GBDMT, GB5205B;

{$R *.dfm}

procedure TGB5205S.Button1Click(Sender: TObject);
var
  sString : String;


begin
  Try
    Screen.Cursor := crHourGlass;
    //

    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := '   SELECT * '
              +' FROM GBYRMEDI '
              +' WHERE ID = ''' + trim(ed_id.Text) + '''';

    CDSet1.SQL.Text := sString;


    CDSet1.Open;


    CDSet2.Close;
    CDSet2.SQL.Clear;
    sString := '   SELECT FAMLY_NM, SSN, FAMLY_CD '
              +' FROM GAFAMLYT '
              +' WHERE ID = ''' + trim(ed_id.Text) + '''';

    CDSet2.SQL.Text := sString;


    CDSet2.Open;
    CDSet2.First;
    While Not CDSet2.EOF Do
       begin

         cbo_name.items.add(CDSet2.FieldByName('FAMLY_NM').AsString + '    ' + CDSet2.FieldByName('FAMLY_CD').AsString);
         CDSet2.Next;
       end;
       CDSet2.close;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGB5205S.bbt_QueryClick(Sender: TObject);

var
  sString : String;

begin
  Try
    Screen.Cursor := crHourGlass;
    //

    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := '   SELECT a.*,LEFT(b.CODNAME,8) as CODNAME '
              +' FROM GBYRMEDI a, CCCODEST b '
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

procedure TGB5205S.bbt_saveClick(Sender: TObject);
var
  sString : String;
  sFAMLY_CD2 : string;
  wQuery,ADOQuery  : TADOQuery;
begin
  wQuery := TADOQuery.Create(Application);
  wQuery.Connection := GBDMS.ADOConnection1;
  wQuery.SQL.Clear;

  ADOQuery:= TADOQuery.Create(Application);
  ADOQuery.Connection := GBDMS.ADOConnection1;
  ADOQuery.SQL.Clear;

  if Length(trim(edt_J_NO.text)) <> 12 then
    begin
      ShowMessage('사업자등록번호를 정확히 입력해 주세요.!');
      edt_J_NO.SetFocus;
      exit;
    end;

    try
        begin
         ADOQuery.Active := False;
         sString := ' SELECT  FAMLY_NM FROM GBYRMEDI '
            + ' where ID =''' + trim(ed_id.Text) + ''' '
            + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
            + '  and SSN = ''' + trim(edt_SSN.text) + ''' '
            + '  and J_NO = ''' + trim(edt_J_NO.text) + ''' ';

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
          (*
          case  strtoint(edt_FAMLY_CD.text) of
               1: sFAMLY_CD2 :=  '1';   //본인
               3,4,18,19,50,51,47 : sFAMLY_CD2 :=  '2';//부모
               10,11,12,13 : sFAMLY_CD2 :=  '2'; //배우자부모
               2,7 : sFAMLY_CD2 :=  '4';   //배우자
               5: sFAMLY_CD2 :=  '5';   //자
               20,22,30,32: sFAMLY_CD2 :=  '6';   //형제
          else
               sFAMLY_CD2 :=  '7'; //기타
          end;
          *)
          if edt_FAMLY_CD.text ='01' then
             sFAMLY_CD2 :=  '1'   //본인
             ELSE IF (trim(edt_FAMLY_CD.text) = '03') OR (trim(edt_FAMLY_CD.text) ='04') OR (trim(edt_FAMLY_CD.text) ='18') OR (trim(edt_FAMLY_CD.text) ='19') THEN
                  sFAMLY_CD2 :=  '2'//직계존속
                  ELSE IF (trim(edt_FAMLY_CD.text) = '50') OR (trim(edt_FAMLY_CD.text) ='51') OR (trim(edt_FAMLY_CD.text) ='54') OR (trim(edt_FAMLY_CD.text) ='55') THEN
                    sFAMLY_CD2 :=  '2'//직계존속
                    ELSE IF (trim(edt_FAMLY_CD.text) = '56') OR (trim(edt_FAMLY_CD.text) ='57') OR (trim(edt_FAMLY_CD.text) ='65') OR (trim(edt_FAMLY_CD.text) ='66') THEN
                     sFAMLY_CD2 :=  '2'//직계존속
                       ELSE IF (trim(edt_FAMLY_CD.text) = '78') OR (trim(edt_FAMLY_CD.text) ='79') OR (trim(edt_FAMLY_CD.text) ='65') OR (trim(edt_FAMLY_CD.text) ='A1') THEN
                          sFAMLY_CD2 :=  '2'//직계존속
                         ELSE IF (trim(edt_FAMLY_CD.text) = 'A2') OR (trim(edt_FAMLY_CD.text) ='A3') OR (trim(edt_FAMLY_CD.text) ='A4')  THEN
                          sFAMLY_CD2 :=  '2'//직계존속
             ELSE IF (trim(edt_FAMLY_CD.text) = '10') OR (trim(edt_FAMLY_CD.text) ='11') OR (trim(edt_FAMLY_CD.text) ='12') OR (trim(edt_FAMLY_CD.text) ='13') THEN
                  sFAMLY_CD2 :=  '3'//배우자직계존속
                  ELSE IF (trim(edt_FAMLY_CD.text) = '52') OR (trim(edt_FAMLY_CD.text) ='53') OR (trim(edt_FAMLY_CD.text) ='58') OR (trim(edt_FAMLY_CD.text) ='59') THEN
                      sFAMLY_CD2 :=  '3'
                       ELSE IF (trim(edt_FAMLY_CD.text) = 'A8') OR (trim(edt_FAMLY_CD.text) ='A9') THEN
                        sFAMLY_CD2 :=  '3'//배우자직계존속
             ELSE IF (trim(edt_FAMLY_CD.text) = '02') OR (trim(edt_FAMLY_CD.text) ='07') THEN
                  sFAMLY_CD2 :=  '4'  //배우자
             ELSE IF (trim(edt_FAMLY_CD.text) = '05') OR (trim(edt_FAMLY_CD.text) ='40') OR (trim(edt_FAMLY_CD.text) ='43') OR (trim(edt_FAMLY_CD.text) ='45') THEN
                  sFAMLY_CD2 :=  '5'  //직계비속
                  ELSE IF (trim(edt_FAMLY_CD.text) = '47') OR (trim(edt_FAMLY_CD.text) ='76') THEN
                  sFAMLY_CD2 :=  '5' //직계비속
             ELSE IF (trim(edt_FAMLY_CD.text) = '20') OR (trim(edt_FAMLY_CD.text) ='22') OR (trim(edt_FAMLY_CD.text) ='24') OR (trim(edt_FAMLY_CD.text) ='30') THEN
                  sFAMLY_CD2 :=  '6'//형제자매
                  ELSE IF (trim(edt_FAMLY_CD.text) = '32') OR (trim(edt_FAMLY_CD.text) ='34') OR (trim(edt_FAMLY_CD.text) ='80') OR (trim(edt_FAMLY_CD.text) ='81') THEN
                  sFAMLY_CD2 :=  '6'//형제자매
                  ELSE IF (trim(edt_FAMLY_CD.text) = '82') OR (trim(edt_FAMLY_CD.text) ='A5') OR (trim(edt_FAMLY_CD.text) ='A6') OR (trim(edt_FAMLY_CD.text) ='B1') THEN
                  sFAMLY_CD2 :=  '6'//형제자매
             ELSE
                  sFAMLY_CD2 :=  '7';//기타

          sString := 'INSERT INTO GBYRMEDI(   '
                           +'          ID	, '
                           +'          YEAR_DT 	, '
                           +'          FAMLY_NM,       '
                           +'          FAMLY_CD,      '
                           +'          FAMLY_CD2,      '
                           +'          SSN,      '
                           +'          CRIPPLE_KB,      '
                           +'          J_NO,     '
                           +'          J_NM,     '
                           +'          GUNSU,     '
                           +'          J_MONEY,     '
                           +'          CONTENT )    '
                           +' VALUES ( '
                           +'         ''' + trim(ed_id.Text) + ''' , '
                           +'         ''' + edt_YEAR_DT.text + ''' , '
                           +'         ''' + Trim(copy(cbo_name.text,1, 10)) + ''' , '
                           +'         ''' + trim(edt_FAMLY_CD.text) + ''' , '
                           +'         ''' + sFAMLY_CD2 + ''' , '
                           +'         ''' + trim(edt_SSN.text) + ''' , '
                           +'         ''' + trim(edt_CRIPPLE_KB.text) + ''' , '
                           +'         ''' + trim(edt_J_NO.text) + ''' , '
                           +'         ''' + trim(edt_J_NM.text) + ''' , '
                           +'         ' + FloatToStr(edt_GUNSU.value) + ' , '
                           +'         ' + FloatToStr(edt_MONEY.value) + ' , '
                           +'         ''' + trim(edt_CONTENT.text) + ''') ';
             Memo1.text :='';
             Memo1.text := sString;
             wQuery.SQL.Text := sString;
             wQuery.ExecSQL;
//             ShowMessage('저장하였습니다. !');
             bbt_QueryClick(Sender);
             bbt_clearClick(Sender);
        end
    except
         ShowMessage('저장에 실패하였습니다. !');
         wQuery.Destroy;
         Exit;
    end;

    cbo_name.SetFocus;
end;
procedure TGB5205S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
  wQuery  : TADOQuery;
begin
  wQuery:= TADOQuery.Create(Application);
  wQuery.Connection := GBDMS.ADOConnection1;
  wQuery.SQL.Clear;
  sString := 'DELETE   FROM GBYRMEDI '
                  +' WHERE  ID = ''' + trim(ed_id.text) + ''' '
                  +' AND  YEAR_DT	= '''+  Trim(edt_YEAR_DT.text) + ''' '
                  +' AND  SSN = ''' + trim(CDSet1.FieldByName('SSN').AsString) + ''' '
                  +' AND  J_NO	=''' + edt_J_NO.text + '''	';

   Memo1.text :='';
   Memo1.text := sString;
   wQuery.SQL.Text := sString;
   wQuery.ExecSQL;
   bbt_QueryClick(Sender);
   bbt_clearClick(Sender);
   cbo_name.SetFocus;
end;

procedure TGB5205S.bbt_clearClick(Sender: TObject);
var
  i : Integer;
begin


    edt_J_NO.text:='';
    edt_J_NM.text:='';
    edt_GUNSU.value:=0;
    edt_MONEY.value:=0;
    edt_CONTENT.text:='';

    cbo_name.Enabled :=true;
    edt_J_NO.Enabled :=true;
     bbt_save.Enabled :=true;
     bbt_update.Enabled :=false;
end;
procedure TGB5205S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5205S.Close;
end;


procedure TGB5205S.edt_YEAR_DTKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
     PostMessage(Handle, WM_keydown, VK_TAB, 0);
end;

procedure TGB5205S.cbo_nameClick(Sender: TObject);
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


procedure TGB5205S.DBGrid1DblClick(Sender: TObject);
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

          edt_J_NO.text:=trim(CDSet1.FieldByName('J_NO').AsString);
          edt_J_NM.text:=trim(CDSet1.FieldByName('J_NM').AsString);
          edt_GUNSU.value:=CDSet1.FieldByName('GUNSU').AsFloat;
          edt_MONEY.value:=CDSet1.FieldByName('J_MONEY').AsFloat;
          edt_CONTENT.text:=trim(CDSet1.FieldByName('CONTENT').AsString);
          cbo_name.Enabled :=false;
          edt_J_NO.Enabled :=false;
          bbt_save.Enabled :=false;
          bbt_update.Enabled :=true;
        end;
  except

  end;
end;

procedure TGB5205S.bbt_updateClick(Sender: TObject);
var
  sString : string;
  wQuery  : TADOQuery;
begin
  try
      begin
          wQuery := TADOQuery.Create(Application);
          wQuery.Connection := GBDMS.ADOConnection1;
          wQuery.SQL.Clear;
           sString := ' UPDATE GBYRMEDI '
              + ' SET J_NM = ''' + trim(edt_J_NM.text) + ''', '
              + '     GUNSU = ' + FloatToStr(edt_GUNSU.value) + ', '
              + '     J_MONEY = ' + FloatToStr(edt_MONEY.value) + ', '
              + '     CONTENT = ''' + trim(edt_CONTENT.text) + ''' '
              + ' where ID =''' + trim(ed_id.Text) + ''' '
              + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
              + '  and SSN = ''' + trim(edt_SSN.text) + ''' '
              + '  and J_NO = ''' + trim(edt_J_NO.text) + ''' ';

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

procedure TGB5205S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GB5205S := nil;
    Action := caFree;
end;

procedure TGB5205S.family_comboset;
var
  sString : String;


begin
  Try
    Screen.Cursor := crHourGlass;
    //cbo_name.items.add(copy(ed_NM.text + '         ',1,10) +  '|' + ed_SSN.text + '|'+ 'N'  + '|' + '01');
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
procedure TGB5205S.FormShow(Sender: TObject);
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

procedure TGB5205S.bbt_printlistClick(Sender: TObject);
var
  sString : String;

begin
  Try
    Screen.Cursor := crHourGlass;
    //

    GB5205R := TGB5205R.create(Application);

    GB5205R.rpt_YEAR_DT.Caption := edt_YEAR_DT.text;
    GB5205R.rpt_NM.Caption := ed_NM.text;
    GB5205R.rpt_NM2.Caption := ed_NM.text;
    GB5205R.rpt_SSN.Caption := copy(ed_SSN.text,1,6) + '-' + copy(ed_SSN.text,7,7);
    if length(GB5200S.dbed_ZIP.text) >3 then
      begin
          sString := '(' +  copy(GB5200S.dbed_ZIP.text,1,3) + '-' + copy(GB5200S.dbed_ZIP.text,4,3) +')   ';
          sString := sString + GB5200S.dbed_ADDR2.text +  GB5200S.dbed_ADDR.text ;
      end
    else
          sString := GB5200S.dbed_ADDR.text ;

    GB5205R.rpt_ADDR.Caption := sString;



    GB5205R.CDSet1.Close;
    GB5205R.CDSet1.Active :=true;
    GB5205R.CDSet1.SQL.Clear;
    sString := '   SELECT * '
              +' FROM GBYRMEDI  '
              +' WHERE ID = ''' + trim(ed_id.Text) + ''''
              +'   AND YEAR_DT = ''' + trim(edt_YEAR_DT.Text) + '''';

    GB5205R.CDSet1.SQL.Text := sString;

    Memo1.text :='';
        Memo1.text := sString;
    GB5205R.CDSet1.Open;

    Screen.Cursor := crDefault ;//모래시계끝
    GB5205R.QuickRep1.preview;
    GB5205R.Free;
  finally
    Screen.Cursor := crDefault;
  end;
end;

END.





