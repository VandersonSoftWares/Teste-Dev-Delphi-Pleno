unit Biblioteca.uFuncoesInterface;

{********************************************************************************
Argus - 2023
Projeto: Apoio Operacional

Unit desenvolvida com o objetivo de criar a camada de interface,
inicialmente com as funcões criadas para uso
do projeto Apoio Operacional.

Desenvolvedor: Will - william.oliveira@argus.srv.br
********************************************************************************}

interface

Uses
  Classes, StrUtils, System.SysUtils, Vcl.Dialogs, System.Types,
  System.IOUtils, System.Character, Vcl.Forms, ShellAPI,
  Winapi.Windows, System.Generics.Collections,
  System.Rtti, System.TypInfo, Winapi.ShlObj,
  Vcl.StdCtrls,

  // Argus
  uFuncoesInterface;

type
  TFuncoesImplementacao = class(TInterfacedObject, IFuncoesInterface)

  public
    // Functions
    function Crypt(Opcao: Integer; Dados: String): String;
    function Criptografar(const Valor: string): string;
    function Decriptografar(const Valor: string): string;
    function FullPathToFile(const sFileName: string): string;
    function GetFolder: string;
    function ListFileExt(const sFolder, sExt: string): TStringList;
    function VerificaUltimoCaractereLink(sLink: string): string;
    function ExcluirArquivo(const fullPathFile: string): Boolean;
    function RemoverQuebrasDeLinha(const str: string): string;
    function DataCriacaoMenorQueAtual(const Arquivo: string): Boolean;
    function CopiarArquivo(const fullPathFile, copyFullPathFile: string): Boolean;
    function GetProcMethodName(ThreadType: TClass; Code: Pointer): string;
    function LoadComboBoxItem(const valor: string; const combobox: TComboBox): Integer;
    function BoolToSorN(const valor: Boolean): String;

    // Procedures
    procedure RegLog(const texto, arquivoNome: string);
    procedure AbrirArquivoNoDiretorioEXE(const nomeArquivo: string);
    procedure MoverArquivo(const fullPathFile, newFullPathFile: string);
    procedure LiberarMemoria;
    procedure RefreshFileFolder(fullPathFile: string);

  end;

  function Metodo: IFuncoesInterface;

implementation

// Will - Essa é a funçao principal, que chama todas as demais funcoes da interface
// Ela implementa a classe de interface, chama o método, devolve o resultado e se destrói automaticamente.
function Metodo: IFuncoesInterface;
var
  callMetodo: TFuncoesImplementacao;
begin
  try
    try
      callmetodo := TFuncoesImplementacao.Create;
      Result := callMetodo;
      callmetodo := nil;
    except
      on E: Exception do
      begin
        //to do com log
        raise;
      end;
    end;

  finally
    callMetodo.Free;
  end;
end;

//----------------------------------------------------------------------------------------------------------------------------------------------

// Will - ApoioOperacional
function TFuncoesImplementacao.Crypt(Opcao: Integer; Dados: String): String;
var
  KeyLen: Integer;
  KeyPos: Integer;
  OffSet: Integer;
  Dest, Key: String;
  SrcPos: Integer;
  SrcAsc: Integer;
  TmpSrcAsc: Integer;
  Range: Integer;
