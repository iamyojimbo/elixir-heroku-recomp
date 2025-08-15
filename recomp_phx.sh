#! /bin/bash

# Parse command line arguments
mix_run_args=""
for arg in "$@"; do
  if [ "$arg" = "--no-compile" ]; then
    mix_run_args="--no-compile"
  fi
done

export MIX_ENV="prod"
proj_dir="phx_example"
module_name="phx_example"

rm -rf tmp/
mkdir tmp/

echo "========================================="
echo "BUILDING ORIGINAL PROJECT"
echo "========================================="
pushd "$proj_dir" >/dev/null
rm -rf _build
mix deps.get
mix compile
echo "========================================="
echo "RUNNING ORIGINAL PROJECT"
echo "========================================="
popd >/dev/null

echo "========================================="
echo "CAPTURING ORIGINAL BUILD STATE"
echo "========================================="
./proj/file_snapshot.sh "$proj_dir/_build" >tmp/before_compile_build_dir_files.txt
elixir proj/inspect_manifest.exs "$proj_dir/_build/prod/lib/$module_name/.mix/compile.elixir" >tmp/before_compile_elixir.txt

echo "========================================="
echo "CREATING TEMPORARY COPY"
echo "========================================="
tmpdir_root=$(pwd)/tmp/proj_XXXXXX
tmpdir=$(mktemp -d $tmpdir_root)

echo "Writing code to $tmpdir"
cp -Rp "$proj_dir"/. "$tmpdir"

echo "========================================="
echo "RUNNING PROJECT IN TEMPORARY DIRECTORY"
echo "========================================="
pushd "$tmpdir" >/dev/null
echo "Compiling code in $tmpdir"
mix do ecto.migrate "$mix_run_args", hello
popd >/dev/null

echo "========================================="
echo "COMPARING _build dir state"
echo "========================================="
./proj/file_snapshot.sh "$tmpdir/_build" >tmp/after_compile_build_dir_files.txt
elixir proj/inspect_manifest.exs "$tmpdir/_build/prod/lib/$module_name/.mix/compile.elixir" >tmp/after_compile_elixir.txt
diff -u --color=always tmp/before_compile_build_dir_files.txt tmp/after_compile_build_dir_files.txt
echo "========================================="
echo "COMPARING compile.elixir"
echo "========================================="
diff -u --color=always tmp/before_compile_elixir.txt tmp/after_compile_elixir.txt
