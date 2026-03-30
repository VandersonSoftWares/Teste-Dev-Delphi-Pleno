unit untCadProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, clsProduto,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteDef, FireDAC.Stan.Intf, Data.DB,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.VCLUI.Wait, FireDAC.Comp.UI, FireDAC.Comp.Client,
  untIProduto, IProduto, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Functions,
  Vcl.Mask;

type
  TFrmCadProduto = class(TForm)
    lblCodigo: TLabel;
    lblNome: TLabel;
    lblCidade: TLabel;
    grdProduto: TDBGrid;
    nvgProduto: TDBNavigator;
    edtCodigo: TEdit;
    edtNome: TEdit;
    btnInserir: TBitBtn;
    btnAtualicar: TBitBtn;
    btnExcluir: TBitBtn;
    btnGravar: TBitBtn;
    btnCancelar: TBitBtn;
    edtValor: TMaskEdit;
    procedure edtValorKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnInserirClick(Sender: TObject);
    procedure btnAtualicarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure edtValorExit(Sender: TObject);
  private
    IdProduto: Integer;
    TpOperacao: Integer;

    procedure Inserir;
    procedure Atualizar;
    procedure Excluir;
    procedure Gravar;
    procedure Cancelar;

    function ValidarPreenchimentoCampos: Boolean;
    procedure DsDataChange(Sender: TObject; Field: TField);
    procedure dbGrdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    { Private declarations }
  public
    Produto: TProduto;
    ProdutoRepo: IProdutoRepository;
    { Public declarations }
  end;

var
  FrmCadProduto: TFrmCadProduto;

implementation

uses
  untPrincipal;

{$R *.dfm}

procedure TFrmCadProduto.Atualizar;
begin
  fControlButtons(False);

  TpOperacao := 2;
  edtNome.SetFocus;
end;

procedure TFrmCadProduto.btnAtualicarClick(Sender: TObject);
begin
  Atualizar;
end;

procedure TFrmCadProduto.btnCancelarClick(Sender: TObject);
begin
  Cancelar;
end;

procedure TFrmCadProduto.btnExcluirClick(Sender: TObject);
begin
  Excluir;
end;

procedure TFrmCadProduto.btnGravarClick(Sender: TObject);
begin
  Gravar;
end;

procedure TFrmCadProduto.btnInserirClick(Sender: TObject);
begin
  Inserir;
end;

procedure TFrmCadProduto.Cancelar;
begin
  if ((IdProduto <> 0) and (IdProduto <> null)) then
    Produto.QryGeral.Locate('CODIGO', IdProduto, []);

  fControlButtons(True);
end;

procedure TFrmCadProduto.dbGrdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (shift =[ssctrl]) and (key = vk_delete) then abort;
  if (key = vk_delete) then abort;
  if (key = vk_insert) then abort;
  if (key = Vk_tab) then abort;
  if (key = vk_Escape) then abort;
end;

procedure TFrmCadProduto.DsDataChange(Sender: TObject; Field: TField);
begin
  if (Produto.DsGeral.DataSet.State in [DsEdit, DsInsert]) then
    Exit;

  Produto.CarregarPropriedades;

  IdProduto := Produto.Codigo;

  edtCodigo.Text := IntToStr(IdProduto);
  edtNome.Text   := Produto.Nome;
  edtValor.Text  := FloatToStr(Produto.Valor);
end;

procedure TFrmCadProduto.edtValorExit(Sender: TObject);
var
  Valor: Double;
begin
  Valor      := StrToFloatDef(fGetSomenteDouble(edtValor.Text, ',', True), 0);
  edtValor.Text := FormatFloat('#,##0.00', Valor);
end;

procedure TFrmCadProduto.edtValorKeyPress(Sender: TObject; var Key: Char);
begin
  if not (CharInSet (Key, ['0'..'9', '.', ',', #8])) then
    Key := #0;

  if (Key = '.') and (Pos('.', edtValor.Text) > 0) then
    Key := #0;

  if (Key = ',') and (Pos(',', edtValor.Text) > 0) then
    Key := #0;
end;

procedure TFrmCadProduto.Excluir;
begin
  if ((IdProduto = 0) or (Produto.QryGeral.IsEmpty)) then
  begin
    Application.MessageBox('Não há Produto selecionado para apagar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Exit;
  end;

  if btnInserir.Enabled then
    btnInserir.SetFocus;

  if Application.MessageBox('Deseja realmente apagar o Produto selecionado ???',
                           ' Atenção', MB_ICONQUESTION + MB_YESNO) <> idYes then Exit;

  ProdutoRepo.Excluir(IdProduto, Produto);
end;

procedure TFrmCadProduto.FormActivate(Sender: TObject);
begin
  fControlButtons(True);

  DsDataChange(Produto.DsGeral, Produto.DsGeral.DataSet.FieldByName('CODIGO'));
end;

procedure TFrmCadProduto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Produto.QryGeral.Close;

  Action := caFree;
end;

procedure TFrmCadProduto.FormCreate(Sender: TObject);
begin
  IdProduto  := 0;
  TpOperacao := 0;

  grdProduto.OnKeyDown := dbGrdKeyDown;

  Produto := TProduto.Create(FrmPrincipal.Conexao);

  ProdutoRepo := TProdutoRepository.Create;
  ProdutoRepo.Listar(Produto);

  nvgProduto.DataSource := Produto.DsGeral;
  grdProduto.DataSource := Produto.DsGeral;

  Produto.DsGeral.OnDataChange := DsDataChange;
end;

procedure TFrmCadProduto.Gravar;
begin
  if not (ValidarPreenchimentoCampos) then
    Exit;

  Produto.Nome  := edtNome.Text;
  Produto.Valor := StrToFloat(edtValor.Text);

  case (TpOperacao) of
    1: ProdutoRepo.Adicionar(Produto);

    2: ProdutoRepo.Atualizar(Produto);
  end;

  Produto.QryGeral.Refresh;

  if (TpOperacao = 1) then
    Produto.QryGeral.Last;

  fControlButtons(True);
end;

procedure TFrmCadProduto.Inserir;
begin
  fControlButtons(False);

  TpOperacao := 1;

  edtCodigo.Text := '';
  edtNome.Text   := '';
  edtValor.Text  := '';
  edtNome.SetFocus;
end;

function TFrmCadProduto.ValidarPreenchimentoCampos: Boolean;
begin
  if (edtNome.Text = '') then
  begin
    Application.MessageBox('O Nome do Produto é obrigatório !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  if (edtValor.Text = '') then
  begin
    Application.MessageBox('O Valor do Produto é obrigatório !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  if (Length(edtNome.Text) > 60) then
  begin
    Application.MessageBox('O Nome do produto São 60 Caracteres, por favor arrumar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  if (Length(edtValor.Text) > 10) then
  begin
    Application.MessageBox('O Valor do Produto tem que ser no formato Real X.XXX,XX, por favor arrumar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
