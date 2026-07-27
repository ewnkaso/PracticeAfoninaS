object WebModule1: TWebModule1
  Actions = <
    item
      Default = True
      Name = 'DefaultHandler'
      PathInfo = '/'
      OnAction = WebModule1DefaultHandlerAction
    end>
  Height = 243
  Width = 478
  object FDConnection1: TFDConnection
    Left = 96
    Top = 56
  end
  object FDQuery1: TFDQuery
    Connection = FDConnection1
    Left = 112
    Top = 152
  end
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=Project123!;Persist Security Info=T' +
      'rue;User ID=Project1User;Initial Catalog=PoraValitDB;Data Source' +
      '=.\SQLEXPRESS'
    Provider = 'SQLOLEDB.1'
    Left = 280
    Top = 144
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT TourName, Country, Price, DurationDays'
      'FROM Tours')
    Left = 216
    Top = 48
  end
end
