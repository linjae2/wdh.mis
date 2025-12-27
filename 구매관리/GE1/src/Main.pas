unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus
, ComCtrls, ExtCtrls, StdCtrls, ShellAPI, QRPrntr, ImgList, DB, ADODB; //,VerCheckTimer;

type
  TGMAIN = class(TForm)
    StatusBar1: TStatusBar;
    MainMenu2: TMainMenu;
    file2: TMenuItem;
    N231: TMenuItem;
    N260: TMenuItem;
    N261: TMenuItem;
    N262: TMenuItem;
    N263: TMenuItem;
    N264: TMenuItem;
    N265: TMenuItem;
    N266: TMenuItem;
    N267: TMenuItem;
    N268: TMenuItem;
    N269: TMenuItem;
    N270: TMenuItem;
    N271: TMenuItem;
    N272: TMenuItem;
    N274: TMenuItem;
    N275: TMenuItem;
    N276: TMenuItem;
    N279: TMenuItem;
    N280: TMenuItem;
    N281: TMenuItem;
    N282: TMenuItem;
    N283: TMenuItem;
    N284: TMenuItem;
    N285: TMenuItem;
    N286: TMenuItem;
    N287: TMenuItem;
    N273: TMenuItem;
    N288: TMenuItem;
    N289: TMenuItem;
    N290: TMenuItem;
    N291: TMenuItem;
    N292: TMenuItem;
    N293: TMenuItem;
    N294: TMenuItem;
    N295: TMenuItem;
    N296: TMenuItem;
    N297: TMenuItem;
    N299: TMenuItem;
    N300: TMenuItem;
    N302: TMenuItem;
    N304: TMenuItem;
    N305: TMenuItem;
    N306: TMenuItem;
    N307: TMenuItem;
    N308: TMenuItem;
    N309: TMenuItem;
    N312: TMenuItem;
    N314: TMenuItem;
    N315: TMenuItem;
    N317: TMenuItem;
    N318: TMenuItem;
    N319: TMenuItem;
    N320: TMenuItem;
    N321: TMenuItem;
    miGE4105S0: TMenuItem;
    N324: TMenuItem;
    N330: TMenuItem;
    N331: TMenuItem;
    N332: TMenuItem;
    N333: TMenuItem;
    N334: TMenuItem;
    N335: TMenuItem;
    N336: TMenuItem;
    N337: TMenuItem;
    N338: TMenuItem;
    N339: TMenuItem;
    N340: TMenuItem;
    N341: TMenuItem;
    N344: TMenuItem;
    N1102: TMenuItem;
    N346: TMenuItem;
    N349: TMenuItem;
    N351: TMenuItem;
    N360: TMenuItem;
    N362: TMenuItem;
    N363: TMenuItem;
    N364: TMenuItem;
    N365: TMenuItem;
    N367: TMenuItem;
    N368: TMenuItem;
    N369: TMenuItem;
    N370: TMenuItem;
    N371: TMenuItem;
    N373: TMenuItem;
    N375: TMenuItem;
    N376: TMenuItem;
    N377: TMenuItem;
    N378: TMenuItem;
    N379: TMenuItem;
    N381: TMenuItem;
    N383: TMenuItem;
    N385: TMenuItem;
    N386: TMenuItem;
    N387: TMenuItem;
    N390: TMenuItem;
    N391: TMenuItem;
    N392: TMenuItem;
    N393: TMenuItem;
    N394: TMenuItem;
    N395: TMenuItem;
    X2: TMenuItem;
    N277: TMenuItem;
    N278: TMenuItem;
    N396: TMenuItem;
    N316: TMenuItem;
    N5: TMenuItem;
    CARD1: TMenuItem;
    N6: TMenuItem;
    N8: TMenuItem;
    N7: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    CaseCart1: TMenuItem;
    N13: TMenuItem;
    List1: TMenuItem;
    N15: TMenuItem;
    N19: TMenuItem;
    miPREPAYMENT: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N29: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N14: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    miGE4105S1: TMenuItem;
    menuExe: TMenuItem;
    N20: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    N32: TMenuItem;
    N33: TMenuItem;
    N345: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    ImageList1: TImageList;
    N3: TMenuItem;
    GE5508S01: TMenuItem;
    GE5604S01: TMenuItem;
    lbl_EnvCaption: TLabel;
    N4: TMenuItem;
    N34: TMenuItem;
    a1: TMenuItem;
    miGE4510S0: TMenuItem;
    N35: TMenuItem;
    N36: TMenuItem;
    Version: TMenuItem;
    Version0812241: TMenuItem;
    N37: TMenuItem;
    Excel1: TMenuItem;
    N38: TMenuItem;
    Gold1: TMenuItem;
    N39: TMenuItem;
    N40: TMenuItem;

    procedure N19Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N23Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N53Click(Sender: TObject);
    procedure LIST1Click(Sender: TObject);
    procedure N99Click(Sender: TObject);
    procedure N100Click(Sender: TObject);
    procedure N101Click(Sender: TObject);
    procedure N102Click(Sender: TObject);
    procedure N104Click(Sender: TObject);
    procedure N105Click(Sender: TObject);
    procedure N29Click(Sender: TObject);
    procedure N50Click(Sender: TObject);
    procedure N39Click(Sender: TObject);
    procedure N40Click(Sender: TObject);
    procedure N43Click(Sender: TObject);
    procedure N47Click(Sender: TObject);
    procedure N147Click(Sender: TObject);
    procedure N128Click(Sender: TObject);
    procedure X1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure N333Click(Sender: TObject);
    procedure N334Click(Sender: TObject);
    procedure N263Click(Sender: TObject);
    procedure N268Click(Sender: TObject);
    procedure N330Click(Sender: TObject);
    procedure N331Click(Sender: TObject);
    procedure N315Click(Sender: TObject);
    procedure N319Click(Sender: TObject);
    procedure N321Click(Sender: TObject);
    procedure N320Click(Sender: TObject);
    procedure N332Click(Sender: TObject);
    procedure N317Click(Sender: TObject);
    procedure N264Click(Sender: TObject);
    procedure N265Click(Sender: TObject);
    procedure N266Click(Sender: TObject);
    procedure N267Click(Sender: TObject);
    procedure N302Click(Sender: TObject);
    procedure N304Click(Sender: TObject);
    procedure miGE4105S0Click(Sender: TObject);
    procedure N289Click(Sender: TObject);
    procedure N290Click(Sender: TObject);
    procedure N306Click(Sender: TObject);
    procedure N307Click(Sender: TObject);
    procedure N308Click(Sender: TObject);
    procedure N336Click(Sender: TObject);
    procedure N337Click(Sender: TObject);
    procedure N338Click(Sender: TObject);
    procedure N309Click(Sender: TObject);
    procedure N299Click(Sender: TObject);
    procedure N300Click(Sender: TObject);
    procedure N312Click(Sender: TObject);
    procedure N335Click(Sender: TObject);
    procedure N293Click(Sender: TObject);
    procedure N294Click(Sender: TObject);
    procedure N295Click(Sender: TObject);
    procedure N291Click(Sender: TObject);
    procedure N292Click(Sender: TObject);
    procedure N296Click(Sender: TObject);
    procedure N297Click(Sender: TObject);
    procedure N351Click(Sender: TObject);
    procedure N318Click(Sender: TObject);
    procedure N314Click(Sender: TObject);
    procedure N339Click(Sender: TObject);
    procedure N340Click(Sender: TObject);
    procedure N346Click(Sender: TObject);
    procedure N341Click(Sender: TObject);
    procedure N383Click(Sender: TObject);
    procedure N344Click(Sender: TObject);
    procedure N1102Click(Sender: TObject);
    procedure N381Click(Sender: TObject);
    procedure N345Click(Sender: TObject);
    procedure N349Click(Sender: TObject);
    procedure N369Click(Sender: TObject);
    procedure N371Click(Sender: TObject);
    procedure N373Click(Sender: TObject);
    procedure N375Click(Sender: TObject);
    procedure N377Click(Sender: TObject);
    procedure N378Click(Sender: TObject);
    procedure N385Click(Sender: TObject);
    procedure N392Click(Sender: TObject);
    procedure N279Click(Sender: TObject);
    procedure N284Click(Sender: TObject);
    procedure N324Click(Sender: TObject);
    procedure N393Click(Sender: TObject);
    procedure N285Click(Sender: TObject);
    procedure N394Click(Sender: TObject);
    procedure N280Click(Sender: TObject);
    procedure N286Click(Sender: TObject);
    procedure N395Click(Sender: TObject);
    procedure N282Click(Sender: TObject);
    procedure N287Click(Sender: TObject);
    procedure N274Click(Sender: TObject);
    procedure N275Click(Sender: TObject);
    procedure N276Click(Sender: TObject);
    procedure N281Click(Sender: TObject);
    procedure N283Click(Sender: TObject);
    procedure N368Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N360Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure F11Click(Sender: TObject);
    procedure N362Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure N25Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
    procedure N28Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N17Click(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N262Click(Sender: TObject);
    procedure N305Click(Sender: TObject);
    procedure miGE4105S1Click(Sender: TObject);
    procedure menuExeClick(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N30Click(Sender: TObject);
    procedure N32Click(Sender: TObject);
    procedure N33Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure VerCheckTimerTimer(Sender: TObject);
    procedure N1111Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure GE5508S01Click(Sender: TObject);
    procedure GE5604S01Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N34Click(Sender: TObject);
    procedure a1Click(Sender: TObject);
    procedure miGE4510S0Click(Sender: TObject);
    procedure N36Click(Sender: TObject);
    procedure N37Click(Sender: TObject);
    procedure Excel1Click(Sender: TObject);
    procedure N38Click(Sender: TObject);
    procedure Gold1Click(Sender: TObject);
  private
  { Private declarations }
    procedure SetDispMenu(UserId, UserDept: String);
  public
  { Public declarations }
  end;

var
  GMAIN: TGMAIN;

implementation

uses Gefunc,
    GEgValue,
    DBT1,
    GE8102T0,
    GE8201T0,
    GE8220T0,
    GE8301T0,
    GE8103T0,
    GE8302T0,
    GE8105T0,
    GE8202T0,
    GE8303T0,
    GE8106T0,
    GE8203T0,
    GE8304T0,
    GE8109T0,
    GE8112T0,
    GE8111T0,
    GE8108T0,
    GE8115T0,
    GE8206T0,
    MonAveUseT0,
    GE2201T0,
    GE2202T0,
    GE2203T0,
    GE4101T0,
    GE4106T0,
    GE4101B0,
    GE4107T0,
    GE4102T0,
    GE4103T0,
    GE4104T0,
    GE4202T0,
    GE4405T1,
    GE4407T1,
    GE4406T1,
    GE4416T0,
    GE4409T1,
    GE4408T1,
    GE4414T1,
    GE4403T0,
    GE4401T0,
    GE4503T0,
    GE4506T0,
    GE4501T0,
    GE4502T0,
    GE4601T0,
    GE4605T0,
    GE4627T0,
    GE4602T0,
    GE4609T0,
    GE4629T0,
    GE4607T0,
    GE4504T0,
    GE4411T1,
    GE4508T0,
    GE4509T,
    GE4502T1,
    frmMainT0,
    GE9999T0,
    GE8101T0,
    GE4105T0,
    GE8116T0,
    GE2303T0,
    GE2101T0,
    GE2102T0,
    GE2302T0,
    GE2403T0,
    GE2107T0,
    GE2105T0,
    GE2104T0,
    GE2103T0,
    GE3306T0,
    GE4615T0,
    GE2404T0,
    GE4410T1,
    GE4413T1,
    GE4630T0,
    GE4614T0,
    GE4620T0,
    GE4603T0,
    GE4611T0,
    GE4604T0,
    GE4631T0,
    GE4610T0,
    GE4638T0,
    GE4637T0,
    GE4639T0,
    GE4640T0,
    GE4642T0,
    GE4617T0,
    GE4618T0,
    GE4619T0,
    GE4623T0,
    GE4624T0,
    GE4625T0,
    GE4635T0,
    GE4505T1,
    GE4104T1,
    GE3513T0,
    GE2108T0,
    GE9101T0,
    GE9104T1,
    GE9106T0,
    GE9103T0,
    GE9104T0,
    GE9110T0,
    GE9501T0,
    GE4105T1,
    DBT0,
    GE4507T0,
    GE2105T1,
    frmMainT1,
    GE2303T2,
    GE5220T0,
    GE4102T3,
    GE4609T1,
    uBoard,
    GECommon,
    myQRPrev,
    frmMainT2_2,
    GE5508T0,
    GE5604T0,
    GC8000T,
    GE5605T0,
    GE2405T0,
    GE4510T0,     // 2007.04.11 (+) 소모실적 출력물
    GE3303T0, uGE2201S1, uExcelGEBRDEST, GE9600T0, GE9601T0,GE8102TN,
  OutMonyYearSum;     // 2007.07.18 (+) 일반구매요구 대비 입고현황

{$R *.DFM}

procedure TGMAIN.N19Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8116S0), TGE8116S0, Sender);
end;

