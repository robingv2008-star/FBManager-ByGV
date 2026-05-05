unit FrmTableEditorUnit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids,
  Vcl.Samples.Spin, Vcl.ComCtrls, Vcl.Menus, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, Vcl.DBGrids, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.StrUtils,
  System.UITypes;

type
  TFrmTableEditor = class(TForm)
    edtFieldName: TEdit;
    cmbDataType: TComboBox;
    seLength: TSpinEdit;
    sePrecision: TSpinEdit;
    seScale: TSpinEdit;
    cmbCharset: TComboBox;
    cmbCollation: TComboBox;
    edtDefaultValue: TEdit;
    chkNotNull: TCheckBox;
    chkPK: TCheckBox;
    chkAutoInc: TCheckBox;
    btnAddField: TButton;
    edtTableName: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    btnRemoveField: TButton;
    btnCreateFinal: TButton;
    memSQLPreview: TMemo;
    chkUnique: TCheckBox;
    btnSalvaModifica: TButton;
    btnAnnulla: TButton;
    PopupMenu1: TPopupMenu;
    miElimina: TMenuItem;
    qryStruttura: TFDQuery;
    dbgStruttura: TDBGrid;
    dsStruttura: TDataSource;
    mtStruttura: TFDMemTable;
    edtFKTable: TEdit;
    edtFKField: TEdit;
    cmbFKDelete: TComboBox;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    procedure cmbDataTypeChange(Sender: TObject);
    procedure btnAddFieldClick(Sender: TObject);
    procedure cmbCharsetChange(Sender: TObject);
    Procedure btnRemoveFieldClick(Sender: TObject);
    procedure btnCreateFinalClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chkPKClick(Sender: TObject);
    procedure miModificaClick(Sender: TObject);
    procedure btnSalvaModificaClick(Sender: TObject);
    procedure btnAnnullaClick(Sender: TObject);
    procedure miEliminaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkNotNullClick(Sender: TObject);
    procedure dbgStrutturaDblClick(Sender: TObject);

  private
    { Private declarations }
    ListaNuoviCampi: TStringList;
    FStaModificandoCampoEsistente: Boolean;
    function InModalitaModifica: Boolean;
    function NormalizzaTipo(const FieldType: string): string;
    function BuildDataTypeDefinition(const FieldType, CharsetValue,
      CollationValue: string; FieldLength, FieldPrecision,
      FieldScale: Integer): string;
    function BuildFieldDefinition(const FieldName, FieldType, DefaultValue,
      CharsetValue, CollationValue: string; FieldLength, FieldPrecision,
      FieldScale: Integer; IsPK, IsNotNull, IsUnique, IsAuto: Boolean): string;
    function BuildDefaultClause(const FieldType, DefaultValue: string): string;
    function BuildForeignKeyClause(const FieldName, RefTableName, RefFieldName,
      DeleteRule, UpdateRule: string): string;
    function FieldSignatureFromCurrentRecord: string;
    function CampoPresenteInMemTable(const FieldName: string;
      const IgnoreOrigFieldName: string = ''): Boolean;
    function ConstraintNameForField(const FieldName, ConstraintType: string): string;
    function FieldHasAnyConstraint(const FieldName: string): Boolean;
    function FieldIsReferencedByForeignKey(const FieldName: string): Boolean;
    function TableHasPrimaryKey: Boolean;
    procedure EnsureNoNullValues(const FieldName: string);
    procedure EnsureUniqueValues(const FieldName: string; const ForConstraint: string);
    procedure EnsureSafeTypeChange(const OrigFieldName, NewFieldName, OldSignature,
      NewType: string; NewLength, NewPrecision, NewScale: Integer);
    procedure ValidaDefinizioneForeignKey(const LocalFieldName, LocalFieldType,
      RefTableName, RefFieldName, DeleteRule, DefaultValue: string;
      LocalFieldLength, LocalFieldPrecision, LocalFieldScale: Integer;
      LocalIsNotNull, LocalIsPK: Boolean);
    procedure PreparaMemTableVuota;
    procedure RimuoviCampoSelezionato;
    procedure CaricaCampoSelezionatoNeiControlli;
    procedure ScriviControlliSuRecordCorrente;
    procedure RigeneraComandiModifica;
    procedure AdattaColonneGrid;
    procedure AggiornaPreviewSQL;
  public
    { Public declarations }
    FCampiOriginali: TStringList; // Memorizza i nomi dei campi presenti all'apertura

    procedure PulisciControlli;
    function BuildSQL: string;
    procedure MostraStruttura(const ATableName: string);
  end;

var
  FrmTableEditor: TFrmTableEditor;

implementation

uses
  MainUnit;

{$R *.dfm}

//---------------------------------------------------------


procedure TFrmTableEditor.AdattaColonneGrid;
var
  Col     : TColumn;
  i       : Integer;
  MaxWidth: Integer;
  TextWidth: Integer;
  Canvas  : TCanvas;
begin
  Canvas := dbgStruttura.Canvas;
  Canvas.Font := dbgStruttura.Font;

  dbgStruttura.Columns.BeginUpdate;
  try
    for i := 0 to dbgStruttura.Columns.Count - 1 do
    begin
      Col := dbgStruttura.Columns[i];

      // Partiamo dalla larghezza del titolo della colonna
      MaxWidth := Canvas.TextWidth(Col.Title.Caption) + 16;

      // Scorriamo tutti i record nella MemTable per trovare il testo più largo
      mtStruttura.DisableControls;
      mtStruttura.First;
      try
        while not mtStruttura.Eof do
        begin
          if Col.Field <> nil then
          begin
            TextWidth := Canvas.TextWidth(Col.Field.AsString) + 16;
            if TextWidth > MaxWidth then
              MaxWidth := TextWidth;
          end;
          mtStruttura.Next;
        end;
      finally
        mtStruttura.EnableControls;
      end;

      // Impostiamo un minimo di 30px e un massimo di 250px
      // per evitare colonne troppo strette o troppo larghe
      if MaxWidth < 30  then MaxWidth := 30;
      if MaxWidth > 250 then MaxWidth := 250;

      Col.Width := MaxWidth;
    end;
  finally
    dbgStruttura.Columns.EndUpdate;
  end;
end;



//----------------------------------------

procedure TFrmTableEditor.RimuoviCampoSelezionato;
var
  NomeCampo: string;
  i: Integer;
begin
  if mtStruttura.IsEmpty then Exit;

  // Recuperiamo il nome del campo prima di cancellarlo per cercarlo nella lista SQL
  NomeCampo := mtStruttura.FieldByName('Campo').AsString;

  if MessageDlg('Rimuovere il campo "' + NomeCampo + '" dalla lista?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    // 1. Rimuoviamo la riga dalla MemTable (sparisce dalla Grid)
    mtStruttura.Delete;

    // 2. Se eravamo in modalità "Modifica Tabella Esistente",
    // dobbiamo rimuovere il comando ADD dalla lista dei nuovi campi
    if Assigned(ListaNuoviCampi) then
    begin
      for i := ListaNuoviCampi.Count - 1 downto 0 do
      begin
        // Se la riga contiene "ADD NomeCampo ", la eliminiamo
        if Pos('ADD ' + UpperCase(NomeCampo) + ' ', UpperCase(ListaNuoviCampi[i])) > 0 then
        begin
          ListaNuoviCampi.Delete(i);
          Break; // Trovato e rimosso
        end;
      end;
    end;

    AggiornaPreviewSQL;
    AdattaColonneGrid;
  end;

end;

//---------------------------------------------

procedure TFrmTableEditor.PreparaMemTableVuota;
begin
  mtStruttura.Close;
  mtStruttura.FieldDefs.Clear;
  mtStruttura.FieldDefs.Add('OrigCampo',  ftString,  31);
  mtStruttura.FieldDefs.Add('Campo',      ftString,  31);
  mtStruttura.FieldDefs.Add('Tipo',       ftString,  20);
  mtStruttura.FieldDefs.Add('Lunghezza',  ftInteger);
  mtStruttura.FieldDefs.Add('Prec.',      ftInteger);
  mtStruttura.FieldDefs.Add('Scala',      ftInteger);
  mtStruttura.FieldDefs.Add('Null',       ftString,   2);
  mtStruttura.FieldDefs.Add('Default',    ftString,  50);
  mtStruttura.FieldDefs.Add('Ident.',     ftString,   2);
  mtStruttura.FieldDefs.Add('PK',         ftString,   2);
  mtStruttura.FieldDefs.Add('Unique',     ftString,   2);
  mtStruttura.FieldDefs.Add('Charset',    ftString,  31);
  mtStruttura.FieldDefs.Add('Collation',  ftString,  31);
  mtStruttura.FieldDefs.Add('FK_Tabella',  ftString, 31);
  mtStruttura.FieldDefs.Add('FK_Campo',    ftString, 31);
  mtStruttura.FieldDefs.Add('FK_OnDelete', ftString, 20);
  mtStruttura.FieldDefs.Add('FK_OnUpdate', ftString, 20); // <-- NUOVO
  mtStruttura.CreateDataSet;
  mtStruttura.Open;
  mtStruttura.FieldByName('OrigCampo').Visible := False;
end;

function TFrmTableEditor.InModalitaModifica: Boolean;
begin
  Result := FrmMain.miModificaTabella.Tag = 1;
end;

function TFrmTableEditor.NormalizzaTipo(const FieldType: string): string;
begin
  Result := UpperCase(Trim(FieldType));
  if Result = 'DOUBLE' then
    Result := 'DOUBLE PRECISION'
  else if Result = 'BLOB' then
    Result := 'BLOB SUB_TYPE 0'
  else if (Result = 'BLOB SUB_TYPE TEXT') or (Result = 'BLOB TEXT') or
          (Result = 'BLOB SUB_TYPE 1 (TEXT)') then
    Result := 'BLOB SUB_TYPE 1';
end;

function TFrmTableEditor.BuildDataTypeDefinition(const FieldType, CharsetValue,
  CollationValue: string; FieldLength, FieldPrecision,
  FieldScale: Integer): string;
var
  SType: string;
begin
  SType := NormalizzaTipo(FieldType);
  Result := SType;

  if (SType = 'VARCHAR') or (SType = 'CHAR') then
  begin
    Result := Result + '(' + IntToStr(FieldLength) + ')';
    if Trim(CharsetValue) <> '' then
      Result := Result + ' CHARACTER SET ' + Trim(CharsetValue);
    if Trim(CollationValue) <> '' then
      Result := Result + ' COLLATE ' + Trim(CollationValue);
  end
  else if (SType = 'NUMERIC') or (SType = 'DECIMAL') then
    Result := Result + '(' + IntToStr(FieldPrecision) + ',' + IntToStr(FieldScale) + ')'
  else if StartsText('BLOB', SType) then
  begin
    if (Pos('SUB_TYPE 1', SType) > 0) or (Pos('TEXT', SType) > 0) then
    begin
      Result := 'BLOB SUB_TYPE 1';
      if Trim(CharsetValue) <> '' then
        Result := Result + ' CHARACTER SET ' + Trim(CharsetValue);
    end
    else
      Result := 'BLOB SUB_TYPE 0';
  end;
end;

function TFrmTableEditor.BuildDefaultClause(const FieldType,
  DefaultValue: string): string;
var
  SType: string;
begin
  Result := '';
  if Trim(DefaultValue) = '' then
    Exit;

  SType := NormalizzaTipo(FieldType);
  if (SType = 'VARCHAR') or (SType = 'CHAR') then
    Result := '''' + StringReplace(DefaultValue, '''', '''''', [rfReplaceAll]) + ''''
  else if SType = 'BOOLEAN' then
    Result := UpperCase(Trim(DefaultValue))
  else
    Result := Trim(DefaultValue);
end;

function TFrmTableEditor.BuildFieldDefinition(const FieldName, FieldType,
  DefaultValue, CharsetValue, CollationValue: string; FieldLength,
  FieldPrecision, FieldScale: Integer; IsPK, IsNotNull, IsUnique,
  IsAuto: Boolean): string;
begin
  Result := FieldName + ' ' + BuildDataTypeDefinition(
    FieldType, CharsetValue, CollationValue, FieldLength, FieldPrecision, FieldScale);

  if IsAuto then
    Result := Result + ' GENERATED BY DEFAULT AS IDENTITY (START WITH 1 INCREMENT BY 1)'
  else
  begin
    if DefaultValue <> '' then
      Result := Result + ' DEFAULT ' + BuildDefaultClause(FieldType, DefaultValue);

    if IsPK or IsNotNull then
      Result := Result + ' NOT NULL';

    if IsUnique and not IsPK then
      Result := Result + ' UNIQUE';
  end;
end;

function TFrmTableEditor.BuildForeignKeyClause(const FieldName, RefTableName,
  RefFieldName, DeleteRule, UpdateRule: string): string;
begin
  Result := 'ADD CONSTRAINT FK_' + UpperCase(edtTableName.Text) + '_' +
            UpperCase(FieldName) +
            ' FOREIGN KEY (' + UpperCase(FieldName) + ')' +
            ' REFERENCES ' + UpperCase(Trim(RefTableName)) +
            '(' + UpperCase(Trim(RefFieldName)) + ')';

  if SameText(DeleteRule, 'CASCADE') then
    Result := Result + ' ON DELETE CASCADE'
  else if SameText(DeleteRule, 'SET NULL') then
    Result := Result + ' ON DELETE SET NULL'
  else if SameText(DeleteRule, 'SET DEFAULT') then
    Result := Result + ' ON DELETE SET DEFAULT'
  else if SameText(DeleteRule, 'NO ACTION') then
    Result := Result + ' ON DELETE NO ACTION';

  if SameText(UpdateRule, 'CASCADE') then
    Result := Result + ' ON UPDATE CASCADE'
  else if SameText(UpdateRule, 'SET NULL') then
    Result := Result + ' ON UPDATE SET NULL'
  else if SameText(UpdateRule, 'SET DEFAULT') then
    Result := Result + ' ON UPDATE SET DEFAULT'
  else if SameText(UpdateRule, 'NO ACTION') then
    Result := Result + ' ON UPDATE NO ACTION';
end;

function TFrmTableEditor.FieldSignatureFromCurrentRecord: string;
begin
  Result :=
    NormalizzaTipo(mtStruttura.FieldByName('Tipo').AsString) + '|' +
    mtStruttura.FieldByName('Lunghezza').AsString + '|' +
    mtStruttura.FieldByName('Prec.').AsString + '|' +
    mtStruttura.FieldByName('Scala').AsString + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('Null').AsString)) + '|' +
    Trim(mtStruttura.FieldByName('Default').AsString) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('Ident.').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('PK').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('Unique').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('Charset').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('Collation').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('FK_Tabella').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('FK_Campo').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('FK_OnDelete').AsString)) + '|' +
    UpperCase(Trim(mtStruttura.FieldByName('FK_OnUpdate').AsString));
