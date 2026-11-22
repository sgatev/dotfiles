-- Rex does not watch its config file, so reload it on every save. The pattern
-- matches both ~/.config/rex/init.lua and the dotfiles copy it links to.
vim.api.nvim_create_autocmd('BufWritePost', {
  pattern = '*/rex/init.lua',
  callback = function()
    if vim.fn.executable('rex') == 0 then return end
    vim.system({ 'rex', 'config', 'reload' }, { text = true },
      vim.schedule_wrap(function(result)
        if result.code == 0 then
          vim.notify('Reloaded the Rex config')
        else
          -- The server keeps the last config that loaded, so say why this one did not.
          vim.notify('Rex config reload failed:\n' ..
            result.stdout .. result.stderr, vim.log.levels.ERROR)
        end
      end))
  end,
})
