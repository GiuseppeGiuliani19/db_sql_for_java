# Database di Bank_sys

Database MySQL del progetto [JavaProject](https://github.com/GiuseppeGiuliani19/JavaProject).

| File | Contenuto |
|---|---|
| `database_bank_sys.sql` | Schema vuoto, per partire da zero |
| `db_java_project.sql` | Copia con dati di esempio inventati (**cancella e ricrea** le tabelle) |
| `aggiorna_telefono.sql` | Corregge la colonna telefono su un database esistente |

Con i dati di esempio:

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS hsbank"
mysql -u root -p hsbank < db_java_project.sql
mysql -u root -p < aggiorna_telefono.sql
```