end;

function TFrmTableEditor.CampoPresenteInMemTable(const FieldName: string;
  const IgnoreOrigFieldName: string): Boolean;
var
  Bmk: TBookmark;
  OrigName: string;
begin
  Result := False;
  if (not mtStruttura.Active) or (Trim(FieldName) = '') then
    Exit;

  Bmk := mtStruttura.GetBookmark;
  try
    mtStruttura.DisableControls;
    mtStruttura.First;
    while not mtStruttura.Eof do
    begin
      OrigName := '';
      if mtStruttura.FindField('OrigCampo') <> nil then
        OrigName := UpperCase(Trim(mtStruttura.FieldByName('OrigCampo').AsString));

      if SameText(Trim(mtStruttura.FieldByName('Campo').AsString), Trim(FieldName)) and
         not SameText(OrigName, Trim(IgnoreOrigFieldName)) then
      begin
        Result := True;
        Break;
      end;
      mtStruttura.Next;
    end;
  finally
    if mtStruttura.BookmarkValid(Bmk) then
      mtStruttura.GotoBookmark(Bmk);
    mtStruttura.FreeBookmark(Bmk);
    mtStruttura.EnableControls;
  end;
end;

function TFrmTableEditor.ConstraintNameForField(const FieldName,
  ConstraintType: string): string;
var
  Q: TFDQuery;
begin
  Result := '';
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FrmMain.FDConn;
    Q.SQL.Text :=
      'SELECT FIRST 1 TRIM(rc.RDB$CONSTRAINT_NAME) AS CNAME ' +
      'FROM RDB$RELATION_CONSTRAINTS rc ' +
      'JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME ' +
      'WHERE rc.RDB$RELATION_NAME = :TAB ' +
      'AND rc.RDB$CONSTRAINT_TYPE = :CTYPE ' +
      'AND TRIM(iseg.RDB$FIELD_NAME) = :FIELD';
    Q.ParamByName('TAB').AsString := UpperCase(Trim(edtTableName.Text));
    Q.ParamByName('CTYPE').AsString := UpperCase(Trim(ConstraintType));
    Q.ParamByName('FIELD').AsString := UpperCase(Trim(FieldName));
    Q.Open;
    if not Q.IsEmpty then
      Result := Q.FieldByName('CNAME').AsString;
  finally
    Q.Free;
  end;
end;

function TFrmTableEditor.FieldHasAnyConstraint(const FieldName: string): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FrmMain.FDConn;
    Q.SQL.Text :=
      'SELECT FIRST 1 1 AS FOUND ' +
      'FROM RDB$RELATION_CONSTRAINTS rc ' +
      'JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME ' +
      'WHERE rc.RDB$RELATION_NAME = :TAB ' +
      'AND TRIM(iseg.RDB$FIELD_NAME) = :FIELD';
    Q.ParamByName('TAB').AsString := UpperCase(Trim(edtTableName.Text));
    Q.ParamByName('FIELD').AsString := UpperCase(Trim(FieldName));
    Q.Open;
    Result := not Q.IsEmpty;
  finally
    Q.Free;
  end;
end;

function TFrmTableEditor.FieldIsReferencedByForeignKey(const FieldName: string): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FrmMain.FDConn;
    Q.SQL.Text :=
      'SELECT FIRST 1 1 AS FOUND ' +
      'FROM RDB$RELATION_CONSTRAINTS rc_parent ' +
      'JOIN RDB$REF_CONSTRAINTS ref ON rc_parent.RDB$CONSTRAINT_NAME = ref.RDB$CONST_NAME_UQ ' +
      'JOIN RDB$INDEX_SEGMENTS iseg_parent ON rc_parent.RDB$INDEX_NAME = iseg_parent.RDB$INDEX_NAME ' +
      'WHERE rc_parent.RDB$RELATION_NAME = :TAB ' +
      'AND TRIM(iseg_parent.RDB$FIELD_NAME) = :FIELD';
    Q.ParamByName('TAB').AsString := UpperCase(Trim(edtTableName.Text));
    Q.ParamByName('FIELD').AsString := UpperCase(Trim(FieldName));
    Q.Open;
    Result := not Q.IsEmpty;
  finally
    Q.Free;
  end;
end;

function TFrmTableEditor.TableHasPrimaryKey: Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FrmMain.FDConn;
    Q.SQL.Text :=
      'SELECT FIRST 1 1 AS FOUND FROM RDB$RELATION_CONSTRAINTS ' +
      'WHERE RDB$RELATION_NAME = :TAB AND RDB$CONSTRAINT_TYPE = ''PRIMARY KEY''';
    Q.ParamByName('TAB').AsString := UpperCase(Trim(edtTableName.Text));
    Q.Open;
    Result := not Q.IsEmpty;
  finally
    Q.Free;
  end;
end;

procedure TFrmTableEditor.EnsureNoNullValues(const FieldName: string);
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FrmMain.FDConn;
    Q.SQL.Text := 'SELECT COUNT(*) AS CNT FROM ' + UpperCase(edtTableName.Text) +
                  ' WHERE ' + UpperCase(FieldName) + ' IS NULL';
    Q.Open;
    if Q.FieldByName('CNT').AsInteger > 0 then
      raise Exception.Create('Il campo ' + UpperCase(FieldName) +
        ' contiene valori NULL: non posso renderlo NOT NULL.');
  finally
    Q.Free;
  end;
end;

procedure TFrmTableEditor.EnsureUniqueValues(const FieldName: string;
  const ForConstraint: string);
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FrmMain.FDConn;
    Q.SQL.Text := 'SELECT FIRST 1 ' + UpperCase(FieldName) +
      ', COUNT(*) AS CNT FROM ' + UpperCase(edtTableName.Text) +
      ' GROUP BY ' + UpperCase(FieldName) +
      ' HAVING COUNT(*) > 1';
    Q.Open;
    if not Q.IsEmpty then
      raise Exception.Create('Il campo ' + UpperCase(FieldName) +
        ' contiene duplicati: non posso creare il vincolo ' + ForConstraint + '.');
  finally
    Q.Free;
  end;
end;

procedure TFrmTableEditor.EnsureSafeTypeChange(const OrigFieldName,
  NewFieldName, OldSignature, NewType: string; NewLength, NewPrecision,
  NewScale: Integer);
var
  Parts: TArray<string>;
  OldType: string;
  OldLength: Integer;
  OldPrecision: Integer;
  OldScale: Integer;
begin
  Parts := OldSignature.Split(['|']);
  if Length(Parts) < 4 then
    raise Exception.Create('Metadati originali non disponibili per ' + OrigFieldName + '.');

  OldType := NormalizzaTipo(Parts[0]);
  OldLength := StrToIntDef(Parts[1], 0);
  OldPrecision := StrToIntDef(Parts[2], 0);
  OldScale := StrToIntDef(Parts[3], 0);

  if FieldHasAnyConstraint(OrigFieldName) or FieldIsReferencedByForeignKey(OrigFieldName) then
    raise Exception.Create('Il campo ' + OrigFieldName +
      ' partecipa a vincoli o relazioni: rinomina e cambio tipo sono bloccati.');

  if not SameText(OldType, NewType) then
  begin
    if not (SameText(OldType, 'INTEGER') and SameText(NewType, 'BIGINT')) then
      raise Exception.Create('Cambio tipo non sicuro: da ' + OldType + ' a ' + NewType + '.');
  end;

  if (SameText(NewType, 'VARCHAR') or SameText(NewType, 'CHAR')) and
     (NewLength < OldLength) then
    raise Exception.Create('Ridurre la lunghezza di ' + NewFieldName +
      ' puo'' troncare dati esistenti. Operazione bloccata.');

  if (SameText(NewType, 'NUMERIC') or SameText(NewType, 'DECIMAL')) and
     ((NewPrecision < OldPrecision) or (NewScale < OldScale)) then
    raise Exception.Create('Ridurre precisione o scala di ' + NewFieldName +
      ' puo'' perdere dati. Operazione bloccata.');
