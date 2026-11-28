///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'i18n.g.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';

// Path: <root>
class TranslationsIt extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsIt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.it,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <it>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsIt _root = this; // ignore: unused_field

	@override 
	TranslationsIt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsIt(meta: meta ?? this.$meta);

	// Translations
	@override String appName({required Flavor flavor}) {
		switch (flavor) {
			case Flavor.free:
				return 'PicGuard';
			case Flavor.pro:
				return 'PicGuard Pro';
		}
	}
	@override late final _Translations$homePage$it homePage = _Translations$homePage$it._(_root);
	@override late final _Translations$aboutPage$it aboutPage = _Translations$aboutPage$it._(_root);
	@override late final _Translations$donatePage$it donatePage = _Translations$donatePage$it._(_root);
	@override late final _Translations$colors$it colors = _Translations$colors$it._(_root);
	@override late final _Translations$menus$it menus = _Translations$menus$it._(_root);
	@override late final _Translations$buttons$it buttons = _Translations$buttons$it._(_root);
	@override late final _Translations$dialogs$it dialogs = _Translations$dialogs$it._(_root);
	@override Map<String, String> get locales => {
		'en': 'English',
		'it': 'Italian',
		'zh': '中文',
	};
}

// Path: homePage
class _Translations$homePage$it extends Translations$homePage$en {
	_Translations$homePage$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get appPreview => 'ATTENZIONE: Versione di sviluppo, basata automaticamente su ogni commit';
	@override String get imageDescription => 'Si prega di caricare le immagini.';
	@override String get description => 'Questa app non caricherà alcuna immagine sul server, tutte le operazioni vengono completate localmente';
	@override String get textLabel => 'Testo';
	@override String get textLabelDescription => 'Il testo verrà aggiunto all\'immagine come filigrana';
	@override String get textValidator => 'Inserisci il testo.';
	@override String get textInput => 'Questo certificato è utilizzato solo per la gestione di xx attività e non è valido per altri scopi.';
	@override String get colorLabel => 'Colore';
	@override String get colorValidator => 'Seleziona un colore.';
	@override String get opacityLabel => 'Opacità';
	@override String get fontLabel => 'Font';
	@override String get fontLabelDescription => 'Alcune lingue non supportano i font personalizzati';
	@override String get fontValidator => 'Seleziona un font.';
	@override String get fontSizeLabel => 'Dimensione del font';
	@override String get textGapLabel => 'Spaziatura del testo';
	@override String get textGapDescription => 'La spaziatura tra il testo in ogni riga di testo';
	@override String get rowGapLabel => 'Interlinea';
	@override String get rowGapDescription => 'La spaziatura tra ogni riga di testo';
	@override String get dragging => 'Trascinamento';
	@override String get cancelDrag => 'Trascinamento annullato';
	@override String limitValidator({required Object maxImages, required Object lastImages}) => 'Supporta fino a ${maxImages} immagini, puoi anche caricare ${lastImages} immagini.';
	@override String get formatValidator => 'Supportare solo i formati PNG e JPEG';
	@override String get tips => 'Le operazioni di anteprima e salvataggio richiedono due clic per generare filigrane nell\'immagine senza caratteri distorti';
	@override String get preview => 'Anteprima';
	@override String get save => 'Salva';
	@override String get savedSuccess => 'Salvataggio riuscito';
	@override String get savedFailure => 'Impossibile salvare l\'immagine(i)';
	@override String saveInfo({required Object succeedNum, required Object failedNum}) => 'Sono state salvate ${succeedNum} l\'immagine(i) e non è stato possibile salvare ${failedNum} l\'immagine(i).';
	@override String get appNoUpdates => 'L\'app è aggiornata.';
	@override String get backgroundCheckingStopped => 'Il controllo dei precedenti è stato interrotto';
	@override String backgroundCheckingAvailable({required Object latestVersion}) => 'Controllo dei precedenti: aggiornamento ${latestVersion} disponibile!';
	@override String backgroundCheckingStarted({required Object seconds}) => 'Controllo dei precedenti avviato (ogni ${seconds}s)';
}

