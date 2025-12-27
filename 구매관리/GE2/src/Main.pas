unit Main;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     ImgList,
     Menus,
     ComCtrls,
     StdCtrls,
     Buttons,
     ExtCtrls,
     Dialogs, VerCheckTimer;

type
     TGMAIN = class (TForm)
          StatusBar1: TStatusBar;
          MainMenu2: TMainMenu;
          N8: TMenuItem;
          N13: TMenuItem;
          SET2: TMenuItem;
          N14: TMenuItem;
          N15: TMenuItem;
          N16: TMenuItem;
          N17: TMenuItem;
          N19: TMenuItem;
          N20: TMenuItem;
          N21: TMenuItem;
          N22: TMenuItem;
          N23: TMenuItem;
          N24: TMenuItem;
          N25: TMenuItem;
          N30: TMenuItem;
          N31: TMenuItem;
          N32: TMenuItem;
          N33: TMenuItem;
          N34: TMenuItem;
          N35: TMenuItem;
          N36: TMenuItem;
          N37: TMenuItem;
          N38: TMenuItem;
          N39: TMenuItem;
          N40: TMenuItem;
          N41: TMenuItem;
          N43: TMenuItem;
          N44: TMenuItem;
          N45: TMenuItem;
          N46: TMenuItem;
          N47: TMenuItem;
          N1: TMenuItem;
          N2: TMenuItem;
          N3: TMenuItem;
          N4: TMenuItem;
          N5: TMenuItem;
          N7: TMenuItem;
          N9: TMenuItem;
          N10: TMenuItem;
          BOM1: TMenuItem;
          N11: TMenuItem;
          N12: TMenuItem;
          N49: TMenuItem;
          N26: TMenuItem;
          N27: TMenuItem;
          N28: TMenuItem;
          N53: TMenuItem;
          N54: TMenuItem;
          N55: TMenuItem;
          N56: TMenuItem;
          N51: TMenuItem;
          N52: TMenuItem;
          N29: TMenuItem;
          N57: TMenuItem;
          N58: TMenuItem;
          N50: TMenuItem;
          N59: TMenuItem;
          N60: TMenuItem;
          N61: TMenuItem;
          N42: TMenuItem;
          N62: TMenuItem;
          OCS1: TMenuItem;
          N66: TMenuItem;
          N67: TMenuItem;
          N48: TMenuItem;
          N63: TMenuItem;
          N64: TMenuItem;
          N65: TMenuItem;
          N68: TMenuItem;
          N69: TMenuItem;
          miNGE5203S0: TMenuItem;
          N70: TMenuItem;
          N71: TMenuItem;
          N72: TMenuItem;
          N73: TMenuItem;
          N74: TMenuItem;
          Label2: TLabel;
          Label1: TLabel;
          N75: TMenuItem;
          mnuExe: TMenuItem;
          N76: TMenuItem;
          N18: TMenuItem;
          N77: TMenuItem;
          N78: TMenuItem;
          N79: TMenuItem;
          N80: TMenuItem;
          N81: TMenuItem;
          f1: TMenuItem;
          N6: TMenuItem;
          N82: TMenuItem;
          lbl_EnvCaption: TLabel;
          N83: TMenuItem;
          N84: TMenuItem;
    N85: TMenuItem;
    Version0904281: TMenuItem;
    Version0904282: TMenuItem;
          procedure FormCreate (Sender: TObject);
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure FormDestroy (Sender: TObject);
          procedure N13Click (Sender: TObject);
          procedure SET2Click (Sender: TObject);
          procedure N14Click (Sender: TObject);
          procedure N16Click (Sender: TObject);
          procedure N21Click (Sender: TObject);
          procedure N23Click (Sender: TObject);
          procedure N24Click (Sender: TObject);
          procedure N25Click (Sender: TObject);
          procedure N28Click (Sender: TObject);
          procedure N31Click (Sender: TObject);
          procedure N32Click (Sender: TObject);
          procedure N34Click (Sender: TObject);
          procedure N41Click (Sender: TObject);
          procedure N44Click (Sender: TObject);
          procedure N45Click (Sender: TObject);
          procedure N46Click (Sender: TObject);
          procedure N1Click (Sender: TObject);
          procedure N2Click (Sender: TObject);
          procedure N3Click (Sender: TObject);
          procedure N4Click (Sender: TObject);
          procedure N20Click (Sender: TObject);
          procedure N5Click (Sender: TObject);
          procedure N7Click (Sender: TObject);
          procedure N9Click (Sender: TObject);
          procedure N19Click (Sender: TObject);
          procedure BOM1Click (Sender: TObject);
          procedure N11Click (Sender: TObject);
          procedure N12Click (Sender: TObject);
          procedure N48Click (Sender: TObject);
          procedure N49Click (Sender: TObject);
          procedure N27Click (Sender: TObject);
          procedure N55Click (Sender: TObject);
          procedure N56Click (Sender: TObject);
          procedure N52Click (Sender: TObject);
          procedure N29Click (Sender: TObject);
          procedure N58Click (Sender: TObject);
          procedure N50Click (Sender: TObject);
          procedure N59Click (Sender: TObject);
          procedure N61Click (Sender: TObject);
          procedure N62Click (Sender: TObject);
          procedure OCS1Click (Sender: TObject);
          procedure N66Click (Sender: TObject);
          procedure N51Click (Sender: TObject);
          procedure N60Click (Sender: TObject);
          procedure N67Click (Sender: TObject);
          procedure N63Click (Sender: TObject);
          procedure N64Click (Sender: TObject);
          procedure N65Click (Sender: TObject);
          procedure N68Click (Sender: TObject);
          procedure N69Click (Sender: TObject);
          procedure miNGE5203S0Click (Sender: TObject);
          procedure N70Click (Sender: TObject);
          procedure N71Click (Sender: TObject);
          procedure N72Click (Sender: TObject);
          procedure N73Click (Sender: TObject);
          procedure N74Click (Sender: TObject);
          procedure FormShow (Sender: TObject);
          procedure N75Click (Sender: TObject);
          procedure mnuExeClick (Sender: TObject);
          procedure N76Click (Sender: TObject);
          procedure N79Click (Sender: TObject);
          procedure N18Click (Sender: TObject);
          procedure N80Click (Sender: TObject);
          procedure N81Click (Sender: TObject);
          procedure N82Click (Sender: TObject);
          procedure VerCheckTimerTimer (Sender: TObject);
          procedure N84Click (Sender: TObject);
    procedure N85Click(Sender: TObject);
     private
          { Private declarations }
          pMsgTitle: PChar;
     public
          { Public declarations }
     end;