end;

procedure TFrmTableEditor.AggiornaPreviewSQL;
var
  i: Integer;
begin
  memSQLPreview.Clear;

  if InModalitaModifica then
  begin
    if Assigned(ListaNuoviCampi) then
      for i := 0 to ListaNuoviCampi.Count - 1 do
        memSQLPreview.Lines.Add('ALTER TABLE ' + UpperCase(edtTableName.Text) +
                                ' ' + ListaNuoviCampi[i] + ';');
  end
  else
  begin
    if mtStruttura.RecordCount > 0 then
      memSQLPreview.Lines.Text := BuildSQL;
  end;
end;

procedure TFrmTableEditor.ValidaDefinizioneForeignKey(const LocalFieldName,
  LocalFieldType, RefTableName, RefFieldName, DeleteRule, DefaultValue: string;
  LocalFieldLength, LocalFieldPrecision, LocalFieldScale: Integer;
  LocalIsNotNull, LocalIsPK: Boolean);
var
  QMeta: TFDQuery;
  RefFieldType: string;
  RefFieldLength: Integer;
  RefFieldPrecision: Integer;
  RefFieldScale: Integer;
  RefIsPk: Boolean;
  RefIsUnique: Boolean;
begin
  if (Trim(RefTableName) = '') or (Trim(RefFieldName) = '') then
    Exit;

  if not FrmMain.FDConn.Connected then
    Exit;

  QMeta := TFDQuery.Create(nil);
  try
    QMeta.Connection := FrmMain.FDConn;
    QMeta.SQL.Text :=
      'SELECT ' +
      '  CASE ' +
      '    WHEN f.RDB$FIELD_TYPE = 16 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 16 AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 16 THEN ''BIGINT'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 8  AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 8  AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 7  AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 7  AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 7  THEN ''SMALLINT'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 8  THEN ''INTEGER'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 10 THEN ''FLOAT'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 27 THEN ''DOUBLE PRECISION'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 14 THEN ''CHAR'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 37 THEN ''VARCHAR'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 261 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''BLOB SUB_TYPE 1 (TEXT)'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 261 THEN ''BLOB SUB_TYPE 0'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 12 THEN ''DATE'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 13 THEN ''TIME'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 35 THEN ''TIMESTAMP'' ' +
      '    WHEN f.RDB$FIELD_TYPE = 23 THEN ''BOOLEAN'' ' +
      '    ELSE ''UNKNOWN'' ' +
      '  END AS FIELD_TYPE, ' +
      '  CASE WHEN f.RDB$CHARACTER_LENGTH > 0 ' +
      '       THEN f.RDB$CHARACTER_LENGTH ' +
      '       ELSE f.RDB$FIELD_LENGTH END AS FIELD_LENGTH, ' +
      '  COALESCE(f.RDB$FIELD_PRECISION, 0) AS FIELD_PRECISION, ' +
      '  ABS(COALESCE(f.RDB$FIELD_SCALE, 0)) AS FIELD_SCALE, ' +
      '  (SELECT FIRST 1 1 ' +
      '   FROM RDB$RELATION_CONSTRAINTS rc ' +
      '   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME ' +
      '   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME ' +
      '   AND rc.RDB$CONSTRAINT_TYPE = ''PRIMARY KEY'' ' +
      '   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS IS_PK, ' +
      '  (SELECT FIRST 1 1 ' +
      '   FROM RDB$RELATION_CONSTRAINTS rc ' +
      '   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME ' +
      '   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME ' +
      '   AND rc.RDB$CONSTRAINT_TYPE = ''UNIQUE'' ' +
      '   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS IS_UNIQUE ' +
      'FROM RDB$RELATION_FIELDS rf ' +
      'JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME ' +
      'WHERE rf.RDB$RELATION_NAME = :TAB ' +
      'AND TRIM(rf.RDB$FIELD_NAME) = :FIELD';
    QMeta.ParamByName('TAB').AsString := UpperCase(Trim(RefTableName));
    QMeta.ParamByName('FIELD').AsString := UpperCase(Trim(RefFieldName));
    QMeta.Open;

    if QMeta.IsEmpty then
      raise Exception.Create(
        'La FK non puo'' essere creata: il campo referenziato ' +
        UpperCase(Trim(RefTableName)) + '.' + UpperCase(Trim(RefFieldName)) +
        ' non esiste.'
      );

    RefFieldType := Trim(QMeta.FieldByName('FIELD_TYPE').AsString);
    RefFieldLength := QMeta.FieldByName('FIELD_LENGTH').AsInteger;
    RefFieldPrecision := QMeta.FieldByName('FIELD_PRECISION').AsInteger;
    RefFieldScale := QMeta.FieldByName('FIELD_SCALE').AsInteger;
    RefIsPk := not QMeta.FieldByName('IS_PK').IsNull;
    RefIsUnique := not QMeta.FieldByName('IS_UNIQUE').IsNull;

    if not (RefIsPk or RefIsUnique) then
      raise Exception.Create(
        'La FK non puo'' referenziare ' + UpperCase(Trim(RefTableName)) + '.' +
        UpperCase(Trim(RefFieldName)) +
        ' perche'' il campo padre non e'' PRIMARY KEY o UNIQUE.'
      );

    if not SameText(LocalFieldType, RefFieldType) then
      raise Exception.Create(
        'Tipo non compatibile per la FK ' + LocalFieldName + ': il campo locale e'' ' +
        LocalFieldType + ', mentre il campo referenziato e'' ' + RefFieldType + '.'
      );

    if SameText(LocalFieldType, 'VARCHAR') or SameText(LocalFieldType, 'CHAR') then
    begin
      if LocalFieldLength <> RefFieldLength then
        raise Exception.Create(
          'Lunghezza non compatibile per la FK ' + LocalFieldName + ': il campo locale ha lunghezza ' +
          IntToStr(LocalFieldLength) + ', quello referenziato ' + IntToStr(RefFieldLength) + '.'
        );
    end;

    if SameText(LocalFieldType, 'NUMERIC') or SameText(LocalFieldType, 'DECIMAL') then
    begin
      if (LocalFieldPrecision <> RefFieldPrecision) or
         (LocalFieldScale <> RefFieldScale) then
        raise Exception.Create(
          'Precisione/scala non compatibili per la FK ' + LocalFieldName + '.'
        );
    end;

    if SameText(DeleteRule, 'SET NULL') and (LocalIsNotNull or LocalIsPK) then
      raise Exception.Create(
        'ON DELETE SET NULL richiede che il campo locale sia nullable e non faccia parte della PRIMARY KEY.'
      );

    if SameText(DeleteRule, 'SET DEFAULT') and (Trim(DefaultValue) = '') then
      raise Exception.Create(
        'ON DELETE SET DEFAULT richiede un valore di default sul campo locale.'
      );
  finally
    QMeta.Free;
  end;
end;



//---------------------------

procedure TFrmTableEditor.MostraStruttura(const ATableName: string);
var
  QFk: TFDQuery;
  FkTabella, FkCampo, FkOnDelete, FkOnUpdate: string;
