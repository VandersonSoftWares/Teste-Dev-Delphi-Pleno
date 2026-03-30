unit untSelecao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TFrmSelecao = class(TForm)
    pnlCaption: TPanel;
    pnlBtns: TPanel;
    btnOk: TBitBtn;
    btnCancelar: TBitBtn;
    grdSelecao: TDBGrid;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
  private
    TipoSelecao: Integer;
    { Private declarations }
  public
    procedure CriarColunasCliente;
    procedure CriarColunasProduto;
    { Public declarations }
  end;

var
  FrmSelecao: TFrmSelecao;

implementation

uses
  untPedido;

{$R *.dfm}

{ TFrmSelecao }

procedure TFrmSelecao.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  Close;
end;

procedure TFrmSelecao.btnOkClick(Sender: TObject);
begin
  ModalResult := mrOk;

  case TipoSelecao of
    1: FrmCadPedido.Pedido.CodCliente := FrmCadPedido.Pedido.QrySelecao.FieldByName('CODIGO').AsInteger;

    2:
    begin
      FrmCadPedido.Pedido.CodProduto   := FrmCadPedido.Pedido.QrySelecao.FieldByName('CODIGO').AsInteger;
      FrmCadPedido.Pedido.ValorProduto := FrmCadPedido.Pedido.QrySelecao.FieldByName('VALOR').AsFloat;
    end;
  end;
end;

procedure TFrmSelecao.CriarColunasCliente;
Var
  Coluna: TColumn;
begin
  pnlCaption.Caption := 'Selecione o Cliente';

  with grdSelecao do
  begin
    Columns.Clear;

    Coluna := Columns.Add;
    Coluna.FieldName := 'CODIGO';
    Coluna.Title.Caption := 'Código';
    Coluna.Width := 50;

    Coluna := Columns.Add;
    Coluna.FieldName := 'NOME';
    Coluna.Title.Caption := 'Cliente';
    Coluna.Width := 400;
  end;

  TipoSelecao := 1;
end;

procedure TFrmSelecao.CriarColunasProduto;
Var
  Coluna: TColumn;
begin
  pnlCaption.Caption := 'Selecione o Produto';

  with grdSelecao do
  begin
    Columns.Clear;

    Coluna := Columns.Add;
    Coluna.FieldName := 'CODIGO';
    Coluna.Title.Caption := 'Código';
    Coluna.Width := 50;

    Coluna := Columns.Add;
    Coluna.FieldName := 'NOME';
    Coluna.Title.Caption := 'Produto';
    Coluna.Width := 350;

    Coluna := Columns.Add;
    Coluna.FieldName := 'VALOR';
    Coluna.Title.Caption := 'Valor';
    Coluna.Width := 75;
  end;

  TipoSelecao := 2;
end;

end.
