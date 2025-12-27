unit GA5810T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, ComCtrls, Db, DBClient,
  Grids, DBGrids, Spin;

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
    CDSet8420R: TClientDataSet;
    DS8420R: TDataSource;
    CDSet8420RNM: TStringField;
    CDSet8420RDEPT_CD: TStringField;
    CDSet8420RID: TStringField;
    CDSet8420RDTE: TStringField;
    CDSet8420ROT: TIntegerField;
    CDSet8420RHOLI: TIntegerField;
    CDSet8420RNGT: TIntegerField;
    CDSet8420RNNGT: TIntegerField;
    CDSet8420RTVAC: TIntegerField;
    CDSet8430R: TClientDataSet;
    DS8430R: TDataSource;
    CDSet8430RNM: TStringField;
    CDSet8430RDEPT_CD: TStringField;
    CDSet8430RID: TStringField;
    CDSet8430ROT: TIntegerField;
    CDSet8430RHOLI: TIntegerField;
    CDSet8430RNGT: TIntegerField;
    CDSet8430RNNGT: TIntegerField;
    CDSet8430RTVAC: TIntegerField;
    CDSet8420RLu_DEPT_CD: TStringField;
    CDSet8430RLu_DEPT_CD: TStringField;
    CDSet8860R: TClientDataSet;
    DS8860R: TDataSource;
    CDSet8860RMM: TStringField;
    CDSet8860ROT: TIntegerField;
    CDSet8860RHOLI: TIntegerField;
    CDSet8860RNGT: TIntegerField;
    CDSet8860RNNGT: TIntegerField;
    CDSet8860RTVAC: TIntegerField;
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
    CDSet8910R: TClientDataSet;
    DS8910R: TDataSource;
    CDSet8910RDEPT_CD: TStringField;
    DBGrid1: TDBGrid;
    CDSet1: TClientDataSet;
    CDSet1DTE: TStringField;
    DS1: TDataSource;
    CDSet8910RCa_TOTALCNT: TIntegerField;
    CDSet8910RCa_REMAINCNT: TIntegerField;
    CDSet8910RDEPT_NM: TStringField;
    CDSet8910RHYUNCNT: TIntegerField;
    CDSet8910RUNFEECNT: TIntegerField;
    CDSet8910RYNCNT: TIntegerField;
    CDSet8910RMCHT: TIntegerField;
    CDSet8910RLCNT: TIntegerField;
    CDSet8850R: TClientDataSet;
    DS8850R: TDataSource;
    CDSet8850RDEPT_CD: TStringField;
    CDSet8850ROT: TIntegerField;
    CDSet8850RHOLI: TIntegerField;
    CDSet8850RNGT: TIntegerField;
    CDSet8850RNNGT: TIntegerField;
    CDSet8850ROT2: TIntegerField;
    CDSet8850RHOLI2: TIntegerField;
    CDSet8850RNGT2: TIntegerField;
    CDSet8850RNNGT2: TIntegerField;
    CDSet8850RLu_DEPT_CD: TStringField;
    gbbx_0: TGroupBox;
    Label001: TLabel;
    Label002: TLabel;
    SpinEditYY: TSpinEdit;
    combx_MM: TComboBox;
    Panel3: TPanel;
    procedure bbt_printClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure DBLCBox005Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure rg_1Click(Sender: TObject);
    procedure cbb_DEPT2Exit(Sender: TObject);
    procedure cbb_DEPT2KeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox099_2Enter(Sender: TObject);
    procedure DBLCBox099_2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure CDSet8910RCalcFields(DataSet: TDataSet);
  private
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA5810S: TGA5810S;

implementation

uses GA8850B, GA8860B, GA8910B, GA8420B, GADMCOT, GA8430B, mUtils;

{$R *.DFM}

procedure TGA5810S.bbt_printClick(Sender: TObject);
var
  s_Date : String;
begin
  try
    if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;

    case rg_1.ItemIndex of
    -1 :
       begin
          ShowMessage('출력물을 선택하십시요.');
          Exit;
       end;
    0 :  //전년월초과근무비교표
       begin
          Screen.Cursor := crHourGlass ;//모래시계시작
          if combx_MM.Text ='' then
          begin
             Screen.Cursor := crDefault ;//모래시계끝
             ShowMessage('월을 선택하십시요');
             Exit;
          end;
