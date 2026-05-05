object FrmHelp: TFrmHelp
  Left = 0
  Top = 0
  Caption = 'Help Me!'
  ClientHeight = 640
  ClientWidth = 732
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object RichEdit1: TRichEdit
    Left = 8
    Top = 8
    Width = 716
    Height = 624
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Lines.Strings = (
      'Aiuto'
      'Questo Help serve soprattutto per spiegare ')
    ParentFont = False
    TabOrder = 0
  end
end