procedure TGMAIN.N21Click(Sender: TObject);
begin
  //선납 납품지시 관리
  CreateChildForm(TForm(GE9101S0), TGE9101S0, Sender);
end;

procedure TGMAIN.N22Click(Sender: TObject);
begin
  // 선납 입고 관리
  CreateChildForm(TForm(GE9103S0), TGE9103S0, Sender);
end;

procedure TGMAIN.N23Click(Sender: TObject);
begin
  // 선납 불출 관리
  CreateChildForm(TForm(GE9104S0), TGE9104S0, Sender);
end;

procedure TGMAIN.N15Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4502S1), TGE4502S1, Sender);
end;

procedure TGMAIN.N53Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2203S0), TGE2203S0, Sender);
end;

procedure TGMAIN.LIST1Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE3513S0), TGE3513S0, Sender);
end;

procedure TGMAIN.N99Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4101S0), TGE4101S0, Sender);
end;

procedure TGMAIN.N100Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4102S0), TGE4102S0, Sender);
end;

procedure TGMAIN.N101Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4103S0), TGE4103S0, Sender);
end;

procedure TGMAIN.N102Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4104S0), TGE4104S0, Sender);
end;

procedure TGMAIN.N104Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4106S0), TGE4106S0, Sender);
end;

procedure TGMAIN.N105Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4107S0), TGE4107S0, Sender);
end;

