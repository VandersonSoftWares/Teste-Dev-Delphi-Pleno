unit untIProduto;

interface

uses
  clsProduto;

type
  IProdutoRepository = interface
    ['{2D9EAA3A-FA2A-4A1D-A6A1-EEFA9B4E0011}']

    procedure Adicionar(AProduto: TProduto);
    procedure Atualizar(AProduto: TProduto);
    procedure Excluir(AId: Integer; AProduto: TProduto);
    function Listar(AProduto: TProduto): Boolean;
  end;

implementation

end.
