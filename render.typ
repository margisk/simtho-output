#show heading.where(
      level: 1
    ): it => text(
      weight: "bold",
      it.body,
)

#let syc = text.with(lang: "syc", font: "Serto Antoch Bible")
#let madn = text.with(lang: "syc", font: "Noto Sans Syriac Eastern")

#let enquote = (body) => "'" + body + "'"

#let entry_heading(headword, uid) = [
    #text(size: 16pt)[*#syc[#headword]*]
    // #text(size: 16pt)[*#syc[#headword.content]*#sym.lrm#sub[#headword.number]]
    //TODO: add label
]

#let sedra_id(id) = [
    [SedraID #id]
]

#let simtho_root(simtho_root) = [
    $sqrt(#syc[#simtho_root.content]#sym.lrm #sub[#simtho_root.number])$
    //TODO: add label
]

#let basic_language_data(basic_language_data) = [
    #basic_language_data.gender_inflection.
    // #simtho_root(basic_language_data.simtho_root)
    #for orth in basic_language_data.orthographies [
        #orth.script_variant.at(2).: #madn[#orth.content]  // TODO: madn needs to be dynamic
    ]
]

#let render_senses(senses_dict) = {
    let values = ()
    for sense in senses_dict {
        for gloss in sense.definition_or_gloss.items {
            let gloss_text = gloss.text
            values.push(gloss_text)
        }
    }
    values.join(", ")

}

#let etymology_context_item(item) = {
    let formatted_text = if item.format == "italic" {
        emph(item.text)
    } else if item.format == "bold" {
        strong(item.text)
    } else {
        item.text
    }
    
    if item.lang.at(0) == "syc" {
        syc(formatted_text)
    } else {
        formatted_text
    }
}

#let etymology_context(ctx) = [
    
    #for item in ctx.text.items [#etymology_context_item(item)]
]

#let etymology_contexts(etymology_contexts) = [
    #for ctx in etymology_contexts [
        #etymology_context(ctx)
        
    ]
]

#let contributor(name, contribution) = [
    #name (#contribution)
]

#let entry(data) = block[
    
    #entry_heading(
        data.metadata.headword,
        data.metadata.uid
    )
    #sedra_id(data.metadata.sedra_id)
    #basic_language_data(data.basic_language_data)
    #render_senses(data.senses)
    #etymology_contexts(data.etymology_contexts)
    #data.metadata.comment

    #for contr in data.metadata.contributors [
        #contributor(contr.name, contr.contribution)
    ]
]
#set text(lang: "en")
#set par(justify: true)

#block(height: auto)[
    #columns(2, gutter: 1.5em)[
        #for item in json("test.json") [
            #entry(item)
        ]
    ]
]