begin
  qryStruttura.Close;
  qryStruttura.SQL.Clear;
  qryStruttura.SQL.Add('SELECT');
  qryStruttura.SQL.Add('  TRIM(rf.RDB$FIELD_NAME)       AS "Campo",');
  qryStruttura.SQL.Add('  CASE');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 16 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 16 AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 16 THEN ''BIGINT''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 8  AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 8  AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 7  AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''NUMERIC''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 7  AND f.RDB$FIELD_SUB_TYPE = 2 THEN ''DECIMAL''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 7  THEN ''SMALLINT''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 8  THEN ''INTEGER''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 10 THEN ''FLOAT''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 27 THEN ''DOUBLE PRECISION''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 14 THEN ''CHAR''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 37 THEN ''VARCHAR''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 261 AND f.RDB$FIELD_SUB_TYPE = 1 THEN ''BLOB SUB_TYPE 1 (TEXT)''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 261 THEN ''BLOB SUB_TYPE 0''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 12 THEN ''DATE''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 13 THEN ''TIME''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 35 THEN ''TIMESTAMP''');
  qryStruttura.SQL.Add('    WHEN f.RDB$FIELD_TYPE = 23 THEN ''BOOLEAN''');
  qryStruttura.SQL.Add('    ELSE ''UNKNOWN'' END AS "Tipo",');
  qryStruttura.SQL.Add('  CASE WHEN f.RDB$CHARACTER_LENGTH > 0');
  qryStruttura.SQL.Add('       THEN f.RDB$CHARACTER_LENGTH');
  qryStruttura.SQL.Add('       ELSE f.RDB$FIELD_LENGTH END        AS "Lunghezza",');
  qryStruttura.SQL.Add('  f.RDB$FIELD_PRECISION                   AS "Prec.",');
  qryStruttura.SQL.Add('  ABS(f.RDB$FIELD_SCALE)                  AS "Scala",');
  qryStruttura.SQL.Add('  CASE WHEN rf.RDB$NULL_FLAG = 1 THEN ''NO'' ELSE ''SI'' END AS "Null",');
  qryStruttura.SQL.Add('  CAST(TRIM(REPLACE(rf.RDB$DEFAULT_SOURCE,''DEFAULT '',''''))');
  qryStruttura.SQL.Add('    AS VARCHAR(50))                       AS "Default",');
  qryStruttura.SQL.Add('  CASE WHEN rf.RDB$IDENTITY_TYPE IS NOT NULL THEN ''SI'' ELSE '''' END AS "Ident.",');
  qryStruttura.SQL.Add('  (SELECT TRIM(cs.RDB$CHARACTER_SET_NAME)');
  qryStruttura.SQL.Add('   FROM RDB$CHARACTER_SETS cs');
  qryStruttura.SQL.Add('   WHERE cs.RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID) AS "Charset",');
  qryStruttura.SQL.Add('  (SELECT TRIM(co.RDB$COLLATION_NAME)');
  qryStruttura.SQL.Add('   FROM RDB$COLLATIONS co');
  qryStruttura.SQL.Add('   WHERE co.RDB$COLLATION_ID = rf.RDB$COLLATION_ID');
  qryStruttura.SQL.Add('   AND co.RDB$CHARACTER_SET_ID = f.RDB$CHARACTER_SET_ID) AS "Collation",');
  qryStruttura.SQL.Add('  (SELECT FIRST 1 ''SI''');
  qryStruttura.SQL.Add('   FROM RDB$RELATION_CONSTRAINTS rc');
  qryStruttura.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME');
  qryStruttura.SQL.Add('   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME');
  qryStruttura.SQL.Add('   AND rc.RDB$CONSTRAINT_TYPE = ''PRIMARY KEY''');
  qryStruttura.SQL.Add('   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS "PK",');
  qryStruttura.SQL.Add('  (SELECT FIRST 1 ''SI''');
  qryStruttura.SQL.Add('   FROM RDB$RELATION_CONSTRAINTS rc');
  qryStruttura.SQL.Add('   JOIN RDB$INDEX_SEGMENTS iseg ON rc.RDB$INDEX_NAME = iseg.RDB$INDEX_NAME');
  qryStruttura.SQL.Add('   WHERE rc.RDB$RELATION_NAME = rf.RDB$RELATION_NAME');
  qryStruttura.SQL.Add('   AND rc.RDB$CONSTRAINT_TYPE = ''UNIQUE''');
  qryStruttura.SQL.Add('   AND TRIM(iseg.RDB$FIELD_NAME) = TRIM(rf.RDB$FIELD_NAME)) AS "Unique"');
  qryStruttura.SQL.Add('FROM RDB$RELATION_FIELDS rf');
  qryStruttura.SQL.Add('JOIN RDB$FIELDS f ON rf.RDB$FIELD_SOURCE = f.RDB$FIELD_NAME');
  qryStruttura.SQL.Add('WHERE rf.RDB$RELATION_NAME = :TAB');
  qryStruttura.SQL.Add('ORDER BY rf.RDB$FIELD_POSITION');

  qryStruttura.ParamByName('TAB').AsString := UpperCase(ATableName);
  if Assigned(FCampiOriginali) then
    FCampiOriginali.Clear;

  // Query separata per le FK (più chiara e affidabile)
  QFk := TFDQuery.Create(nil);
  try
    QFk.Connection := FrmMain.FDConn;
    QFk.SQL.Text :=
      'SELECT ' +
      '  TRIM(iseg_c.RDB$FIELD_NAME)        AS FK_CAMPO_LOCALE, ' +
      '  TRIM(rc_p.RDB$RELATION_NAME)        AS FK_TABELLA_REF, ' +
      '  TRIM(iseg_p.RDB$FIELD_NAME)         AS FK_CAMPO_REF, ' +
      '  TRIM(ref.RDB$DELETE_RULE)           AS FK_ON_DELETE, ' +
      '  TRIM(ref.RDB$UPDATE_RULE)           AS FK_ON_UPDATE ' +
      'FROM RDB$RELATION_CONSTRAINTS rc_c ' +
      'JOIN RDB$REF_CONSTRAINTS ref ' +
      '  ON rc_c.RDB$CONSTRAINT_NAME = ref.RDB$CONSTRAINT_NAME ' +
      'JOIN RDB$RELATION_CONSTRAINTS rc_p ' +
      '  ON ref.RDB$CONST_NAME_UQ = rc_p.RDB$CONSTRAINT_NAME ' +
      'JOIN RDB$INDEX_SEGMENTS iseg_c ' +
      '  ON rc_c.RDB$INDEX_NAME = iseg_c.RDB$INDEX_NAME ' +
      'JOIN RDB$INDEX_SEGMENTS iseg_p ' +
      '  ON rc_p.RDB$INDEX_NAME = iseg_p.RDB$INDEX_NAME ' +
      'WHERE rc_c.RDB$RELATION_NAME = :TAB ' +
      'AND rc_c.RDB$CONSTRAINT_TYPE = ''FOREIGN KEY'' ' +
      'ORDER BY iseg_c.RDB$FIELD_POSITION';
    QFk.ParamByName('TAB').AsString := UpperCase(ATableName);
    QFk.Open;

    try
      qryStruttura.Open;
    except
      on E: Exception do
      begin
        ShowMessage('Errore caricamento struttura: ' + E.Message);
        Exit;
      end;
    end;

    if not mtStruttura.Active then
      PreparaMemTableVuota
    else
      mtStruttura.EmptyDataSet;

    mtStruttura.DisableControls;
    try
      while not qryStruttura.Eof do
      begin
        // Recuperiamo le info FK per questo campo (se esiste)
        FkTabella  := '';
        FkCampo    := '';
        FkOnDelete := '';
        FkOnUpdate := '';

        QFk.First;
        while not QFk.Eof do
        begin
          if SameText(Trim(QFk.FieldByName('FK_CAMPO_LOCALE').AsString),
                      Trim(qryStruttura.FieldByName('Campo').AsString)) then
          begin
            FkTabella  := QFk.FieldByName('FK_TABELLA_REF').AsString;
            FkCampo    := QFk.FieldByName('FK_CAMPO_REF').AsString;
            FkOnDelete := QFk.FieldByName('FK_ON_DELETE').AsString;
            FkOnUpdate := QFk.FieldByName('FK_ON_UPDATE').AsString;
            Break;
          end;
          QFk.Next;
        end;

        mtStruttura.Append;
        mtStruttura.FieldByName('OrigCampo').AsString  := qryStruttura.FieldByName('Campo').AsString;
        mtStruttura.FieldByName('Campo').AsString     := qryStruttura.FieldByName('Campo').AsString;
        mtStruttura.FieldByName('Tipo').AsString      := qryStruttura.FieldByName('Tipo').AsString;
        mtStruttura.FieldByName('Lunghezza').AsInteger := qryStruttura.FieldByName('Lunghezza').AsInteger;
        mtStruttura.FieldByName('Prec.').AsInteger    := qryStruttura.FieldByName('Prec.').AsInteger;
        mtStruttura.FieldByName('Scala').AsInteger    := qryStruttura.FieldByName('Scala').AsInteger;
        mtStruttura.FieldByName('Null').AsString      := qryStruttura.FieldByName('Null').AsString;
        mtStruttura.FieldByName('Default').AsString   := qryStruttura.FieldByName('Default').AsString;
        mtStruttura.FieldByName('Ident.').AsString    := qryStruttura.FieldByName('Ident.').AsString;
        mtStruttura.FieldByName('PK').AsString        := qryStruttura.FieldByName('PK').AsString;
        mtStruttura.FieldByName('Unique').AsString    := qryStruttura.FieldByName('Unique').AsString;
        mtStruttura.FieldByName('Charset').AsString   := qryStruttura.FieldByName('Charset').AsString;
        mtStruttura.FieldByName('Collation').AsString := qryStruttura.FieldByName('Collation').AsString;
        mtStruttura.FieldByName('FK_Tabella').AsString  := FkTabella;
        mtStruttura.FieldByName('FK_Campo').AsString    := FkCampo;
        mtStruttura.FieldByName('FK_OnDelete').AsString := FkOnDelete;
        // Aggiungi FK_OnUpdate a PreparaMemTableVuota e qui
        if mtStruttura.FindField('FK_OnUpdate') <> nil then
          mtStruttura.FieldByName('FK_OnUpdate').AsString := FkOnUpdate;
        mtStruttura.Post;

        if Assigned(FCampiOriginali) then
          FCampiOriginali.Values[UpperCase(Trim(qryStruttura.FieldByName('Campo').AsString))] :=
            FieldSignatureFromCurrentRecord;

        qryStruttura.Next;
      end;
    finally
      mtStruttura.EnableControls;
      AdattaColonneGrid;
    end;

  finally
    QFk.Free;
  end;
end;


//----------------------

procedure TFrmTableEditor.CaricaCampoSelezionatoNeiControlli;
var
  SType: string;
begin
  if (not InModalitaModifica) or (not mtStruttura.Active) or mtStruttura.IsEmpty then
    Exit;

  FStaModificandoCampoEsistente := Trim(mtStruttura.FieldByName('OrigCampo').AsString) <> '';

  edtFieldName.Text := mtStruttura.FieldByName('Campo').AsString;
  cmbDataType.Text := mtStruttura.FieldByName('Tipo').AsString;
  SType := cmbDataType.Text;
  cmbDataTypeChange(nil);
  cmbDataType.Text := SType;

  seLength.Value := mtStruttura.FieldByName('Lunghezza').AsInteger;
  sePrecision.Value := mtStruttura.FieldByName('Prec.').AsInteger;
  seScale.Value := mtStruttura.FieldByName('Scala').AsInteger;
  edtDefaultValue.Text := mtStruttura.FieldByName('Default').AsString;

  if mtStruttura.FieldByName('Charset').AsString <> '' then
    cmbCharset.Text := mtStruttura.FieldByName('Charset').AsString;
  cmbCharsetChange(nil);
  if mtStruttura.FieldByName('Collation').AsString <> '' then
    cmbCollation.Text := mtStruttura.FieldByName('Collation').AsString;

  chkNotNull.Checked := SameText(mtStruttura.FieldByName('Null').AsString, 'NO');
  chkPK.Checked := SameText(mtStruttura.FieldByName('PK').AsString, 'SI');
  chkAutoInc.Checked := SameText(mtStruttura.FieldByName('Ident.').AsString, 'SI');
  chkUnique.Checked := SameText(mtStruttura.FieldByName('Unique').AsString, 'SI');

  edtFKTable.Text := mtStruttura.FieldByName('FK_Tabella').AsString;
  edtFKField.Text := mtStruttura.FieldByName('FK_Campo').AsString;
  cmbFKDelete.Text := mtStruttura.FieldByName('FK_OnDelete').AsString;

  btnAddField.Caption := 'Conferma modifica campo';
  edtFieldName.SetFocus;
end;

procedure TFrmTableEditor.ScriviControlliSuRecordCorrente;
var
  TipoCampo: string;
begin
  TipoCampo := NormalizzaTipo(cmbDataType.Text);

  mtStruttura.Edit;
  try
    mtStruttura.FieldByName('Campo').AsString := UpperCase(Trim(edtFieldName.Text));
    mtStruttura.FieldByName('Tipo').AsString := TipoCampo;
    mtStruttura.FieldByName('Lunghezza').AsInteger := seLength.Value;
    mtStruttura.FieldByName('Prec.').AsInteger := sePrecision.Value;
    mtStruttura.FieldByName('Scala').AsInteger := seScale.Value;
    mtStruttura.FieldByName('Null').AsString := IfThen(chkNotNull.Checked or chkPK.Checked, 'NO', 'SI');
    mtStruttura.FieldByName('Default').AsString := Trim(edtDefaultValue.Text);
    mtStruttura.FieldByName('Ident.').AsString := IfThen(chkAutoInc.Checked, 'SI', '');
    mtStruttura.FieldByName('PK').AsString := IfThen(chkPK.Checked, 'SI', '');
    mtStruttura.FieldByName('Unique').AsString := IfThen(chkUnique.Checked, 'SI', '');

    if (TipoCampo = 'VARCHAR') or (TipoCampo = 'CHAR') or
       (NormalizzaTipo(TipoCampo) = 'BLOB SUB_TYPE 1') then
    begin
      mtStruttura.FieldByName('Charset').AsString := cmbCharset.Text;
      mtStruttura.FieldByName('Collation').AsString := cmbCollation.Text;
    end
    else
    begin
      mtStruttura.FieldByName('Charset').AsString := '';
      mtStruttura.FieldByName('Collation').AsString := '';
    end;

    mtStruttura.FieldByName('FK_Tabella').AsString := UpperCase(Trim(edtFKTable.Text));
    mtStruttura.FieldByName('FK_Campo').AsString := UpperCase(Trim(edtFKField.Text));
    mtStruttura.FieldByName('FK_OnDelete').AsString := cmbFKDelete.Text;
    mtStruttura.FieldByName('FK_OnUpdate').AsString := '';

    mtStruttura.Post;
  except
    mtStruttura.Cancel;
    raise;
  end;
