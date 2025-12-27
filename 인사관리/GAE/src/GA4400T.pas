//------------------------------------------------------------------------------
// 프로그램명 : 개인별교육현황(GA4400S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, Mask, DBGridEH, Db,
  DBClient, Provider, EntProv, DBCtrls, ComCtrls, endbclient, eprovider,
  ADODB;

type
  TGA4400S = class(TForm)
    EP1: TEnteraProvider;
    DS1: TDataSource;
    DS2: TDataSource;
    EP2: TEnteraProvider;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label17: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Ed_Emp_No: TEdit;
    DBEditLu_DEPT_CD: TDBEdit;
    DBEditLu_POSRK_CD: TDBEdit;
    DBEditLu_JOBTYPE_CD: TDBEdit;
    DBEditNM: TDBEdit;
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
    CDSet2: TADOQuery;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_POSRK_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2SSN: TStringField;
    CDSet2SEX_CLS: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2Lu_DEPT_CD: TStringField;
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
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1ID: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure Ed_Emp_NoKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4400S: TGA4400S;
  sCheck: String;

implementation

uses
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
      CDSet_edu.Active := False;  //교육과정코드
      CDSet_edu.Active := True;
      CDSet_edu.Active := False;
      CDSet_edu.Active := True;
      CDSet007.Active := False;
      CDSet007.Active := True;
      CDSet099.Active := False;
      CDSet099.Active := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4400S.bbt_findClick(Sender: TObject);
var
   cKey : Char;
   sString : String;
