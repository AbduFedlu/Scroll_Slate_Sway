function zopen --description 'Fuzzy-find a document and open it with zaread'
    set -l file (fd --type f -e pdf -e epub -e djvu -e doc -e docx -e ppt -e pptx -e xls -e xlsx -e csv -e rtf -e md . $argv[1] 2>/dev/null \
        | fzf --preview 'file {}' --preview-window=down,3,wrap --prompt='doc> ')

    if test -n "$file"
        zaread "$file"
    end
end
