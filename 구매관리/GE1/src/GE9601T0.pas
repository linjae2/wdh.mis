unit GE9601T0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, ComCtrls, StdCtrls, Buttons,
  ExtCtrls, Spin,ADODB, AdvObj;

type
  TGE9601S = class(TForm)
    Panel2: TPanel;
    gbox_RqPrd: TGroupBox;
    Label4: TLabel;
    Bbt_Query: TBitBtn;
    Bbt_save: TBitBtn;
    btn_close: TBitBtn;
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Panel36: TPanel;
    StringGrid1: TAdvColumnGrid;
    Panel1: TPanel;
    spYear2: TSpinEdit;
    StringGrid2: TAdvColumnGrid;
    Panel3: TPanel;
    Panel4: TPanel;
    TabSheet2: TTabSheet;
    Panel5: TPanel;
    Panel6: TPanel;
    GroupBox1: TGroupBox;
    StringGrid3: TAdvColumnGrid;
    GroupBox2: TGroupBox;
    ed_code: TEdit;
    Panel7: TPanel;
    btn_codesave: TBitBtn;
    btn_search: TBitBtn;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    ed_code1: TEdit;
    btn_codesave1: TBitBtn;
    Panel8: TPanel;
    btn_search1: TBitBtn;
    StringGrid4: TAdvColumnGrid;
    procedure FormShow(Sender: TObject);
    procedure Bbt_QueryClick(Sender: TObject);
    procedure btn_closeClick(Sender: TObject);
    procedure Bbt_saveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure btn_searchClick(Sender: TObject);
    procedure btn_codesaveClick(Sender: TObject);
    procedure btn_search1Click(Sender: TObject);
    procedure btn_codesave1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE9601S: TGE9601S;

implementation

uses DBT0;

{$R *.dfm}

procedure TGE9601S.FormShow(Sender: TObject);
begin
 spYear2.Text:= copy(DateTostr(date),1,4);
 btn_searchClick(Sender);
 btn_search1Click(Sender);
end;

