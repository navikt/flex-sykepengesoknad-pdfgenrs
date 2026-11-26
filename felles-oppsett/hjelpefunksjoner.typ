#let formaterDato(iso) = {
    if iso != "" and iso.len() >= 10 {
        let d = iso.slice(0, 10).split("-")
        let dato = datetime(year: int(d.at(0)), month: int(d.at(1)), day: int(d.at(2))).display("[day].[month].[year]")
        if iso.len() >= 16 {
            dato + ", kl." + iso.slice(11, 16)
        } else {
            dato
        }
    }
}

#let finnDokumentOverskrift(arbeidssituasjon) = {
    let dokumentTittel = (
        "annetarbeidsforhold" : "Søknad om sykepenger",
        "arbeidsledig" : "Søknad om sykepenger for arbeidsledige",
        "arbeidstakere" : "Søknad om sykepenger",
        "arbeidstakere_gammel_oppsummering": "Søknad om sykepenger",
        "behandlingsdager" : "Søknad om sykepenger for enkeltstående behandlingsdager",
        "fiskere" : "Søknad om sykepenger",
        "friskmeldt" : "Søknad om sykepenger ved friskmelding til arbeidsformidling",
        "gradert reisetilskudd" : "Søknad om sykepenger med reisetilskudd",
        "reisetilskudd" : "reisetilskudd",
        "selvstendignaeringsdrivende" : "Søknad om sykepenger for arbeidssituasjon", //TODO
        "selvstendignaeringsdrivende_gammel" : "Søknad om sykepenger for arbeidssituasjon", //TODO
        "sykepengerutland" : "å beholde sykepenger utenfor EØS"
    )
    return dokumentTittel.at(arbeidssituasjon, default: "arbeidstakere")
}

#let tilSvarListe(svarDictListe) = {
    return svarDictListe.map(dict => dict.at("verdi", default: none))
}

#let boks(string) = [#block(above: 1em, below: 0em)[#string]]

#let hStack(..innhold) = [
    #grid(
        columns: (auto, 1fr),
        column-gutter: 10pt,
        align: horizon,
        ..innhold
    )
]

#let vStack(..innhold) = [
    #stack(
      dir: ttb,
      spacing: 4pt,
      ..innhold,
    )
]

#let visSporsmalstekst(spmTekst) = {
    return if spmTekst==none or not (spmTekst.contains(" ")) {
        none
    } else [
        #v(5pt)
        #heading(level: 3)[#spmTekst]
    ]
}