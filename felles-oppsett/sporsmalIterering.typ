#import "svarBlokker.typ":*

/*
- Burde radio være en egen komponent eller går det greit at checkbox og radio bruker det
    samme?
- Burde radiogruppeukekalender være noe eget? Det er datoer, men kan være ikke oppgitt i
    skrevet med tekst
*/

#let svartyper = (
        "AAR_MAANED": (s, ghost) => datoer(s),
        "BELOP" : (s, ghost) => tall(s, enhet: "kr"),
        "CHECKBOX": (s, ghost) => checkbox(s, "checkbox"),
        "CHECKBOX_GRUPPE": (s, ghost) => visSporsmalstekst(s.at("sporsmalstekst", default: none)),
        "CHECKBOX_PANEL" : (s, ghost) => checkbox(s, "checkbox"),
        "COMBOBOX_SINGLE": (s, ghost) => vanligTekst(s),
        "DATO": (s, ghost) => datoer(s),
        "DATOER": (s, ghost) => datoer(s),
        "FRITEKST": (s, ghost) => vanligTekst(s),
        "IKKE_RELEVANT": (s, ghost) => ikkeRelevant(s),
        "INFO_BEHANDLINGSDAGER" : (s, ghost) => visSporsmalstekst(s.at("sporsmalstekst", default: none)),
        "JA_NEI": (s, ghost) => checkbox(s, "jaNei", flereInntektskilderGhost: ghost), //forbedringspotensiale
        "KILOMETER" : (s, ghost) => tall(s, enhet: "km"),
        "LAND": (s, ghost) => land(s),
        "PERIODE": (s, ghost) => perioder(s),
        "PERIODER": (s, ghost) => perioder(s),
        "PROSENT": (s, ghost) => tall(s, enhet: "%"),
        "RADIO": (s, ghost) => checkbox(s, "radio"),
        "RADIO_GRUPPE": (s, ghost) => visSporsmalstekst(s.at("sporsmalstekst", default: none)),
        "RADIO_GRUPPE_TIMER_PROSENT": (s, ghost) => visSporsmalstekst(s.at("sporsmalstekst", default: none)),
        "RADIO_GRUPPE_UKEKALENDER" : (s, ghost) => datoer(s, visSpm: false),
        "TALL": (s, ghost) => tall(s),
        "TIMER": (s, ghost) => tall(s, enhet: "timer"),
)

#let skjulteTags = (
    "INGEN_TAG",
    "TIL_SLUTT"
)

#let skjulteUnderSpm = (
    "HVOR_MYE_TIMER_0",
    "HVOR_MYE_PROSENT_0"
)

#let visUnderSpm(spm, flereInntektskilderGhost: (), indent:0) = {
    let spmType = spm.at("svartype", default: "")
    let spmBlokk = svartyper.at(spmType, default: (s, ghost) => [])
    let innhold = spmBlokk(spm, flereInntektskilderGhost)
    if innhold != none {
        block(inset: (left: indent * 12pt))[#innhold]
    }
}

#let underspm(spm, indent:0) = {
    let spmSvarListe = tilSvarListe(spm.at("svar", default: ""))
    let spmSvar = if spmSvarListe.len()!=0 {spmSvarListe.first()} else {none}
    let kriterieForVisning = spm.at("kriterieForVisningAvUndersporsmal", default: none)
    let underspmListe = spm.at("undersporsmal", default: ())

    if (underspmListe.len() != 0) and kriterieForVisning in (spmSvar, none) {
        for spmItem in underspmListe {
            if (spmItem.at("svartype", default: "INGEN_SVARTYPE") in svartyper.keys()
                and spmItem.at("tag", default: "INGEN_TAG") not in skjulteUnderSpm) {
                visUnderSpm(spmItem, indent: indent)
                underspm(spmItem, indent: indent+1)
            } else {
                underspm(spmItem, indent: indent)
           }
        }
    }
}

#let sporsmalIterering(spmListe, ghostInntektskilder:()) = {
    for spm in spmListe {
        let topLevelSpm = none
        let underspmIndent = 0
        let spmTag = spm.at("tag", default:"INGEN_TAG")
        if spmTag not in skjulteTags {
            let spmType = spm.at("svartype", default:"")
            topLevelSpm = svartyper.at(spmType, default: (s, ghost) => none)(spm, ghostInntektskilder)
            underspmIndent = 1
        }
        let underSpmListe = spm.at("undersporsmal", default: ())
        if topLevelSpm!=none or underSpmListe.len()!=0 [
            #block(
                breakable: false,
                below: 13pt,
                stroke: (bottom: 0.5pt + rgb("#555555")),
                inset: (bottom: 13pt),
                width: 100%,
            )[
                #topLevelSpm
                #underspm(spm, indent: underspmIndent)
            ]
        ]
    }
}