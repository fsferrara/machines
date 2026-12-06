In this folder, you should copy the SSH keys that you want to use for authentication.

For example, the private key `id_ed25519`/`id_ed25519.pub` is the default key used for SSH authentication.

Then, you can have different keys for each profile, like:

```
id_ed25519
id_ed25519.pub
id_personal
id_personal.pub
id_work
id_work.pub
```

An additional key, named `id_signing`/`id_signing.pub`, can be used for signing purposes.