(*
          EP8850R.SelectRPC.Params.ParamByName('iDTE1').Value := IntToStr(SpinEditYY.Value-1)+combx_MM.Text ;
          EP8850R.SelectRPC.Params.ParamByName('iDTE2').Value := IntToStr(SpinEditYY.Value)+combx_MM.Text ;
          CDSet8850R.Active:= False;
          CDSet8850R.Active:= True;
*)          if CDSet8850R.IsEmpty then
          begin
             Screen.Cursor := crDefault ;//모래시계끝
             ShowMessage('자료가 없습니다.');
             Exit;
          end;
          GA8850R := TGA8850R.create(Application);
          GA8850R.QRLabel01.Caption := IntToStr(SpinEditYY.Value-1)+'년 '+ combx_MM.Text +'월 부서별 초과근무';
          GA8850R.QRLabel02.Caption := IntToStr(SpinEditYY.Value)+'년 '+ combx_MM.Text +'월 부서별 초과근무';
          GA8850R.QRLabelT.Caption :=  IntToStr(SpinEditYY.Value-1)+' ~ '+ IntToStr(SpinEditYY.Value)+'년 '
                                      + combx_MM.Text +'월 초과근무 비교';

          Screen.Cursor := crDefault ;//모래시계끝
          GA8850R.QuickRep1.preview;
          GA8850R.Close;
       end;
    1 :  //월별초과근무현황
       begin
          Screen.Cursor := crHourGlass ;//모래시계시작
{          EP8860R.SelectRPC.Params.ParamByName('iDEPT_CD').Value := DBLCBox099.KeyValue;
          EP8860R.SelectRPC.Params.ParamByName('iJOBTYPE_CD').Value := DBLCBox005.KeyValue;
          EP8860R.SelectRPC.Params.ParamByName('iPOSRK_CD').Value := DBLCBox0507.KeyValue;
          EP8860R.SelectRPC.Params.ParamByName('iDTE_1').Value := DateToStr2(DTP_from.Date);
          EP8860R.SelectRPC.Params.ParamByName('iDTE_2').Value := DateToStr2(DTP_to.Date);
          CDSet8860R.Active:= False;
          CDSet8860R.Active:= True;
}          if CDSet8860R.IsEmpty then
          begin
             Screen.Cursor := crDefault ;//모래시계끝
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
                                               copy(s_Date,7,2)+'일';
          s_Date := DateToStr2(DTP_to.Date);
          GA8860R.QRlbl_date_End.Caption :=  copy(s_Date,1,4)+'년 '+
                                             copy(s_Date,5,2)+'월 '+
                                             copy(s_Date,7,2)+'일';

          GA8860R.QRLabelDate.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4)
                               +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2)
                               +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

          //특근기간을 찍는다.                        Copy(Text,1,SelStart-1)
          Screen.Cursor := crDefault ; //모래시계끝

          if (Sender as TBitBtn).Tag = 1 then
            GA8860R.QuickRep1.preview
          else if (Sender as TBitBtn).Tag = 2 then
            GA8860R.QuickRep1.Print;

          GA8860R.Close;
       end;
    2 :  //부서별파업가담자현황
       begin
          Screen.Cursor := crHourGlass ;//모래시계시작
          if CDSet1.IsEmpty then
          begin
            ShowMessage('입력된 내용이 없습니다 !');
            Exit;
          end;

          GA8910R := TGA8910R.create(Application);
          GA8910R.QRLabelDate.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4)
                               +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2)
                               +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

          GA8910R.QRLabelDate2.Caption := FormatDateTime('yyyy"년"  mm"월"  d"일" 부터',DTP1.Date);

