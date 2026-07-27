unit WebModuleUnit1;

interface

uses
  System.SysUtils, System.Classes, Web.HTTPApp, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.ConsoleUI.Wait, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, Data.Win.ADODB, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TWebModule1 = class(TWebModule)
    FDConnection1: TFDConnection;
    FDQuery1: TFDQuery;
    ADOConnection1: TADOConnection;
    ADOQuery1: TADOQuery;
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation
{%CLASSGROUP 'System.Classes.TPersistent'}
{$R *.dfm}

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
begin
  Response.Content :=
    '<!DOCTYPE html><html><head><meta charset="UTF-8">' +
    '<title>Пора Валить</title>' +
    '<style>*{margin:0;padding:0;box-sizing:border-box;}body{font-family:Segoe UI,Arial,sans-serif;background:linear-gradient(135deg,#4A148C,#7B1FA2,#FF7043,#FFA726);padding:40px;min-height:100vh}.wrap{max-width:1200px;margin:auto}h1{text-align:center;color:#fff;font-size:46px}.sub{text-align:center;color:#fff;margin:10px 0 35px}.grid{display:flex;flex-wrap:wrap;gap:24px;justify-content:center}.card{width:340px;background:rgba(255,255,255,.18);border-radius:20px;padding:22px;color:#fff;backdrop-filter:blur(14px);box-shadow:0 10px 30px rgba(0,0,0,.25)}.tour{font-size:28px;font-weight:bold}.duration{margin-top:12px}.desc{margin-top:14px;min-height:90px;color:#FBE9E7}.price{margin-top:18px;font-size:30px;font-weight:bold;color:#FFD180}.footer{text-align:center;color:#fff;margin-top:35px}</style></head><body><div class="wrap"><h1>🌅 Пора Валить</h1><div class="sub">Путешествия с вайбом заката над морем ✈</div><div class="grid">';

  if not ADOConnection1.Connected then
    ADOConnection1.Open;

  ADOQuery1.Close;
  ADOQuery1.SQL.Text := 'SELECT TourName, Price, Duration, Description FROM Tours';
  ADOQuery1.Open;

  while not ADOQuery1.Eof do
  begin
    Response.Content := Response.Content +
      '<div class="card"><div class="tour">🌴 ' + ADOQuery1.FieldByName('TourName').AsString +
      '</div><div class="duration">📅 ' + ADOQuery1.FieldByName('Duration').AsString +
      '</div><div class="desc">' + ADOQuery1.FieldByName('Description').AsString +
      '</div><div class="price">💰 ' +
      FormatFloat('#,##0 ₽', ADOQuery1.FieldByName('Price').AsFloat) +
      '</div></div>';
    ADOQuery1.Next;
  end;

 Response.Content := Response.Content +
  '</div>' +

  '<h1 style="margin-top:60px;">👥 Наши клиенты</h1>' +
  '<div class="grid">';

ADOQuery1.Close;
ADOQuery1.SQL.Text :=
  'SELECT FullName, Phone, Email FROM Clients';
ADOQuery1.Open;

while not ADOQuery1.Eof do
begin
  Response.Content := Response.Content +

    '<div class="card">' +

      '<div class="tour">👤 ' +
      ADOQuery1.FieldByName('FullName').AsString +
      '</div>' +

      '<div class="duration">☎ ' +
      ADOQuery1.FieldByName('Phone').AsString +
      '</div>' +

      '<div class="desc">✉ ' +
      ADOQuery1.FieldByName('Email').AsString +
      '</div>' +

    '</div>';

  ADOQuery1.Next;
end;

Response.Content := Response.Content +
  '</div>' +

  '<h1 style="margin-top:60px;">📝 Оформленные заказы</h1>' +
  '<div class="grid">';

ADOQuery1.Close;
ADOQuery1.SQL.Text :=
  'SELECT ' +
  'c.FullName, ' +
  't.TourName, ' +
  'CONVERT(varchar(10), o.OrderDate, 104) AS OrderDate ' +
  'FROM Orders o ' +
  'INNER JOIN Clients c ON c.ClientID = o.ClientID ' +
  'INNER JOIN Tours t ON t.TourID = o.TourID';

ADOQuery1.Open;

while not ADOQuery1.Eof do
begin
  Response.Content := Response.Content +

    '<div class="card">' +

      '<div class="tour">📝 Заказ</div>' +

      '<div class="duration">👤 ' +
      ADOQuery1.FieldByName('FullName').AsString +
      '</div>' +

      '<div class="price">🌴 ' +
      ADOQuery1.FieldByName('TourName').AsString +
      '</div>' +

      '<div class="desc">📅 ' +
      DateToStr(ADOQuery1.FieldByName('OrderDate').AsDateTime) +
      '</div>' +

    '</div>';

  ADOQuery1.Next;
end;

  Response.Content := Response.Content +
    '</div><div class="footer">💜 Sopha 🧡</div></div></body></html>';
  Handled := True;
end;

end.
