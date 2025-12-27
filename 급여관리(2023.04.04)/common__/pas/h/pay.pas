unit pay;

interface
{*   급여용  include file   *}

{*   message function 분류 *}
const  ERROR         =          0;
const  WARNING       =          1;
const  SQL           =          2;
const  MSG           =          3;

const  FAILURE       =          0;
const  SUCCESS       =          1;
const  FALSE         =          0;
const  TRUE          =          1;
const  NO            =          0;
const  YES           =          1;

const  DATESIZE      =          8;    //*  date      length YYYYMMDD       */
const  TIMESIZE      =          6;    //*  time      length HHMISS         */
const  DATETIMESIZE  =          14;   //*  date&time length YYYYMMDDHHMISS */


function cut_10(x : Integer) : Integer;
function cut_10000(x : Integer) : Integer;
function cut_1000(x : Integer) : Integer;
function cut_100(x : Integer) : Integer;
function Ccut_10(x : Integer) : Integer;
function cut_10d(x : Double) : Double;

implementation

//절삭...
function cut_10(x : Integer) : Integer;
begin
  Result := x - (x mod 10);
end;

//절삭...
function cut_10d(x : Double) : Double;
begin
  Result := x - (Trunc(x) mod 10);
end;




function Ccut_10(x : Integer) : Integer;
begin
  Result := Trunc(x  / 10 * 10);
end;

function cut_10000(x : Integer) : Integer;
begin
  Result := x-(x mod 10000);
end;

function cut_1000(x : Integer) : Integer;
begin
  Result := x-(x mod 1000);
end;

function cut_100(x : Integer) : Integer;
begin
  Result := x-(x mod 100);
end;

end.
