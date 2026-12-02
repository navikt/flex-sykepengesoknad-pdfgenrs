#import "hjelpefunksjoner.typ": *

#let soknadOverskrift(soknadstype, arbeidssituasjon) = [
    #block(
    fill: rgb("#C2EAF7"),
      inset: 8pt,
    )[
        #grid(
          columns: (auto, 1fr),
          column-gutter: 12pt,
          align: (horizon),
          image("/resources/Navlogo.png", width: 15mm, alt: "Nav"),
          align(left)[= #finnDokumentOverskrift(soknadstype, arbeidssituasjon)],
        )
    ]
]

#let soknadMottakereBlokk(innsendtDato, innsendtTid, sendtArbeidsgiver) = [
    #let visMottakere = (
        (innsendtDato, "Sendt til Nav"),
        (innsendtTid, "Sendt til Nav"),
        (sendtArbeidsgiver, "Sendt til Arbeidsgiver")
    )
    #align(left)[
        #for (verdi, mottaker) in visMottakere [
            #if verdi!=none and verdi!="" [
                #heading(level:3)[#mottaker]
                #formaterDato(verdi)
            ]
        ]
    ]
]

#let brukerProfilBlokk(navn, fnr) = [
    #grid(
        columns: (auto, 1fr),
        column-gutter: 12pt,
        align: (horizon),
        image("/resources/Personikon.png", width: 10mm, alt: "Nav"),
        align(left)[
            == #navn
            #fnr
        ],
    )
]

#let soknadsPeriodeBlokk(periode) = [
    #if (periode.at("fom", default: "") != "") [
        === #formaterDato(periode.at("fom")) - #formaterDato(periode.at("tom", default: ""))
    ]
    #if periode.at("grad", default: none) != none [
        #periode.at("grad")% sykmeldt
    ]
    #if periode.at("faktiskGrad", default: none) != none [
        #linebreak()
        #text()[
            Oppgitt faktisk arbeidsgrad #periode.at("faktiskGrad")%
        ]
    ]
]

#let sykmeldingSkrevet(sykmeldingUtskrevet) = [
    #if sykmeldingUtskrevet!="" and sykmeldingUtskrevet!=none [
        #heading(level: 3)[Dato sykmeldingen ble skrevet]
        #formaterDato(sykmeldingUtskrevet)
    ]
]

#let arbeidsgiverBlokk(arbeidsgiver) = [
    #if arbeidsgiver!="" and arbeidsgiver!=none [
        #heading(level: 3)[Arbeidsgiver]
        #arbeidsgiver
    ]
]

#let egenmeldingBlokk(egenmeldingsdager) = [
    #if egenmeldingsdager.len() > 0 [
        === Egenmeldingsdager
        #for dag in egenmeldingsdager [
            #formaterDato(dag)
            #linebreak()
        ]
    ]
]

#let toppSeksjonen(
    navn,
    fnr,
    innsendtDato,
    innsendtTid,
    sendtArbeidsgiver,
    soknadPerioder,
    sykmeldingUtskrevet,
    arbeidsgiver,
    egenmeldingsdagerFraSykmelding,
    arbeidssituasjon,
    soknadstype
) = [
    #soknadOverskrift(soknadstype, arbeidssituasjon)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 12pt,
      brukerProfilBlokk(navn, fnr),
      soknadMottakereBlokk(innsendtDato, innsendtTid, sendtArbeidsgiver),
    )
    #if soknadPerioder!=none [
        #for periode in soknadPerioder [
          #soknadsPeriodeBlokk(periode)
        ]
    ]
    #sykmeldingSkrevet(sykmeldingUtskrevet)
    #arbeidsgiverBlokk(arbeidsgiver)
    #egenmeldingBlokk(egenmeldingsdagerFraSykmelding)
]