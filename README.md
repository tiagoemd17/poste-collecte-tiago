# Poste de collecte
Le poste de collecte relève périodiquement l'état du système et du réseau et en produit un rapport exploitable.

### Dépôt global
Le dépôt global est composé de :

 - Un dossier "Scripts" répertoriant le script "etat_systeme.sh" permettant de faire fonctionner le système.
 - Un dossier "Docs" répertoriant toute la documentation nécessaire au bon fonctionnement du système.

### Exemple d'utilisation du système
Pour utiliser le poste de collecte, exécutez la commande "./etat_systeme.sh `<Dossier de destination>`" en précisant bien dans quel dossier le rapport devra être écrit. La commande sert à exécuter le script faisant fonctionner le système.
La durée de la procédure de récupération des données peut varier selon les machines, mais prend généralement quelques secondes.
Lorsque la procédure est terminée, un message s'affichera avec le nom du rapport ainsi que le nom de son dossier de destination.