end;

procedure TFrmTableEditor.RigeneraComandiModifica;
var
  Bmk: TBookmark;
  OrigName, NewName: string;
  OldSig, NewSig: string;
  Parts: TArray<string>;
  OldFK, NewFK: string;
  OldDefault, NewDefault: string;
  OldNull, NewNull: string;
  OldPK, NewPK: string;
  OldUnique, NewUnique: string;
  FKConstraint: string;
  TargetName: string;
begin
  if ListaNuoviCampi = nil then
    ListaNuoviCampi := TStringList.Create
  else
    ListaNuoviCampi.Clear;

  if not mtStruttura.Active then
    Exit;

  Bmk := mtStruttura.GetBookmark;
  try
    mtStruttura.DisableControls;
    mtStruttura.First;
    while not mtStruttura.Eof do
    begin
      OrigName := '';
      if mtStruttura.FindField('OrigCampo') <> nil then
        OrigName := UpperCase(Trim(mtStruttura.FieldByName('OrigCampo').AsString));
      NewName := UpperCase(Trim(mtStruttura.FieldByName('Campo').AsString));

      if OrigName = '' then
      begin
        ListaNuoviCampi.Add('ADD ' + BuildFieldDefinition(
          NewName,
          mtStruttura.FieldByName('Tipo').AsString,
          mtStruttura.FieldByName('Default').AsString,
          mtStruttura.FieldByName('Charset').AsString,
          mtStruttura.FieldByName('Collation').AsString,
          mtStruttura.FieldByName('Lunghezza').AsInteger,
          mtStruttura.FieldByName('Prec.').AsInteger,
          mtStruttura.FieldByName('Scala').AsInteger,
          SameText(mtStruttura.FieldByName('PK').AsString, 'SI'),
          SameText(mtStruttura.FieldByName('Null').AsString, 'NO'),
          SameText(mtStruttura.FieldByName('Unique').AsString, 'SI'),
          SameText(mtStruttura.FieldByName('Ident.').AsString, 'SI')
        ));

        if (Trim(mtStruttura.FieldByName('FK_Tabella').AsString) <> '') and
           (Trim(mtStruttura.FieldByName('FK_Campo').AsString) <> '') then
          ListaNuoviCampi.Add(BuildForeignKeyClause(
            NewName,
            mtStruttura.FieldByName('FK_Tabella').AsString,
            mtStruttura.FieldByName('FK_Campo').AsString,
            mtStruttura.FieldByName('FK_OnDelete').AsString,
            mtStruttura.FieldByName('FK_OnUpdate').AsString
          ));
      end
      else
      begin
        OldSig := FCampiOriginali.Values[OrigName];
        NewSig := FieldSignatureFromCurrentRecord;
        if (OldSig <> '') and (OldSig <> NewSig) then
        begin
          Parts := OldSig.Split(['|']);
          if Length(Parts) < 15 then
            raise Exception.Create('Metadati originali incompleti per ' + OrigName + '.');

          TargetName := OrigName;
          if not SameText(OrigName, NewName) then
          begin
            if CampoPresenteInMemTable(NewName, OrigName) then
              raise Exception.Create('Esiste gia'' un campo chiamato ' + NewName + '.');
            if FieldHasAnyConstraint(OrigName) or FieldIsReferencedByForeignKey(OrigName) then
              raise Exception.Create('Non posso rinominare ' + OrigName +
                ': il campo partecipa a vincoli o relazioni.');
            ListaNuoviCampi.Add('ALTER ' + OrigName + ' TO ' + NewName);
            TargetName := NewName;
          end;

          if (not SameText(Parts[0], NormalizzaTipo(mtStruttura.FieldByName('Tipo').AsString))) or
             (StrToIntDef(Parts[1], 0) <> mtStruttura.FieldByName('Lunghezza').AsInteger) or
             (StrToIntDef(Parts[2], 0) <> mtStruttura.FieldByName('Prec.').AsInteger) or
             (StrToIntDef(Parts[3], 0) <> mtStruttura.FieldByName('Scala').AsInteger) or
             (not SameText(Parts[9], mtStruttura.FieldByName('Charset').AsString)) or
             (not SameText(Parts[10], mtStruttura.FieldByName('Collation').AsString)) then
          begin
            EnsureSafeTypeChange(
              OrigName,
              TargetName,
              OldSig,
              NormalizzaTipo(mtStruttura.FieldByName('Tipo').AsString),
              mtStruttura.FieldByName('Lunghezza').AsInteger,
              mtStruttura.FieldByName('Prec.').AsInteger,
              mtStruttura.FieldByName('Scala').AsInteger
            );
            ListaNuoviCampi.Add('ALTER ' + TargetName + ' TYPE ' +
              BuildDataTypeDefinition(
                mtStruttura.FieldByName('Tipo').AsString,
                mtStruttura.FieldByName('Charset').AsString,
                mtStruttura.FieldByName('Collation').AsString,
                mtStruttura.FieldByName('Lunghezza').AsInteger,
                mtStruttura.FieldByName('Prec.').AsInteger,
                mtStruttura.FieldByName('Scala').AsInteger
              ));
          end;

          OldDefault := Parts[5];
          NewDefault := Trim(mtStruttura.FieldByName('Default').AsString);
          if OldDefault <> NewDefault then
          begin
            if NewDefault = '' then
              ListaNuoviCampi.Add('ALTER ' + TargetName + ' DROP DEFAULT')
            else
              ListaNuoviCampi.Add('ALTER ' + TargetName + ' SET DEFAULT ' +
                BuildDefaultClause(mtStruttura.FieldByName('Tipo').AsString, NewDefault));
          end;

          OldNull := Parts[4];
          NewNull := UpperCase(Trim(mtStruttura.FieldByName('Null').AsString));
          if OldNull <> NewNull then
          begin
            if SameText(NewNull, 'NO') then
            begin
              EnsureNoNullValues(TargetName);
              ListaNuoviCampi.Add('ALTER ' + TargetName + ' SET NOT NULL');
            end
            else
            begin
              if SameText(mtStruttura.FieldByName('PK').AsString, 'SI') then
                raise Exception.Create('Un campo PRIMARY KEY non puo'' diventare nullable.');
              ListaNuoviCampi.Add('ALTER ' + TargetName + ' DROP NOT NULL');
            end;
          end;

          OldPK := Parts[7];
          NewPK := UpperCase(Trim(mtStruttura.FieldByName('PK').AsString));
          if OldPK <> NewPK then
          begin
            if SameText(OldPK, 'SI') then
              raise Exception.Create('Rimozione/modifica della PRIMARY KEY bloccata: puo'' rompere relazioni esistenti.');
            if TableHasPrimaryKey then
              raise Exception.Create('La tabella ha gia'' una PRIMARY KEY.');
            EnsureNoNullValues(TargetName);
            EnsureUniqueValues(TargetName, 'PRIMARY KEY');
            ListaNuoviCampi.Add('ADD CONSTRAINT PK_' + UpperCase(edtTableName.Text) +
              ' PRIMARY KEY (' + TargetName + ')');
          end;

          OldUnique := Parts[8];
          NewUnique := UpperCase(Trim(mtStruttura.FieldByName('Unique').AsString));
          if OldUnique <> NewUnique then
          begin
            if SameText(OldUnique, 'SI') then
              raise Exception.Create('Rimozione del vincolo UNIQUE bloccata: potrebbe essere usato da FK.');
            EnsureUniqueValues(TargetName, 'UNIQUE');
            ListaNuoviCampi.Add('ADD CONSTRAINT UK_' + UpperCase(edtTableName.Text) +
              '_' + TargetName + ' UNIQUE (' + TargetName + ')');
          end;

          OldFK := Parts[11] + '|' + Parts[12] + '|' + Parts[13] + '|' + Parts[14];
          NewFK := UpperCase(Trim(mtStruttura.FieldByName('FK_Tabella').AsString)) + '|' +
                   UpperCase(Trim(mtStruttura.FieldByName('FK_Campo').AsString)) + '|' +
                   UpperCase(Trim(mtStruttura.FieldByName('FK_OnDelete').AsString)) + '|' +
                   UpperCase(Trim(mtStruttura.FieldByName('FK_OnUpdate').AsString));
          if OldFK <> NewFK then
          begin
            FKConstraint := ConstraintNameForField(OrigName, 'FOREIGN KEY');
            if FKConstraint <> '' then
              ListaNuoviCampi.Add('DROP CONSTRAINT ' + FKConstraint);
            if (Trim(mtStruttura.FieldByName('FK_Tabella').AsString) <> '') and
               (Trim(mtStruttura.FieldByName('FK_Campo').AsString) <> '') then
              ListaNuoviCampi.Add(BuildForeignKeyClause(
                TargetName,
                mtStruttura.FieldByName('FK_Tabella').AsString,
                mtStruttura.FieldByName('FK_Campo').AsString,
                mtStruttura.FieldByName('FK_OnDelete').AsString,
                mtStruttura.FieldByName('FK_OnUpdate').AsString
              ));
          end;
        end;
      end;

      mtStruttura.Next;
    end;
  finally
    if mtStruttura.BookmarkValid(Bmk) then
      mtStruttura.GotoBookmark(Bmk);
    mtStruttura.FreeBookmark(Bmk);
    mtStruttura.EnableControls;
  end;
end;

procedure TFrmTableEditor.btnAddFieldClick(Sender: TObject);
var
  SQLPart  : string;
  NomeCampo: string;
  TipoCampo: string;
  FkTbl    : string;
  FkCol    : string;
  FkDel    : string;
  FkUpd    : string;
