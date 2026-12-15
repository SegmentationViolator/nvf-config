-- original code: https://ww2.coastal.edu/mmurphy2/materials/alpine/neovim/#saving-as-root
-- modified to support run0

local function save_as_root(opts)
    local tool

    if vim.fn.executable('run0') == 1 then
        tool = 'run0'
    elseif vim.fn.executable('doas') == 1 then
        tool = 'doas'
    elseif vim.fn.executable('sudo') == 1 then
        tool = 'sudo'
    else
        vim.notify(
            'Neither run0, doas nor sudo is available',
            vim.log.levels.ERROR
        )
        return
    end

    local filename = opts.args ~= ''
        and vim.fn.fnamemodify(opts.args, ':p')
        or vim.api.nvim_buf_get_name(0)

    if filename == '' then
        vim.notify('No filename specified', vim.log.levels.ERROR)
        return
    end

    local temp_file = vim.fn.tempname()
    vim.cmd.write(vim.fn.fnameescape(temp_file))

    local output = ''
    local success = false

    if tool == 'run0' then
        local result = vim.system({
            'run0',
            '--pipe',
            'dd',
            'if=' .. temp_file,
            'of=' .. filename,
        }, { text = true }):wait()

        success = result.code == 0
        output = result.stderr or ''
    else
        local function handle_stdout(channel_id, data)
            for _, line in ipairs(data) do
                if line:lower():find('password') then
                    local password = vim.fn.inputsecret(
                        '(' .. tool .. ') password: '
                    )

                    vim.fn.chansend(channel_id, { password, '' })
                else
                    output = output .. line .. '\n'
                end
            end
        end

        local channel_id = vim.fn.jobstart({
            tool,
            'dd',
            'if=' .. temp_file,
            'of=' .. filename,
        }, {
            on_stdout = handle_stdout,
            pty = true,
        })

        if channel_id > 0 then
            success = vim.fn.jobwait({ channel_id })[1] == 0
        else
            output = 'Failed to start ' .. tool
        end
    end

    vim.fn.delete(temp_file)

    if success then
        if opts.args == '' then
            vim.cmd('edit!')
        end

        vim.cmd('redraw')
        vim.notify('Written (as root): ' .. filename)
    else
        vim.notify(output, vim.log.levels.ERROR)
    end
end

vim.api.nvim_create_user_command('W', save_as_root, {
    desc = 'Save file as root',
    nargs = '?',
    complete = 'file',
})