procedure TGMAIN.N29Click(Sender: TObject);
begin
  CreateChildForm(TForm(frmMain2), TfrmMain2, Sender);
end;

procedure TGMAIN.N50Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4501S0), TGE4501S0, Sender);
end;

procedure TGMAIN.N39Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE9600S), TGE9600S, Sender);
end;

procedure TGMAIN.N40Click(Sender: TObject);
begin
  CreateChildForm(TForm(OutMonyYearForm), TOutMonyYearForm, Sender);
  //TForm5 := TForm.Create(self);
  //Form5.Show

end;

procedure TGMAIN.N43Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4605S0), TGE4605S0, Sender);
end;

procedure TGMAIN.N47Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4609S0), TGE4609S0, Sender);
end;

procedure TGMAIN.N147Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4627S0), TGE4627S0, Sender);
end;

procedure TGMAIN.N128Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4416S0), TGE4416S0, Sender);
end;

procedure TGMAIN.X1Click(Sender: TObject);
begin
  close;
end;

procedure TGMAIN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := Cafree;
end;

procedure TGMAIN.FormCreate(Sender: TObject);
var
  KeyState: TKeyBoardState;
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

  GetKeyBoardState(KeyState);
  if (KeyState[vk_Capital] = 0) then
  begin
    KeyState[vk_Capital] := 1;
    SetKeyBoardState(KeyState);
  end;

  (*약제과일경우만 선납관리와 약품재고조정 Visible되고 일반재고조정은 Not Visbile *)
  miPREPAYMENT.Visible    := ((GetDept(S_UserId) = gsPHM) or (s_UserID = gsAdmin));
  miGE4105S1.Visible      := miPREPAYMENT.Visible;
  miGE4105S0.Visible      := ((GetDept(S_UserId) <> gsPHM) or (s_UserID = gsAdmin));
  N34.Visible             := ((GetDept(S_UserId) <> gsPHM) or (s_UserID = gsAdmin));

  miPREPAYMENT.Visible    := False;

  miGE4105S1.Visible      := False;

  APProval_Ini_ReadingSection;
