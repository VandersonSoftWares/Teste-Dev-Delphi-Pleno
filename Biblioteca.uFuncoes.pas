unit Biblioteca.uFuncoes;

interface

Uses
  Classes, System.SysUtils, System.Types, Vcl.DBGrids, Windows, Forms, Vcl.Controls,
  Data.DB, Vcl.ExtCtrls, Vcl.Grids, Vcl.Mask, System.Variants, MaskUtils, System.StrUtils,
  Vcl.ComCtrls, System.UITypes, Vcl.StdCtrls, Vcl.Graphics, System.Character,
  Vcl.DBCtrls, Vcl.Menus, System.Generics.Collections, System.IOUtils, ShellAPI,
  System.Rtti, System.TypInfo,
  // Argus
  Biblioteca.uTipos;



Type
  THeightDBGrid = class (TDBGrid)
    Procedure AllRows(DBGrid: TDBGrid; NewHeight: Word);
  End;

  TIsWow64Process = function(Handle:THandle; var IsWow64 : BOOL) : BOOL; stdcall;

  TFmtTimeToStr = (tmeHHMM, tmeHHMMSS);
  TAcaoCriptogracia = (acCriptografar, acDescriptografar);
//  TFmtDateTimeToStr = (dttDDMMYYYY_HHMM, dttDDMMYYYY_HHMMSS);

  TRetTelefoneFmt = Record
    Invalido      : Boolean;
    DDD           : String;
    Telefone      : String;
    Prefixo       : String;
    Sufixo        : String;
    Movel         : Boolean;
    Internacional : Boolean;

    Function isValido: Boolean;
    Function getDDDTelefone: String;

    Function getDDDTelefoneMask(RemoverParenteses: Boolean = False): String;
  End;

  TFuncoes = Class(TObject)
  Private

  Public
    Class Procedure ColumnOnGetTextVazio(Sender: TField; Var Text: String; DisplayText: Boolean);

    Class Function getPassword(QtdeCaracteres: Integer; SomenteLetras: Boolean = False): String;
    Class Function getAPIToken(QtdeCaracteres: Integer): String;
    Class Function getChaveAtivacao: String;
    Class Function getNewGuidNameFrame: String;
    Class Function getNewGuidFileName: String;

    Class Function getNomeComputador: String;
    Class Function getEnderecoIPLocal: String;
    Class Function getUsuarioLogadoWindows: String;

    Class Function getVersaoExe(const Filename: String): String; OverLoad;
    Class Function getVersaoExe(const pID: Cardinal): String; OverLoad;
    Class Function ConcatToStringList(Valores, Separador: String): TStringList;

    Class Procedure MontaCheckBoxDBGrid(DBGrid: TDBGrid; Column: TColumn; Rect: TRect; NomeCampo: String; ValorChecked: String='1');
    Class Procedure MontaCheckBoxDBGrid_Ex(DBGrid: TDBGrid; Column: TColumn; Rect: TRect; NomeCampo: String; ValorChecked: String='1');
    Class Procedure MontaCheckBoxDBGridBookmark(DBGrid: TDBGrid; Column: TColumn; Rect: TRect; NomeCampo: String);
    Class Procedure MontaImagemDBGrid(DBGrid: TDBGrid; Column: TColumn; Rect: TRect; NomeCampo: String; Imagem: TImage);
    Class Procedure ExibeHandPointDBGrid(DBGrid: TDBGrid; FieldName: String; X, Y: Integer); OverLoad;
    Class Procedure ExibeHandPointDBGrid(DBGrid: TDBGrid; FieldName: String; X, Y: Integer; Out retColumn: TColumn); OverLoad;

    Class Function ExibirMsgCampoObrigatorio(Campo: String; ControleFoco: TWinControl): Boolean; OverLoad;
    Class Function ExibirMsgCampoObrigatorio(Campo: String; ControleFoco: TWinControl; IgnorarFoco: Boolean; Out retMsg: String): Boolean; OverLoad;
    Class Function ExibirMsgValidacao(ControleFoco: TWinControl; Msg: String): Boolean;

    Class Procedure ZebrarGrid(DBGrid: TDBGrid; Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);

    Class Function FormatarSegundos(Segundos: Int64; IncluirHora: Boolean): String;   //15 Segundos -> 0 min 15 seg
    class function FormatSegToHHmmss(Seconds: Integer; FmtTimeToStr: TFmtTimeToStr): String; //15 Segundos -> 00:15

    Class Function isTelefoneCelular(DDD, Telefone: String): Boolean;

    Class Function getSomenteNumeros(Valor: String; CharExtra: String): String;
    Class Function getSomenteDouble(Valor, CaracterDecimal: String; AutoCorrigir: Boolean): String;
    Class Function getSomenteLetrasNumeros(Valor, CharExtra: String): String;
    Class Function getValidosNomeArquivo(Valor: String): String;

    Class Function getDDDTelefoneUnmask(DDDTelefone: String): String;
    Class Function getDDDTelefoneMask(DDDTelefone: String): String;
    Class Function getTelefoneFmt(DDDTelefone: String): TRetTelefoneFmt;
    Class Function isDDDValido(DDD: String): Boolean;
    Class Function getCPFCNPJFmt(pDocumento: String; Masked: Boolean): String;

    Class Function getCEPFmt(CEP: String; Masked: Boolean): String;
    Class Function IsCEPValido(CEP, UF: String): Boolean;

    Class Procedure setFormatFloat_Reais(ValorFloat: String; edtCampo: TEdit; CorTextoNegativo: TColor = clMaroon);
    Class Function getFormatInteger(Valor: Integer): String;
    Class Function getFormatFloat(Valor: Double; Decimais: Integer): String;

    Class Function addColunaGrid(DBGrid: TDBGrid; Alinhamento: TAlignment; FieldName, Caption: String; Width: Integer): TColumn;
    Class Function getColunaGrid(DBGrid: TDBGrid; FieldName: String): TColumn;
    Class Function getListaIDSelecionado(DBGrid: TDBGrid; IDFieldName: String): TStringList;
    Class Function getListaID(DBGrid: TDBGrid; IDFieldName: String): TStringList;

    Class Function isCNPJValido(NumCNPJ: String): Boolean;
    Class Function isCPFValido(CPF: String) : Boolean;
    Class Function isEmailValido(Email: String) : Boolean;
    Class Function getIdade(DataAtual, DataNascimento: TDateTime): Integer;

    Class Function NomeNormalCase(Nome: String): String;
    Class Function getPrimeiroUltimoNome(Nome: String; NormalCase: Boolean): String;
    Class Function getPrimeiroNome(Nome: String; NormalCase: Boolean): String;
    Class Function getUltimoNome(Nome: String; NormalCase: Boolean): String;

    Class Function getLabelLancamento(Usuario: String): String;

    Class Function StrToTimeDef(StrValor: String; Def: TTime): TTime;
    Class Function TimeToStr(Valor: TTime; FmtTimeToStr: TFmtTimeToStr): String;
    Class Function DateTimeToStr(Valor: TDateTime; FmtTimeToStr: TFmtTimeToStr): String;
    Class Function DateToStr(Valor: TDate): String;
    Class Function StrToDateTimeDef(Valor: String; Def: TDateTime): TDateTime;
    Class Function TimeToHourCent(Valor: TTime): Double;
    Class Function DateToStrShortDate(Valor: TDate): String;
    Class Function DaysBetweenOf30(dtInicial, dtFinal : TDateTime) : Integer;

    Class Function StrYYYYMMDD_ToDate(Valor: String): TDate;
    Class Function StrISO8601ToDateTime(Valor: String): TDateTime;

    Class Function DateToWeek(Data: TDate; Abreviado: Boolean): String;

    Class Function StrToFloatDef(StrValor: String; Def: Double): Double;
    //Class Function FloatToStr(Valor: Double): String;

    Class Procedure ComboBoxKeyDownLimpar(Sender: TObject; var Key: Word; Shift: TShiftState);
    Class Function  ComboBoxKeyGetValue(DBLookupComboBox : TDBLookupComboBox) : String;
    Class Procedure ComboBoxCarregarPeriodoMensal(comboBox: TComboBox; MesesRetroativos: Integer);
    //Class Function ComboBoxPeriodoMensalToInicioFim(Index: Integer): Boolean;

    Class Function MemoryStreamToString(M: TMemoryStream): String; static;

    Class Function MouseDownShowMenuHide(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean;
    Class Function FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean): Boolean;

    Class Function Criptografia(Action: TAcaoCriptogracia; Src: string): String; Static;
    Class Function isCriptografado(Src: String): Boolean;

    Class Function isObjectExcelAvailable: Boolean;

    Class Function ParseStrToArray(const Cmd, Separador: String): TArguments; static;

    Class Procedure RichTextReplace(RichEdit: TRichEdit; OldString, NewString: String);
    Class Procedure RichTextAddLine(RichEdit: TRichEdit; Texto: String; Font: TFontName; Style: TFontStyles; Size: Integer);

    Class Procedure KeyPressValor(Edit: TEdit; Var Key: Char);

    Class Function getIncDataHora(AgendaDiaHoraMin: TAgendaDiaHoraMin; DataHoraRef: TDateTime): TDateTime;
    Class Function getAgendaDiaHoraMin(Dia, Hora, Minuto: Integer): TAgendaDiaHoraMin;

    Class Procedure CarregarImagemPNG(mStream: TMemoryStream; ComponenteImagem: TImage; DestrutirStream: Boolean);
    Class Function CapturaTela: TBitmap;

    Class Function isAppResponding(hHandle: Cardinal): Boolean; static;

    Class Procedure BuscarPelaDBGrid(DBGrid: TDBGrid; Palavra: String; pFieldName: String='');
    Class Procedure HideNullColumnsDBGrid(DBGrid: TDBGrid; Out PossuiAlgumValor: Boolean);

    Class Function GetSpecialFolderPath(CSIDLFolder: Integer): String;
    Class Function GetSpecialFolderPath_Desktop: String;

    Class Procedure CriarAtalho(sExeFileName, sParams, sIconFileName, sLnkFileName: String);

    Class Function isApp64BitsProcess(dwProcessId: DWORD): Boolean;
    Class Procedure KillProcess(AppHandle: Cardinal);

    Class Function getQualidadeLatenciaDefault(LastLatency, MediaLatency, TempoUltimaMedicao: Integer): TQualidadeLatencia;

    Class Function getVersaoOrdem(Versao: String): Int64;

    Class Procedure TesteTravarProcesso(TempoMs: Cardinal);

    Class Function getIndexStatusBarClick(StatusBar: TStatusBar): Integer;
    Class Procedure chartBarShowHint(Sender: TObject; X, Y: Integer; pnlHint: TPanel; lblHint: TStaticText);
    Class Procedure chartBarStack100ShowHint(Sender: TObject; X, Y: Integer; pnlHint: TPanel; lblHint: TStaticText);

    Class Procedure MakeRounded(Control: TWinControl); static;

    Class Procedure ReadOnlyEdit(edit: TEdit; HabilitarEdicao: Boolean; lLabel: TLabel); OverLoad;
    Class Procedure ReadOnlyEdit(comboBox: TComboBox; HabilitarEdicao: Boolean; lLabel: TLabel); OverLoad;
    Class Procedure ReadOnlyEdit(comboBox: TDBLookupComboBox; HabilitarEdicao: Boolean; lLabel: TLabel); OverLoad;

    Class Function getLetra(Numero: Integer): String;

    Class Function addMenuItem(Caption: String; Tag: Integer; OnClick: TNotifyEvent; PopUpMenu: TPopupMenu): TMenuItem;
    Class Function addMenuItemSep(PopUpMenu: TPopupMenu): TMenuItem;

    Class procedure ArredondarComponente(Componente: TWinControl; const Radius: SmallInt);

    Class Function AddZeroLeft(Valor: String; fmtQtdeNumeros: Integer): String;

    Class Function getFileSize(Arquivo: String): Integer;

    Class Function isURL(Valor: String): Boolean;
    Class Function getValorURLQueryParams(ArgumentosParams: TArguments; Chave: String): String;
    Class Function getIndexURLQueryParams(ArgumentosParams: TArguments; Chave: String): Integer;
    Class Procedure DeleteIndexURLQueryParams(Var ArgumentosParams: TArguments; Index: Cardinal);

    //Function getDataHoraBanco: TDateTime;
    Function TiraMascara(MskEdit:TMaskEdit):string;
    Function KeyDown(Key: Word; ReadOnly: Boolean): Integer;
    Function isWindows64: Boolean;
    Function LimpaString(sString: String): String;
    Function Preencher(Campo, Letra: String; Tamanho: Integer): String;
    Procedure HabilitarCampos(pHabilitar: Boolean; pCampo: TObject);
    Class Function EmptyValueAs(Text : String; DefValue : String; ForceTrim : Boolean = True) : String;
    procedure SetMemoryLeaksOnShutdown;
  End;

Var
  objFuncoes  : TFuncoes;

