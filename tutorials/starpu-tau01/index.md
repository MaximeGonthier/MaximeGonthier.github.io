---
layout: page
title: StarPU on TAU01
permalink: /tutorials/starpu-tau01/
excerpt: Install StarPU on TAU01 and run a custom blocked stencil with it
does_not_need_title: true
---

<div class="tutorial-page" markdown="1">

<a class="tutorial-back" href="/tutorials/">&larr; Tutorials</a>

<h1 class="page-title">StarPU on TAU01</h1>

The slides of this tutorial are available here: [starpu_tutorial.pdf](/tutorials/starpu-tau01/starpu_tutorial.pdf).

## 1. Connect

## 2. Install the StarPU build dependencies

### Autoconf, Automake and Libtool

```bash
mkdir -p ~/src && cd ~/src
export PATH=$HOME/local/bin:$PATH

for pkg in autoconf/autoconf-2.72 automake/automake-1.17 libtool/libtool-2.4.7; do
  wget https://ftpmirror.gnu.org/${pkg}.tar.gz
  tar xf $(basename $pkg).tar.gz
  (cd $(basename $pkg) && ./configure --prefix=$HOME/local && make -j && make install)
done
```

Then add to your `~/.bashrc`:

```bash
export PATH=$HOME/local/bin:$PATH
export ACLOCAL_PATH=$HOME/local/share/aclocal:$ACLOCAL_PATH
```

### Link hwloc

```bash
export PKG_CONFIG_PATH=$HWLOC_LIB/pkgconfig:$PKG_CONFIG_PATH
```

## 3. Install StarPU

```bash
git clone https://gitlab.inria.fr/starpu/starpu.git
cd starpu
./autogen.sh
mkdir build && cd build
../configure --prefix=$HOME/starpu-install CPPFLAGS="-I/usr/local/cuda/include"
```

The summary printed by `configure` must say `CUDA enabled: yes` and `CPU enabled: yes`.

```bash
make -j 100
make install

export PATH=$HOME/starpu-install/bin:/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=$HOME/starpu-install/lib:$LD_LIBRARY_PATH
export PKG_CONFIG_PATH=$HOME/starpu-install/lib/pkgconfig:$PKG_CONFIG_PATH
```

`starpu_machine_display` lists all the devices StarPU detected.

## 4. Running code

### Bundled examples

The examples are installed in `$HOME/starpu-install/lib/starpu/examples/`:

```bash
cd $HOME/starpu-install/lib/starpu/examples
./hello_world
STARPU_WORKER_STATS=1 ./vector_scal
STARPU_WORKER_STATS=1 ./stencil/implicit_stencil
```

### Choosing a scheduler

The scheduling policy is chosen at launch time with `STARPU_SCHED`. `STARPU_SCHED=help ./hello_world` prints the list of all the available policies.

Examples:

```bash
cd $HOME/starpu-install/lib/starpu/examples
STARPU_SCHED=dmdas ./stencil/implicit_stencil
STARPU_SCHED=darts ./stencil/implicit_stencil
```

- `dmdas`: uses the performance models to put each task on the worker where it would finish first.
- `darts`: prefers tasks whose data is already in PU memory, to reduce data transfers. Useful when the data does not fit in PU memory.

`STARPU_BUS_STATS=1` shows how much data moved between the memories.

### Run your own code

Back to the [slides](/tutorials/starpu-tau01/starpu_tutorial.pdf). 
Then do:

The tutorial's own stencil is in [stencil.tar.xz](/tutorials/starpu-tau01/stencil.tar.xz).

Download it on TAU:
```bash
wget https://maximegonthier.github.io/tutorials/starpu-tau01/stencil.tar.xz
tar xf stencil.tar.xz
```

Build:
```bash
cd ~/stencil
make
```

Compare the sequential version with StarPU. With `-check`, the program first runs a plain sequential loop on one core, then the same computation with StarPU on all the cores. The last line compares the two results and must be `check: max error 0.000e+00 (OK)`:
```bash
STARPU_NCUDA=0 ./stencil -check
```

To see how the speedup changes with the number of cores, set the number of CPU workers with `STARPU_NCPU`.
```bash
for ncpu in 8 16 32; do
  STARPU_NCUDA=0 STARPU_NCPU=$ncpu ./stencil -check | grep -E 'workers|speedup'
done
```

We can see that performance degraded on 32 cores. Why is that? Let's try with a different number of blocks.
`-n` sets the grid size, `-b` the number of blocks per dimension and `-i` the number of iterations.

### Tile size

Each tile is `n/b` × `n/b` cells. To see how its size changes the performance, keep the same grid (`-n`) and number of iterations (`-i`), so every run does the same computation, and change only `-b`:
```bash
N=8192
for tile in 8192 4096 2048 1024 512 256 128 64 32; do
  echo "tile $tile x $tile"
  STARPU_NCUDA=0 ./stencil -n $N -b $((N / tile)) -i 20 | grep starpu
done
```

Large tiles give fewer tasks than there are cores, so some cores have nothing to do. Small tiles give many tiny tasks, and the cost of managing them becomes larger than the computation. The best time is in between and have to be found on your given application.

</div>
