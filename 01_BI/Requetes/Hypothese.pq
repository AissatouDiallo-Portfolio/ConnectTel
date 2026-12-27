// Aissatou Diallo / ConnectTel
let
    Serie = List.Numbers(0,16,1),
    Choix = Table.FromList(Serie,Splitter.SplitByNothing(),{"Valeur"}),
    Sortie = Table.TransformColumnTypes(Choix,{{"Valeur",Int64.Type}})
in
    Sortie
