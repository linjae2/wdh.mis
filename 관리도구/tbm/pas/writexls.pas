{****************************************************************}
{ TQryExcel 1.0 for Delphi 6 by 정재홍                           }
{ E-mail: nilriri2@hotmail.com                                   }
{ Programming by 정재홍,  2003.02.14                             }
{****************************************************************}
unit writexls;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs , ComCtrls,
  DBTables, DBGrids, Gauges, DB, ADODB, Variants {$ifdef VER90} ,OLEAuto {$else} , ComObj, OleCtrls {$endif};

type
  TXlsWriter = class(TComponent)
  private
    Procedure XlsBeginStream(XlsStream: TStream; const BuildNumber: Word);
    Procedure XlsEndStream(XlsStream: TStream);
    Procedure XlsWriteCell(XlsStream: TStream; const ACol, ARow: Word; const AValue: Integer);OverLoad;
    Procedure XlsWriteCell(XlsStream: TStream; const ACol, ARow: Word; const AValue: Double);OverLoad;
    Procedure XlsWriteCell(XlsStream: TStream; const ACol, ARow: Word; const AValue: String);OverLoad;
  protected
  public
    Constructor Create ( AOwner : TComponent ); override;
    Destructor  Destroy; override;
    Procedure ExcelWrite(const Qry: TADOQuery; Gauge_Process: TGauge; FileName: String);OverLoad;
    Procedure ExcelWrite(const SP: TADOStoredProc; Gauge_Process: TGauge; FileName: String);OverLoad;
    Procedure ExcelWrite(const SrcData: TListView; Gauge_Process: TGauge; FileName: String);OverLoad;
  end;

Procedure Register;

implementation

var
    CXlsBof: array[0..5] of Word = ($809, 8, 00, $10, 0, 0);
    CXlsEof: array[0..1] of Word = ($0A, 00);
    CXlsLabel: array[0..5] of Word = ($204, 0, 0, 0, 0, 0);
    CXlsNumber: array[0..4] of Word = ($203, 14, 0, 0, 0);
    CXlsRk: array[0..4] of Word = ($27E, 10, 0, 0, 0);

Constructor TXlsWriter.Create ( AOwner : TComponent );
begin
  inherited Create( AOwner );
end;

Destructor TXlsWriter.Destroy;
begin
  inherited Destroy;
end;

Procedure TXlsWriter.XlsBeginStream(XlsStream: TStream; const BuildNumber: Word);
begin
    CXlsBof[4] := BuildNumber;
    XlsStream.WriteBuffer(CXlsBof, SizeOf(CXlsBof));
end;

Procedure TXlsWriter.XlsEndStream(XlsStream: TStream);
begin
    XlsStream.WriteBuffer(CXlsEof, SizeOf(CXlsEof));
end;

Procedure TXlsWriter.XlsWriteCell(XlsStream: TStream; const ACol, ARow: Word; const AValue: Integer);
var
    V: Integer;
begin
    CXlsRk[2] := ARow;
    CXlsRk[3] := ACol;
    XlsStream.WriteBuffer(CXlsRk, SizeOf(CXlsRk));
    V := (AValue shl 2) or 2;
    XlsStream.WriteBuffer(V, 4);
end;

Procedure TXlsWriter.XlsWriteCell(XlsStream: TStream; const ACol, ARow: Word; const AValue: Double);
begin
    CXlsNumber[2] := ARow;
    CXlsNumber[3] := ACol;
    XlsStream.WriteBuffer(CXlsNumber, SizeOf(CXlsNumber));
    XlsStream.WriteBuffer(AValue, 8);
end;

Procedure TXlsWriter.XlsWriteCell(XlsStream: TStream; const ACol, ARow: Word; const AValue: string);
var
    L: Word;
begin
    L := Length(AValue);
    CXlsLabel[1] := 8 + L;
    CXlsLabel[2] := ARow;
    CXlsLabel[3] := ACol;
    CXlsLabel[5] := L;
    XlsStream.WriteBuffer(CXlsLabel, SizeOf(CXlsLabel));
    XlsStream.WriteBuffer(Pointer(AValue)^, L);
end;

