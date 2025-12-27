// 프로그램명 : 근무현황인쇄(GA5810S)
unit GA5810T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, ComCtrls, Db, DBClient, Grids, DBGrids,
  Spin, Variants, ADODB;

type
  TGA5810S = class(TForm)
    rg_1: TRadioGroup;
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    gbbx_1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label10: TLabel;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox0507: TDBLookupComboBox;
    DTP_from: TDateTimePicker;
    DTP_to: TDateTimePicker;
    DBLCBox099: TDBLookupComboBox;
    DS8420R: TDataSource;
    DS8430R: TDataSource;
    DS8860R: TDataSource;
    cbb_Dept: TComboBox;
    bbt_Preview: TBitBtn;
    Panel5: TPanel;
    Panel1: TPanel;
    gbbx_2: TGroupBox;
    Label4: TLabel;
    DTP1: TDateTimePicker;
    Label6: TLabel;
    DBLCBox099_2: TDBLookupComboBox;
    cbb_DEPT2: TComboBox;
    DS8910R: TDataSource;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    DS8850R: TDataSource;
    gbbx_0: TGroupBox;
    Label001: TLabel;
    Label002: TLabel;
    SpinEditYY: TSpinEdit;
    combx_MM: TComboBox;
    Panel3: TPanel;
    CDSet8850R: TADOQuery;
    CDSet8850RLu_DEPT_CD: TStringField;
    CDSet8850RDEPT_CD: TStringField;
    CDSet8850ROT: TBCDField;
    CDSet8850RHOLI: TBCDField;
    CDSet8850RNGT: TBCDField;
    CDSet8850RNNGT: TBCDField;
    CDSet8850ROT2: TBCDField;
    CDSet8850RHOLI2: TBCDField;
    CDSet8850RNGT2: TBCDField;
    CDSet8850RNNGT2: TBCDField;
    CDSet8860R: TADOQuery;
    CDSet8860RMM: TStringField;
    CDSet8860ROT: TBCDField;
    CDSet8860RHOLI: TBCDField;
    CDSet8860RNGT: TBCDField;
    CDSet8860RNNGT: TBCDField;
    CDSet8860RTVAC: TBCDField;
    CDSet1: TADOQuery;
    CDSet1DTE: TStringField;
    CDSet8910R: TADOQuery;
    CDSet8910RDEPT_CD: TStringField;
    CDSet8910RCa_TOTALCNT: TIntegerField;
    CDSet8910RCa_REMAINCNT: TIntegerField;
    CDSet8910RDEPT_NM: TStringField;
    CDSet8910RYNCNT: TIntegerField;
    CDSet8910RMCHT: TIntegerField;
    CDSet8910RLCNT: TIntegerField;
    CDSet8420R: TADOQuery;
    CDSet8420RNM: TStringField;
    CDSet8420RDEPT_CD: TStringField;
    CDSet8420RID: TStringField;
    CDSet8420RDTE: TStringField;
    CDSet8420RLu_DEPT_CD: TStringField;
    CDSet8430R: TADOQuery;
    CDSet8430RNM: TStringField;
    CDSet8430RDEPT_CD: TStringField;
    CDSet8430RID: TStringField;
    CDSet8430RLu_DEPT_CD: TStringField;
    CDSet8420ROT: TBCDField;
    CDSet8420RHOLI: TBCDField;
    CDSet8420RNGT: TBCDField;
    CDSet8420RNNGT: TBCDField;
    CDSet8420RTVAC: TBCDField;
    CDSet8430ROT: TBCDField;
    CDSet8430RHOLI: TBCDField;
    CDSet8430RNGT: TBCDField;
    CDSet8430RNNGT: TBCDField;
    CDSet8430RTVAC: TBCDField;
    Memo1: TMemo;
    CDSet8850RNCARR: TBCDField;
    CDSet8850RNCARR2: TBCDField;
    CDSet8860RNCARR: TBCDField;
    CDSet8420RN_CARRYOVER: TBCDField;
    CDSet8430RNCARR: TBCDField;
    CDSet8910RID: TStringField;
    CDSet8910RNM: TStringField;
    BitBtn1: TBitBtn;
    CDSet8860RID: TStringField;
    CDSet8860RNM: TStringField;
    CDSet8860RDEPT_NAME: TStringField;
    CheckBox1: TCheckBox;
    ComboBox1: TComboBox;
    procedure bbt_printClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure DBLCBox005Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure rg_1Click(Sender: TObject);
    procedure cbb_DEPT2Exit(Sender: TObject);
    procedure cbb_DEPT2KeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox099_2Enter(Sender: TObject);
    procedure DBLCBox099_2KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure CDSet8910RCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    st_DeptCd : TStringList;
  public
    { Public declarations }
  end;

var
  GA5810S: TGA5810S;

implementation

uses
    GA8850B, GA8860B, GA8910B, GA8420B, GADMCOT,  GA8430B,  mUtils    ;

{$R *.DFM}

procedure TGA5810S.bbt_printClick(Sender: TObject);
var
  s_Date, sString : String;