begin
  if (Dados = '') then
  begin
    Result := '';
    Exit
  end;

  Key := 'YUQ23DF90WI5EhjjhjrNMCXXL';
  Dest := '';
  KeyLen := Length(Key);
  KeyPos := 0;
  SrcPos := 0;
  SrcAsc := 0;
  Range := 256;

  if (Opcao = 0) then
  begin
    Randomize;
    OffSet := Random(Range);
    Dest := Format('%1.2x', [OffSet]);

    for SrcPos := 1 to Length(Dados) do
    begin
      SrcAsc := (Ord(Dados[SrcPos]) + OffSet) Mod 255;
      if KeyPos < KeyLen then
        KeyPos := KeyPos + 1
      else
        KeyPos := 1;

      SrcAsc := SrcAsc Xor Ord(Key[KeyPos]);
      Dest := Dest + Format('%1.2x', [SrcAsc]);
      OffSet := SrcAsc;
    end;
  end
  else
  if (Opcao = 1) then
  begin
    OffSet := StrToInt('$' + copy(Dados, 1, 2));
    // <--------------- adiciona o $ entra as aspas simples
    SrcPos := 3;
    repeat
      SrcAsc := StrToInt('$' + copy(Dados, SrcPos, 2));
      // <--------------- adiciona o $ entra as aspas simples
      if (KeyPos < KeyLen) Then
        KeyPos := KeyPos + 1
      else
        KeyPos := 1;
      TmpSrcAsc := SrcAsc Xor Ord(Key[KeyPos]);
      if TmpSrcAsc <= OffSet then
        TmpSrcAsc := 255 + TmpSrcAsc - OffSet
      else
        TmpSrcAsc := TmpSrcAsc - OffSet;
      Dest := Dest + Chr(TmpSrcAsc);
      OffSet := SrcAsc;
      SrcPos := SrcPos + 2;
    until (SrcPos >= Length(Dados));
  end;

  Result := Dest;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.Criptografar(const Valor: string): string;
begin
  Result := Crypt(0, Valor);
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.Decriptografar(const Valor: string): string;
begin
  Result := Crypt(1, Valor);
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.FullPathToFile(const sFileName: string): string;
begin
  Result := ExtractFilePath(ParamStr(0)) + sFileName;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.GetFolder: string;
var
  FileOpenDialog: TFileOpenDialog;
begin
  Result := '';
  FileOpenDialog := TFileOpenDialog.Create(nil);

  try
    FileOpenDialog.Options := [fdoPickFolders, fdoPathMustExist];

    if FileOpenDialog.Execute then
      Result := FileOpenDialog.FileName;

  finally
    FreeAndNil(FileOpenDialog);
  end;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.ListFileExt(const sFolder, sExt: string): TStringList;
var
  arquivos: TStringDynArray;
  arquivo: string;
begin
  Result := TStringList.Create;
  arquivos := TDirectory.GetFiles(sFolder, '*.' + sExt);

  for arquivo in arquivos do
    Result.Add(arquivo);
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.VerificaUltimoCaractereLink(sLink: string): string;
var
  newLink: string;
  ultimoCaractere: Char;
begin
  newLink := sLink;

  while Length(sLink) > 0 do
  begin
    ultimoCaractere := newLink[Length(newLink)];

    if not (ultimoCaractere.IsLetterOrDigit) then
      Delete(newLink, Length(newLink), 1)
    else
      Break;
  end;

  Result:= newLink;
end;

// Will - ApoioOperacional
procedure TFuncoesImplementacao.RegLog(const texto, arquivoNome: string);
var
  arquivoLog: TextFile;
  caminhoArquivoLog: string;

begin
  if Trim(texto) = '' then
    Exit;

  caminhoArquivoLog := FullPathToFile(arquivoNome);
  AssignFile(arquivoLog, caminhoArquivoLog);

  try
    if not FileExists(caminhoArquivoLog) then
      Rewrite(arquivoLog)
    else
      Append(arquivoLog);

    try
      Writeln(arquivoLog, FormatDateTime('dd/mm/yyyy hh:nn:ss', Now) + ': ' + RemoverQuebrasDeLinha(texto));
    finally
      CloseFile(arquivoLog);
    end;

  except
    on E: Exception do
    begin
      AssignFile(arquivoLog, caminhoArquivoLog);

      try
        Append(arquivoLog);
        Writeln(arquivoLog, 'Ocorreu um erro ao gravar o log: ' + RemoverQuebrasDeLinha(E.Message));
      finally
        CloseFile(arquivoLog);
      end;
    end;
  end;
end;

// Will - ApoioOperacional
procedure TFuncoesImplementacao.AbrirArquivoNoDiretorioEXE(const nomeArquivo: string);
var
  caminhoArquivo: string;
