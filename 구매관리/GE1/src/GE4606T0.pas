{==============================================================================
   화일이름 : GE4606T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 출력관리 불출 일계표출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4606T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,     ADODB;

type
  TGE4606S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label13: TLabel;
    Label11: TLabel;
    combx_Dept: TComboBox;
    dtp_Dte: TDateTimePicker;
    StaticText1: TStaticText;
    rg_Mtrcd: TRadioGroup;
    Label1: TLabel;
    Label3: TLabel;
    rg_Part: TRadioGroup;
    combx_Part: TComboBox;
    pn_MtrCd: TPanel;
    Label2: TLabel;
    ed_MtrCd: TEdit;
    ed_MtrCd2: TEdit;
    Label4: TLabel;
    BitBtn1: TBitBtn;
    CDSet_GetDeliver: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure rg_PartClick(Sender: TObject);
    procedure rg_MtrcdClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_CloseClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4606S0: TGE4606S0;

implementation

uses GE4606B0, GEFunc, GE4606T1, GEWait, DBT0;

{$R *.DFM}


procedure TGE4606S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := Cafree;
   GE4606S0 := nil;
end;

procedure TGE4606S0.Bbt_PreviewClick(Sender: TObject);
var sPart : String;
begin
  ShowWait(7);
  Application.ProcessMessages;

  GE4606R0 := TGE4606R0.Create(Application);

  with GE4606R0 do  begin
    case rg_Part.ItemIndex of
      0 : sPart := '전 체';
      1 : sPart := combx_Part.Text;
    end;
    QRLabel3.Caption :=  'P A R T :  ' + sPart;
    QRLabel4.Caption :=  '불출일자:  ' + DateToStr(dtp_Dte.Date);
    QRLabel17.Caption := '부    서:  ' + StaticText1.Caption;

    CDSet_DailyOut.Active := False;
    with CDSet_DailyOut.SQL do begin
    	Clear;
      ADD('select                                                           ');
      ADD('	  A.DEPT_CD		DEPT_CD,                                          ');
      ADD('	  convert(char, A.SEQ)			SEQ,                                                ');
      ADD('	  A.RECE_DEPT_CD		RECE_DEPT_CD,                               ');
      ADD('	  isnull(B.QTY,0) 		QTY,                                      ');
      ADD('	  B.ASSET_CLS		ASSET_CLS,                                      ');
      ADD('	  B.MTR_CD		MTR_CD,                                           ');
      ADD('	  B.MTR_SUBCD		MTR_SUBCD,                                      ');
      ADD('	  C.MTR_NM_KOR		MTR_NM_KOR,                                   ');
      ADD('	  C.MTR_NM_ENG2		MTR_NM_ENG2,                                  ');
      ADD('	  C.SZ			SZ,                                                 ');
      ADD('	  C.UNT			UNT,                                                ');
      ADD('	  A.TOUT_DTE		TOUT_DTE                                        ');	
      ADD('from GEMDPOCT A, GEMDPODT B, GEMTCDIT C                          ');
      ADD('Where A.TOUT_CLS  = B.TOUT_CLS                                   ');
      ADD(' And  A.DEPT_CD   = B.DEPT_CD                                    ');
      ADD(' And  A.YR        = B.YR                                         ');
      ADD(' And  A.SEQ       = B.SEQ                                        ');
      ADD(' And  B.ASSET_CLS = C.ASSET_CLS                                  ');
      ADD(' And  B.MTR_CD    = C.MTR_CD                                     ');
      ADD(' And  B.MTR_SUBCD = C.MTR_SUBCD                                  ');
      ADD(' AND  A.DEPT_CD   = '''+combx_Dept.text+'''                              ');
      ADD(' AND  A.TOUT_DTE  = '''+FormatDateTime('yyyy-mm-dd',DTP_Dte.Date)+'''    ');
      ADD(' And  A.RECE_DEPT_CD IN (SELECT DEPT_CD                          ');
      ADD('                          FROM  GEDELIVR                         ');
      ADD('                         WHERE DELIVER = isnull('''+combx_Part.text+''', DELIVER)     ');
      ADD('                          AND  MGT_DEPT = '''+combx_Dept.text+''')                    ');
      ADD(' ORDER BY MTR_CD, RECE_DEPT_CD 																	                     ');
//      ParamByName('I_MGT_DEPT').value := combx_Dept.text;
//      ParamByName('I_DTE').value      := FormatDateTime('yyyy-mm-dd',DTP_Dte.Date);
//      ParamByName('I_DELIVER').value  := combx_Part.text;
    end;
    CDSet_DailyOut.Active := True;
//    CDSet_DailyOut.IndexFieldNames := 'MTR_CD;RECE_DEPT_CD';

    CDSet_DailyOut.Filtered := False;
    CDSet_DailyOut.Filter := '';

    case rg_Mtrcd.ItemIndex of
      0 : CDSet_DailyOut.Filter := '';
      1 : begin
            if (ed_MtrCd.Text <> '') and (ed_MtrCd2.Text <> '') then begin
              CDSet_DailyOut.Filter   := 'MTR_CD >= ''' + ed_MtrCd.Text
                                       + ''' AND MTR_CD <= ''' + ed_MtrCd2.Text + '''';
              CDSet_DailyOut.Filtered := true;
            end;
          end;
    end;

    HideWait;

    if CDSet_DailyOut.RecordCount < 1 then begin
       MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
       Exit;
    end;

    if TBitBtn(Sender).Name = 'Bbt_Preview' then QuickRep1.PreviewModal
                                            else QuickRep1.Print;

    Free;
  end;
end;

procedure TGE4606S0.rg_PartClick(Sender: TObject);
begin
  case rg_Part.ItemIndex of
    0 : begin
          combx_Part.Text := '';
          combx_Part.Visible := False;
        end;
    1 : combx_Part.Visible := True;
  end;
end;

procedure TGE4606S0.rg_MtrcdClick(Sender: TObject);
begin
  case rg_Mtrcd.ItemIndex of
    0 : begin
          ed_MtrCd.Text := '';
          ed_MtrCd2.Text := '';
          pn_MtrCd.Visible := False;
        end;
    1 : begin
          pn_MtrCd.Visible := True;
          ed_MtrCd.SetFocus;
        end;
  end;
end;

procedure TGE4606S0.FormCreate(Sender: TObject);
begin
   dtp_Dte.Date := Date;

   combx_Part.Items.Clear;
   combx_Part.Items.Clear;
   with CDSet_GetDeliver do
   begin
     Close;
     with SQL do begin
     	Clear;
      ADD('	Select  Distinct                             ');
      ADD('	      		DELIVER,                     ');
      ADD('	      		convert(char, '''') DEPT_CD,                  ');
      ADD('	      		MGT_DEPT                     ');
      ADD('	from    GEDELIVR                             ');
      if Trim(combx_Dept.Text) <> '' then
	      ADD('	Where  MGT_DEPT = '''+combx_Dept.Text+'''                      ');
     end;
     Open;
     First;
     while not EOF do
     begin
       combx_Part.Items.Add(FieldByName('DELIVER').Value);
       Next;
     end;
   end;

end;

procedure TGE4606S0.bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGE4606S0.BitBtn1Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if GE4606S1 = nil then
    Application.CreateForm(TGE4606S1, GE4606S1)
  else
    BringWindowToTop(GE4606S1.Handle);
  Screen.Cursor := crDefault;
end;

end.