var
     GMAIN: TGMAIN;

implementation

uses
     GEFunc,
     GE1101T0,
     GE1103T0,
     GE1105T0,
     GE8104T0,
     GE5102T0,
     GE5203T0,
     GE5205T0,
     GE8205T0,
     GE5501T0,
     GE5502T0,
     GE5504T0,
     GE4415T0,
     GE5301T0,
     GE5302T0,
     GE5702T0,
     GE5204T0,
     GE5104T0,
     GE8206T0,
     GE5105T0,
     GE5207T0,
     GE5503T0,
     GE5604T0,
     GE5508T0,
     GE5505T0,
     GE6102T0,
     GE6101T0,
     GE6101T1,
     GE6103T0,
     GE6307T0,
     GE6316T0,
     GE6301T0,
     GE4417T0,
     GE6106T0,
     GE6309T0,
     GE6311T0,
     GE6314T0,
     GE6313T0,
     GE5201T0,
     GE5202T0,
     GE5402T1,
     GE5507T0,
     GE5602T0,
     GE5603T0,
     GE5605T0,
     GE5606T0,
     DBT0,
     DBT1,
     GE5404T0,
     GE5201T1,
     GE5105T1,
     GE5102T1,
     GE1101T1,
     GE8302T0,
     uBoard,
     myQRPrev,
     GECommon, GE9990T0, GC8000T;

{$R *.DFM}