begin
  caminhoArquivo := FullPathToFile(nomeArquivo);

  if FileExists(caminhoArquivo) then
  begin
    try
      ShellExecute(0, 'open', PChar(caminhoArquivo), nil, nil, SW_SHOWNORMAL);

    finally
      Application.ProcessMessages;
    end;
  end;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.ExcluirArquivo(const fullPathFile: string): Boolean;
begin
  Result := False;

  if not TFile.Exists(fullPathFile) then
    Exit;

  try
    TFile.Delete(fullPathFile);
    Application.ProcessMessages;
    Result := True;

  Finally
    RefreshFileFolder(fullPathFile);
  end;
end;

// Will - ApoioOperacional
procedure TFuncoesImplementacao.MoverArquivo(const fullPathFile, newFullPathFile: string);
begin
  try
    if ExcluirArquivo(newFullPathFile) then
    begin
      while (TFile.Exists(newFullPathFile)) do
        RefreshFileFolder(newFullPathFile);
    end;

    if CopiarArquivo(fullPathFile, newFullPathFile) then
    begin
      while (not TFile.Exists(newFullPathFile)) do
        RefreshFileFolder(newFullPathFile);
    end;

  finally
    RefreshFileFolder(newFullPathFile);
    RefreshFileFolder(fullPathFile);
  end;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.RemoverQuebrasDeLinha(const str: string): string;
var
  i: Integer;
begin
  Result := str;

  for i := Length(Result) downto 1 do
  begin
    if (Result[i] = #13) or (Result[i] = #10) then
      Result[i] := ' ';
  end;
end;

// Will - ApoioOperacional
procedure TFuncoesImplementacao.LiberarMemoria;
var
  MainHandle : THandle;
begin
  MainHandle := OpenProcess(PROCESS_ALL_ACCESS, False, GetCurrentProcessID);

  if MainHandle <> 0 then
  begin
    try
      SetProcessWorkingSetSize(MainHandle, $FFFFFFFF, $FFFFFFFF);
    finally
      CloseHandle(MainHandle);
    end;
  end;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.DataCriacaoMenorQueAtual(const Arquivo: string): Boolean;
var
  DataCriacao, DataAtual: TDateTime;
begin
  Result := False;

  if not FileExists(Arquivo) then
    Exit;

  DataCriacao := FileDateToDateTime(FileAge(Arquivo));
  DataAtual := Date;

  Result := Trunc(DataCriacao) < Trunc(DataAtual);
end;

// Will - ApoioOperacional
procedure TFuncoesImplementacao.RefreshFileFolder(fullPathFile: string);
var
  sFolder: string;
begin
  sFolder := ExtractFilePath(fullPathFile);
  SHChangeNotify(SHCNE_UPDATEITEM, SHCNF_PATH, PChar(sFolder), nil);
  Application.ProcessMessages;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.CopiarArquivo(const fullPathFile, copyFullPathFile: string): Boolean;
begin
  Result := True;

  try
    TFile.Copy(fullPathFile, copyFullPathFile);
    RefreshFileFolder(copyFullPathFile);

  except
    Result := False;
  end;
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.GetProcMethodName(ThreadType: TClass; Code: Pointer): string;
var
  Context: TRttiContext;
  TypeInfo: TRttiType;
  Method: TRttiMethod;

begin
  Context := TRttiContext.Create;

  try
    TypeInfo := Context.GetType(ThreadType);

    for Method in TypeInfo.GetMethods do
    begin
      if Method.CodeAddress = Code then
      begin
        Result := Method.Name;
        Exit;
      end;
    end;
  finally
    Context.Free;
  end;

  Result := 'Unknown';
end;

// Will - ApoioOperacional
function TFuncoesImplementacao.LoadComboBoxItem(const valor: string; const combobox: TComboBox): Integer;
var
  Index: Integer;
begin
  for Index := 0 to combobox.Items.Count - 1 do
  begin
    if combobox.Items[Index] = valor then
    begin
      combobox.ItemIndex := Index;
      Result := Index;
    end;
  end;
end;

// Will - ARG-04
function TFuncoesImplementacao.BoolToSorN(const valor: Boolean): String;
begin
  Result := 'N';

  if valor = True then
    Result := 'S';
end;

end.
