unit MainUnit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FBDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.UI, FireDAC.Phys.IBBase, FireDAC.Phys.FB,
  Data.DB, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Grids,
  Vcl.ComCtrls, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, Vcl.DBGrids, Vcl.Buttons, Vcl.Menus,
  Vcl.ToolWin, FrmNewDBUnit, System.ImageList, Vcl.ImgList, System.IniFiles,
  System.UITypes,
  Vcl.WinXCtrls, System.StrUtils, System.Generics.Collections, System.IOUtils;

type
  TFieldCopyMeta = record
    Name: string;
    FieldType: Integer;
    SubType: Integer;
    Scale: Integer;
    FieldLength: Integer;
    CharacterLength: Integer;
    Precision: Integer;
    CharsetName: string;
    CollationName: string;
    NullFlag: Integer;
    IdentityType: Integer;
    IsComputed: Boolean;
  end;

  TFrmMain = class(TForm)
    FDConn: TFDConnection;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    Panel1: TPanel;
    txtDatabase: TEdit;
    txtUser: TEdit;
    txtPassword: TEdit;
    btnConnect: TButton;
    tvObjects: TTreeView;
    Splitter1: TSplitter;
    dbgDati: TDBGrid;
    qryDati: TFDQuery;
    dsDati: TDataSource;
    dlgOpenDB: TOpenDialog;
    btnSfoglia: TSpeedButton;
    Button1: TButton;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    menuNuovoDB: TMenuItem;
    menuApri: TMenuItem;
    N1: TMenuItem;
    Esci1: TMenuItem;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    imgTree: TImageList;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    DisconnettiDB1: TMenuItem;
    StatusBar: TStatusBar;
    MenuNuovaTabella: TMenuItem;
    N2: TMenuItem;
    popTree: TPopupMenu;
    mnuDisconnect: TMenuItem;
    mnuUnregisterDB: TMenuItem;
    mnuRegisterNewDB: TMenuItem;
    mnuRegisterNewServer: TMenuItem;
    mnuRemoveServer: TMenuItem;
    N5: TMenuItem;
    N3: TMenuItem;
    btnModificaTabella: TButton;
    N4: TMenuItem;
    miModificaTabella: TMenuItem;
    menuEliminaTabella: TMenuItem;
    N6: TMenuItem;
    menuEliminaCampo: TMenuItem;
    chkOnOff: TCheckBox;
    menuConnettiDB: TMenuItem;
    VisualizzaStruttura1: TMenuItem;
    popCreaNuovaTabella: TMenuItem;
    menuCopiaTabella: TMenuItem;
    menuEsportaDDL: TMenuItem;
    menuEseguiDDL: TMenuItem;
    N7: TMenuItem;
    Servizi1: TMenuItem;
    menuBackupDB: TMenuItem;
    menuRipristinaDB: TMenuItem;
    menuMigraLegacyDB: TMenuItem;
    menuSetupFirebird: TMenuItem;
    N9: TMenuItem;
    menuSvuotaTabella: TMenuItem;
    menuSvuotaDatabase: TMenuItem;
    menuCompattaDatabase: TMenuItem;
    N10: TMenuItem;
    menuCercaNelCampo: TMenuItem;
    menuRimuoviFiltroCampo: TMenuItem;
    menuEsportaDDLTabella: TMenuItem;
    menuNuovoGeneratore: TMenuItem;
    menuNuovaView: TMenuItem;
    menuNuovaProcedura: TMenuItem;
    menuNuovoTrigger: TMenuItem;
    menuNuovoDominio: TMenuItem;
    menuNuovoIndice: TMenuItem;
    menuNuovaException: TMenuItem;
    menuNuovoRuolo: TMenuItem;
    menuModificaOggetto: TMenuItem;
    menuEliminaOggetto: TMenuItem;
    menuConfrontaTabella: TMenuItem;
    menuConfrontaDatabase: TMenuItem;
    menuCopiaOggetto: TMenuItem;
    menuCopiaStrutturaDatabase: TMenuItem;
    menuSpostaOggetto: TMenuItem;
    menuIncollaOggetto: TMenuItem;
    menuCopiaDatiCampo: TMenuItem;
    menuConvertiBlobTesto: TMenuItem;
    N8: TMenuItem;
    Informazionisu1: TMenuItem;
    Informazionisu2: TMenuItem;
    procedure btnConnectClick(Sender: TObject);
    procedure btnSfogliaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure dbgDatiDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure menuNuovoDBClick(Sender: TObject);
    procedure Esci1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DisconnettiDB1Click(Sender: TObject);
    procedure MenuNuovaTabellaClick(Sender: TObject);
    procedure tvObjectsDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mnuDisconnectClick(Sender: TObject);
    procedure mnuUnregisterDBClick(Sender: TObject);
    procedure mnuRegisterNewDBClick(Sender: TObject);
    procedure mnuRemoveServerClick(Sender: TObject);
    procedure mnuRegisterNewServerClick(Sender: TObject);
    procedure popTreePopup(Sender: TObject);
    procedure miModificaTabellaClick(Sender: TObject);
    procedure tvObjectsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure menuEliminaTabellaClick(Sender: TObject);
    procedure menuEliminaCampoClick(Sender: TObject);
    procedure chkOnOffClick(Sender: TObject);
    procedure menuConnettiDBClick(Sender: TObject);
    procedure VisualizzaStruttura1Click(Sender: TObject);
    procedure tvObjectsClick(Sender: TObject);
    procedure tvObjectsAdvancedCustomDrawItem(Sender: TCustomTreeView;
      Node: TTreeNode; State: TCustomDrawState; Stage: TCustomDrawStage;
      var PaintImages, DefaultDraw: Boolean);
    procedure menuCopiaTabellaClick(Sender: TObject);
    procedure menuEsportaDDLClick(Sender: TObject);
    procedure menuEseguiDDLClick(Sender: TObject);
    procedure menuBackupDBClick(Sender: TObject);
    procedure menuRipristinaDBClick(Sender: TObject);
    procedure menuMigraLegacyDBClick(Sender: TObject);
    procedure menuSetupFirebirdClick(Sender: TObject);
    procedure menuSvuotaTabellaClick(Sender: TObject);
    procedure menuSvuotaDatabaseClick(Sender: TObject);
    procedure menuCompattaDatabaseClick(Sender: TObject);
    procedure menuCercaNelCampoClick(Sender: TObject);
    procedure menuRimuoviFiltroCampoClick(Sender: TObject);
    procedure menuEsportaDDLTabellaClick(Sender: TObject);
    procedure menuNuovoGeneratoreClick(Sender: TObject);
    procedure menuNuovaViewClick(Sender: TObject);
    procedure menuNuovaProceduraClick(Sender: TObject);
    procedure menuNuovoTriggerClick(Sender: TObject);
    procedure menuNuovoDominioClick(Sender: TObject);
    procedure menuNuovoIndiceClick(Sender: TObject);
    procedure menuNuovaExceptionClick(Sender: TObject);
    procedure menuNuovoRuoloClick(Sender: TObject);
    procedure menuModificaOggettoClick(Sender: TObject);
    procedure menuEliminaOggettoClick(Sender: TObject);
    procedure menuConfrontaTabellaClick(Sender: TObject);
    procedure menuConfrontaDatabaseClick(Sender: TObject);
    procedure menuCopiaOggettoClick(Sender: TObject);
    procedure menuCopiaStrutturaDatabaseClick(Sender: TObject);
    procedure menuSpostaOggettoClick(Sender: TObject);
    procedure menuIncollaOggettoClick(Sender: TObject);
    procedure menuCopiaDatiCampoClick(Sender: TObject);
    procedure menuConvertiBlobTestoClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Splitter1CanResize(Sender: TObject; var NewSize: Integer;
      var Accept: Boolean);
    procedure qryDatiAfterOpen(DataSet: TDataSet);
    procedure Informazionisu2Click(Sender: TObject);
  private
    { Private declarations }

    FDatabaseConnections: TObjectDictionary<string, TFDConnection>;
    FReadOnlyDatabasePaths: TDictionary<string, string>;
    FActiveDatabasePath: string;
    FCopiedDatabasePath: string;
    FCopiedCategoryName: string;
    FCopiedObjectName: string;
    FCurrentDataCategory: string;
    FCurrentDataObjectName: string;
    FCurrentDataFilterDescription: string;

    procedure ConnettiDB;
    procedure ConfiguraQueryDatiPerTabella(const TableName: string);
    procedure SalvaDatabaseSuFile(APath: string); // Scrive sul file INI
    procedure CaricaDatabaseDaFile; // Legge dal file INI
    procedure AggiungiCampiTabella(ANodeTabella: TTreeNode); // Legge le colonne
    procedure ScollegaDatabase;
    procedure RimuoviDatabaseDallaLista;
    procedure TestStrutturaTabella(const NomeTabella: string);
    procedure CaricaStrutturaTabellaLocale(const TableName: string);
    procedure ConfiguraConnessioneFirebird(AConn: TFDConnection; const DatabasePath,
      UserName, Password, Protocol: string);
    function CreaConnessioneFirebird(const DatabasePath, UserName, Password,
      Protocol: string): TFDConnection;
    function DetectFirebirdCompatibility(AConn: TFDConnection; out IsLegacyReadOnly: Boolean;
      out Description: string): Boolean;
    procedure RegisterDatabaseCompatibility(AConn: TFDConnection; const DatabasePath: string;
      IsLegacyReadOnly: Boolean; const Description: string);
    function IsReadOnlyDatabasePath(const DatabasePath: string): Boolean;
    function IsReadOnlyConnection(AConn: TFDCustomConnection): Boolean;
    function NormalizeDatabasePath(const DatabasePath: string): string;
    function ConnectionForDatabasePath(const DatabasePath: string): TFDConnection;
    function SelectedDatabaseConnection: TFDConnection;
    function ConnectDatabasePath(const DatabasePath: string;
      ShowErrors: Boolean = True): Boolean;
    function ActivateDatabaseConnection(const DatabasePath: string): Boolean;
    function SelectConnectedTargetDatabase(const DialogTitle, SourcePath: string;
      out TargetPath: string): Boolean;
    procedure DisconnectDatabasePath(const DatabasePath: string);
    procedure CloseAllDatabaseConnections;
    procedure RefreshDatabaseNode(const DatabasePath: string);
    function IsConnectedToSpecificDB(const AExpectedPath: string): Boolean;
    procedure CopiaTabellaSuAltroDatabase(const NomeTabella: string);
    procedure CopiaTabellaSuDatabase(const NomeTabella, DestDatabasePath: string);
    procedure ConfrontaTabellaConAltroDatabase(const NomeTabella: string);
    procedure ConfrontaDatabaseConAltroDatabase;
    procedure CopiaOggettoSuAltroDatabase(const CategoryName, ObjectName: string);
    procedure CopiaStrutturaSuAltroDatabase;
    procedure SpostaOggettoSuAltroDatabase(const CategoryName, ObjectName: string);
    procedure CopiaOggettoNegliAppunti(const CategoryName, ObjectName: string);
    function CanPasteCopiedObjectToNode(ANode: TTreeNode): Boolean;
    procedure IncollaOggettoSuNodo(ANode: TTreeNode);
    function LoadFieldCopyMeta(AConn: TFDConnection; const TableName,
      FieldName: string; out Meta: TFieldCopyMeta): Boolean;
    function FieldMetaToDDL(const Meta: TFieldCopyMeta): string;
    function FieldCopyKind(const Meta: TFieldCopyMeta): string;
    function FieldsAreCopyCompatible(const SourceMeta, DestMeta: TFieldCopyMeta;
      out ErrorMessage: string): Boolean;
    function FieldHasNullValues(AConn: TFDConnection; const TableName,
      FieldName: string): Boolean;
    function SelectDestinationFieldForCopy(const TableName, SourceFieldName: string;
      out DestFieldName: string): Boolean;
    procedure CopiaDatiDaCampoACampo(const TableName, SourceFieldName: string);
    procedure ConvertiBlobBinarioInBlobTesto(const TableName, FieldName: string);
    procedure AdattaColonneGridMain;
    function QuoteIdent(const AName: string): string;
    function QuoteDDLString(const AValue: string): string;
    function GeneraCreateDatabaseDDL: string;
    function FieldTypeDDL(FieldType, SubType, Scale, FieldLength,
      CharacterLength, FieldPrecision: Integer; const CharsetName,
      CollationName: string): string;
    function GeneraDDLDatabase(const TableFilter: string = ''): string;
    function SplitDDLScript(const ScriptText: string): TArray<string>;
    procedure EseguiDDLScript(const ScriptText: string);
    procedure EseguiDDLScriptSuConnessione(AConn: TFDConnection; const ScriptText: string;
      ShowResult: Boolean = True);
    procedure SalvaTestoComePDF(const FileName, Text: string);
    function DatabaseNodeOf(ANode: TTreeNode): TTreeNode;
    function SelectedDatabaseNode: TTreeNode;
    function SelectedDatabasePath: string;
    function ConnectedDatabasePath: string;
    function ObjectCategoryOfNode(ANode: TTreeNode): string;
    function IsObjectNodeInCategory(ANode: TTreeNode; const CategoryName: string): Boolean;
    procedure AddMetadataCategory(DBNode: TTreeNode; const CategoryName, SQLText,
      FieldName: string; ImageIdx: Integer; AddFields: Boolean = False);
    function GeneraDDLObject(const CategoryName, ObjectName: string): string;
    function SalvaDDLConPreview(const PreviewTitle, DefaultFileName,
      DDLText: string): Boolean;
    function FindGbakPath: string;
    function ConfigureFirebirdClient(ForceSetup: Boolean = False): Boolean;
    function DetectFirebirdClientPath: string;
    function FindBundledFirebirdOldTool(const ToolName: string): string;
    function BundledFirebirdOldRoot: string;
    function ValidateBundledFirebirdOldRuntime(out ErrorMessage: string): Boolean;
    function IsUnsupportedODSMessage(const Msg: string): Boolean;
    function IsInvalidDatabaseMessage(const Msg: string): Boolean;
    function DescribeLegacyBackupFailure(const OutputText, SourceFile: string): string;
    function MigraDatabaseLegacyFirebird(const SourceDatabasePath: string = ''): Boolean;
    function QuoteCmdParam(const AValue: string): string;
    function ExecuteProcessAndWait(const CommandLine: string;
      var ExitCode: Cardinal): Boolean;
    function ExecuteProcessAndCapture(const CommandLine: string;
      var ExitCode: Cardinal; out OutputText: string): Boolean;
    procedure EseguiGbak(const Arguments, SuccessMessage: string);
    function EnsureSelectedConnectedDatabase: Boolean;
    function ValidObjectName(const AName: string; out AError: string): Boolean;
    function MetadataObjectExists(const CategoryName, ObjectName: string): Boolean;
    function GeneratorCurrentValue(const GeneratorName: string): Int64;
    procedure LoadGeneratorDefinition(const GeneratorName: string; out InitialValue,
      CurrentValue, IncrementValue: Int64);
    function EditGeneratorDefinition(const DialogTitle, InitialName: string;
      AllowNameEdit: Boolean; var GeneratorName: string; var InitialValue,
      CurrentValue, IncrementValue: Int64): Boolean;
    function EditGeneratorValue(const GeneratorName: string; var InitialValue,
      CurrentValue, IncrementValue: Int64): Boolean;
    function BuildGeneratorDDL(const GeneratorName: string; InitialValue,
      CurrentValue, IncrementValue: Int64; IsCreate: Boolean): string;
    procedure LoadTableNames(AList: TStrings);
    function EditTriggerDefinition(const DialogTitle, InitialName: string;
      AllowNameEdit: Boolean; out TriggerName, SQLText: string): Boolean;
    function EditSQLObject(const DialogTitle, ObjectName, InitialSQL: string;
      AllowNameEdit: Boolean; out NewObjectName, SQLText: string): Boolean;
    function IsManagedMetadataCategory(const CategoryName: string): Boolean;
    function SQLForDropObject(const CategoryName, ObjectName: string): string;
    procedure CreateOrAlterSQLObject(const CategoryName, DefaultName, InitialSQL: string;
      AllowNameEdit: Boolean);
    function ConfirmDangerousDelete(const CaptionText, BodyText,
      ExpectedToken: string): Boolean;
    function TableHasIncomingForeignKeys(const TableName: string;
      Details: TStrings): Boolean;
    function BuildDeleteAllTablesOrder(AConn: TFDConnection; AOrder,
      ACycleTables: TStrings): Boolean;
    procedure DeleteAllRowsFromTable(const TableName: string);
    procedure DeleteAllRowsFromAllTables;
    procedure CompattaDatabaseConnesso;
    procedure OpenCurrentDataObject(const FilterSQL: string = '';
      const FilterValue: string = '');
    procedure CercaNelCampoSelezionato;
    procedure RimuoviFiltroCampo;
  public
    { Public declarations }
    procedure InizializzaAlbero; // Crea Home e Localhost
    procedure AggiornaAlbero;
    function MappaTipoFirebird(FieldType, SubType, Scale: Integer): string;
    procedure CaricaStrutturaTabella(const TableName: string; ALV: TListView; AFcampi: TStrings);
    procedure AggiornaDatabaseConnesso;
    function IsActiveDatabaseReadOnly: Boolean;
    function EnsureCanWriteActiveDatabase(const ActionName: string = 'modificare il database'): Boolean;
    function EnsureCanWriteConnection(AConn: TFDCustomConnection;
      const ActionName: string = 'modificare il database'): Boolean;
  end;

var
  FrmMain: TFrmMain;

implementation

uses
  FrmTableEditorUnit, SetupUnit, HelpUnit;

{$R *.dfm}

//---------------------------------------------------------
procedure TFrmMain.AggiornaDatabaseConnesso;
var
  CurrentDbPath: string;
  i: Integer;
  DBNode: TTreeNode;
begin
  if not FDConn.Connected then
  begin
    ShowMessage('Nessun database connesso da aggiornare.');
    Exit;
  end;

  CurrentDbPath := Trim(FDConn.Params.Database);
  if CurrentDbPath = '' then
  begin
    ShowMessage('Percorso del database connesso non disponibile.');
    Exit;
  end;

  DBNode := nil;
  for i := 0 to tvObjects.Items.Count - 1 do
  begin
    if (tvObjects.Items[i].Level = 2) and
       SameText(Trim(tvObjects.Items[i].Text), CurrentDbPath) then
    begin
      DBNode := tvObjects.Items[i];
      Break;
    end;
  end;

  if DBNode = nil then
  begin
    InizializzaAlbero;

    for i := 0 to tvObjects.Items.Count - 1 do
    begin
      if (tvObjects.Items[i].Level = 2) and
         SameText(Trim(tvObjects.Items[i].Text), CurrentDbPath) then
      begin
        DBNode := tvObjects.Items[i];
        Break;
      end;
    end;
  end;

  if DBNode = nil then
  begin
    ShowMessage('Database connesso non trovato nell''albero: ' + CurrentDbPath);
    Exit;
  end;

  tvObjects.Selected := DBNode;
  DBNode.MakeVisible;
  AggiornaAlbero;

  if StatusBar.Panels.Count > 0 then
    StatusBar.Panels[0].Text := 'Database aggiornato: ' + ExtractFileName(CurrentDbPath)
  else
    StatusBar.SimpleText := 'Database aggiornato: ' + ExtractFileName(CurrentDbPath);
end;

function TFrmMain.QuoteIdent(const AName: string): string;
begin
  Result := '"' + StringReplace(Trim(AName), '"', '""', [rfReplaceAll]) + '"';
end;

function TFrmMain.QuoteDDLString(const AValue: string): string;
begin
  Result := '''' + StringReplace(AValue, '''', '''''', [rfReplaceAll]) + '''';
end;

function TFrmMain.GeneraCreateDatabaseDDL: string;
var
  Q: TFDQuery;
  PageSize: Integer;
  CharsetName: string;
begin
  PageSize := 8192;
  CharsetName := 'UTF8';

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;

    try
      Q.SQL.Text := 'SELECT MON$PAGE_SIZE FROM MON$DATABASE';
      Q.Open;
      if not Q.IsEmpty then
        PageSize := Q.FieldByName('MON$PAGE_SIZE').AsInteger;
      Q.Close;
    except
      Q.Close;
    end;

    try
      Q.SQL.Text := 'SELECT TRIM(RDB$CHARACTER_SET_NAME) AS CHARSET_NAME FROM RDB$DATABASE';
      Q.Open;
      if (not Q.IsEmpty) and (Trim(Q.FieldByName('CHARSET_NAME').AsString) <> '') then
        CharsetName := Trim(Q.FieldByName('CHARSET_NAME').AsString);
      Q.Close;
    except
      Q.Close;
    end;
  finally
    Q.Free;
  end;

  Result :=
    '/*' + sLineBreak +
    '  Per ricreare il database da zero, esegui prima questo blocco in isql' + sLineBreak +
    '  oppure crea un database vuoto da FB Manager e poi applica il resto dello script.' + sLineBreak +
    '  La password non viene esportata per sicurezza: sostituisci <password>.' + sLineBreak +
    sLineBreak +
    'CREATE DATABASE ' + QuoteDDLString(FDConn.Params.Database) + sLineBreak +
    '  USER ' + QuoteDDLString(Trim(txtUser.Text)) + sLineBreak +
    '  PASSWORD ' + QuoteDDLString('<password>') + sLineBreak +
    '  PAGE_SIZE ' + IntToStr(PageSize) + sLineBreak +
    '  DEFAULT CHARACTER SET ' + CharsetName + ';' + sLineBreak +
    '*/';
end;

function TFrmMain.FieldTypeDDL(FieldType, SubType, Scale, FieldLength,
  CharacterLength, FieldPrecision: Integer; const CharsetName,
  CollationName: string): string;
var
  TypeName: string;
  LenValue: Integer;
begin
  TypeName := MappaTipoFirebird(FieldType, SubType, Scale);
  LenValue := CharacterLength;
  if LenValue <= 0 then
    LenValue := FieldLength;

  Result := TypeName;
  if (TypeName = 'VARCHAR') or (TypeName = 'CHAR') then
  begin
    Result := Result + '(' + IntToStr(LenValue) + ')';
    if Trim(CharsetName) <> '' then
      Result := Result + ' CHARACTER SET ' + Trim(CharsetName);
    if Trim(CollationName) <> '' then
      Result := Result + ' COLLATE ' + Trim(CollationName);
  end
  else if (TypeName = 'NUMERIC') or (TypeName = 'DECIMAL') then
    Result := Result + '(' + IntToStr(FieldPrecision) + ',' + IntToStr(Abs(Scale)) + ')'
  else if StartsText('BLOB', TypeName) then
  begin
    if SubType = 1 then
    begin
      Result := 'BLOB SUB_TYPE 1';
      if Trim(CharsetName) <> '' then
        Result := Result + ' CHARACTER SET ' + Trim(CharsetName);
    end
    else
      Result := 'BLOB SUB_TYPE 0';
  end;
end;

function TFrmMain.GeneraDDLDatabase(const TableFilter: string = ''): string;
var
  Q, Q2: TFDQuery;
  SL: TStringList;
  TableName, FieldName, LineValue, FieldsValue, FilterValue: string;
  FirstField, SupportsIdentity: Boolean;
begin
  if not FDConn.Connected then
    raise Exception.Create('Nessun database connesso.');

  FilterValue := UpperCase(Trim(TableFilter));
  SL := TStringList.Create;
  Q := TFDQuery.Create(nil);
  Q2 := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;
    Q2.Connection := FDConn;
    SupportsIdentity := not IsReadOnlyConnection(FDConn);

    if FilterValue = '' then
      SL.Add('/* DDL esportata da FB Manager */')
    else
      SL.Add('/* DDL tabella esportata da FB Manager */');
    SL.Add('/* Database: ' + FDConn.Params.Database + ' */');
    if FilterValue <> '' then
      SL.Add('/* Tabella: ' + FilterValue + ' */');
    SL.Add('/* Data: ' + DateTimeToStr(Now) + ' */');
    SL.Add('');

    if FilterValue = '' then
    begin
      SL.Add(GeneraCreateDatabaseDDL);
      SL.Add('');
    end;

    SL.Add('SET SQL DIALECT 3;');
    SL.Add('');

    if FilterValue = '' then
    begin
      Q.SQL.Text :=
        'SELECT TRIM(RDB$GENERATOR_NAME) AS GEN_NAME ' +
        'FROM RDB$GENERATORS ' +
        'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
        'ORDER BY RDB$GENERATOR_NAME';
      Q.Open;
      while not Q.Eof do
      begin
        SL.Add('CREATE SEQUENCE ' + QuoteIdent(Q.FieldByName('GEN_NAME').AsString) + ';');
        Q.Next;
      end;
      Q.Close;
      if SL[SL.Count - 1] <> '' then
        SL.Add('');
    end;

    Q.SQL.Text :=
      'SELECT TRIM(RDB$RELATION_NAME) AS TABLE_NAME ' +
      'FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND RDB$VIEW_BLR IS NULL ';
    if FilterValue <> '' then
      Q.SQL.Text := Q.SQL.Text + 'AND TRIM(RDB$RELATION_NAME) = :TAB ';
    Q.SQL.Text := Q.SQL.Text +
      'ORDER BY RDB$RELATION_NAME';
    if FilterValue <> '' then
      Q.ParamByName('TAB').AsString := FilterValue;
    Q.Open;
    while not Q.Eof do
    begin
      TableName := Q.FieldByName('TABLE_NAME').AsString;
      SL.Add('CREATE TABLE ' + QuoteIdent(TableName) + ' (');

      Q2.Close;
      Q2.SQL.Text :=
        'SELECT ' +
        '  TRIM(rf.RDB$FIELD_NAME) AS FIELD_NAME, ' +
        '  f.RDB$FIELD_TYPE AS FIELD_TYPE, ' +
        '  f.RDB$FIELD_SUB_TYPE AS FIELD_SUB_TYPE, ' +
        '  f.RDB$FIELD_SCALE AS FIELD_SCALE, ' +
        '  f.RDB$FIELD_LENGTH AS FIELD_LENGTH, ' +
        '  COALESCE(f.RDB$CHARACTER_LENGTH, 0) AS CHAR_LEN, ' +
        '  COALESCE(f.RDB$FIELD_PRECISION, 0) AS FIELD_PRECISION, ' +
        '  rf.RDB$NULL_FLAG AS NULL_FLAG, ' +
        '  rf.RDB$DEFAULT_SOURCE AS FIELD_DEFAULT, ' +
        '  f.RDB$COMPUTED_SOURCE AS COMPUTED_SOURCE, ';
      if SupportsIdentity then
        Q2.SQL.Text := Q2.SQL.Text + '  rf.RDB$IDENTITY_TYPE AS IDENTITY_TYPE, '
      else
        Q2.SQL.Text := Q2.SQL.Text + '  CAST(NULL AS INTEGER) AS IDENTITY_TYPE, ';
      Q2.SQL.Text := Q2.SQL.Text +
        '  TRIM(cs.RDB$CHARACTER_SET_NAME) AS CHARSET_NAME, ' +
        '  TRIM(co.RDB$COLLATION_NAME) AS COLLATION_NAME ' +
        'FROM RDB$RELATION_FIELDS rf ' +
        'JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME ' +
        'LEFT JOIN RDB$CHARACTER_SETS cs ON f.RDB$CHARACTER_SET_ID = cs.RDB$CHARACTER_SET_ID ' +
        'LEFT JOIN RDB$COLLATIONS co ON rf.RDB$COLLATION_ID = co.RDB$COLLATION_ID ' +
        ' AND co.RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID ' +
        'WHERE rf.RDB$RELATION_NAME = :TAB ' +
        'ORDER BY rf.RDB$FIELD_POSITION';
      Q2.ParamByName('TAB').AsString := TableName;
      Q2.Open;

      FirstField := True;
      while not Q2.Eof do
      begin
        FieldName := Q2.FieldByName('FIELD_NAME').AsString;
        if not FirstField then
          SL[SL.Count - 1] := SL[SL.Count - 1] + ',';
        FirstField := False;

        LineValue := '  ' + QuoteIdent(FieldName) + ' ';
        if not Q2.FieldByName('COMPUTED_SOURCE').IsNull then
          LineValue := LineValue + Trim(Q2.FieldByName('COMPUTED_SOURCE').AsString)
        else
        begin
          LineValue := LineValue + FieldTypeDDL(
            Q2.FieldByName('FIELD_TYPE').AsInteger,
            Q2.FieldByName('FIELD_SUB_TYPE').AsInteger,
            Q2.FieldByName('FIELD_SCALE').AsInteger,
            Q2.FieldByName('FIELD_LENGTH').AsInteger,
            Q2.FieldByName('CHAR_LEN').AsInteger,
            Q2.FieldByName('FIELD_PRECISION').AsInteger,
            Q2.FieldByName('CHARSET_NAME').AsString,
            Q2.FieldByName('COLLATION_NAME').AsString
          );

          if not Q2.FieldByName('IDENTITY_TYPE').IsNull then
          begin
            if Q2.FieldByName('IDENTITY_TYPE').AsInteger = 0 then
              LineValue := LineValue + ' GENERATED ALWAYS AS IDENTITY'
            else
              LineValue := LineValue + ' GENERATED BY DEFAULT AS IDENTITY';
          end
          else if not Q2.FieldByName('FIELD_DEFAULT').IsNull then
            LineValue := LineValue + ' ' + Trim(Q2.FieldByName('FIELD_DEFAULT').AsString);

          if (not Q2.FieldByName('NULL_FLAG').IsNull) and
             (Q2.FieldByName('NULL_FLAG').AsInteger = 1) then
            LineValue := LineValue + ' NOT NULL';
        end;

        SL.Add(LineValue);
        Q2.Next;
      end;
      SL.Add(');');
      SL.Add('');
      Q.Next;
    end;
    Q.Close;

    if (FilterValue <> '') and (SL[SL.Count - 1] = '') and
       (Pos('CREATE TABLE', SL.Text) = 0) then
      raise Exception.Create('Tabella non trovata: ' + FilterValue);

    SL.Add('/* Vincoli PRIMARY KEY e UNIQUE */');
    Q.SQL.Text :=
      'SELECT TRIM(rc.RDB$CONSTRAINT_NAME) AS CNAME, ' +
      '       TRIM(rc.RDB$RELATION_NAME) AS TNAME, ' +
      '       TRIM(rc.RDB$CONSTRAINT_TYPE) AS CTYPE, ' +
      '       LIST(TRIM(iseg.RDB$FIELD_NAME), '', '') AS FIELDS_LIST ' +
      'FROM RDB$RELATION_CONSTRAINTS rc ' +
      'JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME ' +
      'WHERE rc.RDB$CONSTRAINT_TYPE IN (''PRIMARY KEY'', ''UNIQUE'') ';
    if FilterValue <> '' then
      Q.SQL.Text := Q.SQL.Text + 'AND TRIM(rc.RDB$RELATION_NAME) = :TAB ';
    Q.SQL.Text := Q.SQL.Text +
      'GROUP BY rc.RDB$CONSTRAINT_NAME, rc.RDB$RELATION_NAME, rc.RDB$CONSTRAINT_TYPE ' +
      'ORDER BY rc.RDB$RELATION_NAME, rc.RDB$CONSTRAINT_TYPE';
    if FilterValue <> '' then
      Q.ParamByName('TAB').AsString := FilterValue;
    Q.Open;
    while not Q.Eof do
    begin
      FieldsValue := Q.FieldByName('FIELDS_LIST').AsString;
      SL.Add('ALTER TABLE ' + QuoteIdent(Q.FieldByName('TNAME').AsString) +
        ' ADD CONSTRAINT ' + QuoteIdent(Q.FieldByName('CNAME').AsString) + ' ' +
        Q.FieldByName('CTYPE').AsString + ' (' + FieldsValue + ');');
      Q.Next;
    end;
    Q.Close;
    SL.Add('');

    SL.Add('/* Vincoli FOREIGN KEY */');
    Q.SQL.Text :=
      'SELECT TRIM(rc.RDB$CONSTRAINT_NAME) AS CNAME, ' +
      '       TRIM(rc.RDB$RELATION_NAME) AS TNAME, ' +
      '       TRIM(rcp.RDB$RELATION_NAME) AS RTNAME, ' +
      '       LIST(TRIM(isc.RDB$FIELD_NAME), '', '') AS FIELDS_LIST, ' +
      '       LIST(TRIM(isp.RDB$FIELD_NAME), '', '') AS REF_FIELDS_LIST, ' +
      '       TRIM(ref.RDB$DELETE_RULE) AS DELETE_RULE, ' +
      '       TRIM(ref.RDB$UPDATE_RULE) AS UPDATE_RULE ' +
      'FROM RDB$RELATION_CONSTRAINTS rc ' +
      'JOIN RDB$REF_CONSTRAINTS ref ON rc.RDB$CONSTRAINT_NAME = ref.RDB$CONSTRAINT_NAME ' +
      'JOIN RDB$RELATION_CONSTRAINTS rcp ON ref.RDB$CONST_NAME_UQ = rcp.RDB$CONSTRAINT_NAME ' +
      'JOIN RDB$INDEX_SEGMENTS isc ON rc.RDB$INDEX_NAME = isc.RDB$INDEX_NAME ' +
      'JOIN RDB$INDEX_SEGMENTS isp ON rcp.RDB$INDEX_NAME = isp.RDB$INDEX_NAME ' +
      'WHERE rc.RDB$CONSTRAINT_TYPE = ''FOREIGN KEY'' ';
    if FilterValue <> '' then
      Q.SQL.Text := Q.SQL.Text + 'AND TRIM(rc.RDB$RELATION_NAME) = :TAB ';
    Q.SQL.Text := Q.SQL.Text +
      'GROUP BY rc.RDB$CONSTRAINT_NAME, rc.RDB$RELATION_NAME, rcp.RDB$RELATION_NAME, ref.RDB$DELETE_RULE, ref.RDB$UPDATE_RULE ' +
      'ORDER BY rc.RDB$RELATION_NAME';
    if FilterValue <> '' then
      Q.ParamByName('TAB').AsString := FilterValue;
    Q.Open;
    while not Q.Eof do
    begin
      LineValue := 'ALTER TABLE ' + QuoteIdent(Q.FieldByName('TNAME').AsString) +
        ' ADD CONSTRAINT ' + QuoteIdent(Q.FieldByName('CNAME').AsString) +
        ' FOREIGN KEY (' + Q.FieldByName('FIELDS_LIST').AsString + ')' +
        ' REFERENCES ' + QuoteIdent(Q.FieldByName('RTNAME').AsString) +
        ' (' + Q.FieldByName('REF_FIELDS_LIST').AsString + ')';

      if SameText(Q.FieldByName('DELETE_RULE').AsString, 'CASCADE') then
        LineValue := LineValue + ' ON DELETE CASCADE'
      else if SameText(Q.FieldByName('DELETE_RULE').AsString, 'SET NULL') then
        LineValue := LineValue + ' ON DELETE SET NULL'
      else if SameText(Q.FieldByName('DELETE_RULE').AsString, 'SET DEFAULT') then
        LineValue := LineValue + ' ON DELETE SET DEFAULT';

      if SameText(Q.FieldByName('UPDATE_RULE').AsString, 'CASCADE') then
        LineValue := LineValue + ' ON UPDATE CASCADE'
      else if SameText(Q.FieldByName('UPDATE_RULE').AsString, 'SET NULL') then
        LineValue := LineValue + ' ON UPDATE SET NULL'
      else if SameText(Q.FieldByName('UPDATE_RULE').AsString, 'SET DEFAULT') then
        LineValue := LineValue + ' ON UPDATE SET DEFAULT';

      SL.Add(LineValue + ';');
      Q.Next;
    end;
    Q.Close;
    SL.Add('');

    SL.Add('/* Indici non legati a vincoli */');
    Q.SQL.Text :=
      'SELECT TRIM(i.RDB$INDEX_NAME) AS INAME, TRIM(i.RDB$RELATION_NAME) AS TNAME, ' +
      '       i.RDB$UNIQUE_FLAG AS UNIQUE_FLAG, LIST(TRIM(s.RDB$FIELD_NAME), '', '') AS FIELDS_LIST ' +
      'FROM RDB$INDICES i ' +
      'JOIN RDB$INDEX_SEGMENTS s ON i.RDB$INDEX_NAME = s.RDB$INDEX_NAME ' +
      'LEFT JOIN RDB$RELATION_CONSTRAINTS rc ON i.RDB$INDEX_NAME = rc.RDB$INDEX_NAME ' +
      'WHERE COALESCE(i.RDB$SYSTEM_FLAG, 0) = 0 AND rc.RDB$CONSTRAINT_NAME IS NULL ';
    if FilterValue <> '' then
      Q.SQL.Text := Q.SQL.Text + 'AND TRIM(i.RDB$RELATION_NAME) = :TAB ';
    Q.SQL.Text := Q.SQL.Text +
      'GROUP BY i.RDB$INDEX_NAME, i.RDB$RELATION_NAME, i.RDB$UNIQUE_FLAG ' +
      'ORDER BY i.RDB$RELATION_NAME, i.RDB$INDEX_NAME';
    if FilterValue <> '' then
      Q.ParamByName('TAB').AsString := FilterValue;
    Q.Open;
    while not Q.Eof do
    begin
      LineValue := 'CREATE ';
      if (not Q.FieldByName('UNIQUE_FLAG').IsNull) and (Q.FieldByName('UNIQUE_FLAG').AsInteger = 1) then
        LineValue := LineValue + 'UNIQUE ';
      SL.Add(LineValue + 'INDEX ' + QuoteIdent(Q.FieldByName('INAME').AsString) +
        ' ON ' + QuoteIdent(Q.FieldByName('TNAME').AsString) +
        ' (' + Q.FieldByName('FIELDS_LIST').AsString + ');');
      Q.Next;
    end;
    Q.Close;
    SL.Add('');

    if FilterValue <> '' then
    begin
      Result := SL.Text;
      Exit;
    end;

    SL.Add('/* Viste */');
    Q.SQL.Text :=
      'SELECT TRIM(RDB$RELATION_NAME) AS VIEW_NAME, RDB$VIEW_SOURCE AS VIEW_SOURCE ' +
      'FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 AND RDB$VIEW_BLR IS NOT NULL ' +
      'ORDER BY RDB$RELATION_NAME';
    Q.Open;
    while not Q.Eof do
    begin
      if not Q.FieldByName('VIEW_SOURCE').IsNull then
        SL.Add('CREATE VIEW ' + QuoteIdent(Q.FieldByName('VIEW_NAME').AsString) +
          ' AS' + sLineBreak + Trim(Q.FieldByName('VIEW_SOURCE').AsString) + ';' + sLineBreak);
      Q.Next;
    end;
    Q.Close;

    SL.Add('/* Procedure */');
    Q.SQL.Text :=
      'SELECT TRIM(RDB$PROCEDURE_NAME) AS PNAME, RDB$PROCEDURE_SOURCE AS PSOURCE ' +
      'FROM RDB$PROCEDURES ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'ORDER BY RDB$PROCEDURE_NAME';
    Q.Open;
    while not Q.Eof do
    begin
      if not Q.FieldByName('PSOURCE').IsNull then
      begin
        SL.Add('SET TERM ^ ;');
        SL.Add(Trim(Q.FieldByName('PSOURCE').AsString) + '^');
        SL.Add('SET TERM ; ^');
        SL.Add('');
      end;
      Q.Next;
    end;
    Q.Close;

    SL.Add('/* Trigger */');
    Q.SQL.Text :=
      'SELECT TRIM(RDB$TRIGGER_NAME) AS TNAME, RDB$TRIGGER_SOURCE AS TSOURCE ' +
      'FROM RDB$TRIGGERS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'ORDER BY RDB$TRIGGER_NAME';
    Q.Open;
    while not Q.Eof do
    begin
      if not Q.FieldByName('TSOURCE').IsNull then
      begin
        SL.Add('SET TERM ^ ;');
        SL.Add(Trim(Q.FieldByName('TSOURCE').AsString) + '^');
        SL.Add('SET TERM ; ^');
        SL.Add('');
      end;
      Q.Next;
    end;

    Result := SL.Text;
  finally
    Q2.Free;
    Q.Free;
    SL.Free;
  end;