procedure TGMAIN.FormCreate (Sender: TObject);
var
     KeyState: TKeyboardState;
begin
     try
          // 사용자 정의 미리보기화면 사용
          // 처리 안하면 기본미리보기 실행..
          RegisterMyQRPreview;
          //RegisterMyQRPreview(@QRCompositeReport1);
     except
     end;

     // myQRPrev로 대체함.
     // RegisterPreviewClass(TQRQRPPreviewInterface);

     GetKeyboardState (KeyState);
     if (KeyState[vk_Capital] = 0) then
     begin
          KeyState[vk_Capital] := 1;
          SetKeyboardState (KeyState);
     end;
     //   rv := dce_setenv('..\ENV\ge2_t_01.env', nil, nil);

     pMsgTitle := StrAlloc (256);
     StrPCopy (pMsgTitle, '재고관리');
end;

procedure TGMAIN.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     StrDispose (pMsgTitle);
     Action := caFree;
end;

procedure TGMAIN.FormDestroy (Sender: TObject);
begin
     //   dce_close_env();
end;

procedure TGMAIN.N46Click (Sender: TObject);
begin
     Close;
end;
//---------------------------- 청구관리 ----------------------------------------

procedure TGMAIN.N13Click (Sender: TObject);
begin //물품청구 등록 관리
     /// GE1101S0 := ShowClientWindow(TGE1101S0, GE1101S0);
     GE1101S1 := ShowClientWindow (TGE1101S1, GE1101S1);
end;

procedure TGMAIN.SET2Click (Sender: TObject);
begin // 청구set등록 관리
     GE1105S0 := ShowClientWindow (TGE1105S0, GE1105S0);
     //Application.CreateForm(TGE1105S0, GE1105S0);

     //   if GE1105S0 = nil then begin
     //  showmessage('1');
     //	GE1105S0.FormStyle := fsMDIChild;
     //  GE1105S0.ParentWindow := Application.MainForm.Handle
     //   Application.CreateForm(TGE1105S0, GE1105S0);
     //   end
     //                     else BringWindowToTop(GE1105S0.Handle);
end;

procedure TGMAIN.N14Click (Sender: TObject);
begin
     GE1103S0 := ShowClientWindow (TGE1103S0, GE1103S0);
end;

procedure TGMAIN.N16Click (Sender: TObject);
begin
     GE5102S0 := ShowClientWindow (TGE5102S0, GE5102S0);
end;

procedure TGMAIN.N21Click (Sender: TObject);
begin
     GE5105S0 := ShowClientWindow (TGE5105S0, GE5105S0);
end;

procedure TGMAIN.N23Click (Sender: TObject);
begin
     GE5201S0 := ShowClientWindow (TGE5201S0, GE5201S0);
end;

procedure TGMAIN.N24Click (Sender: TObject);
begin
     GE5202S0 := ShowClientWindow (TGE5202S0, GE5202S0);
end;

procedure TGMAIN.N25Click (Sender: TObject);
begin
     GE5205S0 := ShowClientWindow (TGE5205S0, GE5205S0);
end;

procedure TGMAIN.N28Click (Sender: TObject);
begin
     GE5702S0 := ShowClientWindow (TGE5702S0, GE5702S0);
end;

procedure TGMAIN.N31Click (Sender: TObject);
begin
     GE8104S0 := ShowClientWindow (TGE8104S0, GE8104S0);
end;

procedure TGMAIN.N32Click (Sender: TObject);
begin
     GE8205S0 := ShowClientWindow (TGE8205S0, GE8205S0);
end;

procedure TGMAIN.N34Click (Sender: TObject);
begin
     GE5402S1 := ShowClientWindow (TGE5402S1, GE5402S1);

     case TMenuItem (Sender).Tag of
          0: GE5402S1.pgeTab.ActivePage := GE5402S1.TabSheet3;
          1: GE5402S1.pgeTab.ActivePage := GE5402S1.TabSheet1;
          2: GE5402S1.pgeTab.ActivePage := GE5402S1.TabSheet2;
     end;
     GE5402S1.pgeTabChange (Sender);
     //GE5402S1.Top := 0;
     //GE5402S1.Left := 0;
