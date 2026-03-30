object FrmPrincipal: TFrmPrincipal
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Contmatic Vendas'
  ClientHeight = 248
  ClientWidth = 282
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object btnClientes: TBitBtn
    Left = 56
    Top = 48
    Width = 161
    Height = 33
    Caption = 'Clientes'
    TabOrder = 0
    OnClick = btnClientesClick
  end
  object btnProdutos: TBitBtn
    Left = 56
    Top = 108
    Width = 161
    Height = 33
    Caption = 'Produtos'
    TabOrder = 1
    OnClick = btnProdutosClick
  end
  object btnPedidos: TBitBtn
    Left = 56
    Top = 168
    Width = 161
    Height = 33
    Caption = 'Pedidos'
    TabOrder = 2
    OnClick = btnPedidosClick
  end
end
