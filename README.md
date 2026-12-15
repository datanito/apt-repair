                                     .-.________                 ________.-.
                                ----/ \_)_______)    Datanito   (_______(_/ \----
                                  (    ()___)  Website:datanito.com  (___()   )
                                       ()__)   Autor: Milad Sarraf    (__()"
                               ----\___()_)Autor Website:miladsarraf.ir(_()___/----



# Apt-repair

Repair and fix apt problems so fast and simple!

## Description

This is simple script for fix apt problems!
Improve this script by commits!

## Usage

sudo ./apt-repair.sh
Root access required!

The script rewrites `/etc/apt/sources.list` to the Kali rolling repository.
Before overwriting, the existing file is backed up to
`sources.list.bak.<timestamp>` next to it. The Kali archive key is installed
as a dearmored keyring and referenced with `signed-by=` (the deprecated
`apt-key` command is no longer used).

Prerequisites: `curl`, `gpg` and `apt-get`.

On non-Kali systems the script refuses to run unless forced:

```sh
sudo ./apt-repair.sh --force
```

## Contributing

1. Fork it!
2. Create your feature branch: `git checkout -b my-new-feature`
3. Commit your changes: `git commit -am 'Add some feature'`
4. Push to the branch: `git push origin my-new-feature`
5. Submit a pull request :D

# License
See <a href="https://github.com/miladsarraf/apt-repair/blob/master/LICENSE">LICENSE</a> file.