begin
  // -------------------------------------------------------
  // 1. VALIDAZIONE INPUT
  // -------------------------------------------------------
  NomeCampo := UpperCase(Trim(edtFieldName.Text));
  TipoCampo := Trim(cmbDataType.Text);

  if NomeCampo = '' then
  begin
    ShowMessage('Inserire il nome del campo!');
    edtFieldName.SetFocus;
    Exit;
  end;

  if TipoCampo = '' then
  begin
    ShowMessage('Selezionare il tipo del campo!');
    cmbDataType.SetFocus;
    Exit;
  end;

  if CampoPresenteInMemTable(NomeCampo,
     IfThen(FStaModificandoCampoEsistente,
       mtStruttura.FieldByName('OrigCampo').AsString, '')) then
  begin
    ShowMessage('Esiste gia'' un campo chiamato ' + NomeCampo + '.');
    edtFieldName.SetFocus;
    Exit;
  end;

  // Controllo lunghezza per stringhe
  if ((TipoCampo = 'VARCHAR') or (TipoCampo = 'CHAR')) and (seLength.Value <= 0) then
  begin
    ShowMessage('Per VARCHAR e CHAR è necessario specificare una lunghezza > 0.');
    seLength.SetFocus;
    Exit;
  end;

  // Controllo precisione per numerici
  if ((TipoCampo = 'NUMERIC') or (TipoCampo = 'DECIMAL')) and (sePrecision.Value <= 0) then
  begin
    ShowMessage('Per NUMERIC e DECIMAL è necessaria una precisione > 0.');
    sePrecision.SetFocus;
    Exit;
  end;

  // Controllo: UNIQUE e PK insieme non ha senso
  if chkPK.Checked and chkUnique.Checked then
  begin
    ShowMessage('Un campo PRIMARY KEY è già implicitamente univoco.' + sLineBreak +
                'Deseleziona "Unique".');
    Exit;
  end;

  // Controllo: AutoIncrement solo per interi
  if chkAutoInc.Checked and
     not ((TipoCampo = 'INTEGER') or (TipoCampo = 'BIGINT') or (TipoCampo = 'SMALLINT')) then
  begin
    ShowMessage('GENERATED AS IDENTITY è supportato solo per INTEGER, BIGINT e SMALLINT.');
    Exit;
  end;

  // Controllo coerenza FK: se compili una parte, devi compilare anche l'altra
  FkTbl := UpperCase(Trim(edtFKTable.Text));
  FkCol := UpperCase(Trim(edtFKField.Text));

  if (FkTbl <> '') and (FkCol = '') then
  begin
    ShowMessage('Hai specificato la tabella FK ma non il campo referenziato.');
    edtFKField.SetFocus;
    Exit;
  end;
  if (FkTbl = '') and (FkCol <> '') then
  begin
    ShowMessage('Hai specificato il campo FK ma non la tabella referenziata.');
    edtFKTable.SetFocus;
    Exit;
  end;

  try
    ValidaDefinizioneForeignKey(
      NomeCampo,
      TipoCampo,
      FkTbl,
      FkCol,
      cmbFKDelete.Text,
      Trim(edtDefaultValue.Text),
      seLength.Value,
      sePrecision.Value,
      seScale.Value,
      chkNotNull.Checked,
      chkPK.Checked
    );
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      if FkTbl = '' then
        edtFKTable.SetFocus
      else
        edtFKField.SetFocus;
      Exit;
    end;
  end;

  if InModalitaModifica and FStaModificandoCampoEsistente then
  begin
    try
      ScriviControlliSuRecordCorrente;
      RigeneraComandiModifica;
    except
      on E: Exception do
      begin
        ShowMessage(E.Message);
        MostraStruttura(edtTableName.Text);
        Exit;
      end;
    end;

    AggiornaPreviewSQL;
    AdattaColonneGrid;
    PulisciControlli;
    FStaModificandoCampoEsistente := False;
    btnAddField.Caption := 'Aggiungi Campo';
    edtFieldName.SetFocus;
    Exit;
  end;

  // -------------------------------------------------------
  // 2. PREPARAZIONE MEMTABLE (se non ancora attiva)
  // -------------------------------------------------------
  if not mtStruttura.Active then
    PreparaMemTableVuota;

  // -------------------------------------------------------
  // 3. SCRITTURA NELLA MEMTABLE (visualizzazione Grid)
  // -------------------------------------------------------
  FkDel := cmbFKDelete.Text;
  FkUpd := '';
  // Leggi cmbFKUpdate solo se il componente esiste nel form
  if Assigned(FindComponent('cmbFKUpdate')) then
    FkUpd := TComboBox(FindComponent('cmbFKUpdate')).Text;

  mtStruttura.Append;
  try
    mtStruttura.FieldByName('Campo').AsString    := NomeCampo;
    mtStruttura.FieldByName('Tipo').AsString     := TipoCampo;
    mtStruttura.FieldByName('Lunghezza').AsInteger := seLength.Value;
    mtStruttura.FieldByName('Prec.').AsInteger   := sePrecision.Value;
    mtStruttura.FieldByName('Scala').AsInteger   := seScale.Value;
    mtStruttura.FieldByName('Null').AsString     := IfThen(chkNotNull.Checked or chkPK.Checked, 'NO', 'SI');
    mtStruttura.FieldByName('Default').AsString  := Trim(edtDefaultValue.Text);
    mtStruttura.FieldByName('PK').AsString       := IfThen(chkPK.Checked, 'SI', '');
    mtStruttura.FieldByName('Unique').AsString   := IfThen(chkUnique.Checked, 'SI', '');
    mtStruttura.FieldByName('Ident.').AsString   := IfThen(chkAutoInc.Checked, 'SI', '');

    // Charset e Collation (solo per stringhe)
    if (TipoCampo = 'VARCHAR') or (TipoCampo = 'CHAR') or
       (NormalizzaTipo(TipoCampo) = 'BLOB SUB_TYPE 1') then
    begin
      if mtStruttura.FindField('Charset') <> nil then
        mtStruttura.FieldByName('Charset').AsString   := cmbCharset.Text;
      if mtStruttura.FindField('Collation') <> nil then
        mtStruttura.FieldByName('Collation').AsString := cmbCollation.Text;
    end
    else
    begin
      if mtStruttura.FindField('Charset') <> nil then
        mtStruttura.FieldByName('Charset').AsString   := '';
      if mtStruttura.FindField('Collation') <> nil then
        mtStruttura.FieldByName('Collation').AsString := '';
    end;

    // FK
    if mtStruttura.FindField('FK_Tabella') <> nil then
      mtStruttura.FieldByName('FK_Tabella').AsString  := FkTbl;
    if mtStruttura.FindField('FK_Campo') <> nil then
      mtStruttura.FieldByName('FK_Campo').AsString    := FkCol;
    if mtStruttura.FindField('FK_OnDelete') <> nil then
      mtStruttura.FieldByName('FK_OnDelete').AsString := FkDel;
    if mtStruttura.FindField('FK_OnUpdate') <> nil then
      mtStruttura.FieldByName('FK_OnUpdate').AsString := FkUpd;

    mtStruttura.Post;
  except
    mtStruttura.Cancel;
    raise;
  end;

  if InModalitaModifica then
  begin
    try
      RigeneraComandiModifica;
    except
      on E: Exception do
      begin
        ShowMessage(E.Message);
        mtStruttura.Delete;
        Exit;
      end;
    end;

    AggiornaPreviewSQL;
    AdattaColonneGrid;
    PulisciControlli;
    edtFieldName.SetFocus;
    Exit;
  end;

  // -------------------------------------------------------
  // 4. COSTRUZIONE STRINGA SQL PER ALTER TABLE / PREVIEW
  // -------------------------------------------------------
  SQLPart := 'ADD ' + BuildFieldDefinition(
    NomeCampo,
    TipoCampo,
    Trim(edtDefaultValue.Text),
    cmbCharset.Text,
    cmbCollation.Text,
    seLength.Value,
    sePrecision.Value,
    seScale.Value,
    chkPK.Checked,
    chkNotNull.Checked,
    chkUnique.Checked,
    chkAutoInc.Checked
  );

  // --- 4d. FOREIGN KEY ---
  // In un ALTER TABLE, la FK va come constraint separato dopo la colonna
  // La aggiungiamo come secondo statement nella lista
  if (FkTbl <> '') and (FkCol <> '') then
  begin
    if ListaNuoviCampi = nil then
      ListaNuoviCampi := TStringList.Create;

    // Prima aggiungiamo la colonna
    ListaNuoviCampi.Add(SQLPart);

    // Poi la FK come constraint separato
    SQLPart := 'ADD CONSTRAINT FK_' +
               UpperCase(edtTableName.Text) + '_' + NomeCampo +
               ' FOREIGN KEY (' + NomeCampo + ')' +
               ' REFERENCES ' + FkTbl + '(' + FkCol + ')';

    if SameText(FkDel, 'CASCADE') then
      SQLPart := SQLPart + ' ON DELETE CASCADE'
    else if SameText(FkDel, 'SET NULL') then
      SQLPart := SQLPart + ' ON DELETE SET NULL'
    else if SameText(FkDel, 'SET DEFAULT') then
      SQLPart := SQLPart + ' ON DELETE SET DEFAULT'
    else if SameText(FkDel, 'NO ACTION') then
      SQLPart := SQLPart + ' ON DELETE NO ACTION';

    if SameText(FkUpd, 'CASCADE') then
      SQLPart := SQLPart + ' ON UPDATE CASCADE'
    else if SameText(FkUpd, 'SET NULL') then
      SQLPart := SQLPart + ' ON UPDATE SET NULL'
    else if SameText(FkUpd, 'SET DEFAULT') then
      SQLPart := SQLPart + ' ON UPDATE SET DEFAULT'
    else if SameText(FkUpd, 'NO ACTION') then
      SQLPart := SQLPart + ' ON UPDATE NO ACTION';

    ListaNuoviCampi.Add(SQLPart);
  end
  else
  begin
    // Nessuna FK: aggiungiamo solo la colonna
    if ListaNuoviCampi = nil then
      ListaNuoviCampi := TStringList.Create;

    ListaNuoviCampi.Add(SQLPart);
  end;

  // -------------------------------------------------------
  // 5. PULIZIA E FOCUS
  // -------------------------------------------------------
  AggiornaPreviewSQL;
  AdattaColonneGrid;
  PulisciControlli;
  edtFieldName.SetFocus;
end;



//----------------------------------------------------------

procedure TFrmTableEditor.chkNotNullClick(Sender: TObject);
begin
    if chkPk.Checked then
    chkNotNull.Checked := True;
end;

procedure TFrmTableEditor.chkPKClick(Sender: TObject);
begin
   chkNotNull.Checked := chkPK.Checked;
end;

procedure TFrmTableEditor.dbgStrutturaDblClick(Sender: TObject);
begin
  CaricaCampoSelezionatoNeiControlli;
end;



procedure TFrmTableEditor.cmbCharsetChange(Sender: TObject);
begin
  cmbCollation.Items.Clear;
  cmbCollation.Items.Add(''); // Sempre un'opzione vuota per il default

  if cmbCharset.Text = 'UTF8' then
  begin
    cmbCollation.Items.Add('UNICODE');
    cmbCollation.Items.Add('UNICODE_CI');    // Case Insensitive
    cmbCollation.Items.Add('UNICODE_CI_AI'); // Case & Accent Insensitive (Firebird 2.5+)
    cmbCollation.Items.Add('UTF8');
  end
  else if (cmbCharset.Text = 'WIN1252') or (cmbCharset.Text = 'ISO8859_1') then
  begin
    cmbCollation.Items.Add('WIN1252');
    cmbCollation.Items.Add('WIN_ITALIAN');
    cmbCollation.Items.Add('PXW_INTL');
    if cmbCharset.Text = 'ISO8859_1' then cmbCollation.Items.Add('PT_BR');
  end
  else if cmbCharset.Text = 'NONE' then
  begin
    cmbCollation.Items.Add('NONE');
  end;

  // Seleziona la prima (vuota) per default
  cmbCollation.ItemIndex := 0;
end;

procedure TFrmTableEditor.cmbDataTypeChange(Sender: TObject);
var
  SType    : string;
  IsString : Boolean;
  IsNumeric: Boolean;
  IsInt    : Boolean;
  IsBlob   : Boolean;
