unit untPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, clsPedido,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteDef, FireDAC.Stan.Intf, Data.DB,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.VCLUI.Wait, FireDAC.Comp.UI, FireDAC.Comp.Client,
  untIPedido, IPedido, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Functions,
  Vcl.Mask, System.DateUtils;

type
  TFrmCadPedido = class(TForm)
    grpPedido: TGroupBox;
    lblPedido: TLabel;
    lblData: TLabel;
    lblValorPedido: TLabel;
    grdPedido: TDBGrid;
    nvgPedido: TDBNavigator;
    edtPedido: TEdit;
    btnInserir: TBitBtn;
    btnExcluir: TBitBtn;
    edtValorPedido: TMaskEdit;
    lblCliente: TLabel;
    edtCliente: TEdit;
    grpItensPedido: TGroupBox;
    lblCodProduto: TLabel;
    lblQuantidade: TLabel;
    lblValorProduto: TLabel;
    lblProduto: TLabel;
    grdItemPedido: TDBGrid;
    nvgItemPedido: TDBNavigator;
    edtCodigoProduto: TEdit;
    edtQuantidade: TEdit;
    btnInserirItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    edtValorProduto: TMaskEdit;
    edtProduto: TEdit;
    edtData: TMaskEdit;
    procedure edtValorProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtQuantidadeKeyPress(Sender: TObject; var Key: Char);
    procedure btnInserirClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure edtValorProdutoExit(Sender: TObject);
    procedure btnInserirItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnGravarItemClick(Sender: TObject);
    procedure edtQuantidadeExit(Sender: TObject);
    procedure edtProdutoDblClick(Sender: TObject);
    procedure edtClienteDblClick(Sender: TObject);
  private
    IdPedido: Integer;
    IdPedidoItem: Integer;
    IdCliente: Integer;
    IdProduto: Integer;
    TpOperacao: Integer;

    procedure Inserir;
    procedure Excluir;

    procedure InserirItem;
    procedure ExcluirItem;
    procedure GravarItem;

    function ValidarPreenchimentoCampos(Tipo: Integer): Boolean;
    procedure DsDataChange(Sender: TObject; Field: TField);
    procedure DsItemDataChange(Sender: TObject; Field: TField);
    procedure dbGrdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure AtualizarValorPedido;
    procedure SelecionarRegistro(TipoRegistro: Integer);
    { Private declarations }
  public
    Pedido: TPedido;
    PedidoRepo: IPedidoRepository;
    { Public declarations }
  end;

var
  FrmCadPedido: TFrmCadPedido;

implementation

uses
  untPrincipal, untSelecao;

{$R *.dfm}

procedure TFrmCadPedido.AtualizarValorPedido;
begin
  Pedido.AtualizarPedido(IdPedido);

  Pedido.QryGeral.Refresh;

  if (IdPedidoItem <> 0) then
    Pedido.QryPesquisa.Locate('CODIGO', IdPedidoItem, []);
end;

procedure TFrmCadPedido.btnExcluirClick(Sender: TObject);
begin
  Excluir;
end;

procedure TFrmCadPedido.btnExcluirItemClick(Sender: TObject);
begin
  ExcluirItem;
end;

procedure TFrmCadPedido.btnGravarItemClick(Sender: TObject);
begin
  GravarItem;
end;

procedure TFrmCadPedido.btnInserirClick(Sender: TObject);
begin
  Inserir;
end;

procedure TFrmCadPedido.btnInserirItemClick(Sender: TObject);
begin
  InserirItem;
end;

procedure TFrmCadPedido.dbGrdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (shift =[ssctrl]) and (key = vk_delete) then abort;
  if (key = vk_delete) then abort;
  if (key = vk_insert) then abort;
  if (key = Vk_tab) then abort;
  if (key = vk_Escape) then abort;
end;