procedure TGE9601S.Bbt_QueryClick(Sender: TObject);
var
v_from, v_to,v_NextYear :string;
i,j:integer;
AQuery,BQuery: TADOQuery;
begin
  StringGrid1.row:=0;
  StringGrid1.RowCount:=1;

  StringGrid2.row:=0;
  StringGrid2.RowCount:=1;

 v_from     :=  spYear2.Text +'-01-01';
 v_to       :=  spYear2.Text +'-12-31';
 v_NextYear :=  IntToStr(StrToInt(spYear2.Text)+1) +'-01-01';

 Panel3.Caption :=  v_from+' ~ '+ v_to+' 재고 조회' ;
 Panel4.Caption :=  spYear2.Text+' 년 이월재고 ' ;

 //1.이월재고값이 생성된것이 있는지 확인한후 있으면 뿌려준다.-start
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := DM0.ADOConnection1;

    With BQuery Do Begin
    Close;
     SQL.Clear;
     SQl.Add('select a.goldcode, b.goldname                                               ');
     SQl.Add('      ,sum(a.inqty) + sum(a.retqty) - sum(a.outqty) + sum(a.modfqty) ja     ');
     SQl.Add('from jmis.dbo.goldmngr a ,jmis.dbo.goldmast b                               ');
     SQl.Add('where a.goldcode = b.goldcode                                               ');
     SQl.Add('  and iodate  =''' + v_NextYear+ '''                                        ');
     SQl.Add('  and  iotype = ''0''                                                       ');
     SQl.Add('group by a.goldcode, b.goldname                                             ');
    Open;

    first;

     if BQuery.RecordCount <= 0 then
      begin
      StringGrid2.row:=0;
      StringGrid2.RowCount:=1;
      end
     else
      StringGrid2.RowCount :=  1;

     j :=1 ;
     If BQuery.RecordCount > 0 Then
     Repeat
        StringGrid2.RowCount:=StringGrid2.RowCount + 1;
        StringGrid2.Cells[ 0,StringGrid2.RowCount-1] := IntToStr(j);
        StringGrid2.Cells[ 1,StringGrid2.RowCount-1] := BQuery.FieldByName('goldcode').AsString;
        StringGrid2.Cells[ 2,StringGrid2.RowCount-1] := BQuery.FieldByName('goldname').AsString;
        StringGrid2.Cells[ 3,StringGrid2.RowCount-1] := FloatToStr(BQuery.FieldByName('ja').AsFloat);
        inc(j);
        BQuery.Next;
      Until BQuery.Eof;
      END;
      BQuery.Close;
      BQuery.Free;

 //1.이월재고값이 생성된것이 있는지 확인한후 있으면 뿌려준다.-end
  IF j > 1 THEN
  BEGIN
  showmessage(v_NextYear+' 일자로 이월재고분이 이미 생성되어 있습니다.');
  exit;
  END;

 //2.1에서 확인결과 생성된것이 없으면 생성할 값들을 조회한다-start
 IF j =1 THEN
 BEGIN
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := DM0.ADOConnection1;

    With AQuery Do Begin
    Close;
     SQL.Clear;
     SQl.Add('select a.goldcode, b.goldname                                               ');
     SQl.Add('      ,sum(a.inqty) + sum(a.retqty) - sum(a.outqty) + sum(a.modfqty) ja     ');
     SQl.Add('from jmis.dbo.goldmngr a ,jmis.dbo.goldmast b                               ');
     SQl.Add('where a.goldcode = b.goldcode                                               ');
     SQl.Add('  and iodate >=''' + v_from+ '''                                            ');
     SQl.Add('  and iodate <=''' + v_to  + '''                                            ');
     SQl.Add('group by a.goldcode, b.goldname                                             ');
    Open;

    first;

     if AQuery.RecordCount <= 0 then
      begin
      showmessage('자료가 없습니다');
      StringGrid1.row:=0;
      StringGrid1.RowCount:=1;
      end
     else
      StringGrid1.RowCount :=  1;

     i :=1 ;
     If AQuery.RecordCount > 0 Then
     Repeat
        StringGrid1.RowCount:=StringGrid1.RowCount + 1;
        StringGrid1.Cells[ 0,StringGrid1.RowCount-1] := IntToStr(i);
        StringGrid1.Cells[ 1,StringGrid1.RowCount-1] := AQuery.FieldByName('goldcode').AsString;
        StringGrid1.Cells[ 2,StringGrid1.RowCount-1] := AQuery.FieldByName('goldname').AsString;
        StringGrid1.Cells[ 3,StringGrid1.RowCount-1] := FloatToStr(AQuery.FieldByName('ja').AsFloat);
        inc(i);
        AQuery.Next;
      Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
  END;
 //2.1에서 확인결과 생성된것이 없으면 생성할 값들을 조회한다-end

end;

procedure TGE9601S.btn_closeClick(Sender: TObject);
begin
 Close;
end;

procedure TGE9601S.Bbt_saveClick(Sender: TObject);
var
v_from, v_to,v_NextY,v_NextYear :string;
AQuery,BQuery: TADOQuery;
i ,j: integer ;
begin
 v_from     :=  spYear2.Text +'-01-01';//DateToStr2(Date) ;
 v_to       :=  spYear2.Text +'-12-31';//DateToStr2(Date) ;
 v_NextY    :=  spYear2.Text +'년 이월재고'  ;
 v_NextYear :=  IntToStr(StrToInt(spYear2.Text)+1) +'-01-01';

 Panel3.Caption :=  v_from+' ~ '+ v_to+' 재고 조회' ;
 Panel4.Caption :=  spYear2.Text+' 년 이월재고 ' ;


 FOR i := 1 to StringGrid1.RowCount-1 do
  BEGIN
   IF  StringGrid1.Cells[0,i]  <> '' THEN
    BEGIN

    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := DM0.ADOConnection1;

     With AQuery do
     Begin
         Close;
         sqL.Clear;
         SqL.Add(' IF NOT EXISTS  (                             ');
         sqL.Add('    SELECT  goldcode                          ');
         sqL.Add('      FROM  goldmngr                          ');
         sqL.Add('     WHERE iodate = '''+ v_NextYear + '''     ');
         sqL.Add('       AND iotype = ''0''                     ');
         sqL.Add('       AND goldcode =''' + StringGrid1.Cells[ 1, i]  + ''' )     ');
         sqL.Add(' Begin                                        ');
         sqL.Add(' INSERT INTO goldmngr ( iodate                ');
         sqL.Add('                       ,serial                ');
         sqL.Add('                       ,goldcode              ');
         sqL.Add('                       ,iotype                ');
         sqL.Add('                       ,inqty                 ');
         sqL.Add('                       ,retqty                ');
         sqL.Add('                       ,reqqty                ');
         sqL.Add('                       ,outqty                ');
         sqL.Add('                       ,modfqty               ');
         sqL.Add('                       ,remark)               ');
         sqL.Add('     VALUES (   ''' + v_NextYear + '''                ');
         sqL.Add('              ,  :v_serial                            ');
         sqL.Add('              , ''' + StringGrid1.Cells[ 1, i]  + ''' ');
         sqL.Add('              , ''0''                                 ');
         sqL.Add('              , :v_inqty                              ');
         sqL.Add('              , 0                    ');
         sqL.Add('              , 0                    ');
         sqL.Add('              , 0                    ');
         sqL.Add('              , 0                    ');
         sqL.Add('              ,''' + v_NextY + ''' ) ');
         sqL.Add('     RETURN                         ');
         sqL.Add('  End                               ');
         sqL.Add('  ELSE BEGIN                        ');
         sqL.Add('   UPDATE  goldmngr                 ');
         sqL.Add('   SET     inqty    = :v_inqty1     ');
         sqL.Add('     WHERE iodate = '''+ v_NextYear + '''     ');
         sqL.Add('       AND iotype = ''0''                     ');
         sqL.Add('       AND goldcode =''' + StringGrid1.Cells[ 1, i]  + ''' ');
         sqL.Add('  RETURN                                                   ');
         sqL.Add(' End                                                       ');

         if  StringGrid1.Cells[ 3, i]  = ''  then
             StringGrid1.Cells[ 3, i] := '0' ;
         Parameters.ParamByName('v_serial').Value   := StrToInt( StringGrid1.Cells[ 0, i]);
         Parameters.ParamByName('v_inqty').Value    := StrToFloat( StringGrid1.Cells[ 3, i]);
         Parameters.ParamByName('v_inqty1').Value   := StrToFloat( StringGrid1.Cells[ 3, i]);
        ExecSQL;
      End;
    AQuery.Close;
    AQuery.Free;
    END;
 END;

 //이월재고값이 생성된것이 있는지 확인한후 있으면 뿌려준다.-start
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := DM0.ADOConnection1;

    With BQuery Do Begin
    Close;
     SQL.Clear;
     SQl.Add('select a.goldcode, b.goldname                                               ');
     SQl.Add('      ,sum(a.inqty) + sum(a.retqty) - sum(a.outqty) + sum(a.modfqty) ja     ');
     SQl.Add('from jmis.dbo.goldmngr a ,jmis.dbo.goldmast b                               ');
     SQl.Add('where a.goldcode = b.goldcode                                               ');
     SQl.Add('  and iodate  =''' + v_NextYear+ '''                                        ');
     SQl.Add('  and  iotype = ''0''                                                       ');
     SQl.Add('group by a.goldcode, b.goldname                                             ');
    Open;

    first;

     if BQuery.RecordCount <= 0 then
      begin
      StringGrid2.row:=0;
      StringGrid2.RowCount:=1;
      end
     else
      StringGrid2.RowCount :=  1;

     j :=1 ;
     If BQuery.RecordCount > 0 Then
     Repeat
        StringGrid2.RowCount:=StringGrid2.RowCount + 1;
        StringGrid2.Cells[ 0,StringGrid2.RowCount-1] := IntToStr(j);
        StringGrid2.Cells[ 1,StringGrid2.RowCount-1] := BQuery.FieldByName('goldcode').AsString;
        StringGrid2.Cells[ 2,StringGrid2.RowCount-1] := BQuery.FieldByName('goldname').AsString;
        StringGrid2.Cells[ 3,StringGrid2.RowCount-1] := FloatToStr(BQuery.FieldByName('ja').AsFloat);
        inc(j);
        BQuery.Next;
      Until BQuery.Eof;
      END;
      BQuery.Close;
      BQuery.Free;

 //이월재고값이 생성된것이 있는지 확인한후 있으면 뿌려준다.-end


end;

procedure TGE9601S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Action := caFree;
end;

procedure TGE9601S.FormDestroy(Sender: TObject);
begin
 GE9601S := nil;
end;

procedure TGE9601S.btn_searchClick(Sender: TObject);
var
BQuery: TADOQuery;
j:integer;
begin
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := DM0.ADOConnection1;

    With BQuery Do Begin
    Close;
     SQL.Clear;
     SQl.Add('select goldcode, goldname ');
     SQl.Add('from jmis.dbo.goldmast    ');
    Open;

    first;

     if BQuery.RecordCount <= 0 then
      begin
      StringGrid3.row:=0;
      StringGrid3.RowCount:=1;
      end
     else
      StringGrid3.RowCount :=  1;

     j :=1 ;
     If BQuery.RecordCount > 0 Then
     Repeat
        StringGrid3.RowCount:=StringGrid3.RowCount + 1;
        StringGrid3.Cells[ 0,StringGrid3.RowCount-1] := IntToStr(j);
        StringGrid3.Cells[ 1,StringGrid3.RowCount-1] := BQuery.FieldByName('goldcode').AsString;
        StringGrid3.Cells[ 2,StringGrid3.RowCount-1] := BQuery.FieldByName('goldname').AsString;
        inc(j);
        BQuery.Next;
      Until BQuery.Eof;
      END;
      BQuery.Close;
      BQuery.Free;


end;

procedure TGE9601S.btn_codesaveClick(Sender: TObject);
var
AQuery,BQuery: TADOQuery;
j :integer;
s_goldcode,s_goldname :string;
begin
//1.신규로 입력할 코드명을 확인한다-start
  IF trim(ed_code.Text) ='' THEN
  BEGIN
  showmessage('새로 입력할 골드명이 없습니다. 골드명을 입력하세요!');
  exit;
  END;

  s_goldname := trim(ed_code.Text);
//1.신규로 입력할 코드명을 확인한다-end

  if MessageDlg(s_goldname+'로 골드 추가하시겠습니까? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
  begin
   exit;
  end;
//2.등록된 코드들 중에 max번호를 구한다.-start
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := DM0.ADOConnection1;

     With BQuery do
     Begin
         Close;
         sqL.Clear;
         sqL.Add('select  max(goldcode) goldcode ');
         sqL.Add(' from  jmis.dbo.goldmast       ');
     Open;
     first;
     s_goldcode := BQuery.FieldByName('goldcode').AsString;
     End;
    BQuery.Close;
    BQuery.Free;

   If (StrToInt(s_goldcode) + 1 ) < 10 Then
    s_goldcode :='0'+ IntToStr(StrToInt(s_goldcode) + 1 )
   else
    s_goldcode :=IntToStr(StrToInt(s_goldcode) + 1 ) ;
//2.등록된 코드들 중에 max번호를 구한다.-end


//3.위에서 구한 값으로 신규코드를 입력한다.-start
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := DM0.ADOConnection1;

     With AQuery do
     Begin
         Close;
         sqL.Clear;
         sqL.Add(' INSERT INTO goldmast ( goldcode    ');
         sqL.Add('                       ,goldname    ');
         sqL.Add('                       ,stock)      ');
         sqL.Add('     VALUES (   '''+s_goldcode+'''  ');
         sqL.Add('              , '''+s_goldname+'''  ');
         sqL.Add('              , 0 )                 ');

        ExecSQL;
      End;
    AQuery.Close;
    AQuery.Free;
//3.위에서 구한 값으로 신규코드를 입력한다.-end

  ed_code.Text :='';
  showmessage('등록되었습니다!');
  btn_searchClick(sender);
end;

procedure TGE9601S.btn_search1Click(Sender: TObject);
var
BQuery: TADOQuery;
j:integer;
begin
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := DM0.ADOConnection1;

    With BQuery Do Begin
    Close;
     SQL.Clear;
     SQl.Add('select corpcode, corpname ');
     SQl.Add('from jmis.dbo.goldcorp    ');
    Open;

    first;

     if BQuery.RecordCount <= 0 then
      begin
      StringGrid4.row:=0;
      StringGrid4.RowCount:=1;
      end
     else
      StringGrid4.RowCount :=  1;

     j :=1 ;
     If BQuery.RecordCount > 0 Then
     Repeat
        StringGrid4.RowCount:=StringGrid4.RowCount + 1;
        StringGrid4.Cells[ 0,StringGrid4.RowCount-1] := IntToStr(j);
        StringGrid4.Cells[ 1,StringGrid4.RowCount-1] := BQuery.FieldByName('corpcode').AsString;
        StringGrid4.Cells[ 2,StringGrid4.RowCount-1] := BQuery.FieldByName('corpname').AsString;
        inc(j);
        BQuery.Next;
      Until BQuery.Eof;
      END;
      BQuery.Close;
      BQuery.Free;

end;

procedure TGE9601S.btn_codesave1Click(Sender: TObject);
var
AQuery,BQuery: TADOQuery;
j :integer;
s_corpcode,s_corpname :string;
begin
//1.신규로 입력할 코드명을 확인한다-start
  IF trim(ed_code1.Text) ='' THEN
  BEGIN
  showmessage('새로 입력할 기공소가 없습니다.  기공소를 입력하세요!');
  exit;
  END;

  s_corpname := trim(ed_code1.Text);
//1.신규로 입력할 코드명을 확인한다-end

  if MessageDlg(s_corpname+'로 기공소 추가하시겠습니까? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
  begin
   exit;
  end;
//2.등록된 코드들 중에 max번호를 구한다.-start
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := DM0.ADOConnection1;

     With BQuery do
     Begin
         Close;
         sqL.Clear;
         sqL.Add('select  max(corpcode) corpcode ');
         sqL.Add(' from  jmis.dbo.goldcorp       ');
         sqL.Add('where  corpcode <>''99''       ');
     Open;
     first;
     s_corpcode := BQuery.FieldByName('corpcode').AsString;
     End;
    BQuery.Close;
    BQuery.Free;

   If (StrToInt(s_corpcode) + 1 ) < 10 Then
    s_corpcode :='0'+ IntToStr(StrToInt(s_corpcode) + 1 )
   else
    s_corpcode :=IntToStr(StrToInt(s_corpcode) + 1 ) ;
//2.등록된 코드들 중에 max번호를 구한다.-end


//3.위에서 구한 값으로 신규코드를 입력한다.-start
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := DM0.ADOConnection1;

     With AQuery do
     Begin
         Close;
         sqL.Clear;
         sqL.Add(' INSERT INTO goldcorp ( corpcode    ');
         sqL.Add('                       ,corpname  ) ');
         sqL.Add('     VALUES (   '''+s_corpcode+'''  ');
         sqL.Add('              , '''+s_corpname+''' )');

        ExecSQL;
      End;
    AQuery.Close;
    AQuery.Free;
//3.위에서 구한 값으로 신규코드를 입력한다.-end

  ed_code1.Text :='';
  showmessage('등록되었습니다!');
  btn_search1Click(sender);

end;

end.
