{|----------------------------------------------------------------------
 | Library:     DelForEx7
 |
 | Author:      Egbert van Nes
 |
 | Description: The library generating the expert dll
 |              to be used with Delphi 7
 |              Compile with packages to save memory
 |              (it needs Delphi anyway)
 |              The engine of the formatter is in a separate dll
 |              of which the source code is not free
 |
 | Copyright (c) 2000  Egbert van Nes
 |   All rights reserved
 |   Disclaimer and licence notes: see license.txt
 |
 |----------------------------------------------------------------------
}
library DelForEx9;


{$IFNDEF Ver170}
Compile This Expert Only with Delphi 9(D2005)
{$ENDIF}

uses
  DelForExReg in 'DelForExReg.pas',
  DelForExpert in 'DelForExpert.pas',
  OTAUtils in 'OTAUtils.pas',
  MyIDEStream in 'MyIDEStream.pas';

{$E dll}

end.