end;

procedure TGMAIN.N333Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2302S0), TGE2302S0, Sender);
end;

procedure TGMAIN.N334Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2403S0), TGE2403S0, Sender);
end;

procedure TGMAIN.N263Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2201S0), TGE2201S0, Sender);
end;

procedure TGMAIN.N268Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2202S0), TGE2202S0, Sender);
end;

procedure TGMAIN.N330Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2203S0), TGE2203S0, Sender);
end;

procedure TGMAIN.N331Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2303S0), TGE2303S0, Sender);
end;

procedure TGMAIN.N315Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2107S0), TGE2107S0, Sender);
end;

procedure TGMAIN.N319Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2105S0), TGE2105S0, Sender);
end;

procedure TGMAIN.N321Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2104S0), TGE2104S0, Sender);
end;

procedure TGMAIN.N320Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2103S0), TGE2103S0, Sender);
end;

procedure TGMAIN.N332Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE3306S0), TGE3306S0, Sender);
end;

procedure TGMAIN.N317Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2404S0), TGE2404S0, Sender);
end;

procedure TGMAIN.N264Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4101S0), TGE4101S0, Sender);
end;

procedure TGMAIN.N265Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4106S0), TGE4106S0, Sender);
end;

procedure TGMAIN.N266Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4102S0), TGE4102S0, Sender);
end;

