unit GB5206T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Mask, StdCtrls, DB, ADODB, Buttons, Grids, DBGrids,
  ExtCtrls, DBCtrls, NumEdit;

type
  TGB5206S = class(TForm)
    Panel2: TPanel;
    Panel9: TPanel;
    up_YR: TUpDown;
    edt_YEAR_DT: TEdit;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    bbt_update: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_clear: TBitBtn;
    bbt_printlist: TBitBtn;
    bbt_save: TBitBtn;
    CDSet1: TADOQuery;
    DS1: TDataSource;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cbo_GIVETYPE: TComboBox;
    ed_GIBU_NO: TMaskEdit;
    ed_GIBU_DATE: TDateTimePicker;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    ed_GIBU_MONEY: TNumEdit;
    Panel4: TPanel;
    ed_id: TEdit;
    Panel8: TPanel;
    ed_NM: TEdit;
    ed_SSN: TEdit;
    ed_CostUnt: TEdit;
    Panel7: TPanel;
    ed_Jobtype: TEdit;
    Panel6: TPanel;
    CDSet1ID: TStringField;
    CDSet1YEAR_DT: TStringField;
    CDSet1GIBU_NO: TStringField;
    CDSet1GIBU_TYPE: TStringField;
    CDSet1GIBU_CODE: TStringField;
    CDSet1GIBU_DATE: TStringField;
    CDSet1GIBU_MONEY: TBCDField;
    CDSet1DISP_TYPE: TStringField;
    Memo1: TMemo;
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_updateClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_printlistClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5206S: TGB5206S;

implementation

uses GBDMT,mUtils, GB5200T, GB5206B;

{$R *.dfm}

procedure TGB5206S.bbt_QueryClick(Sender: TObject);
var
  sString : String;

