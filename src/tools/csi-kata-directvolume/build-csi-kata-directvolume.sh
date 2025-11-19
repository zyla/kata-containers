#!/bin/bash

set -euo pipefail
cd "$(dirname $0)"

make
nerdctl build -t localhost/kata-directvolume:dev .
nerdctl save localhost/kata-directvolume:dev -o /tmp/csi-kata-directvolume.tar
sudo k3s ctr -n k8s.io image import /tmp/csi-kata-directvolume.tar
