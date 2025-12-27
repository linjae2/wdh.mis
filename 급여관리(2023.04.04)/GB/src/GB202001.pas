unit GB202001;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, AdvObj, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, ExtCtrls;

type
  TGB202001S = class(TForm)
    GroupBox2: TGroupBox;
    ed_KOR_NM: TEdit;
    btn_search: TButton;
    btn_save: TButton;
    btn_close: TButton;
    adv_list: TAdvColumnGrid;
    Panel3: TPanel;
    btn_clear: TButton;
    ed_SMAGRP_CD: TEdit;
    Label1: TLabel;
    procedure btn_searchClick(Sender: TObject);
    procedure adv_listClick(Sender: TObject);
    procedure btn_closeClick(Sender: TObject);
    procedure btn_clearClick(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ed_KOR_NMExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB202001S: TGB202001S;

implementation

uses UDm;

{$R *.dfm}

procedure Clear_Record(Sender: TStringGrid);
var u_col,u_row:Integer;
begin
   for u_row  := 0 to Sender.RowCount-1 do
       for u_col := 0 to Sender.ColCount-1  do
           Sender.Cells[u_col,u_Row] := '';
   Sender.RowCount := 2;
end;


procedure TGB202001S.btn_searchClick(Sender: TObject);
begin
 Clear_Record(adv_list);
 adv_list.RowCount := 1;

   adv_list.Cells[ 0, 0] := '코드' ;
   adv_list.Cells[ 1, 0] := '은행명'   ;


      With DM.SEL Do Begin
       Close;
       SQL.Clear;
       SQL.Add('select SMAGRP_CD           ');
       SQL.Add('     , KOR_NM              ');
       SQL.Add('from GBCCODET              ');
       SQL.Add('where  LARGRP_CD = ''C''   ');
        if trim(ed_KOR_NM.Text) <> '' then
        begin
        SQL.Add(' and KOR_NM ='''+ ed_KOR_NM.Text+'''   ');
        end;
       SQL.Add('order by  convert(int,SMAGRP_CD) asc');


        Open;
        FetchAll;

         if DM.SEL.RecordCount < 0 then
            Exit;

         if DM.SEL.RecordCount = 0 then
         begin
            ShowMessage('검색된 자료가 없습니다!!');
            Exit;
         end;

        IF DM.SEL.RecordCount > 0 THEN
        REPEAT
            adv_list.RowCount := adv_list.RowCount + 1;
            adv_list.Cells[ 0,adv_list.RowCount-1] :=DM.SEL.Fieldbyname('SMAGRP_CD').AsString  ;
            adv_list.Cells[ 1,adv_list.RowCount-1] :=DM.SEL.Fieldbyname('KOR_NM').AsString  ;
            DM.SEL.Next;
        Until DM.SEL.Eof;
        END;


end;

procedure TGB202001S.adv_listClick(Sender: TObject);
begin
    ed_SMAGRP_CD.Text   := adv_list.Cells[0, adv_list.row] ;
    ed_KOR_NM.Text      := adv_list.Cells[1, adv_list.row] ;
end;

procedure TGB202001S.btn_closeClick(Sender: TObject);
begin
close ;
end;

procedure TGB202001S.btn_clearClick(Sender: TObject);
begin
  ed_SMAGRP_CD.Text :='';
  ed_KOR_NM.Text    :='';

{  Clear_Record(adv_list);
  adv_list.RowCount := 1;

  adv_list.Cells[ 0, 0] := '코드' ;
  adv_list.Cells[ 1, 0] := '은행명' ;
}
end;

procedure TGB202001S.btn_saveClick(Sender: TObject);
begin
       IF trim(ed_SMAGRP_CD.text) = '' THEN
       BEGIN
        If Messagedlg('은행명 '+ed_KOR_NM.Text+  ' 신규로 저장하시겠습니까?'
                    ,mtConfirmation,[mbYes,mbNo],0) = mrNo then
        Begin
        exit;
        End
        Else
        Begin
         with DM.SEL do
         Begin
         Close;
         SQL.Clear;
         SQL.Add(' select convert(varchar(2),max(convert(int,SMAGRP_CD)) +1 ) ');
         SQL.Add('  from   GBCCODET                                           ');
         SQL.Add('  where  LARGRP_CD = ''C''                                  ');
         Open;
         if DM.SEL.RecordCount > 0 Then
          ed_SMAGRP_CD.text := DM.SEL.Fields[0].AsString;
         End;

        End;
       END;


        With DM.SEL Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                            ');
          sql.Add('   SELECT  SMAGRP_CD                                        ');
          sql.Add('   FROM GBCCODET                                            ');
          sql.Add('   WHERE LARGRP_CD = ''C''                                  ');
          sql.Add('    AND  SMAGRP_CD = ''' + trim(ed_SMAGRP_CD.text) + ''' )  ');
          sql.Add('Begin                                                       ');
          sql.Add('INSERT INTO GBCCODET (LARGRP_CD                             ');
          sql.Add('                   , SMAGRP_CD                              ');
          sql.Add('                   , KOR_NM                                 ');
          sql.Add('                   , USE_YN                                 ');
          sql.Add('                   , SORT1    )                             ');
          sql.Add('    VALUES (   ''C''                                        ');
          sql.Add('             , ''' + trim(ed_SMAGRP_CD.text)   + '''        ');
          sql.Add('             , ''' + trim(ed_KOR_NM.text)   + '''           ');
          sql.Add('             , ''Y''                                        ');
          sql.Add('             , 0       )                                    ');
          sql.Add('    RETURN                                                  ');
          sql.Add(' End                                                        ');
          sql.Add(' ELSE BEGIN                                                 ');
          sql.Add('  UPDATE  GBCCODET                                          ');
          sql.Add('  SET     KOR_NM   = ''' + trim(ed_KOR_NM.text)   + '''     ');
          sql.Add('   WHERE LARGRP_CD = ''C''                                  ');
          sql.Add('    AND  SMAGRP_CD = ''' + trim(ed_SMAGRP_CD.text)+ '''     ');
          sql.Add('  RETURN                                                    ');
          sql.Add('End                                                         ');
          ExecSQL;
        end;

       btn_searchClick(sender);
       ed_SMAGRP_CD.Text    :='';
       ed_KOR_NM.Text       :='';
       showmessage('저장되었습니다!!!');


end;

procedure TGB202001S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Release;
  GB202001S := nil;
end;

procedure TGB202001S.FormShow(Sender: TObject);
begin
btn_searchClick(sender);
end;

procedure TGB202001S.ed_KOR_NMExit(Sender: TObject);
begin
   if trim(ed_KOR_NM.Text) ='' then
   begin
    ed_SMAGRP_CD.Text    :='';
   end;

end;

end.
