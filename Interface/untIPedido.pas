unit untIPedido;

interface

uses
  clsPedido;

type
  IPedidoRepository = interface
    ['{0D57624C-CDDE-458B-A36C-436AE465B477}']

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

end.
