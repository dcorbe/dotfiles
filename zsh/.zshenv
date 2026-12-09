[[ -r $HOME/.cargo/env ]] && . "$HOME/.cargo/env"

# Model caches live on the dank/models ZFS dataset (root disk is small)
if [[ -d /dank/models ]]; then
  export HF_HOME=/dank/models/huggingface
  export LLAMA_CACHE=/dank/models/llama.cpp
fi
