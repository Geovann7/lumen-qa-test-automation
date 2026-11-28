const fs = require('fs');
const path = require('path');
const vm = require('vm');

const arquivo = fs.readFileSync(
    path.join(__dirname, 'diario.js'),
    'utf8'
);

const trecho = arquivo.match(
    /function formataDataBR\(strISO\)\s*\{[\s\S]*?^\}/m
);

if (!trecho) {
    throw new Error(
        'Função formataDataBR não encontrada em diario.js'
    );
}

const contexto = {};

vm.createContext(contexto);

vm.runInContext(
    `${trecho[0]}
    this.formataDataBR = formataDataBR;`,
    contexto
);

test(
    'formata a data 2026-09-26 para português brasileiro',
    () => {

        expect(
            contexto.formataDataBR('2026-09-26')
        ).toBe(
            '26 de setembro de 2026'
        );

    }
);