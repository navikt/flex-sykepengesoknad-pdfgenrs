#import "hjelpefunksjoner.typ" : *

#let blokkGhostInntektsliste(flereInntektskilderGhost) = [
    #heading(level: 3)[Andre registrerte arbeidsforhold]
    #for inntektskilde in flereInntektskilderGhost [
        #hStack(
            image("/resources/arbeidsgiver.svg", width: 4mm, alt: "Arbeidsgiver Ikon"),
            vStack(
                boks(text(weight:"bold")[#inntektskilde.at("navn", default: "")]),
                boks("Orgnummer: " + inntektskilde.at("orgnummer", default: none))
            )
        )
    ]
]
#let checkbox(spm, underType, flereInntektskilderGhost: ()) = {
    let svarListe = tilSvarListe(spm.at("svar", default: ()))
    return if (svarListe.len()==0) or (underType=="checkbox" and (svarListe.first()!="CHECKED")) {
        none
    } else [
        #if underType =="jaNei"  [
            #if spm.at("tag", default: "")=="FLERE_INNTEKTSKILDER_GHOST" [
                #blokkGhostInntektsliste(flereInntektskilderGhost)
            ]
            #visSporsmalstekst(spm.at("sporsmalstekst", default: none))
            #hStack(
                box(image("/resources/Checkboks.png", width: 4mm, alt: "Checkbox"),baseline: 15%),
                ("JA": "Ja", "NEI": "Nei").at(svarListe.first(), default: svarListe.first())
            )
        ] else [
            #hStack(
                box(image("/resources/Checkboks.png", width: 4mm, alt: "Checkbox"),baseline: 15%),
                spm.at("sporsmalstekst", default: "")
            )
        ]
    ]
}

#let perioder(spm) = {
    let periodeDictListe = spm.at("svar", default: ())
    return if periodeDictListe.len()==0 {
        none
    } else [
        #let perioderRaw = tilSvarListe(periodeDictListe)
        #let perioderCleaned = perioderRaw.map(periode => periode
            .replace(regex("[{}\"]"), "")
            .replace(regex(" "), "")
            .replace(regex("fom:|tom:"), "")
        )
        #visSporsmalstekst(spm.at("sporsmalstekst", default: none))
        #for periode in perioderCleaned [
            #let (fom, tom) = periode.split(",").map(formaterDato)
            #boks(fom + " - " + tom)
        ]
    ]
}
#let datoer(spm, visSpm: true) = {
    let datoListe = tilSvarListe(spm.at("svar", default: ()))
    return if datoListe.len()==0 {
        none
    } else [
        #if visSpm [
            #visSporsmalstekst(spm.at("sporsmalstekst", default: ""))
        ]
        #for dato in datoListe [
            // Denne er litt skjør  ',:|
            #if dato.contains(regex("\d")) [
                #boks(formaterDato(dato))
            ]
        ]
    ]
}

#let tall(spm, enhet: none) = {
    let spmUnderTekst = spm.at("undertekst", default: "")
    let svarListe = tilSvarListe(spm.at("svar", default: ()))
    return if svarListe.len()==0 {
        none
    } else [
        #visSporsmalstekst(spm.at("sporsmalstekst", default: none))
        #svarListe.first() #spmUnderTekst
        //#if enhet!=none [#enhet]
        //#if spmUnderTekst!=none and spmUnderTekst.contains(regex("(?i)prosent")) [%]
    ]
}

#let vanligTekst(spm) = {
    let svarTekstListe = tilSvarListe(spm.at("svar", default: ()))
    return if svarTekstListe.len()==0 {
        none
    } else [
        #visSporsmalstekst(spm.at("sporsmalstekst", default: none))
        #svarTekstListe.first()
    ]
}

#let land(spm) = {
    let landListe = tilSvarListe(spm.at("svar", default: ()))
    return if landListe.len()==0 {
        none
    } else [
        #visSporsmalstekst(spm.at("sporsmalstekst", default: none))
        #for land in landListe [
            #boks(land)
        ]
    ]
}

#let ikkeRelevant(sporsmal) = [
    #if (sporsmal.at("tag", default: "")=="BEKREFT_OPPLYSNINGER_UTLAND_INFO") and (sporsmal.at("undertekst", default: "")!=none) [
        #visSporsmalstekst(sporsmal.at("sporsmalstekst", default: none))
        #let undertekst = sporsmal.at("undertekst", default: "")
        #list(..undertekst.split("<li>").slice(1).map(punkt => [#punkt.split("</li>").first().trim()]))
    ]
]