procedure TGMAIN.N267Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4107S0), TGE4107S0, Sender);
end;

procedure TGMAIN.N302Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4104S0), TGE4104S0, Sender);
end;

procedure TGMAIN.N304Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4202S0), TGE4202S0, Sender);
end;

procedure TGMAIN.miGE4105S0Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4105S0), TGE4105S0, Sender);
end;

procedure TGMAIN.N289Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4405S1), TGE4405S1, Sender);
end;

procedure TGMAIN.N290Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4407S1), TGE4407S1, Sender);
end;

procedure TGMAIN.N306Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4406S1), TGE4406S1, Sender);
end;

procedure TGMAIN.N307Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4413S1), TGE4413S1, Sender);
end;

procedure TGMAIN.N308Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4410S1), TGE4410S1, Sender);
end;

procedure TGMAIN.N336Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4416S0), TGE4416S0, Sender);
end;

procedure TGMAIN.N337Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4409S1), TGE4409S1, Sender);
end;

procedure TGMAIN.N338Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4408S1), TGE4408S1, Sender);
end;

procedure TGMAIN.N309Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4414S1), TGE4414S1, Sender);

end;

procedure TGMAIN.N299Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4403S0), TGE4403S0, Sender);

  GE4403S0.pgControl.ActivePage := GE4403S0.TabSheet3;
  GE4403S0.pgControlChange(Sender);
end;

procedure TGMAIN.N300Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4403S0), TGE4403S0, Sender);

  GE4403S0.pgControl.ActivePage := GE4403S0.TabSheet1;
  GE4403S0.pgControlChange(Sender);
