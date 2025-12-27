unit GE8102TN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, Grids, AdvObj, BaseGrid, AdvGrid, AdvCGrid, StdCtrls,
  Gauges, Buttons, ExtCtrls;

type
  TGE8102SN = class(TForm)
    Panel1: TPanel;
    btn_excel2: TSpeedButton;
    btn_close2: TSpeedButton;
    btn_save: TSpeedButton;
    Label1: TLabel;
    Gauge1: TGauge;
    lb_count: TLabel;
    GroupBox1: TGroupBox;
    btn_search2: TSpeedButton;
    Panel2: TPanel;
    StringGrid1: TAdvColumnGrid;
    pl_Wait2: TPanel;
    OpenDialog1: TOpenDialog;
    AQuery: TADOQuery;
    Label2: TLabel;
    cbx_ACCT_CD: TComboBox;
    Label3: TLabel;
    procedure btn_excel2Click(Sender: TObject);
    procedure btn_close2Click(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
      procedure ClearStringGride;
      procedure StringGrid_Title_Setting;
      procedure sysDelay(aMs: Longint);

  public
    { Public declarations }
  end;

var
  GE8102SN: TGE8102SN;


implementation

uses DBT0, DBT1;

{$R *.dfm}

procedure TGE8102SN.StringGrid_Title_Setting;
var
   i: Integer;
begin
   ClearStringGride;
   StringGrid1.FixedRows := 1;
   StringGrid1.ColCount := 6;
   StringGrid1.RowCount := 5;
   StringGrid1.Cells[ 0, 0] := '물품코드';
   StringGrid1.Cells[ 1, 0] := '물품명(한글)';
   StringGrid1.Cells[ 2, 0] := '물품명(영문)';
   StringGrid1.Cells[ 3, 0] := '규격';
   StringGrid1.Cells[ 4, 0] := '최종구입단가';
   StringGrid1.Cells[ 5, 0] := '공급처코드';

end;

procedure TGE8102SN.ClearStringGride;
var
   i, j: Integer;
begin
   for i := 0 to StringGrid1.ColCount - 1 do
   begin
      for j := 0 to StringGrid1.RowCount - 1 do
      begin
         StringGrid1.Cells[i, j] := '';
      end;
   end;
end;

procedure TGE8102SN.sysDelay(aMs: Longint);
var
    TickCount: LongInt;
begin
    aMs := aMs * 1000;
    TickCount := GetTickCount;
    while GetTickCount - TickCount < aMs do
        Application.ProcessMessages;
end;

procedure TGE8102SN.btn_excel2Click(Sender: TObject);
begin
    pl_Wait2.Visible := True;
    pl_Wait2.Caption :='EXCEL을 불러오는 중 입니다.잠시만 기다리세요!';
    sysDelay(1);

   ClearStringGride;
   StringGrid_Title_Setting ;
   StringGrid1.ColCount := 6;
   if OpenDialog1.Execute then
   begin
      if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
         StringGrid1.LoadFromXLS(OpenDialog1.FileName)
      else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
         StringGrid1.LoadFromCSV(OpenDialog1.FileName);
   end;

   Label2.Caption := '건수 : '+ IntToStr(StringGrid1.RowCount-1) +'건' ;

   pl_Wait2.Visible := False;

end;

procedure TGE8102SN.btn_close2Click(Sender: TObject);
begin
 Close;
end;

procedure TGE8102SN.btn_saveClick(Sender: TObject);
var
 aQuery  : TADOQuery;
 i ,nliInx :integer;
 MTR_CD   ,MTR_NM_KOR  ,MTR_NM_ENG2   , SZ    ,  LST_PRC ,VENDOR_CD ,  ACCT_CD
 :string;
begin

   if trim(cbx_ACCT_CD.Text) =''then
   begin
    showmessage('계정과목을 선택하세요!');
    exit;
   end;

    Gauge1.Visible  := true;

    pl_Wait2.Visible := True;
    pl_Wait2.Caption :='EXCEL을 저장 중 입니다.잠시만 기다리세요!';
    sysDelay(1);

    lb_count.Caption := '업로드 건수 :'+  FormatFloat('#,#0',StringGrid1.RowCount-1  ) + '건' ;
                                          //IntToStr(StringGrid1.RowCount-1) +' 건' ;

   Gauge1.MinValue := 0;
   Gauge1.MaxValue := StringGrid1.RowCount - 1;

  aQuery := TADOQuery.Create(Application);
  aQuery.Connection := DM0.ADOConnection1;

  //1.엑셀로 로드한 값을 insert하는 roope
   FOR i := 1 to StringGrid1.RowCount-1 DO
   BEGIN
     MTR_CD	     := trim(StringGrid1.Cells[ 0, i]);
   If  trim(MTR_CD) <> '' Then
   Begin
     MTR_NM_KOR	 := trim(StringGrid1.Cells[ 1, i]);
     MTR_NM_ENG2 := trim(StringGrid1.Cells[ 2, i]);
     SZ      	   := trim(StringGrid1.Cells[ 3, i]);
     LST_PRC		 := StringReplace(StringGrid1.Cells[4,i], ',', '', [rfReplaceAll ]);
     VENDOR_CD	 := trim(StringGrid1.Cells[ 5, i]);
     ACCT_CD     := copy(trim(cbx_ACCT_CD.Text),1,5);


      Begin
          with aQuery do
           begin
             Close;
             //A.GEMTCDIT    물품코드정보
             sql.Clear;
             Sql.Add('IF NOT EXISTS  (                         ');
             sql.Add('   SELECT  MTR_CD                        ');
             sql.Add('   FROM GEMTCDIT                         ');
             sql.Add('  WHERE  MTR_CD     =''' + MTR_CD + ''') ');
             sql.Add('Begin                          ');
             Sql.Add(' INSERT INTO GEMTCDIT          ');
             sql.Add('         (MTR_CD               ');
             sql.Add('         ,MTR_NM_KOR	         ');
             sql.Add('         ,MTR_NM_ENG2	         ');
             sql.Add('         ,SZ        	         ');
             sql.Add('         ,LST_PRC	             ');
             sql.Add('         ,VENDOR_CD	           ');
             //*기공물 고정값
             sql.Add('         ,ASSET_CLS            ');
             sql.Add('         ,MTR_SUBCD            ');
             sql.Add('         ,MGT_DEPT             ');
             sql.Add('         ,ACCT_CD              ');
             sql.Add('         ,INS_CLS              ');
             sql.Add('         ,SUGA_DTE             ');
             sql.Add('         ,UNT                  ');
             sql.Add('         ,CASE_UNT             ');
             sql.Add('         ,CONV_QTY             ');
             sql.Add('         ,DCMAL_YN             ');
             sql.Add('         ,LST_CONT_DTE         ');
             sql.Add('         ,LAST_CONT_EDTE       ');
             sql.Add('         ,PRC_CONT_YN          ');
             sql.Add('         ,BUY_REQ_YN           ');
             sql.Add('         ,INP_LIST_CD          ');
             sql.Add('         ,SELF_PROD_CD         ');
             sql.Add('         ,CHK_YN               ');
             sql.Add('         ,MGT_CLS              ');
             sql.Add('         ,SAVE_CLS             ');
             sql.Add('         ,G_CNV                ');
             sql.Add('         ,GAR_RAT              ');
             sql.Add('         ,REG_DTE              ');
             sql.Add('         ,DEL_YN               ');
             sql.Add('         ,UPDT_DTE             ');
             sql.Add('         ,UPDTPS )             ');
             sql.Add(' VALUES (                                ');
             sql.Add('         ''' + MTR_CD        +'''        ');
             sql.Add('        ,''' + MTR_NM_KOR	   +'''        ');
             sql.Add('        ,''' + MTR_NM_ENG2	 +'''        ');
             sql.Add('        ,''' + SZ          	 +'''        ');
             sql.Add('        ,convert(int,''' + LST_PRC +''') ');
             sql.Add('        ,''' + VENDOR_CD	   +'''        ');
             //*기공물 고정값
             sql.Add('       ,''1''              ');                //ASSET_CLS
             sql.Add('       ,''01''             ');                //MTR_SUBCD
             sql.Add('       ,''22BB''           ');                //MGT_DEPT
             sql.Add('       ,'''+ ACCT_CD +'''  ');                //ACCT_CD
             sql.Add('       ,''N''              ');                //INS_CLS
             sql.Add('       ,''9999-12-31''     ');                //SUGA_DTE
             sql.Add('       ,''EA''             ');                //UNT
             sql.Add('       ,''EA''             ');                //CASE_UNT
             sql.Add('       , 1                 ');                //CONV_QTY
             sql.Add('       ,''N''              ');                //DCMAL_YN
             sql.Add('       ,''9999-12-31''     ');                //LST_CONT_DTE
             sql.Add('       ,''9999-12-31''     ');                //LAST_CONT_EDTE
             sql.Add('       ,''N''              ');                //PRC_CONT_YN
             sql.Add('       ,''Y''              ');                //BUY_REQ_YN
             sql.Add('       ,''N''              ');                //INP_LIST_CD
             sql.Add('       ,''N''              ');                //SELF_PROD_CD
             sql.Add('       ,''N''              ');                //CHK_YN
             sql.Add('       ,''N''              ');                //MGT_CLS
             sql.Add('       ,''2''              ');                //SAVE_CLS
             sql.Add('       , 1                 ');                //G_CNV
             sql.Add('       , 0                 ');                //GAR_RAT
             sql.Add('       ,convert(char(10),getdate(),112) ');   //REG_DTE
             sql.Add('       ,''N''                           ');   //DEL_YN
             sql.Add('       ,convert(char(10),getdate(),112) ');   //UPDT_DTE
             sql.Add('       ,''' + s_UserID   +''' )         ');   //UPDTPS
             sql.Add(' End                                    ');
             //aQuery.SQL.SaveToFile('C:\GEMTCDIT.TXT');
            ExecSQL;

            //B.GEMDPSRT 재고원장테이블과 셋트임
             sql.Clear;
             Sql.Add('IF NOT EXISTS  (                         ');
             sql.Add('   SELECT  MTR_CD                        ');
             sql.Add('   FROM GEMDPSRT                         ');
             sql.Add('  WHERE  MTR_CD     =''' + MTR_CD + ''') ');
             sql.Add('Begin                          ');
             Sql.Add(' INSERT INTO GEMDPSRT          ');
             sql.Add('         (MTR_CD               ');
             sql.Add('         ,ASSET_CLS            ');
             sql.Add('         ,MTR_SUBCD            ');
             sql.Add('         ,CURR_STCK_QTY        ');
             sql.Add('         ,PRC                  ');
             sql.Add('         ,CURR_STCK_MONY       ');
             sql.Add('         ,MON_AVR_USE          ');
             sql.Add('         ,PROT_STCK            ');
             sql.Add('         ,SOME_STCK            ');
             sql.Add('         ,AVAIL_STCK           ');
             sql.Add('         ,FIR_STCK_QTY         ');
             sql.Add('         ,USE_UNT              ');
             sql.Add('         ,USE_CONV_QTY      )  ');
             sql.Add(' VALUES (                          ');
             sql.Add('         ''' + MTR_CD        +'''  ');
             sql.Add('         , ''1''       ');   // ASSET_CLS
             sql.Add('         , ''01''      ');   // MTR_SUBCD
             sql.Add('         , 0           ');   // CURR_STCK_QTY
             sql.Add('         , 0           ');   // PRC
             sql.Add('         , 0           ');   // CURR_STCK_MONY
             sql.Add('         , 0           ');   // MON_AVR_USE
             sql.Add('         , 0           ');   // PROT_STCK
             sql.Add('         , 0           ');   // SOME_STCK
             sql.Add('         , 0           ');   // AVAIL_STCK
             sql.Add('         , 0           ');   // FIR_STCK_QTY
             sql.Add('         , ''EA''      ');   // USE_UNT
             sql.Add('         , 1         ) ');   // USE_CONV_QTY
             sql.Add(' End                                    ');
             //aQuery.SQL.SaveToFile('C:\GEMTCDIT.TXT');
            ExecSQL;

            Gauge1.Progress := i;
        end;
      End;
   End;
   END;
    aQuery.Close;
    aQuery.Free;
   showmessage('저장되었습니다.');
   pl_Wait2.Visible := False;
end;

procedure TGE8102SN.FormShow(Sender: TObject);
begin
   ClearStringGride;
   StringGrid_Title_Setting ;
   cbx_ACCT_CD.ItemIndex := 0;
end;

end.