end;

procedure TGMAIN.N41Click (Sender: TObject);
begin
     Show5203 (1, Self); //임상 시험 입고관리
end;

procedure TGMAIN.N44Click (Sender: TObject);
begin
     //   if GetUserPass(Self, 1) then Exit;

     GE5301S0 := ShowClientWindow (TGE5301S0, GE5301S0);

end;

procedure TGMAIN.N45Click (Sender: TObject);
begin
     //   if GetUserPass(Self, 1) then Exit;

     GE5302S0 := ShowClientWindow (TGE5302S0, GE5302S0);

end;

procedure TGMAIN.N1Click (Sender: TObject);
begin
     GE5501S0 := ShowClientWindow (TGE5501S0, GE5501S0);
end;

procedure TGMAIN.N2Click (Sender: TObject);
begin
     GE5502S0 := ShowClientWindow (TGE5502S0, GE5502S0);
end;

procedure TGMAIN.N3Click (Sender: TObject);
begin
     GE5504S0 := ShowClientWindow (TGE5504S0, GE5504S0);
end;

procedure TGMAIN.N4Click (Sender: TObject);
begin
     GE4415S0 := ShowClientWindow (TGE4415S0, GE4415S0);
end;

procedure TGMAIN.N20Click (Sender: TObject);
begin
     GE5204S0 := ShowClientWindow (TGE5204S0, GE5204S0);
end;

procedure TGMAIN.N5Click (Sender: TObject);
begin
     GE5503S0 := ShowClientWindow (TGE5503S0, GE5503S0);
end;

procedure TGMAIN.N7Click (Sender: TObject);
begin
     GE5604S0 := ShowClientWindow (TGE5604S0, GE5604S0);
end;

procedure TGMAIN.N9Click (Sender: TObject);
begin
     GE5508S0 := ShowClientWindow (TGE5508S0, GE5508S0);
end;

procedure TGMAIN.N19Click (Sender: TObject);
begin
     GE5104S0 := ShowClientWindow (TGE5104S0, GE5104S0);
end;

procedure TGMAIN.N48Click (Sender: TObject);
begin
     //   GE1102S0 := ShowClientWindow(TGE1102S0, GE1102S0);
end;

procedure TGMAIN.N49Click (Sender: TObject);
begin
     GE8206S0 := ShowClientWindow (TGE8206S0, GE8206S0);
end;

//----------------------------- 제제 관리 ------------------------------------

procedure TGMAIN.N12Click (Sender: TObject);
begin // 생산지시서 관리
     GE6101S0 := ShowClientWindow (TGE6101S0, GE6101S0);
end;

procedure TGMAIN.N62Click (Sender: TObject);
begin // 제제 입고관리(입고로 생산지시서를 작성할수 있게)
     GE6101S1 := ShowClientWindow (TGE6101S1, GE6101S1);
end;

procedure TGMAIN.BOM1Click (Sender: TObject);
begin // 생산 BOM관리
     GE6102S0 := ShowClientWindow (TGE6102S0, GE6102S0);
end;

procedure TGMAIN.N11Click (Sender: TObject);
begin // 생산 품질 관리
     GE6103S0 := ShowClientWindow (TGE6103S0, GE6103S0);
end;

procedure TGMAIN.N51Click (Sender: TObject);
begin // 월별 생산내역 조회/ 출력
     {   if GE6310S0 = nil then Application.CreateForm(TGE6310S0, GE6310S0)
                          else BringWindowToTop(GE6310S0.Handle);
     }
end;

procedure TGMAIN.N52Click (Sender: TObject);
begin // 제제 일자별 생산내역 조회/ 출력
     if GE6309S0 = nil then
          Application.CreateForm (TGE6309S0, GE6309S0)
     else
          BringWindowToTop (GE6309S0.Handle);

end;

procedure TGMAIN.N29Click (Sender: TObject);
var
     b29: Boolean;
