$gcpProject = "big-data-and-data-scinces"

$gcpImage = Read-Host "Ingrese el nombre de la imagen GCP"

$confirmar = Read-Host "Desea eliminar ambas imagenes? (S/N)"

if ($confirmar -ne "S") {
    exit
}

gcloud compute images delete $gcpImage `
    --project=$gcpProject `
    --quiet

if ($LASTEXITCODE -ne 0) {
    throw "Error eliminando imagen GCP"
}

Write-Host "Eliminacion finalizada"