begin
  try
    Screen.Cursor := crHourGlass;

    if GADMCOS.CDSet_Sysdate.Active  = False then
       GADMCOS.CDSet_Sysdate.Active := True;

    sString := '';

    case rg_1.ItemIndex of
    -1 :
       begin
          ShowMessage('출력물을 선택하십시오.');
          Exit;
       end;
    0 :  //전년월초과근무비교표
       begin
          if combx_MM.Text ='' then
          begin
            ShowMessage('월을 선택하십시오');
            Exit;
          end;

          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8850R					|
          //	Description	: 전년월 초과근무비교표를 출력한다.			|
          //	AUTHOR		: 노석						        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          CDSet8850R.Close;
          CDSet8850R.SQL.Clear;

          sString := ' SELECT '
                    +'     DEPT_CD,                   '
                    +'     ISNULL(SUM(AAA), 0) OT,    '
                    +'     ISNULL(SUM(BBB), 0) HOLI,  '
                    +'     ISNULL(SUM(CCC), 0) NGT,   '
                    +'     ISNULL(SUM(DDD), 0) NNGT,  '
                    +'     ISNULL(SUM(III), 0) NCARR, '
                    +'     ISNULL(SUM(EEE), 0) OT2,   '
                    +'     ISNULL(SUM(FFF), 0) HOLI2, '
                    +'     ISNULL(SUM(GGG), 0) NGT2,  '
                    +'     ISNULL(SUM(HHH), 0) NNGT2, '
                    +'     ISNULL(SUM(JJJ), 0) NCARR2 '
                    +' FROM '
                    +' ( SELECT  '
                    +'      DEPT_CD,                  '
                    +'      SUM(OT) AAA,              '
                    +'      SUM(HOLI) BBB,            '
                    +'      SUM(NGT) CCC,             '
                    +'      SUM(NNGT) DDD,            '
                    +'      SUM(N_CARRYOVER) III,     '
                    +'      0 EEE,                    '
                    +'      0 FFF,                    '
                    +'      0 GGG,                    '
                    +'      0 HHH,                    '
                    +'      0 JJJ                     '
                    +'      FROM GASPWRKT             '
                    +'      WHERE SUBSTRING(DTE,1,6) = ''' + IntToStr(SpinEditYY.Value-1)+combx_MM.Text + ''' '
                    +'      AND APPR_YN IN (''Y'', ''y'') '
                    +'      GROUP BY DEPT_CD          '
                    +' UNION '
                    +'   SELECT '
                    +'     DEPT_CD,                   '
                    +'     0 AAA,                     '
                    +'     0 BBB,                     '
                    +'     0 CCC,                     '
                    +'     0 DDD,                     '
                    +'     0 III,                     '
                    +'     SUM(OT) EEE,               '
                    +'     SUM(HOLI) FFF,             '
                    +'     SUM(NGT) GGG,              '
                    +'     SUM(NNGT) HHH,             '
                    +'     SUM(N_CARRYOVER) JJJ       '
                    +'     FROM GASPWRKT              '
                    +'     WHERE SUBSTRING(DTE,1,6) = ''' + IntToStr(SpinEditYY.Value)+combx_MM.Text + ''' '
                    +'     AND APPR_YN IN (''Y'', ''y'') '
                    +'     GROUP BY DEPT_CD ) A '
                    +' GROUP BY DEPT_CD';

          CDSet8850R.SQL.Text := sString;
          Memo1.Text := CDSet8850R.SQL.Text;
          CDSet8850R.Open;

          if CDSet8850R.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            Exit;
          end;

          GA8850R := TGA8850R.create(Application);

          GA8850R.QRLabel01.Caption := IntToStr(SpinEditYY.Value-1)+'년 '+ combx_MM.Text +'월 부서별 초과근무';
          GA8850R.QRLabel02.Caption := IntToStr(SpinEditYY.Value)+'년 '+ combx_MM.Text +'월 부서별 초과근무';
          GA8850R.QRLabelT.Caption :=  IntToStr(SpinEditYY.Value-1)+' ~ '+ IntToStr(SpinEditYY.Value)+'년 '
                                      + combx_MM.Text +'월 초과근무 비교';

          Screen.Cursor := crDefault ;
          GA8850R.QuickRep1.preview;
          GA8850R.Close;
       end;
    1 :  //월별초과근무현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8860R					|
          //	Description	: 월별초과근무현황을 조회한다.				|
          //	AUTHOR		: 야정호					        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          CDSet8860R.Close;
          CDSet8860R.SQL.Clear;

          CDSet8860R.Sql.Add('  SELECT A.ID,NM,DEPT_NAME,       ');
          CDSet8860R.Sql.Add('     SUBSTRING(A.DTE,5,2)	MM,     ');
          CDSet8860R.Sql.Add('     SUM(A.OT)	            OT,   ');
          CDSet8860R.Sql.Add('     SUM(A.HOLI)	          HOLI, ');
          CDSet8860R.Sql.Add('     SUM(A.NGT)	          NGT,  '  );
          CDSet8860R.Sql.Add('     SUM(A.NNGT)	          NNGT, ');
          CDSet8860R.Sql.Add('     SUM(A.TVAC)	          TVAC, ');
          CDSet8860R.Sql.Add('     SUM(A.N_CARRYOVER)	  NCARR '  );
          CDSet8860R.Sql.Add(' FROM GASPWRKT A, GAINSAMT_VIEW B ');
          CDSet8860R.Sql.Add(' WHERE A.ID = B.ID                ');
          if DBLCBox099.Text <> '' then
               CDSet8860R.Sql.Add(' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
          if DBLCBox005.Text <> '' then
               CDSet8860R.Sql.Add(' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
               CDSet8860R.Sql.Add(' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');
          if (DateToStr2(DTP_from.Date) <> '') And (DateToStr2(DTP_to.Date) <> '') then
               CDSet8860R.Sql.Add(' AND A.DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' + DateToStr2(DTP_to.Date) + ''' ');

          CDSet8860R.Sql.Add(' AND A.APPR_YN IN (''Y'', ''y'') ');
          if CheckBox1.Checked = True then
              CDSet8860R.Sql.Add(' AND DATEPART(WEEKDAY,CONVERT(DATE,A.DTE)) = ' + IntToStr(ComboBox1.ItemIndex + 1)  + '');
          CDSet8860R.Sql.Add(' GROUP BY A.ID,NM,DEPT_NAME,SUBSTRING(A.DTE,5,2) ');
          CDSet8860R.Sql.Add(' ORDER BY DEPT_NAME,A.ID,NM,SUBSTRING(A.DTE,5,2) DESC');


          Memo1.Text := CDSet8860R.SQL.Text;
          CDSet8860R.Open;

          if CDSet8860R.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            Exit;
          end;

          GA8860R := TGA8860R.create(Application);

          if Length(DBLCBox099.KeyValue) = 0 then
            GA8860R.QRlbl_dept.Caption := '전체'
          else
            GA8860R.QRlbl_dept.Caption := DBLCBox099.Text;

          if Length(DBLCBox005.KeyValue) = 0 then
            GA8860R.QRlbl_jobtype.Caption := '전체'
          else
            GA8860R.QRlbl_jobtype.Caption := DBLCBox005.Text;

          if Length(DBLCBox0507.KeyValue) = 0 then
            GA8860R.QRlbl_posrk.Caption := '전체'
          else
            GA8860R.QRlbl_posrk.Caption := DBLCBox0507.Text;

          s_Date := DateToStr2(DTP_from.Date);
          GA8860R.QRlbl_date_start.Caption :=  copy(s_Date,1,4)+'년 '+
                                               copy(s_Date,5,2)+'월 '+
                                               copy(s_Date,7,2)+'일 ';
          s_Date := DateToStr2(DTP_to.Date);
          GA8860R.QRlbl_date_End.Caption :=  copy(s_Date,1,4)+'년 '+
                                             copy(s_Date,5,2)+'월 '+
                                             copy(s_Date,7,2)+'일 ';

          GA8860R.QRLabelDate.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4) +'-'+
                                         Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2) +'-'+
                                         Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

          //특근기간을 찍는다.
          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8860R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA8860R.QuickRep1.Print;

          GA8860R.Close;
       end;
    2 :  //부서별파업가담자현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8910_1R				|
          //	Description	: 부서별파업가담자현황을 조회한다.			|
          //	AUTHOR		: 야정호					        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          if CDSet1.IsEmpty then
          begin
            ShowMessage('입력된 내용이 없습니다 !');
            Exit;
          end;

          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8910R					|
          //	Description	: 부서별파업가담자현황을 조회한다.			|
          //	AUTHOR		: 야정호					        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          CDSet8910R.Close;
          CDSet8910R.SQL.Clear;
          CDSet8910R.SQL.Add( ' SELECT ');
          CDSet8910R.SQL.Add( '     B.DEPT_CD	  DEPT_CD, ');
          CDSet8910R.SQL.Add( '     B.ID	      ID, ');
          CDSet8910R.SQL.Add( '     B.NM	      NM, ');
          CDSet8910R.SQL.Add( '     C.YNCNT		  YNCNT,    ');
          CDSet8910R.SQL.Add( '     D.MCNT		  MCHT,     ');
          CDSet8910R.SQL.Add( '     E.LCNT		  LCNT,     ');
          CDSet8910R.SQL.Add( '     F.DEPT_NM	  DEPT_NM   ');
          CDSet8910R.SQL.Add( ' FROM '                    );
          CDSet8910R.SQL.Add( ' (    '                     );
          CDSet8910R.SQL.Add( '   SELECT B.ID,A.NM ,A.DEPT_CD DEPT_CD FROM GAINSAMT A, GBSALBCT B ');
          CDSet8910R.SQL.Add( '   WHERE (A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)                      ');
          CDSet8910R.SQL.Add( '   AND	  A.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35''''36'',''37'','   );
          CDSet8910R.SQL.Add( '                         ''38'',''40'',''41'',''42'',''43'',''47'',''48'') '  );
          CDSet8910R.SQL.Add( '   AND   B.ID = A.ID  '                                                       );
          CDSet8910R.SQL.Add( '   AND   B.UNFEE_DEDCD = ''T'' '                                              );
          CDSet8910R.SQL.Add( ' ) B, '                                                                       );
          CDSet8910R.SQL.Add( ' (    '                                                                       );
          CDSet8910R.SQL.Add( '   SELECT B.DEPT_CD DEPT_CD,COUNT(A.ID) YNCNT FROM GASTRKT A, GAINSAMT B '    );
          CDSet8910R.SQL.Add( '   WHERE A.YN = ''Y'' '                                                       );
          CDSet8910R.SQL.Add( '   AND   A.ID = B.ID  '                                                       );
          CDSet8910R.SQL.Add( '   AND   A.DTE = ''' + DateToStr2(DTP1.Date) + ''' '                          );
          CDSet8910R.SQL.Add( '   GROUP BY B.DEPT_CD '                                                       );
          CDSet8910R.SQL.Add( ' ) C, '                                                                       );
          CDSet8910R.SQL.Add( ' (    '                                                                       );
          CDSet8910R.SQL.Add( '   SELECT B.DEPT_CD DEPT_CD,COUNT(A.ID) MCNT FROM GASTRKT A, GAINSAMT B '     );
          CDSet8910R.SQL.Add( '   WHERE A.M_HRS IS NOT NULL                                            '     );
          CDSet8910R.SQL.Add( '   AND   A.ID = B.ID                                                    '     );
          CDSet8910R.SQL.Add( '   AND   A.DTE = ''' + DateToStr2(DTP1.Date) + ''' '                          );
          CDSet8910R.SQL.Add( '   GROUP BY B.DEPT_CD '                                                       );
          CDSet8910R.SQL.Add( ' ) D, '                                                                       );
          CDSet8910R.SQL.Add( ' (    '                                                                       );
          CDSet8910R.SQL.Add( '   SELECT B.DEPT_CD DEPT_CD,COUNT(A.ID) LCNT FROM GASTRKT A, GAINSAMT B '     );
          CDSet8910R.SQL.Add( '   WHERE A.L_HRS IS NOT NULL                                            '     );
          CDSet8910R.SQL.Add( '   AND   A.ID = B.ID                                                    '     );
          CDSet8910R.SQL.Add( '   AND   A.DTE = ''' + DateToStr2(DTP1.Date) + ''' '                          );
          CDSet8910R.SQL.Add( '   GROUP BY B.DEPT_CD  '                                                      );
          CDSet8910R.SQL.Add( ' ) E, CCDEPART F       '                                                      );
          CDSet8910R.SQL.Add( ' WHERE 1 = 1   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= C.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= D.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= E.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= F.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   (F.REGDTE IS NULL OR DATALENGTH(F.REGDTE)=0) '                         );
          CDSet8910R.SQL.Add( ' ORDER BY F.SERIALNO');

          Memo1.Text := CDSet8910R.SQL.Text;
          CDSet8910R.Open;

          GA8910R := TGA8910R.create(Application);
          GA8910R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value  +'-'+
                                         GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value  +'-'+
                                         GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          GA8910R.QRLabelDate2.Caption := FormatDateTime('yyyy"년"  mm"월"  d"일" 부터',DTP1.Date);

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8910R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8910R.QuickRep1.Print;

          GA8910R.Close;
       end;
    3 :  //일자별특근자료현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8420R					|
          //	Description	: 일자별특근자료현황을 조회한다.			|
          //	Relational Table: GASPWRKT, GAINSAMT					|
          //--------------------------------------------------------------------
          CDSet8420R.Close;
          CDSet8420R.SQL.Clear;

          CDSet8420R.SQL.Add(' SELECT  B.NM	        NM,      ');
          CDSet8420R.SQL.Add('     A.DEPT_CD	      DEPT_CD, ');
          CDSet8420R.SQL.Add('     B.ID	            ID,      ');
          CDSet8420R.SQL.Add('     A.DTE	          DTE,     ');
          CDSet8420R.SQL.Add('     ISNULL(A.OT, 0)	OT,      ');
          CDSet8420R.SQL.Add('     ISNULL(A.HOLI,0) HOLI,   ' );
          CDSet8420R.SQL.Add('     ISNULL(A.NGT,0)	 NGT,    ');
          CDSet8420R.SQL.Add('     ISNULL(A.NNGT,0) NNGT,   ' );
          CDSet8420R.SQL.Add('     ISNULL(A.TVAC,0) TVAC,    ');
          CDSet8420R.SQL.Add('     ISNULL(A.N_CARRYOVER,0) N_CARRYOVER    ');
          CDSet8420R.SQL.Add('  FROM GASPWRKT A, GAINSAMT B ');
          CDSet8420R.SQL.Add('  WHERE A.ID = B.ID ');

             if DBLCBox099.Text <> '' then
               CDSet8420R.SQL.Add('AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
             if DBLCBox0507.Text <> '' then
               CDSet8420R.SQL.Add('AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');
             if DBLCBox005.Text <> '' then
               CDSet8420R.SQL.Add('AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
             if (DateToStr2(DTP_from.Date) <> '') And (DateToStr2(DTP_to.Date) <> '') then
               CDSet8420R.SQL.Add('AND A.DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' +  DateToStr2(DTP_to.Date) + ''' ');

             CDSet8420R.SQL.Add('AND A.APPR_YN IN (''Y'', ''y'') ');
             CDSet8420R.SQL.Add('ORDER BY B.ID, A.DTE ');

          Memo1.Text := CDSet8420R.SQL.Text;
          CDSet8420R.Open;

          if CDSet8420R.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            Exit;
          end;

          //보고서 create
          GA8420R := TGA8420R.create(Application);
         if Length(DBLCBox099.KeyValue) = 0 then
           GA8420R.QRlbl_dept.Caption := '전체'
         else
           GA8420R.QRlbl_dept.Caption := DBLCBox099.Text;

         if Length(DBLCBox005.KeyValue) = 0 then
           GA8420R.QRlbl_jobtype.Caption := '전체'
         else
           GA8420R.QRlbl_jobtype.Caption := DBLCBox005.Text;

         if Length(DBLCBox0507.KeyValue) = 0 then
           GA8420R.QRlbl_posrk.Caption := '전체'
         else
           GA8420R.QRlbl_posrk.Caption := DBLCBox0507.Text;


         //특근기간을 찍는다.
         s_Date := DateToStr2(DTP_from.Date);
         GA8420R.QRlbl_date_start.Caption :=  copy(s_Date,1,4)+'년 '+
                                              copy(s_Date,5,2)+'월 '+
                                              copy(s_Date,7,2)+'일 ';
         s_Date := DateToStr2(DTP_to.Date);
         GA8420R.QRlbl_date_End.Caption :=  copy(s_Date,1,4)+'년 '+
                                            copy(s_Date,5,2)+'월 '+
                                            copy(s_Date,7,2)+'일 ';

         GA8420R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value  +'-'+
                                        GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value  +'-'+
                                        GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          Screen.Cursor := crDefault ;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8420R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8420R.QuickRep1.Print;

          GA8420R.Close;
       end;
    4 :  //월별특근자료현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8430R					|
          //	Description	: 월별특근자료현황을 조회한다.				|
          //	Relational Table: GASPWRKT, GAINSAMT					|
          //--------------------------------------------------------------------
          CDSet8430R.Close;
          CDSet8430R.SQL.Clear;

          sString := ' SELECT '
                    +'    B.NM		  NM,      '
                    +'    B.DEPT_CD	DEPT_CD, '
                    +'    B.ID		  ID,      '
                    +'    B.OT		  OT,      '
                    +'    B.HOLI		HOLI,    '
                    +'    B.NGT		  NGT,     '
                    +'    B.NNGT		NNGT,    '
                    +'    B.TVAC		TVAC,    '
                    +'    B.NCARR		NCARR    '
                    +' FROM '
                    +'     CCDEPART A, '
                    +'     ( '
                    +'       SELECT '
                    +'          GAINSAMT.NM			    NM,       '
                    +'          GASPWRKT.DEPT_CD		DEPT_CD,  '
                    +'          GAINSAMT.ID			    ID,       '
                    +'          ISNULL(SUM(GASPWRKT.OT),  0)	OT,   '
                    +'          ISNULL(SUM(GASPWRKT.HOLI),0)	HOLI, '
                    +'          ISNULL(SUM(GASPWRKT.NGT), 0)	NGT,  '
                    +'          ISNULL(SUM(GASPWRKT.NNGT),0)	NNGT, '
                    +'          ISNULL(SUM(GASPWRKT.TVAC),0)	TVAC,  '
                    +'          ISNULL(SUM(GASPWRKT.N_CARRYOVER),0)	NCARR  '
                    +'       FROM GASPWRKT, GAINSAMT '
                    +'       WHERE GASPWRKT.ID = GAINSAMT.ID ';
            if DBLCBox099.Text <> '' then
              sString := sString + ' AND GASPWRKT.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            if DBLCBox005.Text <> '' then
              sString := sString + ' AND GASPWRKT.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            if DBLCBox0507.Text <> '' then
              sString := sString + ' AND GASPWRKT.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            if (DateToStr2(DTP_from.Date) <> '') And (DateToStr2(DTP_to.Date) <> '') then
               sString := sString + ' AND GASPWRKT.DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' +  DateToStr2(DTP_to.Date) + ''' ';

            sString := sString + ' AND GASPWRKT.APPR_YN IN (''Y'', ''y'') ';
            sString := sString + ' GROUP BY GAINSAMT.NM, GASPWRKT.DEPT_CD, GAINSAMT.ID ';
            sString := sString + ' ) B ';
            sString := sString + ' WHERE A.DEPT_CD = B.DEPT_CD ';
            sString := sString + ' ORDER BY A.DEPT_NM,B.ID,A.SERIALNO ';

         CDSet8430R.SQL.Text := sString;
         Memo1.Text := CDSet8430R.SQL.Text;
         CDSet8430R.Open;

          if CDSet8430R.IsEmpty then
          begin
             Screen.Cursor := crDefault ;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;
          //보고서 create
          GA8430R := TGA8430R.create(Application);

         //조회조건을 찍는다.
         if Length(DBLCBox099.KeyValue) = 0 then
           GA8430R.QRlbl_dept.Caption := '전체'
         else
           GA8430R.QRlbl_dept.Caption := DBLCBox099.Text;

         if Length(DBLCBox005.KeyValue) = 0 then
           GA8430R.QRlbl_jobtype.Caption := '전체'
         else
           GA8430R.QRlbl_jobtype.Caption := DBLCBox005.Text;

         if Length(DBLCBox0507.KeyValue) = 0 then
           GA8430R.QRlbl_posrk.Caption := '전체'
         else
           GA8430R.QRlbl_posrk.Caption := DBLCBox0507.Text;


         //특근기간을 찍는다.
         s_Date := DateToStr2(DTP_from.Date);
         GA8430R.QRlbl_date_start.Caption :=  copy(s_Date,1,4)+'년 '+
                                              copy(s_Date,5,2)+'월 '+
                                              copy(s_Date,7,2)+'일 ';
         s_Date := DateToStr2(DTP_to.Date);
         GA8430R.QRlbl_date_End.Caption :=  copy(s_Date,1,4)+'년 '+
                                            copy(s_Date,5,2)+'월 '+
                                            copy(s_Date,7,2)+'일 ';

         GA8430R.QRLabelDate.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4) +'-'+
                                        Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2) +'-'+
                                        Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;//모래시계끝
            GA8430R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA8430R.QuickRep1.Print;

          GA8430R.Close;
       end;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5810S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5810S := nil;
   Action := caFree;
end;

procedure TGA5810S.bbt_closeClick(Sender: TObject);
begin
   GA5810S.Close;
   GA5810S.Free;
end;

procedure TGA5810S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue : String;
begin
   if DBLCBox005.KeyValue <> null then
   begin
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active := True;
   end;
end;

procedure TGA5810S.FormShow(Sender: TObject);
begin
  gbbx_0.Visible := False;
  gbbx_1.Visible := False;
  gbbx_2.Visible := False;
  
  st_DeptCd := TStringList.Create;

  //----------------------------------------------------------------------
  // Description	: 공통부서테이블을 조회한다.(인사사용만)
  // Relational Table: CCDEPART
  //----------------------------------------------------------------------
  IF GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
  IF GADMCOS.CDSet005.Active = False then GADMCOS.CDSet005.Active := True;
  IF GADMCOS.CDSet0507.Active = False then GADMCOS.CDSet0507.Active := True;
  With GADMCOS.CDSet099 do
  begin
    First;
    While Not Eof do
    begin
      cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd.Add(FieldByName('CCD').AsString);
      Next;
    end;
  end;

  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  DTP_From.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP_To.Date   := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP1.Date     := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  DBLCBox099.KeyValue  := '';
  DBLCBox005.KeyValue  := '';
  DBLCBox0507.KeyValue := '';

end;

procedure TGA5810S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox099.KeyValue := '';
end;

procedure TGA5810S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005.KeyValue := '';
end;

procedure TGA5810S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox0507.KeyValue := '';
end;

procedure TGA5810S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible   := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA5810S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible   := False;
  DBLCBox099.Visible := True;
end;

procedure TGA5810S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];

      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA5810S.rg_1Click(Sender: TObject);
begin
  gbbx_0.Visible := False;
  gbbx_1.Visible := False;
  gbbx_2.Visible := False;
  Case rg_1.ItemIndex of
    0 : begin
          gbbx_0.Visible := True;
          gbbx_1.Visible := False;
          gbbx_2.Visible := False;
        end;


    2 : begin
          CDSet1.Active  := False;
          CDSet1.Active  := True;
          gbbx_0.Visible := False;
          gbbx_1.Visible := False;
          gbbx_2.Visible := True;
        end;
    else
      gbbx_0.Visible := False;
      gbbx_1.Visible := True;
      gbbx_2.Visible := False;
  end;
end;

procedure TGA5810S.cbb_DEPT2Exit(Sender: TObject);
begin
  if cbb_Dept2.ItemIndex >= 0 then
  begin
    DBLCBox099_2.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];
  end;

  if Length(Trim(cbb_Dept2.Text)) = 0 then
  begin
    DBLCBox099_2.KeyValue := '';
  end;

  cbb_Dept2.Visible := False;
  DBLCBox099_2.Visible := True;
end;

procedure TGA5810S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;

    if cbb_Dept2.DroppedDown then
    begin
      if cbb_Dept2.ItemIndex >= 0 then
      begin
        DBLCBox099_2.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];

      end;
      cbb_Dept2.DroppedDown := False;
    end
    else
    begin
      cbb_Dept2.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA5810S.DBLCBox099_2Enter(Sender: TObject);
begin
  if (DBLCBox099_2.KeyValue <> null) then
  begin
    cbb_Dept2.ItemIndex := st_DeptCd.IndexOf(DBLCBox099_2.KeyValue);
  end
  else
    cbb_Dept2.ItemIndex := -1;

  cbb_Dept2.Visible    := True;
  DBLCBox099_2.Visible := False;
  cbb_Dept2.SetFocus;
end;

procedure TGA5810S.DBLCBox099_2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox099_2.KeyValue := '';
end;

procedure TGA5810S.CDSet1AfterScroll(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('DTE').AsString) > 0 then
    DTP1.Date := StrToDate2(DataSet.FieldByName('DTE').AsString);
end;

procedure TGA5810S.CDSet8910RCalcFields(DataSet: TDataSet);
var
  nYNCNT,nMCHT,nLCNT,nHYUNCNT,nCa_TOTALCNT : Integer;
begin
  if DataSet.FieldByName('YNCNT').AsInteger > 0 then
    nYNCNT := DataSet.FieldByName('YNCNT').AsInteger
  else
    nYNCNT := 0;

  if (DataSet.FieldByName('MCHT').AsInteger) > 0 then
    nMCHT := DataSet.FieldByName('MCHT').AsInteger
  else
    nMCHT := 0;

  if (DataSet.FieldByName('LCNT').AsInteger) > 0 then
    nLCNT:= DataSet.FieldByName('LCNT').AsInteger
  else
    nLCNT := 0;

  if (nYNCNT > 0) or (nMCHT > 0) or (nLCNT > 0) then
  begin
    DataSet.FieldByName('Ca_TOTALCNT').AsInteger := nYNCNT+nMCHT+nLCNT;
    nCa_TOTALCNT := nYNCNT+nMCHT+nLCNT;
  end
  else
    nCa_TOTALCNT := 0;

  DataSet.FieldByName('Ca_REMAINCNT').AsInteger := nCa_TOTALCNT;
end;

procedure TGA5810S.BitBtn1Click(Sender: TObject);
var
  s_Date, sString : String;
begin
  try
    Screen.Cursor := crHourGlass;

    if GADMCOS.CDSet_Sysdate.Active = False then
       GADMCOS.CDSet_Sysdate.Active := True;

    sString := '';

    case rg_1.ItemIndex of
    -1 :
       begin
          ShowMessage('출력물을 선택하십시오.');
          Exit;
       end;
    0 :  //전년월초과근무비교표
       begin
          if combx_MM.Text ='' then
          begin
            ShowMessage('월을 선택하십시오');
            Exit;
          end;

          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8850R					|
          //	Description	: 전년월 초과근무비교표를 출력한다.			|
          //	AUTHOR		: 노석						        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          CDSet8850R.Close;
          CDSet8850R.SQL.Clear;

          sString := ' SELECT '
                    +'     DEPT_CD,                   '
                    +'     ISNULL(SUM(AAA), 0) OT,    '
                    +'     ISNULL(SUM(BBB), 0) HOLI,  '
                    +'     ISNULL(SUM(CCC), 0) NGT,   '
                    +'     ISNULL(SUM(DDD), 0) NNGT,  '
                    +'     ISNULL(SUM(III), 0) NCARR,  '
                    +'     ISNULL(SUM(EEE), 0) OT2,   '
                    +'     ISNULL(SUM(FFF), 0) HOLI2, '
                    +'     ISNULL(SUM(GGG), 0) NGT2,  '
                    +'     ISNULL(SUM(HHH), 0) NNGT2,  '
                    +'     ISNULL(SUM(JJJ), 0) NCARR2  '
                    +' FROM '
                    +' ( SELECT  '
                    +'      DEPT_CD,                  '
                    +'      SUM(OT) AAA,              '
                    +'      SUM(HOLI) BBB,            '
                    +'      SUM(NGT) CCC,             '
                    +'      SUM(NNGT) DDD,            '
                    +'      SUM(N_CARRYOVER) III,     '
                    +'      0 EEE,                    '
                    +'      0 FFF,                    '
                    +'      0 GGG,                    '
                    +'      0 HHH,                    '
                    +'      0 JJJ                     '
                    +'      FROM GASPWRKT             '
                    +'      WHERE SUBSTRING(DTE,1,6) = ''' + IntToStr(SpinEditYY.Value-1)+combx_MM.Text + ''' '
                    +'      AND APPR_YN IN (''Y'', ''y'') '
                    +'      GROUP BY DEPT_CD          '
                    +' UNION '
                    +'   SELECT '
                    +'     DEPT_CD,                   '
                    +'     0 AAA,                     '
                    +'     0 BBB,                     '
                    +'     0 CCC,                     '
                    +'     0 DDD,                     '
                    +'     0 III,                     '
                    +'     SUM(OT) EEE,               '
                    +'     SUM(HOLI) FFF,             '
                    +'     SUM(NGT) GGG,              '
                    +'     SUM(NNGT) HHH,             '
                    +'     SUM(N_CARRYOVER) JJJ      '
                    +'     FROM GASPWRKT              '
                    +'     WHERE SUBSTRING(DTE,1,6) = ''' + IntToStr(SpinEditYY.Value)+combx_MM.Text + ''' '
                    +'     AND APPR_YN IN (''Y'', ''y'') '
                    +'     GROUP BY DEPT_CD ) A '
                    +' GROUP BY DEPT_CD';

          CDSet8850R.SQL.Text := sString;
          Memo1.Text := CDSet8850R.SQL.Text;
          CDSet8850R.Open;

          if CDSet8850R.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            Exit;
          end;
          CDSToExcel(CDSet8850R);
       end;
    1 :  //월별초과근무현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8860R					|
          //	Description	: 월별초과근무현황을 조회한다.				|
          //	AUTHOR		: 야정호					        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          CDSet8860R.Close;
          CDSet8860R.SQL.Clear;

          sString := ' SELECT A.ID,NM,DEPT_NAME,'
                    +'    SUBSTRING(A.DTE,5,2)	MM,   '
                    +'    SUM(A.OT)	            OT,   '
                    +'    SUM(A.HOLI)	          HOLI, '
                    +'    SUM(A.NGT)	          NGT,  '
                    +'    SUM(A.NNGT)	          NNGT, '
                    +'    SUM(A.TVAC)	          TVAC, '
                    +'    SUM(A.N_CARRYOVER)	  NCARR '
                    +'FROM GASPWRKT A, GAINSAMT_VIEW B     '
                    +'WHERE A.ID *= B.ID               ';
             if DBLCBox099.Text <> '' then
               sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
             if DBLCBox005.Text <> '' then
               sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
             if DBLCBox0507.Text <> '' then
               sString := sString + ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
             if (DateToStr2(DTP_from.Date) <> '') And (DateToStr2(DTP_to.Date) <> '') then
               sString := sString + ' AND A.DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' + DateToStr2(DTP_to.Date) + ''' ';

             sString := sString + ' AND A.APPR_YN IN (''Y'', ''y'') ';
             sString := sString + ' GROUP BY A.ID,NM,DEPT_NAME,SUBSTRING(A.DTE,5,2) ';
             sString := sString + ' ORDER BY DEPT_NAME,A.ID,NM,SUBSTRING(A.DTE,5,2) ';

          CDSet8860R.SQL.Text := sString;
          Memo1.Text := CDSet8860R.SQL.Text;
          CDSet8860R.Open;

          if CDSet8860R.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            Exit;
          end;
          CDSToExcel(CDSet8860R);
       end;
    2 :  //부서별파업가담자현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8910_1R				|
          //	Description	: 부서별파업가담자현황을 조회한다.			|
          //	AUTHOR		: 야정호					        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          if CDSet1.IsEmpty then
          begin
            ShowMessage('입력된 내용이 없습니다 !');
            Exit;
          end;

          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8910R					|
          //	Description	: 부서별파업가담자현황을 조회한다.			|
          //	AUTHOR		: 야정호					        |
          //	Relational Table: GASPWRKT						|
          //--------------------------------------------------------------------
          CDSet8910R.Close;
          CDSet8910R.SQL.Clear;
          CDSet8910R.SQL.Add( ' SELECT ');
          CDSet8910R.SQL.Add( '     B.DEPT_CD	  DEPT_CD, ');
          CDSet8910R.SQL.Add( '     B.ID	      ID, ');
          CDSet8910R.SQL.Add( '     B.NM	      NM, ');
          CDSet8910R.SQL.Add( '     C.YNCNT		  YNCNT,    ');
          CDSet8910R.SQL.Add( '     D.MCNT		  MCHT,     ');
          CDSet8910R.SQL.Add( '     E.LCNT		  LCNT,     ');
          CDSet8910R.SQL.Add( '     F.DEPT_NM	  DEPT_NM   ');
          CDSet8910R.SQL.Add( ' FROM '                    );
          CDSet8910R.SQL.Add( ' (    '                     );
          CDSet8910R.SQL.Add( '   SELECT B.ID,A.NM ,A.DEPT_CD DEPT_CD FROM GAINSAMT A, GBSALBCT B ');
          CDSet8910R.SQL.Add( '   WHERE (A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0)                      ');
          CDSet8910R.SQL.Add( '   AND	  A.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35''''36'',''37'','   );
          CDSet8910R.SQL.Add( '                         ''38'',''40'',''41'',''42'',''43'',''47'',''48'') '  );
          CDSet8910R.SQL.Add( '   AND   B.ID = A.ID  '                                                       );
          CDSet8910R.SQL.Add( '   AND   B.UNFEE_DEDCD = ''T'' '                                              );
          CDSet8910R.SQL.Add( ' ) B, '                                                                       );
          CDSet8910R.SQL.Add( ' (    '                                                                       );
          CDSet8910R.SQL.Add( '   SELECT B.DEPT_CD DEPT_CD,COUNT(A.ID) YNCNT FROM GASTRKT A, GAINSAMT B '    );
          CDSet8910R.SQL.Add( '   WHERE A.YN = ''Y'' '                                                       );
          CDSet8910R.SQL.Add( '   AND   A.ID = B.ID  '                                                       );
          CDSet8910R.SQL.Add( '   AND   A.DTE = ''' + DateToStr2(DTP1.Date) + ''' '                          );
          CDSet8910R.SQL.Add( '   GROUP BY B.DEPT_CD '                                                       );
          CDSet8910R.SQL.Add( ' ) C, '                                                                       );
          CDSet8910R.SQL.Add( ' (    '                                                                       );
          CDSet8910R.SQL.Add( '   SELECT B.DEPT_CD DEPT_CD,COUNT(A.ID) MCNT FROM GASTRKT A, GAINSAMT B '     );
          CDSet8910R.SQL.Add( '   WHERE A.M_HRS IS NOT NULL                                            '     );
          CDSet8910R.SQL.Add( '   AND   A.ID = B.ID                                                    '     );
          CDSet8910R.SQL.Add( '   AND   A.DTE = ''' + DateToStr2(DTP1.Date) + ''' '                          );
          CDSet8910R.SQL.Add( '   GROUP BY B.DEPT_CD '                                                       );
          CDSet8910R.SQL.Add( ' ) D, '                                                                       );
          CDSet8910R.SQL.Add( ' (    '                                                                       );
          CDSet8910R.SQL.Add( '   SELECT B.DEPT_CD DEPT_CD,COUNT(A.ID) LCNT FROM GASTRKT A, GAINSAMT B '     );
          CDSet8910R.SQL.Add( '   WHERE A.L_HRS IS NOT NULL                                            '     );
          CDSet8910R.SQL.Add( '   AND   A.ID = B.ID                                                    '     );
          CDSet8910R.SQL.Add( '   AND   A.DTE = ''' + DateToStr2(DTP1.Date) + ''' '                          );
          CDSet8910R.SQL.Add( '   GROUP BY B.DEPT_CD  '                                                      );
          CDSet8910R.SQL.Add( ' ) E, CCDEPART F       '                                                      );
          CDSet8910R.SQL.Add( ' WHERE 1 = 1   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= C.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= D.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= E.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   B.DEPT_CD *= F.DEPT_CD   '                                             );
          CDSet8910R.SQL.Add( ' AND   (F.REGDTE IS NULL OR DATALENGTH(F.REGDTE)=0) '                         );
          CDSet8910R.SQL.Add( ' ORDER BY F.SERIALNO');

          Memo1.Text := CDSet8910R.SQL.Text;
          CDSet8910R.Open;
          //해당자료가 없을시 메시지
          if CDSet8910R.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            Exit;
          end;
          CDSToExcel(CDSet8910R);
       end;
    3 :  //일자별특근자료현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8420R					|
          //	Description	: 일자별특근자료현황을 조회한다.			|
          //	Relational Table: GASPWRKT, GAINSAMT					|
          //--------------------------------------------------------------------
          CDSet8420R.Close;
          CDSet8420R.SQL.Clear;

          CDSet8420R.SQL.Add(' SELECT  B.NM	        NM,      ');
          CDSet8420R.SQL.Add('     A.DEPT_CD	      DEPT_CD, ');
          CDSet8420R.SQL.Add('     B.ID	            ID,      ');
          CDSet8420R.SQL.Add('     A.DTE	          DTE,     ');
          CDSet8420R.SQL.Add('     ISNULL(A.OT, 0)	OT,      ');
          CDSet8420R.SQL.Add('     ISNULL(A.HOLI,0) HOLI,   ' );
          CDSet8420R.SQL.Add('     ISNULL(A.NGT,0)	 NGT,    ');
          CDSet8420R.SQL.Add('     ISNULL(A.NNGT,0) NNGT,   ' );
          CDSet8420R.SQL.Add('     ISNULL(A.TVAC,0) TVAC,    ');
          CDSet8420R.SQL.Add('     ISNULL(A.N_CARRYOVER,0) N_CARRYOVER    ');
          CDSet8420R.SQL.Add('  FROM GASPWRKT A, GAINSAMT B ');
          CDSet8420R.SQL.Add('  WHERE A.ID = B.ID ');

             if DBLCBox099.Text <> '' then
               CDSet8420R.SQL.Add('AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
             if DBLCBox0507.Text <> '' then
               CDSet8420R.SQL.Add('AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');
             if DBLCBox005.Text <> '' then
               CDSet8420R.SQL.Add('AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
             if (DateToStr2(DTP_from.Date) <> '') And (DateToStr2(DTP_to.Date) <> '') then
               CDSet8420R.SQL.Add('AND A.DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' +  DateToStr2(DTP_to.Date) + ''' ');

             CDSet8420R.SQL.Add('AND A.APPR_YN IN (''Y'', ''y'') ');
             CDSet8420R.SQL.Add('ORDER BY B.ID, A.DTE ');

          Memo1.Text := CDSet8420R.SQL.Text;
          CDSet8420R.Open;

          //해당자료가 없을시 메시지
          if CDSet8420R.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            Exit;
          end;
          CDSToExcel(CDSet8420R);
       end;
    4 :  //월별특근자료현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GASPWRKT8430R					|
          //	Description	: 월별특근자료현황을 조회한다.				|
          //	Relational Table: GASPWRKT, GAINSAMT					|
          //--------------------------------------------------------------------
          CDSet8430R.Close;
          CDSet8430R.SQL.Clear;

          sString := ' SELECT '
                    +'    B.NM		  NM,      '
                    +'    B.DEPT_CD	DEPT_CD, '
                    +'    B.ID		  ID,      '
                    +'    B.OT		  OT,      '
                    +'    B.HOLI		HOLI,    '
                    +'    B.NGT		  NGT,     '
                    +'    B.NNGT		NNGT,    '
                    +'    B.TVAC		TVAC,     '
                    +'    B.NCARR		NCARR     '
                    +' FROM '
                    +'     CCDEPART A, '
                    +'     ( '
                    +'       SELECT '
                    +'          GAINSAMT.NM			    NM,       '
                    +'          GASPWRKT.DEPT_CD		DEPT_CD,  '
                    +'          GAINSAMT.ID			    ID,       '
                    +'          ISNULL(SUM(GASPWRKT.OT),  0)	OT,   '
                    +'          ISNULL(SUM(GASPWRKT.HOLI),0)	HOLI, '
                    +'          ISNULL(SUM(GASPWRKT.NGT), 0)	NGT,  '
                    +'          ISNULL(SUM(GASPWRKT.NNGT),0)	NNGT, '
                    +'          ISNULL(SUM(GASPWRKT.TVAC),0)	TVAC,  '
                    +'          ISNULL(SUM(GASPWRKT.N_CARRYOVER),0)	NCARR  '
                    +'       FROM GASPWRKT, GAINSAMT '
                    +'       WHERE GASPWRKT.ID = GAINSAMT.ID ';
            if DBLCBox099.Text <> '' then
              sString := sString + ' AND GASPWRKT.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            if DBLCBox005.Text <> '' then
              sString := sString + ' AND GASPWRKT.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            if DBLCBox0507.Text <> '' then
              sString := sString + ' AND GASPWRKT.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            if (DateToStr2(DTP_from.Date) <> '') And (DateToStr2(DTP_to.Date) <> '') then
               sString := sString + ' AND GASPWRKT.DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' +  DateToStr2(DTP_to.Date) + ''' ';

            sString := sString + ' AND GASPWRKT.APPR_YN IN (''Y'', ''y'') ';
            sString := sString + ' GROUP BY GAINSAMT.NM, GASPWRKT.DEPT_CD, GAINSAMT.ID ';
            sString := sString + ' ) B ';
            sString := sString + ' WHERE A.DEPT_CD = B.DEPT_CD ';
            sString := sString + ' ORDER BY A.SERIALNO, B.NM';

         CDSet8430R.SQL.Text := sString;
         Memo1.Text := CDSet8430R.SQL.Text;
         CDSet8430R.Open;

          if CDSet8430R.IsEmpty then
          begin
             Screen.Cursor := crDefault ;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;
          CDSToExcel(CDSet8430R);
       end;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;



procedure TGA5810S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