end;

function TFrmMain.SplitDDLScript(const ScriptText: string): TArray<string>;
var
  Statements: TList<string>;
  Lines: TStringList;
  Current, Line, TrimmedLine, Terminator: string;
  i, p: Integer;
  InQuote: Boolean;

  function StartsTerminator(const S: string; Index: Integer): Boolean;
  begin
    Result := Copy(S, Index, Length(Terminator)) = Terminator;
  end;

begin
  Statements := TList<string>.Create;
  Lines := TStringList.Create;
  try
    Lines.Text := ScriptText;
    Current := '';
    Terminator := ';';
    InQuote := False;

    for Line in Lines do
    begin
      TrimmedLine := Trim(Line);
      if (TrimmedLine = '') or StartsText('--', TrimmedLine) or
         (StartsText('/*', TrimmedLine) and EndsText('*/', TrimmedLine)) then
        Continue;

      if StartsText('SET TERM ', TrimmedLine) then
      begin
        TrimmedLine := Trim(Copy(TrimmedLine, Length('SET TERM ') + 1, MaxInt));
        p := Pos(' ', TrimmedLine);
        if p > 0 then
          Terminator := Copy(TrimmedLine, 1, p - 1);
        Continue;
      end;

      i := 1;
      while i <= Length(Line) do
      begin
        if Line[i] = '''' then
          InQuote := not InQuote;

        if (not InQuote) and StartsTerminator(Line, i) then
        begin
          if Trim(Current) <> '' then
            Statements.Add(Trim(Current));
          Current := '';
          Inc(i, Length(Terminator));
          Continue;
        end;

        Current := Current + Line[i];
        Inc(i);
      end;
      Current := Current + sLineBreak;
    end;

    if Trim(Current) <> '' then
      Statements.Add(Trim(Current));

    Result := Statements.ToArray;
  finally
    Lines.Free;
    Statements.Free;
  end;
end;

procedure TFrmMain.EseguiDDLScript(const ScriptText: string);
var
  Conn: TFDConnection;
begin
  Conn := SelectedDatabaseConnection;
  if Conn = nil then
    Conn := FDConn;
  EseguiDDLScriptSuConnessione(Conn, ScriptText, True);
  AggiornaDatabaseConnesso;
end;

procedure TFrmMain.EseguiDDLScriptSuConnessione(AConn: TFDConnection;
  const ScriptText: string; ShowResult: Boolean = True);
var
  Statements: TArray<string>;
  Stmt: string;
  CountOK: Integer;
begin
  if (AConn = nil) or (not AConn.Connected) then
    raise Exception.Create('Nessun database connesso.');

  if not EnsureCanWriteConnection(AConn, 'eseguire comandi DDL') then
    raise Exception.Create('Operazione annullata: database in sola lettura.');

  Statements := SplitDDLScript(ScriptText);
  CountOK := 0;

  if not AConn.InTransaction then
    AConn.StartTransaction;
  try
    for Stmt in Statements do
    begin
      if Trim(Stmt) = '' then
        Continue;
      if StartsText('SET SQL DIALECT', Trim(Stmt)) then
        Continue;
      AConn.ExecSQL(Stmt);
      Inc(CountOK);
    end;

    AConn.Commit;
    if ShowResult then
      ShowMessage(IntToStr(CountOK) + ' comando/i DDL eseguiti correttamente.');
  except
    on E: Exception do
    begin
      if AConn.InTransaction then
        AConn.Rollback;
      raise Exception.Create('Rollback eseguito. Errore durante DDL:' + sLineBreak +
        E.Message + sLineBreak + sLineBreak + 'Comando:' + sLineBreak + Stmt);
    end;
  end;
end;

procedure TFrmMain.SalvaTestoComePDF(const FileName, Text: string);
var
  Lines: TStringList;
  Pages: TObjectList<TStringList>;
  Page: TStringList;
  Pdf: AnsiString;
  ContentText: AnsiString;
  Offsets: TList<Integer>;
  FS: TFileStream;
  PageObj, ContentObj: TList<Integer>;
  i, j, ObjNo, ObjCount, PagesObjNo, FontObjNo, CatalogObjNo: Integer;
  Kids: AnsiString;

  function EscPdf(const S: string): AnsiString;
  var
    C: Char;
    R: string;
  begin
    R := '';
    for C in S do
    begin
      if CharInSet(C, ['\', '(', ')']) then
        R := R + '\' + C
      else if Ord(C) < 128 then
        R := R + C
      else
        R := R + '?';
    end;
    Result := AnsiString(R);
  end;

  procedure AddObj(const Body: AnsiString);
  begin
    Offsets.Add(Length(Pdf));
    Pdf := Pdf + AnsiString(IntToStr(Offsets.Count)) + ' 0 obj' + #10 +
           Body + #10 + 'endobj' + #10;
  end;

  function MakeContent(AList: TStringList): AnsiString;
  var
    k, Y: Integer;
  begin
    Result := 'BT /F1 9 Tf 36 806 Td 11 TL' + #10;
    Y := 0;
    for k := 0 to AList.Count - 1 do
    begin
      if k > 0 then
        Result := Result + 'T* ';
      Result := Result + '(' + EscPdf(Copy(AList[k], 1, 110)) + ') Tj' + #10;
      Inc(Y);
      if Y >= 68 then Break;
    end;
    Result := Result + 'ET';
  end;

begin
  Lines := TStringList.Create;
  Pages := TObjectList<TStringList>.Create(True);
  Offsets := TList<Integer>.Create;
  PageObj := TList<Integer>.Create;
  ContentObj := TList<Integer>.Create;
  try
    Lines.Text := Text;
    Page := nil;
    for i := 0 to Lines.Count - 1 do
    begin
      if (Page = nil) or (Page.Count >= 68) then
      begin
        Page := TStringList.Create;
        Pages.Add(Page);
      end;
      Page.Add(Lines[i]);
    end;
    if Pages.Count = 0 then
      Pages.Add(TStringList.Create);

    Pdf := '%PDF-1.4' + #10;
    Offsets.Add(0); // oggetto zero virtuale

    CatalogObjNo := 1;
    PagesObjNo := 2;
    FontObjNo := 3;
    ObjNo := 4;
    for i := 0 to Pages.Count - 1 do
    begin
      PageObj.Add(ObjNo);
      Inc(ObjNo);
      ContentObj.Add(ObjNo);
      Inc(ObjNo);
    end;

    AddObj('<< /Type /Catalog /Pages 2 0 R >>');

    Kids := '';
    for i := 0 to PageObj.Count - 1 do
      Kids := Kids + AnsiString(IntToStr(PageObj[i])) + ' 0 R ';
    AddObj('<< /Type /Pages /Kids [' + Kids + '] /Count ' +
      AnsiString(IntToStr(Pages.Count)) + ' >>');

    AddObj('<< /Type /Font /Subtype /Type1 /BaseFont /Courier >>');

    for i := 0 to Pages.Count - 1 do
    begin
      AddObj('<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] ' +
        '/Resources << /Font << /F1 3 0 R >> >> /Contents ' +
        AnsiString(IntToStr(ContentObj[i])) + ' 0 R >>');
      ContentText := MakeContent(Pages[i]);
      AddObj('<< /Length ' + AnsiString(IntToStr(Length(ContentText))) +
        ' >>' + #10 + 'stream' + #10 + ContentText + #10 + 'endstream');
    end;

    ObjCount := Offsets.Count - 1;
    j := Length(Pdf);
    Pdf := Pdf + 'xref' + #10 + '0 ' + AnsiString(IntToStr(ObjCount + 1)) + #10 +
           '0000000000 65535 f ' + #10;
    for i := 1 to ObjCount do
      Pdf := Pdf + AnsiString(Format('%.10d 00000 n ', [Offsets[i]])) + #10;
    Pdf := Pdf + 'trailer << /Size ' + AnsiString(IntToStr(ObjCount + 1)) +
      ' /Root 1 0 R >>' + #10 + 'startxref' + #10 +
      AnsiString(IntToStr(j)) + #10 + '%%EOF';

    FS := TFileStream.Create(FileName, fmCreate);
    try
      FS.WriteBuffer(Pdf[1], Length(Pdf));
    finally
      FS.Free;
    end;
  finally
    ContentObj.Free;
    PageObj.Free;
    Offsets.Free;
    Pages.Free;
    Lines.Free;
  end;
end;

function TFrmMain.SalvaDDLConPreview(const PreviewTitle, DefaultFileName,
  DDLText: string): Boolean;
var
  PreviewForm: TForm;
  Memo: TMemo;
  Panel: TPanel;
  BtnSave, BtnClose: TButton;
  Dlg: TSaveDialog;
  Ext: string;
begin
  Result := False;

  PreviewForm := TForm.Create(Self);
  try
    PreviewForm.Caption := PreviewTitle;
    PreviewForm.Position := poOwnerFormCenter;
    PreviewForm.Width := 900;
    PreviewForm.Height := 650;

    Panel := TPanel.Create(PreviewForm);
    Panel.Parent := PreviewForm;
    Panel.Align := alBottom;
    Panel.Height := 48;
    Panel.BevelOuter := bvNone;

    BtnClose := TButton.Create(PreviewForm);
    BtnClose.Parent := Panel;
    BtnClose.Caption := 'Chiudi';
    BtnClose.ModalResult := mrCancel;
    BtnClose.Width := 90;
    BtnClose.Height := 28;
    BtnClose.Left := PreviewForm.ClientWidth - BtnClose.Width - 24;
    BtnClose.Top := 10;
    BtnClose.Anchors := [akRight, akTop];

    BtnSave := TButton.Create(PreviewForm);
    BtnSave.Parent := Panel;
    BtnSave.Caption := 'Salva...';
    BtnSave.ModalResult := mrOk;
    BtnSave.Width := 90;
    BtnSave.Height := 28;
    BtnSave.Left := BtnClose.Left - BtnSave.Width - 8;
    BtnSave.Top := 10;
    BtnSave.Anchors := [akRight, akTop];

    Memo := TMemo.Create(PreviewForm);
    Memo.Parent := PreviewForm;
    Memo.Align := alClient;
    Memo.ScrollBars := ssBoth;
    Memo.WordWrap := False;
    Memo.ReadOnly := True;
    Memo.Font.Name := 'Consolas';
    Memo.Font.Size := 10;
    Memo.Lines.Text := DDLText;

    if PreviewForm.ShowModal <> mrOk then
      Exit;

    Dlg := TSaveDialog.Create(Self);
    try
      Dlg.Title := 'Salva ' + PreviewTitle;
      Dlg.Filter := 'Script SQL (*.sql)|*.sql|File testo (*.txt)|*.txt|PDF (*.pdf)|*.pdf';
      Dlg.DefaultExt := 'sql';
      Dlg.FileName := DefaultFileName;
      if not Dlg.Execute then
        Exit;

      Ext := LowerCase(ExtractFileExt(Dlg.FileName));
      if Ext = '.pdf' then
        SalvaTestoComePDF(Dlg.FileName, DDLText)
      else
        TFile.WriteAllText(Dlg.FileName, DDLText, TEncoding.UTF8);

      ShowMessage('DDL salvata correttamente:' + sLineBreak + Dlg.FileName);
      Result := True;
    finally
      Dlg.Free;
    end;
  finally
    PreviewForm.Free;
  end;
end;

function TFrmMain.EnsureSelectedConnectedDatabase: Boolean;
var
  DBPath: string;
begin
  Result := False;

  DBPath := SelectedDatabasePath;
  if DBPath = '' then
  begin
    ShowMessage('Seleziona il database connesso o una sua cartella oggetti.');
    Exit;
  end;

  if ConnectionForDatabasePath(DBPath) = nil then
  begin
    ShowMessage('Il database selezionato non è connesso.');
    Exit;
  end;

  if not ActivateDatabaseConnection(DBPath) then
  begin
    ShowMessage('Impossibile attivare la connessione del database selezionato.');
    Exit;
  end;

  Result := True;
end;

function TFrmMain.ValidObjectName(const AName: string; out AError: string): Boolean;
var
  S: string;
  i: Integer;
begin
  S := Trim(AName);
  Result := False;
  AError := '';

  if S = '' then
    AError := 'Inserisci un nome.'
  else if Length(S) > 31 then
    AError := 'Il nome non puo'' superare 31 caratteri.'
  else if not CharInSet(S[1], ['A'..'Z', 'a'..'z', '_']) then
    AError := 'Il nome deve iniziare con una lettera o con "_".'
  else
  begin
    for i := 1 to Length(S) do
      if not CharInSet(S[i], ['A'..'Z', 'a'..'z', '0'..'9', '_', '$']) then
      begin
        AError := 'Usa solo lettere, numeri, "_", "$".';
        Exit;
      end;
    Result := True;
  end;
end;

function TFrmMain.MetadataObjectExists(const CategoryName, ObjectName: string): Boolean;
var
  Q: TFDQuery;
  Obj: string;
begin
  Result := False;
  Obj := UpperCase(Trim(ObjectName));
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;

    if SameText(CategoryName, 'Generators') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$GENERATORS WHERE RDB$GENERATOR_NAME = :OBJ'
    else if SameText(CategoryName, 'Views') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$RELATIONS WHERE RDB$RELATION_NAME = :OBJ AND RDB$VIEW_BLR IS NOT NULL'
    else if SameText(CategoryName, 'Procedures') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$PROCEDURES WHERE RDB$PROCEDURE_NAME = :OBJ'
    else if SameText(CategoryName, 'Triggers') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$TRIGGERS WHERE RDB$TRIGGER_NAME = :OBJ'
    else if SameText(CategoryName, 'Domains') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$FIELDS WHERE RDB$FIELD_NAME = :OBJ AND COALESCE(RDB$SYSTEM_FLAG, 0) = 0'
    else if SameText(CategoryName, 'Indexes') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$INDICES WHERE RDB$INDEX_NAME = :OBJ'
    else if SameText(CategoryName, 'Exceptions') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$EXCEPTIONS WHERE RDB$EXCEPTION_NAME = :OBJ'
    else if SameText(CategoryName, 'Roles') then
      Q.SQL.Text := 'SELECT 1 FROM RDB$ROLES WHERE RDB$ROLE_NAME = :OBJ'
    else
      Exit;

    Q.ParamByName('OBJ').AsString := Obj;
    Q.Open;
    Result := not Q.IsEmpty;
  finally
    Q.Free;
  end;
end;

function TFrmMain.GeneratorCurrentValue(const GeneratorName: string): Int64;
var
  Q: TFDQuery;
begin
  Result := 0;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;
    Q.SQL.Text := 'SELECT GEN_ID(' + QuoteIdent(UpperCase(Trim(GeneratorName))) +
      ', 0) AS CUR_VALUE FROM RDB$DATABASE';
    Q.Open;
    if not Q.IsEmpty then
      Result := Q.FieldByName('CUR_VALUE').AsLargeInt;
  finally
    Q.Free;
  end;
end;

procedure TFrmMain.LoadGeneratorDefinition(const GeneratorName: string; out InitialValue,
  CurrentValue, IncrementValue: Int64);
var
  Q: TFDQuery;
begin
  CurrentValue := GeneratorCurrentValue(GeneratorName);
  InitialValue := CurrentValue;
  IncrementValue := 1;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;
    try
      Q.SQL.Text :=
        'SELECT COALESCE(RDB$INITIAL_VALUE, 0) AS INITIAL_VALUE, ' +
        'COALESCE(RDB$GENERATOR_INCREMENT, 1) AS INCREMENT_VALUE ' +
        'FROM RDB$GENERATORS WHERE RDB$GENERATOR_NAME = :OBJ';
      Q.ParamByName('OBJ').AsString := UpperCase(Trim(GeneratorName));
      Q.Open;
      if not Q.IsEmpty then
      begin
        InitialValue := Q.FieldByName('INITIAL_VALUE').AsLargeInt;
        IncrementValue := Q.FieldByName('INCREMENT_VALUE').AsLargeInt;
      end;
    except
      // Versioni Firebird piu' vecchie non espongono initial/increment nelle metadata.
    end;
  finally
    Q.Free;
  end;
end;

function TFrmMain.EditGeneratorDefinition(const DialogTitle, InitialName: string;
  AllowNameEdit: Boolean; var GeneratorName: string; var InitialValue,
  CurrentValue, IncrementValue: Int64): Boolean;
var
  Frm: TForm;
  LblName, LblInitialValue, LblCurrentValue, LblIncrement: TLabel;
  EdtName, EdtInitialValue, EdtCurrentValue, EdtIncrement: TEdit;
  BtnOk, BtnCancel: TButton;
  Err: string;
begin
  Result := False;

  Frm := TForm.Create(Self);
  try
    Frm.Caption := DialogTitle;
    Frm.Position := poOwnerFormCenter;
    Frm.BorderStyle := bsDialog;
    Frm.ClientWidth := 460;
    Frm.ClientHeight := 220;

    LblName := TLabel.Create(Frm);
    LblName.Parent := Frm;
    LblName.Left := 16;
    LblName.Top := 18;
    LblName.Caption := 'Nome generatore';

    EdtName := TEdit.Create(Frm);
    EdtName.Parent := Frm;
    EdtName.Left := 130;
    EdtName.Top := 14;
    EdtName.Width := 300;
    EdtName.Text := InitialName;
    EdtName.Enabled := AllowNameEdit;
    EdtName.CharCase := ecUpperCase;

    LblInitialValue := TLabel.Create(Frm);
    LblInitialValue.Parent := Frm;
    LblInitialValue.Left := 16;
    LblInitialValue.Top := 54;
    LblInitialValue.Caption := 'Valore iniziale';

    EdtInitialValue := TEdit.Create(Frm);
    EdtInitialValue.Parent := Frm;
    EdtInitialValue.Left := 130;
    EdtInitialValue.Top := 50;
    EdtInitialValue.Width := 120;
    EdtInitialValue.Text := IntToStr(InitialValue);

    LblCurrentValue := TLabel.Create(Frm);
    LblCurrentValue.Parent := Frm;
    LblCurrentValue.Left := 16;
    LblCurrentValue.Top := 90;
    LblCurrentValue.Caption := 'Value corrente';

    EdtCurrentValue := TEdit.Create(Frm);
    EdtCurrentValue.Parent := Frm;
    EdtCurrentValue.Left := 130;
    EdtCurrentValue.Top := 86;
    EdtCurrentValue.Width := 120;
    EdtCurrentValue.Text := IntToStr(CurrentValue);

    LblIncrement := TLabel.Create(Frm);
    LblIncrement.Parent := Frm;
    LblIncrement.Left := 16;
    LblIncrement.Top := 126;
    LblIncrement.Caption := 'Incremento';

    EdtIncrement := TEdit.Create(Frm);
    EdtIncrement.Parent := Frm;
    EdtIncrement.Left := 130;
    EdtIncrement.Top := 122;
    EdtIncrement.Width := 120;
    EdtIncrement.Text := IntToStr(IncrementValue);

    BtnOk := TButton.Create(Frm);
    BtnOk.Parent := Frm;
    BtnOk.Caption := 'Esegui';
    BtnOk.ModalResult := mrOk;
    BtnOk.Left := 254;
    BtnOk.Top := 174;
    BtnOk.Width := 84;

    BtnCancel := TButton.Create(Frm);
    BtnCancel.Parent := Frm;
    BtnCancel.Caption := 'Annulla';
    BtnCancel.ModalResult := mrCancel;
    BtnCancel.Left := 346;
    BtnCancel.Top := 174;
    BtnCancel.Width := 84;

    repeat
      if Frm.ShowModal <> mrOk then
        Exit;

      GeneratorName := UpperCase(Trim(EdtName.Text));
      if not ValidObjectName(GeneratorName, Err) then
      begin
        ShowMessage(Err);
        Continue;
      end;

      if not TryStrToInt64(Trim(EdtInitialValue.Text), InitialValue) then
      begin
        ShowMessage('Inserisci un valore iniziale numerico valido.');
        Continue;
      end;

      if not TryStrToInt64(Trim(EdtCurrentValue.Text), CurrentValue) then
      begin
        ShowMessage('Inserisci un value corrente numerico valido.');
        Continue;
      end;

      if not TryStrToInt64(Trim(EdtIncrement.Text), IncrementValue) then
      begin
        ShowMessage('Inserisci un incremento numerico valido.');
        Continue;
      end;

      if IncrementValue = 0 then
      begin
        ShowMessage('L''incremento non puo'' essere zero.');
        Continue;
      end;

      Result := True;
    until Result;
  finally
    Frm.Free;
  end;
end;

function TFrmMain.EditGeneratorValue(const GeneratorName: string;
  var InitialValue, CurrentValue, IncrementValue: Int64): Boolean;
var
  NameValue: string;
begin
  NameValue := GeneratorName;
  Result := EditGeneratorDefinition('Modifica generatore', GeneratorName, False,
    NameValue, InitialValue, CurrentValue, IncrementValue);
end;

function TFrmMain.BuildGeneratorDDL(const GeneratorName: string; InitialValue,
  CurrentValue, IncrementValue: Int64; IsCreate: Boolean): string;
begin
  if IsCreate then
    Result := 'CREATE SEQUENCE ' + QuoteIdent(GeneratorName) +
      ' START WITH ' + IntToStr(InitialValue) +
      ' INCREMENT BY ' + IntToStr(IncrementValue) + ';'
  else
    Result := 'ALTER SEQUENCE ' + QuoteIdent(GeneratorName) +
      ' RESTART WITH ' + IntToStr(InitialValue) +
      ' INCREMENT BY ' + IntToStr(IncrementValue) + ';';

  if CurrentValue <> InitialValue then
    Result := Result + sLineBreak + 'SET GENERATOR ' + QuoteIdent(GeneratorName) +
      ' TO ' + IntToStr(CurrentValue) + ';';
end;

procedure TFrmMain.LoadTableNames(AList: TStrings);
var
  Q: TFDQuery;
begin
  AList.Clear;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;
    Q.SQL.Text :=
      'SELECT TRIM(RDB$RELATION_NAME) AS TABLE_NAME FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 AND RDB$VIEW_BLR IS NULL ' +
      'ORDER BY RDB$RELATION_NAME';
    Q.Open;
    while not Q.Eof do
    begin
      AList.Add(Q.FieldByName('TABLE_NAME').AsString);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

function TFrmMain.ConfirmDangerousDelete(const CaptionText, BodyText,
  ExpectedToken: string): Boolean;
var
  Token, ExpectedUpper: string;
begin
  Result := False;

  if MessageDlg(BodyText, mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  Token := '';
  ExpectedUpper := UpperCase(Trim(ExpectedToken));
  if not InputQuery(CaptionText,
    BodyText + sLineBreak + sLineBreak +
    'Per confermare digita esattamente:' + sLineBreak + ExpectedUpper,
    Token) then
    Exit;

  Result := SameText(Trim(Token), ExpectedUpper);
  if not Result then
    MessageDlg('Conferma non valida. Operazione annullata.', mtWarning, [mbOK], 0);
end;

function TFrmMain.TableHasIncomingForeignKeys(const TableName: string;
  Details: TStrings): Boolean;
var
  Q: TFDQuery;
  TableNameUP: string;
begin
  Result := False;
  TableNameUP := UpperCase(Trim(TableName));
  if Details <> nil then
    Details.Clear;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;
    Q.SQL.Text :=
      'SELECT TRIM(child.RDB$RELATION_NAME) AS CHILD_TABLE, ' +
      '       TRIM(child.RDB$CONSTRAINT_NAME) AS FK_NAME ' +
      'FROM RDB$RELATION_CONSTRAINTS parent ' +
      'JOIN RDB$REF_CONSTRAINTS ref ON ref.RDB$CONST_NAME_UQ = parent.RDB$CONSTRAINT_NAME ' +
      'JOIN RDB$RELATION_CONSTRAINTS child ON child.RDB$CONSTRAINT_NAME = ref.RDB$CONSTRAINT_NAME ' +
      'WHERE parent.RDB$CONSTRAINT_TYPE IN (''PRIMARY KEY'', ''UNIQUE'') ' +
      '  AND parent.RDB$RELATION_NAME = :TAB ' +
      '  AND child.RDB$CONSTRAINT_TYPE = ''FOREIGN KEY'' ' +
      'ORDER BY child.RDB$RELATION_NAME, child.RDB$CONSTRAINT_NAME';
    Q.ParamByName('TAB').AsString := TableNameUP;
    Q.Open;
    while not Q.Eof do
    begin
      Result := True;
      if Details <> nil then
        Details.Add(Q.FieldByName('CHILD_TABLE').AsString + ' [' +
          Q.FieldByName('FK_NAME').AsString + ']');
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

function TFrmMain.BuildDeleteAllTablesOrder(AConn: TFDConnection; AOrder,
  ACycleTables: TStrings): Boolean;
var
  AllTables: TStringList;
  Remaining: TStringList;
  Parents: TStringList;
  Q: TFDQuery;
  i, j: Integer;
  TableName, ParentName: string;
  HasDependency: Boolean;
begin
  Result := False;
  if (AConn = nil) or (AOrder = nil) or (ACycleTables = nil) then
    Exit;

  AOrder.Clear;
  ACycleTables.Clear;

  AllTables := TStringList.Create;
  Remaining := TStringList.Create;
  Parents := TStringList.Create;
  Q := TFDQuery.Create(nil);
  try
    LoadTableNames(AllTables);
    Remaining.Assign(AllTables);

    Q.Connection := AConn;
    Q.SQL.Text :=
      'SELECT DISTINCT TRIM(parent.RDB$RELATION_NAME) AS PARENT_TABLE ' +
      'FROM RDB$RELATION_CONSTRAINTS child ' +
      'JOIN RDB$REF_CONSTRAINTS ref ON ref.RDB$CONSTRAINT_NAME = child.RDB$CONSTRAINT_NAME ' +
      'JOIN RDB$RELATION_CONSTRAINTS parent ON parent.RDB$CONSTRAINT_NAME = ref.RDB$CONST_NAME_UQ ' +
      'WHERE child.RDB$CONSTRAINT_TYPE = ''FOREIGN KEY'' ' +
      '  AND child.RDB$RELATION_NAME = :TAB';

    while Remaining.Count > 0 do
    begin
      HasDependency := False;
      for i := Remaining.Count - 1 downto 0 do
      begin
        TableName := Remaining[i];
        Parents.Clear;
        Q.Close;
        Q.ParamByName('TAB').AsString := UpperCase(Trim(TableName));
        Q.Open;
        while not Q.Eof do
        begin
          ParentName := Q.FieldByName('PARENT_TABLE').AsString;
          if (ParentName <> '') and (Remaining.IndexOf(ParentName) >= 0) then
            Parents.Add(ParentName);
          Q.Next;
        end;

        if Parents.Count = 0 then
        begin
          AOrder.Add(TableName);
          Remaining.Delete(i);
          HasDependency := True;
        end;
      end;

      if not HasDependency then
      begin
        for j := 0 to Remaining.Count - 1 do
          ACycleTables.Add(Remaining[j]);
        Exit(False);
      end;
    end;

    Result := True;
  finally
    Q.Free;
    Parents.Free;
    Remaining.Free;
    AllTables.Free;
  end;
end;

procedure TFrmMain.DeleteAllRowsFromTable(const TableName: string);
var
  IncomingFKs: TStringList;
  TableNameUP: string;
begin
  TableNameUP := UpperCase(Trim(TableName));
  if TableNameUP = '' then
  begin
    ShowMessage('Seleziona una tabella dall''albero prima di usare questa funzione.');
    Exit;
  end;

  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EnsureCanWriteActiveDatabase('cancellare dati') then
    Exit;

  IncomingFKs := TStringList.Create;
  try
    if TableHasIncomingForeignKeys(TableNameUP, IncomingFKs) then
    begin
      MessageDlg('Operazione annullata: altre tabelle puntano a ' + TableNameUP + '.' +
        sLineBreak + sLineBreak +
        'Per evitare violazioni di vincoli esterni, i dati non vengono cancellati.' +
        sLineBreak + sLineBreak +
        'Tabelle/vincoli trovati:' + sLineBreak + IncomingFKs.Text,
        mtWarning, [mbOK], 0);
      Exit;
    end;

    if not ConfirmDangerousDelete('Conferma cancellazione tabella',
      'Sei sicuro di voler cancellare TUTTI i dati della tabella ' + TableNameUP + '?' +
      sLineBreak + sLineBreak +
      'La struttura della tabella restera'' invariata, ma tutti i record saranno eliminati.',
      TableNameUP) then
      Exit;

    FDConn.StartTransaction;
    try
      FDConn.ExecSQL('DELETE FROM ' + QuoteIdent(TableNameUP));
      FDConn.Commit;
    except
      on E: Exception do
      begin
        if FDConn.InTransaction then
          FDConn.Rollback;
        raise;
      end;
    end;

    if IsObjectNodeInCategory(tvObjects.Selected, 'Tables') and
       SameText(tvObjects.Selected.Text, TableNameUP) then
      CaricaStrutturaTabellaLocale(TableNameUP);
    StatusBar.SimpleText := 'Dati cancellati dalla tabella ' + TableNameUP;
    ShowMessage('Tutti i dati della tabella ' + TableNameUP + ' sono stati cancellati.');
  finally
    IncomingFKs.Free;
  end;
end;

procedure TFrmMain.DeleteAllRowsFromAllTables;
var
  DeleteOrder: TStringList;
  CycleTables: TStringList;
  i: Integer;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EnsureCanWriteActiveDatabase('cancellare dati') then
    Exit;

  DeleteOrder := TStringList.Create;
  CycleTables := TStringList.Create;
  try
    if not BuildDeleteAllTablesOrder(FDConn, DeleteOrder, CycleTables) then
    begin
      MessageDlg('Operazione annullata: esistono dipendenze cicliche tra tabelle.' +
        sLineBreak + sLineBreak +
        'Per evitare di lasciare il database in stato incoerente, la cancellazione massiva non viene eseguita.' +
        sLineBreak + sLineBreak +
        'Tabelle coinvolte:' + sLineBreak + CycleTables.Text,
        mtWarning, [mbOK], 0);
      Exit;
    end;

    if not ConfirmDangerousDelete('Conferma cancellazione database',
      'Sei sicuro di voler cancellare TUTTI i dati di TUTTE le tabelle del database connesso?' +
      sLineBreak + sLineBreak +
      'Le tabelle resteranno presenti, ma tutti i record del database saranno eliminati.',
      'CANCELLA TUTTO') then
      Exit;

    Screen.Cursor := crHourGlass;
    try
      FDConn.StartTransaction;
      try
        for i := 0 to DeleteOrder.Count - 1 do
        begin
          StatusBar.SimpleText := 'Cancellazione dati tabella ' + DeleteOrder[i] + '...';
          Application.ProcessMessages;
          FDConn.ExecSQL('DELETE FROM ' + QuoteIdent(DeleteOrder[i]));
        end;
        FDConn.Commit;
      except
        on E: Exception do
        begin
          if FDConn.InTransaction then
            FDConn.Rollback;
          raise;
        end;
      end;
    finally
      Screen.Cursor := crDefault;
    end;

    qryDati.Close;
    StatusBar.SimpleText := 'Tutti i dati del database sono stati cancellati.';
    ShowMessage('Cancellazione completata su tutte le tabelle del database.');
  finally
    CycleTables.Free;
    DeleteOrder.Free;
  end;
end;

procedure TFrmMain.CompattaDatabaseConnesso;
var
  DatabasePath, GbakPath, DbDir, DbName, DbExt, Stamp: string;
  TempBackupFile, TempRestoreFile, SafetyCopyFile: string;
  BackupCommand, RestoreCommand, OutputText: string;
  ExitCode: Cardinal;
  WasConnected: Boolean;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EnsureCanWriteActiveDatabase('compattare il database') then
    Exit;

  DatabasePath := SelectedDatabasePath;
  if DatabasePath = '' then
  begin
    ShowMessage('Seleziona il database da compattare.');
    Exit;
  end;

  GbakPath := FindGbakPath;
  if GbakPath = '' then
  begin
    MessageDlg('Non trovo gbak.exe del Firebird moderno.' + sLineBreak +
      'Configura prima il client Firebird da Servizi -> Setup Firebird.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  if MessageDlg('Compattare il database connesso?' + sLineBreak + sLineBreak +
    DatabasePath + sLineBreak + sLineBreak +
    'L''operazione esegue backup e restore, poi sostituisce il file originale con quello compattato.' +
    sLineBreak + 'Verrà conservata una copia di sicurezza del file attuale.',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  DbDir := ExtractFilePath(DatabasePath);
  DbName := TPath.GetFileNameWithoutExtension(DatabasePath);
  DbExt := ExtractFileExt(DatabasePath);
  Stamp := FormatDateTime('yyyymmdd_hhnnss', Now);

  TempBackupFile := TPath.Combine(DbDir, DbName + '_compact_' + Stamp + '.fbk');
  TempRestoreFile := TPath.Combine(DbDir, DbName + '_compact_' + Stamp + DbExt);
  SafetyCopyFile := TPath.Combine(DbDir, DbName + '_precompact_' + Stamp + DbExt);
  WasConnected := ConnectionForDatabasePath(DatabasePath) <> nil;

  Screen.Cursor := crHourGlass;
  try
    StatusBar.SimpleText := 'Compattazione: backup del database...';
    Application.ProcessMessages;
    BackupCommand := QuoteCmdParam(GbakPath) + ' -b -v -user ' +
      QuoteCmdParam(Trim(txtUser.Text)) + ' -password ' +
      QuoteCmdParam(txtPassword.Text) + ' ' + QuoteCmdParam(DatabasePath) +
      ' ' + QuoteCmdParam(TempBackupFile);
    if not ExecuteProcessAndCapture(BackupCommand, ExitCode, OutputText) then
      raise Exception.Create('Impossibile avviare il backup per la compattazione.');
    if ExitCode <> 0 then
      raise Exception.Create('Backup per compattazione non riuscito.' + sLineBreak +
        Trim(OutputText));

    StatusBar.SimpleText := 'Compattazione: chiusura connessione al database...';
    Application.ProcessMessages;
    DisconnectDatabasePath(DatabasePath);
    qryDati.Close;

    StatusBar.SimpleText := 'Compattazione: restore del database...';
    Application.ProcessMessages;
    RestoreCommand := QuoteCmdParam(GbakPath) + ' -c -v -user ' +
      QuoteCmdParam(Trim(txtUser.Text)) + ' -password ' +
      QuoteCmdParam(txtPassword.Text) + ' ' + QuoteCmdParam(TempBackupFile) +
      ' ' + QuoteCmdParam(TempRestoreFile);
    if not ExecuteProcessAndCapture(RestoreCommand, ExitCode, OutputText) then
      raise Exception.Create('Impossibile avviare il restore per la compattazione.');
    if ExitCode <> 0 then
      raise Exception.Create('Restore per compattazione non riuscito.' + sLineBreak +
        Trim(OutputText));

    StatusBar.SimpleText := 'Compattazione: sostituzione file database...';
    Application.ProcessMessages;
    TFile.Move(DatabasePath, SafetyCopyFile);
    try
      TFile.Move(TempRestoreFile, DatabasePath);
    except
      on E: Exception do
      begin
        if TFile.Exists(SafetyCopyFile) and (not TFile.Exists(DatabasePath)) then
          TFile.Move(SafetyCopyFile, DatabasePath);
        raise;
      end;
    end;

    if TFile.Exists(TempBackupFile) then
      TFile.Delete(TempBackupFile);

    if WasConnected then
      ConnectDatabasePath(DatabasePath);

    StatusBar.SimpleText := 'Database compattato: ' + ExtractFileName(DatabasePath);
    ShowMessage('Compattazione completata.' + sLineBreak + sLineBreak +
      'Database: ' + DatabasePath + sLineBreak +
      'Copia di sicurezza: ' + SafetyCopyFile);
  finally
    if TFile.Exists(TempRestoreFile) then
      TFile.Delete(TempRestoreFile);
    Screen.Cursor := crDefault;
  end;
end;

function TFrmMain.EditTriggerDefinition(const DialogTitle, InitialName: string;
  AllowNameEdit: Boolean; out TriggerName, SQLText: string): Boolean;
var
  Frm: TForm;
  TopPanel, BottomPanel: TPanel;
  LblName, LblTable, LblType, LblPosition, LblBody: TLabel;
  EdtName, EdtPosition: TEdit;
  CmbTable, CmbType: TComboBox;
  ChkInsert, ChkUpdate, ChkDelete: TCheckBox;
  MemoBody: TMemo;
  BtnOk, BtnCancel: TButton;
  Err, EventsText, BodyText: string;
  PositionValue: Integer;

  function ComposeSQL: Boolean;
  begin
    Result := False;
    TriggerName := UpperCase(Trim(EdtName.Text));
    if not ValidObjectName(TriggerName, Err) then
    begin
      ShowMessage(Err);
      Exit;
    end;

    if Trim(CmbTable.Text) = '' then
    begin
      ShowMessage('Seleziona o inserisci la tabella del trigger.');
      Exit;
    end;

    EventsText := '';
    if ChkInsert.Checked then
      EventsText := 'INSERT';
    if ChkUpdate.Checked then
    begin
      if EventsText <> '' then
        EventsText := EventsText + ' OR ';
      EventsText := EventsText + 'UPDATE';
    end;
    if ChkDelete.Checked then
    begin
      if EventsText <> '' then
        EventsText := EventsText + ' OR ';
      EventsText := EventsText + 'DELETE';
    end;

    if EventsText = '' then
    begin
      ShowMessage('Seleziona almeno un evento: Insert, Update o Delete.');
      Exit;
    end;

    if not TryStrToInt(Trim(EdtPosition.Text), PositionValue) or (PositionValue < 0) then
    begin
      ShowMessage('Inserisci una posizione numerica valida.');
      Exit;
    end;

    BodyText := Trim(MemoBody.Lines.Text);
    if BodyText = '' then
      BodyText := '/* istruzioni */';

    SQLText := 'SET TERM ^ ;' + sLineBreak +
      'CREATE TRIGGER ' + QuoteIdent(TriggerName) + ' FOR ' +
      QuoteIdent(UpperCase(Trim(CmbTable.Text))) + sLineBreak +
      'ACTIVE ' + UpperCase(CmbType.Text) + ' ' + EventsText +
      ' POSITION ' + IntToStr(PositionValue) + sLineBreak +
      'AS' + sLineBreak +
      'BEGIN' + sLineBreak +
      BodyText + sLineBreak +
      'END^' + sLineBreak +
      'SET TERM ; ^';

    Result := True;
  end;

begin
  Result := False;
  SQLText := '';
  TriggerName := '';

  Frm := TForm.Create(Self);
  try
    Frm.Caption := DialogTitle;
    Frm.Position := poOwnerFormCenter;
    Frm.Width := 780;
    Frm.Height := 610;

    TopPanel := TPanel.Create(Frm);
    TopPanel.Parent := Frm;
    TopPanel.Align := alTop;
    TopPanel.Height := 132;
    TopPanel.BevelOuter := bvNone;

    LblName := TLabel.Create(Frm);
    LblName.Parent := TopPanel;
    LblName.Left := 12;
    LblName.Top := 14;
    LblName.Caption := 'Nome';

    EdtName := TEdit.Create(Frm);
    EdtName.Parent := TopPanel;
    EdtName.Left := 86;
    EdtName.Top := 10;
    EdtName.Width := 230;
    EdtName.Text := InitialName;
    EdtName.Enabled := AllowNameEdit;
    EdtName.CharCase := ecUpperCase;

    LblTable := TLabel.Create(Frm);
    LblTable.Parent := TopPanel;
    LblTable.Left := 342;
    LblTable.Top := 14;
    LblTable.Caption := 'Tabella';

    CmbTable := TComboBox.Create(Frm);
    CmbTable.Parent := TopPanel;
    CmbTable.Left := 402;
    CmbTable.Top := 10;
    CmbTable.Width := 240;
    CmbTable.CharCase := ecUpperCase;
    LoadTableNames(CmbTable.Items);
    if CmbTable.Items.Count > 0 then
      CmbTable.ItemIndex := 0;

    LblType := TLabel.Create(Frm);
    LblType.Parent := TopPanel;
    LblType.Left := 12;
    LblType.Top := 52;
    LblType.Caption := 'Type';

    CmbType := TComboBox.Create(Frm);
    CmbType.Parent := TopPanel;
    CmbType.Left := 86;
    CmbType.Top := 48;
    CmbType.Width := 120;
    CmbType.Style := csDropDownList;
    CmbType.Items.Add('BEFORE');
    CmbType.Items.Add('AFTER');
    CmbType.ItemIndex := 0;

    LblPosition := TLabel.Create(Frm);
    LblPosition.Parent := TopPanel;
    LblPosition.Left := 226;
    LblPosition.Top := 52;
    LblPosition.Caption := 'Position';

    EdtPosition := TEdit.Create(Frm);
    EdtPosition.Parent := TopPanel;
    EdtPosition.Left := 286;
    EdtPosition.Top := 48;
    EdtPosition.Width := 60;
    EdtPosition.Text := '0';

    ChkInsert := TCheckBox.Create(Frm);
    ChkInsert.Parent := TopPanel;
    ChkInsert.Left := 402;
    ChkInsert.Top := 50;
    ChkInsert.Caption := 'Insert';
    ChkInsert.Checked := True;

    ChkUpdate := TCheckBox.Create(Frm);
    ChkUpdate.Parent := TopPanel;
    ChkUpdate.Left := 482;
    ChkUpdate.Top := 50;
    ChkUpdate.Caption := 'Update';

    ChkDelete := TCheckBox.Create(Frm);
    ChkDelete.Parent := TopPanel;
    ChkDelete.Left := 570;
    ChkDelete.Top := 50;
    ChkDelete.Caption := 'Delete';

    LblBody := TLabel.Create(Frm);
    LblBody.Parent := TopPanel;
    LblBody.Left := 12;
    LblBody.Top := 96;
    LblBody.Caption := 'Corpo trigger: scrivi solo le istruzioni dentro BEGIN/END';

    BottomPanel := TPanel.Create(Frm);
    BottomPanel.Parent := Frm;
    BottomPanel.Align := alBottom;
    BottomPanel.Height := 48;
    BottomPanel.BevelOuter := bvNone;

    BtnCancel := TButton.Create(Frm);
    BtnCancel.Parent := BottomPanel;
    BtnCancel.Caption := 'Annulla';
    BtnCancel.ModalResult := mrCancel;
    BtnCancel.Width := 84;
    BtnCancel.Left := Frm.ClientWidth - BtnCancel.Width - 14;
    BtnCancel.Top := 10;
    BtnCancel.Anchors := [akTop, akRight];

    BtnOk := TButton.Create(Frm);
    BtnOk.Parent := BottomPanel;
    BtnOk.Caption := 'Esegui';
    BtnOk.ModalResult := mrOk;
    BtnOk.Width := 84;
    BtnOk.Left := BtnCancel.Left - BtnOk.Width - 8;
    BtnOk.Top := 10;
    BtnOk.Anchors := [akTop, akRight];

    MemoBody := TMemo.Create(Frm);
    MemoBody.Parent := Frm;
    MemoBody.Align := alClient;
    MemoBody.ScrollBars := ssBoth;
    MemoBody.WordWrap := False;
    MemoBody.Font.Name := 'Consolas';
    MemoBody.Font.Size := 10;
    MemoBody.Lines.Text := '  /* istruzioni */';

    repeat
      if Frm.ShowModal <> mrOk then
        Exit;

      if ComposeSQL then
        Result := True;
    until Result;
  finally
    Frm.Free;
  end;
end;

function TFrmMain.EditSQLObject(const DialogTitle, ObjectName, InitialSQL: string;
  AllowNameEdit: Boolean; out NewObjectName, SQLText: string): Boolean;
var
  Frm: TForm;
  Panel: TPanel;
  LblName, LblInfo: TLabel;
  EdtName: TEdit;
  Memo: TMemo;
  BtnOk, BtnCancel: TButton;
  Err: string;
begin
  Result := False;

  Frm := TForm.Create(Self);
  try
    Frm.Caption := DialogTitle;
    Frm.Position := poOwnerFormCenter;
    Frm.Width := 820;
    Frm.Height := 620;

    Panel := TPanel.Create(Frm);
    Panel.Parent := Frm;
    Panel.Align := alTop;
    Panel.Height := 76;
    Panel.BevelOuter := bvNone;

    LblName := TLabel.Create(Frm);
    LblName.Parent := Panel;
    LblName.Left := 12;
    LblName.Top := 14;
    LblName.Caption := 'Nome';

    EdtName := TEdit.Create(Frm);
    EdtName.Parent := Panel;
    EdtName.Left := 72;
    EdtName.Top := 10;
    EdtName.Width := 260;
    EdtName.Text := ObjectName;
    EdtName.Enabled := AllowNameEdit;
    EdtName.CharCase := ecUpperCase;

    LblInfo := TLabel.Create(Frm);
    LblInfo.Parent := Panel;
    LblInfo.Left := 12;
    LblInfo.Top := 44;
    LblInfo.Caption := 'Scrivi o modifica lo script SQL. Nei nuovi oggetti {NAME} viene sostituito col nome.';

    BtnCancel := TButton.Create(Frm);
    BtnCancel.Parent := Panel;
    BtnCancel.Caption := 'Annulla';
    BtnCancel.ModalResult := mrCancel;
    BtnCancel.Width := 84;
    BtnCancel.Left := Frm.ClientWidth - BtnCancel.Width - 14;
    BtnCancel.Top := 10;
    BtnCancel.Anchors := [akTop, akRight];

    BtnOk := TButton.Create(Frm);
    BtnOk.Parent := Panel;
    BtnOk.Caption := 'Esegui';
    BtnOk.ModalResult := mrOk;
    BtnOk.Width := 84;
    BtnOk.Left := BtnCancel.Left - BtnOk.Width - 8;
    BtnOk.Top := 10;
    BtnOk.Anchors := [akTop, akRight];

    Memo := TMemo.Create(Frm);
    Memo.Parent := Frm;
    Memo.Align := alClient;
    Memo.ScrollBars := ssBoth;
    Memo.WordWrap := False;
    Memo.Font.Name := 'Consolas';
    Memo.Font.Size := 10;
    Memo.Lines.Text := InitialSQL;

    repeat
      if Frm.ShowModal <> mrOk then
        Exit;

      NewObjectName := UpperCase(Trim(EdtName.Text));
      if not ValidObjectName(NewObjectName, Err) then
      begin
        ShowMessage(Err);
        Continue;
      end;

      SQLText := Trim(Memo.Lines.Text);
      if SQLText = '' then
      begin
        ShowMessage('Inserisci lo script SQL da eseguire.');
        Continue;
      end;

      Result := True;
    until Result;
  finally
    Frm.Free;
  end;
end;

function TFrmMain.IsManagedMetadataCategory(const CategoryName: string): Boolean;
begin
  Result := SameText(CategoryName, 'Generators') or
            SameText(CategoryName, 'Views') or
            SameText(CategoryName, 'Procedures') or
            SameText(CategoryName, 'Triggers') or
            SameText(CategoryName, 'Domains') or
            SameText(CategoryName, 'Indexes') or
            SameText(CategoryName, 'Exceptions') or
            SameText(CategoryName, 'Roles');
end;

function TFrmMain.SQLForDropObject(const CategoryName, ObjectName: string): string;
begin
  if SameText(CategoryName, 'Generators') then
    Result := 'DROP SEQUENCE ' + QuoteIdent(ObjectName) + ';'
  else if SameText(CategoryName, 'Views') then
    Result := 'DROP VIEW ' + QuoteIdent(ObjectName) + ';'
  else if SameText(CategoryName, 'Procedures') then
    Result := 'DROP PROCEDURE ' + QuoteIdent(ObjectName) + ';'
  else if SameText(CategoryName, 'Triggers') then
    Result := 'DROP TRIGGER ' + QuoteIdent(ObjectName) + ';'
  else if SameText(CategoryName, 'Domains') then
    Result := 'DROP DOMAIN ' + QuoteIdent(ObjectName) + ';'
  else if SameText(CategoryName, 'Indexes') then
    Result := 'DROP INDEX ' + QuoteIdent(ObjectName) + ';'
  else if SameText(CategoryName, 'Exceptions') then
    Result := 'DROP EXCEPTION ' + QuoteIdent(ObjectName) + ';'
  else if SameText(CategoryName, 'Roles') then
    Result := 'DROP ROLE ' + QuoteIdent(ObjectName) + ';'
  else
    Result := '';
end;

procedure TFrmMain.CreateOrAlterSQLObject(const CategoryName, DefaultName,
  InitialSQL: string; AllowNameEdit: Boolean);
var
  ObjName, SQLText, ActionName: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if SameText(CategoryName, 'Views') then
    ActionName := 'view'
  else if SameText(CategoryName, 'Triggers') then
    ActionName := 'trigger'
  else if SameText(CategoryName, 'Domains') then
    ActionName := 'dominio'
  else if SameText(CategoryName, 'Indexes') then
    ActionName := 'indice'
  else if SameText(CategoryName, 'Exceptions') then
    ActionName := 'exception'
  else if SameText(CategoryName, 'Roles') then
    ActionName := 'ruolo'
  else
    ActionName := 'stored procedure';

  if not EditSQLObject('Gestione ' + ActionName, DefaultName, InitialSQL,
    AllowNameEdit, ObjName, SQLText) then
    Exit;

  if AllowNameEdit and MetadataObjectExists(CategoryName, ObjName) then
  begin
    ShowMessage('Esiste gia'' un oggetto con nome ' + ObjName + '.');
    Exit;
  end;

  SQLText := StringReplace(SQLText, '{NAME}', QuoteIdent(ObjName),
    [rfReplaceAll, rfIgnoreCase]);

  try
    EseguiDDLScript(SQLText);
    AggiornaDatabaseConnesso;
    StatusBar.SimpleText := 'Oggetto aggiornato: ' + ObjName;
  except
    on E: Exception do
      MessageDlg('Errore durante la gestione dell''oggetto:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuEsportaDDLClick(Sender: TObject);
var
  DDLText: string;
begin
  if not FDConn.Connected then
  begin
    ShowMessage('Connetti prima un database Firebird.');
    Exit;
  end;

  try
    DDLText := GeneraDDLDatabase;
    SalvaDDLConPreview('DDL database', ChangeFileExt(ExtractFileName(FDConn.Params.Database), '.sql'),
      DDLText);
  except
    on E: Exception do
      MessageDlg('Errore durante esportazione DDL:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuEsportaDDLTabellaClick(Sender: TObject);
var
  Node: TTreeNode;
  CategoryName, ObjectName: string;
  DDLText: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  Node := tvObjects.Selected;
  CategoryName := ObjectCategoryOfNode(Node);
  if (Node = nil) or (CategoryName = '') then
  begin
    ShowMessage('Seleziona un oggetto database dall''albero.');
    Exit;
  end;

  ObjectName := UpperCase(Trim(Node.Text));
  try
    DDLText := GeneraDDLObject(CategoryName, ObjectName);
    SalvaDDLConPreview('DDL ' + LowerCase(CategoryName) + ' ' + ObjectName,
      ObjectName + '.sql', DDLText);
  except
    on E: Exception do
      MessageDlg('Errore durante esportazione DDL oggetto:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuNuovoGeneratoreClick(Sender: TObject);
var
  GenName: string;
  InitialValue, CurrentValue, IncrementValue: Int64;
  SQLText: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  GenName := 'GEN_NUOVO';
  InitialValue := 0;
  CurrentValue := 0;
  IncrementValue := 1;
  if not EditGeneratorDefinition('Crea nuovo generatore', GenName, True,
    GenName, InitialValue, CurrentValue, IncrementValue) then
    Exit;

  if MetadataObjectExists('Generators', GenName) then
  begin
    ShowMessage('Esiste gia'' un generatore con nome ' + GenName + '.');
    Exit;
  end;

  SQLText := BuildGeneratorDDL(GenName, InitialValue, CurrentValue,
    IncrementValue, True);
  try
    EseguiDDLScript(SQLText);
    AggiornaDatabaseConnesso;
    StatusBar.SimpleText := 'Generatore creato: ' + GenName;
  except
    on E: Exception do
      MessageDlg('Errore durante la creazione del generatore:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuNuovaViewClick(Sender: TObject);
const
  Template =
    'CREATE VIEW {NAME} AS' + sLineBreak +
    'SELECT' + sLineBreak +
    '  *' + sLineBreak +
    'FROM NOME_TABELLA;';
begin
  CreateOrAlterSQLObject('Views', 'VIEW_NUOVA', Template, True);
end;

procedure TFrmMain.menuNuovaProceduraClick(Sender: TObject);
const
  Template =
    'SET TERM ^ ;' + sLineBreak +
    'CREATE PROCEDURE {NAME}' + sLineBreak +
    'AS' + sLineBreak +
    'BEGIN' + sLineBreak +
    '  /* istruzioni */' + sLineBreak +
    'END^' + sLineBreak +
    'SET TERM ; ^';
begin
  CreateOrAlterSQLObject('Procedures', 'SP_NUOVA', Template, True);
end;

procedure TFrmMain.menuNuovoTriggerClick(Sender: TObject);
var
  TriggerName, SQLText: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EditTriggerDefinition('Crea nuovo trigger', 'TRG_NUOVO', True,
    TriggerName, SQLText) then
    Exit;

  if MetadataObjectExists('Triggers', TriggerName) then
  begin
    ShowMessage('Esiste gia'' un trigger con nome ' + TriggerName + '.');
    Exit;
  end;

  try
    EseguiDDLScript(SQLText);
    AggiornaDatabaseConnesso;
    StatusBar.SimpleText := 'Trigger creato: ' + TriggerName;
  except
    on E: Exception do
      MessageDlg('Errore durante la creazione del trigger:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuNuovoDominioClick(Sender: TObject);
const
  Template =
    'CREATE DOMAIN {NAME} AS INTEGER;';
begin
  CreateOrAlterSQLObject('Domains', 'DOM_NUOVO', Template, True);
end;

procedure TFrmMain.menuNuovoIndiceClick(Sender: TObject);
const
  Template =
    'CREATE INDEX {NAME} ON NOME_TABELLA (NOME_CAMPO);';
begin
  CreateOrAlterSQLObject('Indexes', 'IDX_NUOVO', Template, True);
end;

procedure TFrmMain.menuNuovaExceptionClick(Sender: TObject);
const
  Template =
    'CREATE EXCEPTION {NAME} ''Messaggio exception'';';
begin
  CreateOrAlterSQLObject('Exceptions', 'EXC_NUOVA', Template, True);
end;

procedure TFrmMain.menuNuovoRuoloClick(Sender: TObject);
const
  Template =
    'CREATE ROLE {NAME};';
begin
  CreateOrAlterSQLObject('Roles', 'ROLE_NUOVO', Template, True);
end;

procedure TFrmMain.menuModificaOggettoClick(Sender: TObject);
var
  Node: TTreeNode;
  CategoryName, ObjectName, SQLText: string;
  InitialValue, CurrentValue, IncrementValue: Int64;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  Node := tvObjects.Selected;
  CategoryName := ObjectCategoryOfNode(Node);
  if (Node = nil) or not IsManagedMetadataCategory(CategoryName) then
    Exit;

  ObjectName := UpperCase(Trim(Node.Text));

  if SameText(CategoryName, 'Generators') then
  begin
    LoadGeneratorDefinition(ObjectName, InitialValue, CurrentValue, IncrementValue);
    if not EditGeneratorValue(ObjectName, InitialValue, CurrentValue,
      IncrementValue) then
      Exit;

    try
      EseguiDDLScript(BuildGeneratorDDL(ObjectName, InitialValue, CurrentValue,
        IncrementValue, False));
      AggiornaDatabaseConnesso;
      StatusBar.SimpleText := 'Generatore aggiornato: ' + ObjectName;
    except
      on E: Exception do
        MessageDlg('Errore durante la modifica del generatore:' + sLineBreak + E.Message,
          mtError, [mbOK], 0);
    end;
    Exit;
  end;

  try
    SQLText := GeneraDDLObject(CategoryName, ObjectName);
    if SameText(CategoryName, 'Views') then
      SQLText := StringReplace(SQLText, 'CREATE VIEW', 'CREATE OR ALTER VIEW',
        [rfIgnoreCase])
    else if SameText(CategoryName, 'Procedures') then
      SQLText := '/* Controlla eventuali parametri prima di eseguire. */' + sLineBreak +
        StringReplace(SQLText, 'CREATE PROCEDURE', 'CREATE OR ALTER PROCEDURE',
          [rfIgnoreCase])
    else if SameText(CategoryName, 'Triggers') then
      SQLText := StringReplace(SQLText, 'CREATE TRIGGER', 'CREATE OR ALTER TRIGGER',
        [rfIgnoreCase])
    else if SameText(CategoryName, 'Domains') then
      SQLText := '-- Per modificare un dominio esistente usa ALTER DOMAIN.' + sLineBreak +
        SQLText
    else if SameText(CategoryName, 'Indexes') then
      SQLText := '-- Gli indici Firebird non hanno CREATE OR ALTER: modifica lo script se serve DROP/CREATE.' + sLineBreak +
        SQLText
    else if SameText(CategoryName, 'Exceptions') then
      SQLText := StringReplace(SQLText, 'CREATE EXCEPTION', 'CREATE OR ALTER EXCEPTION',
        [rfIgnoreCase])
    else if SameText(CategoryName, 'Roles') then
      SQLText := '-- Per modificare un ruolo usa GRANT/REVOKE o DROP/CREATE ROLE.' + sLineBreak +
        SQLText;

    CreateOrAlterSQLObject(CategoryName, ObjectName, SQLText, False);
  except
    on E: Exception do
      MessageDlg('Errore durante il caricamento dell''oggetto:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuEliminaOggettoClick(Sender: TObject);
var
  Node: TTreeNode;
  CategoryName, ObjectName, SQLText: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  Node := tvObjects.Selected;
  CategoryName := ObjectCategoryOfNode(Node);
  if (Node = nil) or not IsManagedMetadataCategory(CategoryName) then
    Exit;

  ObjectName := UpperCase(Trim(Node.Text));
  SQLText := SQLForDropObject(CategoryName, ObjectName);
  if SQLText = '' then
    Exit;

  if MessageDlg('Eliminare definitivamente ' + LowerCase(CategoryName) + ' "' +
    ObjectName + '"?', mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  try
    EseguiDDLScript(SQLText);
    AggiornaDatabaseConnesso;
    StatusBar.SimpleText := 'Oggetto eliminato: ' + ObjectName;
  except
    on E: Exception do
      MessageDlg('Errore durante eliminazione oggetto:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

function TFrmMain.DatabaseNodeOf(ANode: TTreeNode): TTreeNode;
begin
  Result := ANode;
  while (Result <> nil) and (Result.Level > 2) do
    Result := Result.Parent;

  if (Result = nil) or (Result.Level <> 2) then
    Result := nil;
end;

function TFrmMain.SelectedDatabaseNode: TTreeNode;
begin
  Result := DatabaseNodeOf(tvObjects.Selected);
end;

function TFrmMain.SelectedDatabasePath: string;
var
  DBNode: TTreeNode;
begin
  Result := '';
  DBNode := SelectedDatabaseNode;
  if DBNode <> nil then
    Result := Trim(DBNode.Text);
end;

function TFrmMain.NormalizeDatabasePath(const DatabasePath: string): string;
begin
  Result := UpperCase(Trim(DatabasePath).Replace('"', ''));
end;

function TFrmMain.ConnectionForDatabasePath(const DatabasePath: string): TFDConnection;
var
  Key: string;
begin
  Result := nil;
  if FDatabaseConnections = nil then
    Exit;

  Key := NormalizeDatabasePath(DatabasePath);
  if Key = '' then
    Exit;

  if not FDatabaseConnections.TryGetValue(Key, Result) then
    Result := nil;

  if (Result <> nil) and not Result.Connected then
    Result := nil;
end;

function TFrmMain.SelectedDatabaseConnection: TFDConnection;
begin
  Result := ConnectionForDatabasePath(SelectedDatabasePath);
end;

function TFrmMain.ConnectedDatabasePath: string;
begin
  Result := '';
  if (FActiveDatabasePath <> '') and (ConnectionForDatabasePath(FActiveDatabasePath) <> nil) then
    Exit(FActiveDatabasePath);
  if FDConn.Connected then
    Result := Trim(FDConn.Params.Database);
end;

function TFrmMain.ObjectCategoryOfNode(ANode: TTreeNode): string;
begin
  Result := '';
  if (ANode <> nil) and (ANode.Parent <> nil) and
     (ANode.Parent.Parent <> nil) and (ANode.Parent.Parent.Level = 2) then
    Result := ANode.Parent.Text;
end;

function TFrmMain.IsObjectNodeInCategory(ANode: TTreeNode;
  const CategoryName: string): Boolean;
begin
  Result := SameText(ObjectCategoryOfNode(ANode), CategoryName);
end;

procedure TFrmMain.AddMetadataCategory(DBNode: TTreeNode; const CategoryName,
  SQLText, FieldName: string; ImageIdx: Integer; AddFields: Boolean = False);
var
  Q: TFDQuery;
  CategoryNode, ObjectNode: TTreeNode;
  ObjName: string;
  Conn: TFDConnection;
begin
  Conn := ConnectionForDatabasePath(DBNode.Text);
  if Conn = nil then
    Exit;

  CategoryNode := tvObjects.Items.AddChild(DBNode, CategoryName);
  CategoryNode.ImageIndex := ImageIdx;
  CategoryNode.SelectedIndex := ImageIdx;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := Conn;
    Q.SQL.Text := SQLText;
    Q.Open;
    while not Q.Eof do
    begin
      ObjName := Trim(Q.FieldByName(FieldName).AsString);
      if ObjName <> '' then
      begin
        ObjectNode := tvObjects.Items.AddChild(CategoryNode, ObjName);
        ObjectNode.ImageIndex := ImageIdx + 1;
        ObjectNode.SelectedIndex := ImageIdx + 1;
        if AddFields then
          AggiungiCampiTabella(ObjectNode);
      end;
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

function TFrmMain.GeneraDDLObject(const CategoryName, ObjectName: string): string;
var
  Q: TFDQuery;
  ParamsQ: TFDQuery;
  ParamLines: TStringList;
  Obj, SourceText, LineValue, InputParams, OutputParams: string;
  ParamType: Integer;
begin
  Obj := UpperCase(Trim(ObjectName));
  if SameText(CategoryName, 'Tables') then
    Exit(GeneraDDLDatabase(Obj));

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;

    if SameText(CategoryName, 'Domains') then
    begin
      Q.SQL.Text :=
        'SELECT TRIM(f.RDB$FIELD_NAME) AS DOMAIN_NAME, f.RDB$FIELD_TYPE AS FIELD_TYPE, ' +
        'f.RDB$FIELD_SUB_TYPE AS FIELD_SUB_TYPE, f.RDB$FIELD_SCALE AS FIELD_SCALE, ' +
        'f.RDB$FIELD_LENGTH AS FIELD_LENGTH, COALESCE(f.RDB$CHARACTER_LENGTH, 0) AS CHAR_LEN, ' +
        'COALESCE(f.RDB$FIELD_PRECISION, 0) AS FIELD_PRECISION, f.RDB$DEFAULT_SOURCE AS DEFAULT_SOURCE, ' +
        'f.RDB$VALIDATION_SOURCE AS VALIDATION_SOURCE, f.RDB$NULL_FLAG AS NULL_FLAG, ' +
        'TRIM(cs.RDB$CHARACTER_SET_NAME) AS CHARSET_NAME, TRIM(co.RDB$COLLATION_NAME) AS COLLATION_NAME ' +
        'FROM RDB$FIELDS f ' +
        'LEFT JOIN RDB$CHARACTER_SETS cs ON f.RDB$CHARACTER_SET_ID = cs.RDB$CHARACTER_SET_ID ' +
        'LEFT JOIN RDB$COLLATIONS co ON f.RDB$COLLATION_ID = co.RDB$COLLATION_ID ' +
        ' AND co.RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID ' +
        'WHERE COALESCE(f.RDB$SYSTEM_FLAG, 0) = 0 AND f.RDB$FIELD_NAME = :OBJ';
      Q.ParamByName('OBJ').AsString := Obj;
      Q.Open;
      if Q.IsEmpty then
        raise Exception.Create('Domain non trovato: ' + Obj);

      LineValue := 'CREATE DOMAIN ' + QuoteIdent(Obj) + ' AS ' +
        FieldTypeDDL(Q.FieldByName('FIELD_TYPE').AsInteger,
          Q.FieldByName('FIELD_SUB_TYPE').AsInteger,
          Q.FieldByName('FIELD_SCALE').AsInteger,
          Q.FieldByName('FIELD_LENGTH').AsInteger,
          Q.FieldByName('CHAR_LEN').AsInteger,
          Q.FieldByName('FIELD_PRECISION').AsInteger,
          Q.FieldByName('CHARSET_NAME').AsString,
          Q.FieldByName('COLLATION_NAME').AsString);
      if not Q.FieldByName('DEFAULT_SOURCE').IsNull then
        LineValue := LineValue + sLineBreak + '  ' + Trim(Q.FieldByName('DEFAULT_SOURCE').AsString);
      if (not Q.FieldByName('NULL_FLAG').IsNull) and
         (Q.FieldByName('NULL_FLAG').AsInteger = 1) then
        LineValue := LineValue + sLineBreak + '  NOT NULL';
      if not Q.FieldByName('VALIDATION_SOURCE').IsNull then
        LineValue := LineValue + sLineBreak + '  ' + Trim(Q.FieldByName('VALIDATION_SOURCE').AsString);
      Exit(LineValue + ';' + sLineBreak);
    end;

    if SameText(CategoryName, 'Views') then
    begin
      Q.SQL.Text := 'SELECT RDB$VIEW_SOURCE AS SRC FROM RDB$RELATIONS WHERE RDB$RELATION_NAME = :OBJ';
      Q.ParamByName('OBJ').AsString := Obj;
      Q.Open;
      if Q.IsEmpty or Q.FieldByName('SRC').IsNull then
        raise Exception.Create('Vista non trovata: ' + Obj);
      Exit('CREATE VIEW ' + QuoteIdent(Obj) + ' AS' + sLineBreak +
        Trim(Q.FieldByName('SRC').AsString) + ';' + sLineBreak);
    end;

    if SameText(CategoryName, 'Generators') then
      Exit('CREATE SEQUENCE ' + QuoteIdent(Obj) + ';' + sLineBreak);

    if SameText(CategoryName, 'Indexes') then
    begin
      Q.SQL.Text :=
        'SELECT TRIM(i.RDB$INDEX_NAME) AS INAME, TRIM(i.RDB$RELATION_NAME) AS TNAME, ' +
        'i.RDB$UNIQUE_FLAG AS UNIQUE_FLAG, LIST(TRIM(s.RDB$FIELD_NAME), '', '') AS FIELDS_LIST ' +
        'FROM RDB$INDICES i ' +
        'JOIN RDB$INDEX_SEGMENTS s ON i.RDB$INDEX_NAME = s.RDB$INDEX_NAME ' +
        'WHERE i.RDB$INDEX_NAME = :OBJ ' +
        'GROUP BY i.RDB$INDEX_NAME, i.RDB$RELATION_NAME, i.RDB$UNIQUE_FLAG';
      Q.ParamByName('OBJ').AsString := Obj;
      Q.Open;
      if Q.IsEmpty then
        raise Exception.Create('Indice non trovato: ' + Obj);
      LineValue := 'CREATE ';
      if (not Q.FieldByName('UNIQUE_FLAG').IsNull) and
         (Q.FieldByName('UNIQUE_FLAG').AsInteger = 1) then
        LineValue := LineValue + 'UNIQUE ';
      Exit(LineValue + 'INDEX ' + QuoteIdent(Obj) +
        ' ON ' + QuoteIdent(Q.FieldByName('TNAME').AsString) +
        ' (' + Q.FieldByName('FIELDS_LIST').AsString + ');' + sLineBreak);
    end;

    if SameText(CategoryName, 'Triggers') then
    begin
      Q.SQL.Text := 'SELECT RDB$TRIGGER_SOURCE AS SRC FROM RDB$TRIGGERS WHERE RDB$TRIGGER_NAME = :OBJ';
      Q.ParamByName('OBJ').AsString := Obj;
      Q.Open;
      if Q.IsEmpty or Q.FieldByName('SRC').IsNull then
        raise Exception.Create('Trigger non trovato: ' + Obj);
      SourceText := Trim(Q.FieldByName('SRC').AsString);
      Exit('SET TERM ^ ;' + sLineBreak + SourceText + '^' + sLineBreak +
        'SET TERM ; ^' + sLineBreak);
    end;

    if SameText(CategoryName, 'Procedures') then
    begin
      Q.SQL.Text := 'SELECT RDB$PROCEDURE_SOURCE AS SRC FROM RDB$PROCEDURES WHERE RDB$PROCEDURE_NAME = :OBJ';
      Q.ParamByName('OBJ').AsString := Obj;
      Q.Open;
      if Q.IsEmpty or Q.FieldByName('SRC').IsNull then
        raise Exception.Create('Procedura non trovata: ' + Obj);
      SourceText := Trim(Q.FieldByName('SRC').AsString);

      ParamsQ := TFDQuery.Create(nil);
      ParamLines := TStringList.Create;
      try
        ParamsQ.Connection := FDConn;
        ParamsQ.SQL.Text :=
          'SELECT TRIM(p.RDB$PARAMETER_NAME) AS PARAM_NAME, p.RDB$PARAMETER_TYPE AS PARAM_TYPE, ' +
          'f.RDB$FIELD_TYPE AS FIELD_TYPE, f.RDB$FIELD_SUB_TYPE AS FIELD_SUB_TYPE, ' +
          'f.RDB$FIELD_SCALE AS FIELD_SCALE, f.RDB$FIELD_LENGTH AS FIELD_LENGTH, ' +
          'COALESCE(f.RDB$CHARACTER_LENGTH, 0) AS CHAR_LEN, ' +
          'COALESCE(f.RDB$FIELD_PRECISION, 0) AS FIELD_PRECISION, ' +
          'TRIM(cs.RDB$CHARACTER_SET_NAME) AS CHARSET_NAME, TRIM(co.RDB$COLLATION_NAME) AS COLLATION_NAME ' +
          'FROM RDB$PROCEDURE_PARAMETERS p ' +
          'JOIN RDB$FIELDS f ON p.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME ' +
          'LEFT JOIN RDB$CHARACTER_SETS cs ON f.RDB$CHARACTER_SET_ID = cs.RDB$CHARACTER_SET_ID ' +
          'LEFT JOIN RDB$COLLATIONS co ON f.RDB$COLLATION_ID = co.RDB$COLLATION_ID ' +
          ' AND co.RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID ' +
          'WHERE p.RDB$PROCEDURE_NAME = :OBJ AND p.RDB$PARAMETER_TYPE = :PTYPE ' +
          'ORDER BY p.RDB$PARAMETER_NUMBER';
        ParamsQ.ParamByName('OBJ').AsString := Obj;

        for ParamType := 0 to 1 do
        begin
          ParamLines.Clear;
          ParamsQ.Close;
          ParamsQ.ParamByName('PTYPE').AsInteger := ParamType;
          ParamsQ.Open;
          while not ParamsQ.Eof do
          begin
            ParamLines.Add('  ' + QuoteIdent(ParamsQ.FieldByName('PARAM_NAME').AsString) + ' ' +
              FieldTypeDDL(ParamsQ.FieldByName('FIELD_TYPE').AsInteger,
                ParamsQ.FieldByName('FIELD_SUB_TYPE').AsInteger,
                ParamsQ.FieldByName('FIELD_SCALE').AsInteger,
                ParamsQ.FieldByName('FIELD_LENGTH').AsInteger,
                ParamsQ.FieldByName('CHAR_LEN').AsInteger,
                ParamsQ.FieldByName('FIELD_PRECISION').AsInteger,
                ParamsQ.FieldByName('CHARSET_NAME').AsString,
                ParamsQ.FieldByName('COLLATION_NAME').AsString));
            ParamsQ.Next;
          end;

          if ParamType = 0 then
            InputParams := ParamLines.Text
          else
            OutputParams := ParamLines.Text;
        end;
      finally
        ParamLines.Free;
        ParamsQ.Free;
      end;

      LineValue := 'SET TERM ^ ;' + sLineBreak +
        'CREATE PROCEDURE ' + QuoteIdent(Obj);
      if Trim(InputParams) <> '' then
        LineValue := LineValue + ' (' + sLineBreak +
          StringReplace(TrimRight(InputParams), sLineBreak, ',' + sLineBreak,
            [rfReplaceAll]) + sLineBreak + ')';
      if Trim(OutputParams) <> '' then
        LineValue := LineValue + sLineBreak + 'RETURNS (' + sLineBreak +
          StringReplace(TrimRight(OutputParams), sLineBreak, ',' + sLineBreak,
            [rfReplaceAll]) + sLineBreak + ')';

      Exit(LineValue + sLineBreak + 'AS' + sLineBreak + SourceText + '^' +
        sLineBreak + 'SET TERM ; ^' + sLineBreak);
    end;

    if SameText(CategoryName, 'Exceptions') then
    begin
      Q.SQL.Text := 'SELECT RDB$MESSAGE AS MSG FROM RDB$EXCEPTIONS WHERE RDB$EXCEPTION_NAME = :OBJ';
      Q.ParamByName('OBJ').AsString := Obj;
      Q.Open;
      if Q.IsEmpty then
        raise Exception.Create('Exception non trovata: ' + Obj);
      Exit('CREATE EXCEPTION ' + QuoteIdent(Obj) + ' ' +
        QuoteDDLString(Q.FieldByName('MSG').AsString) + ';' + sLineBreak);
    end;

    if SameText(CategoryName, 'Roles') then
      Exit('CREATE ROLE ' + QuoteIdent(Obj) + ';' + sLineBreak);

    raise Exception.Create('DDL non disponibile per la categoria: ' + CategoryName);
  finally
    Q.Free;
  end;
end;

function TFrmMain.QuoteCmdParam(const AValue: string): string;
begin
  Result := '"' + StringReplace(AValue, '"', '\"', [rfReplaceAll]) + '"';
end;

function TFrmMain.DetectFirebirdClientPath: string;
var
  Candidate: string;
  Files: TArray<string>;
begin
  Result := '';

  Candidate := 'C:\Program Files\Firebird\Firebird_5_0\fbclient.dll';
  if TFile.Exists(Candidate) then
    Exit(Candidate);

  Candidate := 'C:\Program Files\Firebird\Firebird_4_0\fbclient.dll';
  if TFile.Exists(Candidate) then
    Exit(Candidate);

  Candidate := 'C:\Program Files\Firebird\Firebird_3_0\fbclient.dll';
  if TFile.Exists(Candidate) then
    Exit(Candidate);

  Candidate := 'C:\Program Files\Firebird';
  if TDirectory.Exists(Candidate) then
  begin
    try
      Files := TDirectory.GetFiles(Candidate, 'fbclient.dll', TSearchOption.soAllDirectories);
      if Length(Files) > 0 then
        Exit(Files[0]);
    except
      // L'utente potra' configurare manualmente il percorso.
    end;
  end;
end;

function TFrmMain.ConfigureFirebirdClient(ForceSetup: Boolean = False): Boolean;
var
  Ini: TIniFile;
  IniPath, ClientLibPath: string;
begin
  Result := False;
  IniPath := ChangeFileExt(Application.ExeName, '.ini');
  Ini := TIniFile.Create(IniPath);
  try
    ClientLibPath := Trim(Ini.ReadString('FIREBIRD', 'ClientLibrary', ''));
    if (ClientLibPath = '') or (not TFile.Exists(ClientLibPath)) then
      ClientLibPath := DetectFirebirdClientPath;

    if ForceSetup or (ClientLibPath = '') or (not TFile.Exists(ClientLibPath)) then
    begin
      if not TFrmSetup.ExecuteSetup(Self, ClientLibPath) then
      begin
        StatusBar.SimpleText := 'Configura fbclient.dll da Servizi -> Setup Firebird.';
        Exit(False);
      end;
    end;

    if not TFile.Exists(ClientLibPath) then
    begin
      StatusBar.SimpleText := 'fbclient.dll non configurata.';
      Exit(False);
    end;

    FDPhysFBDriverLink1.VendorLib := ClientLibPath;
    Ini.WriteString('FIREBIRD', 'ClientLibrary', ClientLibPath);
    StatusBar.SimpleText := 'Client Firebird: ' + ClientLibPath;
    Result := True;
  finally
    Ini.Free;
  end;
end;

function TFrmMain.FindBundledFirebirdOldTool(const ToolName: string): string;
var
  Candidate, BaseDir: string;

  function TryBaseDir(const ABaseDir: string): Boolean;
  begin
    Result := False;
    if Trim(ABaseDir) = '' then
      Exit;

    Candidate := TPath.Combine(ABaseDir, TPath.Combine('FBOLD64_MIGRATE', ToolName));
    if TFile.Exists(Candidate) then
      Exit(True);

    Candidate := TPath.Combine(ABaseDir, TPath.Combine('FBOLD64\bin', ToolName));
    if TFile.Exists(Candidate) then
      Exit(True);

    Candidate := TPath.Combine(ABaseDir, TPath.Combine('FBOLD32\bin', ToolName));
    if TFile.Exists(Candidate) then
      Exit(True);
  end;
begin
  Result := '';

  Candidate := TPath.Combine(ExtractFilePath(Application.ExeName),
    TPath.Combine('FBOLD64_MIGRATE', ToolName));
  if TFile.Exists(Candidate) then
    Exit(Candidate);

  Candidate := TPath.Combine(ExtractFilePath(ParamStr(0)),
    TPath.Combine('FBOLD64_MIGRATE', ToolName));
  if TFile.Exists(Candidate) then
    Exit(Candidate);

  Candidate := TPath.Combine(GetCurrentDir,
    TPath.Combine('FBOLD64_MIGRATE', ToolName));
  if TFile.Exists(Candidate) then
    Exit(Candidate);

  BaseDir := IncludeTrailingPathDelimiter(ExtractFilePath(Application.ExeName));
  if TryBaseDir(BaseDir) then
    Exit(Candidate);

  BaseDir := IncludeTrailingPathDelimiter(TPath.GetFullPath(TPath.Combine(BaseDir, '..')));
  if TryBaseDir(BaseDir) then
    Exit(Candidate);

  BaseDir := IncludeTrailingPathDelimiter(TPath.GetFullPath(TPath.Combine(BaseDir, '..')));
  if TryBaseDir(BaseDir) then
    Exit(Candidate);

  if TryBaseDir(IncludeTrailingPathDelimiter(GetCurrentDir)) then
    Exit(Candidate);
end;

function TFrmMain.BundledFirebirdOldRoot: string;
var
  ToolPath, ToolDir: string;
begin
  Result := '';
  ToolPath := FindBundledFirebirdOldTool('gbak.exe');
  if ToolPath = '' then
    Exit;

  ToolDir := IncludeTrailingPathDelimiter(ExtractFilePath(ToolPath));
  if TFile.Exists(TPath.Combine(ToolDir, 'firebird.conf')) then
    Exit(ToolDir);

  Result := IncludeTrailingPathDelimiter(TPath.GetFullPath(TPath.Combine(ToolDir, '..')));
end;

function TFrmMain.ValidateBundledFirebirdOldRuntime(out ErrorMessage: string): Boolean;
var
  RootDir, BinDir, IntlDir: string;
  Missing: TStringList;
  EmbeddedMode: Boolean;
begin
  ErrorMessage := '';
  Missing := TStringList.Create;
  try
    RootDir := BundledFirebirdOldRoot;
    if RootDir = '' then
    begin
      ErrorMessage := 'Non trovo i tool Firebird 2.5 in C:\FBManager\FBOLD64\bin.';
      Exit(False);
    end;

    BinDir := TPath.Combine(RootDir, 'bin');
    IntlDir := TPath.Combine(RootDir, 'intl');
    EmbeddedMode := TFile.Exists(TPath.Combine(RootDir, 'fbembed.dll')) or
      TFile.Exists(TPath.Combine(RootDir, 'fbclient.dll'));

    if not TFile.Exists(TPath.Combine(RootDir, 'gbak.exe')) and
       not TFile.Exists(TPath.Combine(BinDir, 'gbak.exe')) then
      Missing.Add(TPath.Combine(RootDir, 'gbak.exe'));
    if not EmbeddedMode and not TFile.Exists(TPath.Combine(BinDir, 'fbserver.exe')) then
      Missing.Add(TPath.Combine(BinDir, 'fbserver.exe'));
    if not EmbeddedMode then
      Missing.Add(TPath.Combine(RootDir, 'fbembed.dll oppure fbclient.dll embedded'));
    if not TFile.Exists(TPath.Combine(RootDir, 'firebird.msg')) then
      Missing.Add(TPath.Combine(RootDir, 'firebird.msg'));
    if not TFile.Exists(TPath.Combine(RootDir, 'firebird.conf')) then
      Missing.Add(TPath.Combine(RootDir, 'firebird.conf'));
    if (not EmbeddedMode) and (not TFile.Exists(TPath.Combine(RootDir, 'security2.fdb'))) then
      Missing.Add(TPath.Combine(RootDir, 'security2.fdb'));
    if not TDirectory.Exists(IntlDir) then
      Missing.Add(IntlDir);

    Result := Missing.Count = 0;
    if not Result then
      ErrorMessage :=
        'La cartella Firebird 2.5 legacy e'' incompleta.' + sLineBreak +
        'Per backup/migrazione non basta la cartella bin.' + sLineBreak +
        'Copia tutta la cartella Firebird 2.5.9 in C:\FBManager\FBOLD64, includendo almeno:' +
        sLineBreak + Missing.Text;
  finally
    Missing.Free;
  end;
end;

function TFrmMain.IsUnsupportedODSMessage(const Msg: string): Boolean;
var
  LMsg: string;
begin
  LMsg := LowerCase(Msg);
  Result := (Pos('unsupported on-disk structure', LMsg) > 0) or
            ((Pos('wrong ods', LMsg) > 0) or (Pos('ods version', LMsg) > 0)) or
            ((Pos('found 11', LMsg) > 0) and (Pos('support 13', LMsg) > 0));
end;

function TFrmMain.IsInvalidDatabaseMessage(const Msg: string): Boolean;
var
  LMsg: string;
begin
  LMsg := LowerCase(Msg);
  Result := (Pos('is not a valid database', LMsg) > 0) or
            (Pos('not a valid database', LMsg) > 0);
end;

function TFrmMain.DescribeLegacyBackupFailure(const OutputText,
  SourceFile: string): string;
begin
  if IsUnsupportedODSMessage(OutputText) then
    Exit('Il file sorgente non e'' leggibile da gbak 2.5 per formato/ODS non supportato.' +
      sLineBreak + 'File sorgente: ' + SourceFile);

  if IsInvalidDatabaseMessage(OutputText) then
    Exit('Il file sorgente non e'' leggibile da gbak 2.5: Firebird lo considera non valido.' +
      sLineBreak + 'Il file potrebbe essere corrotto oppure non essere un database Firebird 2.5 standard.' +
      sLineBreak + 'File sorgente: ' + SourceFile);

  Exit('Backup legacy non riuscito. Verifica leggibilita'' e accesso al file sorgente.' +
    sLineBreak + 'File sorgente: ' + SourceFile);
end;

function TFrmMain.FindGbakPath: string;
var
  Candidate: string;
  Files: TArray<string>;
  FileName: string;
begin
  Result := '';

  if Trim(FDPhysFBDriverLink1.VendorLib) <> '' then
  begin
    Candidate := TPath.Combine(ExtractFilePath(FDPhysFBDriverLink1.VendorLib), 'gbak.exe');
    if TFile.Exists(Candidate) then
      Exit(Candidate);
  end;

  Candidate := 'C:\Program Files\Firebird';
  if TDirectory.Exists(Candidate) then
  begin
    try
      Files := TDirectory.GetFiles(Candidate, 'gbak.exe', TSearchOption.soAllDirectories);
      for FileName in Files do
        Exit(FileName);
    except
      // Se Windows blocca una sottocartella, l'utente potra' selezionare gbak.exe.
    end;
  end;

  Candidate := 'C:\Program Files (x86)\Firebird';
  if TDirectory.Exists(Candidate) then
  begin
    try
      Files := TDirectory.GetFiles(Candidate, 'gbak.exe', TSearchOption.soAllDirectories);
      for FileName in Files do
        Exit(FileName);
    except
      // Se Windows blocca una sottocartella, l'utente potra' selezionare gbak.exe.
    end;
  end;
end;

function TFrmMain.ExecuteProcessAndWait(const CommandLine: string;
  var ExitCode: Cardinal): Boolean;
var
  StartupInfo: TStartupInfo;
  ProcessInfo: TProcessInformation;
  Cmd: string;
begin
  Result := False;
  ExitCode := Cardinal(-1);
  ZeroMemory(@StartupInfo, SizeOf(StartupInfo));
  ZeroMemory(@ProcessInfo, SizeOf(ProcessInfo));
  StartupInfo.cb := SizeOf(StartupInfo);
  StartupInfo.dwFlags := STARTF_USESHOWWINDOW;
  StartupInfo.wShowWindow := SW_HIDE;

  Cmd := CommandLine;
  if CreateProcess(nil, PChar(Cmd), nil, nil, False, CREATE_NO_WINDOW, nil, nil,
    StartupInfo, ProcessInfo) then
  begin
    try
      WaitForSingleObject(ProcessInfo.hProcess, INFINITE);
      GetExitCodeProcess(ProcessInfo.hProcess, ExitCode);
      Result := True;
    finally
      CloseHandle(ProcessInfo.hThread);
      CloseHandle(ProcessInfo.hProcess);
    end;
  end;
end;

function TFrmMain.ExecuteProcessAndCapture(const CommandLine: string;
  var ExitCode: Cardinal; out OutputText: string): Boolean;
var
  StartupInfo: TStartupInfo;
  ProcessInfo: TProcessInformation;
  Security: TSecurityAttributes;
  ReadPipe, WritePipe: THandle;
  Cmd: string;
  Buffer: array[0..4095] of AnsiChar;
  BytesRead, BytesAvailable: DWORD;
  WaitResult: DWORD;
  Part: AnsiString;

  procedure DrainPipe;
  begin
    while PeekNamedPipe(ReadPipe, nil, 0, nil, @BytesAvailable, nil) and
      (BytesAvailable > 0) do
    begin
      if not ReadFile(ReadPipe, Buffer, SizeOf(Buffer), BytesRead, nil) or
        (BytesRead = 0) then
        Break;
      SetString(Part, Buffer, BytesRead);
      OutputText := OutputText + string(Part);
    end;
  end;

begin
  Result := False;
  ExitCode := Cardinal(-1);
  OutputText := '';
  ReadPipe := 0;
  WritePipe := 0;

  ZeroMemory(@Security, SizeOf(Security));
  Security.nLength := SizeOf(Security);
  Security.bInheritHandle := True;

  if not CreatePipe(ReadPipe, WritePipe, @Security, 0) then
    Exit;
  try
    SetHandleInformation(ReadPipe, HANDLE_FLAG_INHERIT, 0);

    ZeroMemory(@StartupInfo, SizeOf(StartupInfo));
    ZeroMemory(@ProcessInfo, SizeOf(ProcessInfo));
    StartupInfo.cb := SizeOf(StartupInfo);
    StartupInfo.dwFlags := STARTF_USESHOWWINDOW or STARTF_USESTDHANDLES;
    StartupInfo.wShowWindow := SW_HIDE;
    StartupInfo.hStdOutput := WritePipe;
    StartupInfo.hStdError := WritePipe;

    Cmd := CommandLine;
    if CreateProcess(nil, PChar(Cmd), nil, nil, True, CREATE_NO_WINDOW, nil, nil,
      StartupInfo, ProcessInfo) then
    begin
      CloseHandle(WritePipe);
      WritePipe := 0;
      try
        repeat
          DrainPipe;
          WaitResult := WaitForSingleObject(ProcessInfo.hProcess, 50);
        until WaitResult <> WAIT_TIMEOUT;

        DrainPipe;
        GetExitCodeProcess(ProcessInfo.hProcess, ExitCode);
        Result := True;
      finally
        CloseHandle(ProcessInfo.hThread);
        CloseHandle(ProcessInfo.hProcess);
      end;
    end;
  finally
    if WritePipe <> 0 then
      CloseHandle(WritePipe);
    if ReadPipe <> 0 then
      CloseHandle(ReadPipe);
  end;
end;

procedure TFrmMain.EseguiGbak(const Arguments, SuccessMessage: string);
var
  GbakPath: string;
  Dlg: TOpenDialog;
  ExitCode: Cardinal;
  CommandLine: string;
begin
  GbakPath := FindGbakPath;
  if GbakPath = '' then
  begin
    Dlg := TOpenDialog.Create(Self);
    try
      Dlg.Title := 'Seleziona gbak.exe';
      Dlg.Filter := 'gbak.exe|gbak.exe|Eseguibili (*.exe)|*.exe|Tutti i file (*.*)|*.*';
      if not Dlg.Execute then
        Exit;
      GbakPath := Dlg.FileName;
    finally
      Dlg.Free;
    end;
  end;

  Screen.Cursor := crHourGlass;
  try
    CommandLine := QuoteCmdParam(GbakPath) + ' ' + Arguments;
    if not ExecuteProcessAndWait(CommandLine, ExitCode) then
      raise Exception.Create('Impossibile avviare gbak.exe.');

    if ExitCode <> 0 then
      raise Exception.Create('gbak ha terminato con codice errore ' + IntToStr(ExitCode) + '.');
  finally
    Screen.Cursor := crDefault;
  end;

  ShowMessage(SuccessMessage);
end;

function TFrmMain.MigraDatabaseLegacyFirebird(const SourceDatabasePath: string = ''): Boolean;
var
  OpenDlg: TOpenDialog;
  SaveDlg: TSaveDialog;
  ToolDlg: TOpenDialog;
  SourceFile, RestoreFile, BackupFile, BackupDir: string;
  LegacyGbakPath, ModernGbakPath, LegacyConnectString, RestoreMode: string;
  RuntimeError: string;
  CommandLine: string;
  ExitCode: Cardinal;
  LegacyOutput, ModernOutput, LogFile: string;
  SourceWasConnected: Boolean;

  function LastOutput(const AText: string): string;
  const
    MaxLen = 3500;
  begin
    Result := Trim(AText);
    if Length(Result) > MaxLen then
      Result := '...' + Copy(Result, Length(Result) - MaxLen + 1, MaxLen);
  end;

  procedure SaveMigrationLog(const StageName, OutputText: string);
  var
    SL: TStringList;
  begin
    if LogFile = '' then
      Exit;

    SL := TStringList.Create;
    try
      if TFile.Exists(LogFile) then
        SL.LoadFromFile(LogFile);
      SL.Add('[' + FormatDateTime('yyyy-mm-dd hh:nn:ss', Now) + '] ' + StageName);
      SL.Add('File sorgente: ' + SourceFile);
      if BackupFile <> '' then
        SL.Add('Backup intermedio: ' + BackupFile);
      if RestoreFile <> '' then
        SL.Add('Database destinazione: ' + RestoreFile);
      SL.Add('Comando:');
      SL.Add(CommandLine);
      SL.Add('ExitCode: ' + IntToStr(ExitCode));
      SL.Add('Output:');
      SL.Add(OutputText);
      SL.Add('');
      SL.SaveToFile(LogFile, TEncoding.UTF8);
    finally
      SL.Free;
    end;
  end;
begin
  Result := False;
  SourceWasConnected := False;
  SourceFile := Trim(SourceDatabasePath).Replace('"', '');

  if SourceFile = '' then
  begin
    OpenDlg := TOpenDialog.Create(Self);
    try
      OpenDlg.Title := 'Seleziona database Firebird 2.5 da migrare';
      OpenDlg.Filter := 'Database Firebird (*.fdb;*.gdb)|*.fdb;*.gdb|Tutti i file (*.*)|*.*';
      if not OpenDlg.Execute then
        Exit;
      SourceFile := OpenDlg.FileName;
    finally
      OpenDlg.Free;
    end;
  end;

  if not TFile.Exists(SourceFile) then
  begin
    ShowMessage('Database sorgente non trovato:' + sLineBreak + SourceFile);
    Exit;
  end;

  LegacyGbakPath := FindBundledFirebirdOldTool('gbak.exe');
  if LegacyGbakPath = '' then
  begin
    MessageDlg('Non trovo gbak.exe legacy.' + sLineBreak +
      'Metti Firebird 2.5.9 in:' + sLineBreak +
      'C:\FBManager\FBOLD64\bin' + sLineBreak +
      'oppure C:\FBManager\FBOLD32\bin',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  if not ValidateBundledFirebirdOldRuntime(RuntimeError) then
  begin
    MessageDlg(RuntimeError, mtWarning, [mbOK], 0);
    Exit;
  end;

  ModernGbakPath := FindGbakPath;
  if ModernGbakPath = '' then
  begin
    ToolDlg := TOpenDialog.Create(Self);
    try
      ToolDlg.Title := 'Seleziona gbak.exe Firebird moderno';
      ToolDlg.Filter := 'gbak.exe|gbak.exe|Eseguibili (*.exe)|*.exe|Tutti i file (*.*)|*.*';
      if not ToolDlg.Execute then
        Exit;
      ModernGbakPath := ToolDlg.FileName;
    finally
      ToolDlg.Free;
    end;
  end;

  RestoreFile := TPath.Combine(ExtractFilePath(SourceFile),
    TPath.GetFileNameWithoutExtension(SourceFile) + '_FB4.fdb');
  SaveDlg := TSaveDialog.Create(Self);
  try
    SaveDlg.Title := 'Salva database migrato';
    SaveDlg.Filter := 'Database Firebird moderno (*.fdb)|*.fdb|Tutti i file (*.*)|*.*';
    SaveDlg.DefaultExt := 'fdb';
    SaveDlg.FileName := RestoreFile;
    if not SaveDlg.Execute then
      Exit;
    RestoreFile := SaveDlg.FileName;
  finally
    SaveDlg.Free;
  end;

  if SameText(ExpandFileName(SourceFile), ExpandFileName(RestoreFile)) then
  begin
    MessageDlg('Il database migrato deve essere salvato in un file diverso dall''originale.' +
      sLineBreak + 'L''originale Firebird 2.5 non verra'' sovrascritto.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  RestoreMode := '-c';
  if TFile.Exists(RestoreFile) then
  begin
    if MessageDlg('Il database di destinazione esiste gia''.' + sLineBreak +
      'Vuoi sostituirlo con il database migrato?',
      mtWarning, [mbYes, mbNo], 0) <> mrYes then
      Exit;
    RestoreMode := '-rep';
  end;

  if MessageDlg('Migrare il database Firebird legacy?' + sLineBreak + sLineBreak +
    'Origine:' + sLineBreak + SourceFile + sLineBreak + sLineBreak +
    'Gbak legacy:' + sLineBreak + LegacyGbakPath + sLineBreak + sLineBreak +
    'Destinazione:' + sLineBreak + RestoreFile + sLineBreak + sLineBreak +
    'L''originale non verra'' modificato.',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  BackupDir := TPath.Combine(ExtractFilePath(Application.ExeName), 'MigrationBackups');
  if not TDirectory.Exists(BackupDir) then
    TDirectory.CreateDirectory(BackupDir);

  BackupFile := TPath.Combine(BackupDir,
    TPath.GetFileNameWithoutExtension(SourceFile) + '_' +
    FormatDateTime('yyyymmdd_hhnnss', Now) + '.fbk');
  LogFile := ChangeFileExt(BackupFile, '.log');

  Screen.Cursor := crHourGlass;
  try
    SourceWasConnected := ConnectionForDatabasePath(SourceFile) <> nil;
    if SourceWasConnected then
    begin
      StatusBar.SimpleText := 'Migrazione: chiusura connessione al database sorgente...';
      Application.ProcessMessages;
      DisconnectDatabasePath(SourceFile);
    end;

    StatusBar.SimpleText := 'Migrazione: preparazione backup del database legacy...';
    Application.ProcessMessages;
    LegacyConnectString := SourceFile;

    StatusBar.SimpleText := 'Migrazione: backup con Firebird 2.5...';
    Application.ProcessMessages;

    CommandLine := QuoteCmdParam(LegacyGbakPath) +
      ' -b -v -user ' + QuoteCmdParam(Trim(txtUser.Text)) +
      ' -password ' + QuoteCmdParam(txtPassword.Text) + ' ' +
      QuoteCmdParam(LegacyConnectString) + ' ' + QuoteCmdParam(BackupFile);
    if not ExecuteProcessAndCapture(CommandLine, ExitCode, LegacyOutput) then
      raise Exception.Create('Impossibile avviare gbak legacy.');
    SaveMigrationLog('Backup legacy Firebird 2.5', LegacyOutput);
    if ExitCode <> 0 then
      raise Exception.Create(DescribeLegacyBackupFailure(LegacyOutput, SourceFile) +
        sLineBreak + 'Codice errore: ' + IntToStr(ExitCode) + sLineBreak + sLineBreak +
        LastOutput(LegacyOutput) + sLineBreak + sLineBreak +
        'Log salvato in:' + sLineBreak + LogFile);

    StatusBar.SimpleText := 'Migrazione: restore con Firebird moderno...';
    Application.ProcessMessages;

    CommandLine := QuoteCmdParam(ModernGbakPath) + ' ' + RestoreMode +
      ' -v -user ' + QuoteCmdParam(Trim(txtUser.Text)) +
      ' -password ' + QuoteCmdParam(txtPassword.Text) + ' ' +
      QuoteCmdParam(BackupFile) + ' ' + QuoteCmdParam(RestoreFile);
    if not ExecuteProcessAndCapture(CommandLine, ExitCode, ModernOutput) then
      raise Exception.Create('Impossibile avviare gbak moderno.');
    SaveMigrationLog('Restore Firebird moderno', ModernOutput);
    if ExitCode <> 0 then
      raise Exception.Create('Restore moderno non riuscito.' + sLineBreak +
        'Codice errore: ' + IntToStr(ExitCode) + sLineBreak + sLineBreak +
        LastOutput(ModernOutput) + sLineBreak + sLineBreak +
        'Log salvato in:' + sLineBreak + LogFile);

    SalvaDatabaseSuFile(RestoreFile);
    InizializzaAlbero;
    StatusBar.SimpleText := 'Migrazione completata: ' + ExtractFileName(RestoreFile);
    Result := True;
  finally
    Screen.Cursor := crDefault;
  end;

  if MessageDlg('Migrazione completata.' + sLineBreak + sLineBreak +
    'Database migrato:' + sLineBreak + RestoreFile + sLineBreak + sLineBreak +
    'Backup intermedio conservato:' + sLineBreak + BackupFile + sLineBreak + sLineBreak +
    'Log migrazione:' + sLineBreak + LogFile + sLineBreak + sLineBreak +
    'Vuoi aprire ora il database migrato?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    txtDatabase.Text := RestoreFile;
    ConnectDatabasePath(RestoreFile);
  end;
end;

procedure TFrmMain.menuMigraLegacyDBClick(Sender: TObject);
begin
  try
    MigraDatabaseLegacyFirebird('');
  except
    on E: Exception do
      MessageDlg('Errore durante la migrazione:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuSvuotaTabellaClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := tvObjects.Selected;
  if not IsObjectNodeInCategory(Node, 'Tables') then
  begin
    ShowMessage('Seleziona prima una tabella dall''albero.');
    Exit;
  end;

  try
    DeleteAllRowsFromTable(Node.Text);
  except
    on E: Exception do
      MessageDlg('Errore durante la cancellazione dati tabella:' + sLineBreak +
        E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuSvuotaDatabaseClick(Sender: TObject);
begin
  try
    DeleteAllRowsFromAllTables;
  except
    on E: Exception do
      MessageDlg('Errore durante la cancellazione dati del database:' + sLineBreak +
        E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuCompattaDatabaseClick(Sender: TObject);
begin
  try
    CompattaDatabaseConnesso;
  except
    on E: Exception do
      MessageDlg('Errore durante la compattazione del database:' + sLineBreak +
        E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuCercaNelCampoClick(Sender: TObject);
begin
  try
    CercaNelCampoSelezionato;
  except
    on E: Exception do
      MessageDlg('Errore durante la ricerca nel campo:' + sLineBreak +
        E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuRimuoviFiltroCampoClick(Sender: TObject);
begin
  try
    RimuoviFiltroCampo;
  except
    on E: Exception do
      MessageDlg('Errore durante la rimozione del filtro:' + sLineBreak +
        E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuSetupFirebirdClick(Sender: TObject);
begin
  if ConfigureFirebirdClient(True) then
    ShowMessage('Percorso Firebird salvato:' + sLineBreak + FDPhysFBDriverLink1.VendorLib);
end;

procedure TFrmMain.menuBackupDBClick(Sender: TObject);
var
  Dlg: TSaveDialog;
  BackupFile: string;
begin
  if not FDConn.Connected then
  begin
    ShowMessage('Connetti prima il database da salvare.');
    Exit;
  end;

  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.Title := 'Backup database Firebird';
    Dlg.Filter := 'Backup Firebird (*.fbk)|*.fbk|Tutti i file (*.*)|*.*';
    Dlg.DefaultExt := 'fbk';
    Dlg.FileName := ChangeFileExt(ExtractFileName(FDConn.Params.Database), '.fbk');
    if not Dlg.Execute then
      Exit;
    BackupFile := Dlg.FileName;
  finally
    Dlg.Free;
  end;

  try
    EseguiGbak('-b -v -user ' + QuoteCmdParam(Trim(txtUser.Text)) +
      ' -password ' + QuoteCmdParam(txtPassword.Text) + ' ' +
      QuoteCmdParam(FDConn.Params.Database) + ' ' + QuoteCmdParam(BackupFile),
      'Backup completato:' + sLineBreak + BackupFile);
  except
    on E: Exception do
      MessageDlg('Errore durante il backup:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuRipristinaDBClick(Sender: TObject);
var
  OpenDlg: TOpenDialog;
  SaveDlg: TSaveDialog;
  BackupFile, RestoreFile, RestoreMode: string;
begin
  OpenDlg := TOpenDialog.Create(Self);
  try
    OpenDlg.Title := 'Seleziona backup Firebird';
    OpenDlg.Filter := 'Backup Firebird (*.fbk)|*.fbk|Tutti i file (*.*)|*.*';
    if not OpenDlg.Execute then
      Exit;
    BackupFile := OpenDlg.FileName;
  finally
    OpenDlg.Free;
  end;

  SaveDlg := TSaveDialog.Create(Self);
  try
    SaveDlg.Title := 'Ripristina database Firebird';
    SaveDlg.Filter := 'Database Firebird (*.fdb)|*.fdb|Database Firebird legacy (*.gdb)|*.gdb|Tutti i file (*.*)|*.*';
    SaveDlg.DefaultExt := 'fdb';
    SaveDlg.FileName := ChangeFileExt(ExtractFileName(BackupFile), '.fdb');
    if not SaveDlg.Execute then
      Exit;
    RestoreFile := SaveDlg.FileName;
  finally
    SaveDlg.Free;
  end;

  if FDConn.Connected and SameText(ExpandFileName(FDConn.Params.Database),
    ExpandFileName(RestoreFile)) then
  begin
    MessageDlg('Il database di destinazione e'' quello attualmente connesso.' +
      sLineBreak + 'Disconnettilo prima di ripristinarlo sopra se vuoi sostituirlo.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  RestoreMode := '-c';
  if TFile.Exists(RestoreFile) then
  begin
    if MessageDlg('Il file esiste gia''. Sostituirlo con il database ripristinato?',
      mtWarning, [mbYes, mbNo], 0) <> mrYes then
      Exit;
    RestoreMode := '-rep';
  end;

  try
    EseguiGbak(RestoreMode + ' -v -user ' + QuoteCmdParam(Trim(txtUser.Text)) +
      ' -password ' + QuoteCmdParam(txtPassword.Text) + ' ' +
      QuoteCmdParam(BackupFile) + ' ' + QuoteCmdParam(RestoreFile),
      'Ripristino completato:' + sLineBreak + RestoreFile);
  except
    on E: Exception do
      MessageDlg('Errore durante il ripristino:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.menuEseguiDDLClick(Sender: TObject);
var
  Dlg: TOpenDialog;
  ScriptText: string;
begin
  if not FDConn.Connected then
  begin
    ShowMessage('Connetti prima il database su cui eseguire il DDL.');
    Exit;
  end;

  Dlg := TOpenDialog.Create(Self);
  try
    Dlg.Title := 'Esegui DDL da file';
    Dlg.Filter := 'Script SQL o testo (*.sql;*.txt)|*.sql;*.txt|Tutti i file (*.*)|*.*';
    if not Dlg.Execute then
      Exit;

    if MessageDlg(
      'Eseguire lo script DDL sul database connesso?' + sLineBreak + sLineBreak +
      FDConn.Params.Database + sLineBreak + sLineBreak +
      'Consiglio: fai un backup prima di applicare script strutturali.',
      mtWarning, [mbYes, mbNo], 0) <> mrYes then
      Exit;

    ScriptText := TFile.ReadAllText(Dlg.FileName, TEncoding.UTF8);
    EseguiDDLScript(ScriptText);
  except
    on E: Exception do
      MessageDlg('Errore durante esecuzione DDL:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
  end;
  Dlg.Free;
end;




//---------------------------------------------------------

procedure TFrmMain.AdattaColonneGridMain;
var
  Col: TColumn;
  i, FieldIndex, RowCount, TextWidth: Integer;
  MaxWidths: TArray<Integer>;
  Canvas: TCanvas;
  Bookmark: TBookmark;
  HasBookmark: Boolean;
const
  MaxRowsToMeasure = 200;
begin
  if (dbgDati = nil) or (qryDati = nil) or (not qryDati.Active) then
    Exit;

  if (dbgDati.DataSource = nil) or (dbgDati.DataSource.DataSet <> qryDati) then
    Exit;

  if (qryDati.FieldCount = 0) or (dbgDati.Columns.Count = 0) then
    Exit;

  Canvas := dbgDati.Canvas;
  Canvas.Font := dbgDati.Font;
  SetLength(MaxWidths, qryDati.FieldCount);

  for i := 0 to dbgDati.Columns.Count - 1 do
  begin
    Col := dbgDati.Columns[i];
    if Col.Field <> nil then
      MaxWidths[Col.Field.Index] := Canvas.TextWidth(Col.Title.Caption) + 18;
  end;

  Bookmark := nil;
  HasBookmark := not qryDati.IsEmpty;
  if HasBookmark then
    Bookmark := qryDati.GetBookmark;

  qryDati.DisableControls;
  dbgDati.Columns.BeginUpdate;
  try
    RowCount := 0;
    if not qryDati.IsEmpty then
    begin
      qryDati.First;
      while (not qryDati.Eof) and (RowCount < MaxRowsToMeasure) do
      begin
        for i := 0 to dbgDati.Columns.Count - 1 do
        begin
          Col := dbgDati.Columns[i];
          if (Col.Field <> nil) and (not Col.Field.IsBlob) then
          begin
            FieldIndex := Col.Field.Index;
            TextWidth := Canvas.TextWidth(Col.Field.DisplayText) + 18;
            if TextWidth > MaxWidths[FieldIndex] then
              MaxWidths[FieldIndex] := TextWidth;
          end;
        end;
        Inc(RowCount);
        qryDati.Next;
      end;
    end;

    for i := 0 to dbgDati.Columns.Count - 1 do
    begin
      Col := dbgDati.Columns[i];
      if Col.Field = nil then
        Continue;

      TextWidth := MaxWidths[Col.Field.Index];
      if TextWidth < 30 then
        TextWidth := 30;
      if TextWidth > 260 then
        TextWidth := 260;

      Col.Width := TextWidth;
    end;
  finally
    dbgDati.Columns.EndUpdate;
    if HasBookmark then
    begin
      if qryDati.BookmarkValid(Bookmark) then
        qryDati.GotoBookmark(Bookmark);
      qryDati.FreeBookmark(Bookmark);
    end;
    qryDati.EnableControls;
  end;
end;

procedure TFrmMain.qryDatiAfterOpen(DataSet: TDataSet);
begin
  AdattaColonneGridMain;
end;


procedure TFrmMain.ConfiguraQueryDatiPerTabella(const TableName: string);
var
  QMeta: TFDQuery;
  IdentityFields: TStringList;
  KeyFields: TStringList;
  FieldName: string;
  GeneratorName: string;
  F: TField;
  SupportsIdentity: Boolean;
begin
  qryDati.UpdateOptions.AutoIncFields := '';
  qryDati.UpdateOptions.KeyFields := '';
  qryDati.UpdateOptions.CheckRequired := True;
  qryDati.UpdateOptions.GeneratorName := '';
  qryDati.UpdateOptions.FetchGeneratorsPoint := gpNone;

  QMeta := TFDQuery.Create(nil);
  IdentityFields := TStringList.Create;
  KeyFields := TStringList.Create;
  try
    if qryDati.Connection <> nil then
      QMeta.Connection := qryDati.Connection
    else
      QMeta.Connection := FDConn;
    SupportsIdentity := not IsReadOnlyConnection(QMeta.Connection);
    QMeta.SQL.Text :=
      'SELECT ' +
      '  TRIM(rf.RDB$FIELD_NAME) AS FIELD_NAME, ';
    if SupportsIdentity then
      QMeta.SQL.Text := QMeta.SQL.Text +
        '  rf.RDB$IDENTITY_TYPE AS IDENTITY_TYPE, ' +
        '  TRIM(rf.RDB$GENERATOR_NAME) AS GENERATOR_NAME, '
    else
      QMeta.SQL.Text := QMeta.SQL.Text +
        '  CAST(NULL AS INTEGER) AS IDENTITY_TYPE, ' +
        '  CAST(NULL AS VARCHAR(31)) AS GENERATOR_NAME, ';
    QMeta.SQL.Text := QMeta.SQL.Text +
      '  (SELECT FIRST 1 1 FROM RDB$RELATION_CONSTRAINTS rc ' +
      '   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME ' +
      '   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME ' +
      '   AND rc.RDB$CONSTRAINT_TYPE = ''PRIMARY KEY'' ' +
      '   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS IS_PK ' +
      'FROM RDB$RELATION_FIELDS rf ' +
      'WHERE rf.RDB$RELATION_NAME = :TAB ' +
      'ORDER BY rf.RDB$FIELD_POSITION';
    QMeta.ParamByName('TAB').AsString := UpperCase(Trim(TableName));
    QMeta.Open;

    while not QMeta.Eof do
    begin
      FieldName := Trim(QMeta.FieldByName('FIELD_NAME').AsString);

      if not QMeta.FieldByName('IDENTITY_TYPE').IsNull then
      begin
        IdentityFields.Add(FieldName);
        if qryDati.UpdateOptions.GeneratorName = '' then
        begin
          GeneratorName := Trim(QMeta.FieldByName('GENERATOR_NAME').AsString);
          if GeneratorName <> '' then
            qryDati.UpdateOptions.GeneratorName := GeneratorName;
        end;
      end;

      if not QMeta.FieldByName('IS_PK').IsNull then
        KeyFields.Add(FieldName);

      QMeta.Next;
    end;

    qryDati.UpdateOptions.AutoIncFields := IdentityFields.CommaText.Replace('"', '');
    qryDati.UpdateOptions.KeyFields := KeyFields.CommaText.Replace('"', '');
    if IdentityFields.Count > 0 then
    begin
      qryDati.UpdateOptions.CheckRequired := False;
      qryDati.UpdateOptions.FetchGeneratorsPoint := gpImmediate;
    end;

    for FieldName in IdentityFields do
    begin
      F := qryDati.FindField(FieldName);
      if F <> nil then
      begin
        F.AutoGenerateValue := arAutoInc;
        F.Required := False;
        F.ReadOnly := True;
        F.ProviderFlags := F.ProviderFlags - [pfInUpdate];
      end;
    end;
  finally
    KeyFields.Free;
    IdentityFields.Free;
    QMeta.Free;
  end;
end;

procedure TFrmMain.OpenCurrentDataObject(const FilterSQL: string = '';
  const FilterValue: string = '');
begin
  if (Trim(FCurrentDataObjectName) = '') or (Trim(FCurrentDataCategory) = '') then
    Exit;

  qryDati.Close;
  if qryDati.Connection = nil then
    qryDati.Connection := FDConn;

  qryDati.SQL.Text := 'SELECT * FROM ' + QuoteIdent(FCurrentDataObjectName);
  if Trim(FilterSQL) <> '' then
    qryDati.SQL.Add('WHERE ' + FilterSQL);

  if SameText(FCurrentDataCategory, 'Tables') then
    ConfiguraQueryDatiPerTabella(FCurrentDataObjectName);

  if Trim(FilterSQL) <> '' then
    qryDati.ParamByName('SEARCH_VALUE').AsString := FilterValue;

  qryDati.Open;

  if SameText(FCurrentDataCategory, 'Tables') then
    ConfiguraQueryDatiPerTabella(FCurrentDataObjectName);

  if StatusBar.Panels.Count > 0 then
  begin
    if Trim(FCurrentDataFilterDescription) <> '' then
      StatusBar.Panels[0].Text := FCurrentDataCategory + ': ' + FCurrentDataObjectName +
        ' (' + IntToStr(qryDati.RecordCount) + ' record, filtro: ' +
        FCurrentDataFilterDescription + ')'
    else
      StatusBar.Panels[0].Text := FCurrentDataCategory + ': ' + FCurrentDataObjectName +
        ' (' + IntToStr(qryDati.RecordCount) + ' record)';
  end
  else
  begin
    if Trim(FCurrentDataFilterDescription) <> '' then
      StatusBar.SimpleText := FCurrentDataCategory + ': ' + FCurrentDataObjectName +
        ' (' + IntToStr(qryDati.RecordCount) + ' record, filtro: ' +
        FCurrentDataFilterDescription + ')'
    else
      StatusBar.SimpleText := FCurrentDataCategory + ': ' + FCurrentDataObjectName +
        ' (' + IntToStr(qryDati.RecordCount) + ' record)';
  end;
end;

procedure TFrmMain.CercaNelCampoSelezionato;
var
  SearchText, FieldName, FilterSQL: string;
  SelField: TField;
begin
  if not qryDati.Active then
  begin
    ShowMessage('Apri prima una tabella nella griglia.');
    Exit;
  end;

  if not SameText(FCurrentDataCategory, 'Tables') then
  begin
    ShowMessage('La ricerca per campo funziona sulle tabelle aperte nella griglia.');
    Exit;
  end;

  if (dbgDati = nil) or (dbgDati.SelectedField = nil) then
  begin
    ShowMessage('Seleziona prima una colonna della griglia.');
    Exit;
  end;

  SelField := dbgDati.SelectedField;
  FieldName := UpperCase(Trim(SelField.FieldName));
  SearchText := '';
  if not InputQuery('Cerca nel campo',
    'Tabella: ' + FCurrentDataObjectName + sLineBreak +
    'Campo: ' + FieldName + sLineBreak + sLineBreak +
    'Valore da cercare:', SearchText) then
    Exit;

  SearchText := Trim(SearchText);
  if SearchText = '' then
  begin
    ShowMessage('Inserisci un valore da cercare.');
    Exit;
  end;

  case SelField.DataType of
    ftString, ftWideString, ftMemo, ftWideMemo:
      FilterSQL := QuoteIdent(FieldName) + ' CONTAINING :SEARCH_VALUE';
    ftBlob:
      FilterSQL := QuoteIdent(FieldName) + ' CONTAINING :SEARCH_VALUE';
  else
    FilterSQL := 'CAST(' + QuoteIdent(FieldName) + ' AS VARCHAR(255)) CONTAINING :SEARCH_VALUE';
  end;

  FCurrentDataFilterDescription := FieldName + ' contiene "' + SearchText + '"';
  OpenCurrentDataObject(FilterSQL, SearchText);
end;

procedure TFrmMain.RimuoviFiltroCampo;
begin
  if not qryDati.Active then
  begin
    ShowMessage('Nessuna tabella aperta nella griglia.');
    Exit;
  end;

  if not SameText(FCurrentDataCategory, 'Tables') then
  begin
    ShowMessage('Nessun filtro applicabile all''oggetto corrente.');
    Exit;
  end;

  FCurrentDataFilterDescription := '';
  OpenCurrentDataObject('', '');
end;


//----------------------------------------

procedure TFrmMain.CopiaTabellaSuAltroDatabase(const NomeTabella: string);
var
  DestPath: string;
begin
  if not SelectConnectedTargetDatabase('Copia tabella', SelectedDatabasePath,
    DestPath) then
    Exit;

  CopiaTabellaSuDatabase(NomeTabella, DestPath);
end;

procedure TFrmMain.CopiaTabellaSuDatabase(const NomeTabella, DestDatabasePath: string);
var
  // --- Connessione destinazione ---
  ConnDest: TFDConnection;

  // --- Query ---
  QStruttura : TFDQuery;  // Legge i metadati dal DB sorgente
  QSorgente  : TFDQuery;  // Legge i dati dal DB sorgente
  QDest      : TFDQuery;  // Inserisce i dati nel DB destinazione

  // --- Costruzione DDL/DML ---
  DDL        : TStringBuilder;
  ColonneSQL : TStringList; // Nomi colonne per la INSERT
  Params     : TStringList; // Placeholder (:COL) per la INSERT

  // --- Variabili di lavoro ---
  NomeTabellaUP : string;
  ColName       : string;
  FieldType     : string;
  FieldLen      : Integer;
  FieldPrec     : Integer;
  FieldScale    : Integer;
  NullFlag      : Integer;
  IdentityType  : Integer;
  IsPK          : Boolean;
  SupportsIdentity: Boolean;
  ColDDL        : string;
  InsertSQL     : string;
  PKFields      : string;
  i             : Integer;
  Contatore     : Integer;
begin
  // -------------------------------------------------------
  // 0. PRECONDIZIONI
  // -------------------------------------------------------
  if not FDConn.Connected then
  begin
    ShowMessage('Nessun database sorgente connesso.');
    Exit;
  end;

  NomeTabellaUP := UpperCase(Trim(NomeTabella));
  if NomeTabellaUP = '' then
  begin
    ShowMessage('Nome tabella non valido.');
    Exit;
  end;

  // -------------------------------------------------------
  // 2. APERTURA CONNESSIONE DI DESTINAZIONE
  // -------------------------------------------------------
  ConnDest := ConnectionForDatabasePath(DestDatabasePath);
  if ConnDest = nil then
  begin
    ShowMessage('Database destinazione non connesso.');
    Exit;
  end;

  if not EnsureCanWriteConnection(ConnDest, 'copiare tabelle e dati nel database destinazione') then
    Exit;

  QStruttura := TFDQuery.Create(nil);
  QSorgente  := TFDQuery.Create(nil);
  QDest      := TFDQuery.Create(nil);
  DDL        := TStringBuilder.Create;
  ColonneSQL := TStringList.Create;
  Params     := TStringList.Create;

  try
    try
      ConnDest.Open;
    except
      on E: Exception do
      begin
        ShowMessage('Impossibile connettersi al DB destinazione:' + sLineBreak + E.Message);
        Exit;
      end;
    end;

    // -------------------------------------------------------
    // 3. LETTURA STRUTTURA DAL DB SORGENTE
    // -------------------------------------------------------
    QStruttura.Connection := FDConn;
    SupportsIdentity := not IsReadOnlyConnection(FDConn);
    QStruttura.SQL.Text :=
      'SELECT ' +
      '  TRIM(rf.RDB$FIELD_NAME)       AS FIELD_NAME, ' +
      '  f.RDB$FIELD_TYPE              AS FIELD_TYPE, ' +
      '  f.RDB$FIELD_SUB_TYPE          AS FIELD_SUB_TYPE, ' +
      '  CASE WHEN f.RDB$CHARACTER_LENGTH > 0 ' +
      '       THEN f.RDB$CHARACTER_LENGTH ' +
      '       ELSE f.RDB$FIELD_LENGTH END AS FIELD_LEN, ' +
      '  f.RDB$FIELD_PRECISION         AS FIELD_PREC, ' +
      '  f.RDB$FIELD_SCALE             AS FIELD_SCALE, ' +
      '  rf.RDB$NULL_FLAG              AS NULL_FLAG, ';
    if SupportsIdentity then
      QStruttura.SQL.Text := QStruttura.SQL.Text +
        '  rf.RDB$IDENTITY_TYPE          AS IDENTITY_TYPE, '
    else
      QStruttura.SQL.Text := QStruttura.SQL.Text +
        '  CAST(NULL AS INTEGER)         AS IDENTITY_TYPE, ';
    QStruttura.SQL.Text := QStruttura.SQL.Text +
      '  (SELECT FIRST 1 1 FROM RDB$RELATION_CONSTRAINTS rc ' +
      '   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME ' +
      '   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME ' +
      '   AND rc.RDB$CONSTRAINT_TYPE = ''PRIMARY KEY'' ' +
      '   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS IS_PK ' +
      'FROM RDB$RELATION_FIELDS rf ' +
      'JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME ' +
      'WHERE rf.RDB$RELATION_NAME = :TAB ' +
      'ORDER BY rf.RDB$FIELD_POSITION';

    QStruttura.ParamByName('TAB').AsString := NomeTabellaUP;
    QStruttura.Open;

    if QStruttura.IsEmpty then
    begin
      ShowMessage('Tabella "' + NomeTabellaUP + '" non trovata nel database sorgente.');
      Exit;
    end;

    // -------------------------------------------------------
    // 4. COSTRUZIONE DDL (CREATE TABLE)
    // -------------------------------------------------------
    DDL.Append('CREATE TABLE ' + NomeTabellaUP + ' (');
    ColonneSQL.Clear;
    Params.Clear;
    IsPK := False;
    ColDDL := '';
    PKFields := '';

    while not QStruttura.Eof do
    begin
      ColName    := QStruttura.FieldByName('FIELD_NAME').AsString;
      FieldType  := MappaTipoFirebird(
                      QStruttura.FieldByName('FIELD_TYPE').AsInteger,
                      QStruttura.FieldByName('FIELD_SUB_TYPE').AsInteger,
                      QStruttura.FieldByName('FIELD_SCALE').AsInteger
                    );
      FieldLen   := QStruttura.FieldByName('FIELD_LEN').AsInteger;
      FieldPrec  := QStruttura.FieldByName('FIELD_PREC').AsInteger;
      FieldScale := Abs(QStruttura.FieldByName('FIELD_SCALE').AsInteger);
      NullFlag   := QStruttura.FieldByName('NULL_FLAG').AsInteger;
      if QStruttura.FieldByName('IDENTITY_TYPE').IsNull then
        IdentityType := -1
      else
        IdentityType := QStruttura.FieldByName('IDENTITY_TYPE').AsInteger;

      // Costruiamo la definizione del singolo campo
      ColDDL := ColName + ' ';

      if (FieldType = 'VARCHAR') or (FieldType = 'CHAR') then
        ColDDL := ColDDL + FieldType + '(' + IntToStr(FieldLen) + ')'
      else if (FieldType = 'NUMERIC') or (FieldType = 'DECIMAL') then
        ColDDL := ColDDL + FieldType + '(' + IntToStr(FieldPrec) + ',' + IntToStr(FieldScale) + ')'
      else
        ColDDL := ColDDL + FieldType;

      if IdentityType = 0 then
        ColDDL := ColDDL + ' GENERATED ALWAYS AS IDENTITY'
      else if IdentityType > 0 then
        ColDDL := ColDDL + ' GENERATED BY DEFAULT AS IDENTITY';

      if NullFlag = 1 then
        ColDDL := ColDDL + ' NOT NULL';

      DDL.Append(sLineBreak + '  ' + ColDDL + ',');

      // Raccogliamo i nomi colonne per INSERT e SELECT
      ColonneSQL.Add(ColName);
      Params.Add(':' + ColName);

      // Verifichiamo se è PK
      if not QStruttura.FieldByName('IS_PK').IsNull then
      begin
        IsPK := True; // segnaliamo che almeno un campo è PK
        if PKFields <> '' then
          PKFields := PKFields + ', ';
        PKFields := PKFields + ColName;
      end;

      QStruttura.Next;
    end;

    if IsPK then
      DDL.Append(sLineBreak + '  CONSTRAINT PK_' + NomeTabellaUP +
                 ' PRIMARY KEY (' + PKFields + ')')
    else
      DDL.Remove(DDL.Length - 1, 1);
    DDL.Append(sLineBreak + ')');

    // -------------------------------------------------------
    // 5. CREAZIONE TABELLA NEL DB DESTINAZIONE
    // -------------------------------------------------------
    try
      ConnDest.ExecSQL(DDL.ToString);
    except
      on E: Exception do
      begin
        // Se la tabella esiste già, chiediamo cosa fare
        if Pos('already exists', LowerCase(E.Message)) > 0 then
        begin
          if MessageDlg('La tabella "' + NomeTabellaUP + '" esiste già nel DB destinazione.' +
                        sLineBreak + 'Vuoi sovrascrivere i dati (APPEND) senza ricrearla?',
                        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
            Exit;
          // Se sì, saltiamo la creazione e andiamo direttamente alla copia dati
        end
        else
        begin
          SalvaDDLConPreview('Errore DDL copia tabella ' + NomeTabellaUP,
            NomeTabellaUP + '_errore_copia.sql',
            'Errore nella creazione della tabella:' + sLineBreak +
            E.Message + sLineBreak + sLineBreak +
            'DDL generato:' + sLineBreak + DDL.ToString);
          Exit;
        end;
      end;
    end;

    // -------------------------------------------------------
    // 6. COPIA DEI DATI
    // -------------------------------------------------------

    // Prepariamo la SELECT sul sorgente
    QSorgente.Connection := FDConn;
    QSorgente.SQL.Text   := 'SELECT * FROM ' + NomeTabellaUP;
    QSorgente.Open;

    if QSorgente.IsEmpty then
    begin
      ShowMessage('Struttura copiata. La tabella sorgente è vuota, nessun dato da trasferire.');
      RefreshDatabaseNode(DestDatabasePath);
      Exit;
    end;

    // Costruiamo la INSERT parametrica
    // INSERT INTO TABELLA (COL1, COL2) VALUES (:COL1, :COL2)
    InsertSQL := 'INSERT INTO ' + NomeTabellaUP +
                 ' (' + ColonneSQL.CommaText.Replace('"', '') + ')' +
                 ' VALUES (' + Params.CommaText.Replace('"', '') + ')';

    QDest.Connection := ConnDest;
    QDest.SQL.Text   := InsertSQL;

    // Usiamo una transazione esplicita per performance
    ConnDest.StartTransaction;
    Contatore := 0;

    try
      while not QSorgente.Eof do
      begin
        // Mappiamo ogni campo del record sorgente nel parametro corrispondente
        for i := 0 to ColonneSQL.Count - 1 do
        begin
          if QSorgente.FieldByName(ColonneSQL[i]).IsNull then
            QDest.ParamByName(ColonneSQL[i]).Clear
          else
            QDest.ParamByName(ColonneSQL[i]).Value :=
              QSorgente.FieldByName(ColonneSQL[i]).Value;
        end;

        QDest.ExecSQL;
        Inc(Contatore);

        // Commit parziale ogni 500 record per non saturare la memoria
        if Contatore mod 500 = 0 then
        begin
          ConnDest.Commit;
          ConnDest.StartTransaction;
          StatusBar.Panels[0].Text := 'Copiati ' + IntToStr(Contatore) + ' record...';
          Application.ProcessMessages; // Aggiorna la UI
        end;

        QSorgente.Next;
      end;

      ConnDest.Commit; // Commit finale

      StatusBar.Panels[0].Text := 'Copia completata.';
      ShowMessage('Operazione completata!' + sLineBreak +
                  'Tabella: ' + NomeTabellaUP + sLineBreak +
                  'Record copiati: ' + IntToStr(Contatore) + sLineBreak +
                  'Destinazione: ' + ExtractFileName(DestDatabasePath));
      RefreshDatabaseNode(DestDatabasePath);

    except
      on E: Exception do
      begin
        ConnDest.Rollback;
        ShowMessage('Errore durante la copia dati. Rollback eseguito.' + sLineBreak + E.Message);
      end;
    end;

  finally
    // -------------------------------------------------------
    // 7. PULIZIA RISORSE (sempre eseguita)
    // -------------------------------------------------------
    Params.Free;
    ColonneSQL.Free;
    DDL.Free;
    QDest.Free;
    QSorgente.Free;
    QStruttura.Free;
  end;
end;


procedure TFrmMain.ConfrontaTabellaConAltroDatabase(const NomeTabella: string);
var
  ConnDest: TFDConnection;
  SrcFields, DestFields, Report: TStringList;
  NomeDBDest, NomeTabellaUP, FieldName, SrcValue, DestValue: string;
  i, DestIndex: Integer;

  procedure LoadFieldSignatures(AConn: TFDConnection; const TableName: string;
    AList: TStringList);
  var
    Q: TFDQuery;
  begin
    AList.Clear;
    Q := TFDQuery.Create(nil);
    try
      Q.Connection := AConn;
      Q.SQL.Text :=
        'SELECT ' +
        '  TRIM(rf.RDB$FIELD_NAME) AS FIELD_NAME, ' +
        '  f.RDB$FIELD_TYPE AS FIELD_TYPE, ' +
        '  f.RDB$FIELD_SUB_TYPE AS FIELD_SUB_TYPE, ' +
        '  CASE WHEN f.RDB$CHARACTER_LENGTH > 0 THEN f.RDB$CHARACTER_LENGTH ' +
        '       ELSE f.RDB$FIELD_LENGTH END AS FIELD_LEN, ' +
        '  COALESCE(f.RDB$FIELD_PRECISION, 0) AS FIELD_PREC, ' +
        '  f.RDB$FIELD_SCALE AS FIELD_SCALE, ' +
        '  COALESCE(rf.RDB$NULL_FLAG, 0) AS NULL_FLAG, ' +
        '  COALESCE(rf.RDB$FIELD_POSITION, 0) AS FIELD_POSITION, ' +
        '  COALESCE(rf.RDB$DEFAULT_SOURCE, '''') AS DEFAULT_SOURCE, ' +
        '  COALESCE(f.RDB$COMPUTED_SOURCE, '''') AS COMPUTED_SOURCE ' +
        'FROM RDB$RELATION_FIELDS rf ' +
        'JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME ' +
        'WHERE rf.RDB$RELATION_NAME = :TAB ' +
        'ORDER BY rf.RDB$FIELD_POSITION';
      Q.ParamByName('TAB').AsString := UpperCase(Trim(TableName));
      Q.Open;
      while not Q.Eof do
      begin
        FieldName := Q.FieldByName('FIELD_NAME').AsString;
        AList.Values[FieldName] :=
          'pos=' + Q.FieldByName('FIELD_POSITION').AsString +
          ';type=' + MappaTipoFirebird(Q.FieldByName('FIELD_TYPE').AsInteger,
            Q.FieldByName('FIELD_SUB_TYPE').AsInteger,
            Q.FieldByName('FIELD_SCALE').AsInteger) +
          ';len=' + Q.FieldByName('FIELD_LEN').AsString +
          ';prec=' + Q.FieldByName('FIELD_PREC').AsString +
          ';scale=' + IntToStr(Abs(Q.FieldByName('FIELD_SCALE').AsInteger)) +
          ';notnull=' + Q.FieldByName('NULL_FLAG').AsString +
          ';default=' + Trim(Q.FieldByName('DEFAULT_SOURCE').AsString) +
          ';computed=' + Trim(Q.FieldByName('COMPUTED_SOURCE').AsString);
        Q.Next;
      end;
    finally
      Q.Free;
    end;
  end;

begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  NomeTabellaUP := UpperCase(Trim(NomeTabella));
  if NomeTabellaUP = '' then
  begin
    ShowMessage('Nome tabella non valido.');
    Exit;
  end;

  if not SelectConnectedTargetDatabase('Confronta tabella', SelectedDatabasePath,
    NomeDBDest) then
    Exit;

  ConnDest := ConnectionForDatabasePath(NomeDBDest);
  if ConnDest = nil then
  begin
    ShowMessage('Database di confronto non connesso.');
    Exit;
  end;

  SrcFields := TStringList.Create;
  DestFields := TStringList.Create;
  Report := TStringList.Create;
  try
    LoadFieldSignatures(FDConn, NomeTabellaUP, SrcFields);
    LoadFieldSignatures(ConnDest, NomeTabellaUP, DestFields);

    Report.Add('Confronto tabella: ' + NomeTabellaUP);
    Report.Add('Sorgente: ' + ConnectedDatabasePath);
    Report.Add('Confronto: ' + NomeDBDest);
    Report.Add('');

    if SrcFields.Count = 0 then
      Report.Add('La tabella non esiste nel database sorgente.');
    if DestFields.Count = 0 then
      Report.Add('La tabella non esiste nel database di confronto.');

    if (SrcFields.Count > 0) and (DestFields.Count > 0) then
    begin
      for i := 0 to SrcFields.Count - 1 do
      begin
        FieldName := SrcFields.Names[i];
        SrcValue := SrcFields.ValueFromIndex[i];
        DestIndex := DestFields.IndexOfName(FieldName);
        if DestIndex < 0 then
          Report.Add('- Campo presente solo nel sorgente: ' + FieldName)
        else
        begin
          DestValue := DestFields.ValueFromIndex[DestIndex];
          if SrcValue <> DestValue then
          begin
            Report.Add('- Campo diverso: ' + FieldName);
            Report.Add('  Sorgente: ' + SrcValue);
            Report.Add('  Confronto: ' + DestValue);
          end;
        end;
      end;

      for i := 0 to DestFields.Count - 1 do
      begin
        FieldName := DestFields.Names[i];
        if SrcFields.IndexOfName(FieldName) < 0 then
          Report.Add('- Campo presente solo nel database di confronto: ' + FieldName);
      end;

      if Report.Count = 4 then
        Report.Add('Nessuna differenza trovata nella struttura dei campi.');
    end;

    SalvaDDLConPreview('Confronto tabella ' + NomeTabellaUP,
      NomeTabellaUP + '_confronto.txt', Report.Text);
  finally
    Report.Free;
    DestFields.Free;
    SrcFields.Free;
  end;
end;


procedure TFrmMain.menuConfrontaTabellaClick(Sender: TObject);
begin
  if EnsureSelectedConnectedDatabase and IsObjectNodeInCategory(tvObjects.Selected, 'Tables') then
    ConfrontaTabellaConAltroDatabase(tvObjects.Selected.Text);
end;


procedure TFrmMain.ConfrontaDatabaseConAltroDatabase;
var
  SrcConn, DestConn: TFDConnection;
  SrcList, DestList, Report: TStringList;
  DestPath: string;
  DiffCount: Integer;

  procedure LoadNames(AConn: TFDConnection; const SQLText, FieldName: string;
    AList: TStringList);
  var
    Q: TFDQuery;
  begin
    AList.Clear;
    Q := TFDQuery.Create(nil);
    try
      Q.Connection := AConn;
      Q.SQL.Text := SQLText;
      Q.Open;
      while not Q.Eof do
      begin
        AList.Add(UpperCase(Trim(Q.FieldByName(FieldName).AsString)));
        Q.Next;
      end;
    finally
      Q.Free;
    end;
  end;

  procedure CompareCategory(const CategoryName, SQLText, FieldName: string);
  var
    i: Integer;
  begin
    LoadNames(SrcConn, SQLText, FieldName, SrcList);
    LoadNames(DestConn, SQLText, FieldName, DestList);

    Report.Add('[' + CategoryName + ']');
    for i := 0 to SrcList.Count - 1 do
      if DestList.IndexOf(SrcList[i]) < 0 then
      begin
        Inc(DiffCount);
        Report.Add('- Solo nel sorgente: ' + SrcList[i]);
      end;

    for i := 0 to DestList.Count - 1 do
      if SrcList.IndexOf(DestList[i]) < 0 then
      begin
        Inc(DiffCount);
        Report.Add('- Solo nel confronto: ' + DestList[i]);
      end;

    if Report[Report.Count - 1] = '[' + CategoryName + ']' then
      Report.Add('Nessuna differenza negli oggetti.');
    Report.Add('');
  end;

begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  SrcConn := SelectedDatabaseConnection;
  if SrcConn = nil then
    Exit;

  if not SelectConnectedTargetDatabase('Confronta database', SelectedDatabasePath,
    DestPath) then
    Exit;

  DestConn := ConnectionForDatabasePath(DestPath);
  if DestConn = nil then
  begin
    ShowMessage('Database di confronto non connesso.');
    Exit;
  end;

  SrcList := TStringList.Create;
  DestList := TStringList.Create;
  Report := TStringList.Create;
  try
    SrcList.Sorted := True;
    SrcList.Duplicates := dupIgnore;
    DestList.Sorted := True;
    DestList.Duplicates := dupIgnore;
    DiffCount := 0;

    Report.Add('Confronto database');
    Report.Add('Sorgente: ' + SelectedDatabasePath);
    Report.Add('Confronto: ' + DestPath);
    Report.Add('');

    CompareCategory('Domains',
      'SELECT TRIM(RDB$FIELD_NAME) AS OBJ_NAME FROM RDB$FIELDS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND NOT (RDB$FIELD_NAME STARTING WITH ''RDB$'') ' +
      'ORDER BY RDB$FIELD_NAME', 'OBJ_NAME');

    CompareCategory('Tables',
      'SELECT TRIM(RDB$RELATION_NAME) AS OBJ_NAME FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND RDB$VIEW_BLR IS NULL ORDER BY RDB$RELATION_NAME', 'OBJ_NAME');

    CompareCategory('Views',
      'SELECT TRIM(RDB$RELATION_NAME) AS OBJ_NAME FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND RDB$VIEW_BLR IS NOT NULL ORDER BY RDB$RELATION_NAME', 'OBJ_NAME');

    CompareCategory('Procedures',
      'SELECT TRIM(RDB$PROCEDURE_NAME) AS OBJ_NAME FROM RDB$PROCEDURES ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$PROCEDURE_NAME',
      'OBJ_NAME');

    CompareCategory('Triggers',
      'SELECT TRIM(RDB$TRIGGER_NAME) AS OBJ_NAME FROM RDB$TRIGGERS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$TRIGGER_NAME',
      'OBJ_NAME');

    CompareCategory('Generators',
      'SELECT TRIM(RDB$GENERATOR_NAME) AS OBJ_NAME FROM RDB$GENERATORS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$GENERATOR_NAME',
      'OBJ_NAME');

    CompareCategory('Indexes',
      'SELECT TRIM(i.RDB$INDEX_NAME) AS OBJ_NAME FROM RDB$INDICES i ' +
      'LEFT JOIN RDB$RELATION_CONSTRAINTS rc ON i.RDB$INDEX_NAME = rc.RDB$INDEX_NAME ' +
      'WHERE COALESCE(i.RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND rc.RDB$CONSTRAINT_NAME IS NULL ORDER BY i.RDB$INDEX_NAME',
      'OBJ_NAME');

    CompareCategory('Exceptions',
      'SELECT TRIM(RDB$EXCEPTION_NAME) AS OBJ_NAME FROM RDB$EXCEPTIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$EXCEPTION_NAME',
      'OBJ_NAME');

    CompareCategory('Roles',
      'SELECT TRIM(RDB$ROLE_NAME) AS OBJ_NAME FROM RDB$ROLES ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$ROLE_NAME',
      'OBJ_NAME');

    if DiffCount = 0 then
      Report.Add('Nessuna differenza trovata negli elenchi oggetti.');

    SalvaDDLConPreview('Confronto database',
      ChangeFileExt(ExtractFileName(SelectedDatabasePath), '_confronto.txt'),
      Report.Text);
  finally
    Report.Free;
    DestList.Free;
    SrcList.Free;
  end;
end;


procedure TFrmMain.menuConfrontaDatabaseClick(Sender: TObject);
begin
  ConfrontaDatabaseConAltroDatabase;
end;


procedure TFrmMain.CopiaOggettoSuAltroDatabase(const CategoryName, ObjectName: string);
var
  DestConn: TFDConnection;
  DestPath, DDLText: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if (Trim(CategoryName) = '') or (Trim(ObjectName) = '') then
  begin
    ShowMessage('Seleziona un oggetto database valido.');
    Exit;
  end;

  DDLText := GeneraDDLObject(CategoryName, ObjectName);
  if Trim(DDLText) = '' then
  begin
    ShowMessage('DDL non disponibile per l''oggetto selezionato.');
    Exit;
  end;

  if not SelectConnectedTargetDatabase('Copia oggetto', SelectedDatabasePath,
    DestPath) then
    Exit;

  if SameText(NormalizeDatabasePath(DestPath), NormalizeDatabasePath(SelectedDatabasePath)) then
  begin
    ShowMessage('Il database di destinazione coincide con quello sorgente.');
    Exit;
  end;

  if MessageDlg('Copiare ' + LowerCase(CategoryName) + ' "' + UpperCase(Trim(ObjectName)) +
    '" nel database:' + sLineBreak + DestPath + '?',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  DestConn := ConnectionForDatabasePath(DestPath);
  if DestConn = nil then
  begin
    ShowMessage('Database destinazione non connesso.');
    Exit;
  end;

  EseguiDDLScriptSuConnessione(DestConn, DDLText, False);
  RefreshDatabaseNode(DestPath);
  ShowMessage('Oggetto copiato correttamente nel database destinazione.');
end;


procedure TFrmMain.CopiaStrutturaSuAltroDatabase;
var
  DestConn: TFDConnection;
  DestPath, DDLText: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  DDLText := GeneraDDLDatabase;
  if Trim(DDLText) = '' then
  begin
    ShowMessage('DDL database non disponibile.');
    Exit;
  end;

  if not SelectConnectedTargetDatabase('Copia struttura database',
    SelectedDatabasePath, DestPath) then
    Exit;

  if SameText(NormalizeDatabasePath(DestPath), NormalizeDatabasePath(SelectedDatabasePath)) then
  begin
    ShowMessage('Il database di destinazione coincide con quello sorgente.');
    Exit;
  end;

  if MessageDlg('Applicare la struttura del database selezionato al database:' +
    sLineBreak + DestPath + '?' + sLineBreak + sLineBreak +
    'L''operazione non elimina oggetti esistenti, ma può fallire se gli oggetti sono già presenti.',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  DestConn := ConnectionForDatabasePath(DestPath);
  if DestConn = nil then
  begin
    ShowMessage('Database destinazione non connesso.');
    Exit;
  end;

  EseguiDDLScriptSuConnessione(DestConn, DDLText, False);
  RefreshDatabaseNode(DestPath);
  ShowMessage('Struttura database copiata correttamente.');
end;


procedure TFrmMain.menuCopiaOggettoClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := tvObjects.Selected;
  if Node = nil then
    Exit;

  CopiaOggettoNegliAppunti(ObjectCategoryOfNode(Node), Node.Text);
end;


procedure TFrmMain.menuCopiaStrutturaDatabaseClick(Sender: TObject);
begin
  CopiaStrutturaSuAltroDatabase;
end;

procedure TFrmMain.CopiaOggettoNegliAppunti(const CategoryName, ObjectName: string);
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if (Trim(CategoryName) = '') or (Trim(ObjectName) = '') then
  begin
    ShowMessage('Seleziona una tabella o un oggetto database da copiare.');
    Exit;
  end;

  FCopiedDatabasePath := SelectedDatabasePath;
  FCopiedCategoryName := CategoryName;
  FCopiedObjectName := ObjectName;
  StatusBar.SimpleText := 'Copiato: ' + CategoryName + ' / ' + ObjectName;
end;

function TFrmMain.CanPasteCopiedObjectToNode(ANode: TTreeNode): Boolean;
var
  DBNode: TTreeNode;
begin
  Result := False;
  if (FCopiedDatabasePath = '') or (FCopiedCategoryName = '') or
     (FCopiedObjectName = '') or (ANode = nil) then
    Exit;

  DBNode := DatabaseNodeOf(ANode);
  if (DBNode = nil) or SameText(NormalizeDatabasePath(DBNode.Text),
    NormalizeDatabasePath(FCopiedDatabasePath)) then
    Exit;

  if ConnectionForDatabasePath(DBNode.Text) = nil then
    Exit;

  Result := (ANode.Level = 3) and SameText(ANode.Text, FCopiedCategoryName);
end;

procedure TFrmMain.IncollaOggettoSuNodo(ANode: TTreeNode);
var
  DBNode: TTreeNode;
  TargetPath, DDLText: string;
  TargetConn: TFDConnection;
begin
  if not CanPasteCopiedObjectToNode(ANode) then
  begin
    ShowMessage('Nessun oggetto compatibile da incollare qui.');
    Exit;
  end;

  DBNode := DatabaseNodeOf(ANode);
  TargetPath := DBNode.Text;

  if SameText(FCopiedCategoryName, 'Tables') then
  begin
    if not ActivateDatabaseConnection(FCopiedDatabasePath) then
    begin
      ShowMessage('Impossibile attivare il database sorgente.');
      Exit;
    end;
    CopiaTabellaSuDatabase(FCopiedObjectName, TargetPath);
    Exit;
  end;

  TargetConn := ConnectionForDatabasePath(TargetPath);
  if TargetConn = nil then
  begin
    ShowMessage('Database destinazione non connesso.');
    Exit;
  end;

  if not ActivateDatabaseConnection(FCopiedDatabasePath) then
  begin
    ShowMessage('Impossibile attivare il database sorgente.');
    Exit;
  end;

  DDLText := GeneraDDLObject(FCopiedCategoryName, FCopiedObjectName);
  EseguiDDLScriptSuConnessione(TargetConn, DDLText, False);
  RefreshDatabaseNode(TargetPath);
  ShowMessage('Oggetto incollato correttamente.');
end;

procedure TFrmMain.Informazionisu2Click(Sender: TObject);
begin
      FrmHelp := TFrmHelp.Create(Self);
      try
        // Se il Wizard chiude con mrOk (perché il tasto Crea ha avuto successo)
       FrmHelp.ShowModal;

      finally
        FrmHelp.Free;
      end;
end;

procedure TFrmMain.menuIncollaOggettoClick(Sender: TObject);
begin
  IncollaOggettoSuNodo(tvObjects.Selected);
end;


procedure TFrmMain.SpostaOggettoSuAltroDatabase(const CategoryName, ObjectName: string);
var
  SourceConn, DestConn: TFDConnection;
  DestPath, DDLText, DropSQL: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not IsManagedMetadataCategory(CategoryName) then
  begin
    ShowMessage('Lo spostamento automatico è disponibile solo per oggetti gestiti da DDL.' +
      sLineBreak + 'Per le tabelle useremo una funzione dedicata con copia dati e verifica.');
    Exit;
  end;

  DDLText := GeneraDDLObject(CategoryName, ObjectName);
  DropSQL := SQLForDropObject(CategoryName, UpperCase(Trim(ObjectName)));
  if (Trim(DDLText) = '') or (Trim(DropSQL) = '') then
  begin
    ShowMessage('DDL non disponibile per lo spostamento dell''oggetto selezionato.');
    Exit;
  end;

  SourceConn := SelectedDatabaseConnection;
  if SourceConn = nil then
    Exit;

  if not SelectConnectedTargetDatabase('Sposta oggetto', SelectedDatabasePath,
    DestPath) then
    Exit;

  if SameText(NormalizeDatabasePath(DestPath), NormalizeDatabasePath(SelectedDatabasePath)) then
  begin
    ShowMessage('Il database di destinazione coincide con quello sorgente.');
    Exit;
  end;

  if MessageDlg('Spostare ' + LowerCase(CategoryName) + ' "' +
    UpperCase(Trim(ObjectName)) + '" nel database:' + sLineBreak + DestPath +
    '?' + sLineBreak + sLineBreak +
    'Prima verrà copiato nel database destinazione. Solo se la copia riesce, verrà chiesta conferma per eliminarlo dal sorgente.',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  DestConn := ConnectionForDatabasePath(DestPath);
  if DestConn = nil then
  begin
    ShowMessage('Database destinazione non connesso.');
    Exit;
  end;

  EseguiDDLScriptSuConnessione(DestConn, DDLText, False);

  if MessageDlg('Copia completata.' + sLineBreak +
    'Eliminare ora l''oggetto dal database sorgente?',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then
  begin
    ShowMessage('Oggetto copiato. Eliminazione dal sorgente annullata.');
    Exit;
  end;

  EseguiDDLScriptSuConnessione(SourceConn, DropSQL, False);
  AggiornaDatabaseConnesso;
  RefreshDatabaseNode(DestPath);
  ShowMessage('Oggetto spostato correttamente.');
end;


procedure TFrmMain.menuSpostaOggettoClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := tvObjects.Selected;
  if Node = nil then
    Exit;

  SpostaOggettoSuAltroDatabase(ObjectCategoryOfNode(Node), Node.Text);
end;



//-------------------------------------------

function TFrmMain.IsConnectedToSpecificDB(const AExpectedPath: string): Boolean;
begin
  Result := ConnectionForDatabasePath(AExpectedPath) <> nil;
end;

//------------------------------------------
procedure TfrmMain.CaricaStrutturaTabellaLocale(const TableName: string);
begin
  qryDati.Close;
  qryDati.SQL.Clear;

  qryDati.SQL.Add('SELECT');
  qryDati.SQL.Add('  TRIM(rf.RDB$FIELD_NAME) AS "Nome Campo",');

  // 1. MAPPATURA TIPI (Completa)
  qryDati.SQL.Add('  CASE');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 16 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 16 AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 16 THEN ''BIGINT''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 7 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 7 AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 7 THEN ''SMALLINT''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 8 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 8 AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 8 THEN ''INTEGER''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 10 THEN ''FLOAT''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 27 THEN ''DOUBLE''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 14 THEN ''CHAR''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 37 THEN ''VARCHAR''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 261 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''BLOB SUB_TYPE 1 (TEXT)''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 261 THEN ''BLOB SUB_TYPE 0''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 12 THEN ''DATE''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 13 THEN ''TIME''');
  qryDati.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 35 THEN ''TIMESTAMP''');
  qryDati.SQL.Add('    ELSE ''UNKNOWN'' END AS "Tipo",');

  qryDati.SQL.Add('  CASE WHEN f.RDB$CHARACTER_LENGTH > 0 THEN f.RDB$CHARACTER_LENGTH ELSE f.RDB$FIELD_LENGTH END AS "Lungh.",');
  qryDati.SQL.Add('  f.RDB$FIELD_PRECISION AS "Prec.",');
  qryDati.SQL.Add('  ABS(f.RDB$FIELD_SCALE) AS "Scala",');

  // 2. VINCOLI BASE
  qryDati.SQL.Add('  CASE WHEN rf.RDB$NULL_FLAG = 1 THEN ''SI'' ELSE '''' END AS "Not Null",');
  qryDati.SQL.Add('  (SELECT TRIM(RDB$CHARACTER_SET_NAME) FROM RDB$CHARACTER_SETS WHERE RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID) AS "Charset",');
  qryDati.SQL.Add('  (SELECT TRIM(RDB$COLLATION_NAME) FROM RDB$COLLATIONS WHERE RDB$COLLATION_ID = rf.RDB$COLLATION_ID AND RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID) AS "Collation",');

  // 3. PRIMARY KEY
  qryDati.SQL.Add('  (SELECT FIRST 1 ''SI'' FROM RDB$RELATION_CONSTRAINTS rc');
  qryDati.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME');
  qryDati.SQL.Add('   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME AND rc.RDB$CONSTRAINT_TYPE = ''PRIMARY KEY''');
  qryDati.SQL.Add('   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS "P.Key",');

  // 4. FOREIGN KEY - RECUPERO INFO (Novità)
  // Tabella Referenziata
  qryDati.SQL.Add('  (SELECT FIRST 1 TRIM(rc_parent.RDB$RELATION_NAME) FROM RDB$RELATION_CONSTRAINTS rc_child');
  qryDati.SQL.Add('   JOIN RDB$REF_CONSTRAINTS ref ON rc_child.RDB$CONSTRAINT_NAME = ref.RDB$CONSTRAINT_NAME');
  qryDati.SQL.Add('   JOIN RDB$RELATION_CONSTRAINTS rc_parent ON ref.RDB$CONST_NAME_UQ = rc_parent.RDB$CONSTRAINT_NAME');
  qryDati.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg ON rc_child.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME');
  qryDati.SQL.Add('   WHERE rc_child.RDB$RELATION_NAME = rf.RDB$RELATION_NAME AND rc_child.RDB$CONSTRAINT_TYPE = ''FOREIGN KEY''');
  qryDati.SQL.Add('   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS "FK_Tabella",');

  // Campo Referenziato
  qryDati.SQL.Add('  (SELECT FIRST 1 TRIM(iseg_parent.RDB$FIELD_NAME) FROM RDB$RELATION_CONSTRAINTS rc_child');
  qryDati.SQL.Add('   JOIN RDB$REF_CONSTRAINTS ref ON rc_child.RDB$CONSTRAINT_NAME = ref.RDB$CONSTRAINT_NAME');
  qryDati.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg_parent ON ref.RDB$CONST_NAME_UQ = iseg_parent.RDB$INDEX_NAME');
  qryDati.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg_child ON rc_child.RDB$INDEX_NAME = iseg_child.RDB$INDEX_NAME');
  qryDati.SQL.Add('   WHERE rc_child.RDB$RELATION_NAME = rf.RDB$RELATION_NAME AND rc_child.RDB$CONSTRAINT_TYPE = ''FOREIGN KEY''');
  qryDati.SQL.Add('   AND TRIM(iseg_child.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS "FK_Campo",');

  // Regola Delete
  qryDati.SQL.Add('  (SELECT FIRST 1 TRIM(ref.RDB$DELETE_RULE) FROM RDB$RELATION_CONSTRAINTS rc_child');
  qryDati.SQL.Add('   JOIN RDB$REF_CONSTRAINTS ref ON rc_child.RDB$CONSTRAINT_NAME = ref.RDB$CONSTRAINT_NAME');
  qryDati.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg ON rc_child.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME');
  qryDati.SQL.Add('   WHERE rc_child.RDB$RELATION_NAME = rf.RDB$RELATION_NAME AND rc_child.RDB$CONSTRAINT_TYPE = ''FOREIGN KEY''');
  qryDati.SQL.Add('   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS "FK_OnDelete"');

  qryDati.SQL.Add('FROM RDB$RELATION_FIELDS rf');
  qryDati.SQL.Add('JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME');
  qryDati.SQL.Add('WHERE rf.RDB$RELATION_NAME = :TAB');
  qryDati.SQL.Add('ORDER BY rf.RDB$FIELD_POSITION');

  qryDati.ParamByName('TAB').AsString := UpperCase(TableName);

  try
    qryDati.Open;

    // Ottimizziamo le larghezze
    if qryDati.FieldByName('Nome Campo') <> nil then qryDati.FieldByName('Nome Campo').DisplayWidth := 15;
    if qryDati.FieldByName('FK_Tabella') <> nil then qryDati.FieldByName('FK_Tabella').DisplayWidth := 15;
    if qryDati.FieldByName('FK_Campo') <> nil then qryDati.FieldByName('FK_Campo').DisplayWidth := 15;

  except
    on E: Exception do
      ShowMessage('Errore nel caricamento struttura: ' + E.Message);
  end;
  AdattaColonneGridMain;
