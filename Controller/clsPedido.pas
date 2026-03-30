unit clsPedido;

interface

Uses
  clsConexao, clsDB, Data.DB, dxmdaset, FireDAC.Comp.DataSet, Datasnap.DBClient,
  FireDAC.Comp.UI, FireDAC.Comp.Client, FireDAC.Phys.SQLite, FireDAC.Phys.IBWrapper,
  FireDAC.Phys, FireDAC.Phys.IBBase, Vcl.Forms, System.SysUtils, System.DateUtils, Winapi.Windows;

Type
  TPedido = Class(TDB)
  private
	  FCodigo: Integer;
    FData: TDateTime;
    FCodCliente: Integer;
	  FValor: Double;
    FNomeCliente: string;

	  FCodigoItem: Integer;
    FCodPedido: Integer;
    FCodProduto: Integer;
    FQuantidade: Integer;
	  FValorProduto: Double;
    FValorTotal: Double;
    FNomeProduto: string;
  public
    Constructor Create(Conexao: Tconexao);
    Destructor Destruir;

    procedure CarregarPropriedades;
    procedure SelecionarRegistro(TipoRegistro: Integer);
    procedure AtualizarPedido(IdPedido: Integer);

    Property Codigo: integer Read FCodigo;
    Property Data: TDateTime Read FData Write FData;
    Property CodCliente: integer Read FCodCliente Write FCodCliente;
    Property Valor: Double Read FValor Write FValor;
    Property NomeCliente: string Read FNomeCliente;

	  Property CodigoItem: Integer Read FCodigoItem;
    Property CodPedido: Integer Read FCodPedido Write FCodPedido;
    Property CodProduto: Integer Read FCodProduto Write FCodProduto;
    Property Quantidade: Integer Read FQuantidade Write FQuantidade;
	  Property ValorProduto: Double Read FValorProduto Write FValorProduto;
    Property ValorTotal: Double Read FValorTotal Write FValorTotal;
    Property NomeProduto: string Read FNomeProduto;
  end;

implementation

{ TPedido }

procedure TPedido.AtualizarPedido(IdPedido: Integer);
Var
  ValorTotal: Double;
begin
  with QryDml do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT ');
    SQL.Add('SUM(IT.QUANTIDADE  * PD.VALOR) AS VALORTOTALPEDIDO ');
    SQL.Add('FROM ITEMPEDIDO IT ');
    SQL.Add('INNER JOIN PRODUTO PD ');
    SQL.Add('ON IT.CODIGOPRODUTO  = PD.CODIGO ');
    SQL.Add('WHERE IT.CODIGOPEDIDO  = '+ InttoStr(IdPedido));

    Open;
    ValorTotal := FieldByName('VALORTOTALPEDIDO').AsFloat;
    Close;
  end;

  try
    QryDml.Transaction.StartTransaction;

    with QryDml do
    begin
      Close;
      SQL.Clear;
      SQL.Add('UPDATE PEDIDO ');
      SQL.Add('SET VALOR=:VALOR ');
      SQL.Add('WHERE CODIGO= :CODIGO ');

      Params.ParamByName('CODIGO').AsInteger := IdPedido;
      Params.ParamByName('VALOR').AsFloat    := ValorTotal;

      ExecSQL;
      QryDml.Transaction.Commit;
    end;
  Except
    QryDml.Transaction.RollBack;
    Raise;
  End;
end;

procedure TPedido.CarregarPropriedades;
begin
  Self.FCodigo      := QryGeral.FieldByName('CODIGO').AsInteger;
  Self.FData        := QryGeral.FieldByName('DATA').AsDateTime;
  Self.FCodCliente  := QryGeral.FieldByName('CODCLIENTE').AsInteger;
  Self.FValor       := QryGeral.FieldByName('VALOR').AsFloat;
  Self.FNomeCliente := QryGeral.FieldByName('NOMECLENTE').AsString;

  Self.FCodigoItem   := QryPesquisa.FieldByName('CODIGO').AsInteger;
  Self.FCodPedido    := QryPesquisa.FieldByName('CODIGOPEDIDO').AsInteger;
  Self.FCodProduto   := QryPesquisa.FieldByName('CODIGOPRODUTO').AsInteger;
  Self.FQuantidade   := QryPesquisa.FieldByName('QUANTIDADE').AsInteger;
  Self.FValorProduto := QryPesquisa.FieldByName('VALOR').AsFloat;
  Self.FValorTotal   := QryPesquisa.FieldByName('VALORTOTAL').AsFloat;
  Self.FNomeProduto  := QryPesquisa.FieldByName('NOMEPRODUTO').AsString;
end;

constructor TPedido.Create(Conexao: Tconexao);
begin
  inherited Create(Conexao);
end;

destructor TPedido.Destruir;
begin
  inherited Destroy;
end;

procedure TPedido.SelecionarRegistro(TipoRegistro: Integer);
begin
  case TipoRegistro of
    1:
    begin
      try
        with QrySelecao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT CODIGO, NOME FROM CLIENTE WHERE 1=1');
          Open;
        end;
      Except
        Raise;
      End;
    end;

    2:
    begin
      try
        with QrySelecao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT CODIGO, NOME, VALOR FROM PRODUTO WHERE 1=1');
          Open;
        end;
      Except
        Raise;
      End;
    end;
  end;
end;

end.
