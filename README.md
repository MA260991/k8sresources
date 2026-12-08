# CKA Preparation
##prerequisites:(linux commands)

cat ~/.docker/config.json
cat ~/.gitconfig
alias ka='kubectl -n aimshigh': 
Tells your terminal that whenever you type ka, it should automatically replace it with kubectl -n aimshigh (which targets the aimshigh namespace in Kubernetes).
>> ~/.bashrc: Appends that shortcut to the bottom of your ~/.bashrc configuration file so it stays saved every time you open a new terminal window
less ~/.bashrc
To verify the change: After running echo ... >> ~/.bashrc, line was actually added properly.
echo 'export do="--dry-run=client -o yaml"' >> ~/.bashrc
echo $do

# create multi node cluster 
<img width="820" height="490" alt="image" src="https://github.com/user-attachments/assets/46e7485f-b4c7-4915-a5b1-9bfc2b1fd68d" />


# get nodes 

kubectl get nodes --show-labels
kubectl get pods -A -o wide --sort-by spec.nodeName
kubectl get pods -A -o wide --sort-by=.metadata.name

# remove Existing Role Labels (-)

Use a trailing minus sign (-) to delete an existing role key so roles don't stack (e.g., app,worker):
bash
kubectl label nodes mala-worker mala-worker2 mala-worker3 node-role.kubernetes.io/worker-

# Assign Custom Roles (=)

Use a trailing equals sign (=) to set the role key with an empty string ("") value:
bash
kubectl label node mala-worker node-role.kubernetes.io/app=
kubectl label node mala-worker2 node-role.kubernetes.io/storage=
kubectl label node mala-worker3 node-role.kubernetes.io/ingress=


# Verify Roles & Labels

kubectl get nodes
kubectl get nodes --show-labels

# Manage Node Taints Imperatively
# Add a taint
kubectl taint nodes mala-worker2 security=high:NoSchedule

# Inspect taints across all nodes
kubectl describe nodes | grep -E "Name:|Taints:"

# Remove a taint (trailing -)
kubectl taint nodes mala-worker2 security=high:NoSchedule-

# Scheduling Pods with Node Affinity
kubectl create deployment web-app --image=nginx:alpine --replicas=3 --dry-run=client -o yaml > deploymentpodfterdarin.yaml
kubectl run <pod-name> --image=nginx:alpine o yaml > <pod-name>.yaml

add affinity in spec

affinity:
    nodeAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        nodeSelectorTerms:
        - matchExpressions:
          - key: node-role.kubernetes.io/app
            operator: Exists

# Node Draining & High Availability
  kubectl drain mala-worker --ignore-daemonsets --delete-emptydir-data
  kubectl drain mala-worker --ignore-daemonsets --delete-emptydir-data --force
  
High availability: If mala-worker goes down, the Deployment's ReplicaSet immediately schedules a replacement Pod onto mala-worker2 or mala-worker3.

crictl ps — Proof That Only DaemonSets Remain(Container Runtime Interface Control)

• kindnet-cni and kube-proxy are the only two containers still running on mala-worker.
  Draining a node cleanly evicts all regular application workloads (ha-web, app-pod) while leaving critical cluster networking DaemonSets intact so the node stays connected to the cluster.

