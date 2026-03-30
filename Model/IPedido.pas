unit IPedido;

interface

uses
  System.SysUtils, System.DateUtils, Functions, clsPedido, untIPedido;

type
  TPedidoRepository = class(TInterfacedObject, IPedidoRepository)
  private

  public
    constructor Create;
    destructor Destroy; override;

    procedure Adicionar(APedido: TPedido);
    procedure Atualizar(APedido: TPedido);
    procedure Excluir(AId: Integer; APedido: TPedido);
    function Listar(APedido: TPedido): Boolean;

    procedure AdicionarItem(APedido: TPedido);
    procedure AtualizarItem(APedido: TPedido);
    procedure ExcluirItem(AId: Integer; APedido: TPedido);
    function ListarItem(AIdPedido: Integer; APedido: TPedido): Boolean;
  end;

implementation

{ TPedidoRepository }

procedure TPedidoRepository.Adicionar(APedido: TPedido);
begin
  try
    APedido.QryDml.Transaction.StartTransaction;

    with APedido.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('INSERT INTO PEDIDO ');
      SQL.Add('(CODIGO, DATA, CODCLIENTE, VALOR) ');
      SQL.Add('VALUES ');
      SQL.Add('(:CODIGO, :DATA, :CODCLIENTE, :VALOR) ');

      Params.ParamByName('CODIGO').AsInteger     := fCodDefault(APedido.QryCodigo, 'CODIGO', 'PEDIDO');
      Params.ParamByName('DATA').AsDateTime      := APedido.Data;
      Params.ParamByName('CODCLIENTE').AsInteger := APedido.CodCliente;
      Params.ParamByName('VALOR').AsFloat        := APedido.Valor;

      ExecSQL;
      APedido.QryDml.Transaction.Commit;
    end;
  Except
    APedido.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

procedure TPedidoRepository.AdicionarItem(APedido: TPedido);
begin
  try
    APedido.QryDml.Transaction.StartTransaction;

    with APedido.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('INSERT INTO ITEMPEDIDO ');
      SQL.Add('(CODIGO, CODIGOPEDIDO, CODIGOPRODUTO, QUANTIDADE, VALOR, VALORTOTAL) ');
      SQL.Add('VALUES ');
      SQL.Add('(:CODIGO, :CODIGOPEDIDO, :CODIGOPRODUTO, :QUANTIDADE, :VALOR, :VALORTOTAL) ');

      Params.ParamByName('CODIGO').AsInteger        := fCodDefault(APedido.QryCodigo, 'CODIGO', 'ITEMPEDIDO');
      Params.ParamByName('CODIGOPEDIDO').AsInteger  := APedido.CodPedido;
      Params.ParamByName('CODIGOPRODUTO').AsInteger := APedido.CodProduto;
      Params.ParamByName('QUANTIDADE').AsInteger    := APedido.Quantidade;
      Params.ParamByName('VALOR').AsFloat           := APedido.ValorProduto;
      Params.ParamByName('VALORTOTAL').AsFloat      := APedido.ValorTotal;

      ExecSQL;
      APedido.QryDml.Transaction.Commit;
    end;
  Except
    APedido.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

procedure TPedidoRepository.Atualizar(APedido: TPedido);
begin
  try
    APedido.QryDml.Transaction.StartTransaction;

    with APedido.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('UPDATE PEDIDO ');
      SQL.Add('SET DATA= :DATA, CODCLIENTE=:CODCLIENTE, VALOR=:VALOR ');
      SQL.Add('WHERE CODIGO= :CODIGO ');

      Params.ParamByName('CODIGO').AsInteger     := APedido.Codigo;
      Params.ParamByName('DATA').AsDateTime      := APedido.Data;
      Params.ParamByName('CODCLIENTE').AsInteger := APedido.CodCliente;
      Params.ParamByName('VALOR').AsFloat        := APedido.Valor;

      ExecSQL;
      APedido.QryDml.Transaction.Commit;
    end;
  Except
    APedido.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

procedure TPedidoRepository.AtualizarItem(APedido: TPedido);
begin
  try
    APedido.QryDml.Transaction.StartTransaction;

    with APedido.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('UPDATE ITEMPEDIDO ');
      SQL.Add('SET CODIGOPRODUTO= :CODIGOPRODUTO, QUANTIDADE= :QUANTIDADE, VALOR=:VALOR, VALORTOTAL=:VALORTOTAL ');
      SQL.Add('WHERE CODIGO= :CODIGO ');

      Params.ParamByName('CODIGO').AsInteger        := APedido.CodigoItem;
      Params.ParamByName('CODIGOPRODUTO').AsInteger := APedido.CodProduto;
      Params.ParamByName('QUANTIDADE').AsInteger    := APedido.Quantidade;
      Params.ParamByName('VALOR').AsFloat           := APedido.ValorProduto;
      Params.ParamByName('VALORTOTAL').AsFloat      := APedido.ValorTotal;

      ExecSQL;
      APedido.QryDml.Transaction.Commit;
    end;
  Except
    APedido.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

constructor TPedidoRepository.Create;
begin

end;

destructor TPedidoRepository.Destroy;
begin

  inherited;
end;

procedure TPedidoRepository.Excluir(AId: Integer; APedido: TPedido);
begin
  try
    APedido.QryDml.Transaction.StartTransaction;

    with APedido.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('DELETE FROM ITEMPEDIDO WHERE CODIGOPEDIDO= '+ InttoStr(AId));

      ExecSQL;
      APedido.QryDml.Transaction.Commit;
    end;
  Except
    APedido.QryDml.Transaction.RollBack;
    Raise;
  End;

  try
    APedido.QryDml.Transaction.StartTransaction;

    with APedido.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('DELETE FROM PEDIDO WHERE CODIGO= '+ InttoStr(AId));

      ExecSQL;
      APedido.QryDml.Transaction.Commit;
    end;
  Except
    APedido.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

procedure TPedidoRepository.ExcluirItem(AId: Integer; APedido: TPedido);
begin
  try
    APedido.QryDml.Transaction.StartTransaction;

    with APedido.QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('DELETE FROM ITEMPEDIDO WHERE CODIGO= '+ InttoStr(AId));

      ExecSQL;
      APedido.QryDml.Transaction.Commit;
    end;
  Except
    APedido.QryDml.Transaction.RollBack;
    Raise;
  End;
end;

function TPedidoRepository.Listar(APedido: TPedido): Boolean;
begin
  try
    with APedido.QryGeral do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT P.*, C.NOME AS NOMECLENTE FROM PEDIDO P ');
      SQL.Add('LEFT OUTER JOIN CLIENTE C ON P.CODCLIENTE = C.CODIGO ');
      SQL.Add('WHERE 1=1');
      Open;
    end;

    Result := True;
  Except
    Raise;
  End;
end;

function TPedidoRepository.ListarItem(AIdPedido: Integer; APedido: TPedido): Boolean;
begin
  try
    with APedido.QryPesquisa do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT I.*, P.NOME AS NOMEPRODUTO FROM ITEMPEDIDO I ');
      SQL.Add('LEFT OUTER JOIN PRODUTO P ON I.CODIGOPRODUTO = P.CODIGO ');
      SQL.Add('WHERE I.CODIGOPEDIDO = '+ InttoStr(AIdPedido));
      SQL.Add(' ORDER BY I.CODIGO');
      Open;
    end;

    Result := True;
  Except
    Raise;
  End;
end;

end.
