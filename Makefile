install-cli:
	brew install opentofu kubernetes-cli clusterctl cilium-cli kubectl-cnpg direnv hubble;
	direnv allow;

flux:
	flux bootstrap git --url=ssh://git@github.com/anthony-tarantini/homelab --branch=main --path=./clusters/fellowship --private-key-file=/Users/tony/.ssh/homelab/keys/gitea