begin
  SType := Trim(cmbDataType.Text);

  // -------------------------------------------------------
  // 1. CLASSIFICAZIONE DEL TIPO SELEZIONATO
  // -------------------------------------------------------
  IsString  := (SType = 'VARCHAR') or (SType = 'CHAR');
  IsNumeric := (SType = 'NUMERIC') or (SType = 'DECIMAL');
  IsInt     := (SType = 'INTEGER') or (SType = 'BIGINT') or (SType = 'SMALLINT');
  IsBlob    := StartsText('BLOB', SType);

  // -------------------------------------------------------
  // 2. RESET COMPLETO DI TUTTI I CONTROLLI
  //    Prima azzeriamo tutto, poi abilitiamo solo il necessario.
  //    Così non restano mai valori "fantasma" da un tipo precedente.
  // -------------------------------------------------------

  // SpinEdit
  seLength.Value    := 0;
  seLength.Enabled  := False;

  sePrecision.Value   := 0;
  sePrecision.Enabled := False;

  seScale.Value   := 0;
  seScale.Enabled := False;

  // Charset
  cmbCharset.Enabled   := False;
  cmbCharset.ItemIndex := -1;   // Deseleziona senza svuotare la lista

  // Collation
  cmbCollation.Enabled := False;
  cmbCollation.Items.Clear;
  cmbCollation.ItemIndex := -1;

  // FK (disabilita i controlli se il tipo non supporta FK — opzionale ma pulito)
  edtFKTable.Enabled   := True;  // Le FK sono sempre possibili in linea di principio
  edtFKField.Enabled   := True;
  cmbFKDelete.Enabled  := True;

  // AutoIncrement
  chkAutoInc.Enabled := False;
  chkAutoInc.Checked := False;  // Reset sempre: evita che resti spuntato su tipi non interi

  // Default Value: lo svuotiamo per evitare default non compatibili col nuovo tipo
  edtDefaultValue.Text    := '';
  edtDefaultValue.Enabled := True; // Sempre editabile tranne BLOB (vedi sotto)

  // NOT NULL e PK rimangono invariati: è una scelta dell'utente, non del tipo
  // UNIQUE rimane invariato per lo stesso motivo

  // -------------------------------------------------------
  // 3. ABILITAZIONE SELETTIVA E VALORI DEFAULT UTILI
  // -------------------------------------------------------

  if IsString then
  begin
    // VARCHAR/CHAR: lunghezza obbligatoria, charset e collation disponibili
    seLength.Enabled  := True;
    seLength.Value    := 50;        // Default ragionevole

    cmbCharset.Enabled  := True;
    cmbCollation.Enabled := True;

    // Preseleziona UTF8 come charset di default (il più comune)
    if cmbCharset.Items.IndexOf('UTF8') >= 0 then
    begin
      cmbCharset.ItemIndex := cmbCharset.Items.IndexOf('UTF8');
      // Popola le collation corrispondenti richiamando il handler
      cmbCharsetChange(nil);
    end;
  end

  else if IsNumeric then
  begin
    // NUMERIC/DECIMAL: precisione e scala, niente lunghezza né charset
    sePrecision.Enabled := True;
    seScale.Enabled     := True;

    if SType = 'DECIMAL' then
    begin
      sePrecision.Value := 12;
      seScale.Value     := 2;
    end
    else // NUMERIC
    begin
      sePrecision.Value := 10;
      seScale.Value     := 2;
    end;
  end

  else if IsInt then
  begin
    // INTEGER/BIGINT/SMALLINT: solo autoincrement, nient'altro
    chkAutoInc.Enabled := True;
    // Non tocchiamo chkAutoInc.Checked: se l'utente lo aveva già spuntato
    // e cambia da INTEGER a BIGINT, lo manteniamo. Il reset lo facciamo
    // SOLO se il tipo non supporta l'identity (già gestito nel reset sopra).
  end

  else if IsBlob then
  begin
    // BLOB: il charset serve solo per SUB_TYPE 1 (testo)
    cmbCharset.Enabled      := NormalizzaTipo(SType) = 'BLOB SUB_TYPE 1';
    edtDefaultValue.Enabled := False;  // I BLOB non supportano DEFAULT
    edtDefaultValue.Text    := '';

    // Preseleziona UTF8 per i BLOB testuali
    if cmbCharset.Enabled and (cmbCharset.Items.IndexOf('UTF8') >= 0) then
      cmbCharset.ItemIndex := cmbCharset.Items.IndexOf('UTF8');
    // Per i BLOB non popoliamo le collation (non applicabili)
    cmbCollation.Enabled := False;
  end

  else if SType = 'FLOAT' then
  begin
    // FLOAT: nessun parametro, nessuna opzione speciale
    // tutto già resettato, non c'è nulla da abilitare
  end

  else if SType = 'DOUBLE PRECISION' then
  begin
    // Come FLOAT, nessun parametro aggiuntivo
  end

  else if (SType = 'DATE') or (SType = 'TIME') or (SType = 'TIMESTAMP') then
  begin
    // Tipi data/ora: il default può essere una costante Firebird
    // come 'NOW' o 'TODAY', lasciamo edtDefaultValue libero
    // Nessun altro controllo da abilitare
  end

  else if SType = 'BOOLEAN' then
  begin
    // BOOLEAN: il default può essere TRUE o FALSE
    // Nessun parametro di tipo, ma il default è significativo
    // edtDefaultValue rimane abilitato
  end;

  // -------------------------------------------------------
  // 4. AGGIORNAMENTO STATO VISIVO DEI LABEL
  //    Se hai Label collegati ai controlli, aggiorna il loro
  //    colore per dare feedback visivo su cosa è attivo.
  // -------------------------------------------------------
  // Lunghezza
  if Assigned(FindComponent('Label3')) then  // Label del seLength
    TLabel(FindComponent('Label3')).Enabled := seLength.Enabled;

  // Precisione
  if Assigned(FindComponent('Label4')) then  // Label del sePrecision
    TLabel(FindComponent('Label4')).Enabled := sePrecision.Enabled;

  // Scala
  if Assigned(FindComponent('Label5')) then  // Label del seScale
    TLabel(FindComponent('Label5')).Enabled := seScale.Enabled;

  // Charset
  if Assigned(FindComponent('Label6')) then
    TLabel(FindComponent('Label6')).Enabled := cmbCharset.Enabled;

  // Collation
  if Assigned(FindComponent('Label7')) then
    TLabel(FindComponent('Label7')).Enabled := cmbCollation.Enabled;

  // -------------------------------------------------------
  // 5. AGGIORNAMENTO PREVIEW SQL (se già presente nel memo)
  //    Quando l'utente cambia tipo, la preview precedente
  //    non è più valida: la puliamo per evitare confusione.
  // -------------------------------------------------------
  // Decommenta se vuoi questo comportamento:
  // memSQLPreview.Clear;
end;



procedure TFrmTableEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
FrmMain.miModificaTabella.Tag := 0;
end;

procedure TFrmTableEditor.FormCreate(Sender: TObject);
begin

  FCampiOriginali := TStringList.Create;
  ListaNuoviCampi := TStringList.Create;
  FStaModificandoCampoEsistente := False;

  // Caricamento Charset Standard
  cmbCharset.Items.Clear;
  cmbCharset.Items.Add('');         // Opzione vuota (usa default DB)
  cmbCharset.Items.Add('UTF8');
  cmbCharset.Items.Add('WIN1252');
  cmbCharset.Items.Add('ISO8859_1');
  cmbCharset.Items.Add('NONE');
  cmbCharset.Items.Add('ASCII');

  cmbCharset.ItemIndex := 0;

end;

procedure TFrmTableEditor.FormDestroy(Sender: TObject);
begin

  // 2. Liberiamo la StringList (tua vecchia destroy)
  if Assigned(FCampiOriginali) then
    FCampiOriginali.Free;

   if Assigned(ListaNuoviCampi) then
    ListaNuoviCampi.Free;

    //Riassegno il valore iniziale al Tag del menu
    //così vuol dire che non è stato premuto
    FrmMain.miModificaTabella.Tag := 0;
end;

procedure TFrmTableEditor.FormShow(Sender: TObject);
begin
 if edtTableName.CanFocus then
    edtTableName.SetFocus;

    //se ho premuto il popup menu Modifica Tabella disabilito
    //la possibilità di eliminare le righe...
 if InModalitaModifica Then
  begin
    btnRemoveField.Visible := False;
    miElimina.Visible := False;
    btnSalvaModifica.Visible := True;
    btnCreateFinal.Enabled := False;
    //btnMoveUp.Visible := False;
    Self.Caption := 'Modalità modifica tabella: doppio click su un campo per modificarlo';
  end
  else
  begin
    btnRemoveField.Visible := true;
    miElimina.Visible := true;
    btnSalvaModifica.Visible := False;
    //btnMoveUp.Visible := True;
    Self.Caption := 'Modalità creazione nuova tabella';
    PreparaMemTableVuota;
  end;

  AggiornaPreviewSQL;

 //if edtFieldName.CanFocus then
    //edtFieldName.SetFocus;
end;




procedure TFrmTableEditor.miEliminaClick(Sender: TObject);
begin
RimuoviCampoSelezionato;
end;

//-----------------------------------------------------------------------


procedure TFrmTableEditor.miModificaClick(Sender: TObject);
var
  Item: TListItem;
  SavedName: ^string;
begin
  Item := nil;
  //Item := lvSummary.Selected;
  if not Assigned(Item) then Exit;

  if Item.Data = nil then
  begin
    New(SavedName);
    SavedName^ := Item.Caption;
    Item.Data := SavedName;
  end;

  edtFieldName.Text := Item.Caption;
  cmbDataType.Text  := Item.SubItems[0];
  seLength.Text     := Item.SubItems[1];
  sePrecision.Text  := Item.SubItems[2];
  seScale.Text      := Item.SubItems[3];
  cmbCollation.Text    := Item.SubItems[5];
  edtDefaultValue.Text := Item.SubItems[6];

  chkNotNull.Checked := (Item.SubItems[7] = 'SI');
  chkPK.Checked      := (Item.SubItems[8] = 'SI');
  chkAutoInc.Checked := (Item.SubItems[9] = 'SI');
  chkUnique.Checked  := (Item.SubItems[10] = 'SI');

  btnAddField.Enabled      := False;
  btnSalvaModifica.Visible := True;
  btnAnnulla.Visible       := True;
  edtFieldName.SetFocus;
end;

//------------------------------------------------------




