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
  Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, OleCtrls, //FPSpread_TLB,
  ComCtrls, Db, DBClient, Provider, EntProv, ImgList, DBGrids, endbclient,
  eprovider, ADODB;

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
    tv_List: TTreeView;
    Panel7: TPanel;
    lb_Part: TListBox;
    EP3: TEnteraProvider;
    DS3: TDataSource;
    EP4: TEnteraProvider;
    DS4: TDataSource;
    EP1: TEnteraProvider;
    DS1: TDataSource;
    DS2: TDataSource;
    EP2: TEnteraProvider;
    imgList: TImageList;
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
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet2: TADOQuery;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet4: TADOQuery;
    CDSet4ID: TStringField;
    CDSet4NM: TStringField;
    CDSet4ENG_NM: TStringField;
    CDSet4HANMUN_NM: TStringField;
    CDSet4SSN: TStringField;
    CDSet4BRTH: TStringField;
    CDSet4BRTH_CLS: TStringField;
    CDSet4SEX_CLS: TStringField;
    CDSet4JOBTYPE_CD: TStringField;
    CDSet4POSRK_CD: TStringField;
    CDSet4PYSTEP: TStringField;
    CDSet4DUTY_CD1: TStringField;
    CDSet4POS_DTE1: TStringField;
    CDSet4POS_EDTE1: TStringField;
    CDSet4DUTY_CD2: TStringField;
    CDSet4POS_DTE2: TStringField;
    CDSet4POS_EDTE2: TStringField;
    CDSet4DUTY_CD3: TStringField;
    CDSet4POS_DTE3: TStringField;
    CDSet4POS_EDTE3: TStringField;
    CDSet4DUTY_CD4: TStringField;
    CDSet4POS_DTE4: TStringField;
    CDSet4POS_EDTE4: TStringField;
    CDSet4DUTY_CD5: TStringField;
    CDSet4POS_DTE5: TStringField;
    CDSet4POS_EDTE5: TStringField;
    CDSet4JOB_CD: TStringField;
    CDSet4JIK_CD: TStringField;
    CDSet4BRANCH_CD: TStringField;
    CDSet4COST_UNT_CD: TStringField;
    CDSet4ENTR_CLS_CD: TStringField;
    CDSet4PYSTEP_DTE: TStringField;
    CDSet4IN_DTE: TStringField;
    CDSet4BLN_DTE: TStringField;
    CDSet4POSRK_DTE: TStringField;
    CDSet4BOHUN_CD: TStringField;
    CDSet4BOHUN_NO: TStringField;
    CDSet4BOHUN_ORG: TStringField;
    CDSet4HDC_CD: TStringField;
    CDSet4HDC_TYPE: TStringField;
    CDSet4RET_DTE: TStringField;
    CDSet4ADDR1_CD: TStringField;
    CDSet4HOUSE_HNM: TStringField;
    CDSet4RELA_HCD: TStringField;
    CDSet4HOUSEH_NAM: TStringField;
    CDSet4BONKWAN: TStringField;
    CDSet4RLIGN_NM: TStringField;
    CDSet4HOBBY_CD: TStringField;
    CDSet4HOUSING_YN: TStringField;
    CDSet4MRY: TStringField;
    CDSet4ABO: TStringField;
    CDSet4ADDR: TStringField;
    CDSet4ADDR_ZIP: TStringField;
    CDSet4HOUSE_TEL: TStringField;
    CDSet4DEPT_CD: TStringField;
    CDSet4PA_DUTY_YN: TStringField;
    CDSet4PA_PLACE_CD: TStringField;
    CDSet4PA_FROM: TStringField;
    CDSet4PA_TO: TStringField;
    CDSet4SUSPN_YN: TStringField;
    CDSet4SUSPN_FROM: TStringField;
    CDSet4SUSPN_TO: TStringField;
    CDSet4PPTIME_FROM: TStringField;
    CDSet4PPTIME_TO: TStringField;
    CDSet4INTEL: TStringField;
    CDSet4PAGER_NO: TStringField;
    CDSet4HPHONE_NO: TStringField;
    CDSet4ADDR2: TStringField;
    CDSet4PREV_ID: TStringField;
    CDSet4UNION_YN: TStringField;
    CDSet4LICNO: TStringField;
    CDSet4REGIT_NO: TStringField;
    CDSet4EMAIL_ADDR: TStringField;
    CDSet4Ca_No: TIntegerField;
    CDSet4HGHT: TBCDField;
    CDSet4BWT: TBCDField;
    CDSet4PTM_WKTM: TBCDField;
    CDSet1CAPASUM: TBCDField;
    CDSet1CNT: TIntegerField;
    CDSet2CAPASUM: TBCDField;
    CDSet2CNT: TIntegerField;
    CDSet3: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_NM: TStringField;
    CDSet3CAPA_CNT: TBCDField;
    CDSet3CNT: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tv_ListClick(Sender: TObject);
    procedure lb_PartClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure tv_ListCollapsed(Sender: TObject; Node: TTreeNode);
    procedure tv_ListExpanded(Sender: TObject; Node: TTreeNode);
    procedure CDSet41CalcFields(DataSet: TDataSet);
    procedure DBGrid1DblClick(Sender: TObject);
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
    GADMCOT,
    mUtils
    ;

