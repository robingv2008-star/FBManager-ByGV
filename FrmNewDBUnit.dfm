object FrmNewDB: TFrmNewDB
  Left = 0
  Top = 0
  Caption = 'Nuovo Database'
  ClientHeight = 318
  ClientWidth = 496
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 231
    Width = 26
    Height = 15
    Caption = 'User'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 144
    Top = 207
    Width = 52
    Height = 15
    Caption = 'Password'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 8
    Top = 72
    Width = 145
    Height = 15
    Caption = 'Charset (Consigliato UTF8)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 8
    Top = 117
    Width = 196
    Height = 15
    Caption = 'Page Size (Consigliato 16.. per FB 4)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 8
    Top = 11
    Width = 221
    Height = 15
    Caption = 'Percorso dove salvare il nuovo database'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 8
    Top = 165
    Width = 64
    Height = 15
    Caption = 'SQL Dialect'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object edtPath: TEdit
    Left = 8
    Top = 32
    Width = 393
    Height = 23
    TabOrder = 1
    TextHint = 'Inserisci il percorso del database...'
  end
  object cmbCharset: TComboBox
    Left = 8
    Top = 88
    Width = 233
    Height = 23
    Style = csDropDownList
    ItemIndex = 0
    TabOrder = 2
    Text = 'UTF8'
    Items.Strings = (
      'UTF8'
      'WIN1252'
      'ISO8859_1'
      'NONE')
  end
  object cmbPageSize: TComboBox
    Left = 8
    Top = 136
    Width = 233
    Height = 23
    Style = csDropDownList
    ItemIndex = 2
    TabOrder = 3
    Text = '16384'
    Items.Strings = (
      '4096'
      '8192'
      '16384')
  end
  object edtUser: TEdit
    Left = 8
    Top = 224
    Width = 121
    Height = 23
    TabOrder = 5
    Text = 'SYSDBA'
  end
  object edtPass: TEdit
    Left = 144
    Top = 224
    Width = 121
    Height = 23
    TabOrder = 6
    Text = 'masterkey'
  end
  object btnOK: TBitBtn
    Left = 392
    Top = 280
    Width = 96
    Height = 25
    Caption = 'CREA DB'
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 7
    OnClick = btnOKClick
  end
  object btnCancel: TBitBtn
    Left = 8
    Top = 280
    Width = 97
    Height = 25
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 8
  end
  object cmbDialect: TComboBox
    Left = 8
    Top = 178
    Width = 145
    Height = 23
    Style = csDropDownList
    ItemIndex = 1
    TabOrder = 4
    Text = '3'
    Items.Strings = (
      '1'
      '3')
  end
  object btnBrowse: TBitBtn
    Left = 407
    Top = 31
    Width = 75
    Height = 25
    Caption = 'Percorso'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = btnBrowseClick
  end
  object SaveDlg: TSaveDialog
    DefaultExt = 'FDB'
    Options = [ofHideReadOnly, ofExtensionDifferent, ofEnableSizing]
    Left = 448
    Top = 64
  end
end
