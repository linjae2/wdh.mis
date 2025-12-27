unit GB5410T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin,
   DBGrids, Db, DBClient, ADODB, Excels;

type
   TGB5410S = class(TForm)
      bbt_Exit: TBitBtn;
      bbt_Print: TBitBtn;
      rg_Jobtype: TRadioGroup;
      Panel1: TPanel;
      GroupBox1: TGroupBox;
      Label5: TLabel;
      Label2: TLabel;
      dtp_Adj_Dt: TDateTimePicker;
      dtp_Rep_Dt: TDateTimePicker;
      gbx_ReAdjmt_Id: TGroupBox;
      pn_PersonAct: TPanel;
      lb_Id: TLabel;
      bbt_Id_Insert: TBitBtn;
      bbt_Id_Delete: TBitBtn;
      ed_Id2: TEdit;
      bbt_Clear: TBitBtn;
      DBGrid1: TDBGrid;
      DS_Id: TDataSource;
      DS2: TDataSource;
      gbx_1310B: TGroupBox;
      lb_PrintSort: TLabel;
      lb_Temp2: TLabel;
      cbx_Jobtype_Cd: TCheckBox;
      cbx_Id: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
      cbx_New_Pystep: TCheckBox;
      cbx_Cost_Unt_Cd: TCheckBox;
      cbx_Ssn: TCheckBox;
      bbt_Cancel: TBitBtn;
      bbt_Preview: TBitBtn;
      StatusBar1: TStatusBar;
      Label1: TLabel;
      ed_Id: TEdit;
      CDSet_Id: TADOQuery;
      CDSet_IdID: TStringField;
      CDSet_IdNM: TStringField;
      CDSet_IdLu_JikJong: TStringField;
      CDSet_IdLu_JikGub: TStringField;
      CDSet_IdNEW_PYSTEP: TStringField;
      CDSet_IdIN_HOSPI_DT: TStringField;
      CDSet_IdLu_CostUntCd: TStringField;
      CDSet_IdLu_Lg_Jobtype: TStringField;
      CDSet_IdJOBTYPE_CD: TStringField;
      CDSet_IdJOBTYPE1_CD: TStringField;
      CDSet_IdPOSRK_CD: TStringField;
      CDSet_IdCOST_UNT_CD: TStringField;
      CDSet_IdSSN: TStringField;
      CDSet2: TADOQuery;
      CDSet2ID: TStringField;
      CDSet2NM: TStringField;
      CDSet2Lu_JikJong: TStringField;
      CDSet2Lu_JikGub: TStringField;
      CDSet2NEW_PYSTEP: TStringField;
      CDSet2IN_HOSPI_DT: TStringField;
      CDSet2Lu_CostUntCd: TStringField;
      CDSet2Lu_Lg_Jobtype: TStringField;
      CDSet2JOBTYPE_CD: TStringField;
      CDSet2JOBTYPE1_CD: TStringField;
      CDSet2POSRK_CD: TStringField;
      CDSet2COST_UNT_CD: TStringField;
      CDSet2SSN: TStringField;
      Memo1: TMemo;
      BitBtn1: TBitBtn;
      AdvExcel1: TAdvExcel;
    Label3: TLabel;
    pn_Seq3: TPanel;
    Label4: TLabel;
    GroupBox2: TGroupBox;
    rb_all: TRadioButton;
    rb_date: TRadioButton;
    rb_mid: TRadioButton;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure cbx_Jobtype_CdClick(Sender: TObject);
      procedure bbt_CancelClick(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn1Click(Sender: TObject);
    procedure rb_allClick(Sender: TObject);
    procedure rb_dateClick(Sender: TObject);
    procedure rb_midClick(Sender: TObject);
   private
      { Private declarations }
      SeqCaption, SeqName: string; {출력순서를 받기위한 변수}
      gJobtype, Index_String: string; {처리 직종을 위한 변수}
      procedure CDDataSet_Open_Procedure(ADJMT_DT, ID, JOBTYPE1_CD: string);
   public
      { Public declarations }
   end;

var
   GB5410S: TGB5410S;

implementation

uses GBDMT, mUtils, GASPLHT, GB5410_2005B, GB5410_2007B, GB5410_2009B,
  GB5410_2010B, GB5410_2011B, GB5410_2012B;

{$R *.DFM}

procedure TGB5410S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Adj_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '1231');
   dtp_Rep_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GBDMS.CDSet_Sysdate.Active := False;
{///2010.02.22 신정선쌤 직종삭제요청 -start
   Index_String := 'JOBTYPE_CD,DEPT_NM,NM';
///2010.02.22 신정선쌤 직종삭제요청 -end}
 Index_String := 'DEPT_NM,NM';
end;

procedure TGB5410S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5410S := nil;
   Action := caFree;
end;

procedure TGB5410S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB5410S.Close;
end;

procedure TGB5410S.cbx_Jobtype_CdClick(Sender: TObject);
var
   i, j: Shortint;
   arr_Pn: array[1..3, 1..2] of string; //출력순서를 저장하는 배열
begin
   SeqCaption := (Sender as TCheckBox).Caption;
   SeqName := (Sender as TCheckBox).Hint;

   if cbx_New_Pystep.Checked =true then
    begin
    arr_Pn[1, 1] := pn_Seq1.Caption;
    arr_Pn[1, 2] := pn_Seq1.Hint;
    end
   else
    begin
    arr_Pn[1, 1] := '';
    arr_Pn[1, 2] := '';
    end  ;

   if cbx_Ssn.Checked =true then
    begin
    arr_Pn[2, 1] := pn_Seq2.Caption;
    arr_Pn[2, 2] := pn_Seq2.Hint;
    end
   else
    begin
    arr_Pn[2, 1] := '';
    arr_Pn[2, 2] := '';
    end  ;

   if cbx_Id.Checked =true then
    begin
    arr_Pn[3, 1] := pn_Seq3.Caption;
    arr_Pn[3, 2] := pn_Seq3.Hint;
    end
   else
    begin
    arr_Pn[3, 1] := '';
    arr_Pn[3, 2] := '';
    end  ;

//   arr_Pn[4, 1] := pn_Seq4.Caption;
//   arr_Pn[4, 2] := pn_Seq4.Hint;


   if ((Sender as TCheckBox).Checked) then
   begin
      //선택된 출력순서를 배열에 저장
      for i := 1 to 4 do
         if arr_Pn[i, 1] = '' then
         begin
            arr_Pn[i, 1] := SeqCaption;
            arr_Pn[i, 2] := SeqName;

            break;
         end;

      if i = 4 then
         (Sender as TCheckBox).Checked := False;
   end
   else
   begin
      //선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)
      for i := 1 to 3 do
         if arr_Pn[i, 1] = SeqCaption then
         begin
            for j := i to 2 do
            begin
               arr_Pn[j, 1] := arr_Pn[j + 1, 1];
               arr_Pn[j, 2] := arr_Pn[j + 1, 2];
            end;

            arr_Pn[3, 1] := '';
            arr_Pn[3, 2] := '';

            break;
         end;
   end;

   pn_Seq1.Caption := arr_Pn[1, 1];
   pn_Seq1.Hint := arr_Pn[1, 2];
   pn_Seq2.Caption := arr_Pn[2, 1];
   pn_Seq2.Hint := arr_Pn[2, 2];
   pn_Seq3.Caption := arr_Pn[3, 1];
   pn_Seq3.Hint := arr_Pn[3, 2];
//   pn_Seq4.Caption := arr_Pn[4, 1];
//   pn_Seq4.Hint := arr_Pn[4, 2];

   Index_String := '';
   for i := 1 to 3 do
   begin                                         //이게없으면 공백에 ','들어감
      if (i < 3) and (arr_Pn[i + 1, 2] <> '') and (arr_Pn[i , 2] <> '')then
         Index_String := Index_String + arr_Pn[i, 2] + ','
      else
         Index_String := Index_String + arr_Pn[i, 2];
   end;

end;


procedure TGB5410S.bbt_CancelClick(Sender: TObject);
begin
   cbx_Jobtype_Cd.Checked := False; {직    종 Clear}
   cbx_Jobtype_Cd.State := cbUnchecked;
   cbx_New_Pystep.Checked := False; {호    봉 Clear}
   cbx_New_Pystep.State := cbUnchecked;
   cbx_Ssn.Checked := False; {주민번호 Clear}
   cbx_Ssn.State := cbUnchecked;
   cbx_Id.Checked := False; {개인번호 Clear}
   cbx_Id.State := cbUnchecked;
   cbx_Cost_Unt_Cd.Checked := False; {회계단위 Clear}
   cbx_Cost_Unt_Cd.State := cbUnchecked;
   pn_Seq1.Caption := '';
   pn_Seq1.Hint := '';
   pn_Seq2.Caption := '';
   pn_Seq2.Hint := '';
   pn_Seq3.Caption := '';
   pn_Seq3.Hint := '';
end;

procedure TGB5410S.bbt_PreviewClick(Sender: TObject);
var
   sDate: string;
   s_RepDt,s_total: string;
   total :double;
begin
   sDate := DateToStr2(dtp_Adj_Dt.Date);
   s_RepDt := DateToStr2(dtp_Rep_Dt.Date);
   gJobtype := JobType1Check(rg_Jobtype.ItemIndex);


//6.2012.12.31 2012년도 원청징수영수증  -start
 IF(Copy(sDate, 1, 4) >= '2012') THEN
  BEGIN
     GB5410_2012R := TGB5410_2012R.Create(Application);
     With GB5410_2012R Do
      Begin
        GB5410_2012R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2012R.ADOQuery1.Active := True;

        if CDSet1.RecordCount < 1 then
         begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2012R.Close;
           GB5410_2012R.Free;
           Exit;
         end
        else
         begin
          GB5410_2012R.QRLabel147.Caption :='';
          GB5410_2012R.QRLabel148.Caption :='';
          GB5410_2012R.QRLabel152.Caption :='';
          GB5410_2012R.QRLabel153.Caption :='';
          GB5410_2012R.QRLabel154.Caption :='';
          GB5410_2012R.QRLabel155.Caption :='';
          GB5410_2012R.QRLabel156.Caption :='';
          GB5410_2012R.QRLabel159.Caption :='';
          GB5410_2012R.QRLabel163.Caption :='';
          GB5410_2012R.QRLabel164.Caption :='';
          GB5410_2012R.QRLabel169.Caption :='';
          GB5410_2012R.QRLabel170.Caption :='';
          GB5410_2012R.QR_WO.Caption :='';
          //부녀자 공제-start
          if  CDSet1.FieldByName('WOMAN_CHK').AsString = '1'then
            begin
             GB5410_2012R.QR_WO.Caption :='O';
             end
          else
            begin
              GB5410_2012R.QR_WO.Caption :='O';
             end ;
          //부녀자 공제-end

       if  CDSet1.FieldByName('HOUSE_CHK').AsString = '1'then
        begin
          GB5410_2012R.QRLabel169.Caption :='V';
          GB5410_2012R.QRLabel170.Caption :='';
        end
       else
        begin
          GB5410_2012R.QRLabel169.Caption :='';
          GB5410_2012R.QRLabel170.Caption :='V';
        end ;

           GB5410_2012R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
                                              Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
                                              Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
           GB5410_2012R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
       ///외국인 근로자추가
       if   (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '5') or
            (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '6')  then
            begin
              GB5410_2012R.QRLabel148.Caption :='V';
              GB5410_2012R.QRLabel153.Caption :='V';
              GB5410_2012R.QRLabel155.Caption :='V';
              if  (CDSet1.FieldByName('ID').AsString ='P4014') or (CDSet1.FieldByName('ID').AsString ='P4015' )then
                    begin
                    GB5410_2012R.QRLabel156.Caption :='캐나다' ;
                    GB5410_2012R.QRLabel159.Caption :='CA'     ;
                    GB5410_2012R.QRLabel163.Caption :='캐나다' ;
                    GB5410_2012R.QRLabel164.Caption :='CA'     ;
                    end
              else if (CDSet1.FieldByName('ID').AsString ='R0457' )  then
                    begin
                    GB5410_2012R.QRLabel156.Caption :='뉴질랜드' ;
                    GB5410_2012R.QRLabel159.Caption :='NZ'     ;
                    GB5410_2012R.QRLabel163.Caption :='뉴질랜드' ;
                    GB5410_2012R.QRLabel164.Caption :='NZ'     ;
                    end
              else
                   begin
                    GB5410_2012R.QRLabel156.Caption :='' ;
                    GB5410_2012R.QRLabel159.Caption :='' ;
                    GB5410_2012R.QRLabel163.Caption :='' ;
                    GB5410_2012R.QRLabel164.Caption :='' ;
                    end ;
            end
       else
             begin
             GB5410_2012R.QRLabel147.Caption :='V';
             GB5410_2012R.QRLabel152.Caption :='V';
             end;
       //외국인 근로자추가

           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2012R.QuickRep1.Preview
           else
              GB5410_2012R.QuickRep1.Print;

           GB5410_2012R.Close;
        end;
      End;
  END
//6.2012.12.31 2012년도 원청징수영수증  -end
//5.2012.01.11 2011년도 원청징수영수증  -start
 ELSE IF (Copy(sDate, 1, 4) = '2011') THEN
  BEGIN
     GB5410_2011R := TGB5410_2011R.Create(Application);
     With GB5410_2011R Do
      Begin
        GB5410_2011R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2011R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
        begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2011R.Close;
           GB5410_2011R.Free;
           Exit;
        end
        else
        begin
        GB5410_2011R.QRLabel147.Caption :='';
        GB5410_2011R.QRLabel148.Caption :='';
        GB5410_2011R.QRLabel152.Caption :='';
        GB5410_2011R.QRLabel153.Caption :='';
        GB5410_2011R.QRLabel154.Caption :='';
        GB5410_2011R.QRLabel155.Caption :='';
        GB5410_2011R.QRLabel156.Caption :='';
        GB5410_2011R.QRLabel159.Caption :='';
        GB5410_2011R.QRLabel163.Caption :='';
        GB5410_2011R.QRLabel164.Caption :='';
        GB5410_2011R.QRLabel169.Caption :='';
        GB5410_2011R.QRLabel170.Caption :='';
        GB5410_2011R.QR_WO.Caption :='';
        //부녀자 공제-start
          if  CDSet1.FieldByName('WOMAN_CHK').AsString = '1'then
            begin
             GB5410_2011R.QR_WO.Caption :='O';
             end
          else
            begin
              GB5410_2011R.QR_WO.Caption :='O';
             end ;
        //부녀자 공제-end

       if  CDSet1.FieldByName('HOUSE_CHK').AsString = '1'then
        begin
          GB5410_2011R.QRLabel169.Caption :='V';
          GB5410_2011R.QRLabel170.Caption :='';
        end
       else
        begin
          GB5410_2011R.QRLabel169.Caption :='';
          GB5410_2011R.QRLabel170.Caption :='V';
        end ;

          GB5410_2011R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
                                             Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
                                             Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
           GB5410_2011R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
       ///P4014 외국인 근로자추가
       if   (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '5') or
            (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '6')  then
            begin
              GB5410_2011R.QRLabel148.Caption :='V';
              GB5410_2011R.QRLabel153.Caption :='V';
              GB5410_2011R.QRLabel155.Caption :='V';
              if  (CDSet1.FieldByName('ID').AsString ='P4014') or (CDSet1.FieldByName('ID').AsString ='P4015' )then
                    begin
                    QRLabel156.Caption :='캐나다' ;
                    QRLabel159.Caption :='CA'     ;
                    QRLabel163.Caption :='캐나다' ;
                    QRLabel164.Caption :='CA'     ;
                    end
              else if (CDSet1.FieldByName('ID').AsString ='R0457' )  then
                    begin
                    QRLabel156.Caption :='뉴질랜드' ;
                    QRLabel159.Caption :='NZ'     ;
                    QRLabel163.Caption :='뉴질랜드' ;
                    QRLabel164.Caption :='NZ'     ;
                    end
              else
                   begin
                     QRLabel156.Caption :='' ;
                     QRLabel159.Caption :='' ;
                     QRLabel163.Caption :='' ;
                     QRLabel164.Caption :='' ;
                    end ;
            end
       else
             begin
             GB5410_2011R.QRLabel147.Caption :='V';
             GB5410_2011R.QRLabel152.Caption :='V';
             end;
          ///P4014 외국인 근로자추가

           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2011R.QuickRep1.Preview
           else
              GB5410_2011R.QuickRep1.Print;

           GB5410_2011R.Close;
        end;
      End;
  END
//5.2012.01.11 2011년도 원청징수영수증  -end
//4. 2010년 -start
 ELSE IF (Copy(sDate, 1, 4) = '2010') THEN
  BEGIN
     GB5410_2010R := TGB5410_2010R.Create(Application);
     With GB5410_2010R Do
      Begin
        GB5410_2010R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2010R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
         begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2010R.Close;
           GB5410_2010R.Free;
           Exit;
         end
        else
         begin
         GB5410_2010R.QRLabel147.Caption :='';
         GB5410_2010R.QRLabel148.Caption :='';
         GB5410_2010R.QRLabel152.Caption :='';
         GB5410_2010R.QRLabel153.Caption :='';
         GB5410_2010R.QRLabel154.Caption :='';
         GB5410_2010R.QRLabel155.Caption :='';
         GB5410_2010R.QRLabel156.Caption :='';
         GB5410_2010R.QRLabel159.Caption :='';
         GB5410_2010R.QRLabel163.Caption :='';
         GB5410_2010R.QRLabel164.Caption :='';
         GB5410_2010R.QRLabel169.Caption :='';
         GB5410_2010R.QRLabel170.Caption :='';
         GB5410_2010R.QR_WO.Caption :='';
         //2011.01.19부녀자 공제-start
          if  CDSet1.FieldByName('WOMAN_CHK').AsString = '1'then
            begin
             GB5410_2010R.QR_WO.Caption :='O';
             end
          else
            begin
              GB5410_2010R.QR_WO.Caption :='O';
             end ;
         //2011.01.19부녀자 공제-end

       if  CDSet1.FieldByName('HOUSE_CHK').AsString = '1'then
        begin
          GB5410_2010R.QRLabel169.Caption :='V';
          GB5410_2010R.QRLabel170.Caption :='';
        end
       else
        begin
          GB5410_2010R.QRLabel169.Caption :='';
          GB5410_2010R.QRLabel170.Caption :='V';
        end ;

       GB5410_2010R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
                                          Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
                                          Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
       GB5410_2010R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
        ////2010.01.08   -start
        ///P4014 외국인 근로자추가
        ////
       if   (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '5') or
            (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '6')  then
            begin
              GB5410_2010R.QRLabel148.Caption :='V';
              GB5410_2010R.QRLabel153.Caption :='V';
              GB5410_2010R.QRLabel155.Caption :='V';

              if  (CDSet1.FieldByName('ID').AsString ='P4014') or (CDSet1.FieldByName('ID').AsString ='P4015' ) then
                   begin
                    QRLabel156.Caption :='캐나다' ;
                    QRLabel159.Caption :='CA'     ;
                    QRLabel163.Caption :='캐나다' ;
                    QRLabel164.Caption :='CA'     ;
                    end
               else if  (CDSet1.FieldByName('ID').AsString ='R0457' ) then
                   begin
                    QRLabel156.Caption :='뉴질랜드' ;
                    QRLabel159.Caption :='NZ'     ;
                    QRLabel163.Caption :='뉴질랜드' ;
                    QRLabel164.Caption :='NZ'     ;

                    end
              else
                   begin
                     QRLabel156.Caption :='' ;
                     QRLabel159.Caption :='' ;
                     QRLabel163.Caption :='' ;
                     QRLabel164.Caption :='' ;
                    end ;
            end
       else
             begin
             GB5410_2010R.QRLabel147.Caption :='V';
             GB5410_2010R.QRLabel152.Caption :='V';
             end;
          ///P4014 외국인 근로자추가
          ////2010.01.08   -end

           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2010R.QuickRep1.Preview
           else
              GB5410_2010R.QuickRep1.Print;

           GB5410_2010R.Close;
        end;
      End;
  END
//4. 2010년 -end

//3. 2009년 -start
 ELSE IF (Copy(sDate, 1, 4) = '2009') THEN
  BEGIN
     GB5410_2009R := TGB5410_2009R.Create(Application);
     With GB5410_2009R Do
     Begin
        GB5410_2009R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2009R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
        begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2009R.Close;
           GB5410_2009R.Free;
           Exit;
        end
        else
        begin

        GB5410_2009R.QRLabel147.Caption :='';
        GB5410_2009R.QRLabel148.Caption :='';
        GB5410_2009R.QRLabel152.Caption :='';
        GB5410_2009R.QRLabel153.Caption :='';
        GB5410_2009R.QRLabel154.Caption :='';
        GB5410_2009R.QRLabel155.Caption :='';
        GB5410_2009R.QRLabel156.Caption :='';
        GB5410_2009R.QRLabel159.Caption :='';

           GB5410_2009R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
           GB5410_2009R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
         ////2010.01.08   -start
         ///P4014 외국인 근로자추가
         ////
       if   (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '5') or
            (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '6')  then
            begin
             // GB5410_2009R.QRLabel148.Caption :='V';
              GB5410_2009R.QRLabel153.Caption :='V';
              GB5410_2009R.QRLabel155.Caption :='V';
              //2012.01.31  P4015, R0457 추가
              if  (CDSet1.FieldByName('ID').AsString ='P4014') or (CDSet1.FieldByName('ID').AsString ='P4015' ) then
                   begin
                    QRLabel156.Caption :='캐나다' ;
                    QRLabel159.Caption :='CA'     ;
                    end
              else if (CDSet1.FieldByName('ID').AsString ='R0457' ) then
                   begin
                    QRLabel156.Caption :='뉴질랜드' ;
                    QRLabel159.Caption :='NZ'     ;
                    end
              else
                   begin
                     QRLabel156.Caption :='' ;
                     QRLabel159.Caption :=''     ;
                    end ;
            end
       else
             begin
             GB5410_2009R.QRLabel147.Caption :='V';
             GB5410_2009R.QRLabel152.Caption :='V';
             end;
          ///P4014 외국인 근로자추가
         ////2010.01.08   -end

           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2009R.QuickRep1.Preview
           else
              GB5410_2009R.QuickRep1.Print;

           GB5410_2009R.Close;
        end;
     End ;
  END
//3. 2009년-end

//2. 2007년,2008년 -start
 ELSE IF (Copy(sDate, 1, 4) = '2007') or (Copy(sDate, 1, 4) = '2008')  THEN
  BEGIN
     GB5410_2007R := TGB5410_2007R.Create(Application);
     With GB5410_2007R Do
      Begin
        GB5410_2007R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2007R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
         begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2007R.Close;
           GB5410_2007R.Free;
           Exit;
         end
        else
         begin
           GB5410_2007R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
           GB5410_2007R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2007R.QuickRep1.Preview
           else
              GB5410_2007R.QuickRep1.Print;

           GB5410_2007R.Close;
         end;
      End;
  END
//2. 2007년,2008년 -end
//1. 2005년,2006년 -start
  ELSE IF (Copy(sDate, 1, 4) = '2005') or (Copy(sDate, 1, 4) = '2006') THEN
  BEGIN
     GB5410_2005R := TGB5410_2005R.Create(Application);
     With GB5410_2005R Do
     Begin
        GB5410_2005R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2005R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
         begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2005R.Close;
           GB5410_2005R.Free;
           Exit;
         end
        else
         begin
           GB5410_2005R.QRLabel109.Caption := Copy(DateToStr2(dtp_Rep_Dt.Date), 1, 4) + ' 년 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 5, 2) + ' 월 ' +
              Copy(DateToStr2(dtp_Rep_Dt.Date), 7, 2) + ' 일 ';
           GB5410_2005R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
           if TBitBtn(Sender).Name = 'bbt_Preview' then
              GB5410_2005R.QuickRep1.Preview
           else
              GB5410_2005R.QuickRep1.Print;

           GB5410_2005R.Close;
         end;
     End;
  END ;
//1. 2005년,2006년 -end


end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5410                                |
#|      Description     : 년말정산테이블을 조회한다.(근로소득원천징수영수증용)|
#|      AUTHOR          :                                                     |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}

procedure TGB5410S.CDDataSet_Open_Procedure(ADJMT_DT, ID, JOBTYPE1_CD: string);
var
Index_String1,Index_String2,Index_String3 :String;
begin
   try
      GASPLHS := TGASPLHS.Create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;


//6.2012.12.31 2012년 연말정산 -start
  IF  (Copy(Trim(ADJMT_DT),1,4) >= '2012') THEN
    BEGIN
      With GB5410_2012R.CDSet1 do
       Begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,                                      ');
           Sql.Add('    A.NOW_P_SUM   FNOW_P_SUM,  ');///실수령액
           Sql.Add('     0.0   FOR_P_SUM,  ');          //외국은근로
           Sql.Add('    A.WK_P_SUM   FWK_P_SUM , ');   //총급여
           Sql.Add('    A.WKINCM_D   FWKINCM_D , ');   //총급여
           Sql.Add('    A.WKINCM   FWKINCM , ');   //총급여
           ///종전근무지 비과세를 빼주기 위해서 추가-start
           Sql.Add('case when isnull(D.OTAX_SUM,0)= 0  then (A.OTHER_TAX) else (A.OTHER_TAX -D.OTAX_SUM )  end  FOTHER_TAX, '); //종전근무지가 있을경우 현근무지 비과세-종전근무지비과세
           Sql.Add('case when isnull(D.OTAX_SUM,0) > 0  then (D.OTAX_SUM) else 0  end  OTAX_SUM , D.HALT_SUM, D.EMPY_SUM,  '); //종전근무지   종전근무지비과세
           ///종전근무지 비과세를 빼주기 위해서 추가-end

           ///종전근무지 기간구하기-start
           Sql.Add('case when isnull(F.OTAX_SUM1,0) > 0  then (F.OTAX_SUM1) else 0  end  OTAX_SUM1 , F.HALT_SUM1 HALT_SUM1, F.EMPY_SUM1 EMPY_SUM1,                   '); //종전근무지   종전근무지비과세
           Sql.Add('case when isnull(F.OTAX_SUM2,0) > 0  then (F.OTAX_SUM2) else 0  end  OTAX_SUM2 , F.HALT_SUM2 HALT_SUM2, F.EMPY_SUM2 EMPY_SUM2,                   '); //종전근무지   종전근무지비과세
           Sql.Add('  substring(F.COMP_SDTE1,1,4)+''.''+substring(F.COMP_SDTE1,5,2)+''.''+substring(F.COMP_SDTE1,7,2)  +''~''+                   ');
           Sql.Add('                       substring(F.COMP_EDTE1,1,4)+''.''+substring(F.COMP_EDTE1,5,2)+''.''+substring(F.COMP_EDTE1,7,2)  GUI2,');
           Sql.Add('  substring(F.COMP_SDTE2,1,4)+''.''+substring(F.COMP_SDTE2,5,2)+''.''+substring(F.COMP_SDTE2,7,2)  +''~''+                   ');
           Sql.Add('                       substring(F.COMP_EDTE2,1,4)+''.''+substring(F.COMP_EDTE2,5,2)+''.''+substring(F.COMP_EDTE2,7,2)  GUI3,');

           ///종전근무지 기간구하기-end

           Sql.Add('            B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

          ///종전근무지 비과세를 빼주기 위해서 추가-start //건강보험 및 고용보험
           Sql.Add('  , ( SELECT ID, SUM(OTAX_SUM) OTAX_SUM,SUM(HALT_SUM) HALT_SUM ,SUM(EMPY_SUM) EMPY_SUM  FROM GBYRADJT_COMP ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    GROUP BY ID  )D        ');
         ///종전근무지 비과세를 빼주기 위해서 추가-end

         // 종전근무지가 2개일경우 -start
           Sql.Add(' ,(select X.ID,max(X.COMP_SDTE1) COMP_SDTE1 ,max(X.COMP_EDTE1) COMP_EDTE1,                     ');
           Sql.Add('        sum(X.OTAX_SUM1) OTAX_SUM1,sum(X.HALT_SUM1) HALT_SUM1,sum(X.EMPY_SUM1) EMPY_SUM1,      ');
           Sql.Add('        max(X.COMP_SDTE2) COMP_SDTE2 ,max(X.COMP_EDTE2) COMP_EDTE2,                            ');
           Sql.Add('        sum(X.OTAX_SUM2) OTAX_SUM2 ,sum(X.HALT_SUM2) HALT_SUM2,sum(X.EMPY_SUM2) EMPY_SUM2      ');
           Sql.Add('  from (                                                                                       ');
           Sql.Add('        SELECT ID,  COMP_SDTE COMP_SDTE1 ,COMP_EDTE COMP_EDTE1,                                ');
           Sql.Add('                    SUM(OTAX_SUM) OTAX_SUM1 ,SUM(HALT_SUM) HALT_SUM1 ,SUM(EMPY_SUM) EMPY_SUM1 ,');
           Sql.Add('                     '''' COMP_SDTE2 , '''' COMP_EDTE2 ,                                       ');
           Sql.Add('                     0 OTAX_SUM2 ,0 HALT_SUM2 ,0  EMPY_SUM2                                    ');
           Sql.Add('         FROM GBYRADJT_COMP                                                                    ');
           Sql.Add('         WHERE 1 = 1   ');
           Sql.Add('         AND SEQ = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''                           ');
           Sql.Add('        AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('        GROUP BY ID,COMP_SDTE,COMP_EDTE                              ');
           Sql.Add('        union all                                                    ');
           Sql.Add('        SELECT ID,  '''' COMP_SDTE1 ,'''' COMP_EDTE1,                                          ');
           Sql.Add('                    0 OTAX_SUM1 ,0 HALT_SUM1 ,0 EMPY_SUM1 ,                                    ');
           Sql.Add('                     COMP_SDTE COMP_SDTE2 ,COMP_EDTE COMP_EDTE2,                               ');
           Sql.Add('                    SUM(OTAX_SUM) OTAX_SUM2 ,SUM(HALT_SUM) HALT_SUM2 ,SUM(EMPY_SUM) EMPY_SUM2  ');
           Sql.Add('         FROM GBYRADJT_COMP                                                                    ');
           Sql.Add('         WHERE 1 = 1                                                  ');
           Sql.Add('         AND SEQ <> 1  ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''                           ');
           Sql.Add('        AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    GROUP BY ID,COMP_SDTE,COMP_EDTE                                  ');
           Sql.Add('   )X    group by ID    ) F                                          ');
          //종전근무지가 2개일경우 -end


       ///1.정산년도 전체
       if rb_all.Checked =true then
          begin
            Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');
          end
       ///2.정산일자별 조회
       else if rb_date.Checked = true then
          begin
           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
          end
       ////3.정산년도 중간정산
       else if rb_mid.Checked =true then
          begin
           Sql.Add('   WHERE ADJMT_DT >=' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''0101''     ');
           Sql.Add('    and  ADJMT_DT < ' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''1231''     ');
          end ;

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if (Trim(JOBTYPE1_CD) <> '') and (Trim(JOBTYPE1_CD) <> '6') then
             Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
        ///임상교수 및 촉탁제외
         if Trim(JOBTYPE1_CD)= '3' then
         begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
         end;
       ///임상교수 및 촉탁제외
       ///임상교수 및 촉탁만 돌리게 추가 -start
         if  Trim(JOBTYPE1_CD)= '6' then
         begin
            Sql.add('   AND A.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'')    ');
         end;
       ///임상교수 및 촉탁만 돌리게 추가 -end

           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');
       ///종전근무지 비과세를 빼주기 위해서 추가-start
              Sql.Add('     AND A.ID *= D.ID  ');
       ///종전근무지 비과세를 빼주기 위해서 추가-end
       //종전근무지가 2개일경우 -start
              Sql.Add('     AND A.ID *= F.ID  ');
       //종전근무지가 2개일경우 -end

           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
       End;
    END
//6.2012.12.31 2012년 연말정산 -end
//5. 2012.01.10 2011년 연말정산  -start
   ELSE IF  (Copy(Trim(ADJMT_DT),1,4) = '2011') THEN
    BEGIN
       With GB5410_2011R.CDSet1 do
        Begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,                                      ');
           Sql.Add('    A.NOW_P_SUM   FNOW_P_SUM,  ');///실수령액
           Sql.Add('     0.0   FOR_P_SUM,  ');          //외국은근로
           Sql.Add('    A.WK_P_SUM   FWK_P_SUM , ');   //총급여
           Sql.Add('    A.WKINCM_D   FWKINCM_D , ');   //총급여
           Sql.Add('    A.WKINCM   FWKINCM , ');   //총급여
           ///종전근무지 비과세를 빼주기 위해서 추가-start
           Sql.Add('case when isnull(D.OTAX_SUM,0)= 0  then (A.OTHER_TAX) else (A.OTHER_TAX -D.OTAX_SUM )  end  FOTHER_TAX, '); //종전근무지가 있을경우 현근무지 비과세-종전근무지비과세
           Sql.Add('case when isnull(D.OTAX_SUM,0) > 0  then (D.OTAX_SUM) else 0  end  OTAX_SUM , D.HALT_SUM, D.EMPY_SUM,  '); //종전근무지   종전근무지비과세
           ///종전근무지 비과세를 빼주기 위해서 추가-end

           ///종전근무지 기간구하기-start
           Sql.Add('case when isnull(F.OTAX_SUM1,0) > 0  then (F.OTAX_SUM1) else 0  end  OTAX_SUM1 , F.HALT_SUM1 HALT_SUM1, F.EMPY_SUM1 EMPY_SUM1,                   '); //종전근무지   종전근무지비과세
           Sql.Add('case when isnull(F.OTAX_SUM2,0) > 0  then (F.OTAX_SUM2) else 0  end  OTAX_SUM2 , F.HALT_SUM2 HALT_SUM2, F.EMPY_SUM2 EMPY_SUM2,                   '); //종전근무지   종전근무지비과세
           Sql.Add('  substring(F.COMP_SDTE1,1,4)+''.''+substring(F.COMP_SDTE1,5,2)+''.''+substring(F.COMP_SDTE1,7,2)  +''~''+                   ');
           Sql.Add('                       substring(F.COMP_EDTE1,1,4)+''.''+substring(F.COMP_EDTE1,5,2)+''.''+substring(F.COMP_EDTE1,7,2)  GUI2,');
           Sql.Add('  substring(F.COMP_SDTE2,1,4)+''.''+substring(F.COMP_SDTE2,5,2)+''.''+substring(F.COMP_SDTE2,7,2)  +''~''+                   ');
           Sql.Add('                       substring(F.COMP_EDTE2,1,4)+''.''+substring(F.COMP_EDTE2,5,2)+''.''+substring(F.COMP_EDTE2,7,2)  GUI3,');
           ///종전근무지 기간구하기-end

           Sql.Add('            B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

          ///종전근무지 비과세를 빼주기 위해서 추가-start //건강보험 및 고용보험
           Sql.Add('  , ( SELECT ID, SUM(OTAX_SUM) OTAX_SUM,SUM(HALT_SUM) HALT_SUM ,SUM(EMPY_SUM) EMPY_SUM  FROM GBYRADJT_COMP ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    GROUP BY ID  )D        ');
         ///종전근무지 비과세를 빼주기 위해서 추가-end

         // 종전근무지가 2개일경우 -start
           Sql.Add(' ,(select X.ID,max(X.COMP_SDTE1) COMP_SDTE1 ,max(X.COMP_EDTE1) COMP_EDTE1,                     ');
           Sql.Add('        sum(X.OTAX_SUM1) OTAX_SUM1,sum(X.HALT_SUM1) HALT_SUM1,sum(X.EMPY_SUM1) EMPY_SUM1,      ');
           Sql.Add('        max(X.COMP_SDTE2) COMP_SDTE2 ,max(X.COMP_EDTE2) COMP_EDTE2,                            ');
           Sql.Add('        sum(X.OTAX_SUM2) OTAX_SUM2 ,sum(X.HALT_SUM2) HALT_SUM2,sum(X.EMPY_SUM2) EMPY_SUM2      ');
           Sql.Add('  from (                                                                                       ');
           Sql.Add('        SELECT ID,  COMP_SDTE COMP_SDTE1 ,COMP_EDTE COMP_EDTE1,                                ');
           Sql.Add('                    SUM(OTAX_SUM) OTAX_SUM1 ,SUM(HALT_SUM) HALT_SUM1 ,SUM(EMPY_SUM) EMPY_SUM1 ,');
           Sql.Add('                     '''' COMP_SDTE2 , '''' COMP_EDTE2 ,                                       ');
           Sql.Add('                     0 OTAX_SUM2 ,0 HALT_SUM2 ,0  EMPY_SUM2                                    ');
           Sql.Add('         FROM GBYRADJT_COMP                                                                    ');
           Sql.Add('         WHERE 1 = 1   ');
           Sql.Add('         AND SEQ = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''                           ');
           Sql.Add('        AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('        GROUP BY ID,COMP_SDTE,COMP_EDTE                              ');
           Sql.Add('        union all                                                    ');
           Sql.Add('        SELECT ID,  '''' COMP_SDTE1 ,'''' COMP_EDTE1,                                          ');
           Sql.Add('                    0 OTAX_SUM1 ,0 HALT_SUM1 ,0 EMPY_SUM1 ,                                    ');
           Sql.Add('                     COMP_SDTE COMP_SDTE2 ,COMP_EDTE COMP_EDTE2,                               ');
           Sql.Add('                    SUM(OTAX_SUM) OTAX_SUM2 ,SUM(HALT_SUM) HALT_SUM2 ,SUM(EMPY_SUM) EMPY_SUM2  ');
           Sql.Add('         FROM GBYRADJT_COMP                                                                    ');
           Sql.Add('         WHERE 1 = 1                                                  ');
           Sql.Add('         AND SEQ <> 1  ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''                           ');
           Sql.Add('        AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    GROUP BY ID,COMP_SDTE,COMP_EDTE                                  ');
           Sql.Add('   )X    group by ID    ) F                                          ');
          //종전근무지가 2개일경우 -end

         ///1.정산년도 전체
         if rb_all.Checked =true then
          begin
            Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');
          end
        ///2.정산일자별 조회
        else if rb_date.Checked = true then
          begin
           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
          end
        ////3.정산년도 중간정산
        else if rb_mid.Checked =true then
          begin
           Sql.Add('   WHERE ADJMT_DT >=' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''0101''     ');
           Sql.Add('    and  ADJMT_DT < ' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''1231''     ');
          end ;

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if (Trim(JOBTYPE1_CD) <> '') and (Trim(JOBTYPE1_CD) <> '6') then
             Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
         ///임상교수 및 촉탁제외
         if Trim(JOBTYPE1_CD)= '3' then
          begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
          end;
         ///임상교수 및 촉탁제외
         ///임상교수 및 촉탁만 돌리게 추가 -start
         if  Trim(JOBTYPE1_CD)= '6' then
         begin
            Sql.add('   AND A.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'')    ');
         end;
         ///임상교수 및 촉탁만 돌리게 추가 -end

           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');
       ///종전근무지 비과세를 빼주기 위해서 추가-start
          Sql.Add('     AND A.ID *= D.ID  ');
       ///종전근무지 비과세를 빼주기 위해서 추가-end
       //종전근무지가 2개일경우 -start
          Sql.Add('     AND A.ID *= F.ID  ');
       //종전근무지가 2개일경우 -end

           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
        End;
    END
//5. 2012.01.10 2011년 연말정산  -end

//4.2010년 연말정산 -start
   ELSE IF  (Copy(Trim(ADJMT_DT),1,4) = '2010') THEN
    BEGIN
      With GB5410_2010R.CDSet1 do
       Begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,                                      ');
           Sql.Add('    A.NOW_P_SUM   FNOW_P_SUM,  ');///실수령액
           Sql.Add('     0.0   FOR_P_SUM,  ');          //외국은근로
           Sql.Add('    A.WK_P_SUM   FWK_P_SUM , ');   //총급여
           Sql.Add('    A.WKINCM_D   FWKINCM_D , ');   //총급여
           Sql.Add('    A.WKINCM   FWKINCM , ');   //총급여
         ////2010.01.08 -start
        ///외국인 근로자의 경우 그냥 이 화면에서만 총급여의 70% 급여로 나머지 30% 외국인소득으로 한다. -2010.01.08 신정선선생님요청
{//2011.02.16 외국적용을 안한다고 함 -2011.02.16 신정선선생님 전화요청 -start
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.NOW_P_SUM*0.7) else A.NOW_P_SUM end  FNOW_P_SUM,  ');///실수령액
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.NOW_P_SUM*0.3) else 0 end  FOR_P_SUM,  ');          //외국은근로
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WK_P_SUM*0.7) else A.WK_P_SUM end  FWK_P_SUM , ');   //총급여
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WKINCM_D*0.7) else A.WKINCM_D end  FWKINCM_D , ');   //총급여
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WKINCM*0.7) else A.WKINCM end  FWKINCM , ');   //총급여
//2011.02.16 외국적용을 안한다고 함 -2011.02.16 신정선선생님 전화요청 -end
////2010.01.08 -end
}
          ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-start
           Sql.Add('case when isnull(D.OTAX_SUM,0)= 0  then (A.OTHER_TAX) else (A.OTHER_TAX -D.OTAX_SUM )  end  FOTHER_TAX, '); //종전근무지가 있을경우 현근무지 비과세-종전근무지비과세
           Sql.Add('case when isnull(D.OTAX_SUM,0) > 0  then (D.OTAX_SUM) else 0  end  OTAX_SUM , D.HALT_SUM, D.EMPY_SUM,  '); //종전근무지   종전근무지비과세
          ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-end

          ///2010.01.22종전근무지 기간구하기-start
           Sql.Add('case when isnull(F.OTAX_SUM1,0) > 0  then (F.OTAX_SUM1) else 0  end  OTAX_SUM1 , F.HALT_SUM1 HALT_SUM1, F.EMPY_SUM1 EMPY_SUM1,                   '); //종전근무지   종전근무지비과세
           Sql.Add('case when isnull(F.OTAX_SUM2,0) > 0  then (F.OTAX_SUM2) else 0  end  OTAX_SUM2 , F.HALT_SUM2 HALT_SUM2, F.EMPY_SUM2 EMPY_SUM2,                   '); //종전근무지   종전근무지비과세
           Sql.Add('  substring(F.COMP_SDTE1,1,4)+''.''+substring(F.COMP_SDTE1,5,2)+''.''+substring(F.COMP_SDTE1,7,2)  +''~''+                   ');
           Sql.Add('                       substring(F.COMP_EDTE1,1,4)+''.''+substring(F.COMP_EDTE1,5,2)+''.''+substring(F.COMP_EDTE1,7,2)  GUI2,');
           Sql.Add('  substring(F.COMP_SDTE2,1,4)+''.''+substring(F.COMP_SDTE2,5,2)+''.''+substring(F.COMP_SDTE2,7,2)  +''~''+                   ');
           Sql.Add('                       substring(F.COMP_EDTE2,1,4)+''.''+substring(F.COMP_EDTE2,5,2)+''.''+substring(F.COMP_EDTE2,7,2)  GUI3,');
         ///2010.01.22종전근무지 기간구하기-end

           Sql.Add('            B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

         ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-start //건강보험 및 고용보험
           Sql.Add('  , ( SELECT ID, SUM(OTAX_SUM) OTAX_SUM,SUM(HALT_SUM) HALT_SUM ,SUM(EMPY_SUM) EMPY_SUM  FROM GBYRADJT_COMP ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    GROUP BY ID  )D        ');
          ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-end

          //2011.02.08 종전근무지가 2개일경우 -start
           Sql.Add(' ,(select X.ID,max(X.COMP_SDTE1) COMP_SDTE1 ,max(X.COMP_EDTE1) COMP_EDTE1,                     ');
           Sql.Add('        sum(X.OTAX_SUM1) OTAX_SUM1,sum(X.HALT_SUM1) HALT_SUM1,sum(X.EMPY_SUM1) EMPY_SUM1,      ');
           Sql.Add('        max(X.COMP_SDTE2) COMP_SDTE2 ,max(X.COMP_EDTE2) COMP_EDTE2,                            ');
           Sql.Add('        sum(X.OTAX_SUM2) OTAX_SUM2 ,sum(X.HALT_SUM2) HALT_SUM2,sum(X.EMPY_SUM2) EMPY_SUM2      ');
           Sql.Add('  from (                                                                                       ');
           Sql.Add('        SELECT ID,  COMP_SDTE COMP_SDTE1 ,COMP_EDTE COMP_EDTE1,                                ');
           Sql.Add('                    SUM(OTAX_SUM) OTAX_SUM1 ,SUM(HALT_SUM) HALT_SUM1 ,SUM(EMPY_SUM) EMPY_SUM1 ,');
           Sql.Add('                     '''' COMP_SDTE2 , '''' COMP_EDTE2 ,                                       ');
           Sql.Add('                     0 OTAX_SUM2 ,0 HALT_SUM2 ,0  EMPY_SUM2                                    ');
           Sql.Add('         FROM GBYRADJT_COMP                                                                    ');
           Sql.Add('         WHERE 1 = 1   ');
           Sql.Add('         AND SEQ = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''                           ');
           Sql.Add('        AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('        GROUP BY ID,COMP_SDTE,COMP_EDTE                              ');
           Sql.Add('        union all                                                    ');
           Sql.Add('        SELECT ID,  '''' COMP_SDTE1 ,'''' COMP_EDTE1,                                          ');
           Sql.Add('                    0 OTAX_SUM1 ,0 HALT_SUM1 ,0 EMPY_SUM1 ,                                    ');
           Sql.Add('                     COMP_SDTE COMP_SDTE2 ,COMP_EDTE COMP_EDTE2,                               ');
           Sql.Add('                    SUM(OTAX_SUM) OTAX_SUM2 ,SUM(HALT_SUM) HALT_SUM2 ,SUM(EMPY_SUM) EMPY_SUM2  ');
           Sql.Add('         FROM GBYRADJT_COMP                                                                    ');
           Sql.Add('         WHERE 1 = 1                                                  ');
           Sql.Add('         AND SEQ <> 1  ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''                           ');
           Sql.Add('        AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    GROUP BY ID,COMP_SDTE,COMP_EDTE                                  ');
           Sql.Add('   )X    group by ID    ) F                                          ');
           //2011.02.08 종전근무지가 2개일경우 -end

         ///2010.02.26-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -start
         ///1.정산년도 전체
         if rb_all.Checked =true then
          begin
            Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');
          end
        ///2.정산일자별 조회
         else if rb_date.Checked = true then
          begin
           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
          end
        ////3.정산년도 중간정산
         else if rb_mid.Checked =true then
          begin
           Sql.Add('   WHERE ADJMT_DT >=' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''0101''     ');
           Sql.Add('    and  ADJMT_DT < ' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''1231''     ');
          end ;
       ///2010.02.26-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -end

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if (Trim(JOBTYPE1_CD) <> '') and (Trim(JOBTYPE1_CD) <> '6') then
             Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
        ///임상교수 및 촉탁제외
          if Trim(JOBTYPE1_CD)= '3' then
           begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
           end;
        ///임상교수 및 촉탁제외
        ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -start
         if  Trim(JOBTYPE1_CD)= '6' then
         begin
            Sql.add('   AND A.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'')    ');
         end;
        ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -end

           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');
          ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-start
           Sql.Add('     AND A.ID *= D.ID  ');
          ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-end
          //2011.02.08 종전근무지가 2개일경우 -start
          Sql.Add('     AND A.ID *= F.ID  ');
         //2011.02.08 종전근무지가 2개일경우 -end

           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
       End;
    END
//4.2010년 연말정산 -end
//3.2009년 -start
   ELSE IF  (Copy(Trim(ADJMT_DT),1,4) = '2009') THEN
     BEGIN
       With GB5410_2009R.CDSet1 do
        Begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,                                      ');
            ////2010.01.08 -start
            ///외국인 근로자의 경우 그냥 이 화면에서만 총급여의 70% 급여로 나머지 30% 외국인소득으로 한다. -2010.01.08 신정선선생님요청
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.NOW_P_SUM*0.7) else A.NOW_P_SUM end  FNOW_P_SUM,  ');///실수령액
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.NOW_P_SUM*0.3) else 0 end  FOR_P_SUM,  ');          //외국은근로
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WK_P_SUM*0.7) else A.WK_P_SUM end  FWK_P_SUM , ');   //총급여
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WKINCM_D*0.7) else A.WKINCM_D end  FWKINCM_D , ');   //총급여
           Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WKINCM*0.7) else A.WKINCM end  FWKINCM , ');   //총급여
           ////2010.01.08 -end

           ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-start
           Sql.Add('case when isnull(D.OTAX_SUM,0)= 0  then (A.OTHER_TAX) else (A.OTHER_TAX -D.OTAX_SUM )  end  FOTHER_TAX, '); //종전근무지가 있을경우 현근무지 비과세-종전근무지비과세
           Sql.Add('case when isnull(D.OTAX_SUM,0) > 0  then (D.OTAX_SUM) else 0  end  OTAX_SUM , D.HALT_SUM, D.EMPY_SUM,  '); //종전근무지   종전근무지비과세
           ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-end

           ///2010.01.22종전근무지 기간구하기-start
           Sql.Add('  substring(D.COMP_SDTE,1,4)+''.''+substring(D.COMP_SDTE,5,2)+''.''+substring(D.COMP_SDTE,7,2)  +''~''+                   ');
           Sql.Add('                       substring(D.COMP_EDTE,1,4)+''.''+substring(D.COMP_EDTE,5,2)+''.''+substring(D.COMP_EDTE,7,2)   GUI2, ');
           ///2010.01.22종전근무지 기간구하기-end

           Sql.Add('            B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

           ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-start //건강보험 및 고용보험
           Sql.Add('  , ( SELECT ID,COMP_SDTE,COMP_EDTE, SUM(OTAX_SUM) OTAX_SUM,SUM(HALT_SUM) HALT_SUM ,SUM(EMPY_SUM) EMPY_SUM  FROM GBYRADJT_COMP ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    GROUP BY ID,COMP_SDTE,COMP_EDTE )D        ');
           ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-end

           ///2010.02.26-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -start
           ///1.정산년도 전체
          if rb_all.Checked =true then
           begin
            Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');
           end
        ///2.정산일자별 조회
          else if rb_date.Checked = true then
           begin
           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
           end
        ////3.정산년도 중간정산
          else if rb_mid.Checked =true then
           begin
           Sql.Add('   WHERE ADJMT_DT >=' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''0101''     ');
           Sql.Add('    and  ADJMT_DT < ' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''1231''     ');
           end ;
        ///2010.02.26-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -end

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if (Trim(JOBTYPE1_CD) <> '') and (Trim(JOBTYPE1_CD) <> '6') then
             Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
        ///임상교수 및 촉탁제외
          if Trim(JOBTYPE1_CD)= '3' then
           begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
           end;
         ///임상교수 및 촉탁제외
         ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -start
         if  Trim(JOBTYPE1_CD)= '6' then
         begin
            Sql.add('   AND A.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'')    ');
         end;
        ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -end

           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');
        ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-start
              Sql.Add('     AND A.ID *= D.ID  ');
        ///2010.01.22종전근무지 비과세를 빼주기 위해서 추가-end

           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
        End;
     END
//3.2009년-end

//2.2007년,2008년 -start
    ELSE IF(Copy(Trim(ADJMT_DT),1,4) = '2007') or (Copy(Trim(ADJMT_DT),1,4) = '2008')  THEN
     BEGIN
       With GB5410_2007R.CDSet1 Do
       Begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,                                      ');

           Sql.Add('            B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

        ///2011.05.13-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -start
        ///1.정산년도 전체
        if rb_all.Checked =true then
          begin
            Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');
          end
        ///2.정산일자별 조회
        else if rb_date.Checked = true then
          begin
           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
          end
       ////3.정산년도 중간정산
        else if rb_mid.Checked =true then
          begin
           Sql.Add('   WHERE ADJMT_DT >=' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''0101''     ');
           Sql.Add('    and  ADJMT_DT < ' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''1231''     ');
          end ;
       ///2011.05.13-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -end

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');

           if (Trim(JOBTYPE1_CD) <> '') and (Trim(JOBTYPE1_CD) <> '6') then
             Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
        ///임상교수 및 촉탁제외
         if Trim(JOBTYPE1_CD)= '3' then
         begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
         end;
        ///임상교수 및 촉탁제외
        ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -start
         if  Trim(JOBTYPE1_CD)= '6' then
         begin
            Sql.add('   AND A.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'')    ');
         end;
        ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -end
           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');
           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
       End;
     END
//2.2007년,2008년 -end

//1.2005년,2006년 -start
   ELSE IF (Copy(Trim(ADJMT_DT),1,4) = '2005') or (Copy(Trim(ADJMT_DT),1,4) = '2006') THEN
    BEGIN
     With GB5410_2005R.CDSet1 Do
      Begin
         Sql.Clear;
         Sql.Add('   SELECT     A.*,                                  ');

         Sql.Add('            B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
         Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
         Sql.Add('    WHERE 1 = 1   ');
         if Trim(ID) <> '' then
            Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
         Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
         Sql.Add('    AND CARD_CLS = ''D0''  ');
         Sql.Add('    GROUP BY ID ) C        ');

        ///2011.05.13-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -start
         ///1.정산년도 전체
         if rb_all.Checked =true then
          begin
            Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');
          end
         ///2.정산일자별 조회
         else if rb_date.Checked = true then
          begin
           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
          end
         ////3.정산년도 중간정산
         else if rb_mid.Checked =true then
          begin
           Sql.Add('   WHERE ADJMT_DT >=' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''0101''     ');
           Sql.Add('    and  ADJMT_DT < ' + '''' + Copy(Trim(ADJMT_DT),1,4)+   ''' + ''1231''     ');
          end ;
        ///2011.05.13-정산년도 전체,정산일자별,정산년도 중간정산 별로 선택하여 조회되도록 변경   -end

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');

           if (Trim(JOBTYPE1_CD) <> '') and (Trim(JOBTYPE1_CD) <> '6') then
             Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
         ///임상교수 및 촉탁제외
          if Trim(JOBTYPE1_CD)= '3' then
          begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
          end;
         ///임상교수 및 촉탁제외
         ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -start
         if  Trim(JOBTYPE1_CD)= '6' then
          begin
            Sql.add('   AND A.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'')    ');
          end;
        ///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -end
           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');

           if Trim(Index_String) <> '' then
              Sql.Add('    ORDER BY ' + Index_String);

           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
      End;
    END;
//1.2005년,2006년 -end



    finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;
end;

procedure TGB5410S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB5410S.BitBtn1Click(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
   sDate, gJobtype: string;
   s_YMD, sOrder: string;
   s_RepDt: string;
begin
   try
      AdvExcel1.Connect;
      if not AdvExcel1.Connected then
      begin
         MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
         Exit;
      end;

      AdvExcel1.StartTable;
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      sDate := DateToStr2(dtp_Adj_Dt.Date);
      s_RepDt := DateToStr2(dtp_Rep_Dt.Date);
      gJobtype := JobType1Check(rg_Jobtype.ItemIndex);

     IF (Copy(sDate, 1, 4) >= '2012')  THEN
     BEGIN
          GB5410_2012R := TGB5410_2012R.Create(Application);
          CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
          with GB5410_2012R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                   for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
     END
     ELSE IF (Copy(sDate, 1, 4) = '2011')  THEN
     BEGIN
          GB5410_2011R := TGB5410_2011R.Create(Application);
          CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
          with GB5410_2011R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                   for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
     END
     ELSE IF (Copy(sDate, 1, 4) = '2010')  THEN
     BEGIN
          GB5410_2010R := TGB5410_2010R.Create(Application);
          CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
          with GB5410_2010R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                   for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
     END
     ELSE IF (Copy(sDate, 1, 4) = '2009')  THEN
     BEGIN
          GB5410_2009R := TGB5410_2009R.Create(Application);
          CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
          with GB5410_2009R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
     END
     ELSE IF(Copy(sDate, 1, 4) = '2007') or (Copy(sDate, 1, 4) = '2008') THEN
      BEGIN
          GB5410_2007R := TGB5410_2007R.Create(Application);
          CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
          with GB5410_2007R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
      END
    ELSE IF (Copy(sDate, 1, 4) = '2005') or (Copy(sDate, 1, 4) = '2006') THEN
    BEGIN
       GB5410_2005R := TGB5410_2005R.Create(Application);
       CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        with GB5410_2005R.CDSet1 do
          begin
             First;
             DisableControls;
             iRow := 1;
             Cnt := 1;

             for iCol := 0 to FieldCount - 1 do
             begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
               // Title
                   AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                   Inc(Cnt);
                end;
             end;
             iRow := 2;

             First;
             while not EOF do
             begin
                Cnt := 1;
                for iCol := 0 to FieldCount - 1 do
                begin
                   if (Fields[iCol].tag <> 0) then
                   begin
                      Continue;
                   end;

                   if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                   else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                      AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                         7, 7))
                   else
                      AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                   Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
             end;
          end; //with
    END;



   finally
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGB5410S.rb_allClick(Sender: TObject);
begin
 rb_date.Checked := false ;
 rb_mid.Checked := false ;
end;

procedure TGB5410S.rb_dateClick(Sender: TObject);
begin
 rb_all.Checked := false ;
 rb_mid.Checked := false ;
end;

procedure TGB5410S.rb_midClick(Sender: TObject);
begin
 rb_all.Checked := false ;
 rb_date.Checked := false ;

end;

end.

