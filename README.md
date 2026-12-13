# chocolatey-packages

Source for the Chocolatey packages I maintain on the [Chocolatey Community Repository](https://community.chocolatey.org/).

Each package has its own folder at the root of this repo:

| Folder | Package | Upstream |
|---|---|---|
| [hostctl](hostctl) | [hostctl](https://community.chocolatey.org/packages/hostctl) | [guumaster/hostctl](https://github.com/guumaster/hostctl) |
| [warpdl](warpdl) | [warpdl](https://community.chocolatey.org/packages/warpdl) | [warpdl/warpdl](https://github.com/warpdl/warpdl) |

Inside a package folder there is one subfolder per version (`<version>/<id>.nuspec` + `tools/`), plus a `versions.txt` and a build script. Built `.nupkg` files are not committed.
