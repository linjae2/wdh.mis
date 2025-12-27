// 프로그램명 : 인물사진정보관리(GA1200S)
unit GA1200T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Jpeg,
   FileCtrl, StdCtrls, ExtCtrls, Buttons, Mask, ComCtrls, DBCtrls, Db,
   DBClient, ADODB, Variants, DBTables, Grids, BaseGrid, AdvGrid, AdvCGrid,
  AdvObj;

type
   TGA1200S = class(TForm)
      GroupBox2: TGroupBox;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label13: TLabel;
      Label12: TLabel;
      Label16: TLabel;
      ed_ID: TEdit;
      GroupBox1: TGroupBox;
      DirectoryListBox1: TDirectoryListBox;
      Image1: TImage;
      FileListBox1: TFileListBox;
      FilterComboBox1: TFilterComboBox;
      pn_NM: TPanel;
      pn_JUMIN: TPanel;
      pn_JOBTYPE: TPanel;
      pn_JIKMU: TPanel;
      pn_DEPT: TPanel;
      pn_INEDIT: TPanel;
      btn_SERACH: TBitBtn;
      pn_FILELST: TPanel;
      Label2: TLabel;
      Bevel1: TBevel;
      Bevel2: TBevel;
      pn_JIKUB: TPanel;
      DriveComboBox1: TDriveComboBox;
      bbt_delete: TBitBtn;
      ImageLoad: TButton;
      btn_SRVADD: TBitBtn;
      btn_IDPHBIGO: TBitBtn;
      btn_INALL: TBitBtn;
      lb_1: TLabel;
      Panel6: TPanel;
      Panel11: TPanel;
      CDSet1: TADOQuery;
      CDSet1Lu_DEPT_CD: TStringField;
      CDSet1Lu_JOBTYPE_CD: TStringField;
      CDSet1Lu_POSRK_CD: TStringField;
      CDSet1Lu_JOB_CD: TStringField;
      CDSet1ID: TStringField;
      CDSet1NM: TStringField;
      CDSet1SSN: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1JOB_CD: TStringField;
      CDSet1IN_DTE: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet2: TADOQuery;
      CDSet1COST_UNT_CD: TStringField;
      bbt_close: TBitBtn;
      btn_PREV: TBitBtn;
      btn_NEXT: TBitBtn;
      SaveDialog1: TSaveDialog;
      ADOQuery1: TADOQuery;
      Edit1: TEdit;
      BitBtn1: TBitBtn;
      Label1: TLabel;
      Button1: TButton;
      aQuery: TADOQuery;
      adv_1: TAdvColumnGrid;
      DTP1: TDateTimePicker;
      imgPicture: TImage;
      procedure DriveComboBox1Change(Sender: TObject);
      procedure DirectoryListBox1Change(Sender: TObject);
      procedure FileListBox1Click(Sender: TObject);
      procedure ImageLoadClick(Sender: TObject);
      procedure btn_INALLClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_closeClick(Sender: TObject);
      procedure btn_PREVClick(Sender: TObject);
      procedure btn_SRVADDClick(Sender: TObject);
      procedure btn_SERACHClick(Sender: TObject);
      procedure btn_NEXTClick(Sender: TObject);
      procedure btn_IDPHBIGOClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_IDChange(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure Button1Click(Sender: TObject);
   private
      { Private declarations }
      procedure JPEGtoBMP(Image1: TImage; const FileName: TFileName);
      procedure BMPtoJPEG(Image1: TImage; const FileName: TFileName);
      procedure CDSet2_Open_Procedure(ID: string);
      procedure DeletePicture(ID: String);
      function  IsExistPicture(ID: String):  Boolean;
      function  IsExistGAINSAMT(ID: String): Boolean;
   public
      { Public declarations }
   end;

var
   GA1200S: TGA1200S;
   sBatchCheck: string;

implementation

uses
   GADMCOT, mUtils   ;

{$R *.DFM}

procedure TGA1200S.FormShow(Sender: TObject);
begin
   Screen.Cursor := crHourGlass;
   FilterComboBox1.Filter := 'All files|*.gif;*.BMP;*.JPG';
   //------------------------------------------------------------------------
   // Description	: 인사뷰를 조회한다.
   // Relational Table: GAINSAMV
   //------------------------------------------------------------------------
   CDSet1.Active := False;
   CDSet1.Active := True;

   with GADMCOS do
   begin
      // 부서
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      // 직종
      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;

      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;

      // 직무
      CDSet009.Active := False;
      CDSet009.Active := True;
   end;

   if CDSet1.RecordCount < 1 then
   begin
      MessageDlg('Data가 없습니다.', mtWarning, [mbOk], 0);
      ed_ID.SetFocus;
      CDSet1.Active := False;
   end
   else
   begin
   end;

   Screen.Cursor := crDefault;

   ed_ID.SetFocus;

    With GADMCOS do
     begin
       CDSet_Sysdate.Active := False;
       CDSet_Sysdate.Active := True;

      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;
    if  GetUserIP ='192.168.2.202' then
       begin
        DTP1.Visible    :=true ;
        adv_1.Visible   :=true;
        Button1.Visible :=true ;
       end;
end;

procedure TGA1200S.DriveComboBox1Change(Sender: TObject);
begin
   DirectoryListBox1.Drive := DriveComboBox1.Drive;
end;

procedure TGA1200S.DirectoryListBox1Change(Sender: TObject);
begin
   FileListBox1.Directory := DirectoryListBox1.Directory;
end;

procedure TGA1200S.FileListBox1Click(Sender: TObject);
begin
   if FileListBox1.FileName = '.' then exit;

   if AnsiCompareText(ExtractFileExt(FileListBox1.FileName), '.jpg') = 0 then
      JPEGtoBMP(Image1, FileListBox1.FileName)
   else
      Image1.Picture.LoadFromFile(FileListBox1.FileName);
   pn_FILELST.Caption := FileListBox1.Items[FileListBox1.ItemIndex];
end;

procedure TGA1200S.ImageLoadClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then exit;
   if not IsExistPicture(Trim(CDSet1.FieldByName('ID').AsString)) then
   begin
      MessageDlg('저장할 사진 정보가 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;
   try
      Screen.Cursor := crHourGlass;
      SaveDialog1.FileName := Trim(CDSet1.FieldByName('ID').AsString);// + '.BMP';
      try
         if not SaveDialog1.Execute then
            exit;

            if SaveDialog1.FilterIndex = 1 then
               ImgPicture.Picture.SaveToFile(SaveDialog1.FileName)
            else
               BMPtoJPEG(ImgPicture, SaveDialog1.FileName);
            MessageDlg( SaveDialog1.FileName + '로 저장되었습니다.', mtInformation, [mbOk], 0);

      except
         MessageDlg('Download 중 Error발생 ', mtWarning, [mbOk], 0);
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1200S.btn_INALLClick(Sender: TObject);
var
   i, j, k: Integer;
   sGainSamt: string;
begin
   try
      if (FileListBox1.Items.count = 0) then
      begin
         MessageDlg('Image File이 존재하지 않습니다!', mtWarning, [mbOk], 0);
         sBatchCheck := '';
         Exit;
      end;

      Screen.Cursor := crHourGlass;

      k := 0;
      j := -1;
      for i := 0 to FileListBox1.Items.Count - 1 do
      begin
         inc(j);
         FileListBox1.ItemIndex := j;

         if AnsiCompareText(ExtractFileExt(FileListBox1.FileName), '.jpg') = 0 then
            JPEGtoBMP(Image1, FileListBox1.FileName)
         else
            Image1.Picture.LoadFromFile(FileListBox1.FileName);
         pn_FILELST.Caption := FileListBox1.Items[FileListBox1.ItemIndex];

         sGainSamt := Trim(Copy(ExtractFileName(FileListBox1.FileName), 1, Pos('.', ExtractFileName(FileListBox1.FileName))-1));
         if not IsExistGAINSAMT(sGainSamt) then Continue;
         if IsExistPicture(sGainSamt) then DeletePicture(sGainSamt);

         with CDSet2 do
         begin
            Close;
            SQL.Clear;
            SQL.Add('insert into GAPHOTOT');
            SQL.Add('(ID,PHOTO,EDIT_DTE,EDIT_ID)');
            SQL.Add('values(:ID,:PHOTO,:EDIT_DTE,:EDIT_ID)');
            Parameters.ParamByName('ID').Value       := sGainSamt;
            Parameters.ParamByName('EDIT_DTE').Value := DateToStr2(Date);
            Parameters.ParamByName('EDIT_ID').Value  := s_UserID;
            Parameters.ParamByName('PHOTO').Assign(self.Image1.Picture.Graphic);
            ExecSQL;
         end;

         inc(k);
      end;

      MessageDlg(IntToStr(k) + '건이 등록되었습니다.', mtWarning, [mbOk], 0);
      sBatchCheck := '';

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1200S.bbt_closeClick(Sender: TObject);
begin
   GA1200S.Close;
   GA1200S.Free;
end;

procedure TGA1200S.btn_PREVClick(Sender: TObject);
begin
   if CDSet1.BOF then
   begin
      MessageDlg('자료가 더이상 존재하지 않습니다!', mtWarning, [mbOk], 0);
      Exit;
   end;

   CDSet1.Prior;
   ed_ID.Text := CDSet1.FieldByName('ID').Value;

   btn_SERACHClick(Sender);
end;

procedure TGA1200S.btn_SRVADDClick(Sender: TObject);
var
   sString: string;
begin
   try
      Screen.Cursor := crHourGlass;

      if FileListBox1.ItemIndex < 0 then
      begin
         MessageDlg('Image File을 선택하세요!', mtWarning, [mbOk], 0);
         Exit;
      end;

      try

         if Length(pn_FILELST.Caption)  = 11  then
         begin
            sString := Copy(Trim(pn_FILELST.Caption), 1, 7);
         end
         else if Length(pn_FILELST.Caption)  = 10  then
         begin
            sString := Copy(Trim(pn_FILELST.Caption), 1, 6);
         end
         else if Length(pn_FILELST.Caption)  = 9  then
         begin
            sString := Copy(Trim(pn_FILELST.Caption), 1, 5);
         end
         else if Length(pn_FILELST.Caption)  < 9  then
         begin
            sString := Copy(Trim(pn_FILELST.Caption), 1, 3);
         end;

         if ed_ID.Text <> sString then
         begin
            ShowMessage('추가하려는 사진파일의 파일명과 개인번호는 같아야 합니다.');
            ed_ID.SetFocus;
            exit;
         end;

         ed_ID.Text := sString;

         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add(' DELETE FROM GAPHOTOT');
            sql.Add(' WHERE ID = ' + '''' + Trim(sString) + ''' ');
            ExecSql;
         end;
         with ADOQuery1 do
         begin
            SQL.Clear;
            SQL.Add('insert into GAPHOTOT');
            SQL.Add('(ID,PHOTO,EDIT_DTE,EDIT_ID)');
            SQL.Add('values(:ID,:PHOTO,:EDIT_DTE,:EDIT_ID)');
            Parameters.ParamByName('ID').Value := Trim(ed_ID.Text);
            Parameters.ParamByName('EDIT_DTE').Value := DateToStr2(Date);
            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            Parameters.ParamByName('PHOTO').Assign(self.Image1.Picture.Graphic);
            ExecSQL;
         end;
      except
         on E: Exception do
         begin
            ShowMessage('이미지 파일을 확인하시기 바랍니다.');
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
   btn_SERACHClick(nil);
end;

procedure TGA1200S.btn_SERACHClick(Sender: TObject);
var
   bFalse: Boolean;
begin
   pn_NM.Caption      := '';
   pn_JUMIN.Caption   := '';
   pn_JOBTYPE.Caption := '';
   pn_JIKUB.Caption   := '';
   pn_JIKMU.Caption   := '';
   pn_DEPT.Caption    := '';
   pn_INEDIT.Caption  := '';
   imgPicture.Picture := nil;

   if ed_ID.Text = '' then
   begin
      MessageDlg('개인번호를 입력하세요!', mtWarning, [mbOk], 0);
      Exit;
   end;

   bFalse := False;

   try
      Screen.Cursor := crHourGlass;

      CDSet1.First;
      while not CDSet1.EOF do
      begin
         if (Trim(CDSet1.FieldByName('ID').AsString) = Trim(ed_ID.Text)) then
         begin
            bFalse := True;
            Break;
         end;

         CDSet1.Next;
      end;
      if bFalse then
      begin
         //개인정보를 화면으로 출력한다.
         pn_NM.Caption     := CDSet1.FieldByName('NM').AsString;
         pn_JUMIN.Caption  := copy(CDSet1.FieldByName('SSN').AsString, 1, 6) + ' - ' +
                             copy(CDSet1.FieldByName('SSN').AsString, 7, 7);
         pn_JOBTYPE.Caption:= CDSet1.FieldByName('Lu_JOBTYPE_CD').AsString;
         pn_JIKUB.Caption  := CDSet1.FieldByName('Lu_POSRK_CD').AsString;
         pn_JIKMU.Caption  := CDSet1.FieldByName('Lu_JOB_CD').AsString;
         pn_DEPT.Caption   := CDSet1.FieldByName('Lu_DEPT_CD').AsString;
         pn_INEDIT.Caption := copy(CDSet1.FieldByName('IN_DTE').AsString, 1, 4) + '-'
                            + copy(CDSet1.FieldByName('IN_DTE').AsString, 5, 2) + '-'
                            + copy(CDSet1.FieldByName('IN_DTE').AsString, 7, 2);

         //사진정보를 Load한다.
         CDSet2_Open_Procedure(Trim(ed_ID.Text));
      end
      else
      begin
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1200S.CDSet2_Open_Procedure(ID: string);
begin
   imgPicture.Picture := nil;

   if Trim(ID) = '' then exit;

   with CDSet2 do
   begin
      Close;   
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAPHOTOT ');
      Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Open;

      if RecordCount <= 0 then exit;
      imgPicture.Picture.Assign(FieldByName('PHOTO'));
   end;
end;

procedure TGA1200S.DeletePicture(ID: String);
begin
   if Trim(ID) = '' then exit;

   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' DELETE  FROM GAPHOTOT ');
      Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
      ExecSQL;

   end;
end;

function  TGA1200S.IsExistPicture(ID: String): Boolean;
begin
   Result := False;
   if Trim(ID) = '' then exit;

   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAPHOTOT ');
      Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Open;

      Result := RecordCount > 0;
   end;
end;

function TGA1200S.IsExistGAINSAMT(ID: String): Boolean;
begin
   Result := False;
   if Trim(ID) = '' then exit;

   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAINSAMT ');
      Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Open;

      Result := RecordCount > 0;
   end;

end;


procedure TGA1200S.btn_NEXTClick(Sender: TObject);
begin
   if CDSet1.Eof then
   begin
      MessageDlg('자료가 더이상 존재하지 않습니다!', mtWarning, [mbOk], 0);
      Exit;
   end;

   CDSet1.Next;

   ed_ID.Text := CDSet1.FieldByName('ID').Value;

   btn_SERACHClick(Sender);
end;

procedure TGA1200S.btn_IDPHBIGOClick(Sender: TObject);
var
   i, j: integer;
   sCheck, sFileName: string;
begin
   sBatchCheck := 'X';

   if (FileListBox1.Items.count = 0) then
   begin
      MessageDlg('Image File이 존재하지 않습니다!', mtWarning, [mbOk], 0);
      sBatchCheck := '';
      Exit;
   end;

   j := -1;
   for i := 0 to FileListBox1.Items.Count - 1 do
   begin
      inc(j);
      FileListBox1.ItemIndex := j;
      sCheck := copy((FileListBox1.Items[FileListBox1.ItemIndex]), 6, 1);
      //Image File의 자리수를 비교 체크한다.
      if sCheck <> '.' then
      begin
         MessageDlg('인사 사진정보 Image File이 아닙니다' + #13
                  + 'List에서 제외합니다!', mtWarning, [mbOk], 0);
         FileListBox1.Items.Delete(FileListBox1.ItemIndex);
         j := j - 1;
         continue;
      end;

      sFileName := copy((FileListBox1.Items[FileListBox1.ItemIndex]), 1, 5);

   end;
end;

procedure TGA1200S.bbt_deleteClick(Sender: TObject);
begin
   if not CDSet1.Active then
   begin
      MessageDlg('사진 정보를 삭제할 사원을 조회후 "서버에서 삭제" 버튼을 클릭하세요', mtInformation, [mbOk], 0);
      exit;
   end;

   if (CDSet1.RecordCount < 0) or (not IsExistPicture(Trim(CDSet1.FieldByName('ID').AsString)))then
   begin
      MessageDlg('삭제할 사진 정보가 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   if MessageDlg(Format('%s(%s)사원의 사진정보를 삭제하시겠습니까? ', [CDSet1.FieldByName('NM').AsString,
                                                                       CDSet1.FieldByName('ID').AsString]),
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then

      exit;
   try
      DeletePicture(Trim(CDSet1.FieldByname('ID').asString));
   finally
      MessageDlg(Format('%s(%s)사원의 사진정보가 삭제되었습니다  ', [CDSet1.FieldByName('NM').AsString,
                                                                    CDSet1.FieldByName('ID').AsString]),
                 mtConfirmation, [mbOK], 0);
   end;
   CDSet2_Open_Procedure(Trim(CDSet1.FieldByname('ID').asString));

end;

procedure TGA1200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1200S := nil;
   Action := caFree;
end;

procedure TGA1200S.ed_IDChange(Sender: TObject);
begin
   if Length(ed_ID.Text) = 6 then
      btn_SERACH.OnClick(nil);
end;

procedure TGA1200S.BitBtn1Click(Sender: TObject);
var
   BlobField: TBlobField;
   BS: TBlobStream;
   MyFormat: Word;
   AData: THandle;
   APalette: HPALETTE;
begin
   Image1.Picture.SaveToClipboardFormat(MyFormat, AData, APalette);
   Image1.Picture.Bitmap.LoadFromClipboardFormat(MyFormat, AData, APalette);
   CDSet2.Insert;
   CDSet2.FieldByName('ID').value       := ed_ID.text;
   CDSet2.FieldByName('EDIT_DTE').Value := DateToStr2(Date);
   CDSet2.FieldByName('EDIT_ID').Value  := s_UserID;
   BlobField := TBlobField(CDSet2.FieldByName('PHOTO'));
   BS := TBlobStream(CDSet2.CreateBlobStream(BlobField, bmWrite));
   Image1.Picture.Bitmap.SaveToStream(BS);
   CDSet2.Post;
end;



procedure TGA1200S.Button1Click(Sender: TObject);
var
   i: integer;
begin
  begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   adv_1.Visible := True;


   adv_1.row:=0;
   adv_1.ClearNormalCells;
   adv_1.RowCount:=2;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.ID  , A.NM, substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7) SSN                                            ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''-''+substring(A.IN_DTE,5,2)+''-''+substring(A.IN_DTE,7,2)IN_DTE  ,A.PYSTEP       ');
          SQl.Add('       , substring(A.BLN_DTE,1,4)+''-''+substring(A.BLN_DTE,5,2)+''-''+substring(A.BLN_DTE,7,2)BLN_DTE              ');
          SQl.Add('      , substring(A.POSRK_DTE,1,4)+''-''+substring(A.POSRK_DTE,5,2)+''-''+substring(A.POSRK_DTE,7,2)POSRK_DTE       ');
          SQl.Add('  FROM GAINSAMT A,                                                                                                  ');
          SQl.Add('  (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D,                                                              ');
          SQl.Add(' (                                                                                                                  ');
          SQl.Add('   SELECT DD.* FROM GAAPOINT DD,                                                                                    ');
          SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                                    ');
          SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                              ');
          SQl.Add('     AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''  GROUP BY ID ) AA                                           ');
          SQl.Add('    WHERE B.ID = AA.ID                                                                                              ');
          SQl.Add('     AND B.DTE = AA.A_DTE                                                                                           ');
          SQl.Add('   GROUP BY B.ID) BB,                                                                                               ');
          SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                                    ');
          SQl.Add('   WHERE 1=1                                                                                                        ');
          SQl.Add('   AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                             ');
          SQl.Add('   GROUP BY A.ID ) CC                                                                                               ');
          SQl.Add('   WHERE 1=1                                                                                                        ');
          SQl.Add('   AND DD.ID = BB.ID                                                                                                ');
          SQl.Add('   AND DD.ID = CC.ID                                                                                                ');
          SQl.Add('   AND DD.SEQ = BB.BB_SEQ                                                                                           ');
          SQl.Add('   AND DD.DTE = CC.A_DTE                                                                                            ');
          SQl.Add('    ) K                                                                                                             ');
          SQl.Add('   WHERE 1=1                                                                                                        ');
          SQl.Add('   AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                          ');
          SQl.Add('   AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''  OR RTRIM(A.RET_DTE) IS NULL)                          ');
          SQl.Add('   AND A.ID NOT LIKE ''T%''                                                                                         ');
          SQl.Add('   AND A.ID NOT LIKE ''Y%''                                                                                         ');
          SQl.Add('   AND A.ID =K.ID                                                                                                   ');
          SQl.Add('   AND K.BLN_CD  = D.DEPT_CD                                                                                        ');
          SQl.Add('   AND K.JOBTYPE_CD in (''37'')/*,''52'')보건직 .간호원무직*/                                                        ');
          SQl.Add('GROUP BY A.ID  , A.NM, substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7)                                              ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''-''+substring(A.IN_DTE,5,2)+''-''+substring(A.IN_DTE,7,2)  ,A.PYSTEP             ');
          SQl.Add('       , substring(A.BLN_DTE,1,4)+''-''+substring(A.BLN_DTE,5,2)+''-''+substring(A.BLN_DTE,7,2)                     ');
          SQl.Add('       , substring(A.POSRK_DTE,1,4)+''-''+substring(A.POSRK_DTE,5,2)+''-''+substring(A.POSRK_DTE,7,2)               ');
         Open;

         first;

           If AQuery.RecordCount > 0 Then
           Repeat
              adv_1.RowCount:=adv_1.RowCount + 1;
              adv_1.Cells[0,adv_1.RowCount-2] := AQuery.Fields[0].AsString;
              adv_1.Cells[1,adv_1.RowCount-2] := AQuery.Fields[1].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
   end;

   for  i:=1 to adv_1.RowCount  do
     begin
      if adv_1.Cells[0,i] = '' then
         exit
      else
        CDSet2_Open_Procedure(Trim(adv_1.Cells[0,i]));

      try
        try
           ImgPicture.Picture.SaveToFile(Trim(CDSet2.FieldByName('ID').AsString) + '.jpg');
        except
           MessageDlg('Download 중 Error발생 ', mtWarning, [mbOk], 0);
        end;
      finally
      end;
   end;
   showmessage('저장완료!!!');
   exit ;
end;

procedure TGA1200S.JPEGtoBMP(Image1: TImage; const FileName: TFileName);
var
  jpeg: TJPEGImage;
begin
   jpeg := TJPEGImage.Create;
   try
      jpeg.CompressionQuality := 100;
      jpeg.LoadFromFile(FileName);
      Image1.Picture.Bitmap.Assign(jpeg);
   finally
      jpeg.Free;
   end;
end;

procedure TGA1200S.BMPtoJPEG(Image1: TImage; const FileName: TFileName);
var
  jpeg: TJPEGImage;
begin
   jpeg := TJPEGImage.Create;
   try
      jpeg.Assign(Image1.Picture.Graphic);
      jpeg.SaveToFile(FileName);
   finally
      jpeg.Free;
   end;
end;


end.

