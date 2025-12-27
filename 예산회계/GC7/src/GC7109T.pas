
unit GC7109T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, Grids   ,
   DBGrids , Db      , StdCtrls, Buttons  , ExtCtrls,
   ADODB;

type
   TGC7109S = class(TForm)
      Panel2 : TPanel;
      Panel1 : TPanel;
      Btn_Close : TBitBtn;
      Btn_Sel : TBitBtn;
      DS_Mtr : TDataSource;
      ed_Search : TEdit;
      rg_Search : TRadioGroup;
      bbt_Search : TBitBtn;
      CDSet_Mtr : TADOQuery;
      CDSet_MtrASSET_CLS : TStringField;
      CDSet_MtrMTR_CD : TStringField;
      CDSet_MtrMTR_SUBCD : TStringField;
      CDSet_MtrMTR_NM_KOR : TStringField;
      CDSet_MtrSZ : TStringField;
      CDSet_MtrUNT : TStringField;
      CDSet_MtrMAKER_CD : TStringField;
      CDSet_MtrMAKER_CD_LK : TStringField;
      Panel3 : TPanel;
      DBGrid1 : TDBGrid;
      procedure FormCreate(Sender : TObject);
      procedure bbt_SearchClick(Sender : TObject);
      procedure Btn_SelClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Btn_CloseClick(Sender : TObject);
      procedure rg_SearchClick(Sender : TObject);
      procedure DBGrid1TitleClick(Column : TColumn);
      procedure DBGrid1DblClick(Sender : TObject);
      procedure DBGrid1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
      gAcct_Cd, gAsset_Cls, gMtr_cd, gMtr_Subcd, gMtr_Nm_Kr, gSz, gUnit : string;
   end;

var
   GC7109S : TGC7109S;

implementation
uses GCCommon, GC7DMT, mUtils, GC7100T;

{$R *.DFM}

procedure TGC7109S.FormCreate(Sender : TObject);
begin
   gAsset_cls := '';
   gMtr_cd    := '';
   gMtr_Subcd := '';
end;

procedure TGC7109S.bbt_SearchClick(Sender : TObject);
var
   sMtrCD, sMtrNM, sMtrsubcd : string;
begin
   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      Application.ProcessMessages;
   end;

   sMtrCd    := '%';
   sMtrNm    := '%';
   sMtrsubcd := '%';

   // 물품코드 조회
   if rg_Search.ItemIndex = 0 then
      sMtrCd := Trim(ed_Search.Text + '%')
   else
      sMtrNm := Trim(ed_Search.Text + '%');

   with CDSet_Mtr do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM_KOR, SZ, UNT, MAKER_CD ');
      Sql.Add(' FROM GEMTCDIT                               ');
      Sql.Add(' WHERE ASSET_CLS  =   ''2''                  ');
      Sql.Add(' AND  MTR_CD     LIKE ''' + sMtrCd + '''     ');
      Sql.Add(' AND  MTR_SUBCD  LIKE ''' + sMtrsubcd + '''  ');
      Sql.Add(' AND  MTR_NM_KOR LIKE ''' + sMtrNm + '''     ');
      Sql.Add(' AND  ACCT_CD      =  ''' + gAcct_cd + '''   ');
      Sql.Add(' AND  BUY_REQ_YN   =  ''Y''                  ');
      Open;

      SQLWriter(CDSet_Mtr);
   end;

   Screen.Cursor := crDefault;
end;

procedure TGC7109S.Btn_SelClick(Sender : TObject);
begin
   if CDSet_Mtr.state = dsInActive then
      Exit;
   if CDSet_Mtr.IsEmpty then
      Exit;

   gAsset_cls := CDSet_Mtr.FieldByName('ASSET_CLS').AsString ;
   gMtr_cd    := CDSet_Mtr.FieldByName('MTR_CD').AsString    ;
   gMtr_Subcd := CDSet_Mtr.FieldByName('MTR_SUBCD').AsString ;
   gMtr_Nm_Kr := CDSet_Mtr.FieldByName('MTR_NM_KOR').AsString;
   gSz        := CDSet_Mtr.FieldByName('SZ').AsString        ;
   gUnit      := CDSet_Mtr.FieldByName('UNT').AsString       ;
   Close;
end;

procedure TGC7109S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7109S.Btn_CloseClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7109S.rg_SearchClick(Sender : TObject);
begin
   if rg_Search.ItemIndex = 0 then
      ed_Search.ImeMode := imsAlpha
   else
      ed_Search.ImeMode := imsHanguel;

   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC7109S.DBGrid1TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC7109S.DBGrid1DblClick(Sender : TObject);
begin
   self.Btn_Sel.Click;
end;

procedure TGC7109S.DBGrid1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      self.Btn_Sel.Click;
end;

end.