procedure TFrmCadPedido.DsDataChange(Sender: TObject; Field: TField);
begin
  if (Pedido.QryGeral.IsEmpty) then
    Exit;

  if (Pedido.DsGeral.DataSet.State in [DsEdit, DsInsert]) then
    Exit;

  Pedido.CarregarPropriedades;

  IdPedido     := Pedido.Codigo;
  IdPedidoItem := Pedido.CodigoItem;
  IdCliente    := Pedido.CodCliente;

  PedidoRepo.ListarItem(IdPedido, Pedido);

  edtPedido.Text      := IntToStr(IdPedido);
  edtData.Text        := DateToStr(Pedido.Data);
  edtValorPedido.Text := FloatToStr(Pedido.Valor);
  edtCliente.Text     := Pedido.NomeCliente;

  if not(Pedido.QryPesquisa.IsEmpty) then
  begin
    edtCodigoProduto.Text := IntToStr(Pedido.CodProduto);
    edtProduto.Text       := Pedido.NomeProduto;
    edtQuantidade.Text    := IntToStr(Pedido.Quantidade);
    edtValorProduto.Text  := FloatToStr(Pedido.ValorProduto);
  end
  else
  begin
    edtCodigoProduto.Text := '';
    edtProduto.Text       := '';
    edtQuantidade.Text    := '';
    edtValorProduto.Text  := '';
  end;
end;

procedure TFrmCadPedido.DsItemDataChange(Sender: TObject; Field: TField);
begin
  if (Pedido.QryPesquisa.IsEmpty) then
    Exit;

  if (Pedido.DsPesquisa.DataSet.State in [DsEdit, DsInsert]) then
    Exit;

  Pedido.CarregarPropriedades;

  IdPedido     := Pedido.Codigo;
  IdPedidoItem := Pedido.CodigoItem;
  IdProduto    := Pedido.CodProduto;

  if not(Pedido.QryPesquisa.IsEmpty) then
  begin
    edtCodigoProduto.Text := IntToStr(Pedido.CodProduto);
    edtProduto.Text       := Pedido.NomeProduto;
    edtQuantidade.Text    := IntToStr(Pedido.Quantidade);
    edtValorProduto.Text  := FloatToStr(Pedido.ValorProduto);
  end
  else
  begin
    edtCodigoProduto.Text := '';
    edtProduto.Text       := '';
    edtQuantidade.Text    := '';
    edtValorProduto.Text  := '';
  end;
end;

procedure TFrmCadPedido.edtClienteDblClick(Sender: TObject);
begin
  SelecionarRegistro(1);
end;

procedure TFrmCadPedido.edtProdutoDblClick(Sender: TObject);
begin
  SelecionarRegistro(2);
end;

procedure TFrmCadPedido.edtQuantidadeExit(Sender: TObject);
begin
  TpOperacao := 2;
  GravarItem;
end;