begin
  //개인번호입력이 없을 경우 Error처리
  if  Ed_Emp_No.Text = '' then
  begin
     ShowMessage('OCS:<안내> 개인번호를 입력하세요!');
     Exit;
  end;
  // EnterKey 이벤트를 발생시킨다.
  cKey := Char(vk_Return);
  Ed_Emp_NoKeyPress(Sender, cKey);

  //사용자존재하는지를 넘겨받는다.
  if sCheck = 'X' then
  begin
    sCheck := '';
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDUSAT02					|
    //	Description	: 개인별 교육현황을 조회한다.				|
    //	Relational Table: GAEDUSAT,GAEDCHAT					|
    //--------------------------------------------------------------------------
    CDset1.Close;
    CDset1.SQL.Clear;

    sString := ' SELECT '
              +'    A.EDU_CRSE_CD EDU_CRSE_CD,	'  //*교육과정코드*//*Y*/	/*교육년도*/
              +'    A.EDU_YR EDU_YR,           '
              +'    A.EDU_ORD_NUM EDU_ORD_NUM,	'  //*교육차수*/
              +'    A.ID ID,                   '
              +'    A.EDU_PTS EDU_PTS,		      '  //*교육평점*/
              +'    A.POSRK_CD POSRK_CD,		    '  //*당시직급코드*//*당시소속부서코드*/
              +'    A.DEPT_CD DEPT_CD,         '
              +'    B.EDU_PLACE EDU_PLACE,		  '  //*교육장소*/
              +'    B.EDU_SDTE EDU_SDTE,		    '  //*교육시작일자*/
              +'    B.EDU_EDTE EDU_EDTE,		    '  //*교육종료일자*/
              +'    B.EDU_DID EDU_DID          '
              +' FROM GAEDUSAT A, GAEDCHAT B    '
              +' WHERE A.ID = ''' + Trim(Ed_Emp_No.Text) + ''' '
              +' AND A.EDU_CRSE_CD =  B.EDU_CRSE_CD '
              +' AND A.EDU_YR =  B.EDU_YR           '
              +' AND A.EDU_ORD_NUM =  B.EDU_ORD_NUM';

     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     if CDSet1.IsEmpty then
     begin
       ShowMessage('OCS:<안내> 데이터가 없습니다!');
       Exit;
     end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4400S.Ed_Emp_NoKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   //개인번호를 입력하고 Enter Key를 눌렀을 경우 개인신상명세를
   //화면에 나타내고 개인번호가 없으면 Error 메세지를 보낸다.
  if key = #13 then
    if Ed_Emp_No.Text <> '' then
    begin
      Try
        Screen.Cursor := crHourGlass;

        CDSet2.Close;
        CDSet2.SQL.Clear;

        sString := ' SELECT * FROM GAINSAMT '
                  +' WHERE ID = ''' + Trim(Ed_Emp_No.Text) + ''' ';

        CDSet2.SQL.Text := sString;
        CDSet2.Open;
        
        if CDSet2.RecordCount <> 1 then
        //개인번호가 없거나 1 이상일 경우
        begin
           ShowMessage('OCS:<안내> 등록되지않은 개인번호입니다!');
           Ed_Emp_No.SetFocus;
           sCheck := 'X';
           ST1.Caption := '';
           ST2.Caption := '';
           CDSet2.Active := False;
           Exit;
        end
        else
        begin
{           if  s_UserDept <> (CDSet2.FieldByName('DEPT_CD').AsString) then
           begin
              Ed_Emp_No.SetFocus;
              sCheck := 'X';
              ST1.Caption := '';
              ST2.Caption := '';
              CDSet2.Active := False;
              ShowMessage('권한이 없습니다');
              Exit;
           end;
}
           //개인번호가 1개만 존재하면 생년월일을 주민번호에서 추출한다.
           sCheck := '';
           ST1.Caption :=  '19' + Copy((CDSet2.FieldByName('SSN').Value),1,2)
                       + '년 ' +  Copy((CDSet2.FieldByName('SSN').Value),3,2)
                       + '월 ' +  Copy((CDSet2.FieldByName('SSN').Value),5,2)
                       + '일';
            //남여를 화면에 나타낸다.
            if  CDSet2.FieldByName('SEX_CLS').Value = '1' then
                ST2.Caption := '남'
            else
                ST2.Caption := '여';
         end;

         sString := '';
         //--------------------------------------------------------------------------
         //	RPC Name	: gaa_sel_GAEDUSAT02					|
         //	Description	: 개인별 교육현황을 조회한다.				|
         //	Relational Table: GAEDUSAT,GAEDCHAT					|
         //--------------------------------------------------------------------------
         CDset1.Close;
         CDset1.SQL.Clear;

         sString := ' SELECT '
                   +'    A.EDU_CRSE_CD EDU_CRSE_CD,	'  //*교육과정코드*//*Y*/	/*교육년도*/
                   +'    A.EDU_YR EDU_YR,           '
                   +'    A.EDU_ORD_NUM EDU_ORD_NUM,	'  //*교육차수*/
                   +'    A.ID ID,                   '
                   +'    A.EDU_PTS EDU_PTS,		      '  //*교육평점*/
                   +'    A.POSRK_CD POSRK_CD,		    '  //*당시직급코드*//*당시소속부서코드*/
                   +'    A.DEPT_CD DEPT_CD,         '
                   +'    B.EDU_PLACE EDU_PLACE,		  '  //*교육장소*/
                   +'    B.EDU_SDTE EDU_SDTE,		    '  //*교육시작일자*/
                   +'    B.EDU_EDTE EDU_EDTE,		    '  //*교육종료일자*/
                   +'    B.EDU_DID EDU_DID          '
                   +' FROM GAEDUSAT A, GAEDCHAT B    '
                   +' WHERE A.ID = ''' + Trim(Ed_Emp_No.Text) + ''' '
                   +' AND A.EDU_CRSE_CD =  B.EDU_CRSE_CD '
                   +' AND A.EDU_YR =  B.EDU_YR           '
                   +' AND A.EDU_ORD_NUM =  B.EDU_ORD_NUM';

          CDSet1.SQL.Text := sString;
          CDSet1.Open;

          if  CDSet1.RecordCount < 1 then
          begin
             ShowMessage('OCS:<안내> 데이터가 없습니다!');
             Exit;
          end;

        finally
          Screen.Cursor := crDefault;
        end;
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
{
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
    AdvExcel1.NewSheet(Sheet,'');     // new sheet 를 한장더..

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '개인번호: '+Ed_Emp_No.Text
                                 +' 성명: ' + DBEditNM.Text
                                 +' ' + DBEditLu_DEPT_CD.Text
                                 +' ' + DBEditLu_JOBTYPE_CD.Text
                                 +' ' + DBEditLu_POSRK_CD.Text);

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

          if (Fields[iCol].tag = 2) then
//            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else
//            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;
  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    ShowMessage('자료변환 되었습니다 !');
  end;
}  
end;

end.
