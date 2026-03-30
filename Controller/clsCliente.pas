unit clsCliente;

interface

Uses
  clsConexao, clsDB, Data.DB, dxmdaset, FireDAC.Comp.DataSet, Datasnap.DBClient,
  FireDAC.Comp.UI, FireDAC.Comp.Client, FireDAC.Phys.SQLite, FireDAC.Phys.IBWrapper,
  FireDAC.Phys, FireDAC.Phys.IBBase, Vcl.Forms, System.SysUtils, Winapi.Windows;

Type
  TCliente = Class(TDB)
  private
	  FCodigo: Integer;
	  FNome: string;
	  FCidade: string;
	  FUF: string;
  public
    Constructor Create(Conexao: Tconexao);
    Destructor Destruir;

    procedure CarregarPropriedades;

    Property Codigo: integer Read FCodigo;
    Property Nome: string Read FNome Write FNome;
    Property Cidade: string Read FCidade Write FCidade;
    Property UF: string Read FUF Write FUF;

  end;

implementation


{ TCliente }

procedure TCliente.CarregarPropriedades;
begin
  Self.FCodigo := QryGeral.FieldByName('CODIGO').AsInteger;
  Self.FNome   := QryGeral.FieldByName('NOME').AsString;
  Self.FCidade := QryGeral.FieldByName('CIDADE').AsString;
  Self.FUF     := QryGeral.FieldByName('UF').AsString;
end;

constructor TCliente.Create(Conexao: Tconexao);
begin
  inherited Create(Conexao);
end;

destructor TCliente.Destruir;
begin
  inherited Destroy;
end;

end.
