unit GA5250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Mask, Spin, Buttons, ExtCtrls, ComCtrls,
  DBCtrls, Db, DBClient,  DBGrids, ADODB, AdvCombo, ColCombo, BaseGrid,
  AdvGrid;

type
  TGA5250S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    bbt_find: TBitBtn;
    DSnm: TDataSource;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label85: TLabel;
    Label10: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    dbed_NM: TDBEdit;
    Panel4: TPanel;
    rg_1: TRadioGroup;
    bbt_Preview: TBitBtn;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DBEdit1: TDBEdit;
    Label5: TLabel;
    StatusBar1: TStatusBar;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmlu_deptcd: TStringField;
    ed_ID: TEdit;
    cb_deptcd: TColumnComboBox;
    sg_Grid1: TAdvStringGrid;
    AQuery: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rg_1Click(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure ed_IDExit(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    procedure CDDataSetCDSetnm_Open_Procedure(m_sid : String);
    procedure DisPlay_StringGrid;
  public
    { Public declarations }
  end;

var
  GA5250S: TGA5250S;

implementation

uses mUtils, GADMCOT, GA8892B, GA0000T;

{$R *.DFM}

procedure TGA5250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5250S := nil;
   Action := caFree;
end;

procedure TGA5250S.bbt_closeClick(Sender: TObject);
begin
     GA5250S.Close;
     GA5250S.Free;
end;


procedure TGA5250S.DisPlay_StringGrid;
var
   nRow : Integer;
begin
  AutoClearGrid2(sg_Grid1);
  with AQuery do
  begin
    Sql.Clear;
    Sql.Add( '  SELECT  A.DEPT_CD	      DEPT_CD,     ' );
    Sql.Add( '  	 			B.DEPT_NAME     DEPT_NAME,   ' );
    Sql.Add( '  	 			A.JOBTYPE_CD	  JOBTYPE_CD,  ' );
    Sql.Add( '  	 			B.JOBTYPE_NAME  JOBTYPE_NAME,' );
    Sql.Add( '  				A.POSRK_CD	    POSRK_CD,    ' );
    Sql.Add( '  	 			B.POSRK_NAME    POSRK_NAME,  ' );
    Sql.Add( '  				B.NM	          NM,          ' );
    Sql.Add( '  				A.ID	          ID,          ' );
    Sql.Add( '  				A.SDTE	        SDTE,        ' );
    Sql.Add( '  				A.EDTE	        EDTE,        ' );
    Sql.Add( '  				A.CLS_CD	      CLS_CD,      ' );
    Sql.Add( '  				D.CODNAME	      CLS_NM,      ' );
    Sql.Add( '  				A.RSN_CD	      RSN_CD,      ' );
    Sql.Add( '  				E.RSN_NM	      RSN_NM,      ' );
    Sql.Add( '  				A.REM	          REM,         ' );
    Sql.Add( '  				A.YN	          YN,          ' );
    Sql.Add( '  				A.ACPTNO 	      ACPTNO,      ' );
    Sql.Add( '  				A.OCC_DTE	      OCC_DTE,     ' );
    Sql.Add( '  				A.MONY	        MONY,        ' );
    Sql.Add( '  				A.BOKJI_YN	    BOKJI_YN,    ' );
    Sql.Add( '  				A.DTE_CNT  	    DTE_CNT,     ' );
    Sql.Add( '  				A.A_ID          A_ID,        ' );
    Sql.Add( '  				A.A_YN          A_YN,        ' );
    Sql.Add( '  				A.B_ID          B_ID,        ' );
    Sql.Add( '  				A.B_YN          B_YN,        ' );
    Sql.Add( '  				A.COST_UNT_CD   COST_UNT_CD, ' );
    Sql.Add( '  				A.WORD_YN       WORD_YN,     ' );
    Sql.Add( '  				A.TRIP_PURPOSE  TRIP_PURPOSE,' );
    Sql.Add( '  				A.TRIP_PLACE    TRIP_PLACE,  ' );
    Sql.Add( '  				A.TRIP_CAR      TRIP_CAR,    ' );
    Sql.Add( '  				A.TRIP_COST     TRIP_COST,   ' );
    Sql.Add( '  				A.EDIT_DTE      EDIT_DTE,    ' );
    Sql.Add( '  				A.EDIT_ID       EDIT_ID      ' );
    Sql.Add( '  FROM GAWRKSAT A, GAINSAMT_VIEW B, GBSALBCT C, ' );
    Sql.Add( '  (SELECT CCD,CODNAME ,ETC FROM CCCODEST WHERE CODEGUBN = ''003'') D, ');
    Sql.Add( '  (SELECT  RSN_CD,	RSN_NM,KYUNGJO_NM, MONY FROM GAVACCDT ) E ');
    Sql.Add( '  WHERE A.ID = B.ID            '            );
    Sql.Add( '    AND A.ID = C.ID            '            );
    Sql.Add( '    AND A.CLS_CD = D.CCD       '            );
    Sql.Add( '    AND A.RSN_CD = E.RSN_CD    '            );
    Sql.Add( '    AND C.JOBTYPE1_CD = ''1''  '            );

    if (rg_1.ItemIndex = 1) and (Trim(cb_deptcd.Text) <> '') then
      Sql.Add( ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.itemindex,1]) + ''' ');

    Sql.Add( ' AND A.SDTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ');

    if Trim(ed_ID.Text) <> '' then
      Sql.Add( ' AND A.ID  = ''' + Trim(ed_ID.Text) + ''' ');

    Sql.Add( ' AND A.YN = ''Y'' ');
    Open;
    if RecordCount > 0 then
    begin
        nRow := 1;
        First;
        While Not Eof do
        begin
          with sg_Grid1 do
          begin
            Cells[ 1,nRow] := FieldByName('DEPT_NAME').AsString;
            Cells[ 2,nRow] := FieldByName('JOBTYPE_NAME').AsString;
            Cells[ 3,nRow] := FieldByName('POSRK_NAME').AsString;
            Cells[ 4,nRow] := FieldByName('NM').AsString;
            Cells[ 5,nRow] := FieldByName('ID').AsString;
            Cells[ 6,nRow] := InsertBar(FieldByName('SDTE').AsString);
            Cells[ 7,nRow] := InsertBar(FieldByName('EDTE').AsString);
            Cells[ 8,nRow] := FieldByName('DTE_CNT').AsString;
            Cells[ 9,nRow] := FieldByName('CLS_NM').AsString;
            Cells[10,nRow] := FieldByName('RSN_NM').AsString;
            Cells[11,nRow] := FieldByName('REM').AsString;
            Cells[12,nRow] := FieldByName('YN').AsString;
          end;
          Inc(nRow);
          sg_Grid1.RowCount := nRow;
          Next;
        end;
    end;
  end;
end;

procedure TGA5250S.bbt_findClick(Sender: TObject);
var
  nRow : Integer;
begin
     Try
       Screen.Cursor := crHourGlass ;//모래시계시작
//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSAT5250					|
//#|	Description	: 근태현황을 조회한다.					|
//#|	Relational Table: GAWRKSAT, GAINSAMT					|
//#+------------------------------------------------------------------------------+
        AutoClearGrid2(sg_Grid1);
        with AQuery do
        begin
          Sql.Clear;
          Sql.Add( '  SELECT  A.DEPT_CD	      DEPT_CD,     ' );
          Sql.Add( '  	 			B.DEPT_NAME     DEPT_NAME,   ' );
          Sql.Add( '  	 			A.JOBTYPE_CD	  JOBTYPE_CD,  ' );
          Sql.Add( '  	 			B.JOBTYPE_NAME  JOBTYPE_NAME,' );
          Sql.Add( '  				A.POSRK_CD	    POSRK_CD,    ' );
          Sql.Add( '  	 			B.POSRK_NAME    POSRK_NAME,  ' );
          Sql.Add( '  				B.NM	          NM,          ' );
          Sql.Add( '  				A.ID	          ID,          ' );
          Sql.Add( '  				SUBSTRING(A.SDTE,1,4)||''-''||SUBSTRING(A.SDTE,5,2)||''-''||SUBSTRING(A.SDTE,7,2)	  SDTE,        ' );
          Sql.Add( '  				CASE WHEN RTRIM(A.EDTE) IS NULL THEN NULL ELSE (SUBSTRING(A.EDTE,1,4)||''-''||SUBSTRING(A.EDTE,5,2)||''-''||SUBSTRING(A.EDTE,7,2)) END	        EDTE,        ' );
          Sql.Add( '  				A.CLS_CD	      CLS_CD,      ' );
          Sql.Add( '  				D.CODNAME	      CLS_NM,      ' );
          Sql.Add( '  				A.RSN_CD	      RSN_CD,      ' );
          Sql.Add( '  				E.RSN_NM	      RSN_NM,      ' );
          Sql.Add( '  				A.REM	          REM,         ' );
          Sql.Add( '  				A.YN	          YN,          ' );
          Sql.Add( '  				A.ACPTNO 	      ACPTNO,      ' );
          Sql.Add( '  				A.OCC_DTE	      OCC_DTE,     ' );
          Sql.Add( '  				A.MONY	        MONY,        ' );
          Sql.Add( '  				A.BOKJI_YN	    BOKJI_YN,    ' );
          Sql.Add( '  				A.DTE_CNT  	    DTE_CNT,     ' );
          Sql.Add( '  				A.A_ID          A_ID,        ' );
          Sql.Add( '  				A.A_YN          A_YN,        ' );
          Sql.Add( '  				A.B_ID          B_ID,        ' );
          Sql.Add( '  				A.B_YN          B_YN,        ' );
          Sql.Add( '  				A.COST_UNT_CD   COST_UNT_CD, ' );
          Sql.Add( '  				A.WORD_YN       WORD_YN,     ' );
          Sql.Add( '  				A.TRIP_PURPOSE  TRIP_PURPOSE,' );
          Sql.Add( '  				A.TRIP_PLACE    TRIP_PLACE,  ' );
          Sql.Add( '  				A.TRIP_CAR      TRIP_CAR,    ' );
          Sql.Add( '  				A.TRIP_COST     TRIP_COST,   ' );
          Sql.Add( '  				A.EDIT_DTE      EDIT_DTE,    ' );
          Sql.Add( '  				A.EDIT_ID       EDIT_ID      ' );
          Sql.Add( '  FROM GAWRKSAT A, GAINSAMT_VIEW B, GBSALBCT C, ' );
          Sql.Add( '  (SELECT CCD,CODNAME ,ETC FROM CCCODEST WHERE CODEGUBN = ''003'') D, ');
          Sql.Add( '  (SELECT  RSN_CD,	RSN_NM,KYUNGJO_NM, MONY FROM GAVACCDT ) E ');
          Sql.Add( '  WHERE A.ID = B.ID            '            );
          Sql.Add( '    AND A.ID = C.ID            '            );
          Sql.Add( '    AND A.CLS_CD = D.CCD       '            );
          Sql.Add( '    AND A.RSN_CD = E.RSN_CD    '            );
          Sql.Add( '    AND C.JOBTYPE1_CD = ''1''  '            );

          if (rg_1.ItemIndex = 1) and (Trim(cb_deptcd.Text) <> '') then
            Sql.Add( ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.itemindex,1]) + ''' ');

          Sql.Add( ' AND A.SDTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ');

          if Trim(ed_ID.Text) <> '' then
            Sql.Add( ' AND A.ID  = ''' + Trim(ed_ID.Text) + ''' ');

          Sql.Add( ' AND A.YN = ''Y'' ');
          Open;
          if RecordCount > 0 then
          begin
              nRow := 1;
              First;
              While Not Eof do
              begin
                with sg_Grid1 do
                begin
                  Cells[ 1,nRow] := FieldByName('DEPT_NAME').AsString;
                  Cells[ 2,nRow] := FieldByName('JOBTYPE_NAME').AsString;
                  Cells[ 3,nRow] := FieldByName('POSRK_NAME').AsString;
                  Cells[ 4,nRow] := FieldByName('NM').AsString;
                  Cells[ 5,nRow] := FieldByName('ID').AsString;
                  Cells[ 6,nRow] := FieldByName('SDTE').AsString;
                  Cells[ 7,nRow] := FieldByName('EDTE').AsString;
                  Cells[ 8,nRow] := FieldByName('DTE_CNT').AsString;
                  Cells[ 9,nRow] := FieldByName('CLS_NM').AsString;
                  Cells[10,nRow] := FieldByName('RSN_NM').AsString;
                  Cells[11,nRow] := FieldByName('REM').AsString;
                  Cells[12,nRow] := FieldByName('YN').AsString;
                end;
                Inc(nRow);
                sg_Grid1.RowCount := nRow;
                Next;
              end;
          end;
        end;
     Finally
       Screen.Cursor := crDefault ;//모래시계끝
     end;
end;

procedure TGA5250S.FormShow(Sender: TObject);
begin
     st_DeptCd := TStringList.Create;

  //----------------------------------------------------------------------
  // Description	: 공통부서테이블을 조회한다.(인사사용만)
  // Relational Table: CCDEPART
  //----------------------------------------------------------------------
  //----------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_deptbranch1				      |
  //	Description	: 소속부서의 하위부서를 조회한다.		      |
  //	Relational Table: CCDEPART					      |
  //----------------------------------------------------------------------------+
     With AQuery do
     begin
       Sql.Clear;
       Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
       //Sql.Add('  where DEPT_LEVEL IN (1,2) ');
       if Trim(s_UserDept) <> '' then
       Sql.Add('  WHERE SUP_DEPT_CD = ' + '''' + s_UserDept + ''' OR DEPT_CD = ' + '''' + s_UserDept + ''' ');
       Sql.Add('  ORDER BY DEPT_NM ');
       //Memo1.Text := Sql.Text;
       Open;

       cb_deptcd.ComboItems.Clear;
       First;
       While Not Eof do
       begin
         with cb_deptcd.ComboItems.Add do
         begin
              Strings.Add(FieldByName('DEPT_NM').AsString);
              Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
       end;
     end;

     cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept);
     cb_deptcd.enabled :=  false;

     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     // 현 시스템의 일자를 가져온다.
     DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
{
     IF s_UserID <> 'D0006' THEN
     BEGIN
          rg_1.Visible := FALSE;
          cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept);
          cb_deptcd.enabled :=  false;
     END
}     
end;