begin
     GE6311S0 := ShowClientWindow (TGE6311S0, GE6311S0);

     b29 := (TMenuItem (Sender).Name = 'N29');
     with GE6311S0 do
     begin
          if b29 then
          begin // 조제실 제제수불현황 조회/ 출력
               Caption := 'GE6312S0 ';
               Label5.Caption := '제제코드';
          end
          else
          begin // 원료약품 수불현황 조회/ 출력
               Caption := 'GE6311S0 ';
               Label5.Caption := '원료코드';
          end;

          CDSet2.Close;
          CD1.Close;
          Caption := Caption + TMenuItem (Sender).Caption;
          sRawFlg := TMenuItem (Sender).Hint;
          DBGrid3.Visible := b29;
          DBGrid1.Visible := not (b29);
     end; //with GE6311S0 end

end;

procedure TGMAIN.N50Click (Sender: TObject);
begin // 생산품목 별 일별 생산내역 조회/ 출력
     //   GE6303S0 := ShowClientWindow(TGE6303S0, GE6303S0);
end;

procedure TGMAIN.N59Click (Sender: TObject);
begin //제제별 불출사항 조회
     GE6314S0 := ShowClientWindow (TGE6314S0, GE6314S0);
end;

procedure TGMAIN.N60Click (Sender: TObject);
begin // 부서별 제제 사용현황 조회
     GE6313S0 := ShowClientWindow (TGE6313S0, GE6313S0);
end;

procedure TGMAIN.N55Click (Sender: TObject);
begin // 제제 카드 조회/ 출력
     GE6307S0 := ShowClientWindow (TGE6307S0, GE6307S0);
end;

procedure TGMAIN.N56Click (Sender: TObject);
begin // 년도 별 제제 내역 조회/ 출력
     GE6316S0 := ShowClientWindow (TGE6316S0, GE6316S0);
end;

procedure TGMAIN.N58Click (Sender: TObject);
begin // 원료 수불 원장 조회/ 출력
     GE6301S0 := ShowClientWindow (TGE6301S0, GE6301S0);
end;

procedure TGMAIN.N27Click (Sender: TObject);
begin // 생산번호 조회/ 출력
     GE4417S0 := ShowClientWindow (TGE4417S0, GE4417S0);
end;

procedure TGMAIN.N67Click (Sender: TObject);
begin // 제제원가 조회(제제가 원료원가 세부 조회)
     GE6106S0 := ShowClientWindow (TGE6106S0, GE6106S0);
end;
//-----------------------------------------------------------------------------

procedure TGMAIN.N61Click (Sender: TObject);
begin
     GE5505S0 := ShowClientWindow (TGE5505S0, GE5505S0);
end;

procedure TGMAIN.OCS1Click (Sender: TObject);
begin
     //   GE5206S0 := ShowClientWindow(TGE5206S0, GE5206S0);
end;

procedure TGMAIN.N66Click (Sender: TObject);
begin
     GE5207S0 := ShowClientWindow (TGE5207S0, GE5207S0);
end;

procedure TGMAIN.N63Click (Sender: TObject);
begin
     Cascade;
end;

procedure TGMAIN.N64Click (Sender: TObject);
begin
     TileMode := tbVertical;
     Tile;
end;

procedure TGMAIN.N65Click (Sender: TObject);
begin
     TileMode := tbHorizontal;
     Tile;
end;

procedure TGMAIN.N68Click (Sender: TObject);
begin
     ArrangeIcons;
end;

procedure TGMAIN.N69Click (Sender: TObject);
var
     i: Integer;
begin
     with GMAIN do
     begin
          for i := MDIChildCount - 1 downto 0 do
               MDIChildren[i].Close;
     end;
end;

procedure TGMAIN.miNGE5203S0Click (Sender: TObject);
begin
     Show5203 (0, Self); //기타입고관리 화면 호출
end;

procedure TGMAIN.N70Click (Sender: TObject);
begin // 장기적체 및 저율품 명세
     GE5507S0 := ShowClientWindow (TGE5507S0, GE5507S0);
