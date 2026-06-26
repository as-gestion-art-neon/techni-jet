# Techni-Jet — Site vitrine

Site de présentation de Techni-Jet, rénovateur d'équipements haute pression.  
Déployable via Portainer directement depuis ce repo GitHub, port **3883**.

---

## Structure du repo

```
.
├── Dockerfile           ← Build l'image nginx avec le site intégré
├── docker-compose.yml   ← Stack Portainer, port 3883
├── nginx.conf           ← Config nginx (gzip, cache, sécurité)
└── html/
    ├── index.html
    └── images/
        ├── facade1.jpeg
        ├── facade2.jpeg
        └── interieur.jpeg
```

---

## Déploiement via Portainer (GitHub Repository)

1. **Pusher ce repo sur GitHub** (public)

2. Dans Portainer → **Stacks** → **Add stack**

3. Nommer le stack : `techni-jet`

4. Choisir **Repository** comme méthode

5. Renseigner :
   - **Repository URL** : `https://github.com/TON_USER/TON_REPO`
   - **Repository reference** : `refs/heads/main`
   - **Compose path** : `docker-compose.yml`

6. Cocher **Re-pull image** si tu veux que Portainer rebuild à chaque redéploiement

7. Cliquer **Deploy the stack**

Le site sera accessible sur : `http://IP_DU_SERVEUR:3883`

---

## Mise à jour du site

1. Modifier les fichiers dans `html/` ou `index.html`
2. Commit + push sur GitHub
3. Dans Portainer → Stack `techni-jet` → **Update the stack** (ou activer le webhook auto)

---

## Build local (optionnel)

```bash
docker compose up -d --build
```