// Path: aboutPage
class _Translations$aboutPage$it extends Translations$aboutPage$en {
	_Translations$aboutPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String version({required Object version, required Object buildNumber}) => 'Versione ${version}(${buildNumber})';
	@override String copyright({required Object year, required Object appName}) => 'Copyright © ${year} ${appName}. Tutti i diritti riservati.';
	@override String get slogan => 'Le tue foto, la tua firma.';
	@override String get readme => 'Introduzione del progetto';
	@override String get appLicense => 'Licenza di applicazione';
	@override String get changelog => 'Changelog';
	@override String get thirdPartyLicense => 'Licenze di terze parti';
}

// Path: donatePage
class _Translations$donatePage$it extends Translations$donatePage$en {
	_Translations$donatePage$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Supporta lo sviluppatore';
	@override String description({required Object appName}) => 'Se ti piace usare ${appName}, considera una donazione. Ogni contributo aiuta a migliorare l\'app.';
	@override Map<String, String> get tiers => {
		'0': 'Un piccolo gesto',
		'5': 'Offrimi un caffè',
		'10': 'Ottimo supporto',
		'20': 'Supporto straordinario',
	};
	@override String get restore => 'Ripristina acquisti';
	@override String get purchasing => 'Elaborazione...';
	@override String get purchaseSuccess => 'Grazie per il tuo generoso supporto!';
	@override String get purchaseCanceled => 'Acquisto annullato.';
	@override String get purchaseError => 'Acquisto non riuscito. Riprova più tardi.';
	@override String get notAvailable => 'Gli acquisti in-app non sono disponibili su questo dispositivo.';
	@override String get noProducts => 'Nessuna opzione di donazione disponibile al momento.';
}

// Path: colors
class _Translations$colors$it extends Translations$colors$en {
	_Translations$colors$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get white => 'Bianco';
	@override String get grey => 'Grigio';
	@override String get black => 'Nero';
	@override String get red => 'Rosso';
	@override String get orange => 'Arancione';
	@override String get blue => 'Blu';
}

// Path: menus
class _Translations$menus$it extends Translations$menus$en {
	_Translations$menus$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String about({required Object appName}) => 'Di ${appName}';
	@override String hide({required Object appName}) => 'Nascondere ${appName}';
	@override String get hideOthers => 'Nascondere gli altri';
	@override String get showAll => 'Mostra tutto';
	@override String exit({required Object appName}) => 'Esentato ${appName}';
	@override String get help => 'Aiuto';
	@override String get support => 'Supporto';
	@override String get userAgreement => 'Accordo utente';
	@override String get privacy => 'Politica sulla riservatezza';
	@override String get debug => 'Debug';
}

// Path: buttons
class _Translations$buttons$it extends Translations$buttons$en {
	_Translations$buttons$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get agree => 'Accetto';
	@override String get cancel => 'Cancella';
	@override String get rejection => 'Rifiuto';
	@override String get ignore => 'Ignora';
	@override String get turnOn => 'Accendi';
}

// Path: dialogs
class _Translations$dialogs$it extends Translations$dialogs$en {
	_Translations$dialogs$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get selectColor => 'Seleziona un colore';
	@override String get selectFont => 'Seleziona un carattere';
	@override late final _Translations$dialogs$exitConfirm$it exitConfirm = _Translations$dialogs$exitConfirm$it._(_root);
	@override late final _Translations$dialogs$permissions$it permissions = _Translations$dialogs$permissions$it._(_root);
	@override late final _Translations$dialogs$licenseDialog$it licenseDialog = _Translations$dialogs$licenseDialog$it._(_root);
	@override late final _Translations$dialogs$settingsDialog$it settingsDialog = _Translations$dialogs$settingsDialog$it._(_root);
}

// Path: dialogs.exitConfirm
class _Translations$dialogs$exitConfirm$it extends Translations$dialogs$exitConfirm$en {
	_Translations$dialogs$exitConfirm$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get exit => 'Uscita';
	@override String get cancel => 'Annulla';
	@override String get title => 'Chiudi conferma';
	@override String get description => 'Sei sicuro di voler chiudere questa finestra?';
}

// Path: dialogs.permissions
class _Translations$dialogs$permissions$it extends Translations$dialogs$permissions$en {
	_Translations$dialogs$permissions$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$dialogs$permissions$photos$it photos = _Translations$dialogs$permissions$photos$it._(_root);
	@override late final _Translations$dialogs$permissions$storage$it storage = _Translations$dialogs$permissions$storage$it._(_root);
}

