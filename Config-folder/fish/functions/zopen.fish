function zopen --description 'Fuzzy-find a document and open it with zaread'
    set -l dir .
    if set -q argv[1]; and test -n "$argv[1]"
        set dir "$argv[1]"
    end

    set -l file (fd --type f -e pdf -e epub -e djvu -e doc -e docx -e ppt -e pptx -e xls -e xlsx -e csv -e rtf -e md . "$dir" 2>/dev/null \
        | fzf --preview 'file {}' --preview-window=down,3,wrap --prompt='doc> ')

    if test -n "$file"
        zaread "$file"
    end
end
