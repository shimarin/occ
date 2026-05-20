# occ

A tiny C wrapper to invoke Nextcloud/ownCloud's `occ` CLI with the web server user's privileges automatically.

## Why is this needed?

Nextcloud and ownCloud use a PHP-based command-line interface named `occ`. Since the files and database are owned by the web server user (e.g., `www-data`, `nginx`, `apache`), running `occ` directly as `root` can mess up file permissions, leading to issues. 

Usually, you have to run `occ` via `sudo` or `su` like:
```bash
sudo -u apache php /path/to/nextcloud/occ status
```

This tool is a C wrapper compiled with the setuid bit. When executed by `root`, it:
1. Validates that it's run by `root`.
2. Inspects the ownership of the `occ` script (`stat` to get its UID and GID).
3. Automatically drops its group and user privileges to match the script owner (`setgid` and `setuid`).
4. Sets the `SERVER_NAME` environment variable (some Nextcloud apps require this to generate URLs correctly).
5. Executes the PHP interpreter with the script path and forwards all arguments.

Thus, `root` can simply run:
```bash
occ status
```
and it will run safely with the correct user permissions.

## Build Requirements

- C compiler (`gcc` or `clang`)
- GNU Make

## Compilation

To compile with the default values:
```bash
make
```

### Configuration Overrides
You can override the default paths and environment values at compile-time:
```bash
make PHP="/usr/bin/php8.2" SCRIPT="/var/www/nextcloud/occ" SERVER_NAME="nextcloud.example.com"
```

The preprocessor definitions available for overriding are:
- `PHP`: Path to the PHP interpreter (default: `"php"`)
- `SCRIPT`: Path to the Nextcloud/ownCloud `occ` script (default: `"/var/www/localhost/htdocs/occ"`)
- `SERVER_NAME`: Value for the `SERVER_NAME` environment variable (default: `"localhost"`)

## Installation

To install the wrapper to `/usr/local/bin` (default):
```bash
sudo make install
```

To install to a different directory (e.g., `/usr/bin`):
```bash
sudo make install PREFIX=/usr
```

The installation process copies the binary and applies permissions `4755` (setuid root), ensuring that root can invoke it and automatically drop privileges to the `occ` owner.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
