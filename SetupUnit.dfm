object FrmSetup: TFrmSetup
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Setup Firebird'
  ClientHeight = 178
  ClientWidth = 620
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object lblInfo: TLabel
    Left = 16
    Top = 16
    Width = 585
    Height = 34
    AutoSize = False
    Caption = 'Seleziona la libreria client Firebird moderna da usare per database Firebird 3, 4 o 5. Per Firebird 2.5 la migrazione usa la cartella FBOLD64_MIGRATE.'
    WordWrap = True
  end
  object lblClient: TLabel
    Left = 16
    Top = 66
    Width = 114
    Height = 15
    Caption = 'Percorso fbclient.dll'
  end
  object edtClientLib: TEdit
    Left = 16
    Top = 86
    Width = 496
    Height = 23
    TabOrder = 0
  end
  object btnBrowse: TButton
    Left = 520
    Top = 84
    Width = 84
    Height = 27
    Caption = 'Sfoglia...'
    TabOrder = 1
    OnClick = btnBrowseClick
  end
  object btnAutoDetect: TButton
    Left = 16
    Top = 126
    Width = 140
    Height = 29
    Caption = 'Cerca automaticamente'
    TabOrder = 2
    OnClick = btnAutoDetectClick
  end
  object btnOk: TButton
    Left = 422
    Top = 126
    Width = 84
    Height = 29
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 3
    OnClick = btnOkClick
  end
  object btnCancel: TButton
    Left = 520
    Top = 126
    Width = 84
    Height = 29
    Cancel = True
    Caption = 'Annulla'
    ModalResult = 2
    TabOrder = 4
  end
  object dlgClientLib: TOpenDialog
    DefaultExt = 'dll'
    Filter = 'Firebird client (fbclient.dll)|fbclient.dll|DLL (*.dll)|*.dll|Tutti i file (*.*)|*.*'
    Options = [ofHideReadOnly, ofFileMustExist, ofEnableSizing]
    Title = 'Seleziona fbclient.dll'
    Left = 176
    Top = 122
  end
end