end;

procedure TFrmMain.ConfiguraConnessioneFirebird(AConn: TFDConnection;
  const DatabasePath, UserName, Password, Protocol: string);
begin
  AConn.Close;
  AConn.Params.Clear;
  AConn.Params.Add('DriverID=FB');
  if SameText(Protocol, 'TCPIP') then
  begin
    AConn.Params.Add('Server=127.0.0.1');
    AConn.Params.Add('Port=3050');
  end;
  AConn.Params.Add('Database=' + DatabasePath);
  AConn.Params.Add('User_Name=' + UserName);
  AConn.Params.Add('Password=' + Password);
  AConn.Params.Add('Protocol=' + Protocol);
  AConn.Params.Add('CharacterSet=UTF8');
end;

function TFrmMain.CreaConnessioneFirebird(const DatabasePath, UserName,
  Password, Protocol: string): TFDConnection;
begin
  Result := TFDConnection.Create(nil);
  ConfiguraConnessioneFirebird(Result, DatabasePath, UserName, Password, Protocol);
end;

function TFrmMain.DetectFirebirdCompatibility(AConn: TFDConnection;
  out IsLegacyReadOnly: Boolean; out Description: string): Boolean;
var
  Q: TFDQuery;
  EngineVersion, MajorText: string;
  DotPos, EngineMajor, ODSMajor, ODSMinor: Integer;
