unit Funcoes_String;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.ComCtrls, Vcl.ExtCtrls,
  System.StrUtils, System.Math, System.UITypes;

  function Desloca(Texto:String;Desloca:integer):String;
  function Capitalize(Frase: string): string;
  function PadR(Texto: string; Carac: string; Tamanho: integer): string;
  function PadL(Texto: string; Carac: string; Tamanho: integer): string;
  function PadRConcat(Texto: String; Carac: Char; Tamanho: Integer): String;
  function PadLConcat(Texto: String; Carac: Char; Tamanho: Integer): String;
  function ReplicarString(Str:string; Length:Word):string;
  function ProximoNumeroStr(Numero: string; TamanhoMax: Integer = -1):string;
  function MaiorNumeroStr(n1, n2: string):string;
  function UpperCaseAccent(const S: string): string;
  function LowerCaseAccent(const S: string): string;
  function CountSubstring(const Str, SubStr: String): Integer;
  function Tokenizer (Str: String; Separator: Char = ';'): TStringList; {quebra string em array, equivalente funзвo Explode(PHP)}
  function IncrementaString(str, incremento: String): String;
  function FontToStr(AFont: TFont): String;
  function FindTag(ASearch, ATagName, ATagOpen, ATagClose: String;
    ACloseSlash: String = ''; AFixedClose: String = ''): String;
  function AgruparListaComOR(var ALista: TStringList; const ACampo: String): String;
  function InverterString(const AText: string): string;
  function SomenteCaracteresValidos(AText: String; const ASubstChar: String = ''): String;
  function QuotedItems(AString: String; ASeparator: Char = ','): String;
  function LikeStr(const AString: String; AStartingWith: Boolean = False): String;
  function ExtractFileNameWOExt(AFileName: String): String;
  function FindTagEx(var AOffSet: Integer; ASearch, ATagName, ATagOpen,
    ATagClose: String; ACloseSlash: String = ''; AFixedClose: String = ''): String;
  function ReplaceString(AStr, AStrReplace: String; const APos, ALength: Integer; AIgnoreLength: Boolean = False): String;
  function CommaTextNames(var ALista: TStringList; ASeparador: String = ','): String;
  function CommaTextValues(var ALista: TStringList; ASeparador: String = ','): String;
  function RemoveAcentos(Texto: String):String;

implementation

function Capitalize(Frase: string): string;
var
  temp1: string;
  t: integer;
begin
  temp1 := EmptyStr;
  if Frase <> '' then
  begin
    temp1 := LowerCase(Frase);
    temp1[1] := UpperCase(temp1[1])[1];
    for t := 1 to Length(Frase) do
      if (temp1[t] = ' ') and (t < Length(temp1)) then
        temp1[t + 1] := UpperCase(temp1[t + 1])[1];
  end;
  Result := temp1;
end;

function Desloca(Texto:String;Desloca:integer):String;
var i,j:integer;
    s:string;
begin
  for i:=1 to length(Texto) do
     if (ord(Texto[i])<>0) then
     begin
        j:=ord(Texto[i])+Desloca;
        if (j>255) then
           j:=j-255
        else if j<1 then
           j:=255+j;
        s:=s+chr(j);
     end
     else
        s:=s+Texto[i];
  result:=s;
end;

function PadR(Texto: string; Carac: string; Tamanho: integer): string;
begin
  if Length(Texto) < Tamanho then
  begin
    while Length(Texto) < Tamanho do
       Texto := Texto + Carac;

    Result := Copy(Texto, 1, Tamanho);
  end
  else
    Result := Copy(Texto , 1, Tamanho);
end;

function PadL(Texto: string; Carac: string; Tamanho: integer): string;
begin
  if Length(Texto) < Tamanho then
  begin
    while Length(Texto) < Tamanho do
       Texto := Carac + Texto;

    Result := Copy(Texto, (Tamanho - Length(Texto)),Tamanho );
  end
  else
    Result := Copy(Texto , (Tamanho - Length(Texto)), Tamanho);
end;

function ProximoNumeroStr(Numero: string; TamanhoMax: Integer = -1):string;
var
  i: integer;
begin
  if Numero = '' then
    Numero := '1'
  else
  begin
    for i:=Length(Numero) downto 1 do
    begin
      if Numero[i]='9' then
        Numero[i]:='0'
      else
      begin
        Numero[i]:= Char(Integer(Numero[i])+1);
        Break;
      end;

      if (i=1) and (Numero[i]='0') then
        Numero := '1' + Numero;
    end;

    if TamanhoMax>0 then
      Numero := Copy(Numero, Length(Numero)-TamanhoMax, Length(Numero));
  end;

  Result := Numero;