Const
      LETTERS             = ['A'..'Z', 'a'..'z'];
      LETTERS_DIGITS      = ['0'..'9', 'A'..'Z', 'a'..'z'];
      LETTERS_SPACE       = ['A'..'Z', 'a'..'z', ' '];
      SPECIAL_CHARS       = [#33..#255] - ['(', ')', '<', '>', '@', ',', ';', ':','\', '/', '"', '.', '[', ']', #127];
      QUOTED_STRING_CHARS = [#0..#255] - ['"', #13, '\'];
      MES_CALENDARIO      : Array[1..12] of String = ('JANEIRO', 'FEVEREIRO', 'MARÇO', 'ABRIL', 'MAIO', 'JUNHO', 'JULHO', 'AGOSTO', 'SETEMBRO', 'OUTUBRO', 'NOVEMBRO', 'DEZEMBRO');

implementation

Uses
  WinApi.WinSock, Vcl.Buttons, Vcl.Dialogs, DateUtils, ComObj, ActiveX,
  RegularExpressions, IdURI, IdGlobal, WinApi.Messages, JPEG, PngImage,
  PsAPI, XSBuiltIns, ShlObj, Biblioteca.uImagens, VCLTee.Chart,
  VCLTee.Series;

{ TFuncoes }

class function TFuncoes.AddZeroLeft(Valor: String; fmtQtdeNumeros: Integer): String;
begin
  Result := StringOfChar('0',fmtQtdeNumeros-Length(Valor))+Valor;
end;

Class procedure TFuncoes.ArredondarComponente(Componente: TWinControl; const Radius: SmallInt);
var
  R : TRect;
  Rgn : HRGN;
begin
  with Componente do
  begin
    R := ClientRect;
    Rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, Radius, Radius);
    Perform(EM_GETRECT, 0, lParam(@R));
    InflateRect(R, -5, -5);
    Perform(EM_SETRECTNP, 0, lParam(@R));
    SetWindowRgn(Handle, Rgn, True);
    Invalidate;
  end;
end;

Class Function TFuncoes.FormatSegToHHmmss(Seconds: Integer;
  FmtTimeToStr: TFmtTimeToStr): String;
Var
  L_Minutes : Integer;
  L_Seconds : Integer;
  L_Horas   : Integer;

Begin
  If (FmtTimeToStr = tmeHHMM) Then
  Begin
    L_Minutes := Seconds div 60;
    L_Seconds := Seconds mod 60;
    Result := FormatFloat('00',L_Minutes) + ':' + FormatFloat('00',L_Seconds);
  End
  Else If (FmtTimeToStr = tmeHHMMSS) Then
  Begin
    L_Minutes := Seconds div 60;
    L_Seconds := Seconds mod 60;
    L_Horas := L_Minutes div 60;
    L_Minutes := L_Minutes - (60 * L_Horas);

    Result := FormatFloat('00',  L_Horas) + ':' + FormatFloat('00',L_Minutes) + ':' + FormatFloat('00',L_Seconds);
  End;
End;

class function TFuncoes.FormMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean): Boolean;
Var
  msg         : Cardinal;
  code        : Cardinal;
  i, n        : Integer;
  auxControle : TWinControl;
begin
  auxControle := FindControl(WindowFromPoint( mouse.Cursorpos ));

  While (auxControle <> Nil) And (Not (auxControle Is TScrollBox)) And (Not (auxControle Is TCategoryPanelGroup)) Do
    auxControle := auxControle.Parent;

  If (auxControle <> Nil) And ((auxControle Is TScrollBox) Or (auxControle Is TCategoryPanelGroup)) Then
  Begin
    Result := True;

    Handled := true;
    If ssShift In Shift Then
      msg := WM_HSCROLL
    Else
      msg := WM_VSCROLL;

    If WheelDelta < 0 Then
      code := SB_LINEDOWN //code := SB_LINEUP
    Else
      code := SB_LINEUP; //code := SB_LINEDOWN;

    n:= Mouse.WheelScrollLines;
    For i:= 1 to n Do
      auxControle.Perform( msg, code, 0 );

    auxControle.Perform( msg, SB_ENDSCROLL, 0 );
  End
  ELse
    Result := False;
end;

class procedure TFuncoes.ExibeHandPointDBGrid(DBGrid: TDBGrid;
  FieldName: String; X, Y: Integer);
Var
  retColumn : TColumn;
begin
  TFuncoes.ExibeHandPointDBGrid(DBGrid, FieldName, X, Y, retColumn);
end;

class procedure TFuncoes.ExibeHandPointDBGrid(DBGrid: TDBGrid;
  FieldName: String; X, Y: Integer; out retColumn: TColumn);
Var
  GridCoord : TGridCoord;
  Column    : TColumn;

begin
  retColumn := Nil;

  Column := getColunaGrid(DBGrid, FieldName);
  GridCoord := DBGrid.MouseCoord(X, Y);

  If Not ((dgIndicator) In DBGrid.Options) Then
    GridCoord.X := GridCoord.X + 1;

  If (DBGrid.DataSource <> Nil) And (DBGrid.DataSource.DataSet.Active) And (DBGrid.DataSource.DataSet.RecordCount > 0) And (Column <> Nil) And (GridCoord.X >= 1) And (GridCoord.X <= DBGrid.Columns.Count) Then
  Begin
    If (DBGrid.Columns[GridCoord.X-1].Index = Column.Index) Then
    Begin
      DBGrid.Cursor := crHandPoint;
      retColumn := Column;
    End
    Else
      DBGrid.Cursor := crDefault;
  End
  Else
    DBGrid.Cursor := crDefault;
end;

class function TFuncoes.ExibirMsgCampoObrigatorio(Campo: String;
  ControleFoco: TWinControl; IgnorarFoco: Boolean; out retMsg: String): Boolean;
begin
  If (retMsg = '') Then
    retMsg := 'Campo "' + Campo + '" é obrigatório.';

  If (Not IgnorarFoco) And (ControleFoco <> Nil) And (ControleFoco.CanFocus) And (ControleFoco.Enabled) Then
    ControleFoco.SetFocus;

//  If (ControleFoco Is TEdit) Then
//    (ControleFoco As TEdit).Color := COR_CAMPOOBRIGATORIO

//  Else If (ControleFoco Is TMaskEdit) Then
//    (ControleFoco As TMaskEdit).Color := COR_CAMPOOBRIGATORIO;

//  Else If (ControleFoco Is TDBLookupComboBox) Then
//    (ControleFoco As TDBLookupComboBox).Color := COR_CAMPOOBRIGATORIO

//  Else If (ControleFoco Is TComboBox) Then
//    (ControleFoco As TComboBox).Color := COR_CAMPOOBRIGATORIO;

  Result := False;
end;

class function TFuncoes.ExibirMsgCampoObrigatorio(Campo: String; ControleFoco: TWinControl): Boolean;
begin
  Application.MessageBox(PWideChar('Campo "' + Campo + '" é obrigatório.'), '', MB_OK + MB_ICONINFORMATION);

  If (ControleFoco <> Nil) And (ControleFoco.CanFocus) And (ControleFoco.Enabled) Then
    ControleFoco.SetFocus;

  Result := False;
end;

class function TFuncoes.ExibirMsgValidacao(ControleFoco: TWinControl; Msg: String): Boolean;
begin
  Application.MessageBox(PWideChar(Msg), '', MB_OK + MB_ICONINFORMATION);

  If (ControleFoco <> Nil) And (ControleFoco.CanFocus) And (ControleFoco.Enabled) Then
    ControleFoco.SetFocus;

  Result := False;
end;

class function TFuncoes.getCPFCNPJFmt(pDocumento: String; Masked: Boolean): String;
Var
  Documento : String;

begin
  Result    := '';
  Documento := getSomenteNumeros(pDocumento, '');

  If (Trim(Documento) <> '') Then
  Begin
    If (Length(Documento) <= 11) Then
    Begin
      Result := AddZeroLeft(Documento, 11);
      If (Not isCPFValido(Result)) Then
        Result := '';
    End;

    If (Length(Documento) <= 14) And (Result = '') Then
    Begin
      Result := AddZeroLeft(Documento, 14);
      If (Not isCNPJValido(Result)) Then
        Result := '';
    End;

    If (Length(Documento) <= 11) And (Result = '') Then
      Result := AddZeroLeft(Documento, 11)
    Else If (Length(Documento) <= 14) And (Result = '') Then
      Result := AddZeroLeft(Documento, 14);

  //  If (Length(Documento) = 9) Then
  //    Result := '00' + Documento
  //  Else If (Length(Documento) = 10) Then
  //    Result := '0' + Documento
  //  Else If (Length(Documento) = 11) Then
  //    Result := Documento
  //  Else If (Length(Documento) = 13) Then
  //    Result := '0' + Documento
  //  Else If (Length(Documento) = 14) Then
  //    Result := Documento
  //  Else
  //    Result := pDocumento;

    If (Masked) And (Length(Result) = 11) Then
      Result := FormatMaskText('999.999.999-99;0; ', Result)
    Else If (Masked) And (Length(Result) = 14) Then
      Result := FormatMaskText('99.999.999/9999-99;0; ', Result);
  End;
end;

class function TFuncoes.getDDDTelefoneMask(DDDTelefone: String): String;
Var
  retTelefoneFmt: TRetTelefoneFmt;

begin
  inherited;

  Result := DDDTelefone;

  retTelefoneFmt := TFuncoes.getTelefoneFmt(DDDTelefone);
  If (retTelefoneFmt.isValido) Then
    Result := retTelefoneFmt.getDDDTelefoneMask;
end;

//function TFuncoes.getDataHoraBanco: TDateTime;
//begin
//  Result := objPoolDatabase.getDataModuleDefault.getDataHora;
//end;

class function TFuncoes.getIdade(DataAtual, DataNascimento: TDateTime): Integer;
begin
  If (DataNascimento > 0) Then
    Result := YearsBetween(DataAtual, DataNascimento)
  Else
    Result := -1;
end;

class function TFuncoes.getIncDataHora(AgendaDiaHoraMin: TAgendaDiaHoraMin;
  DataHoraRef: TDateTime): TDateTime;
begin
  If (DataHoraRef = 0) Then
    DataHoraRef := Now;

  Result := DataHoraRef;

  Result := IncDay(Result, AgendaDiaHoraMin.Dia);
  Result := IncHour(Result, AgendaDiaHoraMin.Hora);
  Result := IncMinute(Result, AgendaDiaHoraMin.Min);
end;

class function TFuncoes.getIndexStatusBarClick(StatusBar: TStatusBar): Integer;
var
  Pt: TPoint;
  i, w: Integer;
begin
  Result := -1;

  Pt := SmallPointToPoint(TSmallPoint(DWORD(GetMessagePos)));
  MapWindowPoints(HWND_DESKTOP, StatusBar.Handle, Pt, 1);
  w := 0;
  for i := 0 to StatusBar.Panels.Count - 1 do begin
    w := w + StatusBar.Panels[i].Width;
    if Pt.X < w then
    begin
      Result := i;
      Break;
    end;
  end;
end;

class procedure TFuncoes.MakeRounded(Control: TWinControl);
var
  R: TRect;
  Rgn: HRGN;
begin
  //Memo1.BorderStyle := bsNone;

  with Control do
  begin
   R := ClientRect;
   rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, 20, 20);
   Perform(EM_GETRECT, 0, lParam(@r));
   InflateRect(r, - 5, - 5);
   Perform(EM_SETRECTNP, 0, lParam(@r));
   SetWindowRgn(Handle, rgn, True);
   Invalidate;
  end;
end;

class function TFuncoes.getLabelLancamento(Usuario: String): String;
begin
  Result := 'Lançamento em ' + DateTimeToStr(Now, tmeHHMM) + ' por ' + Usuario;
end;

class function TFuncoes.getLetra(Numero: Integer): String;
const
  Alfabeto = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
var
  D0  : integer;
  D1  : integer;
begin
  Result := '';
  If (Numero <= 0) Then
    Exit;

  If (Numero <= 26) Then
  Begin
    D0 := Numero mod Length(Alfabeto);
    If (D0 = 0) Then
      D0 := 26;

    Result := Alfabeto[D0];
  End
  Else
  Begin
    D1 := Numero div Length(Alfabeto);

    D0 := Numero mod Length(Alfabeto);
    If (D0 = 0) Then
      D0 := 26;

    Result := Alfabeto[D1]+Alfabeto[D0];
  End;

end;

class function TFuncoes.getListaID(DBGrid: TDBGrid;
  IDFieldName: String): TStringList;
Var
  Bookmark  : TBookmark;
begin
  Result := TStringList.Create;

  If (DBGrid.DataSource.DataSet.Active) And (DBGrid.DataSource.DataSet.RecordCount > 0) Then
  Begin
    DBGrid.DataSource.DataSet.DisableControls;
    Bookmark := DBGrid.DataSource.DataSet.GetBookmark;
    Try
      DBGrid.DataSource.DataSet.First;
      While (Not DBGrid.DataSource.DataSet.Eof) Do
      Begin
        Result.Add(DBGrid.DataSource.DataSet.FieldByName(IDFieldName).AsString);
        DBGrid.DataSource.DataSet.Next;
      End;
    Finally
      DBGrid.DataSource.DataSet.GotoBookmark(Bookmark);
      DBGrid.DataSource.DataSet.EnableControls;
    End;
  End;
end;

class function TFuncoes.getListaIDSelecionado(DBGrid: TDBGrid;
  IDFieldName: String): TStringList;
Var
  i         : Integer;
  Bookmark  : TBookmark;