begin
  Result := False;
  IsLegacyReadOnly := False;
  EngineVersion := '';
  EngineMajor := -1;
  ODSMajor := -1;
  ODSMinor := -1;

  if (AConn = nil) or (not AConn.Connected) then
  begin
    Description := 'Versione Firebird non rilevata.';
    Exit;
  end;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConn;

    try
      Q.SQL.Text :=
        'SELECT RDB$GET_CONTEXT(''SYSTEM'', ''ENGINE_VERSION'') AS ENGINE_VERSION ' +
        'FROM RDB$DATABASE';
      Q.Open;
      if not Q.IsEmpty then
      begin
        EngineVersion := Trim(Q.FieldByName('ENGINE_VERSION').AsString);
        DotPos := Pos('.', EngineVersion);
        if DotPos > 0 then
          MajorText := Copy(EngineVersion, 1, DotPos - 1)
        else
          MajorText := EngineVersion;
        TryStrToInt(MajorText, EngineMajor);
      end;
    except
      EngineVersion := '';
    end;

    try
      Q.Close;
      Q.SQL.Text := 'SELECT MON$ODS_MAJOR, MON$ODS_MINOR FROM MON$DATABASE';
      Q.Open;
      if not Q.IsEmpty then
      begin
        if not Q.FieldByName('MON$ODS_MAJOR').IsNull then
          ODSMajor := Q.FieldByName('MON$ODS_MAJOR').AsInteger;
        if not Q.FieldByName('MON$ODS_MINOR').IsNull then
          ODSMinor := Q.FieldByName('MON$ODS_MINOR').AsInteger;
      end;
    except
      ODSMajor := -1;
      ODSMinor := -1;
    end;
  finally
    Q.Free;
  end;

  Result := (EngineMajor >= 0) or (ODSMajor >= 0);

  if EngineVersion <> '' then
    Description := 'Firebird ' + EngineVersion
  else
    Description := 'Versione Firebird non rilevata';

  if ODSMajor >= 0 then
    Description := Description + ', ODS ' + IntToStr(ODSMajor) + '.' + IntToStr(ODSMinor);

  IsLegacyReadOnly := ((EngineMajor >= 0) and (EngineMajor < 3)) or
                      ((ODSMajor >= 0) and (ODSMajor < 12));
