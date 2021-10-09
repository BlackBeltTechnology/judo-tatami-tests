//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/package.dart.hbs
// Application: TestTemplateRefactor::Actor

library actor.repository;

// no extra packages provided

import 'dart:async';
import 'package:injectable/injectable.dart';

import 'package:test_template_refactor/actor/injector/injector.dart';
import 'package:test_template_refactor/actor/rest/package.dart';
import 'package:test_template_refactor/actor/store/package.dart';
import 'package:test_template_refactor/actor/ui/utilities/package.dart';
import 'package:test_template_refactor/actor/utilities/package.dart';

part 'mapper.dart';
part 'repository_filters.dart';
part 'actor/repository.dart';
part 'actor/dentists__repository.dart';
part 'actor/farmers__repository.dart';
part 'actor/hair_dressers__repository.dart';
part 'actor/owners__repository.dart';
part 'dentist/shops__repository.dart';
part 'dentist/shops_strange_name_relation__repository.dart';
part 'farmer/shops__repository.dart';
part 'hair_dresser/shops__repository.dart';
part 'owner_info/shops__repository.dart';
part 'dentist/repository.dart';
part 'farmer/repository.dart';
part 'hair_dresser/repository.dart';
part 'owner_info/repository.dart';
part 'strange_package_name_shops/gift_shop/repository.dart';
part 'strange_package_name_shops/markets_other_strange_name_for_apackage/organic_market/repository.dart';
part 'strange_package_name_shops/services/hair_salon/repository.dart';
part 'strange_package_name_shops/services/medical_services/dental_clinic/repository.dart';
part 'strange_package_name_shops/services/medical_services/organic_market/repository.dart';