end;

procedure TGMAIN.N312Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4401S0), TGE4401S0, Sender);
end;

procedure TGMAIN.N335Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4403S0), TGE4403S0, Sender);

    GE4403S0.pgControl.ActivePage := GE4403S0.TabSheet2;
    GE4403S0.pgControlChange(Sender);
end;

procedure TGMAIN.N293Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4504S0), TGE4504S0, Sender);

end;

procedure TGMAIN.N294Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4503S0), TGE4503S0, Sender);

end;

procedure TGMAIN.N295Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4506S0), TGE4506S0, Sender);

end;

procedure TGMAIN.N291Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4501S0), TGE4501S0, Sender);
end;

procedure TGMAIN.N292Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4502S0), TGE4502S0, Sender);
end;

procedure TGMAIN.N296Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4601S0), TGE4601S0, Sender);
end;

procedure TGMAIN.N297Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4605S0), TGE4605S0, Sender);
end;

procedure TGMAIN.N351Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4627S0), TGE4627S0, Sender);
end;

procedure TGMAIN.N318Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4101S0), TGE4101S0, Sender);
end;

procedure TGMAIN.N314Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4614S0), TGE4614S0, Sender);
end;

procedure TGMAIN.N339Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4602S0), TGE4602S0, Sender);
end;

procedure TGMAIN.N340Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4603S0), TGE4603S0, Sender);
end;

procedure TGMAIN.N346Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4611S0), TGE4611S0, Sender);
end;

procedure TGMAIN.N341Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4604S0), TGE4604S0, Sender);
end;

procedure TGMAIN.N383Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4631S0), TGE4631S0, Sender);
end;

procedure TGMAIN.N344Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4609S0), TGE4609S0, Sender);
end;

procedure TGMAIN.N1102Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4630S0), TGE4630S0, Sender);
end;

procedure TGMAIN.N381Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE4629S0), TGE4629S0, Sender);

end;

procedure TGMAIN.N345Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4609S1), TGE4609S1, Sender);
end;

procedure TGMAIN.N349Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4615S0), TGE4615S0, Sender);
end;

procedure TGMAIN.N369Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4617S0), TGE4617S0, Sender);
end;

procedure TGMAIN.N371Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4618S0), TGE4618S0, Sender);
end;

procedure TGMAIN.N373Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4619S0), TGE4619S0, Sender);
end;

procedure TGMAIN.N375Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4623S0), TGE4623S0, Sender);
end;

procedure TGMAIN.N377Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4624S0), TGE4624S0, Sender);
end;

procedure TGMAIN.N378Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4625S0), TGE4625S0, Sender);
end;

procedure TGMAIN.N385Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4635S0), TGE4635S0, Sender);
end;

procedure TGMAIN.N392Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8102S0), TGE8102S0, Sender);
end;

procedure TGMAIN.N279Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8201S0), TGE8201S0, Sender);
end;

procedure TGMAIN.N284Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8301S0), TGE8301S0, Sender);
end;

procedure TGMAIN.N324Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8220S0), TGE8220S0, Sender);
end;

procedure TGMAIN.N393Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8103S0), TGE8103S0, Sender);
end;

procedure TGMAIN.N285Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8302S0), TGE8302S0, Sender);
end;

procedure TGMAIN.N394Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8105S0), TGE8105S0, Sender);
end;

procedure TGMAIN.N280Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8202S0), TGE8202S0, Sender);
end;

procedure TGMAIN.N286Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8303S0), TGE8303S0, Sender);
end;

procedure TGMAIN.N395Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8106S0), TGE8106S0, Sender);
end;

procedure TGMAIN.N282Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8203S0), TGE8203S0, Sender);
end;

procedure TGMAIN.N287Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8304S0), TGE8304S0, Sender);
end;

procedure TGMAIN.N274Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8109S0), TGE8109S0, Sender);
end;

procedure TGMAIN.N275Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8112S0), TGE8112S0, Sender);
end;

procedure TGMAIN.N276Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8111S0), TGE8111S0, Sender);
end;