// Path: dialogs.licenseDialog
class _Translations$dialogs$licenseDialog$it extends Translations$dialogs$licenseDialog$en {
	_Translations$dialogs$licenseDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get licenseDialogTitle => 'Termini e Condizioni';
	@override String licenseDialogContentContent({required Object appName}) => 'La protezione della privacy e delle informazioni personali degli utenti è un principio fondamentale di ${appName}.';
	@override String get licenseDialogContentTip => 'Di seguito è riportato l\'elenco delle autorizzazioni richieste da questa APP:';
	@override String get licenseDialogContentPrefix => 'Prima di utilizzare i servizi di questa APP, ti preghiamo di leggere attentamente e accettare il ';
	@override String get licenseDialogContentUserAgreement => 'Contratto d\'uso';
	@override String get licenseDialogContentAnd => ' e ';
	@override String get licenseDialogContentPrivacyPolicy => 'L\'accordo sulla privacy';
	@override String get licenseDialogContentSuffix => ', inizia a utilizzare i nostri servizi dopo aver accettato tutti i termini.';
	@override List<dynamic> get iosPermissions => [
		({required Object appName}) => 'Per aggiungere una filigrana alle tue immagini, ${appName} deve accedere alle tue foto. (NSPhotoLibraryUsageDescription)',
	];
	@override List<dynamic> get androidPermissions => [
		({required Object appName}) => 'Per poter utilizzare il servizio Sentry, ${appName} deve avere accesso a Internet. (android.permission.INTERNET)',
		({required Object appName}) => 'Per poter salvare le immagini, ${appName} deve accedere al tuo spazio di archiviazione. (android.permission.WRITE_EXTERNAL_STORAGE)',
	];
}

// Path: dialogs.settingsDialog
class _Translations$dialogs$settingsDialog$it extends Translations$dialogs$settingsDialog$en {
	_Translations$dialogs$settingsDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Impostazioni';
	@override String get languages => 'Lingue';
	@override late final _Translations$dialogs$settingsDialog$themes$it themes = _Translations$dialogs$settingsDialog$themes$it._(_root);
	@override String get themesDescription => 'Dopo averlo attivato, la modalità scura verrà attivata o disattivata in base al sistema';
}

// Path: dialogs.permissions.photos
class _Translations$dialogs$permissions$photos$it extends Translations$dialogs$permissions$photos$en {
	_Translations$dialogs$permissions$photos$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consenti l\'accesso al tuo album';
	@override String description({required Object appName}) => 'Vai alle Impostazioni del tuo telefono per concedere a ${appName} l\'autorizzazione a visitare il tuo album.';
}

// Path: dialogs.permissions.storage
class _Translations$dialogs$permissions$storage$it extends Translations$dialogs$permissions$storage$en {
	_Translations$dialogs$permissions$storage$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consenti l\'accesso al tuo archivio';
	@override String description({required Object appName}) => 'Accedi alle Impostazioni del tuo telefono per concedere a ${appName} l\'autorizzazione ad accedere al tuo archivio.';
}

// Path: dialogs.settingsDialog.themes
class _Translations$dialogs$settingsDialog$themes$it extends Translations$dialogs$settingsDialog$themes$en {
	_Translations$dialogs$settingsDialog$themes$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get manual => 'Modalità manuale';
	@override String get system => 'Modalità automatica';
	@override String get dark => 'Modalità scura';
	@override String get light => 'Modalità chiara';
}