procedure TFrmTableEditor.btnAnnullaClick(Sender: TObject);
begin
  if MessageDlg('Annullare le modifiche non salvate?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    if ListaNuoviCampi <> nil then ListaNuoviCampi.Clear;
    FStaModificandoCampoEsistente := False;
    btnAddField.Caption := 'Aggiungi Campo';
    memSQLPreview.Clear;

    // Ricarichiamo la struttura originale dal DB nella MemTable
    MostraStruttura(edtTableName.Text);

    ShowMessage('Modifiche annullate.');
  end;
end;


//-----------------------------------------------



//--------------------------------------------

procedure TFrmTableEditor.btnCreateFinalClick(Sender: TObject);
var
  SQLCommand: string;
begin
  if not FrmMain.EnsureCanWriteActiveDatabase('creare tabelle') then
    Exit;

  // 1. Validazione
  if (Trim(edtTableName.Text) = '') or (mtStruttura.RecordCount = 0) then
  begin
    ShowMessage('Dati mancanti: Nome tabella o Campi nella griglia.');
    Exit;
  end;

  // 2. Generiamo l'SQL leggendo dalla MemTable
  try
    SQLCommand := BuildSQL;
  except
    on E: Exception do
    begin
      ShowMessage('Errore nella generazione dell''SQL: ' + E.Message);
      Exit;
    end;
  end;

  // 3. Conferma visiva (mostriamo l'SQL per sicurezza)
  if MessageDlg('Creare la nuova tabella nel database?' + sLineBreak + sLineBreak + SQLCommand,
                mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  // 4. Esecuzione sul Database
  try
    // Usiamo la connessione del Main
    if not FrmMain.FDConn.InTransaction then
      FrmMain.FDConn.StartTransaction;

    try
      FrmMain.FDConn.ExecSQL(SQLCommand);

      // Se tutto va bene, facciamo il Commit definitivo
      FrmMain.FDConn.Commit;

      ShowMessage('Tabella ' + UpperCase(edtTableName.Text) + ' creata con successo!');

      // Aggiorniamo subito il DB connesso nel Main per mostrare la nuova tabella
      FrmMain.AggiornaDatabaseConnesso;

      ModalResult := mrOk;
    except
      on E: Exception do
      begin
        // In caso di errore, annulliamo tutto quello che è successo nella transazione
        if FrmMain.FDConn.InTransaction then
          FrmMain.FDConn.Rollback;

        MessageDlg('Errore Firebird durante la creazione:' + sLineBreak + E.Message, mtError, [mbOK], 0);
      end;
    end;
  finally
    // Eventuali pulizie finali (es. riportare il cursore a clDefault se l'avevi messo a HourGlass)
  end;
end;



procedure TFrmTableEditor.btnRemoveFieldClick(Sender: TObject);
begin
RimuoviCampoSelezionato;
end;


//--------------------------------------------------------------

procedure TFrmTableEditor.btnSalvaModificaClick(Sender: TObject);
var
  i, Successo: Integer;
  FullSQL: string;
begin
  if not FrmMain.EnsureCanWriteActiveDatabase('modificare tabelle') then
    Exit;

  if (ListaNuoviCampi = nil) or (ListaNuoviCampi.Count = 0) then
  begin
    try
      RigeneraComandiModifica;
    except
      on E: Exception do
      begin
        MessageDlg('Modifica non compatibile:' + sLineBreak + sLineBreak + E.Message,
          mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  end;

  if (ListaNuoviCampi = nil) or (ListaNuoviCampi.Count = 0) then
  begin
    ShowMessage('Nessuna modifica da salvare.');
    Exit;
  end;

  // Conferma prima di eseguire
  if MessageDlg('Applicare ' + IntToStr(ListaNuoviCampi.Count) +
                ' modifica/e alla tabella ' + UpperCase(edtTableName.Text) + '?',
                mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;

  FrmMain.qryDati.Close;
  qryStruttura.Close;

  // Unica transazione: o tutto passa o tutto torna indietro
  if not FrmMain.FDConn.InTransaction then
    FrmMain.FDConn.StartTransaction;
  Successo := 0;
  try
    for i := 0 to ListaNuoviCampi.Count - 1 do
    begin
      FullSQL := 'ALTER TABLE ' + UpperCase(edtTableName.Text) +
                 ' ' + ListaNuoviCampi[i];
      FrmMain.FDConn.ExecSQL(FullSQL);
      Inc(Successo);
    end;

    FrmMain.FDConn.Commit;

    ShowMessage(IntToStr(Successo) + ' modifica/e applicate con successo.');
    ListaNuoviCampi.Clear;
    memSQLPreview.Clear;
    FStaModificandoCampoEsistente := False;
    btnAddField.Caption := 'Aggiungi Campo';
    MostraStruttura(edtTableName.Text);
    FrmMain.AggiornaDatabaseConnesso;

  except
    on E: Exception do
    begin
      if FrmMain.FDConn.InTransaction then
        FrmMain.FDConn.Rollback;
      MessageDlg('Errore — Rollback eseguito. Nessuna modifica applicata.' +
                 sLineBreak + sLineBreak + 'Comando:' + sLineBreak + FullSQL +
                 sLineBreak + sLineBreak + 'Errore:' + sLineBreak + E.Message,
                 mtError, [mbOK], 0);
    end;
  end;
end;


//----------------------------------------------

procedure TFrmTableEditor.PulisciControlli;
begin
  edtFieldName.Text := '';
  cmbDataType.ItemIndex := -1; // Seleziona il primo tipo (es. VARCHAR)

  seLength.Value := 0;    // Uso .Value se sono SpinEdit, altrimenti .Text := '0'
  sePrecision.Value := 0;
  seScale.Value := 0;

  cmbCollation.ItemIndex := -1; // Svuota la collation
  edtDefaultValue.Text := '';

  chkNotNull.Checked := False;
  chkPK.Checked := False;
  chkAutoInc.Checked := False;
  chkUnique.Checked := False;

  edtFKTable.Text := '';
  edtFKField.Text := '';
  cmbFKDelete.ItemIndex := -1;
  cmbCharSet.ItemIndex := -1;

  //edtFieldName.SetFocus;
end;

//------------INIZIO--BUILDSQL--------------------

function TFrmTableEditor.BuildSQL: string;
var
  sb: TStringBuilder;
  FieldName, SType, DefaultVal, CharsetVal, CollationVal: string;
  Lungh, Prec, Scala: Integer;
  IsPK, IsNotNull, IsUnique, IsAuto: Boolean;
  PKFields, FKBlock: string;
  FkTbl, FkCol, FkDel, FkUpd: string;
  FkConstraintName: string;
  NeedComma: Boolean;
begin
  if Trim(edtTableName.Text) = '' then
    raise Exception.Create('Nome tabella mancante.');
  if mtStruttura.RecordCount = 0 then
    raise Exception.Create('Nessun campo definito.');

  sb       := TStringBuilder.Create;
  PKFields := '';
  FKBlock  := '';
  NeedComma := False;

  try
    sb.AppendLine('CREATE TABLE ' + UpperCase(edtTableName.Text) + ' (');

    mtStruttura.First;
    while not mtStruttura.Eof do
    begin
      FieldName   := Trim(mtStruttura.FieldByName('Campo').AsString);
      SType       := Trim(mtStruttura.FieldByName('Tipo').AsString);
      Lungh       := mtStruttura.FieldByName('Lunghezza').AsInteger;
      Prec        := mtStruttura.FieldByName('Prec.').AsInteger;
      Scala       := mtStruttura.FieldByName('Scala').AsInteger;
      DefaultVal  := Trim(mtStruttura.FieldByName('Default').AsString);
      CharsetVal  := Trim(mtStruttura.FieldByName('Charset').AsString);
      CollationVal := Trim(mtStruttura.FieldByName('Collation').AsString);
      IsPK      := SameText(mtStruttura.FieldByName('PK').AsString, 'SI');
      IsNotNull := SameText(mtStruttura.FieldByName('Null').AsString, 'NO');
      IsUnique  := SameText(mtStruttura.FieldByName('Unique').AsString, 'SI');
      IsAuto    := SameText(mtStruttura.FieldByName('Ident.').AsString, 'SI');

      // Virgola prima della riga (non sulla prima)
      if NeedComma then sb.Append(',' + sLineBreak);
      NeedComma := True;

      if (SType = 'VARCHAR') or (SType = 'CHAR') then
        if Lungh <= 0 then
          Lungh := 50; // fallback sicuro

      sb.Append('  ' + BuildFieldDefinition(
        FieldName,
        SType,
        DefaultVal,
        CharsetVal,
        CollationVal,
        Lungh,
        Prec,
        Scala,
        IsPK,
        IsNotNull,
        IsUnique,
        IsAuto
      ));

      // --- Accumula PK ---
      if IsPK then
      begin
        if PKFields <> '' then PKFields := PKFields + ', ';
        PKFields := PKFields + FieldName;
      end;

      // --- Accumula FK ---
      FkTbl := Trim(mtStruttura.FieldByName('FK_Tabella').AsString);
      FkCol := Trim(mtStruttura.FieldByName('FK_Campo').AsString);
      if (FkTbl <> '') and (FkCol <> '') then
      begin
        FkDel := Trim(mtStruttura.FieldByName('FK_OnDelete').AsString);
        FkUpd := '';
        if mtStruttura.FindField('FK_OnUpdate') <> nil then
          FkUpd := Trim(mtStruttura.FieldByName('FK_OnUpdate').AsString);

        FkConstraintName := 'FK_' + UpperCase(edtTableName.Text) + '_' + FieldName;

        FKBlock := FKBlock + ',' + sLineBreak +
          '  CONSTRAINT ' + FkConstraintName +
          ' FOREIGN KEY (' + FieldName + ')' +
          ' REFERENCES ' + FkTbl + '(' + FkCol + ')';

        // ON DELETE — gestione completa Firebird
        if SameText(FkDel, 'CASCADE') then
          FKBlock := FKBlock + ' ON DELETE CASCADE'
        else if SameText(FkDel, 'SET NULL') then
          FKBlock := FKBlock + ' ON DELETE SET NULL'
        else if SameText(FkDel, 'SET DEFAULT') then
          FKBlock := FKBlock + ' ON DELETE SET DEFAULT'
        else if SameText(FkDel, 'NO ACTION') then
          FKBlock := FKBlock + ' ON DELETE NO ACTION';
        // RESTRICT = default Firebird, non va scritto

        // ON UPDATE
        if SameText(FkUpd, 'CASCADE') then
          FKBlock := FKBlock + ' ON UPDATE CASCADE'
        else if SameText(FkUpd, 'SET NULL') then
          FKBlock := FKBlock + ' ON UPDATE SET NULL'
        else if SameText(FkUpd, 'SET DEFAULT') then
          FKBlock := FKBlock + ' ON UPDATE SET DEFAULT'
        else if SameText(FkUpd, 'NO ACTION') then
          FKBlock := FKBlock + ' ON UPDATE NO ACTION';
      end;

      mtStruttura.Next;
    end;

    // --- PRIMARY KEY come constraint separato (pratica migliore) ---
    if PKFields <> '' then
      sb.Append(',' + sLineBreak +
        '  CONSTRAINT PK_' + UpperCase(edtTableName.Text) +
        ' PRIMARY KEY (' + PKFields + ')');

    // --- FOREIGN KEYS ---
    if FKBlock <> '' then
      sb.Append(FKBlock);

    sb.AppendLine('');
    sb.Append(');');

    Result := sb.ToString;
  finally
    sb.Free;
  end;
end;


//------------------Fine BuildSQL ------------------------------------

//-------------------funzione creata da Copilot---------

//------------------END Function ------------

end.

