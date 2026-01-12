object DM: TDM
  OnCreate = DataModuleCreate
  Height = 91
  Width = 344
  object FDConnection1: TFDConnection
    Params.Strings = (
      'User_Name=Taif'
      'DriverID=PG')
    Left = 48
    Top = 24
  end
  object FDQuery: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM Pecas')
    Left = 144
    Top = 24
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    Left = 248
    Top = 24
  end
end
