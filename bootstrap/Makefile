cluster:
	tofu init; tofu apply --auto-approve;
	cp .talos/config ~/.talos/config
	cp .kube/config ~/.kube/config

clean:
	tofu destroy --auto-approve;
	rm -rf .talos
	rm -rf .kube