end;

function MaiorNumeroStr(n1, n2: string):string;
var
  i: integer;
begin
  n1 := Trim(n1);
  n2 := Trim(n2);

  if Length(n1)>Length(n2) then
    Result := n1

  else if Length(n2)>Length(n1) then
    Result := n2

  else
  begin
    for i:=0 to Length(n1) do
    begin
      if Integer(n1[i]) > Integer(n2[i]) then
      begin
        Result := n1;
        break;
      end
      else if Integer(n2[i]) > Integer(n1[i]) then
      begin
        Result := n2;
        break;
      end
      else if i=Length(n1) then
        Result := n1;
    end;
  end;
end;

function UpperCaseAccent(const S: string): string;
var
  Ch: Char;
  L: Integer;
  Source, Dest: PChar;
begin
  L := Length(S);
  SetLength(Result, L);
  Source := Pointer(S);
  Dest := Pointer(Result);
  while L <> 0 do
  begin
    Ch := Source^;

    if (Ch >= 'a') and (Ch <= 'z') then
      Dec(Ch, 32)
    else
    begin
      case Ch of
        'б': Ch := 'Б';
        'а': Ch := 'А';
        'г': Ch := 'Г';
        'в': Ch := 'В';
        'д': Ch := 'Д';
        'й': Ch := 'Й';
        'и': Ch := 'И';
        'к': Ch := 'К';
        'л': Ch := 'Л';
        'н': Ch := 'Н';
        'м': Ch := 'М';
        'о': Ch := 'О';
        'п': Ch := 'П';
        'у': Ch := 'У';
        'т': Ch := 'Т';
        'х': Ch := 'Х';
        'ф': Ch := 'Ф';
        'ц': Ch := 'Ц';
        'ъ': Ch := 'Ъ';
        'щ': Ch := 'Щ';
        'ы': Ch := 'Ы';
        'ь': Ch := 'Ь';
        'з': Ch := 'З';
        'с': Ch := 'С';
      end;
    end;

    Dest^ := Ch;
    Inc(Source);
    Inc(Dest);
    Dec(L);
  end;
end;

function LowerCaseAccent(const S: string): string;
var
  Ch: Char;
  L: Integer;
  Source, Dest: PChar;
begin
  L := Length(S);
  SetLength(Result, L);
  Source := Pointer(S);
  Dest := Pointer(Result);
  while L <> 0 do
  begin
    Ch := Source^;

    if (Ch >= 'A') and (Ch <= 'Z') then
      Inc(Ch, 32)
    else
    begin
      case Ch of
        'Б': Ch := 'б';
        'А': Ch := 'а';
        'Г': Ch := 'г';
        'В': Ch := 'в';
        'Д': Ch := 'д';
        'Й': Ch := 'й';
        'И': Ch := 'и';
        'К': Ch := 'к';
        'Л': Ch := 'л';
        'Н': Ch := 'н';
        'М': Ch := 'м';
        'О': Ch := 'о';
        'П': Ch := 'п';
        'У': Ch := 'у';
        'Т': Ch := 'т';
        'Х': Ch := 'х';
        'Ф': Ch := 'ф';
        'Ц': Ch := 'ц';
        'Ъ': Ch := 'ъ';
        'Щ': Ch := 'щ';
        'Ы': Ch := 'ы';
        'Ь': Ch := 'ь';
        'З': Ch := 'з';
        'С': Ch := 'с';
      end;
    end;

    Dest^ := Ch;
    Inc(Source);
    Inc(Dest);
    Dec(L);
  end;
end;

function CountSubstring(const Str, SubStr: String): Integer;
begin
  if pos(Substr, Str) > 0 then
    Result:= 1 + CountSubstring(stringReplace(Str,SubStr,EmptyStr,[]),SubStr)
  else
  	Result:= 0;
end;

  function Tokenizer (Str: String; Separator: Char = ';'): TStringList; {quebra string em array, equivalente funзвo Explode(PHP)}
	begin
		Result:= TStringList.Create;
    ExtractStrings([Separator], [], PChar(Str), Result);
	end;

function IncrementaString(str, incremento: String): String;
var
  i: Integer;
  tstr, tinc, soma, resto: Byte;
