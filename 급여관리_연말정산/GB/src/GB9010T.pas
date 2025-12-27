unit GB9010T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, ExtCtrls, Buttons, Grids, UltraGrid, Spin, Variants,
  sButtonControl, sCustomButton;
  //sButtonControl, sCustomButton,
  //sBitBtn;

type
   TGB9010S = class(TForm)
      gbx_9010: TGroupBox;
      sped_Year: TSpinEdit;
      sped_Mon: TSpinEdit;
      Label1: TLabel;
      ed_SaveFile: TEdit;
      Label5: TLabel;
      Svdlg_File: TSaveDialog;
      lbx_Error: TListBox;
      StatusBar1: TStatusBar;
      Memo1: TMemo;
    bbt_Act: TsBitBtn;
    bbt_Exit: TsBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_ActClick(Sender: TObject);
      procedure ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GB9010S: TGB9010S;

implementation

uses GBDMT, mUtils, GASPLHT, P9010_F;

{$R *.DFM}

procedure TGB9010S.FormShow(Sender: TObject);
begin
   if GBDMS.CDSet_Sysdate.Active = False then
      GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   sped_Mon.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
   GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB9010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9010S := nil;
   Action := caFree;
end;

procedure TGB9010S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB9010S.Close;
end;

procedure TGB9010S.bbt_ActClick(Sender: TObject);
var
   rc: longint;
   oerrmsg: string;
   oerrorid: Variant;
   iact_ym, iid_wk: string;
   s_YM: string;
   slText: TStringList;
begin
   s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

   iact_ym := s_YM;
   iid_wk := s_UserId; //작업자 개인번호

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '호봉 작업 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      /// 저장화일 지정하기 ///
      GB9010S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해

      oerrorid := VarArrayCreate([0, 0], VarOleStr);

      // call rpc
(*
/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사호봉 이관작업                                   |
|    4. PROGRAM    ID  :                                                     |
|    5. 작   성    일  :                         작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  :                                                     |
|    8. Make File      :                                                     |
*****************************************************************************
*)
      lbx_Error.Clear;
      P9010_CALC01_PROCEDURE(iact_ym,
         iid_wk,
         lbx_Error,
         Memo1);
      //rc := gbb_p_9010_proc(oerrmsg  ,     //var oerrmsg: String;
      //                      oerrorid ,
      //                      iact_ym  ,
      //                      iid_wk  );
      slText := TStringList.Create;
      slText.Add(lbx_Error.Items.Text);
      if Svdlg_File.Execute then
      begin
         ed_SaveFile.Text := Svdlg_File.FileName + '.txt';
         {만약 저장할 화일명을 선택하지 않았다면}
         if Length(ed_SaveFile.Text) = 0 then
         begin
            ShowMessage('결과값을 저장할 FILE명을 선택하십시요.' + #13 +
               '인사호봉 이관작업을 취소합니다.');
            Exit;
         end;

         slText.SaveToFile(ed_SaveFile.Text + '.txt');
         ShowMessage('파일로 저장 성공 하였습니다');
      end;
      sltext.Clear;
      slText.Free;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9010S.ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
begin
   ShowMessage('파일명은 "저장대화창"을 통해서만 입력됩니다.');
end;

procedure TGB9010S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

end.

