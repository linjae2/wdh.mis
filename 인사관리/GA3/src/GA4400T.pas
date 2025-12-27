//------------------------------------------------------------------------------
// 프로그램명 : 개인별교육현황(GA4400S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, Mask, DBGridEH, Db, DBClient,
  DBCtrls, ComCtrls, ADODB, Excels;

type
  TGA4400S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label17: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    ed_ID: TEdit;
    ST1: TStaticText;
    ST2: TStaticText;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    DBGridEH1: TDBGridEH;
    SaveDialog1: TSaveDialog;
    BitBtn1: TBitBtn;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    Panel5: TPanel;
    CDSet1: TADOQuery;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1Lu_EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1EDU_PTS: TFloatField;
    CDSet1EDU_PLACE: TStringField;
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1EDU_DID: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    ADOQuery1Lu_DEPT_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1ID: TStringField;
    AdvExcel1: TAdvExcel;
    ed_NAME: TEdit;
    ed_DEPT_NM: TStaticText;
    ed_JOBTYPE_NM: TStaticText;
    ed_PORSK_NM: TStaticText;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4400S: TGA4400S;

implementation

uses
    GA1001T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA4400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4400S := nil;
   Action := caFree;
end;

procedure TGA4400S.bbt_closeClick(Sender: TObject);
begin
   GA4400S.Close;
end;

procedure TGA4400S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet099.Active := False;
      CDSet099.Active := True;

      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      CDSet_edu.Active := False;  //교육과정코드
      CDSet_edu.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
    end;

    ed_NAME.SetFocus;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4400S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   //개인번호입력이 없을 경우 Error처리
   if  ed_ID.Text = '' then
   begin
     ShowMessage('성명을 입력후 Enter 키를 누르십시오.!');
     ed_NAME.SetFocus;
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     //---------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAEDUSAT02					|
     //	Description	: 개인별 교육현황을 조회한다.				|
     //	Relational Table: GAEDUSAT,GAEDCHAT					|
     //---------------------------------------------------------------------------
     CDSet1.Close;
     CDSet1.SQL.Clear;

     sString := ' Select '
               +'    A.EDU_CRSE_CD EDU_CRSE_CD,	'   //*교육과정코드*//*교육년도*/
               +'    A.EDU_YR EDU_YR,           '
               +'    A.EDU_ORD_NUM EDU_ORD_NUM,	'   //*교육차수*/
               +'    A.ID ID,                   '
               +'    A.EDU_PTS EDU_PTS,		      '   //*교육평점*/
               +'    A.POSRK_CD POSRK_CD,		    '   //*당시직급코드*//*당시소속부서코드*/
               +'    A.DEPT_CD DEPT_CD,         '
               +'    B.EDU_PLACE EDU_PLACE,		  '   //*교육장소*/
               +'    B.EDU_SDTE EDU_SDTE,		    '   //*교육시작일자*/
               +'    B.EDU_EDTE EDU_EDTE,		    '    //*교육종료일자*/
               +'    B.EDU_DID EDU_DID          '
               +' From GAEDUSAT A, GAEDCHAT B   '
               +' WHERE A.ID = ''' + Trim(ed_ID.Text) + ''' '
               +' AND A.EDU_CRSE_CD *=  B.EDU_CRSE_CD '
               +' AND A.EDU_YR      *=  B.EDU_YR      '
               +' AND A.EDU_ORD_NUM *=  B.EDU_ORD_NUM';

     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     if  CDSet1.RecordCount < 1 then
     begin
       ShowMessage('데이터가 없습니다!');
       Exit;
     end;

     bbt_find.SetFocus;

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA4400S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty  then
  begin
    ShowMessage('변환할 자료가 없습니다.');
    Exit;
  end;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label6.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '개인번호: '+ed_ID.Text
                                 +' 성명: ' + ed_NAME.Text
                                 +' ' + ed_DEPT_NM.Caption
                                 +' ' + ed_JOBTYPE_NM.Caption
                                 +' ' + ed_PORSK_NM.Caption);

      iRow := 2;

      //해더를 쓴다.
      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;

      //내용을 쓴다.
      iRow := 3;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;
    
  finally
    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;

end;

procedure TGA4400S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
  if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
  begin
    Try
      Screen.Cursor := crHourGlass;

      GA1001S := TGA1001S.Create(Application);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;

      sString := ' SELECT '
                +'    ID,	        '    //*Y*/	/*개인번호*/
                +'    NM,		      '    //*성명*/
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +'FROM GAINSAMT   '
                +'WHERE NM = ''' + Trim(ed_NAME.Text)+'''';

      GA1001S.CDSetnm.SQL.Text := sString;
      GA1001S.CDSetnm.Open;

      if GA1001S.CDSetnm.IsEmpty then
      begin
        ShowMessage('동일명이 없습니다 !');
        GA1001S.Free;
        Exit;
      end;

      //동명이인이 없을경우 조회한다
      if ( GA1001S.CDSetnm.RecordCount = 1 ) then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        ed_DEPT_NM.Caption    := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
        ed_JOBTYPE_NM.Caption := GA1001S.CDSetnm.FieldByName('Lu_JOBTYPE_CD').AsString;
        ed_PORSK_NM.Caption   := GA1001S.CDSetnm.FieldByName('Lu_POSRK_CD').AsString;
        ST1.Caption := '19'  + Copy((GA1001S.CDSetnm.FieldByName('SSN').Value),1,2)
                    +  '년 ' + Copy((GA1001S.CDSetnm.FieldByName('SSN').Value),3,2)
                    +  '월 ' + Copy((GA1001S.CDSetnm.FieldByName('SSN').Value),5,2)
                    +  '일';
        //남여를 화면에 나타낸다.
        if  Copy(GA1001S.CDSetnm.FieldByName('SSN').Value, 7,1) = '1' then
          ST2.Caption := '남'
        else
          ST2.Caption := '여';

        GA1001S.Close;
        GA1001S.Free;
      end
      else
      begin

      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        ed_DEPT_NM.Caption    := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
        ed_JOBTYPE_NM.Caption := GA1001S.CDSetnm.FieldByName('Lu_JOBTYPE_CD').AsString;
        ed_PORSK_NM.Caption   := GA1001S.CDSetnm.FieldByName('Lu_POSRK_CD').AsString;
        ST1.Caption := '19'  + Copy((GA1001S.CDSetnm.FieldByName('SSN').Value),1,2)
                    +  '년 ' + Copy((GA1001S.CDSetnm.FieldByName('SSN').Value),3,2)
                    +  '월 ' + Copy((GA1001S.CDSetnm.FieldByName('SSN').Value),5,2)
                    +  '일';
        //남여를 화면에 나타낸다.
        if  Copy(GA1001S.CDSetnm.FieldByName('SSN').Value, 7,1) = '1' then
          ST2.Caption := '남'
        else
          ST2.Caption := '여';

        GA1001S.Close;
        GA1001S.Free;
      end;
      end;

      bbt_findClick(Sender);
      
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;


end.