{          EP8910R.SelectRPC.Params.ParamByName('iDTE').Value := DateToStr2(DTP1.Date);
          CDSet8910R.Active:= False;
          CDSet8910R.Active:= True;
}
          Screen.Cursor := crDefault ;//모래시계끝
          if (Sender as TBitBtn).Tag = 1 then
            GA8910R.QuickRep1.preview
          else if (Sender as TBitBtn).Tag = 2 then
            GA8910R.QuickRep1.Print;

          GA8910R.Close;
       end;
    3 :  //일자별특근자료현황
       begin
          Screen.Cursor := crHourGlass ;//모래시계시작
          //파라미터의 대입
{          //소속부서
          EP8420R.SelectRPC.Params.ParamByName('iDEPT_CD').Value := DBLCBox099.KeyValue;
          //직종
          EP8420R.SelectRPC.Params.ParamByName('iJOBTYPE_CD').Value := DBLCBox005.KeyValue;
          //직급
          EP8420R.SelectRPC.Params.ParamByName('iPOSRK_CD').Value := DBLCBox0507.KeyValue;
          //특근일자로 조회
          EP8420R.SelectRPC.Params.ParamByName('iDTE_1').Value := DateToStr2(DTP_from.Date);
          EP8420R.SelectRPC.Params.ParamByName('iDTE_2').Value := DateToStr2(DTP_to.Date);
          //클라이언트 데이터셋을 초기화하기 위해 닫는다.
          CDSet8420R.Active:= False;
          //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
          CDSet8420R.Active:= True;
}          //해당자료가 없을시 메시지
          if CDSet8420R.RecordCount < 1 then
          begin
             Screen.Cursor := crDefault ;//모래시계끝 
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
                                              copy(s_Date,7,2)+'일';
         s_Date := DateToStr2(DTP_to.Date);
         GA8420R.QRlbl_date_End.Caption :=  copy(s_Date,1,4)+'년 '+
                                            copy(s_Date,5,2)+'월 '+
                                            copy(s_Date,7,2)+'일';

         GA8420R.QRLabelDate.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4)
                              +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2)
                              +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

          Screen.Cursor := crDefault ;//모래시계끝

          if (Sender as TBitBtn).Tag = 1 then
            GA8420R.QuickRep1.preview
          else if (Sender as TBitBtn).Tag = 2 then
            GA8420R.QuickRep1.Print;

          GA8420R.Close;
       end;
    4 :  //월별특근자료현황
       begin
          Screen.Cursor := crHourGlass ;//모래시계시작
{          EP8430R.SelectRPC.Params.ParamByName('iDEPT_CD').Value := DBLCBox099.KeyValue;
          //직종
          EP8430R.SelectRPC.Params.ParamByName('iJOBTYPE_CD').Value := DBLCBox005.KeyValue;
          //직급
          EP8430R.SelectRPC.Params.ParamByName('iPOSRK_CD').Value := DBLCBox0507.KeyValue;
          //특근일자로 조회
          EP8430R.SelectRPC.Params.ParamByName('iDTE_1').Value := DateToStr2(DTP_from.Date);
          EP8430R.SelectRPC.Params.ParamByName('iDTE_2').Value := DateToStr2(DTP_to.Date);
          //클라이언트 데이터셋을 초기화하기 위해 닫는다.
          CDSet8430R.Active:= False;
          //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
          CDSet8430R.Active:= True;
          //해당자료가 없을시 메시지
}          if CDSet8430R.RecordCount < 1 then
          begin
             Screen.Cursor := crDefault ;//모래시계끝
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
                                              copy(s_Date,7,2)+'일';
         s_Date := DateToStr2(DTP_to.Date);
         GA8430R.QRlbl_date_End.Caption :=  copy(s_Date,1,4)+'년 '+
                                            copy(s_Date,5,2)+'월 '+
                                            copy(s_Date,7,2)+'일';

         GA8430R.QRLabelDate.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4)
                              +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2)
                              +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

         Screen.Cursor := crDefault ;//모래시계끝

          if (Sender as TBitBtn).Tag = 1 then
            GA8430R.QuickRep1.preview
          else if (Sender as TBitBtn).Tag = 2 then
            GA8430R.QuickRep1.Print;

          GA8430R.Close;
       end;
    end;
  finally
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
   if Trim(DBLCBox005.Text) <> '' then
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
  DTP_To.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  DBLCBox099.KeyValue := '';
  DBLCBox005.KeyValue := '';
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
  if (Trim(DBLCBox099.Text) <> '') then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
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

  cbb_Dept.Visible := False;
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
          CDSet1.Active := False;
          CDSet1.Active := True;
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
  if (Trim(DBLCBox099_2.Text) <> '') then
  begin
    cbb_Dept2.ItemIndex := st_DeptCd.IndexOf(DBLCBox099_2.KeyValue);
  end
  else
    cbb_Dept2.ItemIndex := -1;

  cbb_Dept2.Visible := True;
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
  if Length(DataSet.FieldByName('YNCNT').Value) > 0 then
    nYNCNT := DataSet.FieldByName('YNCNT').AsInteger
  else
    nYNCNT := 0;

  if Length(DataSet.FieldByName('MCHT').Value) > 0 then
    nMCHT := DataSet.FieldByName('MCHT').AsInteger
  else
    nMCHT := 0;

  if Length(DataSet.FieldByName('LCNT').Value) > 0 then
    nLCNT:= DataSet.FieldByName('LCNT').AsInteger
  else
    nLCNT := 0;

  if Length(DataSet.FieldByName('HYUNCNT').Value) > 0 then
    nHYUNCNT := DataSet.FieldByName('HYUNCNT').AsInteger
  else
    nHYUNCNT := 0;

  if (nYNCNT > 0) or (nMCHT > 0) or (nLCNT > 0) then
  begin
    DataSet.FieldByName('Ca_TOTALCNT').AsInteger := nYNCNT+nMCHT+nLCNT;
    nCa_TOTALCNT := nYNCNT+nMCHT+nLCNT;
  end
  else
    nCa_TOTALCNT := 0;

  DataSet.FieldByName('Ca_REMAINCNT').AsInteger := nHYUNCNT-nCa_TOTALCNT;
end;

end.
