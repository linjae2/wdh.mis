unit uTableLayout2;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   QuickRpt,
   QRCtrls,
   ExtCtrls;

type
   TfrmTableLayout2 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRBand3: TQRBand;
      QRDBText1: TQRDBText;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      ColumnHeaderBand1: TQRBand;
      ChildBand3: TQRChildBand;
      QRExpr1: TQRExpr;
      qrlbl_remarks: TQRLabel;
      QRSysData2: TQRSysData;
      ChildBand1: TQRChildBand;
      QRLabel5: TQRLabel;
      QRLabel8: TQRLabel;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel9: TQRLabel;
      QRShape8: TQRShape;
      QRLabel10: TQRLabel;
      QRShape9: TQRShape;
      QRLabel11: TQRLabel;
      QRShape10: TQRShape;
      QRLabel12: TQRLabel;
      QRShape11: TQRShape;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRLabel4: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRSysData3: TQRSysData;
      qrlbl_seq: TQRLabel;
    qrlbl_comment: TQRLabel;
      procedure FormDestroy(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure QRBand3BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrlbl_seqPrint(sender: TObject; var Value: string);
   private
      { Private declarations }
      DetailCount: integer;
   public
      { Public declarations }
   end;

var
   frmTableLayout2: TfrmTableLayout2;

implementation
uses
   uMainForm,
   GCCommon;

{$R *.dfm}

procedure TfrmTableLayout2.FormDestroy(Sender: TObject);
begin
   frmTableLayout2 := nil;
end;

procedure TfrmTableLayout2.FormClose(Sender: TObject;
   var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TfrmTableLayout2.QRBand3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   lsRemarks, lsComment: string;
   row, row2, iHeight: integer;
begin
   lsRemarks := QuickRep1.DataSet.FieldByName('REMARKS').AsString;
   lsComment := QuickRep1.DataSet.FieldByName('COMMENT').AsString;

   qrlbl_remarks.Caption := WrapString(lsRemarks, 40, row);
   qrlbl_comment.Caption := WrapString(lsComment, 20, row2);

   inc(row);
   inc(row2);

   if row > row2 then
      iHeight := QRBand3.Height * row
   else
      iHeight := QRBand3.Height * row2;

   QRShape14.Height := iHeight;
   QRShape15.Height := iHeight;
   QRShape16.Height := iHeight;
   QRShape17.Height := iHeight;
   QRShape18.Height := iHeight;
   QRShape19.Height := iHeight;
   QRShape20.Height := iHeight;
   QRShape21.Height := iHeight;

end;

procedure TfrmTableLayout2.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   DetailCount := 0;
end;

procedure TfrmTableLayout2.qrlbl_seqPrint(sender: TObject;
   var Value: string);
begin
   inc(DetailCount);
   Value := intTostr(DetailCount);
end;

end.

