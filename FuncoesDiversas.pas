unit FuncoesDiversas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, cxButtons,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  Data.DB, dxmdaset, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, FireDAC.Comp.Client, Vcl.Buttons, Registry,
  FireDAC.VCLUI.Wait, FireDAC.Comp.UI, Vcl.ComCtrls, Vcl.ExtCtrls, DateUtils, FireDAC.Comp.DataSet,
  System.Generics.Collections, Datasnap.DBClient, cxGridTableView, cxGridDBTableView, cxGrid;

  procedure fControlButtons(Op: Boolean; Frame: String = '');
  function  fZerosLeft(Str: String; Tam: Word): String;
  function  fIF(lCond: Boolean; vRet1,vRet2: Variant): Variant;
  procedure habdescomp (componentes: array of TWinControl; status: array of Boolean);
  function fCodDefault(Qry: TFDQuery; Chave, Tab: String; nInc: Integer; lZerosLeft: Boolean;
                       Condicao: String = ''; Tabela: TDataSet = nil; Edit: TCustomEdit = nil): String;
  procedure SetCamposSetEstComp (Qrys: array of TFDQuery; Componentes: array of TWinControl);
  function fWindowsDirectory: String;
  function fValidCNPF(Value: String): Boolean;
  function fValidCNPJ(Value: String): Boolean;
  function FormataCGCCPF(Value: String): String;
  function StrIndex(const S: string; const List: array of string): Integer;
  function fExtenso(nVal: Currency): String;
  function fExtInt999(nVal: Currency): String;
  function RemoveAcentos(Texto: String):String;
  function RemoveEspaco(Texto: String ):String;
  function fGetComputerName: String;
  procedure fInvisivelButtons;
  procedure fVisivelButtons (componentes: array of TWinControl; Visivel: array of Boolean);

implementation

procedure fControlButtons(Op: Boolean; Frame: String = '');
var
  nCount: Integer;
begin
  if (Screen.ActiveForm = nil) then Exit;

  if (Frame <> '') then
  begin
    with Screen.ActiveForm.FindComponent(Frame) do
      for nCount := 0 to ComponentCount-1 do
      begin
        if ((Components[nCount] is TBitBtn) or (Components[nCount] is TcxButton)) then
        begin
          if Components[nCount].Tag = 10 then        // Abilitado
            TBitBtn(Components[nCount]).Enabled := Op
          else if Components[nCount].Tag = 20 then   // Invisível
            TBitBtn(Components[nCount]).Visible := not Op
          else if Components[nCount].Tag = 30 then   // Não Abilitado
            TBitBtn(Components[nCount]).Enabled := not Op;
        end;
      end;
  end
  else
  begin
    with Screen.ActiveForm do
      for nCount := 0 to ComponentCount-1 do
      begin
        if ((Components[nCount] is TBitBtn) or (Components[nCount] is TcxButton)) then
        begin
          if Components[nCount].Tag = 10 then        // Abilitado
            TBitBtn(Components[nCount]).Enabled := Op
          else if Components[nCount].Tag = 20 then   // Invisível
            TBitBtn(Components[nCount]).Visible := not Op
          else if Components[nCount].Tag = 30 then   // Não Abilitado
            TBitBtn(Components[nCount]).Enabled := not Op
          else if Components[nCount].Tag = 40 then   // Visivel
            TBitBtn(Components[nCount]).Visible := Op;
        end;
      end;
  end;
end;

function fZerosLeft(Str: String; Tam: Word): String;
var
  nCount: Word;
begin
  Result := '';
  for nCount := 1 to Tam do
    Result := Result+'0';

  Result := Result+Trim(Str);
  Result := Copy(Result,(Length(Result)-Tam)+1,Tam);
end;

function fIF(lCond: Boolean; vRet1,vRet2: Variant): Variant;
begin
  if lCond then
    Result := vRet1
  else
    Result := vRet2
end;

procedure habdescomp(componentes: array of TWinControl;
  status: array of Boolean);
var i: integer;
begin
  for i := 0 to High(componentes) do
  begin
    componentes[i].Enabled := status[i];
  end;
end;

function fCodDefault(Qry: TFDQuery; Chave, Tab: String; nInc: Integer; lZerosLeft: Boolean;
                     Condicao: String = ''; Tabela: TDataSet = nil; Edit: TCustomEdit = nil): String;
