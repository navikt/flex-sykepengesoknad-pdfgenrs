#import "/felles-oppsett/sporsmalIterering.typ": *
#import "/felles-oppsett/toppSeksjonen.typ": *

#let dokumentOppsett(pdfInnhold, soknadstype: "ARBEIDSTAKERE", arbeidssituasjon: none) = {
    set document(title: finnDokumentOverskrift(soknadstype, arbeidssituasjon))
    set page(
        paper: "a4",
        margin: (top: 10mm, bottom: 10mm, left: 10mm, right: 10mm),
        footer: context align(right)[
            #text(size: 9pt)[Side #counter(page).display() av #counter(page).final().at(0)]
        ],
        numbering: "1",
        number-align: right
    )
    set text(font: "Source Sans 3", lang: "nb", size: 11pt)
    show heading: set block(above: 15pt)
    pdfInnhold
}

#let sykepengesoknad(soknadData) = [

    //Show sender pdf innholdet implisitt til dokumentOppsett
    #show: dokumentOppsett.with(
        soknadstype: soknadData.at("soknadstype", default: "ARBEIDSTAKERE"),
        arbeidssituasjon: soknadData.at("arbeidssituasjon", default: "arbeidstaker")
    )
    #toppSeksjonen(
        soknadData.at("navn", default: ("")),
        soknadData.at("fnr", default: ("")),
        soknadData.at("innsendtDato", default: ("")),
        soknadData.at("innsendtTid", default: ("")),
        soknadData.at("sendtArbeidsgiver", default: ("")),
        soknadData.at("soknadPerioder", default: ()),
        soknadData.at("sykmeldingUtskrevet", default: ("")),
        soknadData.at("arbeidsgiver", default: ("")),
        soknadData.at("egenmeldingsdagerFraSykmelding", default: ()),
        soknadData.at("arbeidssituasjon", default: "arbeidstaker"),
        soknadData.at("soknadstype", default: "ARBEIDSTAKERE"),
    )
    #v(30pt)
    #sporsmalIterering(
        soknadData.at("sporsmal", default: ()),
        ghostInntektskilder: soknadData.at("flereInntektskilderGhost", default: ()),
    )
]