procedure TFrmCadPedido.edtQuantidadeKeyPress(Sender: TObject; var Key: Char);
begin
  if not (CharInSet (Key, ['0'..'9', #8])) then
    Key := #0;
end;

procedure TFrmCadPedido.edtValorProdutoExit(Sender: TObject);
var
  Valor: Double;
begin
  Valor := StrToFloatDef(fGetSomenteDouble(edtValorProduto.Text, ',', True), 0);

  edtValorProduto.Text := FormatFloat('#,##0.00', Valor);

  TpOperacao := 2;
  GravarItem;
end;

procedure TFrmCadPedido.edtValorProdutoKeyPress(Sender: TObject; var Key: Char);
begin
  if not (CharInSet (Key, ['0'..'9', '.', ',', #8])) then
    Key := #0;

  if (Key = '.') and (Pos('.', edtValorProduto.Text) > 0) then
    Key := #0;

  if (Key = ',') and (Pos(',', edtValorProduto.Text) > 0) then
    Key := #0;
end;

procedure TFrmCadPedido.Excluir;
begin
  if ((IdPedido = 0) or (Pedido.QryGeral.IsEmpty)) then
  begin
    Application.MessageBox('Não há Pedido selecionado para apagar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Exit;
  end;

  if btnInserir.Enabled then
    btnInserir.SetFocus;

  if Application.MessageBox('Deseja realmente apagar o Pedido selecionado ???',
                           ' Atenção', MB_ICONQUESTION + MB_YESNO) <> idYes then Exit;

  PedidoRepo.Excluir(IdPedido, Pedido);
  Pedido.QryGeral.Refresh;
end;

procedure TFrmCadPedido.ExcluirItem;
begin
  if ((IdPedidoItem = 0) or (Pedido.QryPesquisa.IsEmpty)) then
  begin
    Application.MessageBox('Não há Produto selecionado para apagar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Exit;
  end;

  if btnInserirItem.Enabled then
    btnInserirItem.SetFocus;

  if Application.MessageBox('Deseja realmente apagar o Produto selecionado ???',
                           ' Atenção', MB_ICONQUESTION + MB_YESNO) <> idYes then Exit;

  PedidoRepo.ExcluirItem(IdPedidoItem, Pedido);
  PedidoRepo.ListarItem(IdPedido, Pedido);
  AtualizarValorPedido;
end;

procedure TFrmCadPedido.FormActivate(Sender: TObject);
begin
  fControlButtons(True);

  DsDataChange(Pedido.DsGeral, Pedido.DsGeral.DataSet.FieldByName('CODIGO'));

  if not (Pedido.QryPesquisa.IsEmpty) then
    DsItemDataChange(Pedido.DsPesquisa, Pedido.DsPesquisa.DataSet.FieldByName('CODIGO'));
end;

procedure TFrmCadPedido.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Pedido.QryGeral.Close;
  Pedido.QryPesquisa.Close;

  Action := caFree;
end;

procedure TFrmCadPedido.FormCreate(Sender: TObject);
begin
  IdPedido     := 0;
  IdPedidoItem := 0;
  IdCliente    := 0;
  TpOperacao   := 0;

  grdPedido.OnKeyDown     := dbGrdKeyDown;
  grdItemPedido.OnKeyDown := dbGrdKeyDown;

  Pedido := TPedido.Create(FrmPrincipal.Conexao);

  PedidoRepo := TPedidoRepository.Create;
  PedidoRepo.Listar(Pedido);
  PedidoRepo.ListarItem(IdPedido, Pedido);

  nvgPedido.DataSource := Pedido.DsGeral;
  grdPedido.DataSource := Pedido.DsGeral;

  nvgItemPedido.DataSource := Pedido.DsPesquisa;
  grdItemPedido.DataSource := Pedido.DsPesquisa;

  Pedido.DsGeral.OnDataChange    := DsDataChange;
  Pedido.DsPesquisa.OnDataChange := DsItemDataChange;
  Pedido.QryGeral.First;
end;

procedure TFrmCadPedido.GravarItem;
begin
  if not (ValidarPreenchimentoCampos(2)) then
    Exit;

  Pedido.CodPedido    := IdPedido;
  Pedido.CodProduto   := IdProduto;
  Pedido.ValorProduto := StrToFloat(edtValorProduto.Text);
  Pedido.Quantidade   := StrToInt(edtQuantidade.Text);
  Pedido.ValorTotal   := Pedido.Quantidade * Pedido.ValorProduto;

  case (TpOperacao) of
    1: PedidoRepo.AdicionarItem(Pedido);

    2: PedidoRepo.AtualizarItem(Pedido);
  end;

  PedidoRepo.ListarItem(IdPedido, Pedido);

  AtualizarvalorPedido;

  if (TpOperacao = 1) then
    Pedido.QryGeral.Last;
end;

procedure TFrmCadPedido.Inserir;
begin
  TpOperacao := 1;

  edtPedido.Text      := '';
  edtCliente.Text     := '';
  edtValorPedido.Text := '0.00';

  edtData.Text := DateToStr(Now);
  SelecionarRegistro(1);
end;

procedure TFrmCadPedido.InserirItem;
begin
  if ((IdPedido = 0) or (Pedido.QryGeral.IsEmpty)) then
  begin
    Application.MessageBox('Não há Pedido selecionado para esta Operação !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);

    Exit;
  end;

  TpOperacao := 1;

  edtCodigoProduto.Text := '';
  edtProduto.Text       := '';
  edtQuantidade.Text    := '1';
  edtValorProduto.Text  := '0.00';

  SelecionarRegistro(2);
end;

procedure TFrmCadPedido.SelecionarRegistro(TipoRegistro: Integer);
begin
  try
    if not Assigned (FrmSelecao) then
      FrmSelecao := TFrmSelecao.Create(Self);

    if (TpOperacao = 0) then
      TpOperacao := 2;

    case TipoRegistro of
      1:
      begin
        Pedido.SelecionarRegistro(1);
        FrmSelecao.CriarColunasCliente;
      end;

      2:
      begin
        Pedido.SelecionarRegistro(2);
        FrmSelecao.CriarColunasProduto;
      end;
    end;

    FrmSelecao.grdSelecao.DataSource := Pedido.DsSelecao;

    FrmSelecao.ShowModal;

    if (FrmSelecao.ModalResult = mrOk) then
    begin
      case (TipoRegistro) of
      1:
        begin
          if (TpOperacao = 1) then
          begin
            Pedido.Data  := Now;
            Pedido.Valor := 0;
            PedidoRepo.Adicionar(Pedido);
          end
          else
            PedidoRepo.Atualizar(Pedido);

          Pedido.QryGeral.Refresh
        end;

        2:
        begin
          if (TpOperacao = 1) then
          begin
            Pedido.CodPedido  := IdPedido;
            Pedido.Quantidade := 1;
            Pedido.ValorTotal := Pedido.ValorProduto;
            PedidoRepo.AdicionarItem(Pedido);
          end
          else
          begin
            Pedido.CodPedido    := IdPedido;
            Pedido.ValorTotal   := Pedido.ValorProduto * StrToInt(edtQuantidade.Text);
            PedidoRepo.AtualizarItem(Pedido);
          end;

          PedidoRepo.ListarItem(IdPedido, Pedido);
          AtualizarValorPedido;
        end;
      end;

      Pedido.CarregarPropriedades;
    end
    else
    begin
      Pedido.QryGeral.Last;
      Pedido.QryPesquisa.Last;
    end;

  finally
    FreeAndNil(FrmSelecao);
  end;
end;

function TFrmCadPedido.ValidarPreenchimentoCampos(Tipo: Integer): Boolean;
begin
  case Tipo of
    1:
    begin
      if (edtData.Text = '') then
      begin
        Application.MessageBox('A Data do Pedido é obrigatório !!!',
                               ' Atenção', MB_ICONINFORMATION + MB_OK);
        Result := False;
        Exit;
      end;

      if (edtCliente.Text = '') then
      begin
        Application.MessageBox('O Cliente do Pedido é obrigatório !!!',
                               ' Atenção', MB_ICONINFORMATION + MB_OK);
        Result := False;
        Exit;
      end;
    end;

    2:
    begin
      if ((IdPedido = 0) or (Pedido.QryGeral.IsEmpty)) then
      begin
        Application.MessageBox('Não há Pedido selecionado para esta Operação !!!',
                               ' Atenção', MB_ICONINFORMATION + MB_OK);
        Result := False;
        Exit;
      end;
      if (edtProduto.Text = '') then
      begin
        Application.MessageBox('O Produto é obrigatório !!!',
                               ' Atenção', MB_ICONINFORMATION + MB_OK);
        Result := False;
        Exit;
      end;

      if (edtQuantidade.Text = '') then
      begin
        Application.MessageBox('A Quantidade do Produto é obrigatório !!!',
                               ' Atenção', MB_ICONINFORMATION + MB_OK);
        Result := False;
        Exit;
      end;

      if (edtValorProduto.Text = '') then
      begin
        Application.MessageBox('O Valor do Produto é obrigatório !!!',
                               ' Atenção', MB_ICONINFORMATION + MB_OK);
        Result := False;
        Exit;
      end;
    end;
  end;

  Result := True;
end;

end.
