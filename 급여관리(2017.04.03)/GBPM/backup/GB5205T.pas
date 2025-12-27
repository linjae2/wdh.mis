unit GB5205T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, Grids, DBGrids, ExtCtrls, Buttons, Mask,
  ComCtrls;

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
    edt_GUNSU: TEdit;
    edt_MONEY: TEdit;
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
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);

    procedure edt_YEAR_DTKeyPress(Sender: TObject; var Key: Char);
    procedure cbo_nameClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure bbt_updateClick(Sender: TObject);


  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5205S: TGB5205S;

implementation

uses GB5200T, GBDMT;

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

procedure TGB5205S.FormShow(Sender: TObject);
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

procedure TGB5205S.bbt_QueryClick(Sender: TObject);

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
              +' WHERE ID = ''' + trim(ed_id.Text) + ''''
              +'  AND YEAR_DT = ''' + trim(edt_YEAR_DT.Text) + '''';

    CDSet1.SQL.Text := sString;


    CDSet1.Open;


  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGB5205S.bbt_saveClick(Sender: TObject);
var
  sString : String;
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
         if trim(edt_MONEY.text)='' then edt_MONEY.text := '0';
         if trim(edt_GUNSU.text)='' then edt_GUNSU.text := '0';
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
          sString := 'INSERT INTO GBYRMEDI(   '
                           +'          ID	, '
                           +'          YEAR_DT 	, '
                           +'          FAMLY_NM,       '
                           +'          FAMLY_CD,      '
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
                           +'         ''' + trim(edt_SSN.text) + ''' , '
                           +'         ''' + trim(edt_CRIPPLE_KB.text) + ''' , '
                           +'         ''' + trim(edt_J_NO.text) + ''' , '
                           +'         ''' + trim(edt_J_NM.text) + ''' , '
                           +'         ' + trim(edt_GUNSU.text) + ' , '
                           +'         ' + trim(edt_MONEY.text) + ' , '
                           +'         ''' + trim(edt_CONTENT.text) + ''') ';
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
                  +' AND  SSN = ''' + trim(edt_SSN.text) + ''' '
                  +' AND  J_NO	=''' + edt_J_NO.text + '''	';

                  Memo1.text :='';
                  Memo1.text := sString;
                  wQuery.SQL.Text := sString;
                  wQuery.ExecSQL;
                  bbt_QueryClick(Sender);
end;

procedure TGB5205S.bbt_clearClick(Sender: TObject);
var
  i : Integer;
begin
    cbo_name.ItemIndex := -1;
    edt_SSN.text := '';
    edt_CRIPPLE_KB.text := '';
    edt_FAMLY_CD.text := '';
    edt_J_NO.text:='';
    edt_J_NM.text:='';
    edt_GUNSU.text:='';
    edt_MONEY.text:='';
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
    if  trim(copy( cbo_name.text,Length(cbo_name.text)-2,1)) = 'Y' then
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
          edt_GUNSU.text:=trim(CDSet1.FieldByName('GUNSU').AsString);
          edt_MONEY.text:=trim(CDSet1.FieldByName('J_MONEY').AsString);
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
          if trim(edt_MONEY.text)='' then edt_MONEY.text := '0';
          if trim(edt_GUNSU.text)='' then edt_GUNSU.text := '0';
          wQuery := TADOQuery.Create(Application);
          wQuery.Connection := GBDMS.ADOConnection1;
          wQuery.SQL.Clear;
           sString := ' UPDATE GBYRMEDI '
              + ' SET J_NM = ''' + trim(edt_J_NM.text) + ''', '
              + '     GUNSU = ' + trim(edt_GUNSU.text) + ', '
              + '     J_MONEY = ' + trim(edt_MONEY.text) + ', '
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

end.
