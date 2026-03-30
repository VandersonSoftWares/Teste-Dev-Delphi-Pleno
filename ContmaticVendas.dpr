program ContmaticVendas;

uses
  Vcl.Forms,
  untPrincipal in 'View\untPrincipal.pas' {FrmPrincipal},
  clsConexao in 'Model\clsConexao.pas',
  clsDB in 'Model\clsDB.pas',
  clsCliente in 'Controller\clsCliente.pas',
  untICliente in 'Interface\untICliente.pas',
  ICliente in 'Model\ICliente.pas',
  Functions in 'Controller\Functions.pas',
  untCadCliente in 'View\untCadCliente.pas' {FrmCadCliente},
  clsProduto in 'Controller\clsProduto.pas',
  untIProduto in 'Interface\untIProduto.pas',
  IProduto in 'Model\IProduto.pas',
  untCadProduto in 'View\untCadProduto.pas' {FrmCadProduto},
  untPedido in 'View\untPedido.pas' {FrmCadPedido},
  clsPedido in 'Controller\clsPedido.pas',
  untIPedido in 'Interface\untIPedido.pas',
  IPedido in 'Model\IPedido.pas',
  untSelecao in 'View\untSelecao.pas' {FrmSelecao};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;
end.
