unit untCadCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, clsCliente,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteDef, FireDAC.Stan.Intf, Data.DB,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.VCLUI.Wait, FireDAC.Comp.UI, FireDAC.Comp.Client,
  untICliente, ICliente, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Functions;

type
  TFrmCadCliente = class(TForm)
    grdCliente: TDBGrid;
    nvgCliente: TDBNavigator;
    edtCodigo: TEdit;
    edtNome: TEdit;
    edtCidade: TEdit;
    edtUF: TEdit;
    lblCodigo: TLabel;
    lblNome: TLabel;
    lblCidade: TLabel;
    lblUF: TLabel;
    btnInserir: TBitBtn;
    btnAtualicar: TBitBtn;
    btnExcluir: TBitBtn;
    btnGravar: TBitBtn;
    btnCancelar: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnInserirClick(Sender: TObject);
    procedure btnAtualicarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    IdCliente: Integer;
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
    Cliente: TCliente;
    ClienteRepo: IClienteRepository;
    { Public declarations }
  end;

var
  FrmCadCliente: TFrmCadCliente;

implementation

uses
  untPrincipal;

{$R *.dfm}

procedure TFrmCadCliente.Atualizar;
begin
  fControlButtons(False);

  TpOperacao := 2;
  edtNome.SetFocus;
end;

procedure TFrmCadCliente.btnAtualicarClick(Sender: TObject);
begin
  Atualizar;
end;

procedure TFrmCadCliente.btnCancelarClick(Sender: TObject);
begin
  Cancelar;
end;

procedure TFrmCadCliente.btnExcluirClick(Sender: TObject);
begin
  Excluir;
end;

procedure TFrmCadCliente.btnGravarClick(Sender: TObject);
begin
  Gravar;
end;

procedure TFrmCadCliente.btnInserirClick(Sender: TObject);
begin
  Inserir;
end;

procedure TFrmCadCliente.Cancelar;
begin
  if ((IdCliente <> 0) and (IdCliente <> null)) then
    Cliente.QryGeral.Locate('CODIGO', IdCliente, []);

  fControlButtons(True);
end;

procedure TFrmCadCliente.dbGrdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (shift =[ssctrl]) and (key = vk_delete) then abort;
  if (key = vk_delete) then abort;
  if (key = vk_insert) then abort;
  if (key = Vk_tab) then abort;
  if (key = vk_Escape) then abort;
end;

procedure TFrmCadCliente.DsDataChange(Sender: TObject; Field: TField);
begin
  if (Cliente.DsGeral.DataSet.State in [DsEdit, DsInsert]) then
    Exit;

  Cliente.CarregarPropriedades;

  IdCliente := Cliente.Codigo;

  edtCodigo.Text := IntToStr(IdCliente);
  edtNome.Text   := Cliente.Nome;
  edtCidade.Text := Cliente.Cidade;
  edtUF.Text     := Cliente.UF;
end;

procedure TFrmCadCliente.Excluir;
begin
  if ((IdCliente = 0) or (Cliente.QryGeral.IsEmpty)) then
  begin
    Application.MessageBox('Não há Cliente selecionado para apagar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Exit;
  end;

  if btnInserir.Enabled then
    btnInserir.SetFocus;

  if Application.MessageBox('Deseja realmente apagar o Cliente selecionado ???',
                           ' Atenção', MB_ICONQUESTION + MB_YESNO) <> idYes then Exit;

  ClienteRepo.Excluir(IdCliente, Cliente);
end;

procedure TFrmCadCliente.FormActivate(Sender: TObject);
begin
  fControlButtons(True);

  DsDataChange(Cliente.DsGeral, Cliente.DsGeral.DataSet.FieldByName('CODIGO'));
end;

procedure TFrmCadCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Cliente.QryGeral.Close;

  Action := caFree;
end;

procedure TFrmCadCliente.FormCreate(Sender: TObject);
begin
  IdCliente  := 0;
  TpOperacao := 0;

  grdCliente.OnKeyDown := dbGrdKeyDown;

  Cliente := TCliente.Create(FrmPrincipal.Conexao);

  ClienteRepo := TClienteRepository.Create;
  ClienteRepo.Listar(Cliente);

  nvgCliente.DataSource := Cliente.DsGeral;
  grdCliente.DataSource := Cliente.DsGeral;

  Cliente.DsGeral.OnDataChange := DsDataChange;
end;

procedure TFrmCadCliente.Gravar;
begin
  if not (ValidarPreenchimentoCampos) then
    Exit;

  Cliente.Nome   := edtNome.Text;
  Cliente.Cidade := edtCidade.Text;
  Cliente.UF     := edtUF.Text;

  case (TpOperacao) of
    1: ClienteRepo.Adicionar(Cliente);

    2: ClienteRepo.Atualizar(Cliente);
  end;

  Cliente.QryGeral.Refresh;

  if (TpOperacao = 1) then
    Cliente.QryGeral.Last;

  fControlButtons(True);
end;

procedure TFrmCadCliente.Inserir;
begin
  fControlButtons(False);

  TpOperacao := 1;

  edtCodigo.Text := '';
  edtNome.Text   := '';
  edtCidade.Text := '';
  edtUF.Text     := '';
  edtNome.SetFocus;
end;

function TFrmCadCliente.ValidarPreenchimentoCampos: Boolean;
begin
  if (edtNome.Text = '') then
  begin
    Application.MessageBox('O Nome do cliente é obrigatório !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  if (edtCidade.Text = '') then
  begin
    Application.MessageBox('A Cidade do cliente é obrigatório !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  if (Length(edtNome.Text) > 60) then
  begin
    Application.MessageBox('O Nome do cliente São 60 Caracteres, por favor arrumar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  if (Length(edtCidade.Text) > 40) then
  begin
    Application.MessageBox('A Cidade do cliente São 40 Caracteres, por favor arrumar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  if (Length(edtUF.Text) > 2) then
  begin
    Application.MessageBox('A UF São 2 Caracteres, por favor arrumar !!!',
                           ' Atenção', MB_ICONINFORMATION + MB_OK);
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
