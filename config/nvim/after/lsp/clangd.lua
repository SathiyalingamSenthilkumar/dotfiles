return {
  -- Limit the threads, clangd uses all of them by default
  cmd = { 'clangd', '-j=4' },
  -- Keep the precompiled headers on disk, /tmp is in RAM
  cmd_env = { TMPDIR = '/var/tmp' },
}