{$R *.DFM}


procedure TGA8010S.FormCreate(Sender: TObject);
var
  MyTreeNode1, MyTreeNode2: TTreeNode;
begin
  With CDSet1 do
  begin
    //------------------------------------------------------------------------
    // Description	: 직종 정현원테이블을 조회한다.
    // Relational Table: GACAPACT
    //------------------------------------------------------------------------
    Parameters.ParamByName('IN_DATE').Value := DateToStr2(DTP1.Date);
    Active := True;
    //------------------------------------------------------------------------
    // Description	: 직종/직급 정현원테이블을 조회한다.
    // Relational Table: GACAPACT
    //------------------------------------------------------------------------
    CDSet2.Parameters.ParamByName('IN_DATE').Value := DateToStr2(DTP1.Date);
    CDSet2.Active := True;

    While Not Eof do
    begin
      MyTreeNode1 := tv_List.Items.Add(tv_List.Selected, FieldByName('CCD').AsString+'  '+
                                       FieldByName('CODNAME').AsString+'  ('+
                                       FieldByName('CAPASUM').AsString+'/'+
                                       FieldByName('CNT').AsString+')');
      MyTreeNode1.ImageIndex := 2;

      CDSet2.First;
      While Not CDSet2.Eof do
      begin
        tv_List.Items.AddChild(MyTreeNode1, CDSet2.FieldByName('POSRK_CD').AsString+'  '+
                                       CDSet2.FieldByName('NM').AsString+'  ('+
                                       CDSet2.FieldByName('CAPASUM').AsString+'/'+
                                       CDSet2.FieldByName('CNT').AsString+')');

        //tv_List.Items.AddChild(MyTreeNode1,CDSet2.FieldByName('POSRK_CD').AsString+'  '+
        //                       CDSet2.FieldByName('NM').AsString);
        CDSet2.Next;
      end;
      Next;
    end;
  end;

  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  sJobTypeCd := '';
  sPosrkCd := '';

  prListQueryRet;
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

procedure TGA8010S.tv_ListClick(Sender: TObject);
var
  MyTreeNode,MyTreeNode1 : TTreeNode;
