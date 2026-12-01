let
    Source = Fact_EmergencyCare,
    #"Removed Other Columns" = Table.SelectColumns(Source,{"ORG_CODE", "ORG_NAME"}),
    #"Removed Duplicates" = Table.Distinct(#"Removed Other Columns"),
    #"Grouped Rows" = Table.Group(#"Removed Duplicates", {"ORG_CODE"}, {{"Record_Count", each Table.RowCount(_), Int64.Type}, {"OrganisationRows", each _, type table [ORG_CODE=nullable text, ORG_NAME=nullable text]}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "ORG_NAME", each let
    Names = List.Distinct(
        List.Select(
            [OrganisationRows][ORG_NAME],
            each _ <> null and Text.Trim(_) <> ""
        )
    )
in
    if List.Count(Names) = 0 then "Unknown Organisation"
    else if List.Count(Names) = 1 then Names{0}
    else "Name Conflict - Review"),
    #"Changed Type" = Table.TransformColumnTypes(#"Added Custom",{{"ORG_NAME", type text}}),
    #"Added Custom1" = Table.AddColumn(#"Changed Type", "Verified_Organisation_Name", each if [ORG_NAME] <> "Unknown Organisation" then [ORG_NAME]
else if [ORG_CODE] = "NR318" then "SEATON HOUSE"
else if [ORG_CODE] = "NVE16" then "FAVERSHAM MIU"
else "Unknown Organisation - " & [ORG_CODE]),
    #"Changed Type1" = Table.TransformColumnTypes(#"Added Custom1",{{"Verified_Organisation_Name", type text}}),
    #"Removed Other Columns1" = Table.SelectColumns(#"Changed Type1",{"ORG_CODE", "Verified_Organisation_Name"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Other Columns1",{{"Verified_Organisation_Name", "ORG_NAME"}})
in
    #"Renamed Columns"
