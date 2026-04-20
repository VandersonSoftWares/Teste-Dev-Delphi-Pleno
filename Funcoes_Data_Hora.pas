unit Funcoes_Data_Hora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.ComCtrls, Vcl.ExtCtrls,
  System.StrUtils, System.Math, System.DateUtils, Funcoes_String;

const
  Meses: array [1..12] of String = ('Janeiro','Fevereiro','Março','Abril','Maio','Junho',
                                      'Julho','Agosto','Setembro','Outubro','Novembro','Dezembro');

  Semana: Array [1..7] of String = ('Domingo', 'Segunda-Feira', 'Terça-Feira',
                                      'Quarta-Feira','Quinta-Feira','Sexta-Feira', 'Sábado');

  function DataVazia(Data: string; BlanksChar: Char = ' '): Boolean;
  function UltimoDiadoMes(Data: TDateTime): TDateTime; overload;
  function PrimeiroDiadoMes(Data: TDateTime): TDateTime; overload;
  function ValidarData(Data: string): Boolean;
  function DiaDaSemana(Data: TDateTime): string;
  function NomeDoMes(Mes: Integer; D13: Boolean = true): string;
  function YearBetween(DataInic, DataFinal: TDateTime): integer;
  function MesAnterior(Data: TDateTime): TDateTime;
  procedure ParcelarData(DataInicial: TDateTime; Parcelas: Integer; var ListaDeDatas: TStringList);
  function NextDate(xData: TDateTime; xDia: Integer; xMeses: Integer = 1): TDateTime;
  function AnoBissexto(Data : TDateTime) : Boolean;
  function AnoBissextoEntreDatas(Inicio,Fim : TDateTime) : Boolean;
  function Dias360(Des,Has: TDateTime): Integer;
  function SecondsToTimeString(Seconds: Int64): String;
  function NoSeparatorDateToDateTime(const AFormat: String; ADate: String): TDateTime;
  function TryNoSeparatorDate(const AFormat: String; ADate: String): Boolean;
  function StrDateToDateTime(const ADate: String; const AFormat: String = 'dd/mm/yyyy hh:nn:ss';
    const ADateSeparator: Char = '/'; const ATimeSeparator: Char = ':'): TDateTime;
  function DateBetween(const AInitialDate, AFinalDate, ADate: TDateTime): Boolean;
  function DiasConcomitantes(ADataIni, ADataFim, APeriodoIni, AperiodoFim : TDateTime): Integer;
  //Funções de Hora
  function AjustarHorario(Const pData:TDateTime;const pHora:Integer = 0;const pMinuto : Integer = 0;
    const pSegundo: Integer = 0; const pMiliSec:Integer = 0):TDateTime;
  function Horas(Tempo: Longint): Integer;
  function Minutos(Tempo: LongInt): Integer;
  function HoursToMin(AHours: string): integer;
  function MinToTime(AMin: Integer): TTime;
  function TimeToMin(ATime: TTime): Integer;

implementation

function AnoBissexto(Data: TDateTime): Boolean;
var
  Ano: Integer;
begin
  Ano := DayOf(Data);
  Result := IsLeapYear(Ano);
end;

function AnoBissextoEntreDatas(Inicio,Fim : TDateTime) : Boolean;
var
  AuxInicio,AuxFim: TDateTime;
begin
  AuxInicio := Inicio;
  AuxFim    := Fim;
  Result    := False;

  if Inicio > Fim then
  begin
   AuxInicio := Fim;
   AuxFim:= Inicio;
  end;

  while (AuxInicio < AuxFim) do
  begin
    if AnoBissexto(AuxInicio) then
    begin
      Result := True;
      Break;
    end;
    AuxInicio := IncYear(AuxInicio);
  end;
end;

function NextDate(xData: TDateTime; xDia: Integer; xMeses: Integer = 1): TDateTime;
var Data: TDateTime;
  Dia, Meses: integer;
begin
  Data := IncMonth(xData, xMeses);
  Meses := MonthOf(Data);
  if Meses = 2 then
  begin
    if IsLeapYear(YearOf(Data)) then
      Dia := Min(xDia, 29)
    else
      Dia := Min(xDia, 28);
  end
  else if (Meses in [4, 6, 9, 11]) then
    Dia := min(xDia, 30)
  else
    Dia := min(xDia, 31);
  result := strtodate(inttostr(Dia) + '/' + inttostr(MonthOf(Data)) + '/'
    + inttostr(YearOf(data)));
end;

