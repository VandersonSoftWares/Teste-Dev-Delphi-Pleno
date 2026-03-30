unit clsDB;

interface

Uses
  clsConexao, Data.DB, dxmdaset, Vcl.Forms, System.SysUtils, FireDAC.UI.Intf, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Async, FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Comp.DataSet,
  Datasnap.DBClient, FireDAC.Comp.Script, FireDAC.Stan.Intf, FireDAC.Comp.UI, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.IBWrapper,
  FireDAC.Phys.SQLite, FireDAC.Phys, FireDAC.Phys.IBBase, Winapi.Windows, Winapi.Messages, MidasLib,
  System.Variants, System.Classes, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Mask;

type
  TDB = Class

  private
    vQryGeral : TFDQuery;
    vQryPesquisa : TFDQuery;
    vQryCodigo : TFDQuery;
    vQryDml : TFDQuery;
    vQrySelecao : TFDQuery;

    vDsGeral : TDataSource;
    vDsPesquisa : TDataSource;
    vDsSelecao : TDataSource;
  public
    Constructor Create(Conexao: TConexao);
    Destructor Destruir;

    property QryGeral : TFDQuery read vQryGeral write vQryGeral;
    property QryPesquisa : TFDQuery read vQryPesquisa write vQryPesquisa;
    property QryCodigo : TFDQuery read vQryCodigo write vQryCodigo;
    property QryDml : TFDQuery read vQryDml write vQryDml;
    property QrySelecao : TFDQuery read vQrySelecao write vQrySelecao;

    property DsGeral : TDataSource read vDsGeral write vDsGeral;
    property DsPesquisa : TDataSource read vDsPesquisa write vDsPesquisa;
    property DsSelecao : TDataSource read vDsSelecao write vDsSelecao;
  end;

implementation

{ TDB }

constructor TDB.Create(Conexao: TConexao);
begin
  vQryGeral             := TFDQuery.Create(nil);
  vQryGeral.Connection  := conexao.conexao;
  vQryGeral.Transaction := Conexao.Transacao;
  vQryGeral.FetchOptions.AutoFetchAll := afAll;
  vQryGeral.FetchOptions.RowsetSize   := 50;

  vDsGeral         := TDataSource.Create(nil);
  vDsGeral.DataSet := vQryGeral;

  vQryPesquisa             := TFDQuery.Create(nil);
  vQryPesquisa.Connection  := Conexao.Conexao;
  vQryPesquisa.Transaction := Conexao.Transacao;
  vQryPesquisa.FetchOptions.AutoFetchAll := afAll;
  vQryPesquisa.FetchOptions.RowsetSize   := 50;

  vDsPesquisa         := TDataSource.Create(nil);
  vDsPesquisa.DataSet := vQryPesquisa;

  vQryCodigo             := TFDQuery.Create(nil);
  vQryCodigo.Connection  := Conexao.Conexao;
  vQryCodigo.Transaction := Conexao.Transacao;
  vQryCodigo.FetchOptions.AutoFetchAll := afAll;
  vQryCodigo.FetchOptions.RowsetSize := 50;

  vQryDml             := TFDQuery.Create(nil);
  vQryDml.Connection  := Conexao.Conexao;
  vQryDml.Transaction := Conexao.Transacao;
  vQryDml.FetchOptions.AutoFetchAll := afAll;
  vQryDml.FetchOptions.RowsetSize := 50;

  vQrySelecao             := TFDQuery.Create(nil);
  vQrySelecao.Connection  := Conexao.Conexao;
  vQrySelecao.Transaction := Conexao.Transacao;
  vQrySelecao.FetchOptions.AutoFetchAll := afAll;
  vQrySelecao.FetchOptions.RowsetSize := 50;

  vDsSelecao         := TDataSource.Create(nil);
  vDsSelecao.DataSet := vQrySelecao;
end;

destructor TDB.Destruir;
begin
  FreeAndNil(vQryGeral);
  FreeAndNil(vQryPesquisa);
  FreeAndNil(vQryDml);
  FreeAndNil(vQryCodigo);
  FreeAndNil(vQrySelecao);

  FreeAndNil(vDsSelecao);
  FreeAndNil(vDsGeral);
  FreeAndNil(vDsPesquisa);

  inherited Destroy;
end;

end.
