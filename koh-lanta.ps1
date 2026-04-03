function Lister-Joueurs($fichier) {
    $joueurs = Get-Content($fichier)
    return $joueurs
}

function Creer-Equipes($joueurs) {
    $joueurs = $joueurs | Sort-Object {Get-Random}
    $equipeJaune = @()
    $equipeRouge = @()

    $i = 0
    foreach($joueur in $joueurs) {
        if($i%2 -eq 0) {
            $equipeJaune += @($joueur)
        } else {
            $equipeRouge += @($joueur)
        }
       $i = $i+1
    }

    $equipes = @($equipeJaune, $equipeRouge)
    return $equipes
}

function Aleatoire-Equipes() {
    $i = Get-Random -Minimum 0 -Maximum 2
    $equipeChoisi = $i

    if($i -eq 0) {
        $couleurperdante = "Jaune"
    } else {
        $couleurperdante = "Rouge"
    }

    return $couleurperdante
}
function Conseil($equipePerdante, $equipeRouge, $equipeJaune) {
    
    if($equipePerdante -eq "Jaune") {
        $equipePerdanteElimine = $equipeJaune
        Write-Output $equipePerdanteElimine
    } else {
        $equipePerdanteElimine = $equipeRouge
        Write-Output $equipePerdanteElimine
    }
    Write-Output $equipePerdante

   


}

function Koh-Lanta($fichier) {
    $joueurs = Lister-Joueurs $fichier
    $equipes = Creer-Equipes $joueurs
    $equipeJaune = $equipes[0]
    $equipeRouge = $equipes[1]
    $nbJoueurs = $joueurs.Count

    $i = 0
    foreach ($equipe in $equipes) {
        Write-Output "L'equipe $(if ($i -eq 0) {"jaune"} else {"rouge"}) est composé des joueurs: $($equipe -join ', ')"
        $i++
    }

    $equipePerdante = Aleatoire-Equipes $equipes
    Conseil $equipePerdante, $equipeRouge, $equipeJaune

}

Koh-Lanta $args[0]