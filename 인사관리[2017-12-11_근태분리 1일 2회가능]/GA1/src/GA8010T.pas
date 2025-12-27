//------------------------------------------------------------------------------
// 프로그램명 : 정원현원현황조회(GA8010S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA8010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, OleCtrls, ComCtrls, Db,
  DBClient, DBGrids, ADODB;

type
  TGA8010S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel6: TPanel;
    Panel5: TPanel;
    Panel7: TPanel;
    lb_Part: TListBox;
    DS3: TDataSource;
    DS4: TDataSource;
    DBGrid1: TDBGrid;
    Panel8: TPanel;
    Panel9: TPanel;
    lb_JOBTYPE: TLabel;
    lb_POSRK: TLabel;
    lb_DEPT: TLabel;
    lb_SUM: TLabel;
    Label1: TLabel;
    DTP1: TDateTimePicker;
    pl_Wait: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet4: TADOQuery;
    CDSet4Ca_No: TIntegerField;
    CDSet3: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_NM: TStringField;
    CDSet3CAPA_CNT: TBCDField;
    CDSet3CNT: TIntegerField;
    DBGrid2: TDBGrid;
    DBGrid3: TDBGrid;
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1CAPASUM: TBCDField;
    CDSet1CNT: TIntegerField;
    CDSet1JOBNAME: TStringField;
    DS1: TDataSource;
    CDSet2: TADOQuery;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2CAPASUM: TBCDField;
    CDSet2CNT: TIntegerField;
    CDSet2JOBNAME: TStringField;
    DS2: TDataSource;
    CDSet4ID: TStringField;
    CDSet4NM: TStringField;
    CDSet4SSN: TStringField;
    CDSet4IN_DTE: TStringField;
    CDSet4PYSTEP: TStringField;
    CDSet4BLN_DTE: TStringField;
    CDSet4POSRK_DTE: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure lb_PartClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet4CalcFields(DataSet: TDataSet);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure DS2DataChange(Sender: TObject; Field: TField);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet2CalcFields(DataSet: TDataSet);
  private
    sJobTypeCd,sPosrkCd : String;
    procedure prListQueryRet;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8010S: TGA8010S;

implementation

uses
    GA1000T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}


procedure TGA8010S.FormCreate(Sender: TObject);
var
  MyTreeNode1, MyTreeNode2: TTreeNode;
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  CDSet1.Active := True;

//  prListQueryRet;
end;

procedure TGA8010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8010S := nil;
   Action := caFree;
end;

procedure TGA8010S.bbt_closeClick(Sender: TObject);
begin
     GA8010S.Close;
     GA8010S.Free;
end;

procedure TGA8010S.DS1DataChange(Sender: TObject; Field: TField);
begin
  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    // Description	: 직종/직급 정현원테이블을 조회한다.
    // Relational Table: GACAPACT
    //---------------------------------------------------------------------------
    CDSet2.Active := False;
    CDSet2.Parameters.ParamByName('IN_JOBTYPE_CD1').Value := CDSet1.FieldByName('CCD').AsString;
    CDSet2.Parameters.ParamByName('IN_JOBTYPE_CD2').Value := CDSet1.FieldByName('CCD').AsString;
    CDSet2.Active := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA8010S.DS2DataChange(Sender: TObject; Field: TField);
begin
  with CDSet3 do
    if ( State in [dsEdit, dsInsert] ) and
       ((Length(FieldByName('DTE').AsString) > 0) and
        (Length(FieldByName('DEPT_CD').AsString) > 0) and
        (Length(FieldByName('CAPA_CNT').AsString) > 0)) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes : Post;
        mrNo  : CancelUpdates;
    end;

  sJobTypeCd := '';
  sPosrkCd := '';

  lb_JOBTYPE.Caption := '';
  lb_POSRK.Caption := '';

  CDSet3.Active := False;
  CDSet4.Active := False;

  lb_Part.Clear;
  lb_DEPT.Caption := '';
  lb_SUM.Caption := '';

  lb_JOBTYPE.Caption := CDSet1.FieldByName('CODNAME').AsString;
  lb_POSRK.Caption   := CDSet2.FieldByName('NM').AsString;

  sJobTypeCd := CDSet1.FieldByName('CCD').AsString;
  sPosrkCd   := CDSet2.FieldByName('POSRK_CD').AsString;

  prListQueryRet;
