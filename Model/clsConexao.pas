unit clsConexao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteDef, FireDAC.Stan.Intf, Data.DB,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.VCLUI.Wait, FireDAC.Comp.UI, FireDAC.Comp.Client;

type
  TConexao = Class (TObject)
  private

  public
    Conexao : TFDConnection;
    Provider: TFDPhysSQLiteDriverLink;
    Transacao: TFDTransaction;
    WaitCursor: TFDGUIxWaitCursor;

    Constructor Create;
    Destructor Destruir;
  end;


implementation

{ TConexao }

constructor TConexao.Create;
begin
  Try
    Conexao                 := TFDConnection.Create(nil);
    Conexao.Name            := 'Conexao';
    Conexao.DriverName      := 'SQLite';
    Conexao.Params.DriverID := 'SQLite';
    Conexao.Params.Username := '';
    Conexao.Params.Password := '';
    Conexao.LoginPrompt     := False;

    Provider          := TFDPhysSQLiteDriverLink.Create(nil);
    Provider.Name     := 'SQLite';
    Provider.DriverID := 'SQLite';

    WaitCursor          := TFDGUIxWaitCursor.Create(nil);
    WaitCursor.Name     := 'WaitCursor';
    WaitCursor.Provider := 'Forms';
    WaitCursor.ScreenCursor := gcrSQLWait;

    Transacao := TFDTransaction.Create(nil);
    Transacao.Connection := Conexao;
  Except
    on E:Exception do
    begin
      Raise Exception.Create('Erro de Conexão:' +#13+ E.Message);
      Halt;
    end;
  end;
end;

destructor TConexao.Destruir;
begin
  FreeAndNil(Conexao);
  FreeAndNil(Provider);
  FreeAndNil(Transacao);
  FreeAndNil(WaitCursor);

  inherited Destroy;
end;

end.
