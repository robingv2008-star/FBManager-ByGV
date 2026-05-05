object FrmTableEditor: TFrmTableEditor
  Left = 0
  Top = 0
  Caption = 'Modalit'#224' Creazione Nuova Tabella'
  ClientHeight = 804
  ClientWidth = 1277
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 73
    Height = 15
    Caption = 'Nome Tabella'
  end
  object Label2: TLabel
    Left = 8
    Top = 53
    Width = 125
    Height = 15
    Caption = 'Nome Campo/Colonna'
  end
  object Label3: TLabel
    Left = 215
    Top = 53
    Width = 65
    Height = 15
    Caption = 'Tipo di Dato'
  end
  object Label4: TLabel
    Left = 422
    Top = 59
    Width = 56
    Height = 15
    Caption = 'Lunghezza'
  end
  object Label5: TLabel
    Left = 549
    Top = 58
    Width = 48
    Height = 15
    Caption = 'Precision'
  end
  object Label6: TLabel
    Left = 676
    Top = 59
    Width = 27
    Height = 15
    Caption = 'Scale'
  end
  object Label7: TLabel
    Left = 8
    Top = 111
    Width = 63
    Height = 15
    Caption = 'Caracter Set'
  end
  object Label8: TLabel
    Left = 215
    Top = 113
    Width = 48
    Height = 15
    Caption = 'Collation'
  end
  object Label9: TLabel
    Left = 375
    Top = 114
    Width = 69
    Height = 15
    Caption = 'Default Value'
  end
  object Label10: TLabel
    Left = 512
    Top = 114
    Width = 106
    Height = 15
    Caption = 'Nome Tabella Padre'
  end
  object Label11: TLabel
    Left = 639
    Top = 111
    Width = 108
    Height = 15
    Caption = 'Nome Campo Padre'
  end
  object Label12: TLabel
    Left = 766
    Top = 111
    Width = 120
    Height = 15
    Caption = 'Azione (on delete, ecc)'
  end
  object edtFieldName: TEdit
    Left = 8
    Top = 74
    Width = 201
    Height = 23
    CharCase = ecUpperCase
    TabOrder = 1
  end
  object cmbDataType: TComboBox
    Left = 215
    Top = 74
    Width = 201
    Height = 23
    Style = csDropDownList
    DropDownCount = 20
    Sorted = True
    TabOrder = 2
    OnChange = cmbDataTypeChange
    Items.Strings = (
      'BIGINT'
      'BLOB SUB_TYPE 0'
      'BLOB SUB_TYPE 1 (TEXT)'
      'BOOLEAN'
      'CHAR'
      'DATE'
      'DECIMAL'
      'DOUBLE PRECISION'
      'FLOAT'
      'INTEGER'
      'NUMERIC'
      'SMALLINT'
      'TIME'
      'TIMESTAMP'
      'VARCHAR')
  end
  object seLength: TSpinEdit
    Left = 422
    Top = 74
    Width = 121
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 3
    Value = 0
  end
  object sePrecision: TSpinEdit
    Left = 549
    Top = 74
    Width = 121
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 4
    Value = 0
  end
  object seScale: TSpinEdit
    Left = 676
    Top = 74
    Width = 121
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 5
    Value = 0
  end
  object cmbCharset: TComboBox
    Left = 8
    Top = 132
    Width = 201
    Height = 23
    Style = csDropDownList
    TabOrder = 6
    OnChange = cmbCharsetChange
    Items.Strings = (
      'UTF8'
      'WIN1252'
      'WIN1250'
      'WIN1251'
      'ISO8859_1'
      'ISO8859_2'
      'DOS850'
      'DOS852'
      'OCTETS'
      'BIG_5'
      'SJIS'
      'EUCJ_JP')
  end
  object cmbCollation: TComboBox
    Left = 215
    Top = 132
    Width = 146
    Height = 23
    Style = csDropDownList
    TabOrder = 7
  end
  object edtDefaultValue: TEdit
    Left = 375
    Top = 132
    Width = 121
    Height = 23
    TabOrder = 8
  end
  object chkNotNull: TCheckBox
    Left = 111
    Top = 169
    Width = 73
    Height = 17
    Caption = 'Not Null'
    TabOrder = 9
    OnClick = chkNotNullClick
  end
  object chkPK: TCheckBox
    Left = 8
    Top = 169
    Width = 97
    Height = 17
    Caption = 'Primary Key'
    TabOrder = 10
    OnClick = chkPKClick
  end
  object chkAutoInc: TCheckBox
    Left = 206
    Top = 169
    Width = 107
    Height = 17
    Caption = 'AutoIncrement'
    TabOrder = 11
  end
  object btnAddField: TButton
    Left = 422
    Top = 161
    Width = 150
    Height = 33
    Caption = 'Aggiungi Campo'
    TabOrder = 12
    OnClick = btnAddFieldClick
  end
  object edtTableName: TEdit
    Left = 8
    Top = 24
    Width = 201
    Height = 23
    CharCase = ecUpperCase
    TabOrder = 0
  end
  object btnRemoveField: TButton
    Left = 1108
    Top = 160
    Width = 141
    Height = 34
    Caption = 'Rimuovi Campo selez.'
    TabOrder = 13
    OnClick = btnRemoveFieldClick
  end
  object btnCreateFinal: TButton
    Left = 1080
    Top = 627
    Width = 185
    Height = 46
    Caption = 'Crea la nuova Tabella'
    TabOrder = 14
    OnClick = btnCreateFinalClick
  end
  object memSQLPreview: TMemo
    Left = 8
    Top = 627
    Width = 657
    Height = 169
    ScrollBars = ssVertical
    TabOrder = 15
  end
  object chkUnique: TCheckBox
    Left = 319
    Top = 169
    Width = 74
    Height = 17
    Caption = 'Unique'
    TabOrder = 16
  end
  object btnSalvaModifica: TButton
    Left = 770
    Top = 161
    Width = 141
    Height = 33
    Caption = 'Salva Modifiche'
    TabOrder = 17
    OnClick = btnSalvaModificaClick
  end
  object btnAnnulla: TButton
    Left = 624
    Top = 160
    Width = 136
    Height = 34
    Caption = 'Annulla Modifiche'
    TabOrder = 18
    OnClick = btnAnnullaClick
  end
  object dbgStruttura: TDBGrid
    Left = 8
    Top = 200
    Width = 1257
    Height = 421
    DataSource = dsStruttura
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 19
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = dbgStrutturaDblClick
  end
  object edtFKTable: TEdit
    Left = 512
    Top = 132
    Width = 121
    Height = 23
    TabOrder = 20
  end
  object edtFKField: TEdit
    Left = 639
    Top = 132
    Width = 121
    Height = 23
    TabOrder = 21
  end
  object cmbFKDelete: TComboBox
    Left = 766
    Top = 132
    Width = 145
    Height = 23
    Style = csDropDownList
    TabOrder = 22
    Items.Strings = (
      'CASCADE'
      'SET NULL'
      'RESTRICT'
      'NO ACTION')
  end
  object PopupMenu1: TPopupMenu
    Left = 384
    Top = 264
    object miElimina: TMenuItem
      Caption = 'Elimina Riga Selezionata'
      OnClick = miEliminaClick
    end
  end
  object qryStruttura: TFDQuery
    Connection = FrmMain.FDConn
    Left = 960
    Top = 24
  end
  object dsStruttura: TDataSource
    DataSet = mtStruttura
    Left = 888
    Top = 24
  end
  object mtStruttura: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 1040
    Top = 24
  end
end
