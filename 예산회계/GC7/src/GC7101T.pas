//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7101S - 자산분류코드조회)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7101T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Db,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   DBGridEH,
   ADODB;

type
   TGC7101S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      bbt_select : TBitBtn;
      ed_asset : TEdit;
      DS1 : TDataSource;
      BitBtn2 : TBitBtn;
      BitBtn3 : TBitBtn;
      DBGrid1 : TDBGrid;
      rg1 : TRadioGroup;
      Label1 : TLabel;
      CDSET1 : TADOQuery;
      CDSET1CCD : TStringField;
      CDSET1CODNAME : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn2Click(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure bbt_selectClick(Sender : TObject);
      procedure ed_assetKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormShow(Sender : TObject);
      procedure FormDestroy(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7101S : TGC7101S;

implementation

uses GCCommon,
   GC7DMT,
   mUtils,
   GC7100T;
{$R *.DFM}

procedure TGC7101S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7101S.BitBtn2Click(Sender : TObject);
begin
   GC7100S.dbed_frct_cd.Field.Text := CDSet1.FieldByName('CCD').AsString;
   GC7100S.dblcombx_frct_cd.Field.Text := CDSet1.FieldByName('CODNAME').AsString;
   Close;
end;

procedure TGC7101S.BitBtn3Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7101S.bbt_selectClick(Sender : TObject);
var
   st_cond, st_gubun, st_dept : string;
begin

   Application.ProcessMessages;
   CDSet1.Active := False;
   st_cond := Trim(ed_asset.Text + '%');          // 조회조건
   st_gubun := '119';
   // 취득구분코드 조회
   with CDSet1 do
   begin
      //    Close;
      Sql.Clear;
      Sql.Add(' SELECT  ');
      Sql.Add(' B.CODEGUBN CODEGUBN,  ');
      Sql.Add(' B.CCD      CCD,  ');
      Sql.Add(' B.CODNAME  CODNAME,   ');
      Sql.Add(' B.ETC      ETC ');
      Sql.Add(' FROM CCCODELT A, CCCODEST B  ');
      Sql.Add(' WHERE ');
      Sql.Add(' A.CODEGUBN = B.CODEGUBN  ');
      Sql.Add(' AND A.CODEGUBN = ''119'' ');

      case rg1.ItemIndex of
         0 : Sql.Add(' AND B.CCD like  ''' + st_cond + ''' ');
         1 : Sql.Add(' AND B.CODNAME like ''' + st_cond + ''' ');
      end;
      //    Parameters.ParamByName('Search_txt').Value := st_cond;
      //    Parameters.ParamByName('CODEGUBN').Value   := st_gubun;
      //    Close;
      Open;
   end;
   CDSet1.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7101S.ed_assetKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_return then
      bbt_selectClick(Sender);
end;

procedure TGC7101S.FormShow(Sender : TObject);
begin
   bbt_selectClick(Sender);
end;

procedure TGC7101S.FormDestroy(Sender : TObject);
begin
   GC7101S := nil;
end;

end.