begin
  with Qry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT MAX('+Chave+') AS '+Chave);
    SQL.Add('FROM '+Tab);

    if (Condicao <> '')then
      SQL.Add(' WHERE ' +Condicao);

    Open;

    if FieldByName(Chave).AsString <> '' then
    begin
      if lZerosLeft then
      begin
        if FieldByName(Chave).Size > 0 then
          Result := fZerosLeft(IntToStr(FieldByName(Chave).AsInteger+nInc),FieldByName(Chave).Size)
        else
          Result := IntToStr(FieldByName(Chave).AsInteger+nInc);
      end
      else
        Result := FieldByName(Chave).AsString;
    end
    else
    begin
      if lZerosLeft then
      begin
        if FieldByName(Chave).Size > 0 then
          Result := fZerosLeft('1',FieldByName(Chave).Size)
        else
          Result := '1';
      end
      else
        Result := '1';
    end;
    Close;
  end;
end;

procedure SetCamposSetEstComp (Qrys: array of TFDQuery; Componentes: array of TWinControl);
var
  I, X: Integer;
begin
  for I := 0 to High(Qrys)do
  begin
    for X := 0 to Qrys[I].FieldCount -1 do
      if Qrys[I].Fields[X].ReadOnly = True then
        Qrys[I].Fields[X].ReadOnly := False
      else
        Qrys[I].Fields[X].ReadOnly := True;
  end;

  for I := 0 to High(Componentes)do
  begin
    if (Componentes[I] is TEdit) Then
      if (Componentes[I] as TEdit).ReadOnly = True then
        (Componentes[I] as TEdit).ReadOnly := False
      else
        (Componentes[I] as TEdit).ReadOnly := True;
  end;
end;

function fWindowsDirectory: String;
var
  Buffer: Array[0..144] of Char;
begin
  GetWindowsDirectory(Buffer, 144);
  Result := StrPas(Buffer);
end;

function fValidCNPF(Value: String): Boolean;
var
  xx, nDig1, nDig2: SmallInt;
  sCgc: String;
  aDig: array[1..11] of Integer;
begin
  Result := True;
  sCgc   := '';

  FillChar(aDig,SizeOf(aDig),0);

  // Remove Qualquer Caracter Diferente de Números.
  for xx := 1 to Length(Value) do
    if (CharInSet(Value[xx], ['0'..'9'])) then
      sCgc := sCgc + Value[xx];

  // Completa com Zeros a Esquerda.
  if (sCgc = '') and (Value = '') then
  begin
    Exit;
  end
  else if (sCgc = '') and (Value <> '') then
  begin
    Result := False;
    Exit;
  end
  else if Length(sCgc) < 11 then
    sCgc := fZerosLeft(sCgc,11);

  // Calcula o Primeiro Dígito.
  for xx := 1 to 11 do
    aDig[xx] := StrToInt(sCgc[xx]);

  nDig1 := ((10 * aDig[01]) + (9 * aDig[02]) + (8 * aDig[03]) + (7 * aDig[04]) + (6 * aDig[05]) +
            (5  * aDig[06]) + (4 * aDig[07]) + (3 * aDig[08]) + (2 * aDig[09])) mod 11;

  if nDig1 < 2 then nDig1 := 0 else nDig1 := 11 - nDig1;

  // Calcula o Segundo Dígito.
  nDig2 := ((11 * aDig[01]) + (10 * aDig[02]) + (9 * aDig[03]) + (8 * aDig[04]) + (7 * aDig[05]) +
            (6  * aDig[06]) + (5  * aDig[07]) + (4 * aDig[08]) + (3 * aDig[09]) + (2 * nDig1)) mod 11;

  if nDig2 < 2 then nDig2 := 0 else nDig2 := 11 - nDig2;

  Result := (nDig1 = aDig[10]) and (nDig2 = aDig[11]);

  if Result = false then
    fValidCNPJ(Value);

end;

function fValidCNPJ(Value: String): Boolean;
var
  WCGCCALC: STRING;
  WSOMACGC: INTEGER;
  WSX1: SHORTINT;
  WCGCDIGT: INTEGER;
  sCgc: string;
  xx: SmallInt;
