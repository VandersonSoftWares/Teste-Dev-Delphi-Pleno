unit ICliente;

interface

uses
  System.SysUtils, Functions, clsCliente, untICliente;

type
  TClienteRepository = class(TInterfacedObject, IClienteRepository)
  private

  public
    constructor Create;
    destructor Destroy; override;

    procedure Adicionar(ACliente: TCliente);
    procedure Atualizar(ACliente: TCliente);
    procedure Excluir(AId: Integer; ACliente: TCliente);
    function Listar(ACliente: TCliente): Boolean;
  end;

implementation

{ TClienteRepository }

procedure TClienteRepository.Adicionar(ACliente: TCliente);
begin
  try
    ACliente.QryDml.Transaction.StartTransaction;

    with ACliente.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('INSERT INTO CLIENTE ');
      SQL.Add('(CODIGO, NOME, CIDADE, UF) ');
      SQL.Add('VALUES ');
      SQL.Add('(:CODIGO, :NOME, :CIDADE, :UF) ');

      Params.ParamByName('CODIGO').AsInteger := fCodDefault(ACliente.QryPesquisa, 'CODIGO', 'CLIENTE');
      Params.ParamByName('NOME').AsString := ACliente.Nome;
      Params.ParamByName('CIDADE').AsString := ACliente.Cidade;
      Params.ParamByName('UF').AsString := ACliente.UF;

      ExecSQL;
      ACliente.QryDml.Transaction.Commit;
    end;
  Except
    ACliente.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

procedure TClienteRepository.Atualizar(ACliente: TCliente);
begin
  try
    ACliente.QryDml.Transaction.StartTransaction;

    with ACliente.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('UPDATE CLIENTE ');
      SQL.Add('SET NOME= :NOME, CIDADE=:CIDADE, UF=:UF ');
      SQL.Add('WHERE CODIGO= :CODIGO ');

      Params.ParamByName('CODIGO').AsInteger := ACliente.Codigo;
      Params.ParamByName('NOME').AsString := ACliente.Nome;
      Params.ParamByName('CIDADE').AsString := ACliente.Cidade;
      Params.ParamByName('UF').AsString := ACliente.UF;

      ExecSQL;
      ACliente.QryDml.Transaction.Commit;
    end;
  Except
    ACliente.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

constructor TClienteRepository.Create;
begin

end;

destructor TClienteRepository.Destroy;
begin

  inherited;
end;

procedure TClienteRepository.Excluir(AId: Integer; ACliente: TCliente);
begin
  try
    ACliente.QryDml.Transaction.StartTransaction;

    with ACliente.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('DELETE FROM CLIENTE WHERE CODIGO= '+ InttoStr(AId));

      ExecSQL;
      ACliente.QryDml.Transaction.Commit;
    end;
  Except
    ACliente.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

function TClienteRepository.Listar(ACliente: TCliente): Boolean;
begin
  try
    with ACliente.QryGeral do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM CLIENTE WHERE 1=1');
      Open;
    end;

    Result := True;
  Except
    Raise;
  End;
end;

end.
