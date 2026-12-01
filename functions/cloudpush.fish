function cloudpush
    gcloud compute ssh main --command 'docker system prune -f -a'
    echo "Pruned Docker system, updating container image..."
    gcloud compute instances update-container main --container-image=docker.io/kytpbs/herif_bot-auto:latest
end
