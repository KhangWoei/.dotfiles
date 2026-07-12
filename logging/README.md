# About
Configuration for logging utilizing the drop-in directory or conf.d pattern.

# Version 8.2606.0-1
## 1.0 Version 8.2606.0-1 needs this package as it is relying on archived macros
```
autoconf-archive
```

### 1.1
Even while downloading the archived macros, `rsyslog` will still get into runtime errors as the libfastjson package tries to access a function from a library that it has not been explicitly told to link to during the compilation phase. To fix: update the PKGBUILD to tell the linker to include the missing library

#### 1.1.0
```
 build() {
   cd "$pkgname-$pkgver"
   autoreconf -fvi
-  ./configure --prefix=/usr
+  ./configure --prefix=/usr LDFLAGS="-lm"
   make
 }
```

#### 1.1.1
Then run this to rebuild
```
yay --rebuild libfastjson
```

There's probably a 101 ways to do this but this in in essence what I had to go through. 