begin
  Result := TStringList.Create;

  If (DBGrid.SelectedRows.Count > 0) Then
  Begin
    Bookmark := DBGrid.DataSource.DataSet.GetBookmark;
    Try
      For i := 0 To DBGrid.SelectedRows.Count - 1 Do
      Begin
        If (DBGrid.DataSource.DataSet.BookmarkValid(DBGrid.SelectedRows.Items[i])) Then
        Begin
          DBGrid.DataSource.DataSet.GotoBookmark(DBGrid.SelectedRows.Items[i]);
          Result.Add(DBGrid.DataSource.DataSet.FieldByName(IDFieldName).AsString);
        End;
      End;
    Finally
      DBGrid.DataSource.DataSet.GotoBookmark(Bookmark);
    End;
  End
  Else If (DBGrid.SelectedRows.Count = 0) And (DBGrid.DataSource.DataSet.Active) And (DBGrid.DataSource.DataSet.RecordCount > 0) Then
    Result.Add(DBGrid.DataSource.DataSet.FieldByName(IDFieldName).AsString);
end;

class function TFuncoes.getNewGuidFileName: String;
Var
  Guid  : TGUID;
begin
  CreateGUID(Guid);
  Result := StringReplace(Guid.ToString, '{', '', [rfReplaceAll]);
  Result := StringReplace(Result , '}', '', [rfReplaceAll]);
  Result := StringReplace(Result , '-', '', [rfReplaceAll]);
end;

class function TFuncoes.getNewGuidNameFrame: String;
Var
  Guid  : TGUID;
begin
  CreateGUID(Guid);
  Result := StringReplace(Guid.ToString, '{', '', [rfReplaceAll]);
  Result := StringReplace(Result , '}', '', [rfReplaceAll]);
  Result := StringReplace(Result , '-', '', [rfReplaceAll]);

  Result := 'Frame_' + Result;
end;

class function TFuncoes.getNomeComputador: String;
var
  wVersionRequested: WORD;
  wsaData: TWSAData;

  Host : PHostEnt;
  S : array[0..128] of char;
//  Num_Ip : pchar;
//  Msg: String;

begin
  wVersionRequested:= MAKEWORD(1, 1);
  WSAStartup(wVersionRequested, wsaData);

  // Pega o nome da maquina
  GetHostName(@s, 128);
  Host:= GetHostByName(@s);

  // Pega o número do IP da maquina
//  Num_Ip:= iNet_ntoa(PInAddr(Host^.h_addr_list^)^);
  Result := String(Host^.h_Name);
  WSACleanup;
end;

class function TFuncoes.getDDDTelefoneUnmask(DDDTelefone: String): String;
begin
  Result := TFuncoes.getSomenteNumeros(DDDTelefone, '+');
end;

class function TFuncoes.getEnderecoIPLocal: String;
type
  TInAddrList = array[0..0] of PInAddr;
  PInAddrList = ^TInAddrList;
var
  HostEnt: PHostEnt;
  InAddrList: PInAddrList;
  Buffer: array[0..63] of AnsiChar;
  I: Integer;
  GInitData: TWSADATA;
begin
  Result := '';
  WSAStartup($101, GInitData);
  try
    GetHostName(Buffer, SizeOf(Buffer));
    HostEnt := GetHostByName(Buffer);
    if Assigned(HostEnt) then
    begin
      InAddrList := PInAddrList(HostEnt^.h_addr_list);
      I := 0;
      while InAddrList[I] <> nil do
      begin
        if Result <> '' then
          Result := Result + ',';
        Result := Result + StrPas(inet_ntoa(InAddrList[I]^));
//        if ASeparator = '' then
        Exit;
        Inc(I);
      end;
    end;
  finally
    WSACleanup;
  end;
end;

class function TFuncoes.getFormatFloat(Valor: Double;
  Decimais: Integer): String;
Var
  auxDec  : String;
  i       : Integer;

begin
  auxDec := '';
  For i := 0 To Decimais Do
    auxDec := '0' + auxDec;

  Result := FormatFloat('0.' + auxDec, Valor);
end;

class function TFuncoes.getFormatInteger(Valor: Integer): String;
begin
  If (Valor = 0) Then
    Result := '0'
  Else
    Result := FormatFloat('#,###', Valor);
end;

class procedure TFuncoes.setFormatFloat_Reais(ValorFloat: String;
  edtCampo: TEdit; CorTextoNegativo: TColor);
Var
  auxValor  : Double;
begin
  If (ValorFloat <> '') Then
  Begin
    auxValor := StrToFloatDef(ValorFloat, 0);

    If (auxValor < 0) Then
    Begin
      edtCampo.Text := FormatFloat('R$ 0.00#,###', auxValor);
      edtCampo.Font.Color := CorTextoNegativo;
    End
    Else
    Begin
      edtCampo.Text := FormatFloat('R$ 0.00#,###', auxValor);
      edtCampo.Font.Color := clBlack;
    End;
  End
  Else
    edtCampo.Text := '';
end;

class function TFuncoes.getUsuarioLogadoWindows: String;
Var
  lpBuffer : Array[0..20] of Char;
  nSize : dWord;
  mRet : boolean;
begin
  nSize := 120;
  mRet  := GetUserName(lpBuffer,nSize);

  If (mRet) Then
  begin
    Result := lpBuffer;
  end
  else
  begin
    Result:= '';
  end;
end;

class function TFuncoes.getPassword(QtdeCaracteres: Integer;
  SomenteLetras: Boolean): String;
Var
  CaracteresPossiveis: String;

begin
  Randomize;
  Result := '';

  If (SomenteLetras) Then
    CaracteresPossiveis := 'aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqQrRsStTuUvVwWxXyYzZ'
  Else
    CaracteresPossiveis := 'aA1bB2cC3dD4eE5fF6gG7hH8iI9jJ0kKlLmMnNoOpPqQrRsStTuUvVwWxXyYzZ';

  Repeat
    Result := Result + CaracteresPossiveis[Random(Length(CaracteresPossiveis)) + 1];
  Until (Length(Result) = QtdeCaracteres);
end;

class function TFuncoes.getPrimeiroNome(Nome: String;
  NormalCase: Boolean): String;
Var
  Retorno : String;
begin
  retorno := '';
  retorno := copy(Nome, 0, pos(' ', Nome) - 1);

  Result := retorno;

  If (NormalCase) Then
    Result := NomeNormalCase(Result);
end;

class function TFuncoes.getUltimoNome(Nome: String;
  NormalCase: Boolean): String;
Var
  Retorno : String;
begin
  retorno := '';
  retorno := copy(Nome, LastDelimiter(' ', Nome), length(Nome) - LastDelimiter(' ', Nome) + 1);

  Result := retorno;

  If (NormalCase) Then
    Result := NomeNormalCase(Result);
end;

class function TFuncoes.getPrimeiroUltimoNome(Nome: String;
  NormalCase: Boolean): String;
Var
  Retorno : String;
begin
  retorno := '';
  retorno := copy(Nome, 0, pos(' ', Nome) - 1);
  retorno := retorno + '' + copy(Nome, LastDelimiter(' ', Nome), length(Nome) - LastDelimiter(' ', Nome) + 1);

  Result := retorno;

  If (NormalCase) Then
    Result := NomeNormalCase(Result);
end;

class function TFuncoes.getQualidadeLatenciaDefault(
  LastLatency, MediaLatency, TempoUltimaMedicao: Integer): TQualidadeLatencia;
Var
  auxMsLatencia : Integer;

begin
  If (MediaLatency > LastLatency) Then
    auxMsLatencia := MediaLatency
  Else
    auxMsLatencia := LastLatency;

  If (auxMsLatencia >= 0) Then
  Begin
    If (TempoUltimaMedicao > LATENCIA_TEMPO_DEPRECIADO) Then
      Result := LatRuim

    Else If (auxMsLatencia <= LATENCIA_TEMPO_OTIMA) Then
      Result := latOtima

    Else If (auxMsLatencia <= LATENCIA_TEMPO_BOA) Then
      Result := latBoa

    Else If (auxMsLatencia <= LATENCIA_TEMPO_MEDIA) Then
      Result := LatMedia

    Else
      Result := LatRuim;
  End
  Else
    Result := latOff;
end;

class function TFuncoes.getSomenteNumeros(Valor, CharExtra: String): String;
var
  Loop : Integer;

begin
  Result := '';

  For Loop := 1 To Length(Valor) Do
  begin
    if AnsiMatchText(Valor[Loop], ['0','1','2','3','4','5','6','7','8','9', CharExtra]) then
      Result := Result + Valor[Loop];
  End;
end;

class function TFuncoes.GetSpecialFolderPath(CSIDLFolder: Integer): String;
var
   FilePath: array [0..MAX_PATH] of char;
begin
  SHGetFolderPath(0, CSIDLFolder, 0, 0, FilePath);
  Result := FilePath;
end;

class function TFuncoes.GetSpecialFolderPath_Desktop: String;
begin
  Result := GetSpecialFolderPath(CSIDL_DESKTOP);
end;

class function TFuncoes.getSomenteDouble(Valor, CaracterDecimal: String;
  AutoCorrigir: Boolean): String;
var
  Loop  : Integer;
  qtde  : Integer;

begin
  Result := '';

  If (AutoCorrigir) Then
  Begin
    If (Pos('.', Valor) > 0) And (Pos(',', Valor) = 0) Then
    Begin
      qtde := (Length(Valor) - Pos('.', Valor));
      If (qtde <= 2) Then
        Valor := StringReplace(Valor, '.', ',', [rfReplaceAll]);
    End;
  End;

  For Loop := 1 To Length(Valor) Do
  begin
    if AnsiMatchText(Valor[Loop], ['-', '0','1','2','3','4','5','6','7','8','9', CaracterDecimal]) then
    Begin
      If (Valor[Loop] <> '-') Or ((Valor[Loop] = '-') And (Result = '')) Then
        Result := Result + Valor[Loop];
    End;
  End;

  If (Result = '-') Then
    Result := '';
end;

class function TFuncoes.getSomenteLetrasNumeros(Valor, CharExtra: String): String;
var
  Loop : Integer;

  Function VerificarChar(key: Char): Boolean;
  Begin
    Result := (key in ['A'..'Z','a'..'z', '0'..'9']);
  End;

begin
  Result := '';

  For Loop := 1 To Length(Valor) Do
  begin
    If (Valor[Loop] = CharExtra) Or (VerificarChar(Valor[Loop])) Then
      Result := Result + Valor[Loop];
  End;

  If (CharExtra = ' ') Then
    Result := StringReplace(Result, '  ', ' ', [rfReplaceAll]);
end;

Class function TFuncoes.ConcatToStringList(Valores,
  Separador: String): TStringList;
Var
  i : Integer;
  c : Integer;
begin
  Result := TStringList.Create;

  If (Valores = '') Then
    Exit;

  c := 1;
  For i := 1 To Length(Valores) Do
  Begin
    If (Valores[i] = Separador) Then
    Begin
      If (c < i) Then
        Result.Add(Copy(Valores, c, i - c))
      Else
        Result.Add('');

      c := i + 1;
    End;
  End;

  Result.Add(Copy(Valores, c, Length(Valores) - c + 1));
end;

Class procedure TFuncoes.MontaCheckBoxDBGrid(DBGrid: TDBGrid;
  Column: TColumn; Rect: TRect; NomeCampo, ValorChecked: String);
Var
  AuxRect : TRect;
  Check   : Integer;

begin
  If (AnsiUpperCase(Column.FieldName) = AnsiUpperCase(NomeCampo)) Then
  Begin
    DBGrid.Canvas.FillRect(Rect);

    If (Column.Field <> Nil) And (DBGrid.DataSource.DataSet.FieldByName(NomeCampo).AsString = ValorChecked) Then
      Check := DFCS_CHECKED
    Else
      Check := 0;

    AuxRect := Rect;
    InflateRect(AuxRect,-2,-2);

    DrawFrameControl(DBGrid.Canvas.Handle, AuxRect, DFC_BUTTON, DFCS_BUTTONCHECK or Check);

    Column.Title.Alignment := taCenter;
    Column.Alignment := taCenter;

    If (Column.Field <> Nil) Then
      Column.Field.OnGetText := TFuncoes.ColumnOnGetTextVazio;
  end;
end;

class procedure TFuncoes.MontaCheckBoxDBGrid_Ex(DBGrid: TDBGrid;
  Column: TColumn; Rect: TRect; NomeCampo, ValorChecked: String);
Var
  //AuxRect : TRect;
  Check   : Boolean;

begin
  If (AnsiUpperCase(Column.FieldName) = AnsiUpperCase(NomeCampo)) Then
  Begin
    DBGrid.Canvas.FillRect(Rect);

    If (Column.Field <> Nil) And (DBGrid.DataSource.DataSet.FieldByName(NomeCampo).AsString = ValorChecked) Then
      Check := True
    Else
      Check := False;

    If (Check) Then
      DBGrid.Canvas.Draw(Rect.Left + 5, Rect.Top + 1, objImagens.imgChecked.Picture.Graphic)
    Else
      DBGrid.Canvas.Draw(Rect.Left + 5, Rect.Top + 1, objImagens.imgUnchecked.Picture.Graphic);

    Column.Title.Alignment := taCenter;
    Column.Alignment := taCenter;

    If (Column.Field <> Nil) Then
      Column.Field.OnGetText := TFuncoes.ColumnOnGetTextVazio;
  end;
end;

class procedure TFuncoes.MontaCheckBoxDBGridBookmark(DBGrid: TDBGrid;
  Column: TColumn; Rect: TRect; NomeCampo: String);
Var
  AuxRect : TRect;
  Check   : Integer;