procedure TGMAIN.N281Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8206S0), TGE8206S0, Sender);
end;

procedure TGMAIN.N283Click(Sender: TObject);
begin
  if (GE8101S0 = nil) then
    Application.CreateForm(TGE8101S0, GE8101S0) else
    BringToFrontWindow(GE8101S0);
end;

procedure TGMAIN.N368Click(Sender: TObject);
begin
  if (GE4620S0 = nil) then
    Application.CreateForm(TGE4620S0, GE4620S0) else
    BringToFrontWindow(GE4620S0);
end;

procedure TGMAIN.N5Click(Sender: TObject);
begin
  if (MonAveUseS0 = nil) then
    Application.CreateForm(TMonAveUseS0, MonAveUseS0) else
    BringToFrontWindow(MonAveUseS0);
end;

procedure TGMAIN.N360Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4607S0), TGE4607S0, Sender);
end;

procedure TGMAIN.N6Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8108S0), TGE8108S0, Sender);
end;

procedure TGMAIN.N8Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE8115S0), TGE8115S0, Sender);
end;

procedure TGMAIN.F11Click(Sender: TObject);
begin
  FunctionKey(vk_F1, GMAIN);
end;

procedure TGMAIN.N362Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4610S0), TGE4610S0, Sender);
end;

procedure TGMAIN.N11Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE9999S0), TGE9999S0, Sender);
end;

procedure TGMAIN.N12Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4411S1), TGE4411S1, Sender);
end;

procedure TGMAIN.FormShow(Sender: TObject);
begin
  CaseCart1.Visible := False;
  if (servername = 'SNUDH') then begin
  //if SameText(LowerCase(gsSERVERNAME), 'jmis') then begin
    self.Caption := self.Caption + ' [운영모드]';
    lbl_EnvCaption.Caption :=
          '시스템 운영 환경입니다' + #13 + 'DataBase Name is '
        + DM0.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clGreen;
  end else
  begin
    self.Caption := self.Caption + ' [테스트모드]';
    lbl_EnvCaption.Caption :=
          '개발및 테스트 환경입니다' + #13 + 'DataBase Name is '
        + DM0.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clRed;
  end;

  SetUseExecute(s_UserId, menuExe);
  SetDispMenu(s_UserId, s_DeptCD);
end;

procedure TGMAIN.N13Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4104S1), TGE4104S1, Sender);
end;

procedure TGMAIN.Button1Click(Sender: TObject);
begin
//    CreateChildForm(TForm(GE9104S1), TGE9104S1, Sender);
end;

procedure TGMAIN.N24Click(Sender: TObject);
begin // 선납 반납 불출관리
  CreateChildForm(TForm(GE9106S0), TGE9106S0, Sender);
end;

procedure TGMAIN.N25Click(Sender: TObject);
begin // 선납 정리 관리
  CreateChildForm(TForm(GE9110S0), TGE9110S0, Sender);
end;

procedure TGMAIN.N27Click(Sender: TObject);
begin /// 선납물품재고현황조회
  CreateChildForm(TForm(GE9501S0), TGE9501S0, Sender);
  GE9501S0.pgControl.TabIndex := 0;
  GE9501S0.pgControlChange(Sender);
end;

procedure TGMAIN.N28Click(Sender: TObject);
begin /// 선납입출고현황
  CreateChildForm(TForm(GE9501S0), TGE9501S0, Sender);
  GE9501S0.pgControl.TabIndex := 1;
  GE9501S0.pgControlChange(Sender);
end;

procedure TGMAIN.N10Click(Sender: TObject);
begin
  Cascade;
end;

procedure TGMAIN.N14Click(Sender: TObject);
begin
  TileMode := tbVertical;
  Tile;
end;

procedure TGMAIN.N16Click(Sender: TObject);
begin
  TileMode := tbHorizontal;
  Tile;
end;