begin
  Result := EmptyStr;

  if Length(str) > Length(incremento) then
    incremento := PadL(incremento,'0',Length(str))
  else
    str := PadL(str,'0',Length(incremento));

  resto := 0;
  for i := Length(str) downto 1 do
  begin
    tstr := StrToIntDef(str[i],0);
    tinc := StrToIntDef(incremento[i],0);
    soma := tstr + tinc + resto;

    Result := Result + IntToStr(soma + IfThen(soma > 9,-10));
    resto := IfThen(soma > 9,1);

    if (i=1) and (resto = 1) then
      Result := Result + '1';
  end;

  Result := ReverseString(Result);
end;

function PadRConcat(Texto: String; Carac: Char; Tamanho: Integer):string;
begin
  Result := Texto + ReplicarString(Carac, Tamanho - Length(Texto));
end;

function PadLConcat(Texto: String; Carac: Char; Tamanho: Integer):string;
begin
  Result := ReplicarString( Carac, Tamanho - Length(Texto)) + Texto;
end;

function ReplicarString(Str:string; Length:Word):string;
var
  i:Word;
begin
  Result := '';
  for i:=1 to Length do
    Result := Result + Str;
end;

function FontToStr(AFont: TFont): String;
{Converte fonte em string}
begin
  Result := Format('%s;%d;%d;%d;%d;%d;%s', [AFont.Name, AFont.Size,
  Integer(fsBold in AFont.Style), Integer(fsItalic in AFont.Style),
  Integer(fsUnderline in AFont.Style), Integer(fsStrikeOut in AFont.Style),
  ColorToString(AFont.Color)]);
end;

function FindTag(ASearch, ATagName, ATagOpen, ATagClose: String;
  ACloseSlash: String = ''; AFixedClose: String = ''): String;
var
  I, E: Integer;
  TagI, TagE: String;
begin
  TagI := ATagOpen + ATagName + ATagClose;
  TagE := IfThen(AFixedClose = EmptyStr, ATagOpen + ACloseSlash + ATagName + ATagClose, AFixedClose);

  I := Pos(TagI, ASearch) + Length(TagI);
  E := PosEx(TagE, ASearch, I);

  Result := Copy(ASearch, I, E - I);
end;

function AgruparListaComOR(var ALista: TStringList; const ACampo: String): String;
var
  Index: Integer;
begin
  Result := EmptyStr;
  if (ALista.Count = 1) then
    Result := Format('(%s = %s)', [ACampo, ALista[0]])
  else
  if (ALista.Count > 0) then
  begin
    Result := ACampo + ' IN (';

    for Index := 0 to Pred(ALista.Count) do
    begin
      if (Index mod 100 = 0) and (Index > 0) then
        Result := Result + Format(') OR %s %s IN (%s', [sLineBreak, ACampo, ALista[Index]])
      else
        Result := Result + IfThen(Index > 0, ',') + ALista[Index];
    end;

    Result := Result + ')';
  end;
end;

function InverterString(const AText: string): string;
var
  I: Integer;
  P: PChar;
begin
  SetLength(Result, Length(AText));
  P := PChar(Result);
  for I := Length(AText) downto 1 do
  begin
    P^ := AText[I];
    Inc(P);
  end;
end;

function SomenteCaracteresValidos(AText: String;
  const ASubstChar: String = ''): String;
var
  Index: Integer;
begin
  Result := EmptyStr;
  AText := RemoveAcentos(AText);
  for Index := 1 to Length(AText) do
  begin
    if (Ord(AText[Index]) in [48..57]) or
       (Ord(AText[Index]) in [65..90]) or
       (Ord(AText[Index]) in [97..122]) then
      Result := Result + AText[Index]
    else
      Result := Result + ASubstChar;
  end;
end;

function QuotedItems(AString: String; ASeparator: Char = ','): String;
var
  Index: Integer;
begin
  Result := EmptyStr;
  with Tokenizer(AString, ASeparator) do
  begin
    for Index := 0 to Pred(Count) do
      Result := Result + IfThen(Index > 0, ASeparator) + QuotedStr(Strings[Index]);
    Free;
  end;
end;

function LikeStr(const AString: String; AStartingWith: Boolean): String;
begin
  Result := QuotedStr(IfThen(not AStartingWith, '%') + AString + '%');
end;

function ExtractFileNameWOExt(AFileName: String): String;
begin
  Result := ExtractFileName(AFileName);
  Result := InverterString(Result);
  Delete(Result, 1, Pos('.', Result));
  Result := InverterString(Result);
