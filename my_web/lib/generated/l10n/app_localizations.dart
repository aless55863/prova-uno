import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';
import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('it'),
    Locale('es'),
  ];

  /// No description provided for @comment_ui.
  ///
  /// In es, this message translates to:
  /// **'--- STRINGHE DELLA UI ---'**
  String get comment_ui;

  /// No description provided for @categorieAppuntamenti.
  ///
  /// In es, this message translates to:
  /// **'Categorías de cita'**
  String get categorieAppuntamenti;

  /// No description provided for @botAttivo.
  ///
  /// In es, this message translates to:
  /// **'Bot Activo'**
  String get botAttivo;

  /// No description provided for @botinattivo.
  ///
  /// In es, this message translates to:
  /// **'Bot Inactivo'**
  String get botinattivo;

  /// No description provided for @scrittaCambiamenti.
  ///
  /// In es, this message translates to:
  /// **'Para hacer definitivos los cambios, guarda'**
  String get scrittaCambiamenti;

  /// No description provided for @tabBarAgenda.
  ///
  /// In es, this message translates to:
  /// **'Agenda'**
  String get tabBarAgenda;

  /// No description provided for @tabBarSocial.
  ///
  /// In es, this message translates to:
  /// **'Redes Sociales'**
  String get tabBarSocial;

  /// No description provided for @tabBarAppuntam.
  ///
  /// In es, this message translates to:
  /// **'Citas'**
  String get tabBarAppuntam;

  /// No description provided for @collaboratori.
  ///
  /// In es, this message translates to:
  /// **'Empleados'**
  String get collaboratori;

  /// No description provided for @testoCartaRappresentanti.
  ///
  /// In es, this message translates to:
  /// **'Representantes'**
  String get testoCartaRappresentanti;

  /// No description provided for @testoCartaIncontroDiLavoro.
  ///
  /// In es, this message translates to:
  /// **'Reunión de trabajo'**
  String get testoCartaIncontroDiLavoro;

  /// No description provided for @testoCartaColloquioDiLavoro.
  ///
  /// In es, this message translates to:
  /// **'Entrevista de trabajo'**
  String get testoCartaColloquioDiLavoro;

  /// No description provided for @pulsanteMoltepliciDate.
  ///
  /// In es, this message translates to:
  /// **'Crear múltiples fechas'**
  String get pulsanteMoltepliciDate;

  /// No description provided for @creaOrariTestoButton.
  ///
  /// In es, this message translates to:
  /// **'crear horarios'**
  String get creaOrariTestoButton;

  /// No description provided for @myCardButtonCreaOrari.
  ///
  /// In es, this message translates to:
  /// **'Crear Horarios'**
  String get myCardButtonCreaOrari;

  /// No description provided for @testoLabel.
  ///
  /// In es, this message translates to:
  /// **'filtra'**
  String get testoLabel;

  /// No description provided for @testoBottonCreaMoltepliciOrari.
  ///
  /// In es, this message translates to:
  /// **'Crear múltiples horarios'**
  String get testoBottonCreaMoltepliciOrari;

  /// No description provided for @testoBottonFiltraSenzaOrari.
  ///
  /// In es, this message translates to:
  /// **'filtrar sin horarios'**
  String get testoBottonFiltraSenzaOrari;

  /// No description provided for @testoTodos.
  ///
  /// In es, this message translates to:
  /// **'todos'**
  String get testoTodos;

  /// No description provided for @testoLunedi.
  ///
  /// In es, this message translates to:
  /// **'lunes'**
  String get testoLunedi;

  /// No description provided for @testoMartedi.
  ///
  /// In es, this message translates to:
  /// **'martes'**
  String get testoMartedi;

  /// No description provided for @testoMercoledi.
  ///
  /// In es, this message translates to:
  /// **'miércoles'**
  String get testoMercoledi;

  /// No description provided for @testoGiovedi.
  ///
  /// In es, this message translates to:
  /// **'jueves'**
  String get testoGiovedi;

  /// No description provided for @testoVenerdi.
  ///
  /// In es, this message translates to:
  /// **'viernes'**
  String get testoVenerdi;

  /// No description provided for @testoSabato.
  ///
  /// In es, this message translates to:
  /// **'sábado'**
  String get testoSabato;

  /// No description provided for @testoDomenica.
  ///
  /// In es, this message translates to:
  /// **'domingo'**
  String get testoDomenica;

  /// No description provided for @testoSenzaOrari.
  ///
  /// In es, this message translates to:
  /// **'Sin horarios'**
  String get testoSenzaOrari;

  /// No description provided for @creaOrariSingolarmente.
  ///
  /// In es, this message translates to:
  /// **'Crear horarios individualmente'**
  String get creaOrariSingolarmente;

  /// No description provided for @guidaCreaListaOrari.
  ///
  /// In es, this message translates to:
  /// **'En la parte superior, crea el horario y luego toca el botón añadir, repite esta acción para crear tu lista de horarios.'**
  String get guidaCreaListaOrari;

  /// No description provided for @giorniFestiviCancellatiDate.
  ///
  /// In es, this message translates to:
  /// **'Elige los días festivos o no laborables, que serán excluidos en el paso siguiente, para la creación de las fechas'**
  String get giorniFestiviCancellatiDate;

  /// No description provided for @testoAllaFineSoloPerSocial.
  ///
  /// In es, this message translates to:
  /// **'Esta aplicación (Reserve bot) es un producto independiente y no está de ninguna manera afiliado, soportado o patrocinado por WhatsApp u otras plataformas de mensajería.'**
  String get testoAllaFineSoloPerSocial;

  /// No description provided for @testoBottonUlteriore.
  ///
  /// In es, this message translates to:
  /// **'Insertar los horarios para estas fechas'**
  String get testoBottonUlteriore;

  /// No description provided for @testoBottonRipristinaTutto.
  ///
  /// In es, this message translates to:
  /// **'Regresar al estado inicial'**
  String get testoBottonRipristinaTutto;

  /// No description provided for @testoBottonEliminaTutto.
  ///
  /// In es, this message translates to:
  /// **'Eliminar todo'**
  String get testoBottonEliminaTutto;

  /// No description provided for @testoBottonCancellaDate.
  ///
  /// In es, this message translates to:
  /// **'Borrar todas las fechas'**
  String get testoBottonCancellaDate;

  /// No description provided for @testoBottonHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get testoBottonHome;

  /// No description provided for @letteraL.
  ///
  /// In es, this message translates to:
  /// **'L'**
  String get letteraL;

  /// No description provided for @letteraMa.
  ///
  /// In es, this message translates to:
  /// **'M'**
  String get letteraMa;

  /// No description provided for @letteraMe.
  ///
  /// In es, this message translates to:
  /// **'M'**
  String get letteraMe;

  /// No description provided for @letteraG.
  ///
  /// In es, this message translates to:
  /// **'J'**
  String get letteraG;

  /// No description provided for @letteraV.
  ///
  /// In es, this message translates to:
  /// **'V'**
  String get letteraV;

  /// No description provided for @letteraS.
  ///
  /// In es, this message translates to:
  /// **'S'**
  String get letteraS;

  /// No description provided for @letteraD.
  ///
  /// In es, this message translates to:
  /// **'D'**
  String get letteraD;

  /// No description provided for @testoBottonIndietro.
  ///
  /// In es, this message translates to:
  /// **'Volver Atrás'**
  String get testoBottonIndietro;

  /// No description provided for @testoBottonAvanti.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get testoBottonAvanti;

  /// No description provided for @salvaButton.
  ///
  /// In es, this message translates to:
  /// **'guardar'**
  String get salvaButton;

  /// No description provided for @dataInizio.
  ///
  /// In es, this message translates to:
  /// **'fecha de inicio'**
  String get dataInizio;

  /// No description provided for @dataFine.
  ///
  /// In es, this message translates to:
  /// **'fecha de fin'**
  String get dataFine;

  /// No description provided for @selezIntervallo.
  ///
  /// In es, this message translates to:
  /// **'Selecciona rango'**
  String get selezIntervallo;

  /// No description provided for @testoBottonCondividiAppuntam.
  ///
  /// In es, this message translates to:
  /// **'Compartir cita'**
  String get testoBottonCondividiAppuntam;

  /// No description provided for @testoBottonNo.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get testoBottonNo;

  /// No description provided for @testoBottonOk.
  ///
  /// In es, this message translates to:
  /// **'Ok'**
  String get testoBottonOk;

  /// No description provided for @testoBottonConcedi.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get testoBottonConcedi;

  /// No description provided for @testoBottonContinua.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get testoBottonContinua;

  /// No description provided for @testoStatoIniziale.
  ///
  /// In es, this message translates to:
  /// **'Estado inicial'**
  String get testoStatoIniziale;

  /// No description provided for @testoBottonSostituisci.
  ///
  /// In es, this message translates to:
  /// **'Reemplazar'**
  String get testoBottonSostituisci;

  /// No description provided for @testoBottonAggiungi.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get testoBottonAggiungi;

  /// No description provided for @testoBottonCancella.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get testoBottonCancella;

  /// No description provided for @testoBottonElimina.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get testoBottonElimina;

  /// No description provided for @testoBottonEsci.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get testoBottonEsci;

  /// No description provided for @testoAvviso.
  ///
  /// In es, this message translates to:
  /// **'Aviso'**
  String get testoAvviso;

  /// No description provided for @illimitati.
  ///
  /// In es, this message translates to:
  /// **'ilimitado'**
  String get illimitati;

  /// No description provided for @campiObbligatori.
  ///
  /// In es, this message translates to:
  /// **'Los siguientes campos están vacíos pero son obligatorios, '**
  String get campiObbligatori;

  /// No description provided for @vuoiEliminareEvento.
  ///
  /// In es, this message translates to:
  /// **'¿Desea eliminar el título del evento {elemento1}, con fecha de inicio {elemento2} y fecha de finalización: {elemento3}?'**
  String vuoiEliminareEvento(
    Object elemento1,
    Object elemento2,
    Object elemento3,
  );

  /// No description provided for @vuoiEliminarePartecipante.
  ///
  /// In es, this message translates to:
  /// **'¿Desea eliminar al participante {elemento1} del evento con título «{elemento2}»?'**
  String vuoiEliminarePartecipante(Object elemento1, Object elemento2);

  /// No description provided for @nonPartecipanti.
  ///
  /// In es, this message translates to:
  /// **'¡Aún no hay participantes para este evento!\n Una vez que haya participantes, puede compartirlos por WhatsApp seleccionando una de estas opciones: '**
  String get nonPartecipanti;

  /// No description provided for @nonPartecipantiSolo.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay participantes para este evento.'**
  String get nonPartecipantiSolo;

  /// No description provided for @titoloEvento.
  ///
  /// In es, this message translates to:
  /// **'Ingrese el título (necesario)'**
  String get titoloEvento;

  /// No description provided for @titoloCondividiPartecipante.
  ///
  /// In es, this message translates to:
  /// **'Compartir participantes'**
  String get titoloCondividiPartecipante;

  /// No description provided for @partecipantiSolo.
  ///
  /// In es, this message translates to:
  /// **'Participantes'**
  String get partecipantiSolo;

  /// No description provided for @condividiPartecipanti.
  ///
  /// In es, this message translates to:
  /// **'La función compartirá la lista de participantes con el colaborador en la entrada del evento. Este último deberá tener instalada nuestra aplicación «Reserve Bot» en su teléfono móvil. De esta forma, al escribir el código o el nombre del participante, podrá ver sus datos y marcar la llegada del participante al evento.'**
  String get condividiPartecipanti;

  /// No description provided for @condividi.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get condividi;

  /// No description provided for @condividiEvento.
  ///
  /// In es, this message translates to:
  /// **'Compartir evento'**
  String get condividiEvento;

  /// No description provided for @testoInviaEvento.
  ///
  /// In es, this message translates to:
  /// **'Enviar evento'**
  String get testoInviaEvento;

  /// No description provided for @testoInviaPartecipanti.
  ///
  /// In es, this message translates to:
  /// **'Enviar participantes'**
  String get testoInviaPartecipanti;

  /// No description provided for @titoloCondividiWhatsapp.
  ///
  /// In es, this message translates to:
  /// **'Compartir participantes'**
  String get titoloCondividiWhatsapp;

  /// No description provided for @testoPr.
  ///
  /// In es, this message translates to:
  /// **'Pr'**
  String get testoPr;

  /// No description provided for @testoOrganizzatore.
  ///
  /// In es, this message translates to:
  /// **'Organizador'**
  String get testoOrganizzatore;

  /// No description provided for @testoStaffPorta.
  ///
  /// In es, this message translates to:
  /// **'Staff Entrada'**
  String get testoStaffPorta;

  /// No description provided for @titoloMessaggioDiTesto.
  ///
  /// In es, this message translates to:
  /// **'Mensaje de texto'**
  String get titoloMessaggioDiTesto;

  /// No description provided for @descrizionePrOrganizatore.
  ///
  /// In es, this message translates to:
  /// **'El PR envía los participantes del evento como un ARCHIVO al organizador, que verá todo desde nuestra aplicación exactamente igual que tu. Debe tener nuestra aplicación instalada.'**
  String get descrizionePrOrganizatore;

  /// No description provided for @descrizioneOrganizatoreStaff.
  ///
  /// In es, this message translates to:
  /// **'El organizador envía el ARCHIVO, con todos los participantes recibidos por el PR al personal de la entrada, que verá todo en nuestra aplicación. Debe tener nuestra aplicación instalada'**
  String get descrizioneOrganizatoreStaff;

  /// No description provided for @descrizionePartecipantiMessagioTesto.
  ///
  /// In es, this message translates to:
  /// **'La lista de participantes se envía como un simple mensaje de texto, ideal para relaciones públicas independientes'**
  String get descrizionePartecipantiMessagioTesto;

  /// No description provided for @titoloDatiNecessariEvento.
  ///
  /// In es, this message translates to:
  /// **'Datos necesarios'**
  String get titoloDatiNecessariEvento;

  /// No description provided for @descrizioneInviaEvento.
  ///
  /// In es, this message translates to:
  /// **'Haciendo clic en \'Compartir evento\', enviará a tus PR o colaboradores a través de WhatsApp la tarjeta del evento que creó, solo si ellos ya tienen instalada esta aplicación la verán exactamente igual que tu.'**
  String get descrizioneInviaEvento;

  /// No description provided for @testoInviaEventoDueWhatsapp.
  ///
  /// In es, this message translates to:
  /// **'Envía la tarjeta de evento que creaste a tus PR o colaboradores.\nSolo si ya tienen instalada esta aplicación la verán exactamente igual que tú. ¿Desde qué WhatsApp quieres enviar el evento creado?'**
  String get testoInviaEventoDueWhatsapp;

  /// No description provided for @descrizioneCondivideListaPartecipantiFile.
  ///
  /// In es, this message translates to:
  /// **'Comparte la lista de participantes del evento al staff a la entrada como File'**
  String get descrizioneCondivideListaPartecipantiFile;

  /// No description provided for @descrizioneCondivideListaPartecipantiTesto.
  ///
  /// In es, this message translates to:
  /// **'Comparte la lista de participantes del evento como simple mensaje de texto'**
  String get descrizioneCondivideListaPartecipantiTesto;

  /// No description provided for @mettiNickName.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu apodo, será visible para el organizador para cada participante, sin el número de móvil del participante.'**
  String get mettiNickName;

  /// No description provided for @descrizioneCondividiWhatsapp.
  ///
  /// In es, this message translates to:
  /// **'Haz clic en la opción para compartir los participantes del evento por WhatsApp. Como archivo o como un simple mensaje de texto.'**
  String get descrizioneCondividiWhatsapp;

  /// No description provided for @messagioAppsWhatsAppVuote.
  ///
  /// In es, this message translates to:
  /// **'No se encontró ninguna versión de WhatsApp en su dispositivo.'**
  String get messagioAppsWhatsAppVuote;

  /// No description provided for @datiNecessariEvento.
  ///
  /// In es, this message translates to:
  /// **'Los datos necesarios del evento se comunicarán por defecto a quienes te contacten en tu chat, junto con las fechas y horarios de inicio y fin del evento. Si dejas la opción «invitados adicionales» en 0, se le informará al participante que no podrá venir acompañado de otras personas.'**
  String get datiNecessariEvento;

  /// No description provided for @salvaPrimaEvento.
  ///
  /// In es, this message translates to:
  /// **'Debes antes guardar el evento y luego podrás compartirlo'**
  String get salvaPrimaEvento;

  /// No description provided for @titoloDatiOpzionaliEvento.
  ///
  /// In es, this message translates to:
  /// **'información opcional'**
  String get titoloDatiOpzionaliEvento;

  /// No description provided for @datiOpzionaliEvento.
  ///
  /// In es, this message translates to:
  /// **'Los datos opcionales, como «información adicional» y «añadir cambios», si se introducen, serán comunicados por el bot a los participantes del evento en el menú principal del chat. La opción «añadir cambios» puede ser muy útil si se desea comunicar cambios de última hora a los participantes.'**
  String get datiOpzionaliEvento;

  /// No description provided for @eliminaTuttoEventi.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres eliminar todos los eventos? Al pulsar el botón de eliminar, también se borrarán las listas de participantes y la configuración de redes sociales. Recuerda que puedes pausar el bot (pulsando el botón verde) para que deje de responder a las notificaciones.'**
  String get eliminaTuttoEventi;

  /// No description provided for @guidaEventiTreScreenTitolo1.
  ///
  /// In es, this message translates to:
  /// **'1. Uso recomendado'**
  String get guidaEventiTreScreenTitolo1;

  /// No description provided for @guidaEventiTreScreenTesto1.
  ///
  /// In es, this message translates to:
  /// **'Utiliza el calendario tanto para crear eventos como para verlos; puedes pulsar los botones con los meses y hacer clic en la fecha.'**
  String get guidaEventiTreScreenTesto1;

  /// No description provided for @guidaEventiTreScreenTitolo2.
  ///
  /// In es, this message translates to:
  /// **'Misma fecha'**
  String get guidaEventiTreScreenTitolo2;

  /// No description provided for @guidaEventiTreScreenTesto2.
  ///
  /// In es, this message translates to:
  /// **'Puedes crear eventos con la misma fecha de inicio, pero te recomendamos que cambies los demás parámetros.'**
  String get guidaEventiTreScreenTesto2;

  /// No description provided for @informazioniAggiuntiveFacoltativo.
  ///
  /// In es, this message translates to:
  /// **'Información adicional (opcional)'**
  String get informazioniAggiuntiveFacoltativo;

  /// No description provided for @aggiungiLuogo.
  ///
  /// In es, this message translates to:
  /// **'Agregar ubicación (necesario)'**
  String get aggiungiLuogo;

  /// No description provided for @modificheEventoFacoltativo.
  ///
  /// In es, this message translates to:
  /// **'Agregar cambios que ocurrieron después de que se creó el evento (opcional)'**
  String get modificheEventoFacoltativo;

  /// No description provided for @prezzoStandard.
  ///
  /// In es, this message translates to:
  /// **'Precio'**
  String get prezzoStandard;

  /// No description provided for @luogoEvento.
  ///
  /// In es, this message translates to:
  /// **'Lugar del evento'**
  String get luogoEvento;

  /// No description provided for @e.
  ///
  /// In es, this message translates to:
  /// **'y'**
  String get e;

  /// No description provided for @ospitiIllimitati.
  ///
  /// In es, this message translates to:
  /// **'Acompañantes ilimitados'**
  String get ospitiIllimitati;

  /// No description provided for @ospitiAggiuntivi.
  ///
  /// In es, this message translates to:
  /// **'Acompañantes adicionales'**
  String get ospitiAggiuntivi;

  /// No description provided for @ingressoStandard.
  ///
  /// In es, this message translates to:
  /// **'Entrada standard'**
  String get ingressoStandard;

  /// No description provided for @informazioniPrive.
  ///
  /// In es, this message translates to:
  /// **'Introduce la información para el área VIP (opcional). Por ejemplo: mesa y tres acompañantes incluidos en el precio.'**
  String get informazioniPrive;

  /// No description provided for @donneGratis.
  ///
  /// In es, this message translates to:
  /// **'Chicas gratis'**
  String get donneGratis;

  /// No description provided for @quantiOspiti.
  ///
  /// In es, this message translates to:
  /// **'cuántos invitados'**
  String get quantiOspiti;

  /// No description provided for @creaEvento.
  ///
  /// In es, this message translates to:
  /// **'crea evento'**
  String get creaEvento;

  /// No description provided for @togliFiltro.
  ///
  /// In es, this message translates to:
  /// **'quitar el filtro'**
  String get togliFiltro;

  /// No description provided for @erroreDiBattitura.
  ///
  /// In es, this message translates to:
  /// **'¡Te equivocaste a escribir! Inténtalo de nuevo'**
  String get erroreDiBattitura;

  /// No description provided for @caricamentoPartecipanti.
  ///
  /// In es, this message translates to:
  /// **'Cargando participantes...'**
  String get caricamentoPartecipanti;

  /// No description provided for @creaDateEvento.
  ///
  /// In es, this message translates to:
  /// **'Crea las fechas de inicio y fin de tu evento. Pulsa dos veces la misma fecha si tu evento termina el mismo día; de lo contrario, pulsa dos fechas diferentes. Por último, pulsa Guardar en la esquina superior derecha.'**
  String get creaDateEvento;

  /// No description provided for @limiteCreazioneDate.
  ///
  /// In es, this message translates to:
  /// **'Has superado el límite máximo para crear nuevas fechas para la categoría {elemento1}'**
  String limiteCreazioneDate(String elemento1);

  /// No description provided for @limiteCreazioneOrari.
  ///
  /// In es, this message translates to:
  /// **'Has superado el límite máximo para crear nuevos horarios para la categoría {elemento1}'**
  String limiteCreazioneOrari(String elemento1);

  /// No description provided for @testoSicuroEliminarData.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas eliminar la fecha {elemento1}?'**
  String testoSicuroEliminarData(String elemento1);

  /// No description provided for @dataContieneAppuntamenti.
  ///
  /// In es, this message translates to:
  /// **'La fecha {elemento1} no puede ser eliminada porque contiene citas.'**
  String dataContieneAppuntamenti(String elemento1);

  /// No description provided for @testoNonPuoCreareAppuntamenti.
  ///
  /// In es, this message translates to:
  /// **'En esta etapa no puedes crear citas, debes continuar con los siguientes pasos y luego de guardar todo, podrás crear citas'**
  String get testoNonPuoCreareAppuntamenti;

  /// No description provided for @lAppNonHaPermissiNotifiche.
  ///
  /// In es, this message translates to:
  /// **'La aplicación no tiene permisos de notificación. Para usarla, en la siguiente pantalla de Configuración, busca el nombre de la aplicación, «Reserve_bot», haz clic en ella y otorga los permisos.'**
  String get lAppNonHaPermissiNotifiche;

  /// No description provided for @testoPermissiContattiBloccati.
  ///
  /// In es, this message translates to:
  /// **'Se han bloqueado los permisos de los contactos. No podrás seleccionar WhatsApp. Solo podrás reactivarlos manualmente en la configuración del celular.'**
  String get testoPermissiContattiBloccati;

  /// No description provided for @testoNegatoPermissiContatti.
  ///
  /// In es, this message translates to:
  /// **'Has denegado los permisos para leer los contactos, por lo que no podrás seleccionar WhatsApp'**
  String get testoNegatoPermissiContatti;

  /// No description provided for @testoPermessoContatti.
  ///
  /// In es, this message translates to:
  /// **'El bot para agendar cita en WhatsApp, necesita el permiso de los contactos, ningún dato será guardado en servidores externos. ¿Quieres continuar?'**
  String get testoPermessoContatti;

  /// No description provided for @orariAllDelete.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres borrar todos los horarios que ves en la pantalla?'**
  String get orariAllDelete;

  /// No description provided for @appuntamentiEditaCancella.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres cancelar la cita de {elemento1}, a las {elemento2}, a nombre de {elemento3}?'**
  String appuntamentiEditaCancella(
    String elemento1,
    String elemento2,
    String elemento3,
  );

  /// No description provided for @crearePrimaGliOrari.
  ///
  /// In es, this message translates to:
  /// **'Primero debes crear los horarios y luego podrás añadirlos a las fechas'**
  String get crearePrimaGliOrari;

  /// No description provided for @orariAddOUpdate.
  ///
  /// In es, this message translates to:
  /// **'La fecha {dateString} ya tiene horarios. ¿Quieres eliminar los horarios preexistentes y reemplazarlos con los recién creados? ¿O quieres añadir los horarios recién creados a los horarios preexistentes?'**
  String orariAddOUpdate(String dateString);

  /// No description provided for @eliminaTutto.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres Eliminar todo? Si presionas Eliminar, se borrarán fechas, horarios, redes sociales, reservas realizadas. Te recordamos que también puedes pausar el bot de esta categoría.'**
  String get eliminaTutto;

  /// No description provided for @checkWhatsApp.
  ///
  /// In es, this message translates to:
  /// **'Si desmarcas se borrarán también todos los contactos que has elegido. ¿De verdad quieres borrar tus selecciones?'**
  String get checkWhatsApp;

  /// No description provided for @checkUnoSolo.
  ///
  /// In es, this message translates to:
  /// **'Debe haber al menos una red social seleccionada para que el bot pueda responder. Te recordamos que puedes pausar todo, de esta manera la respuesta del bot no será enviada'**
  String get checkUnoSolo;

  /// No description provided for @dateSenzaOrario.
  ///
  /// In es, this message translates to:
  /// **'Si quieres continuar, debes crear los horarios para las fechas: {dateString}. O en la pantalla anterior, toca la X para borrar la fecha que no quieres utilizar'**
  String dateSenzaOrario(String dateString);

  /// No description provided for @deleteTutto.
  ///
  /// In es, this message translates to:
  /// **'¿De verdad quieres borrar todas las fechas y los horarios?'**
  String get deleteTutto;

  /// No description provided for @eliminaOrario.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de querer eliminar el horario {elemento1}?'**
  String eliminaOrario(String elemento1);

  /// No description provided for @dateOrariAlloStatoIniziale.
  ///
  /// In es, this message translates to:
  /// **'¿De verdad quieres que las fechas y los horarios regresen al estado inicial, como hoy al abrir la app?'**
  String get dateOrariAlloStatoIniziale;

  /// No description provided for @escoDeleteDate.
  ///
  /// In es, this message translates to:
  /// **'Si presionas SALIR se perderán todos los cambios realizados, antes tienes que guardar las modificaciones que has hecho.'**
  String get escoDeleteDate;

  /// No description provided for @testoDataAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get testoDataAppuntamento;

  /// No description provided for @testoOrarioAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get testoOrarioAppuntamento;

  /// No description provided for @testoNomeAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get testoNomeAppuntamento;

  /// No description provided for @testoContatto.
  ///
  /// In es, this message translates to:
  /// **'Contacto'**
  String get testoContatto;

  /// No description provided for @testoDaCheSocial.
  ///
  /// In es, this message translates to:
  /// **'Desde qué red social'**
  String get testoDaCheSocial;

  /// No description provided for @testoCheAgenda.
  ///
  /// In es, this message translates to:
  /// **'Qué agenda'**
  String get testoCheAgenda;

  /// No description provided for @testoSpecialita.
  ///
  /// In es, this message translates to:
  /// **'Especialidad'**
  String get testoSpecialita;

  /// No description provided for @testoDataInvioDati.
  ///
  /// In es, this message translates to:
  /// **'Fecha de envío de datos'**
  String get testoDataInvioDati;

  /// No description provided for @testoCreaAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Crear cita'**
  String get testoCreaAppuntamento;

  /// No description provided for @testoNomeCognome.
  ///
  /// In es, this message translates to:
  /// **'nombre'**
  String get testoNomeCognome;

  /// No description provided for @testonegozioAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'categoría'**
  String get testonegozioAppuntamento;

  /// No description provided for @testoDataRegistroAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Fecha de registro'**
  String get testoDataRegistroAppuntamento;

  /// No description provided for @testoPrenotato.
  ///
  /// In es, this message translates to:
  /// **'reservado'**
  String get testoPrenotato;

  /// No description provided for @testoLibero.
  ///
  /// In es, this message translates to:
  /// **'disponible'**
  String get testoLibero;

  /// No description provided for @testoCreaAppunt.
  ///
  /// In es, this message translates to:
  /// **'crear cita'**
  String get testoCreaAppunt;

  /// No description provided for @bottonSalvaAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Guardar cita'**
  String get bottonSalvaAppuntamento;

  /// No description provided for @testoAppuntamentiPer.
  ///
  /// In es, this message translates to:
  /// **'Citas para'**
  String get testoAppuntamentiPer;

  /// No description provided for @testoCondividiLista.
  ///
  /// In es, this message translates to:
  /// **'Compartir lista'**
  String get testoCondividiLista;

  /// No description provided for @testoNonCiSonoAppuntamenti.
  ///
  /// In es, this message translates to:
  /// **'No hay citas'**
  String get testoNonCiSonoAppuntamenti;

  /// No description provided for @testoData.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get testoData;

  /// No description provided for @testoAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Cita'**
  String get testoAppuntamento;

  /// No description provided for @bottonCancellaAppuntamento.
  ///
  /// In es, this message translates to:
  /// **'Cancelar Cita'**
  String get bottonCancellaAppuntamento;

  /// No description provided for @testoPrenot.
  ///
  /// In es, this message translates to:
  /// **'Reserv.'**
  String get testoPrenot;

  /// No description provided for @testoPrincipaleSheetOrariMultipli.
  ///
  /// In es, this message translates to:
  /// **'Todos los horarios se generarán automáticamente según las horas de apertura y cierre de tu jornada laboral. También deberás incluir en el cálculo la duración promedio de cada cita'**
  String get testoPrincipaleSheetOrariMultipli;

  /// No description provided for @daCheOra.
  ///
  /// In es, this message translates to:
  /// **'Desde qué hora'**
  String get daCheOra;

  /// No description provided for @finoCheOra.
  ///
  /// In es, this message translates to:
  /// **'Hasta qué hora'**
  String get finoCheOra;

  /// No description provided for @inizioPausa.
  ///
  /// In es, this message translates to:
  /// **'Inicio de pausa'**
  String get inizioPausa;

  /// No description provided for @finePausa.
  ///
  /// In es, this message translates to:
  /// **'Fin de pausa'**
  String get finePausa;

  /// No description provided for @campoRichiesto.
  ///
  /// In es, this message translates to:
  /// **'es obligatorio'**
  String get campoRichiesto;

  /// No description provided for @testoMinutiRichiesti.
  ///
  /// In es, this message translates to:
  /// **'Se requieren minutos'**
  String get testoMinutiRichiesti;

  /// No description provided for @testoIniziale.
  ///
  /// In es, this message translates to:
  /// **'de inicio'**
  String get testoIniziale;

  /// No description provided for @testoFinale.
  ///
  /// In es, this message translates to:
  /// **'de fin'**
  String get testoFinale;

  /// No description provided for @testoInizioPausa.
  ///
  /// In es, this message translates to:
  /// **'de inicio pausa'**
  String get testoInizioPausa;

  /// No description provided for @testoTerminePausa.
  ///
  /// In es, this message translates to:
  /// **'de fin pausa'**
  String get testoTerminePausa;

  /// No description provided for @scegliOrario.
  ///
  /// In es, this message translates to:
  /// **'Elige el horario {titolo}'**
  String scegliOrario(String titolo);

  /// No description provided for @testoAzioneConSuccesso.
  ///
  /// In es, this message translates to:
  /// **'La acción se ha ejecutado con éxito'**
  String get testoAzioneConSuccesso;

  /// No description provided for @orariInseritiDateScelte.
  ///
  /// In es, this message translates to:
  /// **'Los horarios han sido insertados para las fechas seleccionadas.'**
  String get orariInseritiDateScelte;

  /// No description provided for @testoSelezionaLeDate.
  ///
  /// In es, this message translates to:
  /// **'Selecciona las fechas'**
  String get testoSelezionaLeDate;

  /// No description provided for @guidaUsoPersonaleTitolo.
  ///
  /// In es, this message translates to:
  /// **'🙋 Para uso personal: Para cualquier tipo de cita'**
  String get guidaUsoPersonaleTitolo;

  /// No description provided for @guidaUsoPersonale.
  ///
  /// In es, this message translates to:
  /// **'¿No te puedes ver con alguien porque ambos están muy ocupados? Tú sugieres las fechas y horas disponibles, y una vez que la otra persona elige, el bot guarda la cita. Ejemplos: ¿Quieres organizar un café con un amigo o con tu hijo que no vive contigo? ¿eres profesor y quieres programar reuniones con padres? ¿quieres que tus alumnos elijan cuándo hacer el examen?'**
  String get guidaUsoPersonale;

  /// No description provided for @guidaEventiTitolo.
  ///
  /// In es, this message translates to:
  /// **'📢 Para eventos, festivales, reuniones públicas, discotecas, asociaciones y public relations'**
  String get guidaEventiTitolo;

  /// No description provided for @guidaEventi.
  ///
  /// In es, this message translates to:
  /// **'Para RRPP, relaciones públicas, promotor y organizadores. Anuncia tu evento público en redes sociales o con un cartel en la calle, indicando tu contacto de chat ( ej., WhatsApp, Facebook, Instagram, etc.), el bot responderá automáticamente a números desconocidos y/o a tus contactos de la agenda telefónica y gestionará las solicitudes de participación y te proporcionará una lista de participantes con sus datos, que podrás compartir con tus colaboradores mediante un botón en la aplicación. Cada participante recibirá un código de identificación. Tu colaborador debe tener instalada nuestra aplicación «Reserve bot», donde al introducir el código o el nombre del participante (en su interfaz gráfica) aparecerán inmediatamente los datos del participante, agilizando la fase de entrada al evento.'**
  String get guidaEventi;

  /// No description provided for @guidaListaCategoriaTitolo.
  ///
  /// In es, this message translates to:
  /// **'❓Ejemplos de categorías:\n'**
  String get guidaListaCategoriaTitolo;

  /// No description provided for @guidaListaCategoria.
  ///
  /// In es, this message translates to:
  /// **'- Freelancers \n- Barberos \n- Salones de masaje \n- Asistencia técnica, hidráulicos, etc. \n- Para entrevistas de trabajo \n- Eventos públicos, discotecas \n- Entrenadores personales \n- Clases particulares \n- Consultorio médico \n- Representantes \n- Contador \n- etc.'**
  String get guidaListaCategoria;

  /// No description provided for @guidaMaggioriDettagliTitolo.
  ///
  /// In es, this message translates to:
  /// **'🔎 Más detalles.\n'**
  String get guidaMaggioriDettagliTitolo;

  /// No description provided for @guidaMaggioriDettagli.
  ///
  /// In es, this message translates to:
  /// **'🤖 El bot programa automáticamente citas de cualquier tipo, lo cual es muy útil también para tu vida personal. Además, tus clientes y los contactos pueden cancelar posteriormente sus citas previamente programadas interactuando con el bot en el chat. Lo más importante es que puedes elegir con qué contactos se comunicará el bot; por ejemplo, solo con uno o algunos contactos guardado en tu celular, o configurar el bot para que chatee con todos, incluso con números de teléfono desconocidos que no estén en tus contactos (útil para eventos públicos y discotecas). Puedes programar una cita personalmente en la app con la función de agenda manual, todo se comunica inmediatamente al bot para evitar citas duplicadas con la misma fecha y hora'**
  String get guidaMaggioriDettagli;

  /// No description provided for @selezionaLaCategoria.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la categoría'**
  String get selezionaLaCategoria;

  /// No description provided for @cartaUsoPersonale.
  ///
  /// In es, this message translates to:
  /// **'Uso personal'**
  String get cartaUsoPersonale;

  /// No description provided for @cartaProffessionisti.
  ///
  /// In es, this message translates to:
  /// **'Profesionales'**
  String get cartaProffessionisti;

  /// No description provided for @cartaEventi.
  ///
  /// In es, this message translates to:
  /// **'Eventos públicos'**
  String get cartaEventi;

  /// No description provided for @cartaNegozi.
  ///
  /// In es, this message translates to:
  /// **'Tiendas'**
  String get cartaNegozi;

  /// No description provided for @testoGuidaAlleCategorie.
  ///
  /// In es, this message translates to:
  /// **'Guía de las categorías'**
  String get testoGuidaAlleCategorie;

  /// No description provided for @testoContinuaEsalva.
  ///
  /// In es, this message translates to:
  /// **'Continúa editando y al final pulsa guardar.'**
  String get testoContinuaEsalva;

  /// No description provided for @testoContinuaEavanti.
  ///
  /// In es, this message translates to:
  /// **'Continúa editando y a la fin pulsa siguiente.'**
  String get testoContinuaEavanti;

  /// No description provided for @testoContinuaSelezzionareDate.
  ///
  /// In es, this message translates to:
  /// **'continúa a seleccionar las fechas y a la fin pulsa guardar.​​'**
  String get testoContinuaSelezzionareDate;

  /// No description provided for @testoSalvaRendereDefinitivaModifica.
  ///
  /// In es, this message translates to:
  /// **'Pulsa guardar para que el cambio sea definitivo.'**
  String get testoSalvaRendereDefinitivaModifica;

  /// No description provided for @guidaCarteTitoloInAltoHome.
  ///
  /// In es, this message translates to:
  /// **'Automatiza tu chat'**
  String get guidaCarteTitoloInAltoHome;

  /// No description provided for @guidaCarteUnoInAltoHome.
  ///
  /// In es, this message translates to:
  /// **'El bot que agenda tus citas respondiendo por ti a los mensajes entrantes en tu chat.'**
  String get guidaCarteUnoInAltoHome;

  /// No description provided for @guidaCarteDueInAltoHome.
  ///
  /// In es, this message translates to:
  /// **'En el chat, el cliente o amigo elige la fecha y hora que configures en la aplicación, y el bot guarda la cita en la nuestra app.'**
  String get guidaCarteDueInAltoHome;

  /// No description provided for @guidaCarteTreInAltoHome.
  ///
  /// In es, this message translates to:
  /// **'El bot solo responde a los contactos que deseas. También puedes agendar y cancelar citas tú mismo desde la app.'**
  String get guidaCarteTreInAltoHome;

  /// No description provided for @guidaCarteQuattroInAltoHome.
  ///
  /// In es, this message translates to:
  /// **'máxima privacidad para todos los datos, ya que solo se guardarán en tu dispositivo'**
  String get guidaCarteQuattroInAltoHome;

  /// No description provided for @guidaDataInizioFine.
  ///
  /// In es, this message translates to:
  /// **'En esta pantalla, toca una fecha de inicio y luego una fecha de fin. De esta manera seleccionarás un grupo de fechas consecutivas.'**
  String get guidaDataInizioFine;

  /// No description provided for @guidaBottoneSalva.
  ///
  /// In es, this message translates to:
  /// **'En la parte superior derecha toca Guardar, así todas las fechas seleccionadas serán añadidas para el próximo paso, a parte de los días de la semana que elegiste de excluir en el paso previo'**
  String get guidaBottoneSalva;

  /// No description provided for @testoCreaOrari.
  ///
  /// In es, this message translates to:
  /// **'Crear horarios para esta fecha'**
  String get testoCreaOrari;

  /// No description provided for @guidaOrariPerData.
  ///
  /// In es, this message translates to:
  /// **'En la parte superior, elige el horario para esta fecha y luego toca el botón añadir, repite esta acción para crear tu lista de horarios. Y luego toca el botón en la parte inferior derecha «Siguiente»'**
  String get guidaOrariPerData;

  /// No description provided for @testoInformazioniImportante.
  ///
  /// In es, this message translates to:
  /// **'Información importante'**
  String get testoInformazioniImportante;

  /// No description provided for @guidaAggiungereAppuntamenti.
  ///
  /// In es, this message translates to:
  /// **'Una vez finalizada la fase de creación de tus fechas y horarios, esta pantalla es muy importante, aquí podrás agendar personalmente una cita tocando un horario, podrás visualizar o eliminar todos los datos de las citas, compartir tus citas con los demás, etc...'**
  String get guidaAggiungereAppuntamenti;

  /// No description provided for @testoGuidaUso.
  ///
  /// In es, this message translates to:
  /// **'Guía de uso'**
  String get testoGuidaUso;

  /// No description provided for @hoCapito.
  ///
  /// In es, this message translates to:
  /// **'he entendido'**
  String get hoCapito;

  /// No description provided for @citaCreataInApp.
  ///
  /// In es, this message translates to:
  /// **'creada desde la app'**
  String get citaCreataInApp;

  /// No description provided for @contattiSelezionati.
  ///
  /// In es, this message translates to:
  /// **'contactos selecionados'**
  String get contattiSelezionati;

  /// No description provided for @erroreCaricamentoContatti.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar los contactos'**
  String get erroreCaricamentoContatti;

  /// No description provided for @selezionaContatti.
  ///
  /// In es, this message translates to:
  /// **'Seleciona los contactos para el bot'**
  String get selezionaContatti;

  /// No description provided for @socialWhatsAppSconisciuti.
  ///
  /// In es, this message translates to:
  /// **'WhatsApp desconocidos'**
  String get socialWhatsAppSconisciuti;

  /// No description provided for @testoPerCrearePocheDate.
  ///
  /// In es, this message translates to:
  /// **'Si solo necesitas crear una fecha'**
  String get testoPerCrearePocheDate;

  /// No description provided for @guidaToccaNelCalendarioPerLeDate.
  ///
  /// In es, this message translates to:
  /// **'Toca la fecha en la parte superior del calendario y luego toca la misma fecha en el calendario para crear los horarios'**
  String get guidaToccaNelCalendarioPerLeDate;

  /// No description provided for @testoCreareMolteDate.
  ///
  /// In es, this message translates to:
  /// **'Si necesitas crear más de una fecha'**
  String get testoCreareMolteDate;

  /// No description provided for @guidaSocialUnoTitolo.
  ///
  /// In es, this message translates to:
  /// **'Paso fundamental'**
  String get guidaSocialUnoTitolo;

  /// No description provided for @guidaSocialUno.
  ///
  /// In es, this message translates to:
  /// **'Debes seleccionar al menos una red social para permitir al bot escuchar y responder a los mensajes entrantes en tu chat. Después, si quieres desactivar la respuesta automática del bot, toca el botón verde arriba a la izquierda'**
  String get guidaSocialUno;

  /// No description provided for @guidaSocialDueTitolo.
  ///
  /// In es, this message translates to:
  /// **'WhatsApp Contactos'**
  String get guidaSocialDueTitolo;

  /// No description provided for @guidaSocialDue.
  ///
  /// In es, this message translates to:
  /// **'Si seleccionas «Contactos de WhatsApp», debes seleccionar al menos un contacto que ya tengas en tu dispositivo'**
  String get guidaSocialDue;

  /// No description provided for @guidaSocialTreTitolo.
  ///
  /// In es, this message translates to:
  /// **'WhatsApp Números desconocidos'**
  String get guidaSocialTreTitolo;

  /// No description provided for @guidaSocialTre.
  ///
  /// In es, this message translates to:
  /// **'Si seleccionas «Números desconocidos» de WhatsApp, permitirás que el bot responda a los números que no estén registrados en tu dispositivo. Además de los números desconocidos, si quieres que el bot también responda a algunos o a todos los contactos de tu agenda, debes seleccionarlos pulsando el botón «Contactos de WhatsApp».'**
  String get guidaSocialTre;

  /// No description provided for @guidaSocialQuattroTitolo.
  ///
  /// In es, this message translates to:
  /// **'Puedes seleccionar ambos'**
  String get guidaSocialQuattroTitolo;

  /// No description provided for @guidaSocialQuattro.
  ///
  /// In es, this message translates to:
  /// **'Entonces nota: Puedes seleccionar tanto «Contactos de WhatsApp» como «Números desconocidos de WhatsApp». De esta forma, el bot podrá responder en tu WhatsApp tanto a números desconocidos como a los contactos que hayas seleccionado'**
  String get guidaSocialQuattro;

  /// No description provided for @guidaCreareMolteDate.
  ///
  /// In es, this message translates to:
  /// **'Toca el botón «Crear varias fechas» o continúa seleccionando fechas en el calendario y luego toca el botón «Crear horarios» para facilitar la creación de la agenda'**
  String get guidaCreareMolteDate;

  /// No description provided for @guidaCancellaDataTitolo.
  ///
  /// In es, this message translates to:
  /// **'Eliminar las fechas'**
  String get guidaCancellaDataTitolo;

  /// No description provided for @guidaCancellaData.
  ///
  /// In es, this message translates to:
  /// **'Para eliminar una fecha, debes presionar la fecha en el calendario durante dos segundos'**
  String get guidaCancellaData;

  /// No description provided for @inAttesaLista.
  ///
  /// In es, this message translates to:
  /// **'Esperando la lista...'**
  String get inAttesaLista;

  /// No description provided for @listaNonInviata.
  ///
  /// In es, this message translates to:
  /// **'El organizador aún no ha pulsado el botón en la app «compartir participantes» para enviarte la lista de participantes del evento en tu WhatsApp, Drive o Gmail.'**
  String get listaNonInviata;

  /// No description provided for @cliccaSulMessaggio.
  ///
  /// In es, this message translates to:
  /// **'Una vez que el organizador lo hará, haces clic en el mensaje recibido en tu WhatsApp, Drive o Gmaily y Reserve Bot se abrirá automáticamente con la lista completa.'**
  String get cliccaSulMessaggio;

  /// No description provided for @digitaCodiceNome.
  ///
  /// In es, this message translates to:
  /// **'Cuando llegará la lista, ingresas el código o el nombre del participante en la interfaz de usuario que aparecerá: ya verás sus datos y podrá marcar su llegada, agilizando así su entrada al evento.'**
  String get digitaCodiceNome;

  /// No description provided for @testoIlPasoApaso.
  ///
  /// In es, this message translates to:
  /// **'Nuestro paso a paso'**
  String get testoIlPasoApaso;

  /// No description provided for @guidaDelPasoApaso.
  ///
  /// In es, this message translates to:
  /// **'Solo la primera vez serás guiado en un paso a paso, posteriormente en cada pantalla deberás tocar el icono con este símbolo : ❓ para volver a ver la guía de uso'**
  String get guidaDelPasoApaso;

  /// No description provided for @guidaOrariUnaApiuDate.
  ///
  /// In es, this message translates to:
  /// **'En la parte inferior toca una o más fechas para añadirles los horarios recién creados. Una vez finalizada la selección de las fechas, toca el botón guardar. Repite este procedimiento hasta que todas las fechas tengan horarios'**
  String get guidaOrariUnaApiuDate;

  /// No description provided for @testoCreaOrariLavoro.
  ///
  /// In es, this message translates to:
  /// **'Crea múltiples horarios '**
  String get testoCreaOrariLavoro;

  /// No description provided for @guidaAlteranativaMoltiOrari.
  ///
  /// In es, this message translates to:
  /// **'Esta es una alternativa veloz para crear múltiples horarios con pocos clics, toca el botón «Crear múltiples horarios»'**
  String get guidaAlteranativaMoltiOrari;

  /// No description provided for @strumentiInAiuto.
  ///
  /// In es, this message translates to:
  /// **'Herramientas de ayuda'**
  String get strumentiInAiuto;

  /// No description provided for @guidaFiltraDate.
  ///
  /// In es, this message translates to:
  /// **'Si tocas un día de la semana (ej. lunes) se seleccionarán todas las fechas con ese día. Además hay un botón para filtrar solo las fechas sin horarios, y también hay una casilla para filtrar libremente... Además si quieres volver a ver esta guía toca este símbolo ❓'**
  String get guidaFiltraDate;

  /// No description provided for @deselezionareTuttiConttat.
  ///
  /// In es, this message translates to:
  /// **'Deselecc. todos'**
  String get deselezionareTuttiConttat;

  /// No description provided for @selezionareTuttiConttat.
  ///
  /// In es, this message translates to:
  /// **'Selec. todos'**
  String get selezionareTuttiConttat;

  /// No description provided for @testoAltreDate.
  ///
  /// In es, this message translates to:
  /// **'Otros chats2'**
  String get testoAltreDate;

  /// No description provided for @numeriNonPresentiWhatsapp.
  ///
  /// In es, this message translates to:
  /// **'No agendados'**
  String get numeriNonPresentiWhatsapp;

  /// No description provided for @numeriNonPresentiWhatsappDos.
  ///
  /// In es, this message translates to:
  /// **'en WhatsApp.'**
  String get numeriNonPresentiWhatsappDos;

  /// No description provided for @numeriNonInRubrica.
  ///
  /// In es, this message translates to:
  /// **'Números no registrados en el teléfono'**
  String get numeriNonInRubrica;

  /// No description provided for @testoIlBotRispondera.
  ///
  /// In es, this message translates to:
  /// **'El bot responderá'**
  String get testoIlBotRispondera;

  /// No description provided for @testoBottonContatti.
  ///
  /// In es, this message translates to:
  /// **'Contactos'**
  String get testoBottonContatti;

  /// No description provided for @testoQuandoIlBotSaraAttivo.
  ///
  /// In es, this message translates to:
  /// **'El bot responderá a la plataforma de mensajería'**
  String get testoQuandoIlBotSaraAttivo;

  /// No description provided for @testoSelezionato.
  ///
  /// In es, this message translates to:
  /// **'seleccionado'**
  String get testoSelezionato;

  /// No description provided for @testoContatti.
  ///
  /// In es, this message translates to:
  /// **'contactos'**
  String get testoContatti;

  /// No description provided for @testoNumSconosciuti.
  ///
  /// In es, this message translates to:
  /// **'num. desconocidos'**
  String get testoNumSconosciuti;

  /// No description provided for @nessunaEsssecuzioneEsseguita.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos una red social'**
  String get nessunaEsssecuzioneEsseguita;

  /// No description provided for @testoSalvandoModifiche.
  ///
  /// In es, this message translates to:
  /// **'Guardando modificaciones'**
  String get testoSalvandoModifiche;

  /// No description provided for @testoCaricando.
  ///
  /// In es, this message translates to:
  /// **'Cargando'**
  String get testoCaricando;

  /// No description provided for @testoMessagioStreamUno.
  ///
  /// In es, this message translates to:
  /// **'Abriendo base de datos'**
  String get testoMessagioStreamUno;

  /// No description provided for @testoMessagioStreamDos.
  ///
  /// In es, this message translates to:
  /// **'Espera dos segundos'**
  String get testoMessagioStreamDos;

  /// No description provided for @testoMessagioStreamTres.
  ///
  /// In es, this message translates to:
  /// **'Finaliza'**
  String get testoMessagioStreamTres;

  /// No description provided for @eliminaDateVuote.
  ///
  /// In es, this message translates to:
  /// **'elimina fechas vacías'**
  String get eliminaDateVuote;

  /// No description provided for @aggiornaOra.
  ///
  /// In es, this message translates to:
  /// **'Actualiza'**
  String get aggiornaOra;

  /// No description provided for @aggiornaOraTesto.
  ///
  /// In es, this message translates to:
  /// **'Está disponible una nueva versión del app. para mejorar tu experiencia. Quieres hacer la actualización indispensable?'**
  String get aggiornaOraTesto;

  /// No description provided for @aggiornaOraTitolo.
  ///
  /// In es, this message translates to:
  /// **'Actualización disponible'**
  String get aggiornaOraTitolo;

  /// No description provided for @perNome.
  ///
  /// In es, this message translates to:
  /// **'por nombre'**
  String get perNome;

  /// No description provided for @perId.
  ///
  /// In es, this message translates to:
  /// **'por id'**
  String get perId;

  /// No description provided for @ospitiMassimo.
  ///
  /// In es, this message translates to:
  /// **'máximo de acompañantes:'**
  String get ospitiMassimo;

  /// No description provided for @organizzatoreOCollaboratore.
  ///
  /// In es, this message translates to:
  /// **'Si eres RRPP, organizador o promotor del evento, toca el botón «Crear eventos». Si eres un colaborador que recibirá a los asistentes en la entrada, toca el botón «Día del evento».'**
  String get organizzatoreOCollaboratore;

  /// No description provided for @organizzatore.
  ///
  /// In es, this message translates to:
  /// **'Crea eventos'**
  String get organizzatore;

  /// No description provided for @collaboratore.
  ///
  /// In es, this message translates to:
  /// **'Día del evento'**
  String get collaboratore;

  /// No description provided for @senzaServiziDipendentiTitolo.
  ///
  /// In es, this message translates to:
  /// **'Sin servicios ni empleados'**
  String get senzaServiziDipendentiTitolo;

  /// No description provided for @senzaServiziDipendentiTesto.
  ///
  /// In es, this message translates to:
  /// **'Por el momento, esta categoría «Tiendas»  aún no ha implementado la funcionalidad para programar citas en función de los servicios que ofrece tu tienda y, actualmente, todas las citas se guardan en la agenda de una sola persona (el propietario).'**
  String get senzaServiziDipendentiTesto;

  /// No description provided for @prossimamenteTitolo.
  ///
  /// In es, this message translates to:
  /// **'Proximamente'**
  String get prossimamenteTitolo;

  /// No description provided for @prossimamenteTesto.
  ///
  /// In es, this message translates to:
  /// **'En futuras actualizaciones, esta categoría «Tiendas» permitirá a cada empleado tener su propia agenda de citas en función de sus turnos de trabajo y los servicios que realiza.'**
  String get prossimamenteTesto;

  /// No description provided for @botAttivato.
  ///
  /// In es, this message translates to:
  /// **'El bot será activado y responderá a las notificaciones (mensajes en tus chats) según tu configuración, solo a los números de teléfono móvil o contactos que has elegido'**
  String get botAttivato;

  /// No description provided for @botDisattivato.
  ///
  /// In es, this message translates to:
  /// **'El bot será desactivado y no responderá a ninguna notificación ni mensaje en tus chats.'**
  String get botDisattivato;

  /// No description provided for @batteriaNonOttimizzata.
  ///
  /// In es, this message translates to:
  /// **'En algunos modelos de teléfono móvil, «Reserve bot» podria funcionar mal o no funcionar en absoluto y podria no responder a las notificaciones (mensajes), especialmente cuando la pantalla del teléfono está apagada (negra, pantalla de bloqueo). Intente configurar la batería en modo no optimizado. El consumo de batería será mínimo porque solo necesita permitir que «Reserve bot» se active durante una fracción de segundo para responder al mensaje. En la siguiente pantalla, busque «Reserve bot» en todas las aplicaciones (interactuando con la interfaz de usuario) y otorgue el permiso.'**
  String get batteriaNonOttimizzata;

  /// No description provided for @noNotificaPersistente.
  ///
  /// In es, this message translates to:
  /// **'No tienes nuestra notificación de información persistente en el barra de notificaciones. En muchos modelos de teléfonos móviles, «Reserve bot» puede funcionar de forma intermitente (ocasionalmente, de forma discontinua) o no funcionar en absoluto y no responder a algunas notificaciones (mensajes) que te llegan. En la siguiente pantalla de «Información de la aplicación» de «Reserve bot», toca «Notificaciones» y habilita «Todas las notificaciones de Reserve bot». Aunque, solo enviaremos una notificación de información persistente y ninguna otra.'**
  String get noNotificaPersistente;

  /// No description provided for @tavoli.
  ///
  /// In es, this message translates to:
  /// **'Mesas'**
  String get tavoli;

  /// No description provided for @tavoliPrenotati.
  ///
  /// In es, this message translates to:
  /// **'Mesas reservadas'**
  String get tavoliPrenotati;

  /// No description provided for @areaPrive.
  ///
  /// In es, this message translates to:
  /// **'área VIP'**
  String get areaPrive;

  /// No description provided for @comment_bot.
  ///
  /// In es, this message translates to:
  /// **'--- **************   TUTTO BOT   ******************************   ---'**
  String get comment_bot;

  /// No description provided for @comment_bot_Eventi.
  ///
  /// In es, this message translates to:
  /// **'--- ***************  BOT  EVENTI   ******************    ---'**
  String get comment_bot_Eventi;

  /// No description provided for @ciao.
  ///
  /// In es, this message translates to:
  /// **'hola'**
  String get ciao;

  /// No description provided for @scriviMessaggio.
  ///
  /// In es, this message translates to:
  /// **'Escribe un mensaje'**
  String get scriviMessaggio;

  /// No description provided for @aggiungiPartecipanti.
  ///
  /// In es, this message translates to:
  /// **'Agrega un participante'**
  String get aggiungiPartecipanti;

  /// No description provided for @testoRitentaDigitareSolo.
  ///
  /// In es, this message translates to:
  /// **'Intenta a escribir de nuevo.'**
  String get testoRitentaDigitareSolo;

  /// No description provided for @testoHaiInserito.
  ///
  /// In es, this message translates to:
  /// **'Has escrito'**
  String get testoHaiInserito;

  /// No description provided for @tavoliMassimiDisponibili.
  ///
  /// In es, this message translates to:
  /// **'Mesas máximas disponibles'**
  String get tavoliMassimiDisponibili;

  /// No description provided for @testoQualleIngreso.
  ///
  /// In es, this message translates to:
  /// **'Debes escribir el número 1 o 2. Inténtelo de nuevo.'**
  String get testoQualleIngreso;

  /// No description provided for @testoDisponibiliSolo.
  ///
  /// In es, this message translates to:
  /// **'Disponible'**
  String get testoDisponibiliSolo;

  /// No description provided for @quantiTavoliPista.
  ///
  /// In es, this message translates to:
  /// **'¿Cuántas mesas para la zona de la pista (standard) desea reservar?'**
  String get quantiTavoliPista;

  /// No description provided for @qualleIngresoAccedere.
  ///
  /// In es, this message translates to:
  /// **'¿A cuál entrada quieres acceder?'**
  String get qualleIngresoAccedere;

  /// No description provided for @costoSolo.
  ///
  /// In es, this message translates to:
  /// **'costo'**
  String get costoSolo;

  /// No description provided for @tavoliDisponibili.
  ///
  /// In es, this message translates to:
  /// **'Mesas (entrada standard) disponibles'**
  String get tavoliDisponibili;

  /// No description provided for @nienteEventi.
  ///
  /// In es, this message translates to:
  /// **'Actualmente no hay eventos programados. Por favor, contáctenos pronto por este medio o síganos en redes sociales, donde publicaremos los próximos eventos. Gracias.'**
  String get nienteEventi;

  /// No description provided for @durataEvento.
  ///
  /// In es, this message translates to:
  /// **'El evento durará'**
  String get durataEvento;

  /// No description provided for @giorni.
  ///
  /// In es, this message translates to:
  /// **'días'**
  String get giorni;

  /// No description provided for @perEvento.
  ///
  /// In es, this message translates to:
  /// **'Para el evento'**
  String get perEvento;

  /// No description provided for @sceltoEvento.
  ///
  /// In es, this message translates to:
  /// **'Has elegido el evento'**
  String get sceltoEvento;

  /// No description provided for @situatoIn.
  ///
  /// In es, this message translates to:
  /// **'ubicado en'**
  String get situatoIn;

  /// No description provided for @dataEventoe.
  ///
  /// In es, this message translates to:
  /// **'la fecha del evento es'**
  String get dataEventoe;

  /// No description provided for @dalleore.
  ///
  /// In es, this message translates to:
  /// **'desde horas'**
  String get dalleore;

  /// No description provided for @terminaInData.
  ///
  /// In es, this message translates to:
  /// **'el evento finaliza en la fecha'**
  String get terminaInData;

  /// No description provided for @quantiOspitiEvento.
  ///
  /// In es, this message translates to:
  /// **'¿Asistirás al evento solo o acompañado? Debes indicar cuántas personas te acompañarán. El número máximo de acompañantes es de'**
  String get quantiOspitiEvento;

  /// No description provided for @partecipazioneSingola.
  ///
  /// In es, this message translates to:
  /// **'Ten en cuenta que esta reserva es para un solo participante, por lo que no podrás ir acompañado/a. '**
  String get partecipazioneSingola;

  /// No description provided for @seItuoiConoscenti.
  ///
  /// In es, this message translates to:
  /// **'Si tus amigos desean asistir al evento, deberán reservar su participación por su cuenta utilizando el mismo método. '**
  String get seItuoiConoscenti;

  /// No description provided for @numeroIllimitatoPersone.
  ///
  /// In es, this message translates to:
  /// **'Te informamos que puedes asistir al evento acompañado/a de un número ilimitado de personas.'**
  String get numeroIllimitatoPersone;

  /// No description provided for @piudiUnEvento.
  ///
  /// In es, this message translates to:
  /// **'Hay más de un evento en el calendario, introduce el número que aparece a la izquierda del evento. Estos son nuestros eventos:'**
  String get piudiUnEvento;

  /// No description provided for @evento.
  ///
  /// In es, this message translates to:
  /// **'Evento'**
  String get evento;

  /// No description provided for @descrizioneAggiuntiva.
  ///
  /// In es, this message translates to:
  /// **'información adicional'**
  String get descrizioneAggiuntiva;

  /// No description provided for @noDescrizione.
  ///
  /// In es, this message translates to:
  /// **'no se ha añadido ninguna información adicional.'**
  String get noDescrizione;

  /// No description provided for @eventiConDescrizioni.
  ///
  /// In es, this message translates to:
  /// **'Estos son nuestros eventos con sus descripciones:'**
  String get eventiConDescrizioni;

  /// No description provided for @noPartecipazioni.
  ///
  /// In es, this message translates to:
  /// **'No encontramos registros de tu asistencia a eventos con este contacto'**
  String get noPartecipazioni;

  /// No description provided for @noAltrePartecipazioni.
  ///
  /// In es, this message translates to:
  /// **'No tenemos constancia de que vayas a asistir a ningún otro evento con tu contacto.'**
  String get noAltrePartecipazioni;

  /// No description provided for @altrePartecipazioni.
  ///
  /// In es, this message translates to:
  /// **'Tenemos constancia que asistirás a otros eventos'**
  String get altrePartecipazioni;

  /// No description provided for @controllaModificheEvento.
  ///
  /// In es, this message translates to:
  /// **'En esta sección encontrarás los cambios realizados en el evento a lo largo de los días; te recomendamos consultar esta sección con frecuencia.'**
  String get controllaModificheEvento;

  /// No description provided for @noModificheEvento.
  ///
  /// In es, this message translates to:
  /// **'Actualmente no hay cambios para este evento.'**
  String get noModificheEvento;

  /// No description provided for @modificheSono.
  ///
  /// In es, this message translates to:
  /// **'Los cambios para este evento son:'**
  String get modificheSono;

  /// No description provided for @menuModificheEvento.
  ///
  /// In es, this message translates to:
  /// **'5. 👈 Cambios en el evento'**
  String get menuModificheEvento;

  /// No description provided for @quindi.
  ///
  /// In es, this message translates to:
  /// **'Por lo tanto'**
  String get quindi;

  /// No description provided for @inseritoNellaLista.
  ///
  /// In es, this message translates to:
  /// **'has sido añadido/a a la lista de participantes del evento'**
  String get inseritoNellaLista;

  /// No description provided for @potraiDisdire.
  ///
  /// In es, this message translates to:
  /// **'Puedes consultar o cancelar tu participación accediendo al menú principal de este chat. Si lo deseas, puedes hacerlo ahora mismo pulsando la tecla «P». En el menú principal también podrás consultar cualquier cambio de última hora que se produzca en el evento. Gracias.'**
  String get potraiDisdire;

  /// No description provided for @eventoGiaPresente.
  ///
  /// In es, this message translates to:
  /// **'❎​ ERROR❗​ Tu contacto ya se encuentra en la lista de participantes de este evento.'**
  String get eventoGiaPresente;

  /// No description provided for @limiteNomeCaratteri.
  ///
  /// In es, this message translates to:
  /// **'😞 El nombre no puede tener menos de 4 caracteres ni más de 20. Inténtalo de nuevo ⚠️'**
  String get limiteNomeCaratteri;

  /// No description provided for @personeMassimoConsentito.
  ///
  /// In es, this message translates to:
  /// **'El número máximo de personas permitidas que pueden venir contigo es'**
  String get personeMassimoConsentito;

  /// No description provided for @inseritoIlNumero.
  ///
  /// In es, this message translates to:
  /// **'En su lugar, ingresaste el número'**
  String get inseritoIlNumero;

  /// No description provided for @ritentaADigitare.
  ///
  /// In es, this message translates to:
  /// **'¡Intenta escribir de nuevo!'**
  String get ritentaADigitare;

  /// No description provided for @parteciperaiConAltre.
  ///
  /// In es, this message translates to:
  /// **'Hemos ingresado que asistirás al evento con '**
  String get parteciperaiConAltre;

  /// No description provided for @personeSolo.
  ///
  /// In es, this message translates to:
  /// **'personas'**
  String get personeSolo;

  /// No description provided for @personaSolo.
  ///
  /// In es, this message translates to:
  /// **'persona'**
  String get personaSolo;

  /// No description provided for @tavoloSolo.
  ///
  /// In es, this message translates to:
  /// **'mesa'**
  String get tavoloSolo;

  /// No description provided for @tavoliSolo.
  ///
  /// In es, this message translates to:
  /// **'mesas'**
  String get tavoliSolo;

  /// No description provided for @digitaNumeroDa.
  ///
  /// In es, this message translates to:
  /// **'Ingrese un número del 0 al'**
  String get digitaNumeroDa;

  /// No description provided for @haiSceltoPrive.
  ///
  /// In es, this message translates to:
  /// **'Has elegido el Area VIP, precio'**
  String get haiSceltoPrive;

  /// No description provided for @informazioniSolo.
  ///
  /// In es, this message translates to:
  /// **'información'**
  String get informazioniSolo;

  /// No description provided for @haiSceltoStandard.
  ///
  /// In es, this message translates to:
  /// **'Has elegido la entrada standard, precio'**
  String get haiSceltoStandard;

  /// No description provided for @nonPrenotatoTavoli.
  ///
  /// In es, this message translates to:
  /// **'No has reservado mesas'**
  String get nonPrenotatoTavoli;

  /// No description provided for @abbiamoInserito.
  ///
  /// In es, this message translates to:
  /// **'Hemos guardado que'**
  String get abbiamoInserito;

  /// No description provided for @haiPrenotato.
  ///
  /// In es, this message translates to:
  /// **'has reservado'**
  String get haiPrenotato;

  /// No description provided for @costoPerTavolo.
  ///
  /// In es, this message translates to:
  /// **'el costo para cada mesa es de'**
  String get costoPerTavolo;

  /// No description provided for @informatoAccompagnato.
  ///
  /// In es, this message translates to:
  /// **'y nos has informado que estarás acompañado/a por'**
  String get informatoAccompagnato;

  /// No description provided for @nostroEvento.
  ///
  /// In es, this message translates to:
  /// **'nuestro evento'**
  String get nostroEvento;

  /// No description provided for @adessoDigitaNome.
  ///
  /// In es, this message translates to:
  /// **'​Ahora, para completar la reserva de tu participación en nuestro evento, ingresa tu nombre'**
  String get adessoDigitaNome;

  /// No description provided for @eventiDisponibili.
  ///
  /// In es, this message translates to:
  /// **'Los eventos disponibles son'**
  String get eventiDisponibili;

  /// No description provided for @tuaPartecipazione.
  ///
  /// In es, this message translates to:
  /// **'tu participación'**
  String get tuaPartecipazione;

  /// No description provided for @tuePartecipazioni.
  ///
  /// In es, this message translates to:
  /// **'tus participaciones'**
  String get tuePartecipazioni;

  /// No description provided for @perCancellare.
  ///
  /// In es, this message translates to:
  /// **'Para eliminar'**
  String get perCancellare;

  /// No description provided for @scrivereIlNumero.
  ///
  /// In es, this message translates to:
  /// **'tienes que escribir el número que se encuentra al lado del evento.'**
  String get scrivereIlNumero;

  /// No description provided for @parteciperaiEvento.
  ///
  /// In es, this message translates to:
  /// **'participarás en el evento'**
  String get parteciperaiEvento;

  /// No description provided for @cancellarePartecipazione.
  ///
  /// In es, this message translates to:
  /// **'para cancelar tu participación en el evento'**
  String get cancellarePartecipazione;

  /// No description provided for @stataCancellataPartecipazione.
  ///
  /// In es, this message translates to:
  /// **'ha sido cancelada tu participación en el evento'**
  String get stataCancellataPartecipazione;

  /// No description provided for @partecipazioniAiNostriEventi.
  ///
  /// In es, this message translates to:
  /// **'Las participaciones en nuestros eventos con tu contacto son'**
  String get partecipazioniAiNostriEventi;

  /// No description provided for @mostraCodiceUtente.
  ///
  /// In es, this message translates to:
  /// **'IMPORTANTE❗​ Muestra este código en la entrada del evento.'**
  String get mostraCodiceUtente;

  /// No description provided for @ore.
  ///
  /// In es, this message translates to:
  /// **'horas'**
  String get ore;

  /// No description provided for @problemaNonPrevisto.
  ///
  /// In es, this message translates to:
  /// **'Hemos tenido un problema no contemplado, saliste del chat con el bot. Si quieres volver, escríbenos de nuevo en este chat. Si el problema persiste, por favor, contáctanos vía email : autoreservebot@gmail.com, para describirnos el problema. Gracias'**
  String get problemaNonPrevisto;

  /// No description provided for @errore.
  ///
  /// In es, this message translates to:
  /// **'Has escrito un dato incorrecto 😔 mira las opciones anteriores e inténtalo de nuevo 👍'**
  String get errore;

  /// No description provided for @primoMessaggioEventi.
  ///
  /// In es, this message translates to:
  /// **'Para participar en el evento, escribe la siguiente palabra ➡️     bot    👈'**
  String get primoMessaggioEventi;

  /// No description provided for @primoMessaggio.
  ///
  /// In es, this message translates to:
  /// **'Para programar tu cita escribe la palabra ➡️​   bot  👈'**
  String get primoMessaggio;

  /// No description provided for @cheCategoria.
  ///
  /// In es, this message translates to:
  /// **'¿Qué categoría eliges?\n\n'**
  String get cheCategoria;

  /// No description provided for @primoMenu.
  ///
  /// In es, this message translates to:
  /// **'\n1. 👈 Reservar una cita\n2. 👈 Ver tus reservas\n3. 👈 Cancelar tu cita\n\n'**
  String get primoMenu;

  /// No description provided for @primoMenuEvento.
  ///
  /// In es, this message translates to:
  /// **'\n1. 👈 Asiste al evento\n2. 👈 Consulta tu participación\n3. 👈 Cancela tu participación\n'**
  String get primoMenuEvento;

  /// No description provided for @descrizioneEvento.
  ///
  /// In es, this message translates to:
  /// **'4. 👈 Descripción del evento'**
  String get descrizioneEvento;

  /// No description provided for @digitaScelta.
  ///
  /// In es, this message translates to:
  /// **'escribe el número a la izquierda, al lado de tu elección:\n'**
  String get digitaScelta;

  /// No description provided for @dammiNome.
  ///
  /// In es, this message translates to:
  /// **'Confirmamos que la cita se ha programado correctamente. Puedes ver todas tus citas en el menú de inicio en: Ver tus reservas. \nGracias por contactarnos.'**
  String get dammiNome;

  /// No description provided for @menuIniziale.
  ///
  /// In es, this message translates to:
  /// **'P. ⬅️ Menú de inicio\n'**
  String get menuIniziale;

  /// No description provided for @esciDallaChat.
  ///
  /// In es, this message translates to:
  /// **'Z. ​​​​⬅️ Salir del chat ❌\n'**
  String get esciDallaChat;

  /// No description provided for @esciDallaChatEvento.
  ///
  /// In es, this message translates to:
  /// **'\n\nZ. ​​​​⬅️ Salir del chat ❌\n'**
  String get esciDallaChatEvento;

  /// No description provided for @piuDate.
  ///
  /// In es, this message translates to:
  /// **'\nX. 👈 otras fechas libres.'**
  String get piuDate;

  /// No description provided for @tornaIndietro.
  ///
  /// In es, this message translates to:
  /// **'A. ⬅️ Volver atrás\n'**
  String get tornaIndietro;

  /// No description provided for @nessunaCita.
  ///
  /// In es, this message translates to:
  /// **'No hay citas registradas con tu contacto.\n\n'**
  String get nessunaCita;

  /// No description provided for @agendamento.
  ///
  /// In es, this message translates to:
  /// **'​✅  Hemos programado la cita {specialita} para {dataScelta} a las {orarioScelto} a nombre de {nomeAppuntamento}. Gracias por contactarnos.\n\n'**
  String agendamento(
    String specialita,
    String dataScelta,
    String orarioScelto,
    String nomeAppuntamento,
  );

  /// No description provided for @giaPrenotato.
  ///
  /// In es, this message translates to:
  /// **'Lo sentimos, pero la hora que seleccionaste ya está reservada por otro usuario. Por favor, elige otra hora, gracias.'**
  String get giaPrenotato;

  /// No description provided for @digitaNumeroperDate.
  ///
  /// In es, this message translates to:
  /// **'Para reservar una cita, escribe el número que se encuentra al lado de las fechas, para la categoría : '**
  String get digitaNumeroperDate;

  /// No description provided for @digitiNumeroPerOrari.
  ///
  /// In es, this message translates to:
  /// **'Para agendar una cita para el {dataScelta}, escribe el número que se encuentra al lado del horario:\n\n'**
  String digitiNumeroPerOrari(String dataScelta);

  /// No description provided for @saluto.
  ///
  /// In es, this message translates to:
  /// **'Saliste del chat. Gracias por contactarnos, hasta luego'**
  String get saluto;

  /// No description provided for @digitaDa1A.
  ///
  /// In es, this message translates to:
  /// **'Debes introducir un número del 1 al '**
  String get digitaDa1A;

  /// No description provided for @senzaLettere.
  ///
  /// In es, this message translates to:
  /// **'sin introducir letras'**
  String get senzaLettere;

  /// No description provided for @digitaPerFascieOrarie.
  ///
  /// In es, this message translates to:
  /// **'Para agendar una cita {specialita} para el {dataScelta}, escribe el número que se encuentra al lado de las franjas horarias: \n\n'**
  String digitaPerFascieOrarie(String specialita, String dataScelta);

  /// No description provided for @orariTuttiPrenotati.
  ///
  /// In es, this message translates to:
  /// **'Lamentablemente, no hay horarios disponibles para la fecha {dataScelta}, todos los horarios ya están reservados.\n'**
  String orariTuttiPrenotati(String dataScelta);

  /// No description provided for @digitaNomeCita.
  ///
  /// In es, this message translates to:
  /// **'Para confirmar la reserva, debes indicar el nombre de la persona que se presentará a la cita {specialita} para el {dataScelta} a las {orarioScelto}. Escribe el nombre, gracias\n\n'**
  String digitaNomeCita(
    String specialita,
    String dataScelta,
    String orarioScelto,
  );

  /// No description provided for @dalle.
  ///
  /// In es, this message translates to:
  /// **'desde'**
  String get dalle;

  /// No description provided for @alle.
  ///
  /// In es, this message translates to:
  /// **'hasta'**
  String get alle;

  /// No description provided for @aNomeDi.
  ///
  /// In es, this message translates to:
  /// **'a nombre de'**
  String get aNomeDi;

  /// No description provided for @per.
  ///
  /// In es, this message translates to:
  /// **'para'**
  String get per;

  /// No description provided for @alleOre.
  ///
  /// In es, this message translates to:
  /// **'a las'**
  String get alleOre;

  /// No description provided for @perCancellareCita.
  ///
  /// In es, this message translates to:
  /// **'para cancelar su cita'**
  String get perCancellareCita;

  /// No description provided for @digita.
  ///
  /// In es, this message translates to:
  /// **'ingresa'**
  String get digita;

  /// No description provided for @eStatoCancellatoCita.
  ///
  /// In es, this message translates to:
  /// **'La cita ha sido cancelada: \n'**
  String get eStatoCancellatoCita;

  /// No description provided for @linea.
  ///
  /// In es, this message translates to:
  /// **'​➖​​➖​​➖​​➖​​➖​​➖​​➖'**
  String get linea;

  /// No description provided for @citasRimasti.
  ///
  /// In es, this message translates to:
  /// **'Las citas para tu contacto son:'**
  String get citasRimasti;

  /// No description provided for @noCitas.
  ///
  /// In es, this message translates to:
  /// **'\nNo hay citas registradas con tu contacto\n'**
  String get noCitas;

  /// No description provided for @comment_pdfFile.
  ///
  /// In es, this message translates to:
  /// **'--- STRINGHE DELLA UI ---'**
  String get comment_pdfFile;

  /// No description provided for @fileName.
  ///
  /// In es, this message translates to:
  /// **'ListaDeReservas'**
  String get fileName;

  /// No description provided for @tituloPdf.
  ///
  /// In es, this message translates to:
  /// **'REPORTE DE CITAS AGENDADAS'**
  String get tituloPdf;

  /// No description provided for @subtituloPdf.
  ///
  /// In es, this message translates to:
  /// **'Documento generado el: '**
  String get subtituloPdf;

  /// No description provided for @testoNomeHeaderPdf.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get testoNomeHeaderPdf;

  /// No description provided for @testoDataHeaderPdf.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get testoDataHeaderPdf;

  /// No description provided for @testoOraHeaderPdf.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get testoOraHeaderPdf;

  /// No description provided for @testoFinalPage.
  ///
  /// In es, this message translates to:
  /// **'Conserve este documento.'**
  String get testoFinalPage;

  /// No description provided for @testoTerminiCondizioni.
  ///
  /// In es, this message translates to:
  /// **'Términos y condiciones'**
  String get testoTerminiCondizioni;

  /// No description provided for @testoAcettareTermini.
  ///
  /// In es, this message translates to:
  /// **'Para usar la aplicación «Reserve Bot», debes leer y aceptar la Privacy policy y los Términos y condiciones.'**
  String get testoAcettareTermini;

  /// No description provided for @testoBottonNascondiTesto.
  ///
  /// In es, this message translates to:
  /// **'Ocultar texto'**
  String get testoBottonNascondiTesto;

  /// No description provided for @testoBottonLeggiTutto.
  ///
  /// In es, this message translates to:
  /// **'Leer todo'**
  String get testoBottonLeggiTutto;

  /// No description provided for @testoHoLettoEaccettoTermini.
  ///
  /// In es, this message translates to:
  /// **'He leído y acepto la «Privacy policy» y los términos y condiciones'**
  String get testoHoLettoEaccettoTermini;

  /// No description provided for @testoBottoneRiffiutaEsci.
  ///
  /// In es, this message translates to:
  /// **'Rechazar y salir'**
  String get testoBottoneRiffiutaEsci;

  /// No description provided for @testoBottoneAccetta.
  ///
  /// In es, this message translates to:
  /// **'ACEPTAR'**
  String get testoBottoneAccetta;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['it', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'it':
      return AppLocalizationsIt();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