end;

procedure TFrmMain.RegisterDatabaseCompatibility(AConn: TFDConnection;
  const DatabasePath: string; IsLegacyReadOnly: Boolean; const Description: string);
var
  Key: string;
begin
  Key := NormalizeDatabasePath(DatabasePath);
  if Key = '' then
    Exit;

  if IsLegacyReadOnly then
    FReadOnlyDatabasePaths.AddOrSetValue(Key, Description)
  else
    FReadOnlyDatabasePaths.Remove(Key);

  if AConn <> nil then
    AConn.TxOptions.ReadOnly := IsLegacyReadOnly;
end;

function TFrmMain.IsReadOnlyDatabasePath(const DatabasePath: string): Boolean;
var
  Key: string;
begin
  Key := NormalizeDatabasePath(DatabasePath);
  Result := (FReadOnlyDatabasePaths <> nil) and (Key <> '') and
    FReadOnlyDatabasePaths.ContainsKey(Key);
end;

function TFrmMain.IsReadOnlyConnection(AConn: TFDCustomConnection): Boolean;
begin
  Result := (AConn <> nil) and IsReadOnlyDatabasePath(Trim(AConn.Params.Database));
end;

function TFrmMain.IsActiveDatabaseReadOnly: Boolean;
begin
  Result := IsReadOnlyConnection(FDConn);
