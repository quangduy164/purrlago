import 'dart:js_interop';

@JS('purrlagoSetLanguage')
external JSFunction? get _setLanguage;

void syncWebLanguage(String language) =>
    _setLanguage?.callAsFunction(null, language.toJS);
