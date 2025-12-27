
unit GC7106T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, StdCtrls,
   ExtCtrls, Grids   , DBGrids , Buttons  , Db      ,
   ADODB;

type
   TGC7106S = class(TForm)
      Panel1 : TPanel;
      DBGrid1 : TDBGrid;
      DS1 : TDataSource;
      CDSET1 : TADOQuery;
      CDSET1CCD : TStringField;
      CDSET1CODNAME : TStringField;
      CDSET1CODEGUBN : TStringField;
      CDSET1ETC : TStringField;
      CdPrint : TADOQuery;
      StringField1 : TStringField;
      StringField2 : TStringField;
      Panel3 : TPanel;
      Label1 : TLabel;
      bbt_select : TBitBtn;
      ed_ins : TEdit;
      rg1 : TRadioGroup;
      Panel2 : TPanel;
      BitBtn3 : TBitBtn;
      BitBtn2 : TBitBtn;
      procedure bbt_selectClick(Sender : TObject);
      procedure ed_insKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn3Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure DBGrid1TitleClick(Column : TColumn);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7106S : TGC7106S;

implementation

uses GCCommon,  mUtils,   GC7DMT,   GC7106T1;

{$R *.DFM}

procedure TGC7106S.bbt_selectClick(Sender : TObject);
var
   st_cond, st_gubun, st_dept : string;
begin

   Application.ProcessMessages;
   CDSet1.Active := False;
   st_cond  := Trim(ed_ins.Text + '%');            // 조회조건
   st_gubun := '114';

   // 부서코드 조회
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT                       ');
      Sql.Add('       B.CODEGUBN CODEGUBN    ');
      Sql.Add('     , B.CCD      CCD         ');
      Sql.Add('     , B.CODNAME  CODNAME     ');
      Sql.Add('     , B.ETC      ETC         ');
      Sql.Add(' FROM CCCODELT A, CCCODEST B  ');
      Sql.Add(' WHERE A.CODEGUBN = B.CODEGUBN');
      Sql.Add(' AND A.CODEGUBN = ''114''     ');
      case rg1.ItemIndex of
         0 : Sql.Add(' AND B.CCD like  ''' + st_cond + ''' ');
         1 : Sql.Add(' AND B.CODNAME like ''' + st_cond + ''' ');
      end;
      Open;
   end;
   CDSet1.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7106S.ed_insKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_return then
      bbt_selectClick(Sender);
end;

procedure TGC7106S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7106S := nil;
end;

procedure TGC7106S.BitBtn3Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7106S.FormShow(Sender : TObject);
begin
   bbt_selectClick(Sender);
end;

procedure TGC7106S.BitBtn2Click(Sender : TObject);
var
   st_cond, st_gubun : string;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;
   Application.ProcessMessages;
   CdPrint.Active := False;

   st_cond  := Trim('%' + ed_ins.Text + '%');      // 조회조건
   st_gubun := '114';

   // 취득구분코드 조회
   with CdPrint do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                         ');
      Sql.Add('       B.CCD      CCD,          ');
      Sql.Add('       B.CODNAME  CODNAME       ');
      Sql.Add(' FROM CCCODELT A, CCCODEST B    ');
      Sql.Add(' WHERE A.CODEGUBN = B.CODEGUBN  ');
      Sql.Add(' AND A.CODEGUBN = :CODEGUBN     ');

      case rg1.ItemIndex of
         0 : Sql.Add(' AND B.CCD like  :Search_txt ');
         1 : Sql.Add(' AND B.CODNAME like :Search_txt ');
      end;
      Parameters.ParamByName('Search_txt').Value := st_cond;
      Parameters.ParamByName('CODEGUBN').Value   := st_gubun;
      Close;
      Open;
   end;
   CdPrint.Active := True;
   GC7106S1 := TGC7106S1.Create(Application);
   Screen.Cursor := crDefault;
   GC7106S1.QuickRep1.Preview;

   GC7106S1.Close;

end;

procedure TGC7106S.DBGrid1TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

end.
