unit untICliente;

interface

uses
  clsCliente;

type
  IClienteRepository = interface
    ['{A1C4A64A-7F2C-4C0A-9C61-0C0EAA41E001}']

    procedure Adicionar(ACliente: TCliente);
    procedure Atualizar(ACliente: TCliente);
    procedure Excluir(AId: Integer; ACliente: TCliente);
    function Listar(ACliente: TCliente): Boolean;
  end;

implementation

end.
