# ft_server

A single Debian Buster Docker container running a full web stack:

- **Nginx** with SSL (self-signed cert, HTTP → HTTPS redirect)
- **MariaDB**
- **PHP 7.3-FPM**
- **WordPress** (latest)
- **phpMyAdmin** 4.9.5

```mermaid
flowchart LR
    B[Browser] -- ":80 HTTP" --> N
    B -- ":443 HTTPS" --> N
    N -. "301 redirect" .-> B
    subgraph C[ft_server container]
        N[Nginx] -- "*.php" --> P[PHP-FPM]
        P --> WP[WordPress]
        P --> PMA[phpMyAdmin]
        WP --> DB[(MariaDB)]
        PMA --> DB
    end
```

## Usage

```sh
docker build -t ft_server .
docker run -it -p 80:80 -p 443:443 ft_server        # autoindex on (default)
docker run -it -p 80:80 -p 443:443 ft_server off    # autoindex off
```

Then open:

| URL | Service |
| --- | --- |
| https://localhost/wordpress | WordPress |
| https://localhost/phpmyadmin | phpMyAdmin |
| https://localhost/autoindex | Autoindex test page |

Your browser will warn about the self-signed certificate; accept it to continue.

## Database credentials

| User | Password | Access |
| --- | --- | --- |
| `root` | `toor` | all |
| `wordpress_user` | `password` | `wordpress` DB |
| `pma` | `pmapass` | `phpmyadmin` DB |

These are for local testing only.

## Layout

```
dockerfile            # image definition
srcs/start.sh         # entrypoint: sets up DB, WordPress, phpMyAdmin, SSL, autoindex
srcs/default          # Nginx site config
srcs/wp-config.php    # WordPress config
srcs/config.inc.php   # phpMyAdmin config
```