begin
  If (AnsiUpperCase(Column.FieldName) = AnsiUpperCase(NomeCampo)) Then
  Begin
    DBGrid.Canvas.FillRect(Rect);

    If (DBGrid.DataSource <> Nil) And (DBGrid.DataSource.DataSet.Active) And (DBGrid.DataSource.DataSet.RecordCount > 0) And (DBGrid.SelectedRows.CurrentRowSelected) Then
      Check := DFCS_CHECKED
    Else
      Check := 0;

    AuxRect := Rect;
    InflateRect(AuxRect,-2,-2);

    DrawFrameControl(DBGrid.Canvas.Handle, AuxRect, DFC_BUTTON, DFCS_BUTTONCHECK or Check);

    Column.Title.Alignment := taCenter;
    Column.Alignment := taCenter;

    If (Column.Field <> Nil) Then
      Column.Field.OnGetText := TFuncoes.ColumnOnGetTextVazio;
  end;
end;

class procedure TFuncoes.MontaImagemDBGrid(DBGrid: TDBGrid; Column: TColumn;
  Rect: TRect; NomeCampo: String; Imagem: TImage);
begin
  If (AnsiUpperCase(Column.FieldName) = AnsiUpperCase(NomeCampo)) Then
  Begin
    DBGrid.Canvas.FillRect(Rect);
    DBGrid.Canvas.Draw(Rect.Left + 4, Rect.Top + 1, Imagem.Picture.Bitmap);
  End;
end;

class function TFuncoes.NomeNormalCase(Nome: String): String;
Var
  x : Integer;
  Lista : Array[0..5] of String[03];

  Function NaoAchaPreposicao(Palavra : String): Boolean;
  var
    x : Integer;
  Begin
    Result := True;
    For x := 0 To 5 Do
      If (Trim(Palavra) = lista[x]) Then
        Result := False;
  End;