Procedure TXlsWriter.ExcelWrite(const SP: TADOStoredProc; Gauge_Process: TGauge; FileName: String);
var
    FStream: TFileStream;
    Col, Row, Cnt: LongInt;
    Cell: String;
begin
    FStream := TFileStream.Create(FileName, fmCreate);
    try
        Gauge_Process.Visible := True;
        XlsBeginStream(FStream, 0);
        with SP do
        begin
          for Col := 0 to Fields.Count - 1 do
          begin
            Cell := Fields[ Col ].DisplayLabel;
            XlsWriteCell(FStream, Col+1, 0, Cell);
          end;

          Cnt := 0;
          for Row := 0 to RecordCount - 1 do
          begin

            Cell := intTostr(row + 1);
            XlsWriteCell(FStream, 0, Row+1, Cell);
            for Col := 0 to Fields.Count - 1 do
            begin
              Cell := Fields[Col].AsString;
              XlsWriteCell(FStream, Col+1, Row+1, Cell);
            end;

            Inc( Cnt );
            if Assigned(Gauge_Process) then  {Guage를 사용할 때}
            begin
              Gauge_Process.Progress := (Cnt * 100) div Fields.Count;
              Application.ProcessMessages;
            end;
            Next;

          end;
        end; // with
        XlsEndStream(FStream);
    finally
        FStream.Free;
        Gauge_Process.Progress := 0;
    end;
end;

Procedure TXlsWriter.ExcelWrite(const Qry: TADOQuery; Gauge_Process: TGauge; FileName: String);
var
    FStream: TFileStream;
    Col, Row, Cnt: LongInt;
    Cell: String;
begin
    FStream := TFileStream.Create(FileName, fmCreate);
    try
        Gauge_Process.Visible := True;
        XlsBeginStream(FStream, 0);
        with Qry do
        begin
          for Col := 0 to Fields.Count - 1 do
          begin
            Cell := Fields[ Col ].DisplayLabel;
            XlsWriteCell(FStream, Col+1, 0, Cell);
          end;

          Cnt := 0;
          for Row := 0 to RecordCount - 1 do
          begin

            Cell := intTostr(row + 1);
            XlsWriteCell(FStream, 0, Row+1, Cell);
            for Col := 0 to Fields.Count - 1 do
            begin
              Cell := Fields[Col].AsString;
              XlsWriteCell(FStream, Col+1, Row+1, Cell);
            end;

            Inc( Cnt );
            if Assigned(Gauge_Process) then  {Guage를 사용할 때}
            begin
              Gauge_Process.Progress := (Cnt * 100) div Fields.Count;
              Application.ProcessMessages;
            end;
            Next;

          end;
        end; // with
        XlsEndStream(FStream);
    finally
        FStream.Free;
        Gauge_Process.Progress := 0;
    end;
end;

Procedure TXlsWriter.ExcelWrite(const SrcData: TListView; Gauge_Process: TGauge; FileName: String);
var
    FStream: TFileStream;
    Col, Row, Cnt: LongInt;
    Cell: String;
begin
    FStream := TFileStream.Create(FileName, fmCreate);
    try
        Gauge_Process.Visible := True;
        XlsBeginStream(FStream, 0);
        with SrcData do
        begin
          for Col := 0 to Columns.Count - 1 do
          begin
            Cell := Columns.Items[Col].Caption;
            XlsWriteCell(FStream, Col, 0, Cell);
          end;

          Cnt := 0;
          for Row := 0 to Items.Count - 1 do
          begin
          
            Cell := Items[Row].Caption;
            XlsWriteCell(FStream, 0, Row+1, Cell);

            for Col := 0 to Items[Row].SubItems.Count - 1 do
            begin
              Cell := Items[Row].SubItems.Strings[Col];
              XlsWriteCell(FStream, Col+1, Row+1, Cell);
            end;
            Inc( Cnt );
            if Assigned(Gauge_Process) then  {Guage를 사용할 때}
            begin
              Gauge_Process.Progress := (Cnt * 100) div Items.Count;
              Application.ProcessMessages;
            end;
          end;
        end;
        XlsEndStream(FStream);
    finally
        FStream.Free;
        Gauge_Process.Progress := 0;
    end;
end;

Procedure Register;
begin
  RegisterComponents('STANDARD', [TXlsWriter]);
end;

end.
