unit GA190729T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RzButton, RzEdit, StdCtrls, Mask, RzPanel, ExtCtrls, DB, ADODB;

type
  TGA190729 = class(TForm)
    PanelINFO: TPanel;
    LabelSido: TLabel;
    Labeldong: TLabel;
    Labelri: TLabel;
    Labelgugun: TLabel;
    GroupBox3: TGroupBox;
    RzPanel17: TRzPanel;
    ed_patno: TRzEdit;
    RzPanel19: TRzPanel;
    RzPanel24: TRzPanel;
    ed_PSSN: TRzEdit;
    RzPanel25: TRzPanel;
    ed_ZIPCODE: TRzMaskEdit;
    ed_zipadress: TRzEdit;
    RzPanel26: TRzPanel;
    ed_ADDR: TRzEdit;
    RzPanel27: TRzPanel;
    ed_PHONE1: TRzEdit;
    btn_zipn: TRzBitBtn;
    btn_search: TRzBitBtn;
    btn_close: TRzBitBtn;
    btn_save: TRzBitBtn;
    ed_PRESI: TRzEdit;
    RzEdit2: TRzEdit;
    AQuery: TADOQuery;
    Label1: TLabel;
    procedure btn_searchClick(Sender: TObject);
    procedure btn_zipnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btn_closeClick(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA190729: TGA190729;

implementation

uses  RoadN;

{$R *.dfm}

procedure TGA190729.btn_searchClick(Sender: TObject);
begin

  with AQuery do
  BEGIN
  Close;
   SQL.Clear;
   SQl.Add('SELECT PRESI, PSSN, ZIPCODE,ADDR2 , ADDR ,PHONE1 ');
   SQL.Add('FROM   CCSNUDHT    ');
   open;

   If (AQuery.RecordCount  > 0) then
   Begin
    ed_PRESI.Text      :=AQuery.FieldByName('PRESI').AsString     ;
    ed_PSSN.Text       :=AQuery.FieldByName('PSSN').AsString      ;
    ed_ZIPCODE.Text    :=AQuery.FieldByName('ZIPCODE').AsString   ;
    ed_zipadress.Text  :=AQuery.FieldByName('ADDR2').AsString     ;
    ed_ADDR.Text       :=AQuery.FieldByName('ADDR').AsString      ;
    ed_PHONE1.Text     :=AQuery.FieldByName('PHONE1').AsString    ;
   End ;
  END;

end;

procedure TGA190729.btn_zipnClick(Sender: TObject);
begin
 if RoadUN = nil then
 begin
    RoadUN := TRoadUN.create(Application);
    RoadUN.show;
 end
 else
 begin
    RoadUN.WindowState := wsNormal;
    RoadUN.Show;
 end;

end;

procedure TGA190729.FormShow(Sender: TObject);
begin
  btn_searchClick(sender);
end;

procedure TGA190729.btn_closeClick(Sender: TObject);
begin
  close;
end;

procedure TGA190729.btn_saveClick(Sender: TObject);
begin
  with AQuery do
  BEGIN
  Close;
   SQL.Clear;
   SQl.Add('UPDATE CCSNUDHT                              ');
   SQl.Add('  SET PRESI    ='''+  ed_PRESI.Text    + ''' ');
   SQl.Add('     ,PSSN     ='''+  ed_PSSN.Text     + ''' ');
   SQl.Add('     ,ZIPCODE  ='''+  ed_ZIPCODE.Text  + ''' ');
   SQl.Add('     ,ADDR2    ='''+  ed_zipadress.Text+ ''' ');
   SQl.Add('     ,ADDR     ='''+  ed_ADDR.Text     + ''' ');
   SQl.Add('     ,PHONE1   ='''+  ed_PHONE1.Text   + ''' ');
   ExecSQL;
  END;
  btn_searchClick(sender);
end;

end.
