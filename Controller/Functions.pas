unit Functions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  Data.DB, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, FireDAC.Comp.Client, Vcl.Buttons, Registry,
  FireDAC.VCLUI.Wait, FireDAC.Comp.UI, Vcl.ComCtrls, Vcl.ExtCtrls, DateUtils, FireDAC.Comp.DataSet,
  System.Generics.Collections, Datasnap.DBClient, System.StrUtils;

  procedure fControlButtons(Op: Boolean; Frame: String = '');
  function  fIF(lCond: Boolean; vRet1,vRet2: Variant): Variant;
  procedure habdescomp (componentes: array of TWinControl; status: array of Boolean);
  function fCodDefault(Qry: TFDQuery; Chave, Tab: String; Condicao: String = ''): Integer;
  function fGetSomenteDouble(Valor, CaracterDecimal: String; AutoCorrigir: Boolean): String;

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
        if (Components[nCount] is TBitBtn) then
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
        if (Components[nCount] is TBitBtn) then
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

function fCodDefault(Qry: TFDQuery; Chave, Tab: String; Condicao: String = ''): Integer;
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

    if (FieldByName(Chave).IsNull) then
      Result :=  1
    else
      Result := FieldByName(Chave).AsInteger + 1;

    Close;
  end;
end;

function fGetSomenteDouble(Valor, CaracterDecimal: String; AutoCorrigir: Boolean): String;
var
  Loop : Integer;
  qtde : Integer;
begin
  Result := '';

  If (AutoCorrigir) Then
  Begin
    If (Pos('.', Valor) > 0) And (Pos(',', Valor) = 0) Then
    Begin
      qtde := (Length(Valor) - Pos('.', Valor));
      If (qtde <= 2) Then
        Valor := StringReplace(Valor, '.', ',', [rfReplaceAll]);
    End;
  End;

  For Loop := 1 To Length(Valor) Do
  begin
    if AnsiMatchText(Valor[Loop], ['-', '0','1','2','3','4','5','6','7','8','9', CaracterDecimal]) then
    Begin
      If (Valor[Loop] <> '-') Or ((Valor[Loop] = '-') And (Result = '')) Then
        Result := Result + Valor[Loop];
    End;
  End;

  If (Result = '-') Then
    Result := '';
end;

end.
