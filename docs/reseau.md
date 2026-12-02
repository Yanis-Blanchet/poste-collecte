# Configuration réseau — poste-collecte

## Paramètres IPv4 retenus

| Paramètre 		| Valeur retenue | Remarques 							|
| 		---	| --- 		 | --- 								|
| Interface réseau 	| `eth0`	 | Liaison filaire vers le réseau local technique 		|
| Mode d'adressage	| Statique	 | Adresse fixe pour faciliter l'accès SSH et la supervision 	|
| Adresse IP		| `192.168.10.98`| IP retenue pour le Raspberry Pi 				|
| Masque / Préfixe 	| `255.255.255.0`| Sous-réseau `192.168.10.0/24` 				|
| Passerelle par défaut | `192.168.10.1` | A confirmer avec `ip route` (ex. `192.168.10.1` ou `192.168.10.254`) |
| Serveur(s) DNS 	| `1.1.1.1`	 | A adapter selon le DNS du labo ou `cat /etc/resolv.conf` 	|

## Vérifications réseau à effectuer

* Afficher l'adresse et l'état de l'interface : `ip -br a`
* Vérifier la route par défaut : `ip route`
* Vérifier la résolution de noms : `cat /etc/resolv.conf`
* Tester la connectivité : `ping -c 2 192.168.10.1` puis `ping -c 2 1.1.1.1`