procedure TGMAIN.N17Click(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGMAIN.N18Click(Sender: TObject);
var
  i: Integer;
begin
  with GMAIN do begin
    for i := MDIChildCount - 1 downto 0 do MDIChildren[i].Close;
  end;
end;

procedure TGMAIN.N262Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2101S0), TGE2101S0, Sender);
end;

procedure TGMAIN.N305Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2102S0), TGE2102S0, Sender);
end;

procedure TGMAIN.miGE4105S1Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4105S1), TGE4105S1, Sender);
end;

procedure TGMAIN.menuExeClick(Sender: TObject);
begin
  if TMenuItem(Sender).Name = 'menuExe' then Exit;
  moveApplication(TMenuItem(Sender).Name);
end;

procedure TGMAIN.N20Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4507S0), TGE4507S0, Sender);
end;

procedure TGMAIN.N30Click(Sender: TObject);
begin
  // 납품지시 대비 입고현황
  CreateChildForm(TForm(GE2303S2), TGE2303S2, Sender);
end;

procedure TGMAIN.N32Click(Sender: TObject);
begin
  // 계정별 구매예산 집행내역
  CreateChildForm(TForm(GE5220S0), TGE5220S0, Sender);
end;

procedure TGMAIN.N33Click(Sender: TObject);
begin
  //불출처치약집계표
  CreateChildForm(TForm(GE4102S3), TGE4102S3, Sender);
end;

procedure TGMAIN.N1Click(Sender: TObject);
begin
  CreateChildForm(TForm(frmBoard), TfrmBoard, Sender);
end;

procedure TGMAIN.VerCheckTimerTimer(Sender: TObject);
begin
  Refresh;
end;

procedure TGMAIN.N1111Click(Sender: TObject);
begin
  CreateChildForm(TForm(frmMain2_2), TfrmMain2_2, Sender);
end;

procedure TGMAIN.N3Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4505S1), TGE4505S1, Sender);
end;

procedure TGMAIN.GE5508S01Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE5508S0), TGE5508S0, Sender);
end;

procedure TGMAIN.GE5604S01Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE5604S0), TGE5604S0, Sender);
end;

procedure TGMAIN.N4Click(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    // 근태사항관리
    if GC8000S = nil then begin
      GC8000S := TGC8000S.create(Application); //화면을 활성화
      GC8000S.showModal
    end else
    begin
      GC8000S.WindowState := wsNormal;
      GC8000S.showModal;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGMAIN.N34Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE2405S0), TGE2405S0, Sender);
end;

procedure TGMAIN.a1Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE5605S0), TGE5605S0, Sender);
end;

procedure TGMAIN.miGE4510S0Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE4510S0), TGE4510S0, Sender);   // 2007.04.11 소모실적 출력물
end;

procedure TGMAIN.SetDispMenu(UserId, UserDept: String);
begin
//   miGE4510S0.Visible := AnsiCompareText(UserDept, '22BB') = 0;   //  원무과 일때만 보임
end;

////////////////// 2007-07-18 (+)
procedure TGMAIN.N36Click(Sender: TObject);
begin
  // 일반구매요구 대비 입고현황
  CreateChildForm(TForm(GE3303S0), TGE3303S0, Sender);
end;
////////////////////////////////////////////////
procedure TGMAIN.N37Click(Sender: TObject);
begin
  if (GE2201S1 = Nil) then Application.CreateForm(TGE2201S1, GE2201S1);
  GE2201S1.BringToFront();
end;

procedure TGMAIN.Excel1Click(Sender: TObject);
begin
  if ExcelGEBRDEST = Nil then Application.CreateForm(TExcelGEBRDEST, ExcelGEBRDEST);
  ExcelGEBRDEST.BringToFront();
end;

procedure TGMAIN.N38Click(Sender: TObject);
begin
    CreateChildForm(TForm(GE9600S), TGE9600S, Sender);
end;

procedure TGMAIN.Gold1Click(Sender: TObject);
begin
 CreateChildForm(TForm(GE9601S), TGE9601S, Sender);
end;

end.

