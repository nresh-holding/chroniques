# mobile

## creation du projet

```bash
$ flutter create --org com.ndadevelopper --platforms=android,ios mobile
Creating project mobile...
Resolving dependencies in `mobile`... (1.8s)
Downloading packages... 
Got dependencies in `mobile`.
Wrote 75 files.

All done!
You can find general documentation for Flutter at: https://docs.flutter.dev/
Detailed API documentation is available at: https://api.flutter.dev/
If you prefer video documentation, consider: https://www.youtube.com/c/flutterdev

In order to run your application, type:

  $ cd mobile
  $ flutter run

Your application code is in mobile/lib/main.dart.
```

# structure du projet

# installation de dependences

```bash
# install de sqlite + drift pour une base de donne relationnel local
$ flutter pub add drift drift_flutter

Resolving dependencies... 
Downloading packages... (4.7s)
+ args 2.7.0
+ cli_util 0.6.2
+ code_assets 1.2.1 (2.2.0 available)
+ convert 3.1.2
+ crypto 3.0.8
  cupertino_icons 1.0.9 (2.0.0 available)
+ drift 2.36.0
+ drift_flutter 0.3.1
+ ffi 2.2.0
+ file 7.0.1
+ glob 2.2.0
+ hooks 2.0.2 (2.2.0 available)
+ jni 1.3.0
+ jni_flutter 1.1.1
+ jni_util 1.0.1
+ logging 1.3.0
  material_color_utilities 0.13.0 (0.13.1 available)
  meta 1.18.3 (1.19.0 available)
+ native_toolchain_c 0.19.2 (0.19.7 available)
+ objective_c 9.5.0 (9.6.4 available)
+ package_config 3.0.0
+ path_provider 2.1.7
+ path_provider_android 2.3.2
+ path_provider_foundation 2.6.1
+ path_provider_linux 2.2.3
+ path_provider_platform_interface 2.1.3
+ path_provider_windows 2.3.1
+ platform 3.2.0
+ plugin_platform_interface 2.1.8
+ pub_semver 2.2.1
+ record_use 0.6.0 (1.1.1 available)
+ sqlcipher_flutter_libs 0.7.0+eol
+ sqlite3 3.5.2 (3.9.4 available)
+ sqlite3_flutter_libs 0.6.0+eol
  test_api 0.7.12 (0.7.16 available)
+ typed_data 1.4.0
  vector_math 2.4.0 (2.4.4 available)
+ web 1.1.2
+ xdg_directories 1.1.0
+ yaml 3.1.4
Changed 35 dependencies!
11 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.


$ flutter pub add --dev drift_dev build_runner

Resolving dependencies... 
Downloading packages... (1.9s)
+ _fe_analyzer_shared 112.0.0
+ analyzer 14.8.0
+ build 5.0.0
+ build_config 1.4.0
+ build_daemon 4.1.7
+ build_runner 2.17.2
+ built_collection 6.0.0
+ built_value 8.13.1
+ charcode 1.4.0
+ checked_yaml 2.0.4
  code_assets 1.2.1 (2.2.0 available)
  cupertino_icons 1.0.9 (2.0.0 available)
+ dart_style 3.1.14
+ drift_dev 2.36.0
+ fixnum 1.1.1
+ graphs 2.3.2
  hooks 2.0.2 (2.2.0 available)
+ http_multi_server 3.2.3
+ http_parser 4.1.3
+ io 1.1.0
+ json_annotation 4.12.0
  material_color_utilities 0.13.0 (0.13.1 available)
  meta 1.18.3 (1.19.0 available)
+ mime 2.1.0
  native_toolchain_c 0.19.2 (0.19.7 available)
  objective_c 9.5.0 (9.6.4 available)
+ pool 1.5.3
+ pubspec_parse 1.7.0
+ recase 4.1.0
  record_use 0.6.0 (1.1.1 available)
+ shelf 1.4.3
+ shelf_web_socket 3.0.0
+ source_gen 4.3.1
  sqlite3 3.5.2 (3.9.4 available)
+ sqlparser 0.46.0
+ stream_transform 2.1.2
  test_api 0.7.12 (0.7.16 available)
  vector_math 2.4.0 (2.4.4 available)
+ watcher 1.2.1
+ web_socket 1.0.1
+ web_socket_channel 3.0.3
+ yaml_edit 2.2.4
Changed 31 dependencies!
11 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.


# generer le code drift
$ dart run build_runner build --delete-conflicting-outputs

6s drift_dev on 24 inputs: 18 skipped, 1 output, 4 same, 1 no-op; spent 5s analyzing                
0s source_gen:combining_builder on 12 inputs: 11 skipped, 1 output                                  
                                                                                                    
build_runner                                                                                        
W These options have been removed and were ignored: --delete-conflicting-outputs                    
                                                                                                    
Built with build_runner/aot in 6s with warnings; wrote 6 outputs. 


# identifiant unique
$ flutter pub add uuid       
  
Resolving dependencies... 
Downloading packages... 
  code_assets 1.2.1 (2.2.0 available)
  cupertino_icons 1.0.9 (2.0.0 available)
  hooks 2.0.2 (2.2.0 available)
  material_color_utilities 0.13.0 (0.13.1 available)
  meta 1.18.3 (1.19.0 available)
  native_toolchain_c 0.19.2 (0.19.7 available)
  objective_c 9.5.0 (9.6.4 available)
  record_use 0.6.0 (1.1.1 available)
  sqlite3 3.5.2 (3.9.4 available)
  test_api 0.7.12 (0.7.16 available)
+ uuid 4.7.0
  vector_math 2.4.0 (2.4.4 available)
Changed 1 dependency!
11 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.

```
