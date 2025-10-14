#show heading.where(
      level: 1
    ): it => text(
      weight: "bold",
      it.body,
)

#let syc = text.with(lang: "syc", font: "Serto Antoch Bible")
#let madn = text.with(lang: "syc", font: "Serto Antioch Bible")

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

#let render_text_items(items) = [
    #for item in items [#etymology_context_item(item)]
]

#let aramaic_etymology(etymology_contexts) = {
    let before = etymology_contexts.find(ctx => 
        ctx.language.contains("aramaic") and ctx.position == "before"
    )
    let after = etymology_contexts.find(ctx => 
        ctx.language.contains("aramaic") and ctx.position == "after"
    )
    
    if before != none or after != none [
        #if before != none [
            #render_text_items(before.text.items)
            
        ]
        
        #if after != none [
            #render_text_items(after.text.items)
            
        ]
    ]
}

#let semitic_etymology(etymology_contexts) = {
    let before = etymology_contexts.find(ctx => 
        ctx.language.contains("semitic") and ctx.position == "before"
    )
    let after = etymology_contexts.find(ctx => 
        ctx.language.contains("semitic") and ctx.position == "after"
    )
    
    if before != none or after != none [
        #if before != none [
            #render_text_items(before.text.items)
            
        ]
        
        #if after != none [
            #render_text_items(after.text.items)
            
        ]
    ]
}

#let has_content(etymology_contexts, lang) = {
    etymology_contexts.any(ctx => ctx.language.contains(lang))
}
#let etymology_item(item, apply_bold_italic: false) = {
    let formatted_text = if apply_bold_italic {
        strong(emph(item.text))
    } else if item.format == "italic" {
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

#let etymology_content(content, add_lang_spacing: false, apply_bold_italic: false) = {
    let result = []
    let prev_lang = none
    
    for item in content.items {
        if add_lang_spacing and prev_lang != none and prev_lang != item.lang.at(0) {
            result += [ ]
        }
        result += etymology_item(item, apply_bold_italic: apply_bold_italic)
        prev_lang = item.lang.at(0)
    }
    result
}

#let etymology_form(form) = {
    let result = []
    let prev_lang = none
    
    for item in form.items {
        if prev_lang != none and prev_lang != item.lang.at(0) {
            result += [ ]
        }
        let apply_bold_italic = item.lang.at(0) == "eng"
        result += etymology_item(item, apply_bold_italic: apply_bold_italic)
        prev_lang = item.lang.at(0)
    }
    result
}

#let etymology_gloss(gloss) = {
    let result = []
    for g in gloss {
        result += ['#etymology_content(g.content)']
    }
    result
}

#let etymology_bibliography(bib) = [
    \[#etymology_content(bib.content)\]
]

#let etymology_entry(etym) = {
    let result = [*#etym.language* ]
    
    if etym.preccomment != none {
        result += [#etym.preccomment ]
    }
    if etym.form != none {
        result += etymology_form(etym.form)
        result += [ ]
    }
    if etym.comment != none {
        result += etymology_content(etym.comment)
        result += [ ]
    }
    if etym.gloss != none {
        result += etymology_gloss(etym.gloss)
        result += [ ]
    }
    if etym.bibliography != none {
        result += etymology_bibliography(etym.bibliography)
    }
    
    result
}

#let etymologies(etymologies) = {
    let result = []
    for etym in etymologies {
        result += etymology_entry(etym)
        result += [ ]
    }
    result
}
#let etymology_context(ctx) = [
    
    #for item in ctx.text.items [#etymology_context_item(item)]
]

#let etymology_contexts(etymology_contexts) = [
    #for ctx in etymology_contexts [
        #etymology_context(ctx)
        
    ]
]
#let contributor(name, contribution) = [#name (#contribution)]
#let entry(data) = block[
   
    #entry_heading(
        data.metadata.headword,
        data.metadata.uid
    )
    #sedra_id(data.metadata.sedra_id)
    #basic_language_data(data.basic_language_data)
    #if "etymologies" in data [
        
        *Etymology:*
        #etymologies(data.etymologies)
        #align(center)[───────────────────]
    ]
    #text(size: 0.8em)[
        #aramaic_etymology(data.etymology_contexts)
        #if has_content(data.etymology_contexts, "aramaic") and has_content(data.etymology_contexts, "semitic") [
            
            #align(center)[───────────────────]
            
        ]
        #semitic_etymology(data.etymology_contexts)
        #if has_content(data.etymology_contexts, "semitic") [
            
            #align(center)[───────────────────]
            
        ]
    ]
    #data.metadata.comment
    #for (i, contr) in data.metadata.contributors.enumerate() [#text(size: 0.8em)[#contributor(contr.name, contr.contribution)]#if i < data.metadata.contributors.len() - 1 [, ]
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
