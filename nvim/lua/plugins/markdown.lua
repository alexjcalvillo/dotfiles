require('render-markdown').setup({
    enabled = true,
    anti_conceal = { enabled = true },
    opts = { 
        file_types = {
            'markdown', 'md', 'AgenticChat', 'AgenticInput', 'AgenticCode', 'AgenticFile',
        },
    },
    ft = { 
        "markdown", "AgenticChat", "AgenticInput", "AgenticCode", "AgenticFiles" 
    },
})
