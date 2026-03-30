unit IProduto;

interface

uses
  System.SysUtils, Functions, clsProduto, untIProduto;

type
  TProdutoRepository = class(TInterfacedObject, IProdutoRepository)
  private

  public
    constructor Create;
    destructor Destroy; override;

    procedure Adicionar(AProduto: TProduto);
    procedure Atualizar(AProduto: TProduto);
    procedure Excluir(AId: Integer; AProduto: TProduto);
    function Listar(AProduto: TProduto): Boolean;
  end;

implementation

{ TProdutoRepository }

procedure TProdutoRepository.Adicionar(AProduto: TProduto);
begin
  try
    AProduto.QryDml.Transaction.StartTransaction;

    with AProduto.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('INSERT INTO PRODUTO ');
      SQL.Add('(CODIGO, NOME, VALOR) ');
      SQL.Add('VALUES ');
      SQL.Add('(:CODIGO, :NOME, :VALOR) ');

      Params.ParamByName('CODIGO').AsInteger := fCodDefault(AProduto.QryPesquisa, 'CODIGO', 'PRODUTO');
      Params.ParamByName('NOME').AsString := AProduto.Nome;
      Params.ParamByName('VALOR').AsFloat := AProduto.Valor;

      ExecSQL;
      AProduto.QryDml.Transaction.Commit;
    end;
  Except
    AProduto.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

procedure TProdutoRepository.Atualizar(AProduto: TProduto);
begin
  try
    AProduto.QryDml.Transaction.StartTransaction;

    with AProduto.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('UPDATE PRODUTO ');
      SQL.Add('SET NOME= :NOME, VALOR=:VALOR ');
      SQL.Add('WHERE CODIGO= :CODIGO ');

      Params.ParamByName('CODIGO').AsInteger := AProduto.Codigo;
      Params.ParamByName('NOME').AsString := AProduto.Nome;
      Params.ParamByName('VALOR').AsFloat := AProduto.Valor;

      ExecSQL;
      AProduto.QryDml.Transaction.Commit;
    end;
  Except
    AProduto.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

constructor TProdutoRepository.Create;
begin

end;

destructor TProdutoRepository.Destroy;
begin

  inherited;
end;

procedure TProdutoRepository.Excluir(AId: Integer; AProduto: TProduto);
begin
  try
    AProduto.QryDml.Transaction.StartTransaction;

    with AProduto.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('DELETE FROM PRODUTO WHERE CODIGO= '+ InttoStr(AId));

      ExecSQL;
      AProduto.QryDml.Transaction.Commit;
    end;
  Except
    AProduto.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

function TProdutoRepository.Listar(AProduto: TProduto): Boolean;
begin
  try
    with AProduto.QryGeral do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM PRODUTO WHERE 1=1');
      Open;
    end;

    Result := True;
  Except
    Raise;
  End;
end;

end.