end;

function FindTagEx(var AOffSet: Integer; ASearch, ATagName, ATagOpen,
  ATagClose: String; ACloseSlash: String = ''; AFixedClose: String = ''): String;
var
  I, E: Integer;
  TagI, TagE: String;
begin
  Result := EmptyStr;
  TagI := ATagOpen + ATagName + ATagClose;
  TagE := IfThen(AFixedClose = EmptyStr, ATagOpen + ACloseSlash + ATagName + ATagClose, AFixedClose);

  I := PosEx(TagI, ASearch, AOffSet);
  if (I > 0) then
  begin
    I := I + Length(TagI);
    E := PosEx(TagE, ASearch, I);

    Result := Copy(ASearch, I, E - I);
    AOffSet := I + Length(Result)+ Length(TagE) - 1;
  end
  else
    AOffSet := 0;
end;

function ReplaceString(AStr, AStrReplace: String; const APos, ALength: Integer;
  AIgnoreLength: Boolean = False): String;
begin
  Delete(AStr, APos, IfThen(AIgnoreLength, Length(AStrReplace), ALength));
  Insert(AStrReplace, AStr, APos);
  Result := AStr;
end;

function CommaTextNames(var ALista: TStringList; ASeparador: String = ','): String;
var
  i: Integer;
begin
  Result := EmptyStr;
  for i := 0 to Pred(ALista.Count) do
    Result := Result + IfThen(i > 0, ASeparador) + ALista.Names[i];
end;

function CommaTextValues(var ALista: TStringList; ASeparador: String = ','): String;
var
  i: Integer;
begin
  Result := EmptyStr;
  for i := 0 to Pred(ALista.Count) do
    Result := Result + IfThen(i > 0, ASeparador) + ALista.ValueFromIndex[i];
end;

function RemoveAcentos(Texto: String): String;
var
	I: Integer;
  NC: Char;
begin
	for I := 1 to Length(Texto) do
  begin
  	NC := Texto[I];
  	case NC of
    	'з' : NC := 'c';
      'З' : NC := 'C';
      'б', 'а', 'в', 'г' : NC := 'a';
      'Б', 'А', 'В', 'Г' : NC := 'A';
      'ъ', 'щ', 'ы' : NC := 'u';
      'Ъ', 'Щ', 'Ы' : NC := 'U';
      'у', 'т', 'ф', 'х' : NC := 'o';
      'У', 'Т', 'Ф', 'Х' : NC := 'O';
      'й', 'и', 'к' : NC := 'e';
      'Й', 'И', 'К' : NC := 'E';
      'н', 'м', 'о' : NC := 'i';
      'Н', 'М', 'О' : NC := 'I';
      'с' : NC := 'n';
      'С' : NC := 'N';
      '"': NC:= ' ';
      '`': NC:= ' ';
      ';': NC:= ' ';
      '#': NC:= ' ';
      '!': NC:= ' ';
      '@': NC:= ' ';
      '$': NC:= ' ';
      '%': NC:= ' ';
      '.': NC:= ' ';
      '&': NC:= ' ';
      '*': NC:= ' ';
      '(': NC:= ' ';
      ')': NC:= ' ';
      '-': NC:= ' ';
      '_': NC:= ' ';
      '=': NC:= ' ';
      '+': NC:= ' ';
      '/': NC:= ' ';
      '\': NC:= ' ';
      '|': NC:= ' ';
      '<': NC:= ' ';
      '>': NC:= ' ';
      ',': NC:= ' ';
      ':': NC:= ' ';
      '?': NC:= ' ';
      ']': NC:= ' ';
      '[': NC:= ' ';
      '{': NC:= ' ';
      '}': NC:= ' ';
      '''': NC:= ' ';
      'ґ': NC:= ' ';
      '~': NC:= ' ';
      '^': NC:= ' ';
      'є': NC:= ' ';
      'Є': NC:= ' ';
      '0': NC:= ' ';
      '1': NC:= ' ';
      '2': NC:= ' ';
      '3': NC:= ' ';
      '4': NC:= ' ';
      '5': NC:= ' ';
      '6': NC:= ' ';
      '7': NC:= ' ';
      '8': NC:= ' ';
      '9': NC:= ' ';
    end;
    Texto[I] := NC;
  end;
	RemoveAcentos := UpperCase(Texto);
end;

end.
