unit clsProduto;

interface

Uses
  clsConexao, clsDB, Data.DB, dxmdaset, FireDAC.Comp.DataSet, Datasnap.DBClient,
  FireDAC.Comp.UI, FireDAC.Comp.Client, FireDAC.Phys.SQLite, FireDAC.Phys.IBWrapper,
  FireDAC.Phys, FireDAC.Phys.IBBase, Vcl.Forms, System.SysUtils, Winapi.Windows;

Type
  TProduto = Class(TDB)
  private
	  FCodigo: Integer;
	  FNome: string;
	  FValor: Double;
  public
    Constructor Create(Conexao: Tconexao);
    Destructor Destruir;

    procedure CarregarPropriedades;

    Property Codigo: integer Read FCodigo;
    Property Nome: string Read FNome Write FNome;
    Property Valor: Double Read FValor Write FValor;
  end;

implementation

{ TProduto }

procedure TProduto.CarregarPropriedades;
begin
  Self.FCodigo := QryGeral.FieldByName('CODIGO').AsInteger;
  Self.FNome   := QryGeral.FieldByName('NOME').AsString;
  Self.FValor  := QryGeral.FieldByName('VALOR').AsFloat;
end;

constructor TProduto.Create(Conexao: Tconexao);
begin
  inherited Create(Conexao);
end;

destructor TProduto.Destruir;
begin
  inherited Destroy;
end;

end.
