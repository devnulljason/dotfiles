function update-go
    set -l current_version (go version | awk '{ print $3 }')
    set -l latest_version (curl -s https://go.dev/VERSION?m=text | head -1)

    if test "$current_version" = "$latest_version"
        echo "Go is up to date: $current_version"
        return 0
    end

    set -l current_dir (pwd)
    set -l tmpdir (mktemp --tmpdir -d update-go.XXXXXX)
    cd $tmpdir

    set -l arch amd64
    set -l os linux
    set -l go_archive "$latest_version.$os-$arch.tar.gz"

    echo "Downloading $latest_version."
    curl -s -O "https://dl.google.com/go/$go_archive"

    echo "Removing existing Go installation."
    sudo rm -rf /usr/local/go

    echo "Unpacking new Go version."
    sudo tar -C /usr/local -xzf "$go_archive"
    fish_add_path -U --append /usr/local/go

    echo "Cleaning up."
    cd $current_dir
    rm -rf $tmpdir
end