/// The flat map containing all translations for locale <it>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsIt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => ({required Flavor flavor}) { switch (flavor) { case Flavor.free: return 'PicGuard'; case Flavor.pro: return 'PicGuard Pro'; } }, 
			'homePage.appPreview' => 'ATTENZIONE: Versione di sviluppo, basata automaticamente su ogni commit',
			'homePage.imageDescription' => 'Si prega di caricare le immagini.',
			'homePage.description' => 'Questa app non caricherà alcuna immagine sul server, tutte le operazioni vengono completate localmente',
			'homePage.textLabel' => 'Testo',
			'homePage.textLabelDescription' => 'Il testo verrà aggiunto all\'immagine come filigrana',
			'homePage.textValidator' => 'Inserisci il testo.',
			'homePage.textInput' => 'Questo certificato è utilizzato solo per la gestione di xx attività e non è valido per altri scopi.',
			'homePage.colorLabel' => 'Colore',
			'homePage.colorValidator' => 'Seleziona un colore.',
			'homePage.opacityLabel' => 'Opacità',
			'homePage.fontLabel' => 'Font',
			'homePage.fontLabelDescription' => 'Alcune lingue non supportano i font personalizzati',
			'homePage.fontValidator' => 'Seleziona un font.',
			'homePage.fontSizeLabel' => 'Dimensione del font',
			'homePage.textGapLabel' => 'Spaziatura del testo',
			'homePage.textGapDescription' => 'La spaziatura tra il testo in ogni riga di testo',
			'homePage.rowGapLabel' => 'Interlinea',
			'homePage.rowGapDescription' => 'La spaziatura tra ogni riga di testo',
			'homePage.dragging' => 'Trascinamento',
			'homePage.cancelDrag' => 'Trascinamento annullato',
			'homePage.limitValidator' => ({required Object maxImages, required Object lastImages}) => 'Supporta fino a ${maxImages} immagini, puoi anche caricare ${lastImages} immagini.',
			'homePage.formatValidator' => 'Supportare solo i formati PNG e JPEG',
			'homePage.tips' => 'Le operazioni di anteprima e salvataggio richiedono due clic per generare filigrane nell\'immagine senza caratteri distorti',
			'homePage.preview' => 'Anteprima',
			'homePage.save' => 'Salva',
			'homePage.savedSuccess' => 'Salvataggio riuscito',
			'homePage.savedFailure' => 'Impossibile salvare l\'immagine(i)',
			'homePage.saveInfo' => ({required Object succeedNum, required Object failedNum}) => 'Sono state salvate ${succeedNum} l\'immagine(i) e non è stato possibile salvare ${failedNum} l\'immagine(i).',
			'homePage.appNoUpdates' => 'L\'app è aggiornata.',
			'homePage.backgroundCheckingStopped' => 'Il controllo dei precedenti è stato interrotto',
			'homePage.backgroundCheckingAvailable' => ({required Object latestVersion}) => 'Controllo dei precedenti: aggiornamento ${latestVersion} disponibile!',
			'homePage.backgroundCheckingStarted' => ({required Object seconds}) => 'Controllo dei precedenti avviato (ogni ${seconds}s)',
			'aboutPage.version' => ({required Object version, required Object buildNumber}) => 'Versione ${version}(${buildNumber})',
			'aboutPage.copyright' => ({required Object year, required Object appName}) => 'Copyright © ${year} ${appName}. Tutti i diritti riservati.',
			'aboutPage.slogan' => 'Le tue foto, la tua firma.',
			'aboutPage.readme' => 'Introduzione del progetto',
			'aboutPage.appLicense' => 'Licenza di applicazione',
			'aboutPage.changelog' => 'Changelog',
			'aboutPage.thirdPartyLicense' => 'Licenze di terze parti',
			'donatePage.title' => 'Supporta lo sviluppatore',
			'donatePage.description' => ({required Object appName}) => 'Se ti piace usare ${appName}, considera una donazione. Ogni contributo aiuta a migliorare l\'app.',
			'donatePage.tiers."0"' => 'Un piccolo gesto',
			'donatePage.tiers."5"' => 'Offrimi un caffè',
			'donatePage.tiers."10"' => 'Ottimo supporto',
			'donatePage.tiers."20"' => 'Supporto straordinario',
			'donatePage.restore' => 'Ripristina acquisti',
			'donatePage.purchasing' => 'Elaborazione...',
			'donatePage.purchaseSuccess' => 'Grazie per il tuo generoso supporto!',
			'donatePage.purchaseCanceled' => 'Acquisto annullato.',
			'donatePage.purchaseError' => 'Acquisto non riuscito. Riprova più tardi.',
			'donatePage.notAvailable' => 'Gli acquisti in-app non sono disponibili su questo dispositivo.',
			'donatePage.noProducts' => 'Nessuna opzione di donazione disponibile al momento.',
			'colors.white' => 'Bianco',
			'colors.grey' => 'Grigio',
			'colors.black' => 'Nero',
			'colors.red' => 'Rosso',
			'colors.orange' => 'Arancione',
			'colors.blue' => 'Blu',
			'menus.about' => ({required Object appName}) => 'Di ${appName}',
			'menus.hide' => ({required Object appName}) => 'Nascondere ${appName}',
			'menus.hideOthers' => 'Nascondere gli altri',
			'menus.showAll' => 'Mostra tutto',
			'menus.exit' => ({required Object appName}) => 'Esentato ${appName}',
			'menus.help' => 'Aiuto',
			'menus.support' => 'Supporto',
			'menus.userAgreement' => 'Accordo utente',
			'menus.privacy' => 'Politica sulla riservatezza',
			'menus.debug' => 'Debug',
			'buttons.agree' => 'Accetto',
			'buttons.cancel' => 'Cancella',
			'buttons.rejection' => 'Rifiuto',
			'buttons.ignore' => 'Ignora',
			'buttons.turnOn' => 'Accendi',
			'dialogs.selectColor' => 'Seleziona un colore',
			'dialogs.selectFont' => 'Seleziona un carattere',
			'dialogs.exitConfirm.exit' => 'Uscita',
			'dialogs.exitConfirm.cancel' => 'Annulla',
			'dialogs.exitConfirm.title' => 'Chiudi conferma',
			'dialogs.exitConfirm.description' => 'Sei sicuro di voler chiudere questa finestra?',
			'dialogs.permissions.photos.title' => 'Consenti l\'accesso al tuo album',
			'dialogs.permissions.photos.description' => ({required Object appName}) => 'Vai alle Impostazioni del tuo telefono per concedere a ${appName} l\'autorizzazione a visitare il tuo album.',
			'dialogs.permissions.storage.title' => 'Consenti l\'accesso al tuo archivio',
			'dialogs.permissions.storage.description' => ({required Object appName}) => 'Accedi alle Impostazioni del tuo telefono per concedere a ${appName} l\'autorizzazione ad accedere al tuo archivio.',
			'dialogs.licenseDialog.licenseDialogTitle' => 'Termini e Condizioni',
			'dialogs.licenseDialog.licenseDialogContentContent' => ({required Object appName}) => 'La protezione della privacy e delle informazioni personali degli utenti è un principio fondamentale di ${appName}.',
			'dialogs.licenseDialog.licenseDialogContentTip' => 'Di seguito è riportato l\'elenco delle autorizzazioni richieste da questa APP:',
			'dialogs.licenseDialog.licenseDialogContentPrefix' => 'Prima di utilizzare i servizi di questa APP, ti preghiamo di leggere attentamente e accettare il ',
			'dialogs.licenseDialog.licenseDialogContentUserAgreement' => 'Contratto d\'uso',
			'dialogs.licenseDialog.licenseDialogContentAnd' => ' e ',
			'dialogs.licenseDialog.licenseDialogContentPrivacyPolicy' => 'L\'accordo sulla privacy',
			'dialogs.licenseDialog.licenseDialogContentSuffix' => ', inizia a utilizzare i nostri servizi dopo aver accettato tutti i termini.',
			'dialogs.licenseDialog.iosPermissions.0' => ({required Object appName}) => 'Per aggiungere una filigrana alle tue immagini, ${appName} deve accedere alle tue foto. (NSPhotoLibraryUsageDescription)',
			'dialogs.licenseDialog.androidPermissions.0' => ({required Object appName}) => 'Per poter utilizzare il servizio Sentry, ${appName} deve avere accesso a Internet. (android.permission.INTERNET)',
			'dialogs.licenseDialog.androidPermissions.1' => ({required Object appName}) => 'Per poter salvare le immagini, ${appName} deve accedere al tuo spazio di archiviazione. (android.permission.WRITE_EXTERNAL_STORAGE)',
			'dialogs.settingsDialog.settings' => 'Impostazioni',
			'dialogs.settingsDialog.languages' => 'Lingue',
			'dialogs.settingsDialog.themes.manual' => 'Modalità manuale',
			'dialogs.settingsDialog.themes.system' => 'Modalità automatica',
			'dialogs.settingsDialog.themes.dark' => 'Modalità scura',
			'dialogs.settingsDialog.themes.light' => 'Modalità chiara',
			'dialogs.settingsDialog.themesDescription' => 'Dopo averlo attivato, la modalità scura verrà attivata o disattivata in base al sistema',
			'locales.en' => 'English',
			'locales.it' => 'Italian',
			'locales.zh' => '中文',
			_ => null,
		};
	}
}
