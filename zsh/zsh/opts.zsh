setopt EXTENDED_HISTORY      
setopt SHARE_HISTORY         
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS      
setopt HIST_IGNORE_ALL_DUPS  
setopt HIST_FIND_NO_DUPS     
setopt HIST_IGNORE_SPACE     
setopt HIST_SAVE_NO_DUPS     
setopt HIST_VERIFY           

setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

bindkey '^l' autosuggest-accept
zvm_after_init() {
  bindkey -M viins '^K' up-line-or-beginning-search
  bindkey -M vicmd '^K' up-line-or-beginning-search
}