procedure ParcelarData(DataInicial: TDateTime; Parcelas: Integer; var ListaDeDatas: TStringList);
var i: Integer;
begin
  ListadeDatas.Clear;

  for i := 0 to Parcelas - 1 do
    ListadeDatas.Add(FormatDateTime('dd/mm/yyyy', IncMonth(DataInicial, i)));
end;

function MesAnterior(Data: TDateTime): TDateTime;
var
  Year, Month, Day: Word;
begin
  DecodeDate(Data, Year, Month, Day);

  Day := 1;

  if Month > 1 then Dec(Month)
  else
  begin
    Dec(Year);
    Month := 12;
  end;

  Result := EncodeDate(Year, Month, Day);
end;

function YearBetween(DataInic, DataFinal: TDateTime): integer;
begin
  Result := YearBetween(DataInic, DataFinal);
end;

function NomeDoMes(Mes: Integer; D13: Boolean = true): string;
begin
  if (Mes > 0) and (Mes < 13) then
    result := Meses[Mes]
  else
  if (Mes = 13) and (D13) then
    Result := '13º Salário'
  else
    Result := '';
end;

function DiaDaSemana(Data: TDateTime): string;
var
  DiaSem: Word;
begin
  DiaSem := DayOfWeek(Data);
  Result := Semana[DiaSem];
end;

function ValidarData(Data: string): Boolean;
var
  TxtData, TxtAno: string;
  L1: Integer;
begin
  TxtData := '';

  for L1 := 1 to Length(Data) do if Data[L1] <> ' ' then
      TxtData := TxtData + Data[L1];

  TxtAno := '';

  for L1 := Length(TxtData) downto 1 do
    if TxtData[L1] <> '/' then TxtAno := TxtAno + TxtData[L1] else break;

  if Length(TxtAno) > 3 then
  try
    StrToDate(Data);
    Result := True;
  except
    Result := False;
  end
  else Result := False;
end;

function PrimeiroDiadoMes(Data: TDateTime): TDateTime;
begin
  Result := StartOfTheMonth(Data);
end;

function UltimoDiadoMes(Data: TDateTime): TDateTime;
begin
  Result := EndOfTheMonth(Data);
end;

function DataVazia(Data: string; BlanksChar: Char = ' '): Boolean;
begin
  StringReplace(Data, ':', '', [rfReplaceall]);
  StringReplace(Data, '/', '', [rfReplaceall]);
  StringReplace(Data, '.', '', [rfReplaceall]);

  Result := (Trim(Data) <> '');
end;

function Dias360(Des,Has: TDateTime): Integer;
var
  dd,dm,dh,da, diaDes, diaHas: Integer;
begin
  if DayOf(Des) = 31 then
    Des := IncDay(Des, -1);

  if DayOf(Has) = 31 then
    Has := IncDay(Has, -1);

  if (MonthOf(Des) = 2) and (DayOf(Des) > 27) then
    diaDes := 30
  else
    diaDes := DayOf(Des);

  if (MonthOf(Has) = 2) and (DayOf(Has) > 27) then
    diaHas := 30
  else
    diaHas := DayOf(Has);

  if Abs(YearOf(Has)-YearOf(Des)) = 0 then
  begin
    dd     := 30 - diaDes;
    dm     := (Abs(MonthOf(Des)-MonthOf(Has))-1)*30;
    dh     := diaHas;
    Result := dd + dm + dh;
  end
  else
  begin
    da     := Abs(YearOf(Has)-YearOf(Des)-1)*360;
    dd     := 360 - MonthOf(Des)*30;
    dm     := (MonthOf(Has)-1)*30 + diaHas;
    dh     := 30 - diaDes;
    Result := da + dd + dm + dh;
  end;
end;

function SecondsToTimeString(Seconds: Int64): String;
const
  divisors: array [0..5] of Int64 = (SecsPerDay * 365, SecsPerDay * 31, SecsPerDay, SecsPerMin * 60, SecsPerMin, 1);
  itemNames: array[0..5] of String = ('a', 'm', 'd', 'h', 'm', 's');
var
  resCount: Integer;
  Index: Integer;
  Time, resTime: Int64;
begin
  Result := EmptyStr;
  resCount := 0;
  Time := Seconds;
  for Index := Low(divisors) to High(divisors) do
  begin
    resTime := Time div divisors[Index];
    if (resTime > 0) then
    begin
      if (resCount > 0) then
        Result := Result + ' ';
      Result := Result + IntToStr(ResTime) + itemNames[Index];
      Inc(resCount);
      if resCount > 1 then
        Break;
      Time := Time mod divisors[Index];
    end;
  end;
