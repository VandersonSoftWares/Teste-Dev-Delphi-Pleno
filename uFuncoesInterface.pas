unit uFuncoesInterface;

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
  Classes, System.SysUtils, Vcl.StdCtrls;

type
  IFuncoesInterface = interface
    ['{CEC6D9CB-2727-4BCA-A7EE-8F48F38AE4CB}']
    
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
    // -


  end;

implementation

end.
