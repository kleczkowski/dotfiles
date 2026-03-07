local dap = require("dap")

local function adapter(name, opts)
    dap.adapters[name] = opts
end

adapter("codelldb", {
    type = "server",
    port = "${port}",
    executable = {
        command = "codelldb",
        args = { "--port", "${port}" },
    }
})