end;

function NoSeparatorDateToDateTime(const AFormat: String; ADate: String): TDateTime;
var
  FS: TFormatSettings;
  Index: Integer;
begin
  FS.DateSeparator := '.';
  FS.TimeSeparator := ':';

  FS.ShortDateFormat := LikeStr(AFormat);
  FS.ShortTimeFormat := LikeStr(AFormat);

  for Index := 1 to Length(AFormat) do
  begin
    if (AFormat[Index] = '.') then
      Insert('.', ADate, Index);
    if (AFormat[Index] = ':') then
      Insert(':', ADate, Index);
  end;

  TryStrToDateTime(ADate, Result, FS);
end;

function TryNoSeparatorDate(const AFormat: String; ADate: String): Boolean;
var
  ATmpDate: TDateTime;
begin
  ATmpDate := NoSeparatorDateToDateTime(AFormat, ADate);
  Result := TryStrToDateTime(FormatDateTime('dd/mm/yyyy hh:nn:ss', ATmpDate), ATmpDate);
end;

function StrDateToDateTime(const ADate: String; const AFormat: String = 'dd/mm/yyyy hh:nn:ss';
  const ADateSeparator: Char = '/'; const ATimeSeparator: Char = ':'): TDateTime;
var
  FormatSettings: TFormatSettings;
begin
  FormatSettings.DateSeparator := ADateSeparator;
  FormatSettings.TimeSeparator := ATimeSeparator;
  FormatSettings.ShortDateFormat := LikeStr(AFormat);
  if (Trim(FormatSettings.ShortDateFormat) = EmptyStr) then
    FormatSettings.ShortDateFormat := 'dd/mm/yyyy';
  FormatSettings.ShortTimeFormat := LikeStr(AFormat);
  if (Trim(FormatSettings.ShortTimeFormat) = EmptyStr) then
    FormatSettings.ShortTimeFormat := 'hh:nn:ss';
  if not TryStrToDateTime(ADate, Result, FormatSettings) then
    Result := 0;
end;

function DateBetween(const AInitialDate, AFinalDate, ADate: TDateTime): Boolean;
begin
  Result := (ADate >= AInitialDate) and (ADate <= AFinalDate);
end;

function DiasConcomitantes(ADataIni, ADataFim, APeriodoIni, AperiodoFim : TDateTime): Integer;
begin
  Result := 0;
  //if ((APeriodoIni >= ADataIni) and (APeriodoIni < ADataFim))) then
  if (((APeriodoIni >= ADataIni) and (APeriodoIni < ADataFim)) OR (DateBetween(APeriodoIni,AperiodoFim,ADataIni) or DateBetween(APeriodoIni,AperiodoFim,ADataFim))) then
  begin
    if (AperiodoFim < ADataFim) then
      Result := trunc(AperiodoFim - APeriodoIni)+1
    else
    if (ADataIni > APeriodoIni) and (ADataFim < AperiodoFim) then
      Result := trunc(ADataFim - ADataIni)+1
    else
      Result := Trunc(ADataFim - APeriodoIni)+1;
  end;

end;

function AjustarHorario(Const pData:TDateTime;const pHora:Integer = 0;const pMinuto : Integer = 0; const pSegundo: Integer = 0; const pMiliSec:Integer = 0):TDateTime;
var Data,Hora:TDateTime;
begin
  Data := pData;
  Hora := EncodeTime(pHora,pMinuto,pSegundo,pMilisec);
  ReplaceTime(Data,Hora);
  Result := Data;
end;

function Horas(Tempo: Longint): Integer;
begin
  result := trunc(Tempo / 60);
end;

function Minutos(Tempo: LongInt): Integer;
begin
  result := Tempo - (trunc(Tempo / 60) * 60);
end;

function HoursToMin(AHours: string): integer;
var
  xPos, xMin, xHr: integer;
begin
  xPos := pos(':', AHours);

  xHr := strtoint(copy(AHours, 1, xPos - 1));
  xMin := StrToInt(copy(AHours, xPos + 1, 2));
  Result := (xHr * 60) + xMin;
end;

function MinToTime(AMin: Integer): TTime;
var
  Hour, Min: Word;
begin
  Hour := AMin div 60;
  Min := AMin mod 60;
  Result := EncodeTime(Hour, Min, 0, 0);
end;

function TimeToMin(ATime: TTime): Integer;
var
  Hour, Min, Sec, MSec: Word;
begin
  DecodeTime(ATime, Hour, Min, Sec, MSec);
  Result := (Hour * 60) + Min;
end;

end.
