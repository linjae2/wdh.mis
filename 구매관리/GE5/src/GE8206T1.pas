//--------------------------------------------------------------------------------//
//  Form Id     :  GE8206SO
//  Description : 부서코드 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//

unit GE8206T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   StdCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   ADODB,
   Dialogs;

type
   TGE8206S1 = class(TForm)
      bbt_Exit: TBitBtn;
      DBGrid1_cd: TDBGrid;
      DS_Like: TDataSource;
      rg_Search: TRadioGroup;
      ed_Search: TEdit;
      bbt_Search: TBitBtn;
      ADOQuery1: TADOQuery;
      ADOQuery1DEPT_CD: TStringField;
      ADOQuery1DEPT_NM: TStringField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure rg_SearchClick(Sender: TObject);
      procedure bbt_SearchClick(Sender: TObject);
      procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBGrid1_cdDblClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure DBGrid1_cdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      sDeptCd: string;
      sDeptNm: string;
      hCallForm: THandle;
      { Public declarations }
   end;

const
  WM_DEPTSELECT     = WM_USER + $00000100;

var
   GE8206S1: TGE8206S1;

implementation

uses
   DBT1,
   GEFunc,
   GE1101T0,
   DBT0;

{$R *.DFM}

procedure TGE8206S1.bbt_ExitClick(Sender: TObject);
begin
   close;
end;

procedure TGE8206S1.rg_SearchClick(Sender: TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGE8206S1.bbt_SearchClick(Sender: TObject);
begin
   //	if Trim(ed_Search.Text) = '' then begin
   //    ShowMessage('입력후 조회하세요!!');
   //    Exit;
   //  end;
   if TBitBtn(Sender).Name = 'bbt_Search' then
      begin
         ShowWait(1, Self);
         Application.ProcessMessages;
      end;

   //  CDSet_Like.Active := False;
   case rg_Search.ItemIndex of
      0:
         begin
            with ADOQuery1 do
               begin
                  with SQL do
                     begin
                        Clear;
                        SQL.Add('Select DEPT_CD, DEPT_NM');
                        SQL.Add('from   CCDEPART ');
                        if Trim(ed_Search.Text) <> '' then
                           SQL.Add('Where  DEPT_CD like ''%'' || ''' + Trim(ed_Search.Text) + ''' || ''%'' ');
                     end;
                  Open;
               end;
            //         CDSet_Like.ProviderName := 'EP_Like';
            //         EP_Like.SelectRPC.Params.ParamByName('Deptcd').value := ed_Search.Text;
         end;
      1:
         begin
            with ADOQuery1 do
               begin
                  with SQL do
                     begin
                        Clear;
                        SQL.Add('Select DEPT_CD, DEPT_NM ');
                        SQL.Add('from   CCDEPART ');
                        if Trim(ed_Search.Text) <> '' then
                           SQL.Add('Where  DEPT_NM like ''%'' || ''' + Trim(ed_Search.Text) + ''' || ''%'' ');
                        Open;
                     end;
               end;
            //         CDSet_Like.ProviderName := 'EP_Nm';
            //         EP_Nm.SelectRPC.Params.ParamByName('I_DEPT_NM').value := ed_Search.Text;
         end;
   end;
   //  CDSet_Like.Active := True;
   HideWait(Self);
end;

procedure TGE8206S1.ed_SearchKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGE8206S1.FormShow(Sender: TObject);
begin
   ed_Search.SetFocus;
end;

procedure TGE8206S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   try
      // 2004-09-06    if not(GE8206S0.Visible) then
      if (hCallForm = 0) then
         begin
            Action := caFree;
            //        GE8206S0 := nil;
                   // close
         end;
   except
   end;
end;

procedure TGE8206S1.DBGrid1_cdDblClick(Sender: TObject);
var
   Action: TCloseAction;
begin
   sDeptCd := ADOQuery1.FieldByName('DEPT_CD').AsString;
   sDeptNm := ADOQuery1.FieldByName('DEPT_NM').AsString;
   Close;
end;

procedure TGE8206S1.FormDestroy(Sender: TObject);
begin
   GE8206S1 := nil;
end;

procedure TGE8206S1.DBGrid1_cdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      DBGrid1_cdDblClick(DBGrid1_cd);
end;

end.