begin
  With tv_List do
  begin
    MyTreeNode := Selected;

    if (MyTreeNode.Level = 0) and (not MyTreeNode.HasChildren) then
    begin
      sJobTypeCd := '';
      sPosrkCd := '';

      lb_JOBTYPE.Caption := '';
      lb_POSRK.Caption := '';

      CDSet3.Active := False;
      CDSet4.Active := False;

      lb_Part.Clear;
      lb_DEPT.Caption := '';
      lb_SUM.Caption := '';
      //prListQueryRet;
    end
    else if (MyTreeNode.Level = 0) and (MyTreeNode.HasChildren) then
    begin
      sJobTypeCd := '';
      sPosrkCd := '';

      lb_JOBTYPE.Caption := '';
      lb_POSRK.Caption := '';

      CDSet3.Active := False;
      CDSet4.Active := False;

      lb_Part.Clear;
      lb_DEPT.Caption := '';
      lb_SUM.Caption := '';
      //prListQueryRet;
    end
    else if (MyTreeNode.Level = 1) then
    begin
      MyTreeNode1 := MyTreeNode.Parent;
      sJobTypeCd := Copy(MyTreeNode1.Text,1,Pos('  ',MyTreeNode1.Text)-1);
      sPosrkCd := Copy(MyTreeNode.Text,1,Pos('  ',MyTreeNode.Text)-1);

      lb_JOBTYPE.Caption := Trim(Copy(MyTreeNode1.Text,Pos('  ',MyTreeNode1.Text),Pos('  (',MyTreeNode1.Text)-1));
      lb_POSRK.Caption := Trim(Copy(MyTreeNode.Text,Pos('  ',MyTreeNode.Text),Pos('  (',MyTreeNode.Text)-1));

      prListQueryRet;
    end;
  end;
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

    Try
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
        lb_Sum.Caption := IntToStr(nCAPA_CNT) +' / '+ IntToStr(nCNT);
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
    except
    end;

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
var
  MyTreeNode1, MyTreeNode2: TTreeNode;
begin
  try
    With CDSet1 do
    begin
      pl_Wait.Visible := True;
      sysDelay(1);

      tv_List.Items.Clear;
      Active := False;
      CDSet2.Active := False;

      CDSet1.Parameters.ParamByName('IN_DATE').Value := DateToStr2(DTP1.Date);
      CDSet2.Parameters.ParamByName('IN_DATE').Value := DateToStr2(DTP1.Date);
      Active := True;
      CDSet2.Active := True;

      While Not Eof do
      begin
        MyTreeNode1 := tv_List.Items.Add(tv_List.Selected, FieldByName('CCD').AsString+'  '+
                                         FieldByName('CODNAME').AsString+'  ('+
                                         FieldByName('CAPASUM').AsString+'/'+
                                         FieldByName('CNT').AsString+')');
        MyTreeNode1.ImageIndex := 2;
        While Not CDSet2.Eof do
        begin
          tv_List.Items.AddChild(MyTreeNode1, CDSet2.FieldByName('POSRK_CD').AsString+'  '+
                                         CDSet2.FieldByName('NM').AsString+'  ('+
                                         CDSet2.FieldByName('CAPASUM').AsString+'/'+
                                         CDSet2.FieldByName('CNT').AsString+')');

          //tv_List.Items.AddChild(MyTreeNode1,CDSet2.FieldByName('POSRK_CD').AsString+'  '+
          //                       CDSet2.FieldByName('NM').AsString);
          CDSet2.Next;
        end;
        Next;
      end;
    end;
  
    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    sJobTypeCd := '';
    sPosrkCd := '';

    prListQueryRet;
  finally
    pl_Wait.Visible := False;
  end;
end;

procedure TGA8010S.tv_ListCollapsed(Sender: TObject; Node: TTreeNode);
begin
  Node.ImageIndex := 2;
end;

procedure TGA8010S.tv_ListExpanded(Sender: TObject; Node: TTreeNode);
begin
  Node.ImageIndex := 0;
end;

procedure TGA8010S.CDSet41CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_No').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA8010S.DBGrid1DblClick(Sender: TObject);
begin
{   if CDSet4.IsEmpty then
   begin
     MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     if GA1000S = nil then
     begin
       GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

       GA1000S.ed_ID.Text := CDSet4.FieldByName('ID').AsString;
       GA1000S.CDSetnm.Active := False;
       GA1000S.CDSetnm.Parameters.ParamByName('IN_ID').Value := CDSet4.FieldByName('ID').AsString;
       GA1000S.CDSetnm.Active := True;

       GA1000S.bbt_findClick(Sender);

       GA1000S.show
     end
     else
     begin
       GA1000S.WindowState := wsNormal;

       GA1000S.ed_ID.Text := CDSet4.FieldByName('ID').AsString;
       GA1000S.CDSetnm.Active := False;
       GA1000S.CDSetnm.Parameters.ParamByName('IN_ID').Value := CDSet4.FieldByName('ID').AsString;
       GA1000S.CDSetnm.Active := True;

       GA1000S.bbt_findClick(Sender);

       GA1000S.Show;
     end;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;   }
end;

end.
