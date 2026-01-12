object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Taif'
  ClientHeight = 247
  ClientWidth = 269
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object Button1: TButton
    Left = 88
    Top = 56
    Width = 89
    Height = 25
    Caption = 'Inserir Clientes'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 88
    Top = 112
    Width = 89
    Height = 25
    Caption = 'Inserir Carros'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 88
    Top = 168
    Width = 89
    Height = 25
    Caption = 'Inserir Vendas'
    TabOrder = 2
    OnClick = Button3Click
  end
end
