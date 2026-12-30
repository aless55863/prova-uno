// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get comment_ui => '--- STRINGHE DELLA UI ---';

  @override
  String get categorieAppuntamenti => 'Categorías de cita';

  @override
  String get botAttivo => 'Bot Activo';

  @override
  String get botinattivo => 'Bot Inactivo';

  @override
  String get scrittaCambiamenti => 'Para hacer definitivos los cambios, guarda';

  @override
  String get tabBarAgenda => 'Agenda';

  @override
  String get tabBarSocial => 'Redes Sociales';

  @override
  String get tabBarAppuntam => 'Citas';

  @override
  String get collaboratori => 'Empleados';

  @override
  String get testoCartaRappresentanti => 'Representantes';

  @override
  String get testoCartaIncontroDiLavoro => 'Reunión de trabajo';

  @override
  String get testoCartaColloquioDiLavoro => 'Entrevista de trabajo';

  @override
  String get pulsanteMoltepliciDate => 'Crear múltiples fechas';

  @override
  String get creaOrariTestoButton => 'crear horarios';

  @override
  String get myCardButtonCreaOrari => 'Crear Horarios';

  @override
  String get testoLabel => 'filtra';

  @override
  String get testoBottonCreaMoltepliciOrari => 'Crear múltiples horarios';

  @override
  String get testoBottonFiltraSenzaOrari => 'filtrar sin horarios';

  @override
  String get testoTodos => 'todos';

  @override
  String get testoLunedi => 'lunes';

  @override
  String get testoMartedi => 'martes';

  @override
  String get testoMercoledi => 'miércoles';

  @override
  String get testoGiovedi => 'jueves';

  @override
  String get testoVenerdi => 'viernes';

  @override
  String get testoSabato => 'sábado';

  @override
  String get testoDomenica => 'domingo';

  @override
  String get testoSenzaOrari => 'Sin horarios';

  @override
  String get creaOrariSingolarmente => 'Crear horarios individualmente';

  @override
  String get guidaCreaListaOrari =>
      'En la parte superior, crea el horario y luego toca el botón añadir, repite esta acción para crear tu lista de horarios.';

  @override
  String get giorniFestiviCancellatiDate =>
      'Elige los días festivos o no laborables, que serán excluidos en el paso siguiente, para la creación de las fechas';

  @override
  String get testoAllaFineSoloPerSocial =>
      'Esta aplicación (Reserve bot) es un producto independiente y no está de ninguna manera afiliado, soportado o patrocinado por WhatsApp u otras plataformas de mensajería.';

  @override
  String get testoBottonUlteriore => 'Insertar los horarios para estas fechas';

  @override
  String get testoBottonRipristinaTutto => 'Regresar al estado inicial';

  @override
  String get testoBottonEliminaTutto => 'Eliminar todo';

  @override
  String get testoBottonCancellaDate => 'Borrar todas las fechas';

  @override
  String get testoBottonHome => 'Inicio';

  @override
  String get letteraL => 'L';

  @override
  String get letteraMa => 'M';

  @override
  String get letteraMe => 'M';

  @override
  String get letteraG => 'J';

  @override
  String get letteraV => 'V';

  @override
  String get letteraS => 'S';

  @override
  String get letteraD => 'D';

  @override
  String get testoBottonIndietro => 'Volver Atrás';

  @override
  String get testoBottonAvanti => 'Siguiente';

  @override
  String get salvaButton => 'guardar';

  @override
  String get dataInizio => 'fecha de inicio';

  @override
  String get dataFine => 'fecha de fin';

  @override
  String get selezIntervallo => 'Selecciona rango';

  @override
  String get testoBottonCondividiAppuntam => 'Compartir cita';

  @override
  String get testoBottonNo => 'No';

  @override
  String get testoBottonOk => 'Ok';

  @override
  String get testoBottonConcedi => 'Aceptar';

  @override
  String get testoBottonContinua => 'Continuar';

  @override
  String get testoStatoIniziale => 'Estado inicial';

  @override
  String get testoBottonSostituisci => 'Reemplazar';

  @override
  String get testoBottonAggiungi => 'Añadir';

  @override
  String get testoBottonCancella => 'Borrar';

  @override
  String get testoBottonElimina => 'Eliminar';

  @override
  String get testoBottonEsci => 'Salir';

  @override
  String get testoAvviso => 'Aviso';

  @override
  String get illimitati => 'ilimitado';

  @override
  String get campiObbligatori =>
      'Los siguientes campos están vacíos pero son obligatorios, ';

  @override
  String vuoiEliminareEvento(
    Object elemento1,
    Object elemento2,
    Object elemento3,
  ) {
    return '¿Desea eliminar el título del evento $elemento1, con fecha de inicio $elemento2 y fecha de finalización: $elemento3?';
  }

  @override
  String vuoiEliminarePartecipante(Object elemento1, Object elemento2) {
    return '¿Desea eliminar al participante $elemento1 del evento con título «$elemento2»?';
  }

  @override
  String get nonPartecipanti =>
      '¡Aún no hay participantes para este evento!\n Una vez que haya participantes, puede compartirlos por WhatsApp seleccionando una de estas opciones: ';

  @override
  String get nonPartecipantiSolo =>
      'Todavía no hay participantes para este evento.';

  @override
  String get titoloEvento => 'Ingrese el título (necesario)';

  @override
  String get titoloCondividiPartecipante => 'Compartir participantes';

  @override
  String get partecipantiSolo => 'Participantes';

  @override
  String get condividiPartecipanti =>
      'La función compartirá la lista de participantes con el colaborador en la entrada del evento. Este último deberá tener instalada nuestra aplicación «Reserve Bot» en su teléfono móvil. De esta forma, al escribir el código o el nombre del participante, podrá ver sus datos y marcar la llegada del participante al evento.';

  @override
  String get condividi => 'Compartir';

  @override
  String get condividiEvento => 'Compartir evento';

  @override
  String get testoInviaEvento => 'Enviar evento';

  @override
  String get testoInviaPartecipanti => 'Enviar participantes';

  @override
  String get titoloCondividiWhatsapp => 'Compartir participantes';

  @override
  String get testoPr => 'Pr';

  @override
  String get testoOrganizzatore => 'Organizador';

  @override
  String get testoStaffPorta => 'Staff Entrada';

  @override
  String get titoloMessaggioDiTesto => 'Mensaje de texto';

  @override
  String get descrizionePrOrganizatore =>
      'El PR envía los participantes del evento como un ARCHIVO al organizador, que verá todo desde nuestra aplicación exactamente igual que tu. Debe tener nuestra aplicación instalada.';

  @override
  String get descrizioneOrganizatoreStaff =>
      'El organizador envía el ARCHIVO, con todos los participantes recibidos por el PR al personal de la entrada, que verá todo en nuestra aplicación. Debe tener nuestra aplicación instalada';

  @override
  String get descrizionePartecipantiMessagioTesto =>
      'La lista de participantes se envía como un simple mensaje de texto, ideal para relaciones públicas independientes';

  @override
  String get titoloDatiNecessariEvento => 'Datos necesarios';

  @override
  String get descrizioneInviaEvento =>
      'Haciendo clic en \'Compartir evento\', enviará a tus PR o colaboradores a través de WhatsApp la tarjeta del evento que creó, solo si ellos ya tienen instalada esta aplicación la verán exactamente igual que tu.';

  @override
  String get testoInviaEventoDueWhatsapp =>
      'Envía la tarjeta de evento que creaste a tus PR o colaboradores.\nSolo si ya tienen instalada esta aplicación la verán exactamente igual que tú. ¿Desde qué WhatsApp quieres enviar el evento creado?';

  @override
  String get descrizioneCondivideListaPartecipantiFile =>
      'Comparte la lista de participantes del evento al staff a la entrada como File';

  @override
  String get descrizioneCondivideListaPartecipantiTesto =>
      'Comparte la lista de participantes del evento como simple mensaje de texto';

  @override
  String get mettiNickName =>
      'Introduce tu apodo, será visible para el organizador para cada participante, sin el número de móvil del participante.';

  @override
  String get descrizioneCondividiWhatsapp =>
      'Haz clic en la opción para compartir los participantes del evento por WhatsApp. Como archivo o como un simple mensaje de texto.';

  @override
  String get messagioAppsWhatsAppVuote =>
      'No se encontró ninguna versión de WhatsApp en su dispositivo.';

  @override
  String get datiNecessariEvento =>
      'Los datos necesarios del evento se comunicarán por defecto a quienes te contacten en tu chat, junto con las fechas y horarios de inicio y fin del evento. Si dejas la opción «invitados adicionales» en 0, se le informará al participante que no podrá venir acompañado de otras personas.';

  @override
  String get salvaPrimaEvento =>
      'Debes antes guardar el evento y luego podrás compartirlo';

  @override
  String get titoloDatiOpzionaliEvento => 'información opcional';

  @override
  String get datiOpzionaliEvento =>
      'Los datos opcionales, como «información adicional» y «añadir cambios», si se introducen, serán comunicados por el bot a los participantes del evento en el menú principal del chat. La opción «añadir cambios» puede ser muy útil si se desea comunicar cambios de última hora a los participantes.';

  @override
  String get eliminaTuttoEventi =>
      '¿Quieres eliminar todos los eventos? Al pulsar el botón de eliminar, también se borrarán las listas de participantes y la configuración de redes sociales. Recuerda que puedes pausar el bot (pulsando el botón verde) para que deje de responder a las notificaciones.';

  @override
  String get guidaEventiTreScreenTitolo1 => '1. Uso recomendado';

  @override
  String get guidaEventiTreScreenTesto1 =>
      'Utiliza el calendario tanto para crear eventos como para verlos; puedes pulsar los botones con los meses y hacer clic en la fecha.';

  @override
  String get guidaEventiTreScreenTitolo2 => 'Misma fecha';

  @override
  String get guidaEventiTreScreenTesto2 =>
      'Puedes crear eventos con la misma fecha de inicio, pero te recomendamos que cambies los demás parámetros.';

  @override
  String get informazioniAggiuntiveFacoltativo =>
      'Información adicional (opcional)';

  @override
  String get aggiungiLuogo => 'Agregar ubicación (necesario)';

  @override
  String get modificheEventoFacoltativo =>
      'Agregar cambios que ocurrieron después de que se creó el evento (opcional)';

  @override
  String get prezzoStandard => 'Precio';

  @override
  String get luogoEvento => 'Lugar del evento';

  @override
  String get e => 'y';

  @override
  String get ospitiIllimitati => 'Acompañantes ilimitados';

  @override
  String get ospitiAggiuntivi => 'Acompañantes adicionales';

  @override
  String get ingressoStandard => 'Entrada standard';

  @override
  String get informazioniPrive =>
      'Introduce la información para el área VIP (opcional). Por ejemplo: mesa y tres acompañantes incluidos en el precio.';

  @override
  String get donneGratis => 'Chicas gratis';

  @override
  String get quantiOspiti => 'cuántos invitados';

  @override
  String get creaEvento => 'crea evento';

  @override
  String get togliFiltro => 'quitar el filtro';

  @override
  String get erroreDiBattitura =>
      '¡Te equivocaste a escribir! Inténtalo de nuevo';

  @override
  String get caricamentoPartecipanti => 'Cargando participantes...';

  @override
  String get creaDateEvento =>
      'Crea las fechas de inicio y fin de tu evento. Pulsa dos veces la misma fecha si tu evento termina el mismo día; de lo contrario, pulsa dos fechas diferentes. Por último, pulsa Guardar en la esquina superior derecha.';

  @override
  String limiteCreazioneDate(String elemento1) {
    return 'Has superado el límite máximo para crear nuevas fechas para la categoría $elemento1';
  }

  @override
  String limiteCreazioneOrari(String elemento1) {
    return 'Has superado el límite máximo para crear nuevos horarios para la categoría $elemento1';
  }

  @override
  String testoSicuroEliminarData(String elemento1) {
    return '¿Estás seguro que deseas eliminar la fecha $elemento1?';
  }

  @override
  String dataContieneAppuntamenti(String elemento1) {
    return 'La fecha $elemento1 no puede ser eliminada porque contiene citas.';
  }

  @override
  String get testoNonPuoCreareAppuntamenti =>
      'En esta etapa no puedes crear citas, debes continuar con los siguientes pasos y luego de guardar todo, podrás crear citas';

  @override
  String get lAppNonHaPermissiNotifiche =>
      'La aplicación no tiene permisos de notificación. Para usarla, en la siguiente pantalla de Configuración, busca el nombre de la aplicación, «Reserve_bot», haz clic en ella y otorga los permisos.';

  @override
  String get testoPermissiContattiBloccati =>
      'Se han bloqueado los permisos de los contactos. No podrás seleccionar WhatsApp. Solo podrás reactivarlos manualmente en la configuración del celular.';

  @override
  String get testoNegatoPermissiContatti =>
      'Has denegado los permisos para leer los contactos, por lo que no podrás seleccionar WhatsApp';

  @override
  String get testoPermessoContatti =>
      'El bot para agendar cita en WhatsApp, necesita el permiso de los contactos, ningún dato será guardado en servidores externos. ¿Quieres continuar?';

  @override
  String get orariAllDelete =>
      '¿Quieres borrar todos los horarios que ves en la pantalla?';

  @override
  String appuntamentiEditaCancella(
    String elemento1,
    String elemento2,
    String elemento3,
  ) {
    return '¿Estás seguro de que quieres cancelar la cita de $elemento1, a las $elemento2, a nombre de $elemento3?';
  }

  @override
  String get crearePrimaGliOrari =>
      'Primero debes crear los horarios y luego podrás añadirlos a las fechas';

  @override
  String orariAddOUpdate(String dateString) {
    return 'La fecha $dateString ya tiene horarios. ¿Quieres eliminar los horarios preexistentes y reemplazarlos con los recién creados? ¿O quieres añadir los horarios recién creados a los horarios preexistentes?';
  }

  @override
  String get eliminaTutto =>
      '¿Quieres Eliminar todo? Si presionas Eliminar, se borrarán fechas, horarios, redes sociales, reservas realizadas. Te recordamos que también puedes pausar el bot de esta categoría.';

  @override
  String get checkWhatsApp =>
      'Si desmarcas se borrarán también todos los contactos que has elegido. ¿De verdad quieres borrar tus selecciones?';

  @override
  String get checkUnoSolo =>
      'Debe haber al menos una red social seleccionada para que el bot pueda responder. Te recordamos que puedes pausar todo, de esta manera la respuesta del bot no será enviada';

  @override
  String dateSenzaOrario(String dateString) {
    return 'Si quieres continuar, debes crear los horarios para las fechas: $dateString. O en la pantalla anterior, toca la X para borrar la fecha que no quieres utilizar';
  }

  @override
  String get deleteTutto =>
      '¿De verdad quieres borrar todas las fechas y los horarios?';

  @override
  String eliminaOrario(String elemento1) {
    return '¿Estás seguro de querer eliminar el horario $elemento1?';
  }

  @override
  String get dateOrariAlloStatoIniziale =>
      '¿De verdad quieres que las fechas y los horarios regresen al estado inicial, como hoy al abrir la app?';

  @override
  String get escoDeleteDate =>
      'Si presionas SALIR se perderán todos los cambios realizados, antes tienes que guardar las modificaciones que has hecho.';

  @override
  String get testoDataAppuntamento => 'Fecha';

  @override
  String get testoOrarioAppuntamento => 'Hora';

  @override
  String get testoNomeAppuntamento => 'Nombre';

  @override
  String get testoContatto => 'Contacto';

  @override
  String get testoDaCheSocial => 'Desde qué red social';

  @override
  String get testoCheAgenda => 'Qué agenda';

  @override
  String get testoSpecialita => 'Especialidad';

  @override
  String get testoDataInvioDati => 'Fecha de envío de datos';

  @override
  String get testoCreaAppuntamento => 'Crear cita';

  @override
  String get testoNomeCognome => 'nombre';

  @override
  String get testonegozioAppuntamento => 'categoría';

  @override
  String get testoDataRegistroAppuntamento => 'Fecha de registro';

  @override
  String get testoPrenotato => 'reservado';

  @override
  String get testoLibero => 'disponible';

  @override
  String get testoCreaAppunt => 'crear cita';

  @override
  String get bottonSalvaAppuntamento => 'Guardar cita';

  @override
  String get testoAppuntamentiPer => 'Citas para';

  @override
  String get testoCondividiLista => 'Compartir lista';

  @override
  String get testoNonCiSonoAppuntamenti => 'No hay citas';

  @override
  String get testoData => 'Fecha';

  @override
  String get testoAppuntamento => 'Cita';

  @override
  String get bottonCancellaAppuntamento => 'Cancelar Cita';

  @override
  String get testoPrenot => 'Reserv.';

  @override
  String get testoPrincipaleSheetOrariMultipli =>
      'Todos los horarios se generarán automáticamente según las horas de apertura y cierre de tu jornada laboral. También deberás incluir en el cálculo la duración promedio de cada cita';

  @override
  String get daCheOra => 'Desde qué hora';

  @override
  String get finoCheOra => 'Hasta qué hora';

  @override
  String get inizioPausa => 'Inicio de pausa';

  @override
  String get finePausa => 'Fin de pausa';

  @override
  String get campoRichiesto => 'es obligatorio';

  @override
  String get testoMinutiRichiesti => 'Se requieren minutos';

  @override
  String get testoIniziale => 'de inicio';

  @override
  String get testoFinale => 'de fin';

  @override
  String get testoInizioPausa => 'de inicio pausa';

  @override
  String get testoTerminePausa => 'de fin pausa';

  @override
  String scegliOrario(String titolo) {
    return 'Elige el horario $titolo';
  }

  @override
  String get testoAzioneConSuccesso => 'La acción se ha ejecutado con éxito';

  @override
  String get orariInseritiDateScelte =>
      'Los horarios han sido insertados para las fechas seleccionadas.';

  @override
  String get testoSelezionaLeDate => 'Selecciona las fechas';

  @override
  String get guidaUsoPersonaleTitolo =>
      '🙋 Para uso personal: Para cualquier tipo de cita';

  @override
  String get guidaUsoPersonale =>
      '¿No te puedes ver con alguien porque ambos están muy ocupados? Tú sugieres las fechas y horas disponibles, y una vez que la otra persona elige, el bot guarda la cita. Ejemplos: ¿Quieres organizar un café con un amigo o con tu hijo que no vive contigo? ¿eres profesor y quieres programar reuniones con padres? ¿quieres que tus alumnos elijan cuándo hacer el examen?';

  @override
  String get guidaEventiTitolo =>
      '📢 Para eventos, festivales, reuniones públicas, discotecas, asociaciones y public relations';

  @override
  String get guidaEventi =>
      'Para RRPP, relaciones públicas, promotor y organizadores. Anuncia tu evento público en redes sociales o con un cartel en la calle, indicando tu contacto de chat ( ej., WhatsApp, Facebook, Instagram, etc.), el bot responderá automáticamente a números desconocidos y/o a tus contactos de la agenda telefónica y gestionará las solicitudes de participación y te proporcionará una lista de participantes con sus datos, que podrás compartir con tus colaboradores mediante un botón en la aplicación. Cada participante recibirá un código de identificación. Tu colaborador debe tener instalada nuestra aplicación «Reserve bot», donde al introducir el código o el nombre del participante (en su interfaz gráfica) aparecerán inmediatamente los datos del participante, agilizando la fase de entrada al evento.';

  @override
  String get guidaListaCategoriaTitolo => '❓Ejemplos de categorías:\n';

  @override
  String get guidaListaCategoria =>
      '- Freelancers \n- Barberos \n- Salones de masaje \n- Asistencia técnica, hidráulicos, etc. \n- Para entrevistas de trabajo \n- Eventos públicos, discotecas \n- Entrenadores personales \n- Clases particulares \n- Consultorio médico \n- Representantes \n- Contador \n- etc.';

  @override
  String get guidaMaggioriDettagliTitolo => '🔎 Más detalles.\n';

  @override
  String get guidaMaggioriDettagli =>
      '🤖 El bot programa automáticamente citas de cualquier tipo, lo cual es muy útil también para tu vida personal. Además, tus clientes y los contactos pueden cancelar posteriormente sus citas previamente programadas interactuando con el bot en el chat. Lo más importante es que puedes elegir con qué contactos se comunicará el bot; por ejemplo, solo con uno o algunos contactos guardado en tu celular, o configurar el bot para que chatee con todos, incluso con números de teléfono desconocidos que no estén en tus contactos (útil para eventos públicos y discotecas). Puedes programar una cita personalmente en la app con la función de agenda manual, todo se comunica inmediatamente al bot para evitar citas duplicadas con la misma fecha y hora';

  @override
  String get selezionaLaCategoria => 'Selecciona la categoría';

  @override
  String get cartaUsoPersonale => 'Uso personal';

  @override
  String get cartaProffessionisti => 'Profesionales';

  @override
  String get cartaEventi => 'Eventos públicos';

  @override
  String get cartaNegozi => 'Tiendas';

  @override
  String get testoGuidaAlleCategorie => 'Guía de las categorías';

  @override
  String get testoContinuaEsalva =>
      'Continúa editando y al final pulsa guardar.';

  @override
  String get testoContinuaEavanti =>
      'Continúa editando y a la fin pulsa siguiente.';

  @override
  String get testoContinuaSelezzionareDate =>
      'continúa a seleccionar las fechas y a la fin pulsa guardar.​​';

  @override
  String get testoSalvaRendereDefinitivaModifica =>
      'Pulsa guardar para que el cambio sea definitivo.';

  @override
  String get guidaCarteTitoloInAltoHome => 'Automatiza tu chat';

  @override
  String get guidaCarteUnoInAltoHome =>
      'El bot que agenda tus citas respondiendo por ti a los mensajes entrantes en tu chat.';

  @override
  String get guidaCarteDueInAltoHome =>
      'En el chat, el cliente o amigo elige la fecha y hora que configures en la aplicación, y el bot guarda la cita en la nuestra app.';

  @override
  String get guidaCarteTreInAltoHome =>
      'El bot solo responde a los contactos que deseas. También puedes agendar y cancelar citas tú mismo desde la app.';

  @override
  String get guidaCarteQuattroInAltoHome =>
      'máxima privacidad para todos los datos, ya que solo se guardarán en tu dispositivo';

  @override
  String get guidaDataInizioFine =>
      'En esta pantalla, toca una fecha de inicio y luego una fecha de fin. De esta manera seleccionarás un grupo de fechas consecutivas.';

  @override
  String get guidaBottoneSalva =>
      'En la parte superior derecha toca Guardar, así todas las fechas seleccionadas serán añadidas para el próximo paso, a parte de los días de la semana que elegiste de excluir en el paso previo';

  @override
  String get testoCreaOrari => 'Crear horarios para esta fecha';

  @override
  String get guidaOrariPerData =>
      'En la parte superior, elige el horario para esta fecha y luego toca el botón añadir, repite esta acción para crear tu lista de horarios. Y luego toca el botón en la parte inferior derecha «Siguiente»';

  @override
  String get testoInformazioniImportante => 'Información importante';

  @override
  String get guidaAggiungereAppuntamenti =>
      'Una vez finalizada la fase de creación de tus fechas y horarios, esta pantalla es muy importante, aquí podrás agendar personalmente una cita tocando un horario, podrás visualizar o eliminar todos los datos de las citas, compartir tus citas con los demás, etc...';

  @override
  String get testoGuidaUso => 'Guía de uso';

  @override
  String get hoCapito => 'he entendido';

  @override
  String get citaCreataInApp => 'creada desde la app';

  @override
  String get contattiSelezionati => 'contactos selecionados';

  @override
  String get erroreCaricamentoContatti => 'Error al cargar los contactos';

  @override
  String get selezionaContatti => 'Seleciona los contactos para el bot';

  @override
  String get socialWhatsAppSconisciuti => 'WhatsApp desconocidos';

  @override
  String get testoPerCrearePocheDate => 'Si solo necesitas crear una fecha';

  @override
  String get guidaToccaNelCalendarioPerLeDate =>
      'Toca la fecha en la parte superior del calendario y luego toca la misma fecha en el calendario para crear los horarios';

  @override
  String get testoCreareMolteDate => 'Si necesitas crear más de una fecha';

  @override
  String get guidaSocialUnoTitolo => 'Paso fundamental';

  @override
  String get guidaSocialUno =>
      'Debes seleccionar al menos una red social para permitir al bot escuchar y responder a los mensajes entrantes en tu chat. Después, si quieres desactivar la respuesta automática del bot, toca el botón verde arriba a la izquierda';

  @override
  String get guidaSocialDueTitolo => 'WhatsApp Contactos';

  @override
  String get guidaSocialDue =>
      'Si seleccionas «Contactos de WhatsApp», debes seleccionar al menos un contacto que ya tengas en tu dispositivo';

  @override
  String get guidaSocialTreTitolo => 'WhatsApp Números desconocidos';

  @override
  String get guidaSocialTre =>
      'Si seleccionas «Números desconocidos» de WhatsApp, permitirás que el bot responda a los números que no estén registrados en tu dispositivo. Además de los números desconocidos, si quieres que el bot también responda a algunos o a todos los contactos de tu agenda, debes seleccionarlos pulsando el botón «Contactos de WhatsApp».';

  @override
  String get guidaSocialQuattroTitolo => 'Puedes seleccionar ambos';

  @override
  String get guidaSocialQuattro =>
      'Entonces nota: Puedes seleccionar tanto «Contactos de WhatsApp» como «Números desconocidos de WhatsApp». De esta forma, el bot podrá responder en tu WhatsApp tanto a números desconocidos como a los contactos que hayas seleccionado';

  @override
  String get guidaCreareMolteDate =>
      'Toca el botón «Crear varias fechas» o continúa seleccionando fechas en el calendario y luego toca el botón «Crear horarios» para facilitar la creación de la agenda';

  @override
  String get guidaCancellaDataTitolo => 'Eliminar las fechas';

  @override
  String get guidaCancellaData =>
      'Para eliminar una fecha, debes presionar la fecha en el calendario durante dos segundos';

  @override
  String get inAttesaLista => 'Esperando la lista...';

  @override
  String get listaNonInviata =>
      'El organizador aún no ha pulsado el botón en la app «compartir participantes» para enviarte la lista de participantes del evento en tu WhatsApp, Drive o Gmail.';

  @override
  String get cliccaSulMessaggio =>
      'Una vez que el organizador lo hará, haces clic en el mensaje recibido en tu WhatsApp, Drive o Gmaily y Reserve Bot se abrirá automáticamente con la lista completa.';

  @override
  String get digitaCodiceNome =>
      'Cuando llegará la lista, ingresas el código o el nombre del participante en la interfaz de usuario que aparecerá: ya verás sus datos y podrá marcar su llegada, agilizando así su entrada al evento.';

  @override
  String get testoIlPasoApaso => 'Nuestro paso a paso';

  @override
  String get guidaDelPasoApaso =>
      'Solo la primera vez serás guiado en un paso a paso, posteriormente en cada pantalla deberás tocar el icono con este símbolo : ❓ para volver a ver la guía de uso';

  @override
  String get guidaOrariUnaApiuDate =>
      'En la parte inferior toca una o más fechas para añadirles los horarios recién creados. Una vez finalizada la selección de las fechas, toca el botón guardar. Repite este procedimiento hasta que todas las fechas tengan horarios';

  @override
  String get testoCreaOrariLavoro => 'Crea múltiples horarios ';

  @override
  String get guidaAlteranativaMoltiOrari =>
      'Esta es una alternativa veloz para crear múltiples horarios con pocos clics, toca el botón «Crear múltiples horarios»';

  @override
  String get strumentiInAiuto => 'Herramientas de ayuda';

  @override
  String get guidaFiltraDate =>
      'Si tocas un día de la semana (ej. lunes) se seleccionarán todas las fechas con ese día. Además hay un botón para filtrar solo las fechas sin horarios, y también hay una casilla para filtrar libremente... Además si quieres volver a ver esta guía toca este símbolo ❓';

  @override
  String get deselezionareTuttiConttat => 'Deselecc. todos';

  @override
  String get selezionareTuttiConttat => 'Selec. todos';

  @override
  String get testoAltreDate => 'Otros chats2';

  @override
  String get numeriNonPresentiWhatsapp => 'No agendados';

  @override
  String get numeriNonPresentiWhatsappDos => 'en WhatsApp.';

  @override
  String get numeriNonInRubrica => 'Números no registrados en el teléfono';

  @override
  String get testoIlBotRispondera => 'El bot responderá';

  @override
  String get testoBottonContatti => 'Contactos';

  @override
  String get testoQuandoIlBotSaraAttivo =>
      'El bot responderá a la plataforma de mensajería';

  @override
  String get testoSelezionato => 'seleccionado';

  @override
  String get testoContatti => 'contactos';

  @override
  String get testoNumSconosciuti => 'num. desconocidos';

  @override
  String get nessunaEsssecuzioneEsseguita =>
      'Selecciona al menos una red social';

  @override
  String get testoSalvandoModifiche => 'Guardando modificaciones';

  @override
  String get testoCaricando => 'Cargando';

  @override
  String get testoMessagioStreamUno => 'Abriendo base de datos';

  @override
  String get testoMessagioStreamDos => 'Espera dos segundos';

  @override
  String get testoMessagioStreamTres => 'Finaliza';

  @override
  String get eliminaDateVuote => 'elimina fechas vacías';

  @override
  String get aggiornaOra => 'Actualiza';

  @override
  String get aggiornaOraTesto =>
      'Está disponible una nueva versión del app. para mejorar tu experiencia. Quieres hacer la actualización indispensable?';

  @override
  String get aggiornaOraTitolo => 'Actualización disponible';

  @override
  String get perNome => 'por nombre';

  @override
  String get perId => 'por id';

  @override
  String get ospitiMassimo => 'máximo de acompañantes:';

  @override
  String get organizzatoreOCollaboratore =>
      'Si eres RRPP, organizador o promotor del evento, toca el botón «Crear eventos». Si eres un colaborador que recibirá a los asistentes en la entrada, toca el botón «Día del evento».';

  @override
  String get organizzatore => 'Crea eventos';

  @override
  String get collaboratore => 'Día del evento';

  @override
  String get senzaServiziDipendentiTitolo => 'Sin servicios ni empleados';

  @override
  String get senzaServiziDipendentiTesto =>
      'Por el momento, esta categoría «Tiendas»  aún no ha implementado la funcionalidad para programar citas en función de los servicios que ofrece tu tienda y, actualmente, todas las citas se guardan en la agenda de una sola persona (el propietario).';

  @override
  String get prossimamenteTitolo => 'Proximamente';

  @override
  String get prossimamenteTesto =>
      'En futuras actualizaciones, esta categoría «Tiendas» permitirá a cada empleado tener su propia agenda de citas en función de sus turnos de trabajo y los servicios que realiza.';

  @override
  String get botAttivato =>
      'El bot será activado y responderá a las notificaciones (mensajes en tus chats) según tu configuración, solo a los números de teléfono móvil o contactos que has elegido';

  @override
  String get botDisattivato =>
      'El bot será desactivado y no responderá a ninguna notificación ni mensaje en tus chats.';

  @override
  String get batteriaNonOttimizzata =>
      'En algunos modelos de teléfono móvil, «Reserve bot» podria funcionar mal o no funcionar en absoluto y podria no responder a las notificaciones (mensajes), especialmente cuando la pantalla del teléfono está apagada (negra, pantalla de bloqueo). Intente configurar la batería en modo no optimizado. El consumo de batería será mínimo porque solo necesita permitir que «Reserve bot» se active durante una fracción de segundo para responder al mensaje. En la siguiente pantalla, busque «Reserve bot» en todas las aplicaciones (interactuando con la interfaz de usuario) y otorgue el permiso.';

  @override
  String get noNotificaPersistente =>
      'No tienes nuestra notificación de información persistente en el barra de notificaciones. En muchos modelos de teléfonos móviles, «Reserve bot» puede funcionar de forma intermitente (ocasionalmente, de forma discontinua) o no funcionar en absoluto y no responder a algunas notificaciones (mensajes) que te llegan. En la siguiente pantalla de «Información de la aplicación» de «Reserve bot», toca «Notificaciones» y habilita «Todas las notificaciones de Reserve bot». Aunque, solo enviaremos una notificación de información persistente y ninguna otra.';

  @override
  String get tavoli => 'Mesas';

  @override
  String get tavoliPrenotati => 'Mesas reservadas';

  @override
  String get areaPrive => 'área VIP';

  @override
  String get comment_bot =>
      '--- **************   TUTTO BOT   ******************************   ---';

  @override
  String get comment_bot_Eventi =>
      '--- ***************  BOT  EVENTI   ******************    ---';

  @override
  String get ciao => 'hola';

  @override
  String get scriviMessaggio => 'Escribe un mensaje';

  @override
  String get aggiungiPartecipanti => 'Agrega un participante';

  @override
  String get testoRitentaDigitareSolo => 'Intenta a escribir de nuevo.';

  @override
  String get testoHaiInserito => 'Has escrito';

  @override
  String get tavoliMassimiDisponibili => 'Mesas máximas disponibles';

  @override
  String get testoQualleIngreso =>
      'Debes escribir el número 1 o 2. Inténtelo de nuevo.';

  @override
  String get testoDisponibiliSolo => 'Disponible';

  @override
  String get quantiTavoliPista =>
      '¿Cuántas mesas para la zona de la pista (standard) desea reservar?';

  @override
  String get qualleIngresoAccedere => '¿A cuál entrada quieres acceder?';

  @override
  String get costoSolo => 'costo';

  @override
  String get tavoliDisponibili => 'Mesas (entrada standard) disponibles';

  @override
  String get nienteEventi =>
      'Actualmente no hay eventos programados. Por favor, contáctenos pronto por este medio o síganos en redes sociales, donde publicaremos los próximos eventos. Gracias.';

  @override
  String get durataEvento => 'El evento durará';

  @override
  String get giorni => 'días';

  @override
  String get perEvento => 'Para el evento';

  @override
  String get sceltoEvento => 'Has elegido el evento';

  @override
  String get situatoIn => 'ubicado en';

  @override
  String get dataEventoe => 'la fecha del evento es';

  @override
  String get dalleore => 'desde horas';

  @override
  String get terminaInData => 'el evento finaliza en la fecha';

  @override
  String get quantiOspitiEvento =>
      '¿Asistirás al evento solo o acompañado? Debes indicar cuántas personas te acompañarán. El número máximo de acompañantes es de';

  @override
  String get partecipazioneSingola =>
      'Ten en cuenta que esta reserva es para un solo participante, por lo que no podrás ir acompañado/a. ';

  @override
  String get seItuoiConoscenti =>
      'Si tus amigos desean asistir al evento, deberán reservar su participación por su cuenta utilizando el mismo método. ';

  @override
  String get numeroIllimitatoPersone =>
      'Te informamos que puedes asistir al evento acompañado/a de un número ilimitado de personas.';

  @override
  String get piudiUnEvento =>
      'Hay más de un evento en el calendario, introduce el número que aparece a la izquierda del evento. Estos son nuestros eventos:';

  @override
  String get evento => 'Evento';

  @override
  String get descrizioneAggiuntiva => 'información adicional';

  @override
  String get noDescrizione => 'no se ha añadido ninguna información adicional.';

  @override
  String get eventiConDescrizioni =>
      'Estos son nuestros eventos con sus descripciones:';

  @override
  String get noPartecipazioni =>
      'No encontramos registros de tu asistencia a eventos con este contacto';

  @override
  String get noAltrePartecipazioni =>
      'No tenemos constancia de que vayas a asistir a ningún otro evento con tu contacto.';

  @override
  String get altrePartecipazioni =>
      'Tenemos constancia que asistirás a otros eventos';

  @override
  String get controllaModificheEvento =>
      'En esta sección encontrarás los cambios realizados en el evento a lo largo de los días; te recomendamos consultar esta sección con frecuencia.';

  @override
  String get noModificheEvento =>
      'Actualmente no hay cambios para este evento.';

  @override
  String get modificheSono => 'Los cambios para este evento son:';

  @override
  String get menuModificheEvento => '5. 👈 Cambios en el evento';

  @override
  String get quindi => 'Por lo tanto';

  @override
  String get inseritoNellaLista =>
      'has sido añadido/a a la lista de participantes del evento';

  @override
  String get potraiDisdire =>
      'Puedes consultar o cancelar tu participación accediendo al menú principal de este chat. Si lo deseas, puedes hacerlo ahora mismo pulsando la tecla «P». En el menú principal también podrás consultar cualquier cambio de última hora que se produzca en el evento. Gracias.';

  @override
  String get eventoGiaPresente =>
      '❎​ ERROR❗​ Tu contacto ya se encuentra en la lista de participantes de este evento.';

  @override
  String get limiteNomeCaratteri =>
      '😞 El nombre no puede tener menos de 4 caracteres ni más de 20. Inténtalo de nuevo ⚠️';

  @override
  String get personeMassimoConsentito =>
      'El número máximo de personas permitidas que pueden venir contigo es';

  @override
  String get inseritoIlNumero => 'En su lugar, ingresaste el número';

  @override
  String get ritentaADigitare => '¡Intenta escribir de nuevo!';

  @override
  String get parteciperaiConAltre =>
      'Hemos ingresado que asistirás al evento con ';

  @override
  String get personeSolo => 'personas';

  @override
  String get personaSolo => 'persona';

  @override
  String get tavoloSolo => 'mesa';

  @override
  String get tavoliSolo => 'mesas';

  @override
  String get digitaNumeroDa => 'Ingrese un número del 0 al';

  @override
  String get haiSceltoPrive => 'Has elegido el Area VIP, precio';

  @override
  String get informazioniSolo => 'información';

  @override
  String get haiSceltoStandard => 'Has elegido la entrada standard, precio';

  @override
  String get nonPrenotatoTavoli => 'No has reservado mesas';

  @override
  String get abbiamoInserito => 'Hemos guardado que';

  @override
  String get haiPrenotato => 'has reservado';

  @override
  String get costoPerTavolo => 'el costo para cada mesa es de';

  @override
  String get informatoAccompagnato =>
      'y nos has informado que estarás acompañado/a por';

  @override
  String get nostroEvento => 'nuestro evento';

  @override
  String get adessoDigitaNome =>
      '​Ahora, para completar la reserva de tu participación en nuestro evento, ingresa tu nombre';

  @override
  String get eventiDisponibili => 'Los eventos disponibles son';

  @override
  String get tuaPartecipazione => 'tu participación';

  @override
  String get tuePartecipazioni => 'tus participaciones';

  @override
  String get perCancellare => 'Para eliminar';

  @override
  String get scrivereIlNumero =>
      'tienes que escribir el número que se encuentra al lado del evento.';

  @override
  String get parteciperaiEvento => 'participarás en el evento';

  @override
  String get cancellarePartecipazione =>
      'para cancelar tu participación en el evento';

  @override
  String get stataCancellataPartecipazione =>
      'ha sido cancelada tu participación en el evento';

  @override
  String get partecipazioniAiNostriEventi =>
      'Las participaciones en nuestros eventos con tu contacto son';

  @override
  String get mostraCodiceUtente =>
      'IMPORTANTE❗​ Muestra este código en la entrada del evento.';

  @override
  String get ore => 'horas';

  @override
  String get problemaNonPrevisto =>
      'Hemos tenido un problema no contemplado, saliste del chat con el bot. Si quieres volver, escríbenos de nuevo en este chat. Si el problema persiste, por favor, contáctanos vía email : autoreservebot@gmail.com, para describirnos el problema. Gracias';

  @override
  String get errore =>
      'Has escrito un dato incorrecto 😔 mira las opciones anteriores e inténtalo de nuevo 👍';

  @override
  String get primoMessaggioEventi =>
      'Para participar en el evento, escribe la siguiente palabra ➡️     bot    👈';

  @override
  String get primoMessaggio =>
      'Para programar tu cita escribe la palabra ➡️​   bot  👈';

  @override
  String get cheCategoria => '¿Qué categoría eliges?\n\n';

  @override
  String get primoMenu =>
      '\n1. 👈 Reservar una cita\n2. 👈 Ver tus reservas\n3. 👈 Cancelar tu cita\n\n';

  @override
  String get primoMenuEvento =>
      '\n1. 👈 Asiste al evento\n2. 👈 Consulta tu participación\n3. 👈 Cancela tu participación\n';

  @override
  String get descrizioneEvento => '4. 👈 Descripción del evento';

  @override
  String get digitaScelta =>
      'escribe el número a la izquierda, al lado de tu elección:\n';

  @override
  String get dammiNome =>
      'Confirmamos que la cita se ha programado correctamente. Puedes ver todas tus citas en el menú de inicio en: Ver tus reservas. \nGracias por contactarnos.';

  @override
  String get menuIniziale => 'P. ⬅️ Menú de inicio\n';

  @override
  String get esciDallaChat => 'Z. ​​​​⬅️ Salir del chat ❌\n';

  @override
  String get esciDallaChatEvento => '\n\nZ. ​​​​⬅️ Salir del chat ❌\n';

  @override
  String get piuDate => '\nX. 👈 otras fechas libres.';

  @override
  String get tornaIndietro => 'A. ⬅️ Volver atrás\n';

  @override
  String get nessunaCita => 'No hay citas registradas con tu contacto.\n\n';

  @override
  String agendamento(
    String specialita,
    String dataScelta,
    String orarioScelto,
    String nomeAppuntamento,
  ) {
    return '​✅  Hemos programado la cita $specialita para $dataScelta a las $orarioScelto a nombre de $nomeAppuntamento. Gracias por contactarnos.\n\n';
  }

  @override
  String get giaPrenotato =>
      'Lo sentimos, pero la hora que seleccionaste ya está reservada por otro usuario. Por favor, elige otra hora, gracias.';

  @override
  String get digitaNumeroperDate =>
      'Para reservar una cita, escribe el número que se encuentra al lado de las fechas, para la categoría : ';

  @override
  String digitiNumeroPerOrari(String dataScelta) {
    return 'Para agendar una cita para el $dataScelta, escribe el número que se encuentra al lado del horario:\n\n';
  }

  @override
  String get saluto =>
      'Saliste del chat. Gracias por contactarnos, hasta luego';

  @override
  String get digitaDa1A => 'Debes introducir un número del 1 al ';

  @override
  String get senzaLettere => 'sin introducir letras';

  @override
  String digitaPerFascieOrarie(String specialita, String dataScelta) {
    return 'Para agendar una cita $specialita para el $dataScelta, escribe el número que se encuentra al lado de las franjas horarias: \n\n';
  }

  @override
  String orariTuttiPrenotati(String dataScelta) {
    return 'Lamentablemente, no hay horarios disponibles para la fecha $dataScelta, todos los horarios ya están reservados.\n';
  }

  @override
  String digitaNomeCita(
    String specialita,
    String dataScelta,
    String orarioScelto,
  ) {
    return 'Para confirmar la reserva, debes indicar el nombre de la persona que se presentará a la cita $specialita para el $dataScelta a las $orarioScelto. Escribe el nombre, gracias\n\n';
  }

  @override
  String get dalle => 'desde';

  @override
  String get alle => 'hasta';

  @override
  String get aNomeDi => 'a nombre de';

  @override
  String get per => 'para';

  @override
  String get alleOre => 'a las';

  @override
  String get perCancellareCita => 'para cancelar su cita';

  @override
  String get digita => 'ingresa';

  @override
  String get eStatoCancellatoCita => 'La cita ha sido cancelada: \n';

  @override
  String get linea => '​➖​​➖​​➖​​➖​​➖​​➖​​➖';

  @override
  String get citasRimasti => 'Las citas para tu contacto son:';

  @override
  String get noCitas => '\nNo hay citas registradas con tu contacto\n';

  @override
  String get comment_pdfFile => '--- STRINGHE DELLA UI ---';

  @override
  String get fileName => 'ListaDeReservas';

  @override
  String get tituloPdf => 'REPORTE DE CITAS AGENDADAS';

  @override
  String get subtituloPdf => 'Documento generado el: ';

  @override
  String get testoNomeHeaderPdf => 'Nombre';

  @override
  String get testoDataHeaderPdf => 'Fecha';

  @override
  String get testoOraHeaderPdf => 'Hora';

  @override
  String get testoFinalPage => 'Conserve este documento.';

  @override
  String get testoTerminiCondizioni => 'Términos y condiciones';

  @override
  String get testoAcettareTermini =>
      'Para usar la aplicación «Reserve Bot», debes leer y aceptar la Privacy policy y los Términos y condiciones.';

  @override
  String get testoBottonNascondiTesto => 'Ocultar texto';

  @override
  String get testoBottonLeggiTutto => 'Leer todo';

  @override
  String get testoHoLettoEaccettoTermini =>
      'He leído y acepto la «Privacy policy» y los términos y condiciones';

  @override
  String get testoBottoneRiffiutaEsci => 'Rechazar y salir';

  @override
  String get testoBottoneAccetta => 'ACEPTAR';
}
