### Flutter Shop UI kit

If you are planning to create an e-commerce app using Flutter then this Shop UI Kit would be the
perfect choice for you to make a gorgeous app for both Android & iOS.

This kit comes with more than 15 screens which contain the most common screens for your eCommerce
app like Onboarding, Authentication, Homepage, product details page, Cart, user profile and more!

### Download complete UI kit [Download](https://www.patreon.com/posts/61709201)

![Preview](/preview/0.png)
![Preview](/preview/1.jpg)
![Preview](/preview/2.jpg)

### Download complete Shop UI kit [Download](https://www.patreon.com/posts/61709201)

```bash   
keytool -exportcert -alias key0 -keystore /Users/neiba/myspace/Sauvegarde/androidAppStoreBundleKey/agbofy/app-vendor.jks | openssl sha1 -binary | openssl base64
```

## Étapes de compilation d'une nouvelle app pour une boutique en ligne

### Il faut d'abord créer une nouvelle branche a partir de la main branch

```bash
git checkout -b new-branch
```

### Ensuite il faut changer le nom de l'application

```yaml
name: new_app_name
``` 

```bash
dart run rename_app:main all="My App Name"
```

ou de façon specifique

```bash
dart run rename_app:main android="Anroid Name" ios="IOS Name" others="Others Name"
```

### Ensuite il faut renommer les packages de l'application android comme iOS grace au plugin change_app_package_name

```bash
dart run change_app_package_name:main com.new.package.name
```

### Changer l'icon de l'application

```bash
flutter pub run flutter_launcher_icons -f app_icon.yaml
```