begin
  Result := True;

  sCgc   := '';

  // Remove Qualquer Caracter Diferente de Números.
  for xx := 1 to Length(Value) do
    if (CharInSet(Value[xx], ['0'..'9'])) then
      sCgc := sCgc + Value[xx];

  // Completa com Zeros a Esquerda.
  if (sCgc = '') and (Value = '') then
  begin
    Exit;
  end
  else if (sCgc = '') and (Value <> '') then
  begin
    Result := False;
    Exit;
  end
  else if Length(sCgc) < 14 then
    sCgc := fZerosLeft(sCgc,14);

  wcgccalc := copy(scgc,1,12);
  wsomacgc := 0;

  for wsx1 := 1 to 4 do
    wsomacgc := wsomacgc + strtoint(copy(wcgccalc, wsx1, 1)) * (6 - wsx1);

  for wsx1:= 1 to 8 do
    wsomacgc := wsomacgc + strtoint(copy(wcgccalc, wsx1 + 4, 1)) * (10 - wsx1);

  wcgcdigt := 11 - wsomacgc mod 11;

  if wcgcdigt in [10,11] then
  begin
    wcgccalc := wcgccalc + '0';
  end
  else
  begin
    wcgccalc := wcgccalc +  inttostr(wcgcdigt);
  end;

  wsomacgc := 0;

  for wsx1 := 1 to 5 do
    wsomacgc := wsomacgc + strtoint(copy(wcgccalc, wsx1, 1)) * (7 - wsx1);

  for wsx1 := 1 to 8 do
    wsomacgc := wsomacgc + strtoint(copy(wcgccalc, wsx1 + 5, 1)) * (10 - wsx1);

  wcgcdigt := 11 - wsomacgc mod 11;

  if wcgcdigt in [10,11] then
  begin
    wcgccalc := wcgccalc + '0';
  end
  else
  begin
    wcgccalc := wcgccalc +  inttostr(wcgcdigt);
  end;

  if scgc <> wcgccalc then
    raise Exception.Create('Este CPF/CGC não é válido');

end;

function FormataCGCCPF(Value: String): String;
var
  xx: SmallInt;
  sCgc, Aux: String;
begin
  sCgc := '';
  Aux  := '';

  // Remove Qualquer Caracter Diferente de Números.
  for xx := 1 to Length(Value) do
    if (CharInSet(Value[xx], ['0'..'9'])) then
      sCgc := sCgc + Value[xx];

  case Length(sCgc) of
    11: begin
          Aux := Copy(sCgc, 1, 3) + '.';
          Aux := Aux + Copy(sCgc, 4, 3) + '.';
          Aux := Aux + Copy(sCgc, 7, 3) + '-';
          Aux := Aux + Copy(sCgc, 10, 2);
        end;
    14: begin
          Aux := Copy(sCgc, 1, 2) + '.';
          Aux := Aux + Copy(sCgc, 3, 3) + '.';
          Aux := Aux + Copy(sCgc, 6, 3) + '/';
          Aux := Aux + Copy(sCgc, 9, 4) + '-';
          Aux := Aux + Copy(sCgc, 13, 2);
        end;
  end;
  Result := Aux;
end;

