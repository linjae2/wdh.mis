unit GA1021T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, ADODB, Grids, BaseGrid, AdvGrid,
  AdvCGrid;

type
  TGA1021S = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Button2: TButton;
    adv_1: TAdvColumnGrid;
    aQuery: TADOQuery;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1021S: TGA1021S;

implementation

uses GADMCOT, GA5100T,mUtils ;

{$R *.dfm}

procedure TGA1021S.FormShow(Sender: TObject);
begin
     if DataBaseString_Returnn_Value = 'mis' then
      GA1021S.Caption := GA1021S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [운영모드]'
   else
      GA1021S.Caption := GA1021S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [테스트모드]';

        With AQuery Do Begin
         Close;
         SQL.Clear;
         SQl.Add(' SELECT   ID, NM,	SSN,	JOBTYPE_CD,	POSRK_CD, DEPT_CD, RET_DTE    ');
         SQl.Add('   FROM GAINSAMT                                                  ');
         SQl.Add('  WHERE NM LIKE ''' +  GA5100S.dbeb_NM.Text   + '''               ');
         Open;

         first;

           If AQuery.RecordCount > 0 Then
           Repeat
              adv_1.RowCount:=adv_1.RowCount + 1;
              adv_1.Cells[0,adv_1.RowCount-2] := AQuery.Fields[0].AsString;
              adv_1.Cells[1,adv_1.RowCount-2] := AQuery.Fields[1].AsString;
              adv_1.Cells[2,adv_1.RowCount-2] := AQuery.Fields[2].AsString;
              adv_1.Cells[3,adv_1.RowCount-2] := AQuery.Fields[3].AsString;
              adv_1.Cells[4,adv_1.RowCount-2] := AQuery.Fields[4].AsString;
              adv_1.Cells[5,adv_1.RowCount-2] := AQuery.Fields[5].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;

end.
