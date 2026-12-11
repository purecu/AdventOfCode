$list = import-csv -path InputSet.csv

$counts = @{}
$list.id | foreach-object { $_id = $_; $counts.$_ += 1 }

$array = @()
$counts.keys | foreach-object { $array += [pscustomobject]@{id=[int]$_; count=[int]$counts.$_} }

$array = $array | sort-object -property count -Descending
$answer = $array[0].ID * $array[1].ID * $array[2].ID

write-host "Top 3 counts: $($array[0].count), $($array[1].count), $($array[2].count)"
write-host "Top 3 ids: $($array[0].id), $($array[1].id), $($array[2].id)"
write-host "Top 3 product of ids: $answer"

$array = $array | sort-object -property count 
$answer = $array[0].ID * $array[1].ID * $array[2].ID
write-host "Bottom 3 counts: $($array[0].count), $($array[1].count), $($array[2].count)"
write-host "Bottom 3 ids: $($array[0].id), $($array[1].id), $($array[2].id)"
write-host "Bottom 3 product of ids: $answer"
