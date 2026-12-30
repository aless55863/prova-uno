






enum ConEmit{
  si,
  no
}

 enum Esci{
  si,
  no
 }

enum TextFieldMulti{
  daCheOra,
  finoCheOra,
  inizioPausa,
  finePausa,
  quantiMinuti,
  validazione
}

enum PrOpartecipante{
  pr,
  partecipante,
  nullo
 }



enum EnumModuloEventi{
   orarioInizio,
   orarioFine,
   luogoEvento,
   quantiOspitiMassimi,
   titoloEvento,
   descrizioneEvento,
   modificheEvento,
   esistePrive,
   quantiAlPrive,
   quantiTavoli,
   prezzoBase,
   donneGratis,
   prezzoPrive,
   informazioniPrive, 
   prezzoTavolo
  
}



enum TextControl{
  filtroOrariVuoti,
  filtroTestoDate,
  codiceEventi,
  nomiPartecipantiEventi
}


enum Social {
  WhatsApp,
  LinkeInd,
  Facebook,
  Instagram,
  tuttiNumeriEntanti,

  
}

enum OrariUpdateOrInsertDelete{
  aggiungi,
  sostituisci,
  cancellaUno,
  cancellaTutti,
 
 
}

enum EnumDateOeventi {
  dateOrari,
  eventi
}

enum AddoIndice {
  add,
  indice,
  neutro
}

enum EnumAlertShow{
 deleteTutto,
 dateSenzaOrario,
 escoDeleteDate,
 appuntamenti,
 checkWhatsApp,
 checkUnoSolo,
 eliminaTutto,
 eliminaOrario,
 eliminaData,
 dateOrariAlloStatoIniziale,
 orariAddOUpdate,
 crearePrimaGliOrari,
 orariAllDelete,
 primaRichiestaContatti,
 permessoNegatoContatti,
 mandareAlleImpostazioniPerIcontatti,
 permessiNotifica,
 appuntamentiEditaCancella,
 soloInCreazione,
 noCancellaData,
 limiteDate,
 limiteOrari, 
 versioneAppNuova,
 eliminaEvento,
 listaPartecipanti,
 eliminaPartecipante,
 campiVuotiPerEventi,
 collaboratoriEventi,
 eliminaTuttoEventi,
 botAttivo,
 botDisattivo,
 ottimizzazioneBatteria,
 notificaPersistenteNonAttiva,
 altriPulsanti,
 salvaPrimaEvento
 

}

 enum CartaEventi{
  siEventi,
  noEventi
 }


 enum Appuntamenti{
    soloConsulta,
    digitaPercancella,
    cancellaRealmente
  }

  enum ContatoreEnum{
  indietro,
  avanti,
  zero
}

 enum AddOrRemoveContact{
    add,
    remove,
    
  }
  enum CheMomentoEnum{
    creazione,
    postCreazione,
    neutro
  }

  enum OrariODate{
  orari,
  date
}

  enum ForGrid{
      onlyDate,
      carte,
      postCreazione,
      creazione
    }

    enum Contacts{
      allSelection,
      deleteAll
    }

    enum CheNegozio{
      perUsoPersonale,
      perProfessionisti,
      perEventiPubblici,
      perNegozi,
    }

    enum OrariPicker{
      screenCreaOrari,
      screenTimePicker

    }

   enum WhatsAppContact{
    whatsAppContatti,
    whatsAppNumeriEsterni
   }


   enum LarghezzaAltezza {
     larghezza,
     altezza,
     
     
     }

     enum BodyDimensioni {
     xxs,
     xs,
     s,
     m,
     l,
     xl,
     xxl
     }


     enum EnumRuoliEventi {
       prSolitario,
       prTeam,
       organizzatore,
       nonIdentificato
     }

    
    enum EnumRisposteBotEventi {
        tavoli,
        ospiti,
        tuoNome
    }