end;

function TFrmMain.EnsureCanWriteActiveDatabase(const ActionName: string): Boolean;
begin
  Result := EnsureCanWriteConnection(FDConn, ActionName);
end;

function TFrmMain.EnsureCanWriteConnection(AConn: TFDCustomConnection;
  const ActionName: string): Boolean;
var
  Info: string;
begin
  Result := not IsReadOnlyConnection(AConn);
  if Result then
    Exit;

  if (FReadOnlyDatabasePaths = nil) or
     (not FReadOnlyDatabasePaths.TryGetValue(NormalizeDatabasePath(AConn.Params.Database), Info)) then
    Info := 'Database Firebird precedente alla versione 3';

  MessageDlg('Operazione non disponibile in modalita'' sola lettura.' + sLineBreak +
    'Questo database e'' stato riconosciuto come legacy (' + Info + ').' + sLineBreak +
    'Puoi consultare dati e metadati, esportare DDL e fare backup, ma non puoi ' +
    ActionName + ' finche'' il database non viene migrato a Firebird 3 o 5.',
    mtWarning, [mbOK], 0);
end;

function TFrmMain.ConnectDatabasePath(const DatabasePath: string;
  ShowErrors: Boolean = True): Boolean;
var
  DBPath, Key, ProtocolUsed, CompatibilityInfo: string;
  Conn: TFDConnection;
  IsLegacyReadOnly: Boolean;
