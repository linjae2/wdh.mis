//------------------------------------------------------------------------------
// 프로그램명 : 개인별 일일초과근무 인쇄(GA5830S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5830T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Db, ComCtrls, DBCtrls, StdCtrls, Buttons, ExtCtrls, ADODB;

type
   TGA5830S = class(TForm)
      Panel2: TPanel;
      bbt_close: TBitBtn;
      bbt_print: TBitBtn;
      bbt_Preview: TBitBtn;
      Panel1: TPanel;
      gbbx_1: TGroupBox;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      Label10: TLabel;
      DBLCBox099: TDBLookupComboBox;
      DBLCBox005: TDBLookupComboBox;
      DBLCBox0507: TDBLookupComboBox;
      DTP_from: TDateTimePicker;
      DTP_to: TDateTimePicker;
      DS8420R: TDataSource;
      StatusBar1: TStatusBar;
      CDSet8420R: TADOQuery;
      CDSet8420RNM: TStringField;
      CDSet8420RDEPT_CD: TStringField;
      CDSet8420RID: TStringField;
      CDSet8420RDTE: TStringField;
      CDSet8420RLu_DEPT_CD: TStringField;
      CDSet8420ROT: TBCDField;
      CDSet8420RHOLI: TBCDField;
      CDSet8420RNGT: TBCDField;
      CDSet8420RNNGT: TBCDField;
      CDSet8420RTVAC: TBCDField;
      CDSet8420RN_CARRYOVER: TFloatField;
      procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBLCBox005Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
   private
    { Private declarations }
   public
    { Public declarations }
   end;

var
   GA5830S: TGA5830S;

implementation

uses GADMCOT, GA8420B, mUtils;

{$R *.DFM}

procedure TGA5830S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox005.KeyValue := '';
end;

procedure TGA5830S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox0507.KeyValue := '';
end;

procedure TGA5830S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue: string;
begin
   if Trim(DBLCBox005.Text) <> '' then
   begin
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = ''' + sKeyValue + ''''; // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active := True;
   end;
end;

procedure TGA5830S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;

   DTP_From.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP_To.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
//   if (s_UserId <> 'D0006') and (s_UserId <> 'D0026') then
   if (s_UserId <> 'D0014') and (s_UserId <> 'D0026') and (s_UserId <> 'D4403') then
   begin
      DBLCBox099.Enabled := False;
   end
   else
   begin
      DBLCBox099.Enabled := True;
   end;

   DBLCBox099.KeyValue := s_UserDept;
   DBLCBox005.KeyValue := '';
   DBLCBox0507.KeyValue := '';
   if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
   if GADMCOS.CDSet005.Active = False then GADMCOS.CDSet005.Active := True;
   if GADMCOS.CDSet0507.Active = False then GADMCOS.CDSet0507.Active := True;
end;

procedure TGA5830S.bbt_PreviewClick(Sender: TObject);
var
   s_Date, sString: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작
//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GASPWRKT8420R					|
//#|	Description	: 일자별특근자료현황을 조회한다.			|
//#|	Relational Table: GASPWRKT, GAINSAMT					|
//#+------------------------------------------------------------------------------
      with CDSet8420R do
      begin
         Sql.Clear;
         sString := ' SELECT B.NM NM, '
            + '  		A.DEPT_CD	DEPT_CD, '
            + '  		B.ID	     ID,     '
            + '  		A.DTE	     DTE,    '
            + '  		ISNULL(A.OT,0)	OT, '
            + '  		ISNULL(A.HOLI,0)	HOLI, '
            + '  		ISNULL(A.NGT,0)	NGT,    '
            + '  		ISNULL(A.NNGT,0)	NNGT, '
            + '  		ISNULL(A.TVAC,0)	TVAC,  '
            + '  		ISNULL(A.N_CARRYOVER,0)	N_CARRYOVER  '
            + '  FROM GASPWRKT A, GAINSAMT B, GBSALBCT C '
            + '  WHERE A.ID = B.ID '
            + '    AND A.ID = C.ID '
            + '    AND C.JOBTYPE1_CD = ''1'' ';

         if Trim(DBLCBox099.Text) <> '' then
            sString := sString + ' AND A.DEPT_CD	= ''' + DBLCBox099.KeyValue + ''' ';
         if Trim(DBLCBox005.Text) <> '' then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
         if Trim(DBLCBox0507.Text) <> '' then
            sString := sString + ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';

         sString := sString + ' AND A.DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' + DateToStr2(DTP_to.Date) + ''' ';
         sString := sString + ' AND A.APPR_YN IN (''Y'', ''y'' ) ';
         sString := sString + ' ORDER BY B.ID, A.DTE';

         Sql.Text := sString;
         Open;
      end;

      if CDSet8420R.IsEmpty then
      begin
         Screen.Cursor := crDefault; //모래시계끝
         ShowMessage('자료가 없습니다.');
         Exit;
      end;

     //보고서 create
      GA8420R := TGA8420R.create(Application);
      GA8420R.QRlbl_dept.Caption := DBLCBox099.Text;
      GA8420R.QuickRep1.PreviewInitialState := wsMaximized;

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
      GA8420R.QRlbl_date_start.Caption := copy(s_Date, 1, 4) + '년 ' +
         copy(s_Date, 5, 2) + '월 ' +
         copy(s_Date, 7, 2) + '일';
      s_Date := DateToStr2(DTP_to.Date);
      GA8420R.QRlbl_date_End.Caption := copy(s_Date, 1, 4) + '년 ' +
         copy(s_Date, 5, 2) + '월 ' +
         copy(s_Date, 7, 2) + '일';

      GA8420R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

      if (Sender as TBitBtn).Tag = 1 then
      begin
         Screen.Cursor := crDefault; //모래시계끝
         GA8420R.QuickRep1.preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
         GA8420R.QuickRep1.Print;

      GA8420R.Close;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5830S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5830S := nil;
   Action := caFree;
end;

procedure TGA5830S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5830S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
   if GADMCOS.CDSet005.Active = True then GADMCOS.CDSet005.Active := False;
   if GADMCOS.CDSet0507.Active = True then GADMCOS.CDSet0507.Active := False;
end;

end.