begin
  If (Trim(Nome) <> '') Then
  Begin
    Nome := AnsiLowerCase(Nome);
    Result := Nome;

    lista[0] := 'das';
    lista[1] := 'dos';
    lista[2] := 'de';
    lista[3] := 'do';
    lista[4] := 'da';
    lista[5] := 'e';

    Result := UpCase(Result[1]) + Copy(Result, 2, Length(Result));

    For x := 2 to Length(Nome) Do
    Begin
      If (Nome[x] = #32) Then
        If (Trim(Copy(Nome,x+1,2)) <> 'e') Then //If (Copy(Nome,x+1,1) <> 'e') Then
          If (NaoAchaPreposicao(Copy(Nome,x+1,3))) Then
            Result := Copy(Result, 1, x) + UpCase(Result[x+1]) + Copy(Result, x+2, Length(Result));
    End;
  End
  Else
    Result := '';
end;

class function TFuncoes.MouseDownShowMenuHide(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean;
begin
  Result := (Button = mbRight) And (ssCtrl In Shift) And (ssShift In Shift);
end;

function TFuncoes.Preencher(Campo, Letra: String; Tamanho: Integer): String;
Var
  i : Integer;
begin
  Campo  := Trim(Campo);

  Result := '';

  For i := 1 To Tamanho Do
  Begin
    If i <= Length(Campo) then
      Result := Result + Campo[i]
    Else
      Result := Result + Letra;
  End;

  Result := Result;
end;

class procedure TFuncoes.RichTextReplace(RichEdit: TRichEdit; OldString,
  NewString: String);
Var
  PosIniTag : Integer;
  ContTag   : Integer;
begin
  If (OldString = NewString) Then
    Exit;

  PosIniTag := RichEdit.FindText(OldString, 0, Length(RichEdit.Lines.Text), []);
  If (PosIniTag <> -1) Then
  Begin
    ContTag := Length(OldString);

    RichEdit.SelStart  := PosIniTag;
    RichEdit.SelLength := ContTag;
    RichEdit.SetSelTextBuf(PChar(NewString));

    RichEdit.SelStart  := 0;
    RichEdit.SelLength := 0;

    RichTextReplace(RichEdit, OldString, NewString);
  End;
end;

class procedure TFuncoes.ReadOnlyEdit(edit: TEdit; HabilitarEdicao: Boolean;
  lLabel: TLabel);
begin
  edit.ReadOnly := Not HabilitarEdicao;

  If (Not HabilitarEdicao) Then
    edit.Color := clBtnFace
  Else
    edit.Color := clWindow;

  If (lLabel <> Nil) Then
    lLabel.Enabled := HabilitarEdicao;
end;

class procedure TFuncoes.ReadOnlyEdit(comboBox: TComboBox;
  HabilitarEdicao: Boolean; lLabel: TLabel);
begin
  comboBox.Enabled := HabilitarEdicao;

  If (Not HabilitarEdicao) Then
    comboBox.Color := clBtnFace
  Else
    comboBox.Color := clWindow;

  If (lLabel <> Nil) Then
    lLabel.Enabled := HabilitarEdicao;
end;

class procedure TFuncoes.ReadOnlyEdit(comboBox: TDBLookupComboBox;
  HabilitarEdicao: Boolean; lLabel: TLabel);
begin
  comboBox.ReadOnly := Not HabilitarEdicao;
  comboBox.Enabled := HabilitarEdicao;

  If (Not HabilitarEdicao) Then
    comboBox.Color := clBtnFace
  Else
    comboBox.Color := clWindow;

  If (lLabel <> Nil) Then
    lLabel.Enabled := HabilitarEdicao;
end;

class procedure TFuncoes.RichTextAddLine(RichEdit: TRichEdit; Texto: String;
  Font: TFontName; Style: TFontStyles; Size: Integer);
begin
  RichEdit.SelAttributes.Name := Font;
  RichEdit.SelAttributes.Style := Style;
  RichEdit.SelAttributes.Size := size;
  RichEdit.SelText := Texto;
end;

class function TFuncoes.StrToTimeDef(StrValor: String; Def: TTime): TTime;
Var
  auxFormat : TFormatSettings;

begin
  auxFormat := TFormatSettings.Create('pt_BR');

  If (System.SysUtils.StrToTimeDef(StrValor, -1, auxFormat) >= 0) Then
    Result := Frac(System.SysUtils.StrToTime(StrValor, auxFormat))
  Else
    Result := Def;
end;

class function TFuncoes.StrYYYYMMDD_ToDate(Valor: String): TDate;
Var
  auxData : String;
begin
  //20211231

  If (Length(Valor) >= 8) Then
  Begin
    auxData := Copy(Valor, 7, 2) + '/' + Copy(Valor, 5, 2) + '/' + Copy(Valor, 1, 4);
    Result := TFuncoes.StrToDateTimeDef(auxData, 0);
  End
  Else
    Result := 0;
end;

class procedure TFuncoes.TesteTravarProcesso(TempoMs: Cardinal);
Var
  auxCount  : Cardinal;
begin
  auxCount := GetTickCount;

  While ((GetTickCount - auxCount) <= TempoMs) Do
  Begin
  End;
end;

class function TFuncoes.TimeToHourCent(Valor: TTime): Double;
begin
  Result := HourOf(Valor) + (((MinuteOf(Valor) * 100) / 60) / 100);
end;

class function TFuncoes.TimeToStr(Valor: TTime; FmtTimeToStr: TFmtTimeToStr): String;
Var
  auxFormat : TFormatSettings;
begin
  auxFormat := TFormatSettings.Create('pt_BR');

  If (FmtTimeToStr = tmeHHMM) Then
    auxFormat.LongTimeFormat := 'hh:mm'
  Else
    auxFormat.LongTimeFormat := 'hh:mm:ss';

  Result := Trim(System.SysUtils.TimeToStr(Frac(Valor), auxFormat));
end;

class function TFuncoes.DateTimeToStr(Valor: TDateTime;
  FmtTimeToStr: TFmtTimeToStr): String;
Var
  auxFormat : TFormatSettings;
begin
  If (Valor > 0) Then
  Begin
    auxFormat := TFormatSettings.Create('pt_BR');

    If (FmtTimeToStr = tmeHHMM) Then
      auxFormat.LongTimeFormat := 'hh:mm'
    Else
      auxFormat.LongTimeFormat := 'hh:mm:ss';

    Result := Trim(System.SysUtils.DateTimeToStr(Valor, auxFormat));
  End
  Else
    Result := '';
end;

class function TFuncoes.DateToStr(Valor: TDate): String;
Var
  auxFormat : TFormatSettings;
begin
  If (Valor > 0) Then
  Begin
    auxFormat := TFormatSettings.Create('pt_BR');

    Result := Trim(System.sysUtils.DateToStr(Trunc(Valor), auxFormat));
  End
  Else
    Result := '';
end;

class function TFuncoes.DateToStrShortDate(Valor: TDate): String;
Var
  auxFormat : TFormatSettings;
begin
  If (Valor > 0) Then
  Begin
    auxFormat := TFormatSettings.Create('pt_BR');

    Result := FormatDateTime('d mmm', trunc(Valor), auxFormat);
  End
  Else
    Result := '';

end;

// Calculo de Período para meses c/ 30 dias
Class Function TFuncoes.DaysBetweenOf30(dtInicial, dtFinal : TDateTime) : Integer;
Var
  iDiaIni, iDiaFim : Integer;
  iMeses : Integer;
Begin
  // 01 a 28 e 01 a 31 dará 30 dias

  if (Trunc(dtFinal) = Trunc(EndOfTheMonth(dtFinal))) then
    iDiaFim := 30
  Else
    iDiaFim := DayOf(dtFinal);
  iDiaIni := DayOf(dtInicial);

  iMeses := ((YearOf(DtFinal) - YearOf(DtInicial)) * 12) + (MonthOf(dtFinal) - MonthOf(dtInicial));

  // Se a Data Inicial e Final estiverem no mesmo mês
  if (iMeses = 0) then
  Begin
    Result := (iDiaFim - iDiaIni) + 1;
    Exit;
  End;
  // Meses diferentes

  Result := 30 * (iMeses - 1);

  // Exemplo: 20/10 a 20/11 Soma de 20/10 a 30/10 e 01/11 a 20/11
  Result := Result + ((30 - iDiaIni) + iDiaFim) + 1;
End;

class function TFuncoes.DateToWeek(Data: TDate; Abreviado: Boolean): String;
Const
  cstSemana           : Array Of String = ['', 'Domingo', 'Segunda-Feira', 'Terça-Feira', 'Quarta-Feira', 'Quinta-Feira', 'Sexta-Feira', 'Sábado'];
  cstSemanaAbreviada  : Array Of String = ['', 'Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab'];
Var
  i : Integer;
begin
  i := DayOfWeek(Data);

  If (Abreviado) Then
    Result := cstSemanaAbreviada[i]
  Else
    Result := cstSemana[i];
end;

class procedure TFuncoes.DeleteIndexURLQueryParams(Var ArgumentosParams: TArguments;
  Index: Cardinal);
var
  ALength: Cardinal;
  i: Cardinal;
begin
  ALength := Length(ArgumentosParams);
  Assert(ALength > 0);
  Assert(Index < ALength);
  for i := Index + 1 to ALength - 1 do
    ArgumentosParams[i - 1] := ArgumentosParams[i];
  SetLength(ArgumentosParams, ALength - 1);

end;

class function TFuncoes.StrISO8601ToDateTime(Valor: String): TDateTime;
begin
  Try
    Result := ISO8601ToDate(Valor, False);
  Except
    Result := 0;
  End;

//  with TXSDate.Create() do
//    try
//      XSToNative(Valor); // convert from WideString
//      Date := AsDate; // convert to TDateTime
//    finally
//      Free;
//    end;
end;

class function TFuncoes.StrToDateTimeDef(Valor: String;
  Def: TDateTime): TDateTime;
Var
  auxFormat : TFormatSettings;
begin
  auxFormat := TFormatSettings.Create('pt_BR');
  Result := System.SysUtils.StrToDateTimeDef(Valor, Def, auxFormat);
end;

class function TFuncoes.StrToFloatDef(StrValor: String; Def: Double): Double;
Var
  auxFormat : TFormatSettings;
begin
  //auxFormat := TFormatSettings.Create('pt_BR');

  StrValor := getSomenteDouble(StrValor, ',', True);

  auxFormat.ThousandSeparator := '.';
  auxFormat.DecimalSeparator := ',';

  Result := System.SysUtils.StrToFloatDef(StrValor, Def, auxFormat);
end;

//class function TFuncoes.FloatToStr(Valor: Double): String;
//Var
//  auxFormat : TFormatSettings;
//begin
//  //auxFormat := TFormatSettings.Create('pt_BR');
//end;

function TFuncoes.TiraMascara(MskEdit: TMaskEdit): string;
Var
  Mask: String;
Begin
  Mask              := MskEdit.EditMask;
  MskEdit.EditMask  := '';
  Result            := MskEdit.Text;
  MskEdit.EditMask  := Mask;
end;

class procedure TFuncoes.ZebrarGrid(DBGrid: TDBGrid; Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  If (DBGrid.DataSource.DataSet.Active) And (DBGrid.DataSource.DataSet.RecordCount > 0) And Not (gdSelected In State) Then
  Begin
    If (DBGrid.DataSource.DataSet.RecNo Mod 2 <> 0) Then
    Begin
      DBGrid.Canvas.Brush.Color := $f5f5f5; // $00FAF4EF; //$00F2E4D7;
      DBGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
      //grdQuestoes.DefaultDrawDataCell(Rect, Column.Field, State);
    End;
  End;
end;

class function TFuncoes.getAgendaDiaHoraMin(Dia, Hora,
  Minuto: Integer): TAgendaDiaHoraMin;
begin
  Result.Dia  := Dia;
  Result.Hora := Hora;
  Result.Min  := Minuto;
end;

class function TFuncoes.getAPIToken(QtdeCaracteres: Integer): String;
Var
  CaracteresPossiveis: String;
begin
  Randomize;
  Result := '';

  CaracteresPossiveis := 'a1b2c3d4e5f6g7h8i9j0klmnopqrstuvwxyz';

  Repeat
    Result := Result + CaracteresPossiveis[Random(Length(CaracteresPossiveis)) + 1];
  Until (Length(Result) = QtdeCaracteres);
end;

class function TFuncoes.getCEPFmt(CEP: String; Masked: Boolean): String;
begin
  Result := CEP;

  Result := getSomenteNumeros(Result, '');

  If (Length(Result) = 7) Then
    Result := '0' + Result;

  If (Length(Result) = 8) And (Masked) Then
    Result := FormatMaskText('99999-999;0; ', Result);
end;

class function TFuncoes.IsCEPValido(CEP, UF: String): Boolean;
var
  iCEP_3 : Integer;
  sCEP : String;
begin
  sCEP := TFuncoes.getSomenteNumeros(CEP,'');
  iCEP_3 := StrToInt(Copy(sCep,1,3));

  Result := False;

  if (Length(Trim(sCEP)) = 0) then
    Exit;

  if (StrToInt(sCEP) <= 1000000) then
    Exit;

  if (Length(Trim(Copy(sCEP,6,3))) < 3) then
    Exit;

  if (UF = 'SP') and (iCEP_3 >= 10 ) and (iCEP_3 <= 199) then Result := True else
  if (UF = 'RJ') and (iCEP_3 >= 200) and (iCEP_3 <= 289) then Result := True else
  if (UF = 'ES') and (iCEP_3 >= 290) and (iCEP_3 <= 299) then Result := True else
  if (UF = 'MG') and (iCEP_3 >= 300) and (iCEP_3 <= 399) then Result := True else
  if (UF = 'BA') and (iCEP_3 >= 400) and (iCEP_3 <= 489) then Result := True else
  if (UF = 'SE') and (iCEP_3 >= 490) and (iCEP_3 <= 499) then Result := True else
  if (UF = 'PE') and (iCEP_3 >= 500) and (iCEP_3 <= 569) then Result := True else
  if (UF = 'AL') and (iCEP_3 >= 570) and (iCEP_3 <= 579) then Result := True else
  if (UF = 'PB') and (iCEP_3 >= 580) and (iCEP_3 <= 589) then Result := True else
  if (UF = 'RN') and (iCEP_3 >= 590) and (iCEP_3 <= 599) then Result := True else
  if (UF = 'CE') and (iCEP_3 >= 600) and (iCEP_3 <= 639) then Result := True else
  if (UF = 'PI') and (iCEP_3 >= 640) and (iCEP_3 <= 649) then Result := True else
  if (UF = 'MA') and (iCEP_3 >= 650) and (iCEP_3 <= 659) then Result := True else
  if (UF = 'PA') and (iCEP_3 >= 660) and (iCEP_3 <= 688) then Result := True else
  if (UF = 'AM') and (((iCEP_3 >= 690) and (iCEP_3 <= 692)) or ((iCEP_3 >= 694) and (iCEP_3 <= 698))) then Result := True else
  if (UF = 'AP') and (iCEP_3 = 689) then Result := True else
  if (UF = 'RR') and (iCEP_3 = 693) then Result := True else
  if (UF = 'AC') and (iCEP_3 = 699) then Result := True else
  if ((UF = 'DF') or (UF = 'GO')) and (iCEP_3 >= 000) and (iCEP_3 <= 999) then Result := True else
  if (UF = 'TO') and (iCEP_3 >= 770) and (iCEP_3 <= 779) then Result := True else
  if (UF = 'MT') and (iCEP_3 >= 780) and (iCEP_3 <= 788) then Result := True else
  if (UF = 'MS') and (iCEP_3 >= 790) and (iCEP_3 <= 799) then Result := True else
  if (UF = 'RO') and (iCEP_3 = 789) then Result := True else
  if (UF = 'PR') and (iCEP_3 >= 800) and (iCEP_3 <= 879) then Result := True else
  if (UF = 'SC') and (iCEP_3 >= 880) and (iCEP_3 <= 899) then Result := True else
  if (UF = 'RS') and (iCEP_3 >= 900) and (iCEP_3 <= 999) then Result := True else
  Result := False;
end;

class function TFuncoes.getChaveAtivacao: String;
Var
  CaracteresPossiveis : String;
  QtdeCaracteres      : Integer;
begin
  QtdeCaracteres := 9;

  Randomize;
  Result := '';

  CaracteresPossiveis := '1234567890';

  Repeat
    Result := Result + CaracteresPossiveis[Random(Length(CaracteresPossiveis)) + 1];
  Until (Length(Result) = QtdeCaracteres);
end;

class function TFuncoes.getColunaGrid(DBGrid: TDBGrid;
  FieldName: String): TColumn;
Var
  i : Integer;

begin
  Result := Nil;

  For i := 0 To DBGrid.Columns.Count - 1 Do
  Begin
    If (AnsiUpperCase(DBGrid.Columns[i].FieldName) = AnsiUpperCase(FieldName)) Then
    Begin
      Result := DBGrid.Columns[i];
      Break;
    End;
  End;
end;

class function TFuncoes.addColunaGrid(DBGrid: TDBGrid; Alinhamento: TAlignment;
  FieldName, Caption: String; Width: Integer): TColumn;
begin
  Result := DBGrid.Columns.Add;
  Result.Alignment        := Alinhamento;
  Result.FieldName        := FieldName;
  Result.Title.Alignment  := Alinhamento;
  Result.Title.Caption    := Caption;
  Result.Width            := Width;
  //Result.Grid             := DBGrid;
end;

class function TFuncoes.addMenuItem(Caption: String; Tag: Integer;
  OnClick: TNotifyEvent; PopUpMenu: TPopupMenu): TMenuItem;
Var
  auxMenuItem : TMenuItem;
begin
  auxMenuItem         := TMenuItem.Create(PopUpMenu);
  auxMenuItem.Caption := Caption;
  auxMenuItem.OnClick := OnClick;
  auxMenuItem.Tag     := Tag;
  PopUpMenu.Items.Add(auxMenuItem);

  Result := auxMenuItem;
end;

class function TFuncoes.addMenuItemSep(PopUpMenu: TPopupMenu): TMenuItem;
begin
  Result := addMenuItem('-', 0, Nil, PopUpMenu);
end;

class procedure TFuncoes.BuscarPelaDBGrid(DBGrid: TDBGrid; Palavra: String;
  pFieldName: String);
Var
//  auxField: TField;
  sFiltro : String;
  i       : Integer;

begin
  If (DBGrid.DataSource = Nil) Or (DBGrid.DataSource.DataSet = Nil) Then
    Exit;

  If (Palavra <> '') Then
  Begin
    sFiltro := '';
    For i := 0 To DBGrid.Columns.Count - 1 Do
    Begin

      If (DBGrid.Columns[i].FieldName <> '') And ((pFieldName = '') Or (AnsiLowerCase(DBGrid.Columns[i].FieldName) = AnsiLowerCase(pFieldName))) Then
      Begin
        If (DBGrid.DataSource.DataSet.FindField(DBGrid.Columns[i].FieldName) <> Nil) Then
        Begin
          If (DBGrid.DataSource.DataSet.FieldByName(DBGrid.Columns[i].FieldName).IsValidChar('A')) And Not (DBGrid.DataSource.DataSet.FieldByName(DBGrid.Columns[i].FieldName) Is TDateTimeField) Then
          Begin
            If (sFiltro <> '') Then
              sFiltro := sFiltro + ' OR ';

            sFiltro := sFiltro + '['+DBGrid.Columns[i].FieldName+']' + ' LIKE ' + QuotedStr('%' + Palavra + '%');
          End
          Else If (DBGrid.DataSource.DataSet.FieldByName(DBGrid.Columns[i].FieldName).IsValidChar('1')) And (DBGrid.DataSource.DataSet.FieldByName(DBGrid.Columns[i].FieldName) Is TIntegerField) Then
          Begin
            If (StrToIntDef(Palavra, -999) <> -999) Then
            Begin
              If (sFiltro <> '') Then
                sFiltro := sFiltro + ' OR ';

              //sFiltro := sFiltro + '['+DBGrid.Columns[i].FieldName+']' + ' LIKE ' + QuotedStr('%' + Palavra + '%');
              sFiltro := sFiltro + '['+DBGrid.Columns[i].FieldName+']' + ' = ' + Palavra;
            End;

          End;
        End;
      End;

    End;

    DBGrid.DataSource.DataSet.Filter   := sFiltro;
    DBGrid.DataSource.DataSet.Filtered := True;
  End
  Else
  Begin
    DBGrid.DataSource.DataSet.Filtered := False;
    DBGrid.DataSource.DataSet.Filter   := '';
  End;

end;

class procedure TFuncoes.HideNullColumnsDBGrid(DBGrid: TDBGrid;
  Out PossuiAlgumValor: Boolean);
Var
  i                   : Integer;
  auxBookmark         : TBookmark;
  ListaColumnsVisible : TList<TColumn>;
begin
  PossuiAlgumValor := False;

  If (DBGrid.DataSource = Nil) Or (DBGrid.DataSource.DataSet = Nil) Then
    Exit;

  ListaColumnsVisible := TList<TColumn>.Create;
  auxBookmark := DBGrid.DataSource.DataSet.GetBookmark;
  Try
    DBGrid.DataSource.DataSet.First;
    While (Not DBGrid.DataSource.DataSet.Eof) Do
    Begin
      For i := 0 To DBGrid.Columns.Count - 1 Do
      Begin
        If (ListaColumnsVisible.IndexOf(DBGrid.Columns[i]) >= 0) Then
          Continue;

        If (DBGrid.Columns[i].FieldName <> '') And (DBGrid.DataSource.DataSet.FindField(DBGrid.Columns[i].FieldName) <> Nil) Then
        Begin
          If (DBGrid.DataSource.DataSet.FieldByName(DBGrid.Columns[i].FieldName).AsString <> '') Then
          Begin
            ListaColumnsVisible.Add(DBGrid.Columns[i]);
            PossuiAlgumValor := True;
          End;
        End
        Else
          ListaColumnsVisible.Add(DBGrid.Columns[i]);
      End;

      DBGrid.DataSource.DataSet.Next;
    End;

    If (PossuiAlgumValor) Then
    Begin
      For i := 0 To DBGrid.Columns.Count - 1 Do
        DBGrid.Columns[i].Visible := (ListaColumnsVisible.IndexOf(DBGrid.Columns[i]) >= 0);
    End;

  Finally
    ListaColumnsVisible.Clear;
    ListaColumnsVisible.Destroy;

    If (DBGrid.DataSource.DataSet.BookmarkValid(auxBookmark)) Then
      DBGrid.DataSource.DataSet.GotoBookmark(auxBookmark);
  End;

end;

class function TFuncoes.CapturaTela: TBitmap;
//Var
//  dc :hdc;
//  cv :TCanvas;
begin
//  result := TBitmap.Create;
//
//  if (Screen.MonitorCount > 1) then
//  begin
//    result.Width  := Screen.Monitors[0].Width;
//    result.Height := Screen.Monitors[0].Height;
//
//    dc := GetDc(0);
//    cv := TCanvas.Create;
//
//    cv.Handle := DC;
//
//    result.Canvas.CopyRect(Rect(
//    0, 0,Screen.Monitors[0].Width, Screen.Monitors[0].Height),
//    cv,Rect(0,0,Screen.Monitors[0].Width, Screen.Monitors[0].Height));
//
//    cv.Free;
//
//    ReleaseDC (0, DC);
//  end
//  else
//  begin
//    result.Width  := Screen.Width;
//    result.Height := Screen.Height;
//
//    dc := GetDc(0);
//    cv := TCanvas.Create;
//
//    cv.Handle := DC;
//
//    result.Canvas.CopyRect(Rect(
//    0, 0,Screen.Width,Screen.Height),
//    cv,Rect(0,0,Screen.Width, Screen.Height));
//
//    cv.Free;
//
//    ReleaseDC (0, DC);
//  end;
end;

class procedure TFuncoes.CarregarImagemPNG(mStream: TMemoryStream;
  ComponenteImagem: TImage; DestrutirStream: Boolean);
Var
  pngImage  : TPngImage;

begin
  If (mStream.Size <= 0) Then
  Begin
    ComponenteImagem.Picture.Graphic := Nil;
    Exit;
  End;

  Try
    pngImage := TPngImage.Create;
    Try
      mStream.Position := 0;
      pngImage.LoadFromStream(mStream);
      ComponenteImagem.Picture.Graphic := pngImage;
    Finally
      pngImage.Destroy;

      If (DestrutirStream) Then
      Begin
        mStream.Clear;
        mStream.Destroy;
      End;
    End;
  Except
    ComponenteImagem.Picture.Graphic := Nil;
  End;
end;

class procedure TFuncoes.chartBarShowHint(Sender: TObject; X, Y: Integer;
  pnlHint: TPanel; lblHint: TStaticText);
var
  iIndex      : Integer;
  ValorSerie  : Double;

begin
  iIndex := (Sender As TChart).Series[0].Clicked(X, Y);
  If (iIndex >= 0) then
  begin
    if (Sender As TChart).Series[0].GetCursorValueIndex > -1 then
    begin
      ValorSerie := (Sender As TChart).Series[0].GetMarkValue( (Sender As TChart).Series[0].GetCursorValueIndex );
      //lblHintTabulacaoLote.Caption := (Sender As TChart).Series[0].Labels[iIndex] + ': ' + ValorSerie.ToString;
      lblHint.Caption := ' ' + FormatFloat('#,###', ValorSerie) + ' ' + (Sender As TChart).Series[0].Labels[iIndex] + ' ';

      Y := Y + 25;

      If (Not pnlHint.Visible) Then
        pnlHint.Visible := True;

      If (pnlHint.Parent <> (Sender As TWinControl)) Then
        pnlHint.Parent := (Sender As TWinControl);

//      pnlHint.Visible := True;
//      pnlHint.Parent := (Sender As TWinControl);
//      pnlHint.Top := Y;
//      pnlHint.Left := X;

      If ((X + pnlHint.Width) > pnlHint.Parent.Width) Then
        pnlHint.Left := X - ((X + pnlHint.Width) - pnlHint.Parent.Width)
      Else
        pnlHint.Left := X;

      If ((Y + pnlHint.Height) > pnlHint.Parent.Height) Then
        pnlHint.Top := Y - ((Y + pnlHint.Height) - pnlHint.Parent.Height)
      Else
        pnlHint.Top := Y;

    End
    Else
      pnlHint.Visible := False;
  end
  Else
    pnlHint.Visible := False;

end;

class procedure TFuncoes.chartBarStack100ShowHint(Sender: TObject; X,
  Y: Integer; pnlHint: TPanel; lblHint: TStaticText);
var
  i           : Integer;
  iIndex      : Integer;
  auxSerie    : THorizBarSeries;
  ValorSerie  : Double;
  ValorTotalY : Double;

  Function getValorTotalSerieTitulo(YLabel: String): Double;
  Var
    i,yl      : Integer;
    auxSerie2 : THorizBarSeries;
  Begin
    Result := 0;

    For i := 0 To (Sender As TChart).SeriesCount - 1 Do
    Begin
      auxSerie2 := THorizBarSeries((Sender As TChart).Series[i]);

      For yl := 0 To auxSerie2.Labels.Count - 1 Do
      Begin
        If (auxSerie2.Labels[yl] = YLabel) Then
        Begin
          Result := Result + auxSerie2.ValuesList[0].Value[yl];
          Break;
        End;
      End;

    End;
  End;

begin
  auxSerie := Nil;
  iIndex := -1;

  For i := 0 To (Sender As TChart).SeriesCount - 1 Do
  Begin
    iIndex := (Sender As TChart).Series[i].Clicked(X, Y);
    If (iIndex >= 0) then
    Begin
      auxSerie := THorizBarSeries((Sender As TChart).Series[i]);
      Break;
    End;
  End;

  If (iIndex >= 0) And (auxSerie <> Nil) then
  begin
    if auxSerie.GetCursorValueIndex > -1 then
    begin
      ValorSerie := auxSerie.GetMarkValue( auxSerie.GetCursorValueIndex );
      ValorTotalY := getValorTotalSerieTitulo(auxSerie.Labels[iIndex]);
      lblHint.Caption := ' ' + FormatFloat('0.00%', (ValorSerie * 100) / ValorTotalY ) + ' - ' + FormatFloat('#,###', ValorSerie) + ' - ' + auxSerie.Title + ' ';

      Y := Y + 25;

      If (Not pnlHint.Visible) Then
        pnlHint.Visible := True;

      If (pnlHint.Parent <> (Sender As TWinControl)) Then
        pnlHint.Parent := (Sender As TWinControl);

      //pnlHint.Top := Y;
      //pnlHint.Left := X;

      If ((X + pnlHint.Width) > pnlHint.Parent.Width) Then
        pnlHint.Left := X - ((X + pnlHint.Width) - pnlHint.Parent.Width)
      Else
        pnlHint.Left := X;

      If ((Y + pnlHint.Height) > pnlHint.Parent.Height) Then
        pnlHint.Top := Y - ((Y + pnlHint.Height) - pnlHint.Parent.Height)
      Else
        pnlHint.Top := Y;

    End
    Else
      pnlHint.Visible := False;
  end
  Else
    pnlHint.Visible := False;

end;

class procedure TFuncoes.ColumnOnGetTextVazio(Sender: TField; var Text: String;
  DisplayText: Boolean);
begin
  Text := '';
end;

class function TFuncoes.getTelefoneFmt(DDDTelefone: String): TRetTelefoneFmt;
begin
  DDDTelefone := TFuncoes.getSomenteNumeros(DDDTelefone, '+');

  Result.Invalido := True;
  Result.DDD := '';
  Result.Telefone := '';
  Result.Prefixo := '';
  Result.Sufixo := '';
  Result.Movel := False;
  Result.Internacional := False;

  If ((Length(DDDTelefone) In [12,13]) And (AnsiStartsText('55', DDDTelefone))) Or ((Length(DDDTelefone) In [13,14]) And (AnsiStartsText('+55', DDDTelefone))) Then
  Begin
    //5511971935676   //+5511971935676
    //551171935676    //+551171935676

    If (AnsiStartsText('+55', DDDTelefone)) Then
      DDDTelefone := Copy(DDDTelefone, 2, Length(DDDTelefone));

    Result.DDD := Copy(DDDTelefone, 3, 2);
    Result.Telefone := Copy(DDDTelefone, 5, 99);
  End
  Else If (AnsiStartsText('+', DDDTelefone)) Then
  Begin
    If (Not AnsiStartsText('+55', DDDTelefone)) Then
    Begin
      //É internacional e não é brasil:
      //DDDTelefone := Copy(DDDTelefone, 2, Length(DDDTelefone));

      Result.DDD := '';
      Result.Telefone := DDDTelefone;
      Result.Internacional := True;
    End;
  End
  Else If (Length(DDDTelefone) In [10,11,12]) And (AnsiStartsText('0', DDDTelefone)) Then
  Begin
    If (Length(DDDTelefone) In [10,11]) And ((AnsiStartsText('0800', DDDTelefone)) Or (AnsiStartsText('0300', DDDTelefone))) Then
    Begin
      //0800553333
      //08005554444
      //03005554444
      Result.DDD := '';
      Result.Telefone := DDDTelefone;
    End
    Else
    Begin
      //011971935676
      //01171935676
      Result.DDD := Copy(DDDTelefone, 2, 2);
      Result.Telefone := Copy(DDDTelefone, 4, 99);
    End;
  End
  Else If (Length(DDDTelefone) In [10,11]) Then
  Begin
    //11971935676
    //1171935676
    Result.DDD := Copy(DDDTelefone, 1, 2);
    Result.Telefone := Copy(DDDTelefone, 3, 99);
  End
  Else If (Length(DDDTelefone) In [3,4,5]) Then
  Begin
    Result.DDD := '';
    Result.Telefone := DDDTelefone;
  End;
//  Else If (Length(DDDTelefone) In [8,9]) Then
//  Begin
//    //971935676
//    //71935676
//    Result.DDD := '';
//    Result.Telefone := Copy(DDDTelefone, 1, 99);
//  End;

  If (Result.Telefone <> '') Then
  Begin
    Result.Invalido := False;

    If (Not Result.Internacional) Then
    Begin
      If (Length(Result.Telefone) = 8) And (Result.Telefone[1] In ['9','8','7']) Then
        Result.Telefone := '9' + Result.Telefone;

      If (Length(Result.Telefone) In [8,9]) Then
      Begin
        Result.Prefixo := Copy(Result.Telefone, 1, Length(Result.Telefone) - 4);
        Result.Sufixo := AnsiRightStr(Result.Telefone, 4);
        Result.Movel := (AnsiStartsText('9', Result.Telefone));
      End
      Else
        Result.Movel := False;
    End
    Else
    Begin
      Result.Prefixo := '';
      Result.Sufixo := Result.Telefone;
    End;

  End;

  If (Result.isValido) And (Result.DDD <> '') And (Not isDDDValido(Result.DDD)) Then
  Begin
    Result.Invalido := True;
    Result.DDD      := '';
    Result.Telefone := DDDTelefone;
    Result.Prefixo  := '';
    Result.Sufixo   := '';
    Result.Movel    := False;
    Result.Internacional := False;
  End;

end;

class function TFuncoes.getValidosNomeArquivo(Valor: String): String;
var
  Loop : Integer;

begin
  Result := '';

  For Loop := 1 To Length(Valor) Do
  begin
    if Not (AnsiMatchText(Valor[Loop], ['\','/','|','?','<','>','*',':','“',''])) then
      Result := Result + Valor[Loop];
  End;
end;

class function TFuncoes.getValorURLQueryParams(ArgumentosParams: TArguments;
  Chave: String): String;
Var
  i     : Integer;
  iPos  : Integer;

begin
  Result := '';

  If (Chave <> '') Then
  Begin
    Chave := Chave + '=';

    For i := 0 To High(ArgumentosParams) Do
    Begin
      iPos := Pos(AnsiUpperCase(Chave), AnsiUpperCase(ArgumentosParams[i]));
      If (iPos > 0) Then
      Begin
        iPos := iPos + Chave.Length;
        Result := Trim(Copy(ArgumentosParams[i], iPos, length(ArgumentosParams[i])));
        Break;
      End;
    End;
  End;
end;

class function TFuncoes.getIndexURLQueryParams(ArgumentosParams: TArguments;
  Chave: String): Integer;
Var
  i     : Integer;
  iPos  : Integer;

begin
  Result := -1;

  If (Chave <> '') Then
  Begin
    Chave := Chave + '=';

    For i := 0 To High(ArgumentosParams) Do
    Begin
      iPos := Pos(AnsiUpperCase(Chave), AnsiUpperCase(ArgumentosParams[i]));
      If (iPos > 0) Then
      Begin
        Result := i;
        Break;
      End;
    End;
  End;

end;

class function TFuncoes.getVersaoExe(const pID: Cardinal): String;
var
  hProcess: THandle;
  path: array[0..MAX_PATH - 1] of char;
begin
  Result := '';

  hProcess := OpenProcess(PROCESS_QUERY_INFORMATION or PROCESS_VM_READ, false, PID);
  if hProcess <> 0 then
  begin
    try
      if GetModuleFileNameEx(hProcess, 0, path, MAX_PATH) > 0 then
        result := getVersaoExe(path);
    finally
      CloseHandle(hProcess)
    end
  end;
//  else
//    RaiseLastOSError;

//var
//  szFileName: array[0..MAX_PATH] of Char;
//begin
//  FillChar(szFileName, SizeOf(szFileName), #0);
//  GetModuleFileName(HandleProcess, szFileName, MAX_PATH);
//
//  Result := getVersaoExe(szFileName);
end;

class function TFuncoes.getVersaoOrdem(Versao: String): Int64;
Var
  strList   : TStringList;
  retOrdem  : String;

begin
  retOrdem := '';

  strList := ConcatToStringList(Versao, '.');
  Try
    If (strList.Count > 0) Then
      retOrdem := retOrdem + strList[0].PadLeft(3, '0')
    Else
      retOrdem := retOrdem + '000';

    If (strList.Count > 1) Then
      retOrdem := retOrdem + strList[1].PadLeft(3, '0')
    Else
      retOrdem := retOrdem + '000';

    If (strList.Count > 2) Then
      retOrdem := retOrdem + strList[2].PadLeft(3, '0')
    Else
      retOrdem := retOrdem + '000';

    If (strList.Count > 3) Then
      retOrdem := retOrdem + strList[3].PadLeft(3, '0')
    Else
      retOrdem := retOrdem + '000';
  Finally
    strList.Destroy;
  End;

  Result := StrToInt64Def(retOrdem, 0);
end;

class function TFuncoes.getVersaoExe(const Filename: String): String;
type
  TVersionInfo = packed record
    Dummy : array[0..7] of Byte;
    V2, V1, V4, V3: Word;
end;
var
  Zero, Size  : Cardinal;
  Data        : Pointer;
  VersionInfo : ^TVersionInfo;

begin
  Size := GetFileVersionInfoSize(Pointer(Filename), Zero);
  if Size = 0 then
    Result := '\'
  else
  begin
    GetMem(Data, Size);
    try
      GetFileVersionInfo(Pointer(Filename), 0, Size, Data);
      VerQueryValue(Data, '\\\', Pointer(VersionInfo), Size);
      Result := Format('%d.%d.%d.%d', [VersionInfo.V1, VersionInfo.V2, VersionInfo.V3, VersionInfo.V4]);
    finally
      FreeMem(Data);
    end;
  end;
end;

procedure TFuncoes.HabilitarCampos(pHabilitar: Boolean; pCampo: TObject);
begin
  If( pCampo is TDBLookupComboBox) then
  Begin
    If pHabilitar then
    Begin
      (pCampo as TDBLookupComboBox).Color    := clWindow;
      (pCampo as TDBLookupComboBox).ReadOnly := not pHabilitar;
    End else
    Begin
      (pCampo as TDBLookupComboBox).Color    := clScrollBar;
      (pCampo as TDBLookupComboBox).ReadOnly := not pHabilitar;
    End;
  End;

  If( pCampo is TEdit) then
  Begin
    If pHabilitar then
    Begin
      (pCampo as TEdit).Color    := clWindow;
      (pCampo as TEdit).ReadOnly := not pHabilitar;
    End else
    Begin
      (pCampo as TEdit).Color    := clScrollBar;
      (pCampo as TEdit).ReadOnly := not pHabilitar;
    End;
  End;

  If( pCampo is TMaskEdit) then
  Begin
    If pHabilitar then
    Begin
      (pCampo as TMaskEdit).Color    := clWindow;
      (pCampo as TMaskEdit).ReadOnly := not pHabilitar;
    End else
    Begin
      (pCampo as TMaskEdit).Color    := clScrollBar;
      (pCampo as TMaskEdit).ReadOnly := not pHabilitar;
    End;
  End;

  If( pCampo is TComboBox) then
  Begin
    If pHabilitar then
      (pCampo as TComboBox).Enabled := pHabilitar
    else
      (pCampo as TComboBox).Enabled := pHabilitar;
  End;

  If( pCampo is TButton) then
  Begin
    If pHabilitar then
      (pCampo as TButton).Enabled := pHabilitar
    else
      (pCampo as TButton).Enabled := pHabilitar;
  End;

  If( pCampo is TSpeedButton) then
  Begin
    If pHabilitar then
      (pCampo as TSpeedButton).Enabled := pHabilitar
    else
      (pCampo as TSpeedButton).Enabled := pHabilitar;
  End;

  If( pCampo is TRadioGroup) then
  Begin
    If pHabilitar then
      (pCampo as TRadioGroup).Enabled := pHabilitar
    else
      (pCampo as TRadioGroup).Enabled := pHabilitar;
  End;

  If( pCampo is TPanel) then
  Begin
    If pHabilitar then
      (pCampo as TPanel).Visible := pHabilitar
    Else
      (pCampo as TPanel).Visible := pHabilitar;
  End;

  If( pCampo is TLabel) then
  Begin
    If pHabilitar then
      (pCampo as TLabel).Caption := (pCampo as TLabel).Caption + ' *'
    else
      (pCampo as TLabel).Caption := StringReplace((pCampo as TLabel).Caption, ' *', '', [rfReplaceAll]);
  End;

  If( pCampo is TMemo) then
  Begin
    If pHabilitar then
    Begin
      (pCampo as TMemo).Color    := clWindow;
      (pCampo as TMemo).ReadOnly := not pHabilitar;
    End else
    Begin
      (pCampo as TMemo).Color    := clScrollBar;
      (pCampo as TMemo).ReadOnly := not pHabilitar;
    End;
  End;

  If( pCampo is TEdit) then
  Begin
    If pHabilitar then
    Begin
      (pCampo as TEdit).ReadOnly := not pHabilitar;
    End else
    Begin
      (pCampo as TEdit).ReadOnly := not pHabilitar;
    End;
  End;
end;

Class Function TFuncoes.EmptyValueAs(Text : String; DefValue : String; ForceTrim : Boolean = True) : String;
Begin
  If (ForceTrim) Then
  Begin
    If (Trim(Text) = '') Then
      Result := DefValue
    Else
      Result := Trim(Text)
  End Else
    If (Not ForceTrim) Then
    Begin
      If (Text = '') Then
        Result := DefValue
      Else
        Result := Text;
    End;
End;

procedure TFuncoes.SetMemoryLeaksOnShutdown;
begin
  ReportMemoryLeaksOnShutdown := True;
end;

class function TFuncoes.isTelefoneCelular(DDD, Telefone: String): Boolean;
begin
  Result := (Length(DDD) = 2) And (Length(Telefone) = 9);
end;

class function TFuncoes.isURL(Valor: String): Boolean;
begin
  Result := (Pos('https://', Valor) = 1) Or (Pos('http://', Valor) = 1);
end;

class function TFuncoes.isObjectExcelAvailable: Boolean;
var
  ClassID: TCLSID;
begin
  Result := Succeeded(CLSIDFromProgID(PWideChar(WideString('Excel.Application')), ClassID));
end;

class function TFuncoes.isCNPJValido(NumCNPJ: String): Boolean;
var
  Cnpj: string;
  dg1, dg2: integer;
  x, total: integer;
  Retorno: boolean;
begin

  Retorno := False;
  cnpj:='';

  //Analisa os formatos
  If Length(numCNPJ) = 18 then
  Begin
    If (Copy(numCNPJ,3,1) + Copy(numCNPJ,7,1) + Copy(numCNPJ,11,1) + Copy(numCNPJ,16,1) = '../-') then
    Begin
    Cnpj := Copy(numCNPJ,1,2) + Copy(numCNPJ,4,3) + Copy(numCNPJ,8,3) + Copy(numCNPJ,12,4) + Copy(numCNPJ,17,2);
    Retorno :=True;
    End;
  End;

  If Length(numCNPJ) = 14 then
  Begin
    Cnpj := numCNPJ;
    Retorno := True;
  End;
//Verifica

  If Retorno then
  Begin
    Try
      //1° digito
      total:=0;
      For x:=1 to 12 do
      begin
        If x < 5 then
          Inc(total, StrToInt(Copy(cnpj, x, 1)) * (6 - x))
        Else
          Inc(total, StrToInt(Copy(cnpj, x, 1)) * (14 - x));
      End;

      dg1:=11 - (total mod 11);

      If dg1 > 9 then
          dg1:=0;
      //2° digito
      total:=0;

      For x:=1 to 13 do
      Begin
        If x < 6 then
          Inc(total, StrToInt(Copy(cnpj, x, 1)) * (7 - x))
        Else
          Inc(total, StrToInt(Copy(cnpj, x, 1)) * (15 - x));
      End;

      dg2:=11 - (total mod 11);

      If dg2 > 9 then
          dg2:=0;

      //Validação final
      If (dg1 = StrToInt(Copy(cnpj, 13, 1))) and (dg2 = StrToInt(Copy(cnpj, 14, 1))) then
        Retorno := True
      Else
          Retorno := False;
    Except
      Retorno := False;
    End;
  End;

  Result := Retorno;
end;

class function TFuncoes.isCPFValido(CPF: String): Boolean;
var  dig10, dig11: string;
    s, i, r, peso: integer;
begin
// length - retorna o tamanho da string (CPF é um número formado por 11 dígitos)
   if ((CPF = '00000000000') or (CPF = '11111111111') or
      (CPF = '22222222222') or (CPF = '33333333333') or
      (CPF = '44444444444') or (CPF = '55555555555') or
      (CPF = '66666666666') or (CPF = '77777777777') or
      (CPF = '88888888888') or (CPF = '99999999999') or
      (length(CPF) <> 11))
     then begin
              Result := false;
              exit;
            end;

// try - protege o código para eventuais erros de conversão de tipo na função StrToInt
  try
{ *-- Cálculo do 1o. Digito Verificador --* }
    s := 0;
    peso := 10;
    for i := 1 to 9 do
    begin
// StrToInt converte o i-ésimo caractere do CPF em um número
      s := s + (StrToInt(CPF[i]) * peso);
      peso := peso - 1;
    end;
    r := 11 - (s mod 11);
    if ((r = 10) or (r = 11))
       then dig10 := '0'
    else str(r:1, dig10); // converte um número no respectivo caractere numérico

{ *-- Cálculo do 2o. Digito Verificador --* }
    s := 0;
    peso := 11;
    for i := 1 to 10 do
    begin
      s := s + (StrToInt(CPF[i]) * peso);
      peso := peso - 1;
    end;
    r := 11 - (s mod 11);
    if ((r = 10) or (r = 11))
       then dig11 := '0'
    else str(r:1, dig11);

{ Verifica se os digitos calculados conferem com os digitos informados. }
    if ((dig10 = CPF[10]) and (dig11 = CPF[11]))
       then Result := true
    else Result := false;
  except
    Result := false
  end;
end;

class function TFuncoes.isEmailValido(Email: String): Boolean;
Type TMailStates = (msBegin, msAtom, msQText, msQChar, msQuote,
                    msLocalPeriod, msExpectingSubdomain, msSubdomain,
                    msHyphen);
var L_MailState  : TMailStates;
    L_Index      : Integer;
    L_Length     : Integer;
    L_SubDomains : Integer;
    L_Char       : Char;
begin
  L_MailState  := msBegin;
  L_Length     := Length(Email);
  L_Index      := 1;
  L_SubDomains := 1;
  While (L_Index <= L_Length) do
  Begin
    L_Char := Email[L_Index];
    Case L_MailState of
      msBegin:
        If (CharInSet(L_Char,SPECIAL_CHARS)) then
          L_MailState := msAtom
        Else
        If (L_Char = '"') then
          L_MailState := msQText
        Else
          Break;
      msAtom:
        If (L_Char = '@') then
          L_MailState := msExpectingSubdomain
        Else
        If (L_Char = '.') then
          L_MailState := msLocalPeriod
        Else
        If not (CharInSet(L_Char,SPECIAL_CHARS)) then
          Break;
      msQText:
        If (L_Char = '\') then
          L_MailState := msQChar
        Else if (L_Char = '"') then
          L_MailState := msQuote
        Else if not (CharInSet(L_Char,QUOTED_STRING_CHARS)) then
          Break;
      msQChar:
        L_MailState := msQText;
      msQuote:
        If (L_Char = '@') then
          L_MailState := msExpectingSubDomain
        Else if (L_Char = '.') then
          L_MailState := msLocalPeriod
        Else
          Break;
      msLocalPeriod:
        If (CharInSet(L_Char,SPECIAL_CHARS)) then
             L_MailState := msAtom
        Else
        If (L_Char = '"') then
          L_MailState := msQText
        Else
             Break;
      msExpectingSubDomain:
        If (CharInSet(L_Char,LETTERS_DIGITS)) then
          L_MailState := msSubDomain
        Else
          Break;
      msSubDomain:
        If (L_Char = '.') then
        Begin
          L_SubDomains := L_SubDomains + 1;
          L_MailState := msExpectingSubDomain
        End else
        If (L_Char = '-') then
          L_MailState := msHyphen
        else
        If not (CharInSet(L_Char,LETTERS_DIGITS)) then
          Break;
      msHyphen:
        If (CharInSet(L_Char,LETTERS_DIGITS)) then
          L_MailState := msSubDomain
        else if (L_Char <> '-') then
          Break;
    End;

    L_Index := L_Index + 1;
  End;

  If (L_Index <= L_Length) then
    Result := False
  Else
    Result := (L_MailState = msSubDomain) and (L_SubDomains >= 2);
end;

function TFuncoes.IsWindows64: Boolean;
type
  TIsWow64Process = function(AHandle:THandle; var AIsWow64: BOOL): BOOL; stdcall;
var
  vKernel32Handle: DWORD;
  vIsWow64Process: TIsWow64Process;
  vIsWow64: BOOL;
begin
  Result := False;
  vKernel32Handle := LoadLibrary('kernel32.dll');

  If (vKernel32Handle = 0) then
    Exit;

  Try
    @vIsWow64Process := GetProcAddress(vKernel32Handle, 'IsWow64Process');

    If not Assigned(vIsWow64Process) then
      Exit;

    vIsWow64 := False;

    If (vIsWow64Process(GetCurrentProcess, vIsWow64)) then
      Result := vIsWow64;
  Finally
    FreeLibrary(vKernel32Handle);
  End;
end;

function TFuncoes.KeyDown(Key: Word; ReadOnly: Boolean): Integer;
begin
  If (key in [vk_down, vk_up, VK_left, vk_right]) and (ReadOnly) then
    Result := 0
  Else
    Result := key;
end;

class procedure TFuncoes.KeyPressValor(Edit: TEdit; Var Key: Char);
begin
  if (Key in ['0'..'9',chr(vk_back),',']) then
  begin
    if (key = ',') and (Pos(',', Edit.Text) >= 1) then
      Key := #0;
  end
  else
    Key := #0;
end;

class procedure TFuncoes.KillProcess(AppHandle: Cardinal);
Var
  dwPid: Cardinal;
begin
  GetWindowThreadProcessId(AppHandle, @dwPid);
  ShellExecute(0, 'open', 'taskkill', PWideChar('/F /PID ' + dwPid.ToString), Nil, SW_HIDE);
end;

function TFuncoes.LimpaString(sString: String): String;
var
  tString: String;
begin
  tString := sString;
  // REMOVE O ENTER
  sString := trim(StringReplace(sString,#$A,'',[rfReplaceAll,rfIgnoreCase]));
  // REMOVE O PIPE(|)
  sString := trim(StringReplace(sString,'|','',[rfReplaceAll,rfIgnoreCase]));
  sString := trim(StringReplace(sString,'"','',[rfReplaceAll,rfIgnoreCase]));
  sString := trim(StringReplace(sString,'''','',[rfReplaceAll,rfIgnoreCase]));
  sString := trim(StringReplace(sString,';',',',[rfReplaceAll,rfIgnoreCase]));
  sString := trim(StringReplace(sString,chr(9),'',[rfReplaceAll,rfIgnoreCase]));
  sString := trim(StringReplace(sString,chr(10),'',[rfReplaceAll,rfIgnoreCase]));
  sString := trim(StringReplace(sString,chr(13),'',[rfReplaceAll,rfIgnoreCase]));

  Result:= sString;
end;

class function TFuncoes.getFileSize(Arquivo: String): Integer;
var
   f: file of Byte;
   size: Longint;

begin
  Result := 0;

  if FileExists(Arquivo) then
  begin
    AssignFile(f, Arquivo);
    Reset(f);
    try
      size := FileSize(f);
      Result := size;
    finally
      CloseFile(f);
    end;
  end;
end;

class function TFuncoes.FormatarSegundos(Segundos: Int64; IncluirHora: Boolean): String;
Var
  Tempo : Int64;
  iH, iM: Int64;
  sS    : String;
  Negativo  : Boolean;

begin
  Negativo := False;

  Tempo := Segundos;

  //Tempo := Tempo div 1000;
  iH := Trunc(Tempo / 3600);
  Tempo := Tempo - (iH * 3600);

  iM := Trunc(Tempo / 60);
  Tempo := Tempo - (iM * 60);

  If (Not IncluirHora) Then
    iM := iM + (iH * 60);

  If (Tempo < 0) Then
  Begin
    Tempo := Tempo * -1;
    Negativo := True;
  End;

  If (Tempo < 10) Then
    sS := '0' + IntToStr(Tempo)
  Else
    sS := IntToStr(Tempo);

  If (iM < 0) Then
    Negativo := True;

  If (iM < 0) Then
    iM := iM * -1;

  If (Not IncluirHora) Or (iH = 0) Then
    Result := IntToStr(iM) + ' min ' + sS + ' seg'
  Else
    Result := IntToStr(iH) + ' hr ' + IntToStr(iM) + ' min ' + sS + ' seg';

  If (Negativo) Then
    Result := '- ' + Result;

//    Result := Format('%d hs %d min %d seg', [iH, iM, Tempo]);
//    Result := Format('%d min %d seg', [iM, sS]);


end;

class procedure TFuncoes.ComboBoxCarregarPeriodoMensal(comboBox: TComboBox;
  MesesRetroativos: Integer);
Var
  i       : Integer;
  count   : Integer;
  Ano     : Integer;
  curDate : TDate;

begin
  ComboBox.Style := csOwnerDrawFixed;
  ComboBox.Items.Clear;

  curDate := StartOfTheMonth(Now);
  i := MonthOf(Now);
  Ano := YearOf(Now);

  count := 0;
  While (count < MesesRetroativos) Do
  Begin
    comboBox.Items.AddObject(MES_CALENDARIO[i] + ' - ' + Ano.ToString, TObject(Trunc(curDate)) );

    count := count + 1;
    i := i -1;
    If (i < 1) Then
    Begin
      i := 12;
      Ano := Ano - 1;
    End;

    curDate := IncMonth(curDate, -1);
  End;


end;

//class function TFuncoes.ComboBoxPeriodoMensalToInicioFim(
//  Index: Integer): Boolean;
//begin
//
//end;

class procedure TFuncoes.ComboBoxKeyDownLimpar(Sender: TObject; var Key: Word; Shift: TShiftState);
Begin
  If (Key = VK_DELETE) Or (Key = VK_BACK) Then
  Begin
    If (Sender Is TDBLookupComboBox) Then
    Begin
      (Sender As TDBLookupComboBox).KeyValue := Null;

      If Assigned((Sender As TDBLookupComboBox).OnClick) Then
        (Sender As TDBLookupComboBox).OnClick(Sender);
    End
    Else
    Begin
      (Sender As TComboBox).ItemIndex := -1;

      If Assigned((Sender As TComboBox).OnClick) Then
        (Sender As TComboBox).OnClick(Sender);
    End;
  End;
End;

Class Function TFuncoes.ComboBoxKeyGetValue(DBLookupComboBox : TDBLookupComboBox) : String;
Begin
  If (Trim(DBLookupComboBox.Text) = '') Or (DBLookupComboBox.KeyValue = '0') Then
    Result := ''
  Else
    Result := DBLookupComboBox.KeyValue;
End;

class function TFuncoes.MemoryStreamToString(M: TMemoryStream): String;
//Var
//  SS: TStringStream;
begin
//  if M <> nil then
//  begin
//    SS := TStringStream.Create('');
//    try
//      SS.CopyFrom(M, 0);  // No need to position at 0 nor provide size
//      Result := SS.DataString;
//    finally
//      SS.Free;
//    end;
//  end else
//  begin
//    Result := '';
//  end;

//outra forma:
  SetString(Result, PAnsiChar(M.Memory), M.Size);

//outra forma:
//  SetString(Result, PChar(M.Memory), M.Size div SizeOf(Char));
end;

class function TFuncoes.isCriptografado(Src: String): Boolean;
begin
  Result := (TFuncoes.Criptografia(acDescriptografar, Trim(Src)) <> '');
end;

class function TFuncoes.isDDDValido(DDD: String): Boolean;
begin
  Case StrToIntDef(DDD, 0) Of
    11,12,13,14,15,16,17,18,19              : Result := True;
    21,22,24,27,28                          : Result := True;
    31,32,33,34,35,37,38                    : Result := True;
    41,42,43,44,45,46,47,48,49              : Result := True;
    51,53,54,55,61,62,63,64,65,66,67,68,69  : Result := True;
    71,73,74,75,77,79                       : Result := True;
    81,82,83,84,85,86,87,88,89              : Result := True;
    91,92,93,94,95,96,97,98,99              : Result := True;
  Else
    Result := False;
  End;
end;

class procedure TFuncoes.CriarAtalho(sExeFileName, sParams, sIconFileName, sLnkFileName: String);
Var
  MyObject  : IUnknown;
  MySLink   : IShellLink;
  MyPFile   : IPersistFile;

begin
  If (AnsiLowerCase(ExtractFileExt(sLnkFileName)) <> '.lnk') Then
    sLnkFileName := sLnkFileName + '.lnk';

  MyObject := CreateComObject(CLSID_ShellLink);
  MySLink  := MyObject as IShellLink;
  MyPFile  := MyObject as IPersistFile;
  with MySLink do
  begin
    SetPath(PChar(sExeFileName));
    SetArguments(PChar(sParams));
    SetWorkingDirectory(PChar(ExtractFilePath(sExeFileName)));
    SetIconLocation(PWideChar(sIconFileName),0);
  end;
  MyPFile.Save(PWChar(WideString(sLnkFileName)), False);
end;

class function TFuncoes.Criptografia(Action: TAcaoCriptogracia; Src: string): string;
Label Fim;
var
    KeyLen : Integer;
    KeyPos : Integer;
    OffSet : Integer;
    Dest, Key : String;
    SrcPos : Integer;
    SrcAsc : Integer;
    TmpSrcAsc : Integer;
    Range : Integer;
    vRange: Pointer;
    vMemory: TMemoryStream;
begin
  try
    if (Src = '') Then
    begin
        Result:= '';
        Goto Fim;
    end;

    vMemory := TMemoryStream.Create;
    vRange  := vMemory.Memory;

    Key := '0E244A944B6148E5A04B71A0F0D21E29'+
           '4565855A4DDA47F08666B597494D21AA'+
           'C825B6C24194457B82E912468E2D2120'+
           '64AFE2B4D4C246C88087655F97D5430';

    Dest := '';
    KeyLen := Length(Key + vMemory.MethodName(vRange));
    KeyPos := 0;
    Range := 256;

    vMemory.Destroy;

    if (Action = acCriptografar) then
    begin
        Randomize;
        OffSet := Random(Range);
        Dest := Format('%1.2x',[OffSet]);
        for SrcPos := 1 to Length(Src) do
        begin
            SrcAsc := (Ord(Src[SrcPos]) + OffSet) Mod 255;

            if KeyPos < KeyLen then
              KeyPos := KeyPos + 1
            else
              KeyPos := 1;

            SrcAsc := SrcAsc Xor Ord(Key[KeyPos]);
            Dest := Dest + Format('%1.2x',[SrcAsc]);
            OffSet := SrcAsc;
        end;
    end
    else if (Action = acDescriptografar) then
    begin
        OffSet := StrToInt('$'+ copy(Src,1,2));
        SrcPos := 3;
        repeat
            SrcAsc := StrToInt('$'+ copy(Src,SrcPos,2));

            if (KeyPos < KeyLen) then
                KeyPos := KeyPos + 1
            else
                KeyPos := 1;

            TmpSrcAsc := SrcAsc xor Ord(Key[KeyPos]);

            if TmpSrcAsc <= OffSet then
                TmpSrcAsc := 255 + TmpSrcAsc - OffSet
            else
                TmpSrcAsc := TmpSrcAsc - OffSet;

            Dest := Dest + Chr(TmpSrcAsc);
            OffSet := SrcAsc;
            SrcPos := SrcPos + 2;
        until (SrcPos >= Length(Src));
    end;
    Result := Dest;
    Fim:
  except
    Result := '';
  end;
end;

class function TFuncoes.ParseStrToArray(const Cmd, Separador: String): TArguments;
Var
  NewCmd       : String;
  ArraySize    : Integer;
  iBar1, IBar2 : Integer;
  Cont         : Integer;
begin
  NewCmd  := Cmd;

  If (Cmd.Length > 0) And (Cmd[1] <> Separador) Then
    NewCmd := Separador + Cmd;

  ArraySize := TRegEx.Matches(NewCmd, Separador).Count;
  SetLength(Result, ArraySize);
  NewCmd    := NewCmd + Separador;

  iBar1 := Pos (Separador, NewCmd);
  Delete (NewCmd, 1, iBar1);

  for Cont := 0 to ArraySize - 1 do begin
    iBar2 := Pos(Separador, NewCmd);

    Result[Cont] := TIdURI.URLDecode(Copy(NewCmd, 1, iBar2 - 1), IndyTextEncoding(encUTF8));

    Delete(NewCmd, 1, iBar2);
  end;
end;

class function TFuncoes.isAppResponding(hHandle: Cardinal): Boolean;
const
  { Specifies the duration, in milliseconds, of the time-out period }
  TIMEOUT = 150;
var
{$IFDEF WIN32}
  Res: DWORD;
{$ENDIF$}

{$IFDEF WIN64}
  Res: PDWORD_PTR;// DWORD;
{$ENDIF$}

  h: HWND;
begin
  h := hHandle;
  if h <> 0 then
    Result := SendMessageTimeOut(H, WM_NULL, 0, 0, SMTO_NORMAL OR SMTO_ABORTIFHUNG, TIMEOUT, Res) <> 0
  else
    Result := True;
end;

class function TFuncoes.isApp64BitsProcess(dwProcessId: DWORD): Boolean;
var
  IsWow64         : BOOL;
  PidHandle       : THandle;
  IsWow64Process  : TIsWow64Process;

begin
  Result := False;
  Try
    IsWow64Process := GetProcAddress(GetModuleHandle(Windows.kernel32), 'IsWow64Process');
    if Assigned(IsWow64Process) then
    begin
  //    //check if the current app is running under WOW
  //    if IsWow64Process(GetCurrentProcess(), IsWow64) then
  //      Result := IsWow64
  //    else
  //      RaiseLastOSError;
  //
  //    //the current delphi App is not running under wow64, so the current Window OS is 32 bit
  //    //and obviously all the apps are 32 bits.
  //    if not Result then Exit;

      PidHandle := OpenProcess(PROCESS_QUERY_INFORMATION, False, dwProcessId);
      if PidHandle > 0 then
      try
        if (IsWow64Process(PidHandle, IsWow64)) then
          Result := not IsWow64
        else
          RaiseLastOSError;
      finally
        CloseHandle(PidHandle);
      end;
    end;
  Except
    Result := False;
  End;
end;


{ TRetTelefoneFmt }

function TRetTelefoneFmt.getDDDTelefone: String;
begin
  Result := Self.DDD + Self.Telefone;
end;

function TRetTelefoneFmt.getDDDTelefoneMask(RemoverParenteses: Boolean): String;
begin
  Result := '';

  If (Not Self.Internacional) And (Self.DDD <> '') Then
  Begin
    Result := '(' + Self.DDD + ') ';

    Result := Result + Copy(Self.Telefone, 1, Length(Self.Telefone)-4);
    Result := Result + '-' + Copy(Self.Telefone, Length(Self.Telefone)-3, 4);

    Result := StringReplace(Result, '(', '', [rfReplaceAll]);
    Result := StringReplace(Result, ')', '', [rfReplaceAll]);
  End
  Else If (Not Self.Internacional) And (Self.DDD = '') And (Length(Self.getDDDTelefone) = 11) And (getDDDTelefone[1] = '0') Then //0800-555-4444
    Result := FormatMaskText('9999-999-9999;0; ', getDDDTelefone)

  Else If (Not Self.Internacional) And (Self.DDD = '') And (Length(Self.getDDDTelefone) = 10) And (getDDDTelefone[1] = '0') Then //0800-555-4444
    Result := FormatMaskText('9999-99-9999;0; ', getDDDTelefone)

  Else
    Result := getDDDTelefone;
end;

function TRetTelefoneFmt.isValido: Boolean;
begin
  Result := Not Self.Invalido;
end;

{ THeightDBGrid }

procedure THeightDBGrid.AllRows(DBGrid: TDBGrid; NewHeight: Word);
var
  i: DWord;
begin
  for i := 0 to THeightDBGrid(DBGrid).RowCount - 1 do
    THeightDBGrid(DBGrid).RowHeights[i] := NewHeight;
end;


end.