procedure TGA5250S.rg_1Click(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA5250S.bbt_printClick(Sender: TObject);
begin

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8892R := TGA8892R.create(Application);
    GA8892R.QuickRep1.PreviewInitialState := wsMaximized;
    Screen.Cursor := crDefault ;//모래시계끝

    GA8892r.QRlbl_date_from.Caption := DateToStr2(DTP1.date);
    GA8892R.QRlbl_date_to.Caption := DateToStr2(DTP2.date);
    GA8892R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                           + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                           + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;
      GA8892R.QuickRep1.preview;
      GA8892R.Free;
    end
    else if (Sender as TBitBtn).Tag = 2 then
    begin
      GA8892R.QuickRep1.Print;
      GA8892R.Free;
    end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;


procedure TGA5250S.CDDataSetCDSetnm_Open_Procedure(m_sid : String);
begin
     with CDSetnm do
     begin
       Sql.Clear;
       Sql.Add(' SELECT * FROM GAINSAMT ');
       Sql.Add(' WHERE ID = :ID ' );
       CDSetnm.Parameters.ParamByName('ID').Value := m_sid;
       Open;
     end;
end;

procedure TGA5250S.ed_IDExit(Sender: TObject);
begin
  if Length(ed_ID.Text) = 5 then
  begin
    CDDataSetCDSetnm_Open_Procedure(Trim(ed_ID.Text));

    if GA0000S.TAG = 1 then
    begin
      if  cdsetnm.FieldByName('dept_cd').AsString <> s_UserDept then
      begin
           ShowMessage('소속부서를 확인하세요 !');
      end;
    end
  end;
end;

procedure TGA5250S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (key = 13) then
   begin
     if Length(Trim(ed_ID.Text)) = 0 then
     begin
       ShowMessage('개인번호를 입력하세요 !');
       Exit;
     end;
   end;
end;

procedure TGA5250S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cb_deptcd.ItemIndex := -1;
end;

end.
