# /bin/bash -x

# entrar no diretório de transcrição
cd '/home/fabriciocybershell/sessão_classificação/transcrição/'

# importar local
source venv.sh

# setar parâmetros de transcrição e local do audio.
whisper --model large "${1}" --output_format txt 1>&- 2>&-

arquivo="${1%.*}"
# obter texto de saída e salvar na variável de saída.
echo "$(< "${arquivo##*\/}.txt")"
rm "${arquivo##*\/}.txt"
