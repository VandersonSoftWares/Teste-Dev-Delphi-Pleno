unit untPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Functions, clsConexao, clsDB;

type
  TFrmPrincipal = class(TForm)
    btnClientes: TBitBtn;
    btnProdutos: TBitBtn;
    btnPedidos: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnClientesClick(Sender: TObject);
    procedure btnProdutosClick(Sender: TObject);
    procedure btnPedidosClick(Sender: TObject);
  private
    { Private declarations }
  public
    Conexao: TConexao;
    { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

uses
  untCadCliente, untCadProduto, untPedido;

{$R *.dfm}

procedure TFrmPrincipal.btnClientesClick(Sender: TObject);
begin
  try
    if not Assigned (FrmCadCliente) then
      FrmCadCliente := TFrmCadCliente.Create(Self);

    FrmCadCliente.ShowModal;
  finally
    FreeAndNil(FrmCadCliente);
  end;
end;

procedure TFrmPrincipal.btnPedidosClick(Sender: TObject);
begin
  try
    if not Assigned (FrmCadPedido) then
      FrmCadPedido := TFrmCadPedido.Create(Self);

    FrmCadPedido.ShowModal;
  finally
    FreeAndNil(FrmCadPedido);
  end;
end;

procedure TFrmPrincipal.btnProdutosClick(Sender: TObject);
begin
  try
    if not Assigned (FrmCadProduto) then
      FrmCadProduto := TFrmCadProduto.Create(Self);

    FrmCadProduto.ShowModal;
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Conexao.Destruir;
  Action := caFree;
end;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
var
  Caminho,
  Path,
  Banco: String;
begin
  Caminho := ExtractFiledir(paramstr(0));
  Banco   := Caminho + '\BD\';
  Path    := Banco + 'Contimatic.db';

  try
    Conexao := TConexao.Create;
    Conexao.Conexao.Params.Database := Path;

    Conexao.Conexao.Connected;
    Conexao.Conexao.Open;
  except
    on E:Exception do
    begin
      Application.MessageBox(PWideChar('Erro: Verifique se tem a pasta BD no Diretório do Executavel' +#13+ E.Message),
                                       ' Atenção, Na pasta do Programa tem que ter uma pasta DB', MB_OK + MB_ICONHAND);

      Application.Terminate;
    end;
  end;
end;

end.