begin
  Result := False;
  DBPath := Trim(DatabasePath).Replace('"', '');
  Key := NormalizeDatabasePath(DBPath);
  if Key = '' then
    Exit;

  if not ConfigureFirebirdClient(False) then
  begin
    if ShowErrors then
      ShowMessage('Configura prima il percorso di fbclient.dll da Servizi -> Setup Firebird.');
    Exit;
  end;

  Conn := ConnectionForDatabasePath(DBPath);
  if Conn <> nil then
  begin
    FActiveDatabasePath := DBPath;
    Result := ActivateDatabaseConnection(DBPath);
    Exit;
  end;

  if not FileExists(DBPath) then
  begin
    if ShowErrors then
      ShowMessage('Database non trovato:' + sLineBreak + DBPath);
    Exit;
  end;

  Conn := CreaConnessioneFirebird(DBPath, Trim(txtUser.Text), Trim(txtPassword.Text), 'Local');
  ProtocolUsed := 'Local';
  try
    try
      Conn.Open;
    except
      Conn.Free;
      Conn := CreaConnessioneFirebird(DBPath, Trim(txtUser.Text), Trim(txtPassword.Text), 'TCPIP');
      ProtocolUsed := 'TCPIP';
      Conn.Open;
    end;

    DetectFirebirdCompatibility(Conn, IsLegacyReadOnly, CompatibilityInfo);
    RegisterDatabaseCompatibility(Conn, DBPath, IsLegacyReadOnly, CompatibilityInfo);

    FDatabaseConnections.AddOrSetValue(Key, Conn);
    Conn := nil;
    FActiveDatabasePath := DBPath;
    Result := ActivateDatabaseConnection(DBPath);
    if Result and (StatusBar <> nil) then
      StatusBar.SimpleText := 'Connesso (' + ProtocolUsed + '): ' + ExtractFileName(DBPath);

    if Result and IsLegacyReadOnly and ShowErrors then
      MessageDlg('Database aperto in sola lettura.' + sLineBreak + sLineBreak +
        'Rilevato: ' + CompatibilityInfo + sLineBreak +
        'I database Firebird precedenti alla versione 3 (es. 2.0, 2.1, 2.5/2.5.9) ' +
        'sono supportati per consultazione, esportazione e backup, ma le modifiche ' +
        'sono bloccate per evitare incompatibilita''. Per la compatibilita'' completa ' +
        'usa database Firebird 3 o Firebird 5.',
        mtWarning, [mbOK], 0);
  except
    on E: Exception do
    begin
      if Conn <> nil then
        Conn.Free;
      if ShowErrors then
      begin
        if IsUnsupportedODSMessage(E.Message) then
        begin
          if MessageDlg('Database Firebird 2.5 rilevato.' + sLineBreak +
            'Firebird 4/5 non puo'' aprirlo direttamente.' + sLineBreak + sLineBreak +
            'Avvia un server Firebird 2.5 su porta 3052 oppure migra il database.' +
            sLineBreak + sLineBreak + 'Vuoi avviare ora la migrazione guidata?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
          begin
            try
              MigraDatabaseLegacyFirebird(DBPath);
            except
              on EMig: Exception do
                MessageDlg('Migrazione non completata:' + sLineBreak + EMig.Message,
                  mtError, [mbOK], 0);
            end;
          end;
        end
        else
          ShowMessage('Impossibile connettersi al database.' + sLineBreak + E.Message);
      end;
    end;
  end;
end;

function TFrmMain.ActivateDatabaseConnection(const DatabasePath: string): Boolean;
var
  Conn: TFDConnection;
begin
  Result := False;
  Conn := ConnectionForDatabasePath(DatabasePath);
  if Conn = nil then
    Exit;

  try
    if FDConn.Connected and SameText(Trim(FDConn.Params.Database),
      Trim(Conn.Params.Database)) then
    begin
      FActiveDatabasePath := Trim(Conn.Params.Database);
      Exit(True);
    end;

    FDConn.Close;
    FDConn.Params.Assign(Conn.Params);
    FDConn.LoginPrompt := False;
    FDConn.TxOptions.ReadOnly := IsReadOnlyConnection(Conn);
    FDConn.Open;
    FActiveDatabasePath := Trim(Conn.Params.Database);
    Result := True;
  except
    Result := False;
  end;
end;

function TFrmMain.SelectConnectedTargetDatabase(const DialogTitle, SourcePath: string;
  out TargetPath: string): Boolean;
var
  Frm: TForm;
  Lbl: TLabel;
  Combo: TComboBox;
  BtnOk, BtnCancel: TButton;
  Conn: TFDConnection;
  DBPath: string;
begin
  Result := False;
  TargetPath := '';

  if FDatabaseConnections = nil then
    Exit;

  Frm := TForm.Create(Self);
  try
    Frm.Caption := DialogTitle;
    Frm.Position := poOwnerFormCenter;
    Frm.BorderStyle := bsDialog;
    Frm.Width := 560;
    Frm.Height := 150;

    Lbl := TLabel.Create(Frm);
    Lbl.Parent := Frm;
    Lbl.Left := 16;
    Lbl.Top := 16;
    Lbl.Caption := 'Database destinazione connesso:';

    Combo := TComboBox.Create(Frm);
    Combo.Parent := Frm;
    Combo.Left := 16;
    Combo.Top := 40;
    Combo.Width := 512;
    Combo.Style := csDropDownList;

    for Conn in FDatabaseConnections.Values do
    begin
      if (Conn <> nil) and Conn.Connected then
      begin
        DBPath := Trim(Conn.Params.Database);
        if (DBPath <> '') and
           not SameText(NormalizeDatabasePath(DBPath), NormalizeDatabasePath(SourcePath)) then
          Combo.Items.Add(DBPath);
      end;
    end;

    if Combo.Items.Count = 0 then
    begin
      ShowMessage('Non ci sono altri database connessi.' + sLineBreak +
        'Connetti prima il database destinazione dall''albero.');
      Exit;
    end;

    Combo.ItemIndex := 0;

    BtnOk := TButton.Create(Frm);
    BtnOk.Parent := Frm;
    BtnOk.Caption := 'OK';
    BtnOk.ModalResult := mrOk;
    BtnOk.Left := 336;
    BtnOk.Top := 78;
    BtnOk.Width := 90;

    BtnCancel := TButton.Create(Frm);
    BtnCancel.Parent := Frm;
    BtnCancel.Caption := 'Annulla';
    BtnCancel.ModalResult := mrCancel;
    BtnCancel.Left := 438;
    BtnCancel.Top := 78;
    BtnCancel.Width := 90;

    Frm.ActiveControl := Combo;
    if Frm.ShowModal = mrOk then
    begin
      TargetPath := Combo.Text;
      Result := TargetPath <> '';
    end;
  finally
    Frm.Free;
  end;
end;

procedure TFrmMain.DisconnectDatabasePath(const DatabasePath: string);
var
  Key: string;
begin
  if FDatabaseConnections = nil then
    Exit;

  Key := NormalizeDatabasePath(DatabasePath);
  if Key = '' then
    Exit;

  if SameText(FActiveDatabasePath, Trim(DatabasePath)) then
  begin
    if FDConn.Connected then
      FDConn.Close;
    FActiveDatabasePath := '';
  end;

  FDatabaseConnections.Remove(Key);
  if FReadOnlyDatabasePaths <> nil then
    FReadOnlyDatabasePaths.Remove(Key);
end;

procedure TFrmMain.CloseAllDatabaseConnections;
begin
  if FDConn.Connected then
    FDConn.Close;
  FActiveDatabasePath := '';
  if FDatabaseConnections <> nil then
    FDatabaseConnections.Clear;
  if FReadOnlyDatabasePaths <> nil then
    FReadOnlyDatabasePaths.Clear;
end;

procedure TFrmMain.RefreshDatabaseNode(const DatabasePath: string);
var
  i: Integer;
  OldSelected, DBNode: TTreeNode;
begin
  DBNode := nil;
  for i := 0 to tvObjects.Items.Count - 1 do
    if (tvObjects.Items[i].Level = 2) and
       SameText(NormalizeDatabasePath(tvObjects.Items[i].Text),
         NormalizeDatabasePath(DatabasePath)) then
    begin
      DBNode := tvObjects.Items[i];
      Break;
    end;

  if DBNode = nil then
    Exit;

  OldSelected := tvObjects.Selected;
  tvObjects.Selected := DBNode;
  try
    AggiornaAlbero;
    DBNode.Expand(False);
  finally
    if OldSelected <> nil then
      tvObjects.Selected := OldSelected;
  end;
end;






// --- IMPLEMENTAZIONE ---

procedure TfrmMain.CaricaStrutturaTabella(const TableName: string; ALV: TListView; AFcampi: TStrings);
var
  Item: TListItem;
  SType: string;
  VScale: Integer;
  SupportsIdentity: Boolean;
begin
  ALV.Items.BeginUpdate;
  try
    ALV.Items.Clear;
    qryDati.Close;
    SupportsIdentity := not IsReadOnlyConnection(qryDati.Connection);
    qryDati.SQL.Clear;
    qryDati.SQL.Add('SELECT DISTINCT');
    qryDati.SQL.Add('  TRIM(rf.RDB$FIELD_NAME) AS FIELD_NAME,');
    qryDati.SQL.Add('  f.RDB$FIELD_TYPE, f.RDB$FIELD_SUB_TYPE,');
    qryDati.SQL.Add('  CASE WHEN f.RDB$CHARACTER_LENGTH > 0 THEN f.RDB$CHARACTER_LENGTH ELSE f.RDB$FIELD_LENGTH END AS FIELD_LEN,');
    qryDati.SQL.Add('  f.RDB$FIELD_PRECISION, f.RDB$FIELD_SCALE,');
    qryDati.SQL.Add('  rf.RDB$NULL_FLAG, rf.RDB$DEFAULT_SOURCE,');
    qryDati.SQL.Add('  TRIM(c.RDB$COLLATION_NAME) AS COLLATION_NAME,');
    if SupportsIdentity then
      qryDati.SQL.Add('  rf.RDB$IDENTITY_TYPE,')
    else
      qryDati.SQL.Add('  CAST(NULL AS INTEGER) AS RDB$IDENTITY_TYPE,');
    qryDati.SQL.Add('  (SELECT FIRST 1 1 FROM RDB$RELATION_CONSTRAINTS rc');
    qryDati.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME');
    qryDati.SQL.Add('   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME');
    qryDati.SQL.Add('   AND rc.RDB$CONSTRAINT_TYPE = ''PRIMARY KEY''');
    qryDati.SQL.Add('   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS IS_PK,');
    qryDati.SQL.Add('  (SELECT FIRST 1 1 FROM RDB$RELATION_CONSTRAINTS rc');
    qryDati.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME');
    qryDati.SQL.Add('   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME');
    qryDati.SQL.Add('   AND rc.RDB$CONSTRAINT_TYPE = ''UNIQUE''');
    qryDati.SQL.Add('   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS IS_UNIQUE');
    qryDati.SQL.Add('FROM RDB$RELATION_FIELDS rf');
    qryDati.SQL.Add('JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME');
    qryDati.SQL.Add('LEFT JOIN RDB$COLLATIONS c ON rf.RDB$COLLATION_ID = c.RDB$COLLATION_ID');
    qryDati.SQL.Add('WHERE rf.RDB$RELATION_NAME = :TAB');
    qryDati.SQL.Add('AND (c.RDB$CHARACTER_SET_ID IS NULL OR c.RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID)');
    qryDati.SQL.Add('ORDER BY rf.RDB$FIELD_POSITION');

    qryDati.ParamByName('TAB').AsString := TableName;
    qryDati.Open;

    if AFcampi <> nil then AFcampi.Clear;

    while not qryDati.Eof do
    begin
      Item := ALV.Items.Add;
      Item.Caption := qryDati.FieldByName('FIELD_NAME').AsString;

      SType := MappaTipoFirebird(
        qryDati.FieldByName('RDB$FIELD_TYPE').AsInteger,
        qryDati.FieldByName('RDB$FIELD_SUB_TYPE').AsInteger,
        qryDati.FieldByName('RDB$FIELD_SCALE').AsInteger
      );
      Item.SubItems.Add(SType);

      if (SType = 'VARCHAR') or (SType = 'CHAR') then
        Item.SubItems.Add(qryDati.FieldByName('FIELD_LEN').AsString)
      else
        Item.SubItems.Add('');

      if qryDati.FieldByName('RDB$FIELD_PRECISION').AsInteger > 0 then
        Item.SubItems.Add(qryDati.FieldByName('RDB$FIELD_PRECISION').AsString)
      else
        Item.SubItems.Add('');

      VScale := qryDati.FieldByName('RDB$FIELD_SCALE').AsInteger;
      if VScale < 0 then
        Item.SubItems.Add(IntToStr(Abs(VScale)))
      else
        Item.SubItems.Add('');

      if (SType = 'VARCHAR') or (SType = 'CHAR') then Item.SubItems.Add('UTF8') else Item.SubItems.Add('');
      Item.SubItems.Add(qryDati.FieldByName('COLLATION_NAME').AsString);
      Item.SubItems.Add(StringReplace(Trim(qryDati.FieldByName('RDB$DEFAULT_SOURCE').AsString), 'DEFAULT ', '', [rfIgnoreCase]));
      if qryDati.FieldByName('RDB$NULL_FLAG').AsInteger = 1 then Item.SubItems.Add('SI') else Item.SubItems.Add('');
      if not qryDati.FieldByName('IS_PK').IsNull then Item.SubItems.Add('SI') else Item.SubItems.Add('');
      if not qryDati.FieldByName('RDB$IDENTITY_TYPE').IsNull then Item.SubItems.Add('SI') else Item.SubItems.Add('');
      if not qryDati.FieldByName('IS_UNIQUE').IsNull then Item.SubItems.Add('SI') else Item.SubItems.Add('');

      // Aggiungiamo il nome alla lista dei campi originali per il controllo ADD
      if AFcampi <> nil then
        AFcampi.Add(UpperCase(Trim(Item.Caption)));

      qryDati.Next;
    end;
  finally
    ALV.Items.EndUpdate;
    qryDati.Close;
  end;
end;

//--------------------------------------------------------


function TfrmMain.MappaTipoFirebird(FieldType, SubType, Scale: Integer): string;
begin
  case FieldType of
    14:  Result := 'CHAR';
    37:  Result := 'VARCHAR';
    7:   Result := 'SMALLINT';
    8:   Result := 'INTEGER';
    16:  begin
           if Scale < 0 then Result := 'DECIMAL'
           else Result := 'BIGINT';
         end;
    27:  Result := 'DOUBLE PRECISION';
    12:  Result := 'DATE';
    13:  Result := 'TIME';
    35:  Result := 'TIMESTAMP';
    23:  Result := 'BOOLEAN';
    261: if SubType = 1 then Result := 'BLOB SUB_TYPE 1 (TEXT)' else Result := 'BLOB SUB_TYPE 0';
  else
    Result := 'VARCHAR';
  end;
end;





procedure TfrmMain.menuConnettiDBClick(Sender: TObject);
var
  Node: TTreeNode;
  DBPath: string;
begin
  Node := tvObjects.Selected;
  if (Node = nil) or (Node.Level <> 2) then Exit;

  // 1. Recuperiamo il percorso del DB (dal file INI o dal testo del nodo)
  // Qui dovresti usare la tua logica per ottenere il percorso fisico del file .fdb
  DBPath := Node.Text;

  if ConnectDatabasePath(DBPath) then
  begin
    ShowMessage('Connessione stabilita con: ' + ExtractFileName(DBPath));
    AggiornaAlbero;
    Node.Expand(False);
  end;
end;



procedure TFrmMain.menuCopiaTabellaClick(Sender: TObject);
begin
  if EnsureSelectedConnectedDatabase and IsObjectNodeInCategory(tvObjects.Selected, 'Tables') then
    CopiaOggettoNegliAppunti('Tables', tvObjects.Selected.Text);
end;

function TFrmMain.LoadFieldCopyMeta(AConn: TFDConnection; const TableName,
  FieldName: string; out Meta: TFieldCopyMeta): Boolean;
var
  Q: TFDQuery;
  SupportsIdentity: Boolean;
begin
  Result := False;
  FillChar(Meta, SizeOf(Meta), 0);
  Meta.IdentityType := -1;

  if AConn = nil then
    Exit;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConn;
    SupportsIdentity := not IsReadOnlyConnection(AConn);
    Q.SQL.Text :=
      'SELECT ' +
      '  TRIM(rf.RDB$FIELD_NAME) AS FIELD_NAME, ' +
      '  f.RDB$FIELD_TYPE AS FIELD_TYPE, ' +
      '  COALESCE(f.RDB$FIELD_SUB_TYPE, 0) AS FIELD_SUB_TYPE, ' +
      '  COALESCE(f.RDB$FIELD_SCALE, 0) AS FIELD_SCALE, ' +
      '  COALESCE(f.RDB$FIELD_LENGTH, 0) AS FIELD_LENGTH, ' +
      '  COALESCE(f.RDB$CHARACTER_LENGTH, 0) AS CHAR_LEN, ' +
      '  COALESCE(f.RDB$FIELD_PRECISION, 0) AS FIELD_PRECISION, ' +
      '  TRIM(cs.RDB$CHARACTER_SET_NAME) AS CHARSET_NAME, ' +
      '  TRIM(co.RDB$COLLATION_NAME) AS COLLATION_NAME, ' +
      '  COALESCE(rf.RDB$NULL_FLAG, 0) AS NULL_FLAG, ';
    if SupportsIdentity then
      Q.SQL.Text := Q.SQL.Text + '  rf.RDB$IDENTITY_TYPE AS IDENTITY_TYPE, '
    else
      Q.SQL.Text := Q.SQL.Text + '  CAST(NULL AS INTEGER) AS IDENTITY_TYPE, ';
    Q.SQL.Text := Q.SQL.Text +
      '  f.RDB$COMPUTED_SOURCE AS COMPUTED_SOURCE ' +
      'FROM RDB$RELATION_FIELDS rf ' +
      'JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME ' +
      'LEFT JOIN RDB$CHARACTER_SETS cs ON f.RDB$CHARACTER_SET_ID = cs.RDB$CHARACTER_SET_ID ' +
      'LEFT JOIN RDB$COLLATIONS co ON f.RDB$COLLATION_ID = co.RDB$COLLATION_ID ' +
      ' AND co.RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID ' +
      'WHERE rf.RDB$RELATION_NAME = :TAB AND rf.RDB$FIELD_NAME = :FLD';
    Q.ParamByName('TAB').AsString := UpperCase(Trim(TableName));
    Q.ParamByName('FLD').AsString := UpperCase(Trim(FieldName));
    Q.Open;

    if Q.IsEmpty then
      Exit;

    Meta.Name := Q.FieldByName('FIELD_NAME').AsString;
    Meta.FieldType := Q.FieldByName('FIELD_TYPE').AsInteger;
    Meta.SubType := Q.FieldByName('FIELD_SUB_TYPE').AsInteger;
    Meta.Scale := Q.FieldByName('FIELD_SCALE').AsInteger;
    Meta.FieldLength := Q.FieldByName('FIELD_LENGTH').AsInteger;
    Meta.CharacterLength := Q.FieldByName('CHAR_LEN').AsInteger;
    Meta.Precision := Q.FieldByName('FIELD_PRECISION').AsInteger;
    Meta.CharsetName := Trim(Q.FieldByName('CHARSET_NAME').AsString);
    Meta.CollationName := Trim(Q.FieldByName('COLLATION_NAME').AsString);
    Meta.NullFlag := Q.FieldByName('NULL_FLAG').AsInteger;
    if not Q.FieldByName('IDENTITY_TYPE').IsNull then
      Meta.IdentityType := Q.FieldByName('IDENTITY_TYPE').AsInteger;
    Meta.IsComputed := (not Q.FieldByName('COMPUTED_SOURCE').IsNull) and
      (Trim(Q.FieldByName('COMPUTED_SOURCE').AsString) <> '');
    Result := True;
  finally
    Q.Free;
  end;
end;

function TFrmMain.FieldMetaToDDL(const Meta: TFieldCopyMeta): string;
begin
  Result := FieldTypeDDL(Meta.FieldType, Meta.SubType, Meta.Scale,
    Meta.FieldLength, Meta.CharacterLength, Meta.Precision,
    Meta.CharsetName, Meta.CollationName);
end;

function TFrmMain.FieldCopyKind(const Meta: TFieldCopyMeta): string;
begin
  case Meta.FieldType of
    7, 8:
      if Meta.SubType in [1, 2] then
        Result := 'numeric'
      else
        Result := 'integer';
    16:
      if Meta.SubType in [1, 2] then
        Result := 'numeric'
      else
        Result := 'integer';
    10, 11, 27:
      Result := 'float';
    12:
      Result := 'date';
    13:
      Result := 'time';
    14, 37:
      Result := 'text';
    23:
      Result := 'boolean';
    35:
      Result := 'timestamp';
    261:
      if Meta.SubType = 1 then
        Result := 'blob_text'
      else
        Result := 'blob_binary';
  else
    Result := 'unknown';
  end;
end;

function TFrmMain.FieldsAreCopyCompatible(const SourceMeta,
  DestMeta: TFieldCopyMeta; out ErrorMessage: string): Boolean;
var
  SourceKind, DestKind: string;
begin
  Result := False;
  ErrorMessage := '';
  SourceKind := FieldCopyKind(SourceMeta);
  DestKind := FieldCopyKind(DestMeta);

  if SameText(SourceMeta.Name, DestMeta.Name) then
  begin
    ErrorMessage := 'Il campo sorgente e il campo destinazione coincidono.';
    Exit;
  end;

  if DestMeta.IsComputed then
  begin
    ErrorMessage := 'Il campo destinazione e'' calcolato e non puo'' essere aggiornato.';
    Exit;
  end;

  if DestMeta.IdentityType >= 0 then
  begin
    ErrorMessage := 'Il campo destinazione e'' un campo identity e non viene sovrascritto automaticamente.';
    Exit;
  end;

  if (SourceKind = 'unknown') or (DestKind = 'unknown') then
  begin
    ErrorMessage := 'Tipo campo non riconosciuto.';
    Exit;
  end;

  if (SourceKind = 'blob_binary') and (DestKind = 'blob_text') then
  begin
    Result := True;
    Exit;
  end;

  if SourceKind <> DestKind then
  begin
    ErrorMessage := 'Tipi non compatibili: ' + FieldMetaToDDL(SourceMeta) +
      ' -> ' + FieldMetaToDDL(DestMeta) + '.';
    Exit;
  end;

  if SourceKind = 'text' then
  begin
    Result := (DestMeta.CharacterLength <= 0) or
      (SourceMeta.CharacterLength <= 0) or
      (DestMeta.CharacterLength >= SourceMeta.CharacterLength);
    if not Result then
      ErrorMessage := 'Il campo destinazione e'' piu'' corto del campo sorgente.';
    Exit;
  end;

  if SourceKind = 'integer' then
  begin
    Result := DestMeta.FieldLength >= SourceMeta.FieldLength;
    if not Result then
      ErrorMessage := 'Il campo numerico destinazione e'' piu'' piccolo del sorgente.';
    Exit;
  end;

  if SourceKind = 'numeric' then
  begin
    Result := (DestMeta.SubType = SourceMeta.SubType) and
      (DestMeta.Precision >= SourceMeta.Precision) and
      (Abs(DestMeta.Scale) >= Abs(SourceMeta.Scale));
    if not Result then
      ErrorMessage := 'Precisione o scala numerica non compatibile.';
    Exit;
  end;

  if SourceKind = 'float' then
  begin
    Result := (DestMeta.FieldType = SourceMeta.FieldType) or
      ((SourceMeta.FieldType in [10, 11]) and (DestMeta.FieldType = 27));
    if not Result then
      ErrorMessage := 'Tipo numerico floating non compatibile.';
    Exit;
  end;

  Result := True;
end;

function TFrmMain.FieldHasNullValues(AConn: TFDConnection; const TableName,
  FieldName: string): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConn;
    Q.SQL.Text := 'SELECT FIRST 1 1 AS HAS_NULL FROM ' +
      QuoteIdent(UpperCase(Trim(TableName))) + ' WHERE ' +
      QuoteIdent(UpperCase(Trim(FieldName))) + ' IS NULL';
    Q.Open;
    Result := not Q.IsEmpty;
  finally
    Q.Free;
  end;
end;

function TFrmMain.SelectDestinationFieldForCopy(const TableName,
  SourceFieldName: string; out DestFieldName: string): Boolean;
var
  Frm: TForm;
  Lbl: TLabel;
  Combo: TComboBox;
  BtnOk, BtnCancel: TButton;
  Q: TFDQuery;
  SourceMeta, DestMeta: TFieldCopyMeta;
  FieldName, ErrorMessage: string;
begin
  Result := False;
  DestFieldName := '';

  if not LoadFieldCopyMeta(FDConn, TableName, SourceFieldName, SourceMeta) then
  begin
    ShowMessage('Campo sorgente non trovato.');
    Exit;
  end;

  Frm := TForm.Create(Self);
  Q := TFDQuery.Create(nil);
  try
    Frm.Caption := 'Copia dati campo';
    Frm.Position := poOwnerFormCenter;
    Frm.BorderStyle := bsDialog;
    Frm.Width := 520;
    Frm.Height := 150;

    Lbl := TLabel.Create(Frm);
    Lbl.Parent := Frm;
    Lbl.Left := 16;
    Lbl.Top := 16;
    Lbl.Caption := 'Campo destinazione compatibile per ' +
      UpperCase(Trim(SourceFieldName)) + ':';

    Combo := TComboBox.Create(Frm);
    Combo.Parent := Frm;
    Combo.Left := 16;
    Combo.Top := 42;
    Combo.Width := 472;
    Combo.Style := csDropDownList;

    Q.Connection := FDConn;
    Q.SQL.Text :=
      'SELECT TRIM(RDB$FIELD_NAME) AS FIELD_NAME ' +
      'FROM RDB$RELATION_FIELDS WHERE RDB$RELATION_NAME = :TAB ' +
      'ORDER BY RDB$FIELD_POSITION';
    Q.ParamByName('TAB').AsString := UpperCase(Trim(TableName));
    Q.Open;
    while not Q.Eof do
    begin
      FieldName := Q.FieldByName('FIELD_NAME').AsString;
      if (not SameText(FieldName, SourceFieldName)) and
         LoadFieldCopyMeta(FDConn, TableName, FieldName, DestMeta) and
         FieldsAreCopyCompatible(SourceMeta, DestMeta, ErrorMessage) then
        Combo.Items.Add(FieldName + '    [' + FieldMetaToDDL(DestMeta) + ']');
      Q.Next;
    end;

    if Combo.Items.Count = 0 then
    begin
      ShowMessage('Non ci sono campi destinazione compatibili in questa tabella.');
      Exit;
    end;

    Combo.ItemIndex := 0;

    BtnOk := TButton.Create(Frm);
    BtnOk.Parent := Frm;
    BtnOk.Caption := 'OK';
    BtnOk.ModalResult := mrOk;
    BtnOk.Left := 296;
    BtnOk.Top := 78;
    BtnOk.Width := 90;

    BtnCancel := TButton.Create(Frm);
    BtnCancel.Parent := Frm;
    BtnCancel.Caption := 'Annulla';
    BtnCancel.ModalResult := mrCancel;
    BtnCancel.Left := 398;
    BtnCancel.Top := 78;
    BtnCancel.Width := 90;

    Frm.ActiveControl := Combo;
    if Frm.ShowModal = mrOk then
    begin
      DestFieldName := Trim(Copy(Combo.Text, 1, Pos('[', Combo.Text) - 1));
      Result := DestFieldName <> '';
    end;
  finally
    Q.Free;
    Frm.Free;
  end;
end;

procedure TFrmMain.CopiaDatiDaCampoACampo(const TableName,
  SourceFieldName: string);
var
  DestFieldName, ErrorMessage, SQLText, SourceExpr: string;
  SourceMeta, DestMeta: TFieldCopyMeta;
  Q: TFDQuery;
  Rows: Integer;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EnsureCanWriteActiveDatabase('copiare dati tra campi') then
    Exit;

  if not SelectDestinationFieldForCopy(TableName, SourceFieldName, DestFieldName) then
    Exit;

  if not LoadFieldCopyMeta(FDConn, TableName, SourceFieldName, SourceMeta) or
     not LoadFieldCopyMeta(FDConn, TableName, DestFieldName, DestMeta) then
  begin
    ShowMessage('Impossibile leggere i metadati dei campi selezionati.');
    Exit;
  end;

  if not FieldsAreCopyCompatible(SourceMeta, DestMeta, ErrorMessage) then
  begin
    MessageDlg(ErrorMessage, mtWarning, [mbOK], 0);
    Exit;
  end;

  if (DestMeta.NullFlag = 1) and FieldHasNullValues(FDConn, TableName, SourceFieldName) then
  begin
    MessageDlg('Il campo sorgente contiene valori NULL, ma il campo destinazione e'' NOT NULL.' +
      sLineBreak + 'La copia viene annullata per evitare errori o dati incompleti.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  if MessageDlg('Copiare i dati da ' + UpperCase(Trim(SourceFieldName)) +
    ' a ' + UpperCase(Trim(DestFieldName)) + ' nella tabella ' +
    UpperCase(Trim(TableName)) + '?' + sLineBreak + sLineBreak +
    'Il campo destinazione verra'' sovrascritto su tutti i record.',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  SourceExpr := QuoteIdent(UpperCase(Trim(SourceFieldName)));
  if (FieldCopyKind(SourceMeta) = 'blob_binary') and
     (FieldCopyKind(DestMeta) = 'blob_text') then
    SourceExpr := 'CAST(' + SourceExpr + ' AS ' + FieldMetaToDDL(DestMeta) + ')';

  SQLText := 'UPDATE ' + QuoteIdent(UpperCase(Trim(TableName))) +
    ' SET ' + QuoteIdent(UpperCase(Trim(DestFieldName))) + ' = ' + SourceExpr;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDConn;
    Q.SQL.Text := SQLText;
    FDConn.StartTransaction;
    try
      Q.ExecSQL;
      Rows := Q.RowsAffected;
      FDConn.Commit;
      ShowMessage('Copia completata.' + sLineBreak +
        'Record aggiornati: ' + IntToStr(Rows));
      qryDati.Connection := FDConn;
      ConfiguraQueryDatiPerTabella(TableName);
      qryDati.Close;
      qryDati.SQL.Text := 'SELECT * FROM ' + QuoteIdent(UpperCase(Trim(TableName)));
      qryDati.Open;
    except
      on E: Exception do
      begin
        FDConn.Rollback;
        MessageDlg('Errore durante la copia campo. Rollback eseguito.' +
          sLineBreak + E.Message, mtError, [mbOK], 0);
      end;
    end;
  finally
    Q.Free;
  end;
end;

procedure TFrmMain.ConvertiBlobBinarioInBlobTesto(const TableName,
  FieldName: string);
var
  SourceMeta, ExistingMeta: TFieldCopyMeta;
  NewFieldName, ErrorMessage, AddSQL, UpdateSQL, LastError, UsedCharset: string;
  CreatedNewField: Boolean;
  CharsetIndex: Integer;
const
  AutoCharsets: array[0..3] of string = ('UTF8', 'WIN1252', 'ISO8859_1', 'NONE');
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EnsureCanWriteActiveDatabase('convertire un campo BLOB') then
    Exit;

  if not LoadFieldCopyMeta(FDConn, TableName, FieldName, SourceMeta) then
  begin
    ShowMessage('Campo BLOB sorgente non trovato.');
    Exit;
  end;

  if not ((SourceMeta.FieldType = 261) and (SourceMeta.SubType = 0)) then
  begin
    ShowMessage('Questa funzione parte solo da un campo BLOB SUB_TYPE 0.');
    Exit;
  end;

  NewFieldName := UpperCase(Trim(FieldName)) + '_TXT';
  if not InputQuery('Converti BLOB in testo',
    'Nome del nuovo campo BLOB SUB_TYPE 1 (TEXT):', NewFieldName) then
    Exit;

  NewFieldName := UpperCase(Trim(NewFieldName));
  if not ValidObjectName(NewFieldName, ErrorMessage) then
  begin
    MessageDlg(ErrorMessage, mtWarning, [mbOK], 0);
    Exit;
  end;

  CreatedNewField := False;
  if LoadFieldCopyMeta(FDConn, TableName, NewFieldName, ExistingMeta) then
  begin
    if not ((ExistingMeta.FieldType = 261) and (ExistingMeta.SubType = 1)) then
    begin
      ShowMessage('Esiste gia'' un campo con questo nome, ma non e'' BLOB SUB_TYPE 1.');
      Exit;
    end;

    if MessageDlg('Il campo ' + NewFieldName + ' esiste gia'' ed e'' BLOB SUB_TYPE 1.' +
      sLineBreak + 'Vuoi usarlo come destinazione e copiare i dati da ' +
      UpperCase(Trim(FieldName)) + '?',
      mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;
  end
  else
  begin
    CreatedNewField := True;

    if MessageDlg('Creare il nuovo campo ' + NewFieldName +
      ' come BLOB SUB_TYPE 1 CHARACTER SET UTF8 e copiarvi i dati da ' +
      UpperCase(Trim(FieldName)) + '?' + sLineBreak + sLineBreak +
      'Il campo originale non verra'' eliminato.',
      mtWarning, [mbYes, mbNo], 0) <> mrYes then
      Exit;
  end;

  AddSQL := 'ALTER TABLE ' + QuoteIdent(UpperCase(Trim(TableName))) +
    ' ADD ' + QuoteIdent(NewFieldName) + ' BLOB SUB_TYPE 1 CHARACTER SET UTF8';

  try
    if CreatedNewField then
    begin
      FDConn.StartTransaction;
      try
        FDConn.ExecSQL(AddSQL);
        FDConn.Commit;
      except
        on E: Exception do
        begin
          if FDConn.InTransaction then
            FDConn.Rollback;
          MessageDlg('Errore durante la creazione del campo BLOB testo.' +
            sLineBreak + E.Message, mtError, [mbOK], 0);
          Exit;
        end;
      end;
    end;

    LastError := '';
    UsedCharset := '';
    for CharsetIndex := Low(AutoCharsets) to High(AutoCharsets) do
    begin
      UpdateSQL := 'UPDATE ' + QuoteIdent(UpperCase(Trim(TableName))) +
        ' SET ' + QuoteIdent(NewFieldName) + ' = CAST(' +
        QuoteIdent(UpperCase(Trim(FieldName))) +
        ' AS BLOB SUB_TYPE 1 CHARACTER SET ' + AutoCharsets[CharsetIndex] + ')';

      FDConn.StartTransaction;
      try
        FDConn.ExecSQL(UpdateSQL);
        FDConn.Commit;
        UsedCharset := AutoCharsets[CharsetIndex];
        Break;
      except
        on E: Exception do
        begin
          LastError := AutoCharsets[CharsetIndex] + ': ' + E.Message;
          if FDConn.InTransaction then
            FDConn.Rollback;
        end;
      end;
    end;

    if UsedCharset = '' then
      raise Exception.Create('Conversione automatica non riuscita.' +
        sLineBreak + 'Ultimo tentativo: ' + LastError);

    RefreshDatabaseNode(SelectedDatabasePath);
    CaricaStrutturaTabellaLocale(TableName);
    ShowMessage('Conversione completata.' + sLineBreak +
      'Nuovo campo: ' + NewFieldName + sLineBreak +
      'Codifica riconosciuta automaticamente: ' + UsedCharset + sLineBreak +
      'Il campo originale e'' rimasto invariato.');
  except
    on E: Exception do
    begin
      if FDConn.InTransaction then
        FDConn.Rollback;
      MessageDlg('Errore durante la conversione BLOB. Rollback eseguito.' +
        sLineBreak + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMain.menuCopiaDatiCampoClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := tvObjects.Selected;
  if (Node = nil) or (Node.Parent = nil) or
     (not IsObjectNodeInCategory(Node.Parent, 'Tables')) then
    Exit;

  CopiaDatiDaCampoACampo(Node.Parent.Text, Node.Text);
end;

procedure TFrmMain.menuConvertiBlobTestoClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := tvObjects.Selected;
  if (Node = nil) or (Node.Parent = nil) or
     (not IsObjectNodeInCategory(Node.Parent, 'Tables')) then
    Exit;

  ConvertiBlobBinarioInBlobTesto(Node.Parent.Text, Node.Text);
end;



procedure TFrmMain.menuEliminaCampoClick(Sender: TObject);
var
  Node: TTreeNode;
  TableName, FieldName: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EnsureCanWriteActiveDatabase('eliminare campi') then
    Exit;

  Node := tvObjects.Selected;
  if (Node = nil) or (Node.Parent = nil) or
     (not IsObjectNodeInCategory(Node.Parent, 'Tables')) then Exit;

  FieldName := UpperCase(Node.Text);
  TableName := UpperCase(Node.Parent.Text);

  if MessageDlg('Eliminare il campo ' + FieldName + ' dalla tabella ' + TableName + '?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      FDConn.ExecSQL('ALTER TABLE ' + TableName + ' DROP ' + FieldName);
      Node.Delete;
      ShowMessage('Campo rimosso.');
    except
      on E: Exception do
        MessageDlg('Errore: ' + E.Message, mtError, [mbOK], 0);
    end;

    CaricaStrutturaTabellaLocale(TableName);

  end;
end;



procedure TFrmMain.menuEliminaTabellaClick(Sender: TObject);
var
  Node: TTreeNode;
  TableName: string;
begin
  if not EnsureSelectedConnectedDatabase then
    Exit;

  if not EnsureCanWriteActiveDatabase('eliminare tabelle') then
    Exit;

  Node := tvObjects.Selected;
  if not IsObjectNodeInCategory(Node, 'Tables') then Exit;

  TableName := UpperCase(Node.Text);

  if MessageDlg('ATTENZIONE: Eliminare definitivamente la tabella ' + TableName + '?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      FDConn.ExecSQL('DROP TABLE ' + TableName);
      // Rimuoviamo il nodo dall'albero senza ricaricare tutto
      Node.Delete;
      ShowMessage('Tabella eliminata.');
    except
      on E: Exception do
        MessageDlg('Errore: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;



procedure TFrmMain.SalvaDatabaseSuFile(APath: string);
var
  Ini: TIniFile;
begin
  if (Trim(APath) = '') then Exit; // Non salvare se il percorso è vuoto

  Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
  try
    // Usiamo il percorso come Chiave. Se esiste già, sovrascrive lo stesso valore.
    Ini.WriteString('DATABASES', APath, APath);
  finally
    Ini.Free;
  end;
end;

procedure TFrmMain.CaricaDatabaseDaFile;
var
  Ini: TIniFile;
  ListaDB: TStringList;
  i: Integer;
  LocalNode, DBNode: TTreeNode;
begin
  LocalNode := tvObjects.Items[0].Item[0]; // Assume che Localhost sia il secondo nodo (indice 1)

  Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
  ListaDB := TStringList.Create;
  try
    Ini.ReadSectionValues('DATABASES', ListaDB);
    for i := 0 to ListaDB.Count - 1 do
    begin
      // Aggiunge ogni DB salvato sotto il nodo Localhost
      DBNode := tvObjects.Items.AddChild(LocalNode, ListaDB.ValueFromIndex[i]);
      DBNode.ImageIndex := 2; // Icona Database (Impostala nella tua ImageList)
      DBNode.SelectedIndex := 2;
    end;
  finally
    ListaDB.Free;
    Ini.Free;
  end;
end;


procedure TfrmMain.chkOnOffClick(Sender: TObject);
begin
  // Se la griglia non ha un DataSource collegato, non facciamo nulla
  if not Assigned(dbgDati.DataSource) then Exit;

  if chkOnOff.Checked then
  begin
    if IsActiveDatabaseReadOnly then
    begin
      chkOnOff.Checked := False;
      dbgDati.ReadOnly := True;
      EnsureCanWriteActiveDatabase('attivare la scrittura sui dati');
      Exit;
    end;

    // STATO: LETTURA / SCRITTURA
    dbgDati.ReadOnly := False;
    chkOnOff.Caption := 'Scrittura attiva';
    chkOnOff.Font.Color := clRed;      // Rosso per indicare "attenzione"
    chkOnOff.Font.Style := []; // [fsBold];   // Grassetto
  end
  else
  begin
    // STATO: SOLA LETTURA
    dbgDati.ReadOnly := True;
    chkOnOff.Caption := 'Sola lettura';
    chkOnOff.Font.Color := clWindowText; // Colore standard
    chkOnOff.Font.Style := [];           // Stile normale
  end;
end;



procedure TFrmMain.InizializzaAlbero;
var
  RootNode, ServerNode, DBNode: TTreeNode;
  Ini: TIniFile;
  SrvList, DBList: TStringList;
  i, j: Integer;
begin
  tvObjects.Items.BeginUpdate;
  SrvList := TStringList.Create;
  DBList := TStringList.Create;
  Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
  try
    tvObjects.Items.Clear;

    // Livello 0: Home
    RootNode := tvObjects.Items.Add(nil, 'FB Manager Home');
    RootNode.ImageIndex := 0;
    RootNode.SelectedIndex := 0;

    Ini.ReadSection('SERVERS', SrvList);
    for i := 0 to SrvList.Count - 1 do
    begin
      // Livello 1: Server
      ServerNode := tvObjects.Items.AddChild(RootNode, SrvList[i]);
      ServerNode.ImageIndex := 1;
      ServerNode.SelectedIndex := 1;

      DBList.Clear;
      Ini.ReadSectionValues('DATABASES', DBList);
      for j := 0 to DBList.Count - 1 do
      begin
        if SameText(DBList.ValueFromIndex[j], SrvList[i]) then
        begin
          // Livello 2: Database
          DBNode := tvObjects.Items.AddChild(ServerNode, DBList.Names[j]);
          DBNode.ImageIndex := 2;
          DBNode.SelectedIndex := 2;
        end;
      end;

      // --- CORREZIONE 1: Espandi il server per mostrare i database caricati ---
      ServerNode.Expand(False);
    end;

    // --- CORREZIONE 2: Espandi la Root per mostrare i Server ---
    RootNode.Expand(False);

    // Forza lo scroll in alto così non parte "a metà" se hai molti server
    tvObjects.TopItem := RootNode;

  finally
    SrvList.Free;
    DBList.Free;
    Ini.Free;
    tvObjects.Items.EndUpdate;
  end;
end;




procedure TFrmMain.ConnettiDB;
var
  PathLocale: string;
begin
  PathLocale := Trim(txtDatabase.Text).Replace('"', '');

  if ConnectDatabasePath(PathLocale) then
    Exit;
end;




procedure TFrmMain.dbgDatiDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  // Se la riga è selezionata, non cambiamo il colore standard di Windows
  if gdSelected in State then Exit;

  // Coloriamo le righe alterne (Pari = Bianco, Dispari = Grigio chiaro)
  if qryDati.RecNo mod 2 = 0 then
    dbgDati.Canvas.Brush.Color := clWindow
  else
    dbgDati.Canvas.Brush.Color := $00F4F4F4; // Un grigio molto tenue

  dbgDati.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;



procedure TFrmMain.DisconnettiDB1Click(Sender: TObject);
begin
// 1. Chiediamo conferma (opzionale, ma consigliato se ci sono dati non salvati)
  if (FDatabaseConnections = nil) or (FDatabaseConnections.Count = 0) then
  begin
    ShowMessage('Nessun database attualmente connesso.');
    Exit;
  end;

  try
    CloseAllDatabaseConnections;

    // 3. PULIZIA INTERFACCIA (Il tocco del "Programmone")

    // Svuotiamo l'albero delle tabelle
    tvObjects.Items.Clear;

    // Chiudiamo la query dei dati per svuotare la Grid
    qryDati.Close;

    // Puliamo i testi di stato
    txtDatabase.Text := '';
    StatusBar.Panels[0].Text := 'Disconnesso.';

    ShowMessage('Database disconnesso con successo.');

  except
    on E: Exception do
      ShowMessage('Errore durante la disconnessione: ' + E.Message);
  end;
end;

procedure TFrmMain.Esci1Click(Sender: TObject);
begin
//lose scatena onclosequery
Close;
end;

procedure TFrmMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  // Chiediamo conferma con un dialogo moderno
  if MessageDlg('Sei sicuro di voler uscire dal FB Manager?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    // Prima di chiudere, assicuriamoci di lasciare il DB in ordine
    try
      CloseAllDatabaseConnections;
    except
      // Ignoriamo eventuali errori in chiusura per non bloccare l'uscita
    end;
    CanClose := True; // Chiude l'app
  end
  else
    CanClose := False; // Annulla la chiusura
end;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
  DoubleBuffered := True;
  tvObjects.DoubleBuffered := True;
  dbgDati.DoubleBuffered := True;
  qryDati.AfterOpen := qryDatiAfterOpen;
  ToolBar1.ParentColor := False;
  ToolBar1.Color := clBtnFace;
  ToolBar1.DrawingStyle := dsGradient;
  ToolBar1.GradientStartColor := clBtnFace;
  ToolBar1.GradientEndColor := clBtnFace;

  FDatabaseConnections := TObjectDictionary<string, TFDConnection>.Create([doOwnsValues]);
  FReadOnlyDatabasePaths := TDictionary<string, string>.Create;
  FActiveDatabasePath := '';
  FCopiedDatabasePath := '';
  FCopiedCategoryName := '';
  FCopiedObjectName := '';
  ConfigureFirebirdClient(False);
  InizializzaAlbero;
end;

procedure TFrmMain.Splitter1CanResize(Sender: TObject; var NewSize: Integer;
  var Accept: Boolean);
const
  MinTreeWidth = 180;
  MinGridWidth = 360;
var
  MaxTreeWidth: Integer;
begin
  MaxTreeWidth := ClientWidth - Splitter1.Width - MinGridWidth;
  if MaxTreeWidth < MinTreeWidth then
    MaxTreeWidth := MinTreeWidth;

  if NewSize < MinTreeWidth then
    NewSize := MinTreeWidth
  else if NewSize > MaxTreeWidth then
    NewSize := MaxTreeWidth;

  Accept := True;
end;

procedure TFrmMain.FormDestroy(Sender: TObject);
begin
  CloseAllDatabaseConnections;
  FDatabaseConnections.Free;
  FReadOnlyDatabasePaths.Free;
end;

procedure TFrmMain.MenuNuovaTabellaClick(Sender: TObject);
var
  MioPath: string;
begin
  // Verifichiamo prima se siamo connessi a un database!
  if not FDConn.Connected then
  begin
    ShowMessage('Devi prima aprire o creare un Database!');
    Exit;
  end;

  if not EnsureCanWriteActiveDatabase('creare tabelle') then
    Exit;

  //Controllo se ho cliccato sul database che è effettivamente connesso
  //e a cui verrà aggiunta la tabella
  MioPath := txtDatabase.text;

  if IsConnectedToSpecificDB(MioPath) then
  begin
    // Sei già connesso al database giusto!
        FrmTableEditor := TFrmTableEditor.Create(Self);
      try
        // Se il Wizard chiude con mrOk (perché il tasto Crea ha avuto successo)
        if FrmTableEditor.ShowModal = mrOk then
        begin
          // Aggiorniamo l'albero per vedere la nuova creatura
          AggiornaAlbero;
          StatusBar.SimpleText := 'Tabella creata con successo.';
        end;
      finally
        FrmTableEditor.Free;
      end;
  end
    else
  begin
    ShowMessage('Attenzione il Database selezionato non è connesso al Server. Seleziona quello realmente connesso!');
  end;
end;

procedure TFrmMain.MenuNuovoDBClick(Sender: TObject);
begin
  FrmNewDB := TFrmNewDB.Create(Self);
  try
    // La maschera si apre e l'utente lavora...
    if FrmNewDB.ShowModal = mrOk then
    begin
      if not ConfigureFirebirdClient(False) then
        Exit;

      // Se arriviamo qui, il percorso in FrmNewDB.edtPath.Text è GIÀ CORRETTO e COMPLETO
      FDConn.Close;
      FDConn.Params.Clear;

      FDConn.Params.Add('DriverID=FB');
      FDConn.Params.Add('Database=' + FrmNewDB.edtPath.Text);
      FDConn.Params.Add('User_Name=' + FrmNewDB.edtUser.Text);
      FDConn.Params.Add('Password=' + FrmNewDB.edtPass.Text);
      FDConn.Params.Add('CharacterSet=' + FrmNewDB.cmbCharset.Text);
      FDConn.Params.Add('PageSize=' + FrmNewDB.cmbPageSize.Text);

      // Dialect: Se l'indice è 0 -> '1', se è 1 -> '3'
      //FDConn.Params.Add('SQLDialect=' + IntToStr(FrmNewDB.rgDialect.ItemIndex * 2 + 1));
      FDConn.Params.Add('SQLDialect=' + FrmNewDB.cmbDialect.Text);

      // IL COMANDO DI CREAZIONE
      FDConn.Params.Add('CreateDatabase=Yes');

      try
        FDConn.Open;
        txtDatabase.Text := FrmNewDB.edtPath.Text; // Aggiorna il percorso nel Main
        AggiornaAlbero; // Sarà vuoto, ma almeno confermiamo la connessione
        ShowMessage('Perfetto! Database creato: ' + ExtractFileName(txtDatabase.Text));
      except
        on E: Exception do
          ShowMessage('Errore tecnico Firebird: ' + E.Message);
      end;
    end;
  finally
    FrmNewDB.Free;
  end;
end;

//-------------------------------------------------------

procedure TfrmMain.miModificaTabellaClick(Sender: TObject);
var
  Editor: TFrmTableEditor;
  TableName: string;
begin
  miModificaTabella.Tag := 1;
  if not EnsureCanWriteActiveDatabase('modificare tabelle') then
    Exit;

  // Verifichiamo che sia selezionata una tabella
  if not IsObjectNodeInCategory(tvObjects.Selected, 'Tables') then Exit;

  TableName := UpperCase(Trim(tvObjects.Selected.Text));

  // Creiamo l'istanza dell'editor
  Editor := TFrmTableEditor.Create(Self);
  try
    // Passiamo il nome al componente Edit nell'editor
    Editor.edtTableName.Text := TableName;

    // Chiamiamo la procedura INTERNA all'editor per caricare la DBGrid
    Editor.MostraStruttura(TableName);

    // Mostriamo il form
    Editor.ShowModal;

    // Se necessario, dopo la chiusura, rinfreschiamo l'albero del Main
    // InizializzaAlbero;
  finally
    Editor.Free;
  end;


end;

//-------------------------------------------------------------------

procedure TfrmMain.TestStrutturaTabella(const NomeTabella: string);
var
  CleanName: string;
begin
    //per testare il reverse enginering
   {if tvObjects.Selected <> nil then
    TestStrutturaTabella(tvObjects.Selected.Text);
    exit; }

  // 1. Pulizia del nome: Firebird vuole il maiuscolo per i nomi standard
  CleanName := UpperCase(Trim(NomeTabella));

  if not FDConn.Connected then
  begin
    ShowMessage('Database non connesso!');
    Exit;
  end;

  try
    qryDati.Close;
    qryDati.SQL.Clear;

    // Usiamo una query semplificata che ci mostri i metadati direttamente nella Grid
    qryDati.SQL.Add('SELECT ');
    qryDati.SQL.Add('  TRIM(rf.RDB$FIELD_NAME) AS NOME_CAMPO,');
    qryDati.SQL.Add('  f.RDB$FIELD_TYPE AS CODICE_TIPO,');
    qryDati.SQL.Add('  f.RDB$FIELD_LENGTH AS LUNGHEZZA,');
    qryDati.SQL.Add('  CASE rf.RDB$NULL_FLAG WHEN 1 THEN ''NOT NULL'' ELSE ''NULLABLE'' END AS NULL_LOGIC,');
    qryDati.SQL.Add('  TRIM(rf.RDB$DEFAULT_SOURCE) AS DEFAULT_VAL');
    qryDati.SQL.Add('FROM RDB$RELATION_FIELDS rf');
    qryDati.SQL.Add('JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME');
    qryDati.SQL.Add('WHERE TRIM(rf.RDB$RELATION_NAME) = :TAB');
    qryDati.SQL.Add('ORDER BY rf.RDB$FIELD_POSITION');

    qryDati.ParamByName('TAB').AsString := CleanName;

    qryDati.Open;

    if qryDati.IsEmpty then
      ShowMessage('Attenzione: Nessun metadato trovato per ' + CleanName + '. Verifica se il nome è corretto.')
    else
      ShowMessage('Caricati ' + IntToStr(qryDati.RecordCount) + ' campi nella griglia.');

  except
    on E: Exception do
      ShowMessage('Errore durante il test: ' + E.Message);
  end;
end;




//-------------------------------------------------------------------

procedure TFrmMain.mnuRegisterNewDBClick(Sender: TObject);
var
  SelectedNode: TTreeNode;
  ServerIP: string;
  Ini: TIniFile;
begin
  SelectedNode := tvObjects.Selected;

  // Controllo: dobbiamo essere su un nodo Server (Livello 1) per aggiungere un DB
  if (SelectedNode = nil) or (SelectedNode.Level <> 1) then
  begin
    ShowMessage('Seleziona prima un Server dalla lista col tasto destro.');
    Exit;
  end;

  ServerIP := SelectedNode.Text; // Recuperiamo l'IP (es. 127.0.0.1)

  if dlgOpenDB.Execute then
  begin
    Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
    try
      // IMPORTANTE: Salviamo il percorso del DB (Chiave) associato all'IP (Valore)
      // Sezione [DATABASES] -> C:\Percorso\DB.FDB = 127.0.0.1
      Ini.WriteString('DATABASES', dlgOpenDB.FileName, ServerIP);
    finally
      Ini.Free;
    end;

    // Rinfreschiamo l'albero per vedere il nuovo DB sotto il server giusto
    InizializzaAlbero;

    // Espandiamo il server per mostrare il risultato
    SelectedNode.Expand(False);

    StatusBar.SimpleText := 'Database registrato sul server ' + ServerIP;
  end;
end;



procedure TFrmMain.mnuRegisterNewServerClick(Sender: TObject);
var
  NuovoServer: string;
  Ini: TIniFile;
begin
  // 1. Usiamo InputQuery per chiedere l'IP o il nome del Server
  NuovoServer := '127.0.0.1'; // Valore suggerito di default

  if InputQuery('Nuovo Server Firebird', 'Inserisci l''indirizzo IP o l''Host del server:', NuovoServer) then
  begin
    NuovoServer := Trim(NuovoServer);

    // 2. Controllo: non procediamo se la stringa è vuota
    if NuovoServer = '' then
    begin
      ShowMessage('Operazione annullata: il nome del server non può essere vuoto.');
      Exit;
    end;

    // 3. Salvataggio nel file INI nella sezione [SERVERS]
    Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
    try
      // Usiamo il nome del server come Chiave e come Valore
      Ini.WriteString('SERVERS', NuovoServer, NuovoServer);
    finally
      Ini.Free;
    end;

    // 4. Aggiornamento immediato della TreeView
    // Questa funzione rileggerà l'INI e mostrerà il nuovo server
    InizializzaAlbero;

    StatusBar.SimpleText := 'Server ' + NuovoServer + ' aggiunto correttamente.';
  end;
end;

procedure TFrmMain.mnuRemoveServerClick(Sender: TObject);
var
  SelectedNode: TTreeNode;
  Ini: TIniFile;
  ServerNome: string;
  DBList: TStringList;
  i: Integer;
begin
  SelectedNode := tvObjects.Selected;

  // Verifichiamo che sia un nodo Server (Livello 1)
  if (SelectedNode <> nil) and (SelectedNode.Level = 1) then
  begin
    ServerNome := SelectedNode.Text;

    if MessageDlg('Vuoi rimuovere definitivamente il server "' + ServerNome + '" e TUTTI i database associati?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      // 1. Se siamo connessi a un DB di questo server, chiudiamo la connessione
      if FDConn.Connected then
        FDConn.Close;

      Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
      DBList := TStringList.Create;
      try
        // 2. Cancelliamo il server dalla sezione principale
        Ini.DeleteKey('SERVERS', ServerNome);

        // 3. PULIZIA ORFANI: Cerchiamo tutti i DB che appartengono a questo server
        Ini.ReadSectionValues('DATABASES', DBList);
        for i := 0 to DBList.Count - 1 do
        begin
          // Se il valore (destra dell'uguale) è il nome del server, cancelliamo la chiave
          if SameText(DBList.ValueFromIndex[i], ServerNome) then
            Ini.DeleteKey('DATABASES', DBList.Names[i]);
        end;

      finally
        DBList.Free;
        Ini.Free;
      end;

      // 4. REFRESH: L'albero ora leggerà l'INI pulito
      InizializzaAlbero;

      StatusBar.SimpleText := 'Server e database rimossi: ' + ServerNome;
    end;
  end;
end;



procedure TFrmMain.mnuDisconnectClick(Sender: TObject);
var
  SelectedNode: TTreeNode;
begin
  SelectedNode := tvObjects.Selected;

  // Verifichiamo che sia un nodo Database (Livello 2)
  if (SelectedNode <> nil) and (SelectedNode.Level = 2) then
  begin
    // Se è il database attualmente aperto nella connessione, lo chiudiamo
    DisconnectDatabasePath(SelectedNode.Text);

    // Puliamo i figli (tabelle e campi) ma lasciamo il nodo DB nell'elenco
    SelectedNode.DeleteChildren;
    SelectedNode.Collapse(False);

    StatusBar.SimpleText := 'Database scollegato: ' + SelectedNode.Text;
  end;
end;



procedure TFrmMain.mnuUnregisterDBClick(Sender: TObject);
var
  SelectedNode: TTreeNode;
  Ini: TIniFile;
begin
  SelectedNode := tvObjects.Selected;

  // Verifichiamo che sia un nodo Database (Livello 2)
  if (SelectedNode <> nil) and (SelectedNode.Level = 2) then
  begin
    if MessageDlg('Vuoi rimuovere il database "' + ExtractFileName(SelectedNode.Text) + '" dalla lista dei preferiti?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      // 1. Chiudiamo la connessione se è quella attiva
      DisconnectDatabasePath(SelectedNode.Text);

      // 2. Rimuoviamo il percorso dal file INI
      Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
      try
        // Usiamo il testo del nodo (il percorso) come chiave per cancellarlo
        Ini.DeleteKey('DATABASES', SelectedNode.Text);
      finally
        Ini.Free;
      end;

      // 3. Lo cancelliamo visivamente dalla TreeView
      SelectedNode.Delete;

      StatusBar.SimpleText := 'Registrazione database annullata.';
    end;
  end;
end;



procedure TfrmMain.popTreePopup(Sender: TObject);
var
  Node: TTreeNode;
  DBNode: TTreeNode;
  P: TPoint;
  IsThisDbConnected, CanWriteDB: Boolean;
  FieldConn: TFDConnection;
  FieldMeta: TFieldCopyMeta;
begin
  // Intercettiamo il nodo sotto il mouse
  P := tvObjects.ScreenToClient(Mouse.CursorPos);
  Node := tvObjects.GetNodeAt(P.X, P.Y);

  if not Assigned(Node) then Exit;
  Node.Selected := True;
  CanWriteDB := not IsActiveDatabaseReadOnly;

  // 1. RESET TOTALE: Nascondiamo tutto all'inizio
  mnuRegisterNewServer.Visible := False;
  mnuRemoveServer.Visible      := False;
  mnuRegisterNewDB.Visible     := False;
  mnuUnregisterDB.Visible      := False;
  mnuDisconnect.Visible        := False;
  menuConnettiDB.Visible       := False;
  menuConfrontaDatabase.Visible := False;
  menuCopiaStrutturaDatabase.Visible := False;
  miModificaTabella.Visible    := False;
  menuEliminaTabella.Visible   := False;
  menuEliminaCampo.Visible     := False;
  menuCopiaDatiCampo.Visible   := False;
  menuConvertiBlobTesto.Visible := False;
  VisualizzaStruttura1.Visible := False;
  popCreaNuovaTabella.Visible  := False;
  menuCopiaTabella.Visible     := False;
  menuConfrontaTabella.Visible := False;
  menuEsportaDDLTabella.Visible := False;
  menuCopiaOggetto.Visible     := False;
  menuSpostaOggetto.Visible    := False;
  menuIncollaOggetto.Visible   := False;
  menuNuovoGeneratore.Visible  := False;
  menuNuovaView.Visible        := False;
  menuNuovaProcedura.Visible   := False;
  menuNuovoTrigger.Visible     := False;
  menuNuovoDominio.Visible     := False;
  menuNuovoIndice.Visible      := False;
  menuNuovaException.Visible   := False;
  menuNuovoRuolo.Visible       := False;
  menuModificaOggetto.Visible  := False;
  menuEliminaOggetto.Visible   := False;

  // 2. LOGICA PER LIVELLO
  case Node.Level of
    0: mnuRegisterNewServer.Visible := True; // Livello Root/Server List

    1: begin // Livello Server specifico
         mnuRegisterNewDB.Visible := True;
         mnuRemoveServer.Visible  := True;
       end;

    2: begin // LIVELLO DATABASE
         mnuUnregisterDB.Visible := True;

         // Verifichiamo se QUESTO specifico database è quello attivo in FDConn
         // Usiamo la tua funzione IsConnectedToSpecificDB passando il testo del nodo (o il path se salvato nel Data)
         IsThisDbConnected := IsConnectedToSpecificDB(Node.Text);

         if IsThisDbConnected then
         begin
           // SE CONNESSO: Posso disconnettere; le creazioni stanno nelle cartelle oggetto.
           mnuDisconnect.Visible       := True;
           menuConfrontaDatabase.Visible := True;
           menuCopiaStrutturaDatabase.Visible := True;
           menuConnettiDB.Visible      := False; // Inutile se già connesso
         end
         else
         begin
           // SE NON CONNESSO: Posso solo connetterlo
           menuConnettiDB.Visible      := True;
           popCreaNuovaTabella.Visible := False;
           mnuDisconnect.Visible       := False;
         end;
       end;

    3: begin // Cartella oggetti database: Tables, Views, Procedures...
         if FDConn.Connected and (DatabaseNodeOf(Node) <> nil) and
            IsConnectedToSpecificDB(DatabaseNodeOf(Node).Text) then
         begin
           menuIncollaOggetto.Visible := CanWriteDB and CanPasteCopiedObjectToNode(Node);
           if (CanWriteDB) and SameText(Node.Text, 'Generators') then
             menuNuovoGeneratore.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Tables') then
             popCreaNuovaTabella.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Views') then
             menuNuovaView.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Procedures') then
             menuNuovaProcedura.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Triggers') then
             menuNuovoTrigger.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Domains') then
             menuNuovoDominio.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Indexes') then
             menuNuovoIndice.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Exceptions') then
             menuNuovaException.Visible := True
           else if (CanWriteDB) and SameText(Node.Text, 'Roles') then
             menuNuovoRuolo.Visible := True;
         end;
       end;

    4: begin // Oggetto dentro una cartella
         // Mostriamo i menu di gestione tabella solo se il database padre è connesso
         if FDConn.Connected and (DatabaseNodeOf(Node) <> nil) and
            IsConnectedToSpecificDB(DatabaseNodeOf(Node).Text) then
         begin
           menuEsportaDDLTabella.Visible := True;
           menuCopiaOggetto.Visible := True;
           if IsObjectNodeInCategory(Node, 'Tables') then
           begin
             miModificaTabella.Visible    := CanWriteDB;
             menuEliminaTabella.Visible   := CanWriteDB;
             VisualizzaStruttura1.Visible := True;
             menuCopiaTabella.Visible     := True;
             menuConfrontaTabella.Visible := True;
           end;
           if IsManagedMetadataCategory(ObjectCategoryOfNode(Node)) then
           begin
             menuSpostaOggetto.Visible   := CanWriteDB;
             menuModificaOggetto.Visible := CanWriteDB;
             menuEliminaOggetto.Visible  := CanWriteDB;
           end;
         end;
       end;

    5: begin // LIVELLO CAMPO
         DBNode := DatabaseNodeOf(Node);
         if (DBNode <> nil) and (Node.Parent <> nil) and
            IsObjectNodeInCategory(Node.Parent, 'Tables') then
         begin
           FieldConn := ConnectionForDatabasePath(DBNode.Text);
           if (FieldConn <> nil) and FieldConn.Connected then
           begin
             menuEliminaCampo.Visible := CanWriteDB;
             menuCopiaDatiCampo.Visible := CanWriteDB;
             menuConvertiBlobTesto.Visible := CanWriteDB and
               LoadFieldCopyMeta(FieldConn, Node.Parent.Text, Node.Text, FieldMeta) and
               (FieldMeta.FieldType = 261) and (FieldMeta.SubType = 0);
           end;
         end;

       end;
  end;
end;



procedure TFrmMain.btnConnectClick(Sender: TObject);
var
  PathLocale: string;
begin
  // Puliamo il percorso da ogni spazio o virgoletta
  PathLocale := Trim(txtDatabase.Text).Replace('"', '');

  if ConnectDatabasePath(PathLocale) then
  begin
    AggiornaAlbero;
    StatusBar.Panels[0].Text := 'Connesso.';
    ShowMessage('CONNESSO!');
  end;

  //Salvo sul file .ini
  SalvaDatabaseSuFile(txtDatabase.Text);
end;



procedure TFrmMain.btnSfogliaClick(Sender: TObject);
begin
  // Mostra la finestra di selezione file di Windows
  if dlgOpenDB.Execute then
  begin
    // Passa il percorso file alla casella di testo
    txtDatabase.Text := dlgOpenDB.FileName;
    // 1. Salva nel file INI (altrimenti al riavvio lo perdi)
    SalvaDatabaseSuFile(txtDatabase.Text);

      // 2. LOGICA PROFESSIONALE: Ricarica subito la struttura visiva
      // Questa pulisce la TreeView e rilegge l'INI aggiornato
    InizializzaAlbero;

    // 3. Opzionale: Connetti subito
    //ConnettiDB;
    //Button1Click(Button1);
  end;
end;



procedure TFrmMain.Button1Click(Sender: TObject);
begin
   ConnettiDB;

  if FDConn.Connected then
    AggiornaAlbero;
    StatusBar.Panels[0].Text := 'Connesso.';

      //Salvo sul file .ini
  SalvaDatabaseSuFile(txtDatabase.Text);
end;


procedure TfrmMain.tvObjectsAdvancedCustomDrawItem(Sender: TCustomTreeView;
  Node: TTreeNode; State: TCustomDrawState; Stage: TCustomDrawStage;
  var PaintImages, DefaultDraw: Boolean);
begin
  if cdsSelected in State then
  begin
    Sender.Canvas.Font.Color := clHighlightText;
    Sender.Canvas.Font.Style := [fsBold];
  end
  else if (Node.Level = 2) and IsConnectedToSpecificDB(Node.Text) then
  begin
    // Database Connesso: Verde e Grassetto
    Sender.Canvas.Font.Color := clGreen;
    Sender.Canvas.Font.Style := [fsBold];
  end
  else
  begin
    // Default per gli altri
    Sender.Canvas.Font.Color := clWindowText;
    Sender.Canvas.Font.Style := [];
  end;
end;

procedure TFrmMain.tvObjectsClick(Sender: TObject);
var
  SelectedNode, DBNode: TTreeNode;
begin
  SelectedNode := tvObjects.Selected;

  // 1. Controllo di sicurezza: se non c'è selezione, esci
  if SelectedNode = nil then Exit;

  DBNode := DatabaseNodeOf(SelectedNode);
  if DBNode <> nil then
    txtDatabase.Text := DBNode.Text
  else
    txtDatabase.Text := SelectedNode.Text;
end;

procedure TFrmMain.tvObjectsDblClick(Sender: TObject);
var
  SelectedNode: TTreeNode;
  ObjectName, CategoryName, DDLText: string;
begin
  SelectedNode := tvObjects.Selected;

  // 1. Controllo di sicurezza: se non c'è selezione, esci
  if SelectedNode = nil then Exit;

  // --- PROTEZIONE: Ignora Home (Livello 0) e Localhost (Livello 1) ---
  if SelectedNode.Level < 2 then
    Exit;

  // --- CASO A: DOPPIO CLICK SUL DATABASE (Livello 2) ---
  if (SelectedNode.Level = 2) then
  begin
    // Impostiamo il percorso del database
    txtDatabase.Text := SelectedNode.Text;

    if ConnectDatabasePath(SelectedNode.Text) then
    begin
      // Carichiamo le tabelle sotto questo specifico database
      AggiornaAlbero;

      if StatusBar.Panels.Count > 0 then
        StatusBar.Panels[0].Text := 'Connesso a: ' + ExtractFileName(txtDatabase.Text)
      else
        StatusBar.SimpleText := 'Connesso a: ' + ExtractFileName(txtDatabase.Text);

      SelectedNode.Expand(False);
    end;
    Exit; // Importante: interrompe l'esecuzione qui
  end;

  if (SelectedNode.Level = 3) and (SelectedNode.Parent <> nil) and
     (SelectedNode.Parent.Level = 2) then
  begin
    SelectedNode.Expand(not SelectedNode.Expanded);
    Exit;
  end;

  CategoryName := ObjectCategoryOfNode(SelectedNode);

  // --- CASO B: DOPPIO CLICK SU TABELLA/VISTA ---
  if SameText(CategoryName, 'Tables') or SameText(CategoryName, 'Views') then
  begin
    ObjectName := SelectedNode.Text;

    if not EnsureSelectedConnectedDatabase then
      Exit;

    try
      qryDati.Close;
      qryDati.Connection := SelectedDatabaseConnection;
      FCurrentDataCategory := CategoryName;
      FCurrentDataObjectName := UpperCase(Trim(ObjectName));
      FCurrentDataFilterDescription := '';
      OpenCurrentDataObject('', '');

    except
      on E: Exception do
        ShowMessage('Errore nel caricamento dati di ' + ObjectName + ': ' + E.Message);
    end;
    Exit;
  end;

  if CategoryName <> '' then
  begin
    if not EnsureSelectedConnectedDatabase then
      Exit;

    try
      DDLText := GeneraDDLObject(CategoryName, SelectedNode.Text);
      SalvaDDLConPreview('DDL ' + LowerCase(CategoryName) + ' ' + SelectedNode.Text,
        SelectedNode.Text + '.sql', DDLText);
    except
      on E: Exception do
        MessageDlg('Errore durante la lettura dell''oggetto:' + sLineBreak + E.Message,
          mtError, [mbOK], 0);
    end;
  end;
end;



procedure TfrmMain.tvObjectsMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ClickedNode, DBNode: TTreeNode;
begin
  if Button = mbRight then
  begin
    ClickedNode := tvObjects.GetNodeAt(X, Y);
    if Assigned(ClickedNode) then
    begin
      tvObjects.Selected := ClickedNode; // Forza la selezione del nodo sotto il mouse
      DBNode := DatabaseNodeOf(ClickedNode);
      if DBNode <> nil then
        txtDatabase.Text := DBNode.Text
      else
        txtDatabase.Text := ClickedNode.Text;
    end;
  end;
end;




procedure TFrmMain.VisualizzaStruttura1Click(Sender: TObject);
begin
   if IsObjectNodeInCategory(tvObjects.Selected, 'Tables') then
     CaricaStrutturaTabellaLocale(tvObjects.Selected.Text);
   //AdattaColonneGridMain;
   // exit;

   //if tvObjects.Selected <> nil then
    //TestStrutturaTabella(tvObjects.Selected.Text);
end;

procedure TFrmMain.AggiornaAlbero;
var
  DBNode: TTreeNode;
  Conn: TFDConnection;
begin
  // Identifichiamo il nodo DB (quello su cui abbiamo fatto doppio click)
  DBNode := DatabaseNodeOf(tvObjects.Selected);

  // Se non c'è nulla di selezionato o non è un nodo DB (Index 2), usciamo
  if (DBNode = nil) or (DBNode.ImageIndex <> 2) then Exit;

  Conn := ConnectionForDatabasePath(DBNode.Text);
  if Conn = nil then
    Exit;

  tvObjects.Items.BeginUpdate;
  try
    DBNode.DeleteChildren; // Puliamo eventuali vecchi dati sotto questo DB

    AddMetadataCategory(DBNode, 'Domains',
      'SELECT TRIM(RDB$FIELD_NAME) AS OBJ_NAME FROM RDB$FIELDS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND NOT (RDB$FIELD_NAME STARTING WITH ''RDB$'') ' +
      'ORDER BY RDB$FIELD_NAME',
      'OBJ_NAME', 3);

    AddMetadataCategory(DBNode, 'Tables',
      'SELECT TRIM(RDB$RELATION_NAME) AS OBJ_NAME FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND RDB$VIEW_BLR IS NULL ORDER BY RDB$RELATION_NAME',
      'OBJ_NAME', 3, True);

    AddMetadataCategory(DBNode, 'Views',
      'SELECT TRIM(RDB$RELATION_NAME) AS OBJ_NAME FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND RDB$VIEW_BLR IS NOT NULL ORDER BY RDB$RELATION_NAME',
      'OBJ_NAME', 3);

    AddMetadataCategory(DBNode, 'Procedures',
      'SELECT TRIM(RDB$PROCEDURE_NAME) AS OBJ_NAME FROM RDB$PROCEDURES ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$PROCEDURE_NAME',
      'OBJ_NAME', 3);

    AddMetadataCategory(DBNode, 'Triggers',
      'SELECT TRIM(RDB$TRIGGER_NAME) AS OBJ_NAME FROM RDB$TRIGGERS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$TRIGGER_NAME',
      'OBJ_NAME', 3);

    AddMetadataCategory(DBNode, 'Generators',
      'SELECT TRIM(RDB$GENERATOR_NAME) AS OBJ_NAME FROM RDB$GENERATORS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$GENERATOR_NAME',
      'OBJ_NAME', 3);

    AddMetadataCategory(DBNode, 'Indexes',
      'SELECT TRIM(i.RDB$INDEX_NAME) AS OBJ_NAME FROM RDB$INDICES i ' +
      'LEFT JOIN RDB$RELATION_CONSTRAINTS rc ON i.RDB$INDEX_NAME = rc.RDB$INDEX_NAME ' +
      'WHERE COALESCE(i.RDB$SYSTEM_FLAG, 0) = 0 ' +
      'AND rc.RDB$CONSTRAINT_NAME IS NULL ORDER BY i.RDB$INDEX_NAME',
      'OBJ_NAME', 3);

    AddMetadataCategory(DBNode, 'Exceptions',
      'SELECT TRIM(RDB$EXCEPTION_NAME) AS OBJ_NAME FROM RDB$EXCEPTIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$EXCEPTION_NAME',
      'OBJ_NAME', 3);

    AddMetadataCategory(DBNode, 'Roles',
      'SELECT TRIM(RDB$ROLE_NAME) AS OBJ_NAME FROM RDB$ROLES ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ORDER BY RDB$ROLE_NAME',
      'OBJ_NAME', 3);

    DBNode.Expanded := True;
  finally
    tvObjects.Items.EndUpdate;
    //AdattaColonneGridMain;
  end;
end;



procedure TFrmMain.AggiungiCampiTabella(ANodeTabella: TTreeNode);
var
  Q: TFDQuery;
  FieldNode, DBNode: TTreeNode;
  Conn: TFDConnection;
begin
  DBNode := DatabaseNodeOf(ANodeTabella);
  if DBNode = nil then
    Exit;

  Conn := ConnectionForDatabasePath(DBNode.Text);
  if Conn = nil then
    Exit;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := Conn;
    Q.SQL.Text := 'SELECT RDB$FIELD_NAME FROM RDB$RELATION_FIELDS ' +
                  'WHERE RDB$RELATION_NAME = ' + QuotedStr(ANodeTabella.Text) +
                  ' ORDER BY RDB$FIELD_POSITION';
    Q.Open;
    while not Q.Eof do
    begin
      FieldNode := tvObjects.Items.AddChild(ANodeTabella, Trim(Q.FieldByName('RDB$FIELD_NAME').AsString));
      FieldNode.ImageIndex := 4; // Icona Campo/Colonna
      FieldNode.SelectedIndex := 4;
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;


// 1. SCOLLEGA: Chiude la connessione e pulisce i rami, ma il DB resta visibile
procedure TFrmMain.ScollegaDatabase;
var
  SelectedNode: TTreeNode;
begin
  SelectedNode := tvObjects.Selected;

  // Verifichiamo che sia un nodo Database (Livello 2)
  if (SelectedNode <> nil) and (SelectedNode.Level = 2) then
  begin
    DisconnectDatabasePath(SelectedNode.Text);

    SelectedNode.DeleteChildren; // Rimuove tabelle e campi dalla vista
    SelectedNode.Collapse(False); // Chiude il nodo

    StatusBar.SimpleText := 'Database scollegato: ' + SelectedNode.Text;
  end;
end;

// 2. RIMUOVI (Unregister): Lo toglie dall'albero e dal file INI
procedure TFrmMain.RimuoviDatabaseDallaLista;
var
  SelectedNode: TTreeNode;
  Ini: TIniFile;
begin
  SelectedNode := tvObjects.Selected;

  if (SelectedNode <> nil) and (SelectedNode.Level = 2) then
  begin
    //if MessageDlg('Vuoi rimuovere il database "' + SelectedNode.Text + '" dalla lista dei preferiti?',
    //              mtConfirmation, [mbYes, mbNo], 0) = mrYes then

   if Application.MessageBox(Pchar('Vuoi rimuovere il database "' + SelectedNode.Text + '" dalla lista dei preferiti?'),
    Pchar('Conferma'), MB_YESNO or MB_ICONQUESTION) = IDNO then exit;

    begin
      // Se è quello attualmente connesso, lo chiudiamo
      DisconnectDatabasePath(SelectedNode.Text);

      // Rimuoviamo dal file INI
      Ini := TIniFile.Create(ChangeFileExt(Application.ExeName, '.ini'));
      try
        Ini.DeleteKey('DATABASES', SelectedNode.Text);
      finally
        Ini.Free;
      end;

      // Lo rimuoviamo fisicamente dalla TreeView
      SelectedNode.Delete;
      StatusBar.SimpleText := 'Database rimosso dalla lista.';
    end;
  end;
end;



end.