end;

procedure TGMAIN.N71Click (Sender: TObject);
begin // 월별 신규약품 사용현황
     GE5602S0 := ShowClientWindow (TGE5602S0, GE5602S0);
end;

procedure TGMAIN.N72Click (Sender: TObject);
begin // 수입의약품 사용현황
     GE5603S0 := ShowClientWindow (TGE5603S0, GE5603S0);
end;

procedure TGMAIN.N73Click (Sender: TObject);
begin // 월평균 사용량
     GE5605S0 := ShowClientWindow (TGE5605S0, GE5605S0);
end;

procedure TGMAIN.N74Click (Sender: TObject);
begin // 사용금액별 순위현황
     GE5606S0 := ShowClientWindow (TGE5606S0, GE5606S0);

end;

procedure TGMAIN.FormShow (Sender: TObject);
begin
     //   LoadUpdateCheckInfo(Self.VerCheckTimer);

       //self.Caption := self.Caption + ' < SERVER : ' + DM0.ADOConnection1.DefaultDatabase + ' >';
     if SameText (LowerCase (DM0.ADOConnection1.DefaultDatabase), 'jmis') then
     begin
          self.Caption := self.Caption + ' [운영모드]';
          lbl_EnvCaption.Caption := '시스템 운영 환경입니다' + #13 + 'DataBase Name is ' + DM0.ADOConnection1.DefaultDatabase;
          lbl_EnvCaption.Font.Color := clGreen;
     end
     else
     begin
          self.Caption := self.Caption + ' [테스트모드]';
          lbl_EnvCaption.Caption := '개발및 테스트 환경입니다' + #13 + 'DataBase Name is ' + DM0.ADOConnection1.DefaultDatabase;
          lbl_EnvCaption.Font.Color := clRed;
     end;
     SetUseExecute (s_UserId, mnuExe);
     //frmBoard := ShowClientWindow(TfrmBoard, frmBoard);
end;

procedure TGMAIN.N75Click (Sender: TObject);
begin
     if GE8206S0 = nil then
          Application.CreateForm (TGE8206S0, GE8206S0)
     else
          BringWindowToTop (GE8206S0.Handle);
end;

procedure TGMAIN.mnuExeClick (Sender: TObject);
begin
     if TMenuItem (Sender).Name = 'menuExe' then
          Exit;
     moveApplication (TMenuItem (Sender).Name);
end;

procedure TGMAIN.N76Click (Sender: TObject);
begin
     //병동비품현황
     GE5404S0 := ShowClientWindow (TGE5404S0, GE5404S0);
end;

procedure TGMAIN.N79Click (Sender: TObject);
begin
     GE5201S1 := ShowClientWindow (TGE5201S1, GE5201S1);
end;

procedure TGMAIN.N18Click (Sender: TObject);
begin
     GE5105S1 := ShowClientWindow (TGE5105S1, GE5105S1);
end;

procedure TGMAIN.N80Click (Sender: TObject);
begin
     GE5102S1 := ShowClientWindow (TGE5102S1, GE5102S1);
end;

procedure TGMAIN.N81Click (Sender: TObject);
begin
     GE8302S0 := ShowClientWindow (TGE8302S0, GE8302S0);
end;

procedure TGMAIN.N82Click (Sender: TObject);
begin
     frmBoard := ShowClientWindow (TfrmBoard, frmBoard);
end;

procedure TGMAIN.VerCheckTimerTimer (Sender: TObject);
begin
     Refresh;
end;

procedure TGMAIN.N84Click (Sender: TObject);
begin
     GE9990S0 := ShowClientWindow (TGE9990S0, GE9990S0);
end;

procedure TGMAIN.N85Click(Sender: TObject);
begin
    try
        Screen.Cursor := crHourGlass;

      // 근태사항관리
        if GC8000S = nil then
        begin
            GC8000S := TGC8000S.create(Application); //화면을 활성화
            GC8000S.showModal
        end
        else
        begin
            GC8000S.WindowState := wsNormal;
            GC8000S.showModal;
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

end.