function StrIndex(const S: string; const List: array of string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := Low(List) to High(List) do
  begin
    if AnsiSameText(S, List[I]) then
    begin
      Result := I + 1;
      Break;
    end;
  end;
end;

function  fExtenso(nVal: Currency): String;
const _aPrs: Array[1..6,1..4] of String =
            (('Trilhão','Trilhões','1' ,'3'),
            ('Bilhão'  ,'Bilhões' ,'4' ,'3'),
            ('Milhão'  ,'Milhões' ,'7' ,'3'),
            ('Mil'     ,'Mil'     ,'10','3'),
            ('Real'    ,'Reais'   ,'13','3'),
            ('Centavo' ,'Centavos','17','2'));
var xx,nInc: Integer;
    _nSub: Currency;
    _aExt: TStringList;
    _cStr: String;
begin
  _cStr := '000000000000000000'+Trim(FormatFloat('#0.00',nVal));
  _cStr := Copy(_cStr,Length(_cStr) - 17,18);
  _aExt := TStringList.Create;
  nInc  := 0;

  Result := '';

  // Faz a leitura do str do valor numérico:
  for xx := 1 to 6 do begin
    if StrToCurr(Copy(_cStr,StrToInt(_aPrs[xx,3]),StrToInt(_aPrs[xx,4]))) > 0 then begin
      _nSub := StrToCurr(Copy(_cStr,StrToInt(_aPrs[xx,3]),StrToInt(_aPrs[xx,4])));
      nInc  := nInc + 1;

      _aExt.Add(fExtInt999(_nSub));

      if _nSub = 1 then         // Real para Reais.
      begin
        if (_aPrs[xx,1] = _aPrs[5,1]) and (nInc > 1) then
          _aExt.Add(_aPrs[xx,2])
        else
          _aExt.Add(_aPrs[xx,1]);
      end
      else
        _aExt.Add(_aPrs[xx,2]);

      if xx < 6 then // Checa se Adiciona uma ',' ou um 'e'
        if StrToCurr(Copy(_cStr,StrToInt(_aPrs[xx+1,3]),StrToInt(_aPrs[xx+1,4]))) > 0 then
          _aExt.Add( 'e')
        else
          _aExt.Add( ',');
    end;
  end;

  xx := nInc * 3;

  // Corrige o array do valor por extenso a ser montado:
  // Foi feita apenas uma leitura:

  if nInc = 1 then
  begin
    if _aExt[xx-2] = _aPrs[4,1] then
      // Um Mil Reais.
      // x Mil Reais.
      _aExt[xx-1] := _aPrs[5,2] + '.'
    else if (_aExt[xx-2] = _aPrs[1,1]) or (_aExt[xx-2] = _aPrs[1,2]) or
            (_aExt[xx-2] = _aPrs[2,1]) or (_aExt[xx-2] = _aPrs[2,2]) or
            (_aExt[xx-2] = _aPrs[3,1]) or (_aExt[xx-2] = _aPrs[3,2]) then
      // Mil  /Um Milhão/Bilhão ou Trilhão de Reais.
      // x Mil/x Milhões/Bilhões ou Trilhões de Reais.
      _aExt[xx-1] := ' de '+_aPrs[5,2] + '.';
  end
  else if nInc > 1 then         // Foi feita mais de uma leitura:
  begin
    if (_aExt[xx-5] = _aPrs[4,1] ) and
       ((_aExt[xx-2] = _aPrs[6,1]) or (_aExt[xx-2] = _aPrs[6,2])) then
      _aExt[xx-4] := _aPrs[5,2]
    else if (_aExt[xx-5] = _aPrs[ 1,1 ]) or (_aExt[xx-5] = _aPrs[ 1,2 ]) or
            (_aExt[xx-5] = _aPrs[ 2,1 ]) or (_aExt[xx-5] = _aPrs[ 2,2 ]) or
            (_aExt[xx-5] = _aPrs[ 3,1 ]) or (_aExt[xx-5] = _aPrs[ 3,2 ]) then
      _aExt[xx-4] := ' e ';  //' de '+_aPrs[5,2];

    if (_aExt[xx-2] = _aPrs[6,1]) or (_aExt[xx-2] = _aPrs[6,2]) then begin
      if _aExt[xx-4] = 'e' then
        _aExt[xx-4] := ' e'
      else
        _aExt[xx-4] := _aExt[xx-4] + ' e';
    end;
  end;

  // Monta a string com o valor por extenso contido no array montado:
  for nInc := 0 to _aExt.Count-1 do
    Result := Result+Trim(_aExt[nInc]) + ' ';

  if Copy(Trim(Result),Length(Trim(Result)),1) <> '.' then
    if Copy(Trim(Result),Length(Trim(Result)),1) = ',' then
      Result := Trim(Copy(Trim(Result),1,Length(Trim(Result))-1)) + '.'
    else
      Result := Result + '.';

  _aExt.Free;
end;

function  fExtInt999(nVal: Currency): String;
const _a1: Array[1..19] of String =
          ('Um',       'Dois',     'Três',   'Quatro',  'Cinco' ,
           'Seis',     'Sete',     'Oito',   'Nove',    'Dez'   ,
           'Onze',     'Doze',     'Treze',  'Quatorze','Quinze',
           'Dezesseis','Dezessete','Dezoito','Dezenove');

      _a2 : Array[1..8] of String =
          ('Vinte',   'Trinta', 'Quarenta','Cinqüenta',
           'Sessenta','Setenta','Oitenta', 'Noventa'  );

      _a3 : Array[1..9] of String =
          ('Cento',     'Duzentos',  'Trezentos', 'Quatrocentos','Quinhentos',
           'Seiscentos','Setecentos','Oitocentos','Novecentos');
var _n: Integer;
    _n1: Variant;
    _lE: Boolean;
begin
  _lE    := False;
  Result := '';

  if nVal = 100 then     // Exceção, 100:
  begin
    Result := 'Cem';
    nVal  := nVal - 100;
  end
  else if nVal > 100 then       // Centena:
  begin
    _n1    := Int(nVal / 100);
    _n     := _n1;
    nVal   := nVal - (_n * 100);
    Result := Result + _a3[_n];
    _lE    := nVal > 0;
  end;

  if nVal > 19 then begin         // Dezena:
    _n1  := Int(nVal / 10) - 1;
    _n   := _n1;
    nVal := nVal - (Int(nVal / 10) * 10);

    if _lE then
      Result := Result + ' e ';

    Result := Result + _a2[_n];
    _lE    := nVal > 0;
  end;

  if nVal > 0 then begin      // Unidade:
    if _lE then
      Result := Result + ' e ';

    _n1    := nVal;
    _n     := _n1;
    Result := Result + _a1[_n];
  end;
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
    	'ç' : NC := 'c';
      'Ç' : NC := 'C';
      'á', 'à', 'â', 'ã' : NC := 'a';
      'Á', 'À', 'Â', 'Ã' : NC := 'A';
      'ú', 'ù', 'û' : NC := 'u';
      'Ú', 'Ù', 'Û' : NC := 'U';
      'ó', 'ò', 'ô', 'õ' : NC := 'o';
      'Ó', 'Ò', 'Ô', 'Õ' : NC := 'O';
      'é', 'è', 'ê' : NC := 'e';
      'É', 'È', 'Ê' : NC := 'E';
      'í', 'ì', 'î' : NC := 'i';
      'Í', 'Ì', 'Î' : NC := 'I';
      'ñ' : NC := 'n';
      'Ñ' : NC := 'N';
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
      '´': NC:= ' ';
      '~': NC:= ' ';
      '^': NC:= ' ';
      'º': NC:= ' ';
      'ª': NC:= ' ';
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

function RemoveEspaco(Texto: String): String;
begin
	while(Pos(' ', Texto)>0 )do
  	Delete(Texto, Pos(' ', Texto),1);

	Result:=Texto;
end;


function fGetComputerName: String;
var
  Buffer: Array[0..255] of Char;
  I: DWord;
  Aux: String;
begin
  I := SizeOf(Buffer);
  GetComputerName(Buffer, I);

  Aux := Copy(StrPas(Buffer), 1, 1);
  Aux := Aux + Copy(StrPas(Buffer), I, 1);

  Result := Aux;
end;
function CalculaIdade(DataIni, DataFim: TDateTime): String;
var
  qtdDias, qtdMeses, qtdAnos: Integer;
  strDias, strMeses, strAnos: String;
  dataAuxiliar: TDate;
begin
  qtdAnos  := 0;

  qtdMeses := MonthsBetween(DataIni, IncDay(DataFim));

  if qtdMeses = 0 then
    qtdDias := DaysBetween(DataIni, DataFim)
  else
  begin
    dataAuxiliar := IncMonth(DataIni, qtdMeses);
    qtdDias := DaysBetween(dataAuxiliar, DataFim);
  end;

  if qtdMeses >= 12 then
  begin
    qtdAnos  := Trunc(qtdMeses / 12);
    qtdMeses := qtdMeses - (qtdAnos * 12);
  end;

  if qtdMeses = 1 then
    strMeses := '1 mês'
  else
  if qtdMeses <> 0 then
    strMeses := Format('%d meses', [qtdMeses]);

  if qtdAnos = 1 then
    strAnos := '1 ano'
  else
  if qtdAnos <> 0 then
    strAnos := Format('%d anos', [qtdAnos]);

  if qtdDias = 1 then
    strDias := '1 dia'
  else
  if qtdDias <> 0 then
    strDias := Format('%d dias', [qtdDias]);

  if qtdAnos <> 0 then
    Result := strAnos;

  if qtdMeses <> 0 then
    Result := Result + ' ' + strMeses;

  if qtdDias <> 0 then
    Result := Result + ' ' + strDias;
end;

procedure fInvisivelButtons;
var
  nCount: Integer;
begin
  if (Screen.ActiveForm = nil) then Exit;

  with Screen.ActiveForm do
    for nCount := 0 to ComponentCount-1 do
    begin
      if ((Components[nCount] is TBitBtn) or (Components[nCount] is TcxButton)) then
          TBitBtn(Components[nCount]).Visible := False;
    end;
end;

procedure fVisivelButtons (componentes: array of TWinControl; Visivel: array of Boolean);
var i: integer;
begin
  for i := 0 to High(componentes) do
  begin
    componentes[i].Visible := Visivel[i];
  end;
end;

end.
