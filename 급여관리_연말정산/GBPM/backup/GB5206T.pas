unit GB5206T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Mask, StdCtrls, DB, ADODB, Buttons, Grids, DBGrids,
  ExtCtrls;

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
    ed_GIUE_MONEY: TEdit;
    ed_GIBU_NO: TMaskEdit;
    ed_GIBU_DATE: TDateTimePicker;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    ed_id: TEdit;
    Memo1: TMemo;
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_updateClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5206S: TGB5206S;

implementation

uses GBDMT;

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
         
       if trim(ed_GIUE_MONEY.text)='' then ed_GIUE_MONEY.text := '0';


         ADOQuery.Active := False;
         sString := ' SELECT  FAMLY_NM FROM GBYRGIBU'
            + ' where ID =''' + trim(ed_id.Text) + ''' '
            + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
           + '  and YEAR_DT = ''' + trim(ed_GIBU_NO.text) + ''' '
            + '  and GIBU_DATE = ''' + DateToStr(ed_GIBU_DATE.date) + ''' ';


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
          sString := 'INSERT INTO GBYRGIBU(   '
                           +'          ID	, '
                           +'          YEAR_DT 	, '
                           +'          GIBU_NO,      '
                           +'          GIBU_TYPE,     '
                           +'          GIBU_CODE,     '
                           +'          GIBU_DATE,      '
                           +'          GIVE_MONEY )     '
                           +' VALUES ( '
                           +'         ''' + trim(ed_id.Text) + ''' , '
                           +'         ''' + edt_YEAR_DT.text + ''' , '
                           +'         ' + trim(ed_GIBU_NO.text) + ' , '
                           +'         ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 2,1) + ''' , '
                           +'         ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 1,2) + ''' , '
                           +'         ''' + DateToStr(ed_GIBU_DATE.date) + ''' , '
                           +'         ' + trim(ed_GIUE_MONEY.text) + ')';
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
procedure TGB5206S.bbt_updateClick(Sender: TObject);
var
  sString : string;
  wQuery  : TADOQuery;

begin
  try
      begin
          if trim(ed_GIUE_MONEY.text)='' then ed_GIUE_MONEY.text := '0';

          wQuery := TADOQuery.Create(Application);
          wQuery.Connection := GBDMS.ADOConnection1;
          wQuery.SQL.Clear;
           sString := ' UPDATE GBYRGIBU'
              + ' SET     GIBU_TYPE =  ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 2,1) + ''' ,      '
              +'          GIBU_CODE = ''' + copy(cbo_GIVETYPE.text,Length(cbo_GIVETYPE.text) - 1,2) + ''' ,     '
              +'          GIBU_DATE = ''' + DateToStr(ed_GIBU_DATE.date) + ''',     '
              +'          GIVE_MONEY = ' + trim(ed_GIUE_MONEY.text) + '  '
             + ' where ID =''' + trim(ed_id.Text) + ''' '
             + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
             + '  and YEAR_DT = ''' + trim(ed_GIBU_NO.text) + ''' '
             + '  and SSN = ''' + DateToStr(ed_GIBU_DATE.date) + ''' ';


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

procedure TGB5206S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
  wQuery  : TADOQuery;
begin
  wQuery:= TADOQuery.Create(Application);
  wQuery.Connection := GBDMS.ADOConnection1;
  wQuery.SQL.Clear;
  sString := 'DELETE   FROM GBYRGIBU '
                   + '  and YEAR_DT = ''' + trim(edt_YEAR_DT.text) + ''' '
                   + '  and YEAR_DT = ''' + trim(ed_GIBU_NO.text) + ''' '
                   + '  and SSN = ''' + DateToStr(ed_GIBU_DATE.date) + ''' ';

                  Memo1.text :='';
                  Memo1.text := sString;
                  wQuery.SQL.Text := sString;
                  wQuery.ExecSQL;
                  bbt_QueryClick(Sender);
end;
procedure TGB5206S.bbt_clearClick(Sender: TObject);

begin
    
    cbo_GIVETYPE.ItemIndex := -1;
    ed_GIBU_NO.text :='' ;
    ed_GIUE_MONEY.text :='' ;

  

    cbo_GIVETYPE.Enabled :=true;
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
          sStr  := Copy(cbo_GIVETYPE.Items[k],Length(cbo_GIVETYPE.Items[k])-2, 1);
          (*
          if trim(sStr) = Trim(CDSet1.FieldByName(GIBU_TYPE).AsString) then
             begin
               cbo_GIVETYPE.ItemIndex := k;
              // exit;
             end;

         ed_GIBU_NO.text:=trim(CDSet1.FieldByName('GIBU_NO').AsString);
         ed_GIBU_DATE.date:=trim(CDSet1.FieldByName('GIBU_DATE').AsString);
         ed_GIUE_MONEY.text:=trim(CDSet1.FieldByName('GIUE_MONEY').AsString);

          cbo_name.Enabled :=false;
          bbt_save.Enabled :=false;
          bbt_update.Enabled :=true;
          *)
        end;
  except

  end;
end;
end.