begin
  Try
    Screen.Cursor := crHourGlass;
    //

    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := '   SELECT * '
              +' FROM GBYRGIBU '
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
procedure TGB5206S.bbt_saveClick(Sender: TObject);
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

    try
        begin
            ADOQuery.Active := False;
            sString := ' SELECT  ID FROM GBYRGIBU'
               + ' where ID =''' + trim(ed_id.Text) + ''' '
               + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
               + '  and GIBU_NO = ''' + trim(ed_GIBU_NO.text) + ''' '
               + '  and GIBU_TYPE = ''' + trim(copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 3,1)) + ''' '
               + '  and GIBU_DATE = ''' + DateToStr2(ed_GIBU_DATE.date) + ''' ';


             ADOQuery.SQL.Text := sString;
             Memo1.text :='';
             Memo1.text := sString;
             ADOQuery.Active := True;
             if  ADOQuery.RecordCount < 1 then
               begin


                 sString := 'INSERT INTO GBYRGIBU(   '
                                +'          ID	, '
                                +'          YEAR_DT 	, '
                                +'          GIBU_NO,      '
                                +'          GIBU_TYPE,    '
                                +'          GIBU_CODE,    '
                                +'          GIBU_DATE,    '
                                +'          GIBU_MONEY )  '
                                +' VALUES ( '
                                +'         ''' + trim(ed_id.Text) + ''' , '
                                +'         ''' + edt_YEAR_DT.text + ''' , '
                                +'         ''' + trim(ed_GIBU_NO.text) + ''' , '
                                +'         ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 3,1) + ''' , '
                                +'         ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 1,2) + ''' , '
                                +'         ''' + stringreplace(DateToStr(ed_GIBU_DATE.date),'-','',[rfreplaceAll]) + ''' , '
                                +'         ' + FloatToStr(ed_GIBU_MONEY.value) + ')';
                                Memo1.text :='';
                                Memo1.text := sString;
                                wQuery.SQL.Text := sString;
                                wQuery.ExecSQL;
//                                ShowMessage('저장하였습니다. !');
               end
            else
               begin

                   sString := ' UPDATE GBYRGIBU'
                      +'  SET     GIBU_CODE = ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 1,2) + ''' ,     '
                      +'          GIBU_MONEY = ' + FloatToStr(ed_GIBU_MONEY.value) + '  '
                      + ' where ID =''' + trim(ed_id.Text) + ''' '
                      + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
                      + '  and GIBU_NO = ''' + trim(ed_GIBU_NO.text) + ''' '
                      + '  AND GIBU_TYPE =  ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 3,1) + '''     '
                      + '  and GIBU_DATE = ''' + DateToStr2(ed_GIBU_DATE.date) + ''' ';

                  Memo1.text :='';
                  Memo1.text := sString;
                  wQuery.SQL.Text := sString;
                  wQuery.ExecSQL;
                  ShowMessage('수정하였습니다. !');
               end;

            ADOQuery.Destroy;
        end
    except
         ShowMessage('저장에 실패하였습니다. !');
         wQuery.Destroy;
         Exit;
    end;
    bbt_QueryClick(Sender);
    bbt_clearClick(Sender);
    ed_GIBU_NO.SetFocus;

end;
procedure TGB5206S.bbt_updateClick(Sender: TObject);
var
  sString : string;
  wQuery  : TADOQuery;

begin
  try
      begin

          wQuery := TADOQuery.Create(Application);
          wQuery.Connection := GBDMS.ADOConnection1;
          wQuery.SQL.Clear;
           sString := ' UPDATE GBYRGIBU'
              + ' SET     GIBU_TYPE =  ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 3,1) + ''' ,      '
              +'          GIBU_CODE = ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 1,2) + ''' ,     '
              +'          GIBU_DATE = ''' + DateToStr2(ed_GIBU_DATE.date) + ''',     '
              +'          GIBU_MONEY = ' + FloatToStr(ed_GIBU_MONEY.value) + '  '
              + ' where ID =''' + trim(ed_id.Text) + ''' '
              + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
              + '  and GIBU_NO = ''' + trim(ed_GIBU_NO.text) + ''' '
              + '  and GIBU_DATE = ''' + dateTostr2(ed_GIBU_DATE.date) + ''' ';


          Memo1.text :='';
          Memo1.text := sString;
          wQuery.SQL.Text := sString;
          wQuery.ExecSQL;
          ShowMessage('수정하였습니다. !');
      end;
      bbt_clearClick(Sender);
      ed_GIBU_NO.SetFocus;
   except
   end;
end;

procedure TGB5206S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
  wQuery  : TADOQuery;
begin
  wQuery:= TADOQuery.Create(Application);
  wQuery.Connection := GBDMS.ADOConnection1;
  wQuery.SQL.Clear;
  sString := 'DELETE   FROM GBYRGIBU '
                   + ' where ID =''' + trim(ed_id.Text) + ''' '
                   + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
                   + '  and GIBU_NO = ''' + trim(ed_GIBU_NO.text) + ''' '
                   + '  and GIBU_TYPE = ''' + trim(copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 3,1)) + ''' '
                   + '  and GIBU_DATE = ''' + dateTostr2(ed_GIBU_DATE.date) + ''' ';

     Memo1.text :='';
     Memo1.text := sString;
     wQuery.SQL.Text := sString;
     wQuery.ExecSQL;
     bbt_QueryClick(Sender);
     bbt_clearClick(Sender);
    ed_GIBU_NO.SetFocus;
end;
procedure TGB5206S.bbt_clearClick(Sender: TObject);

begin

    
    ed_GIBU_NO.text :='' ;
    ed_GIBU_MONEY.value :=0 ;

  
    ed_GIBU_NO.Enabled :=true;
    bbt_save.Enabled :=true;
    bbt_update.Enabled :=false;
end;
procedure TGB5206S.DBGrid1DblClick(Sender: TObject);
var
  k : integer;
  sStr : String;
begin
  Try


        FOR k := 0 to cbo_GIVETYPE.Items.Count -1 do
        begin
          sStr  := Copy(cbo_GIVETYPE.Items[k],Length(cbo_GIVETYPE.Items[k])-3, 1);

          if trim(sStr) = Trim(CDSet1.FieldByName('GIBU_TYPE').AsString) then
             begin
               cbo_GIVETYPE.ItemIndex := k;
              // exit;
             end;

         ed_GIBU_NO.text:=trim(CDSet1.FieldByName('GIBU_NO').AsString);
         ed_GIBU_DATE.date:=StrToDate2(CDSet1.FieldByName('GIBU_DATE').AsString);
         ed_GIBU_MONEY.value:=CDSet1.FieldByName('GIBU_MONEY').AsFloat;

          ed_GIBU_NO.Enabled :=false;
          bbt_update.Enabled :=true;

        end;
  except

  end;
end;
procedure TGB5206S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5206S.Close;
end;
procedure TGB5206S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GB5206S := nil;
    Action := caFree;
end;
procedure TGB5206S.FormShow(Sender: TObject);
begin
  edt_YEAR_DT.text := copy(datetostr(GB5200S.dtp_DT.Date),1,4);
  ed_ID.Text :=       GB5200S.ed_id.Text;
  ed_NM.Text :=       GB5200S.dbed_NM.Text;
  ed_SSN.Text :=      GB5200S.dbed_SSN.Text;
  ed_Jobtype.Text :=  GB5200S.dbed_Jobtype.Text;
  ed_CostUnt.Text :=  GB5200S.dbed_CostUnt.Text;
  bbt_QueryClick(Sender);
  ed_GIBU_NO.SetFocus;
end;

procedure TGB5206S.bbt_printlistClick(Sender: TObject);
var
  sString : String;

begin
  Try
    Screen.Cursor := crHourGlass;
    //

    GB5206R := TGB5206R.create(Application);

    GB5206R.rpt_NM.Caption := ed_NM.text;
    GB5206R.rpt_NM2.Caption := ed_NM.text;
    GB5206R.rpt_SSN.Caption := copy(ed_SSN.text,1,6) + '-' + copy(ed_SSN.text,7,7);



    GB5206R.CDSet1.Close;
    GB5206R.CDSet1.Active :=true;
    GB5206R.CDSet1.SQL.Clear;
    sString := '   SELECT * '
              +' FROM GBYRGIBU  '
              +' WHERE ID = ''' + trim(ed_id.Text) + ''''
              +'   AND YEAR_DT = ''' + trim(edt_YEAR_DT.Text) + '''';

    GB5206R.CDSet1.SQL.Text := sString;

    Memo1.text :='';
        Memo1.text := sString;
    GB5206R.CDSet1.Open;

    Screen.Cursor := crDefault ;//모래시계끝
    GB5206R.QuickRep1.preview;
    GB5206R.Free;
  finally
    Screen.Cursor := crDefault;
  end;
end;
procedure TGB5206S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if CDSet1GIBU_TYPE.value = 'A' then
       CDSet1DISP_TYPE.value :='법정기부금'
  else if CDSet1GIBU_TYPE.value = 'B' then
       CDSet1DISP_TYPE.value :='조특법 73'
  else if CDSet1GIBU_TYPE.value = 'C' then
       CDSet1DISP_TYPE.value :='정치자금'
  else if CDSet1GIBU_TYPE.value = 'D' then
       CDSet1DISP_TYPE.value :='지정기부금'
  else if CDSet1GIBU_TYPE.value = 'E' then
       CDSet1DISP_TYPE.value :='종교단체기부금'
  else if CDSet1GIBU_TYPE.value = 'F' then
       CDSet1DISP_TYPE.value :='우리사주조합기부금'
  else
       CDSet1DISP_TYPE.value :='기타기부금' ;


end;

end.
