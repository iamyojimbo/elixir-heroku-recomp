#!/usr/bin/env elixir

# Get manifest path from command line arguments
manifest_path = case System.argv() do
  [path | _] -> path
  [] -> 
    IO.puts("Usage: elixir inspect_manifest.exs <path_to_compile.elixir>")
    System.halt(1)
end

IO.puts("Reading manifest: #{manifest_path}\n")

binary = File.read!(manifest_path)
term = :erlang.binary_to_term(binary)

{version, modules, sources, exports, parents, cache_key, deps_config} = term

IO.puts("=" <> String.duplicate("=", 79))
IO.puts("VERSION")
IO.puts("=" <> String.duplicate("=", 79))
IO.inspect(version, limit: :infinity, pretty: true)

IO.puts("\n" <> "=" <> String.duplicate("=", 79))
IO.puts("MODULES")
IO.puts("=" <> String.duplicate("=", 79))
IO.inspect(modules, limit: :infinity, pretty: true)

IO.puts("\n" <> "=" <> String.duplicate("=", 79))
IO.puts("SOURCES")
IO.puts("=" <> String.duplicate("=", 79))
IO.inspect(sources, limit: :infinity, pretty: true)

IO.puts("\n" <> "=" <> String.duplicate("=", 79))
IO.puts("EXPORTS")
IO.puts("=" <> String.duplicate("=", 79))
IO.inspect(exports, limit: :infinity, pretty: true)

IO.puts("\n" <> "=" <> String.duplicate("=", 79))
IO.puts("PARENTS")
IO.puts("=" <> String.duplicate("=", 79))
IO.inspect(parents, limit: :infinity, pretty: true)

IO.puts("\n" <> "=" <> String.duplicate("=", 79))
IO.puts("CACHE_KEY")
IO.puts("=" <> String.duplicate("=", 79))
IO.inspect(cache_key, limit: :infinity, pretty: true)

# Destructure and explain cache_key parts
{elixirc_options, elixirc_paths, working_directory, no_optional_deps} = cache_key
IO.puts("\nCache key components:")
IO.puts("  1. elixirc_options: #{inspect(elixirc_options)}")
IO.puts("  2. elixirc_paths (source directories): #{inspect(elixirc_paths)}")
IO.puts("  3. working_directory (absolute path): #{inspect(working_directory)}")
IO.puts("  4. no_optional_deps flag: #{inspect(no_optional_deps)}")

IO.puts("\n" <> "=" <> String.duplicate("=", 79))
IO.puts("DEPS_CONFIG")
IO.puts("=" <> String.duplicate("=", 79))
IO.inspect(deps_config, limit: :infinity, pretty: true)