end;

procedure TGA8010S.prListQueryRet;
var
  sPart, sString : String;
  nCAPA_CNT,nCNT : Integer;
begin
  Try
    pl_Wait.Visible := True;
    Screen.Cursor := crHourGlass;

    sysDelay(1);

    lb_Part.Items.Clear;

    //---------------------------------------------------------------------------
    // Description	: 부서별 정원/현원을 조회한다.
    // Relational Table: GACAPACT
    //---------------------------------------------------------------------------
    CDSet3.Active := False;
    CDSet3.SQL.Clear;

    sString := ' SELECT D.DEPT_CD DEPT_CD, C.DEPT_NM DEPT_NM, '
              +'    A.CAPA_CNT CAPA_CNT, B.CNT CNT '
              +' FROM '
              +' ( '
              +'  SELECT '
              +'     A.DEPT_CD, A.CAPA_CNT CAPA_CNT '
              +'  FROM GACAPACT A '
              +'  WHERE JOBTYPE_CD = ''' + sJobTypeCd + ''' '
              +'  AND POSRK_CD   = ''' + sPosrkCd + ''' '
              +'  AND DTE = (SELECT MAX(DTE) FROM GACAPACT '
              +'             WHERE JOBTYPE_CD = ''' + sJobTypeCd + ''' '
              +'             AND   POSRK_CD   = ''' + sPosrkCd + ''' '
              +'             AND   DTE <= ''' + DateToStr2(DTP1.Date) + ''' '
              +'             AND   DEPT_CD IN ( '
              +'                              SELECT DISTINCT DEPT_CD FROM GACAPACT '
              +'                              WHERE JOBTYPE_CD = ''' + sJobTypeCd + ''' '
              +'                              AND   POSRK_CD   = ''' + sPosrkCd + ''' '
              +'                             ) '
              +'            ) '
              +' ) A, '
              +' ( '
              +'  SELECT DEPT_CD, COUNT(ID) CNT '
              +'  FROM GAINSAMT '
              +'  WHERE JOBTYPE_CD = ''' + sJobTypeCd + ''' '
              +'  AND POSRK_CD = ''' + sPosrkCd + ''' '
              +'  AND (RET_DTE IS NULL OR DATALENGTH(RET_DTE) = 0) '
              +'  AND IN_DTE <= ''' + DateToStr2(DTP1.Date) + ''' '
              +'  GROUP BY DEPT_CD '
              +' ) B, '
              +' ( '
              +'  SELECT DISTINCT DEPT_CD '
              +'  FROM GACAPACT '
              +'  WHERE JOBTYPE_CD = ''' + sJobTypeCd + ''' '
              +'  AND   POSRK_CD   = ''' + sPosrkCd + ''' '
              +'  UNION '
              +'  SELECT DISTINCT DEPT_CD '
              +'  FROM GAINSAMT '
              +'  WHERE JOBTYPE_CD = ''' + sJobTypeCd + ''' '
              +'  AND   POSRK_CD   = ''' + sPosrkCd + ''' '
              +'  AND (RET_DTE IS NULL OR DATALENGTH(RET_DTE) = 0) '
              +'  AND IN_DTE <= ''' + DateToStr2(DTP1.Date) + ''' '
              +' ) D, CCDEPART C '
              +' WHERE A.DEPT_CD =* D.DEPT_CD '
              +' AND	  B.DEPT_CD =* D.DEPT_CD '
              +' AND	  C.DEPT_CD =  D.DEPT_CD '
              +' ORDER BY DEPT_NM ';

    CDSet3.SQL.Text := sString;
    CDSet3.Active := True;

    sPart := CDSet3.FieldByName('DEPT_CD').AsString;
    lb_DEPT.Caption := CDSet3.FieldByName('DEPT_NM').AsString;
    nCAPA_CNT := 0;
    nCNT := 0;

    While not CDSet3.Eof do
    begin
      lb_Part.Items.Add(Format('%-20s',[Trim(CDSet3.FieldByName('DEPT_NM').AsString)])+
                        Format('%-5s',[Trim(CDSet3.FieldByName('CAPA_CNT').AsString)])+
                        Format('%-5s',[Trim(CDSet3.FieldByName('CNT').AsString)])+
                        Format('%20s',[Trim(CDSet3.FieldByName('DEPT_CD').AsString)]));

      if Length(CDSet3.FieldByName('CAPA_CNT').AsString) > 0 then
        nCAPA_CNT := CDSet3.FieldByName('CAPA_CNT').AsInteger+nCAPA_CNT;
      if Length(CDSet3.FieldByName('CNT').AsString) > 0 then
        nCNT := CDSet3.FieldByName('CNT').AsInteger+nCNT;
      CDSet3.Next;
    end;

    if lb_Part.Items.Count > 0 then
      lb_Part.ItemIndex := 0;

    if (nCAPA_CNT > 0) or (nCNT > 0) then
    begin
      lb_Sum.Caption := IntToStr(nCAPA_CNT) +'/'+ IntToStr(nCNT);
    end
    else
      lb_Sum.Caption := '';

    //------------------------------------------------------------------------
    // Description	: 직종/직급 정현원테이블을 조회한다.
    // Relational Table: GACAPACT
    //------------------------------------------------------------------------
    CDSet4.Active := False;
    CDSet4.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
    CDSet4.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
    CDSet4.Parameters.ParamByName('IN_DEPT_CD').Value    := sPart;
    CDSet4.Active := True;

  finally
    pl_Wait.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA8010S.lb_PartClick(Sender: TObject);
var
  sPart : String;
begin
  sPart := Trim(Copy(lb_Part.Items[lb_Part.ItemIndex],31,Length(lb_Part.Items[lb_Part.ItemIndex])));
  lb_DEPT.Caption := Trim(Copy(lb_Part.Items[lb_Part.ItemIndex],1,30));

  if Length(sPart) = 0 then
    Exit;

  CDSet4.Active := False;
  CDSet4.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
  CDSet4.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
  CDSet4.Parameters.ParamByName('IN_DEPT_CD').Value    := sPart;
  CDSet4.Active := True;
end;

procedure TGA8010S.bbt_findClick(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    sJobTypeCd := '';
    sPosrkCd := '';

    CDSet1.Active := False;
    CDSet1.Active := True;

    prListQueryRet;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA8010S.CDSet4CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_No').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA8010S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet4.IsEmpty then
  begin
    MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSet4.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet4.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA8010S.CDSet1CalcFields(DataSet: TDataSet);
begin
  with CDSet1 do
  begin
    DataSet.FieldByName('JOBNAME').AsString := FieldByName('CCD').AsString+' '+
                                               FieldByName('CODNAME').AsString+'[' +
                                               FieldByName('CAPASUM').AsString+'/'  +
                                               FieldByName('CNT').AsString+']';
  end;
end;



procedure TGA8010S.CDSet2CalcFields(DataSet: TDataSet);
begin
  with CDSet2 do
  begin
    DataSet.FieldByName('JOBNAME').AsString := FieldByName('POSRK_CD').AsString+' '+
                                               FieldByName('NM').AsString+'['+
                                               FieldByName('CAPASUM').AsString+'/'+
                                               FieldByName('CNT').AsString+']';
  end;
end;

end.
