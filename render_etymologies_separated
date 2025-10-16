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
#let entry(data) = block[
    #entry_heading(data.metadata.headword, data.metadata.uid)
    #sedra_id(data.metadata.sedra_id)
    #basic_language_data(data.basic_language_data)

    // 1. Borrowed
    #if "etymologies" in data and data.etymologies.len() > 0 [
        #let borrowed = data.etymologies.filter(etym => etym.language.starts-with("< "))
        #if borrowed.len() > 0 [
            [*Borrowed:* ]
            #for etym in borrowed [
                #etymology_entry(etym, short_form: true)
                #linebreak()
            ]
            #align(center)[───────────────────]
        ]
    ]

    // 2. Aramaic etymology
    #if "etymologies" in data [
        #let aramaic = data.etymologies.filter(etym => is_aramaic(etym.language))
        #if aramaic.len() > 0 [
            [*Aramaic Etymology:* ]
            #for etym in aramaic [
                #etymology_entry(etym)
            ]
            #align(center)[───────────────────]
        ]
    ]

    // 3. Aramaic before+after
    #aramaic_etymology(data.etymology_contexts)
    #if has_content(data.etymology_contexts, "aramaic") [
        #align(center)[───────────────────]
    ]

    // 4. Semitic etymology
    #if "etymologies" in data [
        #let semitic = data.etymologies.filter(etym => is_semitic(etym.language))
        #if semitic.len() > 0 [
            [*Semitic Etymology:* ]
            #for etym in semitic [
                #etymology_entry(etym)
            ]
            #align(center)[───────────────────]
        ]
    ]

    // 5. Semitic before+after
    #semitic_etymology(data.etymology_contexts)
    #if has_content(data.etymology_contexts, "semitic") [
        #align(center)[───────────────────]
    ]

    // 6. Iranian etymology
    #if "etymologies" in data [
        #let iranian = data.etymologies.filter(etym => is_iranian(etym.language))
        #if iranian.len() > 0 [
            [*Iranian Etymology:* ]
            #for etym in iranian [
                #etymology_entry(etym)
            ]
            #align(center)[───────────────────]
        ]
    ]

    // 7. Iranian before+after
    #iranian_etymology(data.etymology_contexts)
    #if has_content(data.etymology_contexts, "iranian") [
        #align(center)[───────────────────]
    ]

    // 8. Greek etymology
    #if "etymologies" in data [
        #let greek = data.etymologies.filter(etym => is_greek(etym.language))
        #if greek.len() > 0 [
            [*Greek Etymology:* ]
            #for etym in greek [
                #etymology_entry(etym)
            ]
            #align(center)[───────────────────]
        ]
    ]

    // 9. Greek before+after
    #greek_etymology(data.etymology_contexts)
    #if has_content(data.etymology_contexts, "greek") [
        #align(center)[───────────────────]
    ]

    // 10. Others
    #if "etymologies" in data [
        #let others = data.etymologies.filter(etym =>
            not etym.language.starts-with("< ") and
            not is_aramaic(etym.language) and
            not is_semitic(etym.language) and
            not is_iranian(etym.language) and
            not is_greek(etym.language)
        )
        #if others.len() > 0 [
            [*Other Etymologies:* ]
            #for etym in others [
                #etymology_entry(etym)
            ]
        ]
    ]

    // Metadata section
    #data.metadata.comment
    #for (i, contr) in data.metadata.contributors.enumerate() [
        #text(size: 0.8em)[#contributor(contr.name, contr.contribution)]
        #if i < data.metadata.contributors.len() - 1 [, ]
    ]
]
#let iranian_etymology(etymology_contexts) = {
    let before = etymology_contexts.find(ctx =>
        ctx.language.contains("iranian") and ctx.position == "before"
    )
    let after = etymology_contexts.find(ctx =>
        ctx.language.contains("iranian") and ctx.position == "after"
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

#let greek_etymology(etymology_contexts) = {
    let before = etymology_contexts.find(ctx =>
        ctx.language.contains("greek") and ctx.position == "before"
    )
    let after = etymology_contexts.find(ctx =>
        ctx.language.contains("greek") and ctx.position == "after"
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
    let text_content = item.text
    
    // Replace curly quotes with straight quotes
    text_content = text_content.replace("'", "'").replace("'", "'")
    
    let formatted_text = if item.format == "subscript" {
        sub(text_content)
    } else if apply_bold_italic {
        strong(emph(text_content))
    } else if item.format == "italic" {
        emph(text_content)
    } else if item.format == "bold" {
        strong(text_content)
    } else {
        text_content
    }
    
    if item.lang.at(0) == "syc" {
        syc(formatted_text)
    } else {
        formatted_text
    }
}

#let normalize_lang(lang) = {
    // Remove "< " or "Cf. " prefix for sorting
    if lang.starts-with("< ") {
        lang.slice(2)
    } else if lang.starts-with("Cf. ") {
        lang.slice(4)
    } else {
        lang
    }
}

#let is_aramaic(lang) = {
    let normalized = normalize_lang(lang)
    normalized in ("PrArm", "Arm", "OA", "OfA", "QA", "JA", "Nab", "PA", "BA", "TO", "HA", "SA", "JPA", "JBA", "CPA", "M", "CU", "CNE", "WNA", "NM", "T", "TVW", "ŠS", "Ml", "JNA", "JNAB", "B")
}

#let is_semitic(lang) = {
    let normalized = normalize_lang(lang)
    normalized in ("Sem Etymology:", "<SEM>", "Akk", "Ebl", "EA", "Hbr", "Amm", "Edom", "Mo", "Pho", "Pun", "Ugr", "DA", "Sam", "Arb", "Saf", "Had", "Min", "Qat", "Sab", "Gez", "Tgr", "Tna", "Amh", "Cha", "End", "Enn", "Gaf", "Gog", "Gyt", "Har", "Muh", "Sel", "Sod", "Wol", "Zwy", "Hrs", "Jib", "Mhr", "Soq")
}

#let is_iranian(lang) = {
    let normalized = normalize_lang(lang)
    normalized in ("Av", "EMP", "ENP", "Sogd", "Pers", "Parth", "Pahl", "OP", "OIr", "NP", "MP", "MIr", "ManParth", "ManMP", "ManSogd", "Krd", "Khw", "Jud-Pers", "Ir", "Indo-Ir", "Yazgh", "Saka", "Oss", "OInd", "Med", "Khot", "MP Inscr", "Bact", "Bal", "<ALT MP>", "<IR>", "Ir Etymology:")
}

#let is_greek(lang) = {
    let normalized = normalize_lang(lang)
    normalized in ("Gr Etymology:", "Gr Etym", "Gr", "<GRK>", "Lat", "<LAT>")
}

#let etymology_content(content, add_lang_spacing: false, apply_bold_italic: false, remove_italic_from_punct: false) = {
    let result = []
    let prev_lang = none
    
    for item in content.items {
        if add_lang_spacing and prev_lang != none and prev_lang != item.lang.at(0) {
            result += [ ]
        }
        
        if remove_italic_from_punct and item.format == "italic" {
            // Split text into parts, keeping punctuation non-italic but bold if original was bold
            let text = item.text.replace("'", "'").replace("'", "'")
            let parts = ()
            let current = ""
            
            for char in text.clusters() {
                if char in ("(", ")", "[", "]", ",", ".", ";", ":", "!", "?") {
                    if current != "" {
                        parts.push((text: current, is_punct: false))
                        current = ""
                    }
                    parts.push((text: char, is_punct: true))
                } else {
                    current += char
                }
            }
            if current != "" {
                parts.push((text: current, is_punct: false))
            }
            
            for part in parts {
                if part.is_punct {
                    // Punctuation is never italic, but keep bold if needed
                    if apply_bold_italic {
                        result += strong(part.text)
                    } else {
                        result += part.text
                    }
                } else {
                    let formatted = if apply_bold_italic {
                        strong(emph(part.text))
                    } else {
                        emph(part.text)
                    }
                    
                    if item.lang.at(0) == "syc" {
                        result += syc(formatted)
                    } else {
                        result += formatted
                    }
                }
            }
        } else if item.format == "subscript" {
            result += sub(item.text.replace("'", "'").replace("'", "'"))
        } else {
            result += etymology_item(item, apply_bold_italic: apply_bold_italic)
        }
        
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
        
        // Process text with punctuation handling for form
        let text = item.text.replace("'", "'").replace("'", "'")
        let parts = ()
        let current = ""
        
        for char in text.clusters() {
            if char in ("(", ")", "[", "]", ",", ".", ";", ":", "!", "?") {
                if current != "" {
                    parts.push((text: current, is_punct: false))
                    current = ""
                }
                parts.push((text: char, is_punct: true))
            } else {
                current += char
            }
        }
        if current != "" {
            parts.push((text: current, is_punct: false))
        }
        
        for part in parts {
            if part.is_punct {
                // Punctuation: never italic, but keep bold if needed
                if apply_bold_italic {
                    result += strong(part.text)
                } else if item.format == "bold" {
                    result += strong(part.text)
                } else {
                    result += part.text
                }
            } else {
                let formatted = if item.format == "subscript" {
                    sub(part.text)
                } else if apply_bold_italic {
                    strong(emph(part.text))
                } else if item.format == "italic" {
                    emph(part.text)
                } else if item.format == "bold" {
                    strong(part.text)
                } else {
                    part.text
                }
                
                if item.lang.at(0) == "syc" {
                    result += syc(formatted)
                } else {
                    result += formatted
                }
            }
        }
        
        prev_lang = item.lang.at(0)
    }
    result
}

#let etymology_gloss(gloss) = {
    let result = []
    for g in gloss {
        result += ['#etymology_content(g.content, remove_italic_from_punct: true)']
    }
    result
}

#let etymology_bibliography(bib) = [
    \[#etymology_content(bib.content, remove_italic_from_punct: true)\]
]

#let etymology_entry(etym, short_form: false) = {
    let result = [*#etym.language* ]
    
    if not short_form {
        if etym.preccomment != none {
            result += [#etym.preccomment ]
        }
    }
    
    if etym.form != none {
        result += etymology_form(etym.form)
        result += [ ]
    }
    
    if not short_form {
        if etym.comment != none {
            result += etymology_content(etym.comment, remove_italic_from_punct: true)
            result += [ ]
        }
    }
    
    if etym.gloss != none {
        result += etymology_gloss(etym.gloss)
        if not short_form {
            result += [ ]
        }
    }
    
    if not short_form and etym.bibliography != none {
        result += etymology_bibliography(etym.bibliography)
    }
    
    result
}

#let etymologies(etymologies) = {
    // Separate etymologies into sections
    let borrowed = ()
    let aramaic = ()
    let semitic = ()
    let iranian = ()
    let greek = ()
    let others = ()
    
    for etym in etymologies {
        let lang = etym.language
        
        // Check if it starts with "< "
        if lang.starts-with("< ") {
            borrowed.push(etym)
        }
        
        // Categorize based on language
        if is_aramaic(lang) {
            aramaic.push(etym)
        } else if is_semitic(lang) {
            semitic.push(etym)
        } else if is_iranian(lang) {
            iranian.push(etym)
        } else if is_greek(lang) {
            greek.push(etym)
        } else {
            others.push(etym)
        }
    }
    
    let result = []
    
    // Section 1: Borrowed etymologies (short form)
    if borrowed.len() > 0 {
        for etym in borrowed {
            result += etymology_entry(etym, short_form: true)
            result += [ ]
        }
        result += linebreak()
    }
    
    // Section 2: Aramaic
    if aramaic.len() > 0 {
        result += [*Arm Etymology:* ]
        for etym in aramaic {
            result += etymology_entry(etym)
            result += [ ]
        }
        result += linebreak()
    }
    
    // Section 3: Semitic
    if semitic.len() > 0 {
        for etym in semitic {
            result += etymology_entry(etym)
            result += [ ]
        }
        result += linebreak()
    }
    
    // Section 4: Iranian
    if iranian.len() > 0 {
        for etym in iranian {
            result += etymology_entry(etym)
            result += [ ]
        }
        result += linebreak()
    }
    
    // Section 5: Greek
    if greek.len() > 0 {
        for etym in greek {
            result += etymology_entry(etym)
            result += [ ]
        }
        result += linebreak()
    }
    
    // Section 6: Others
    if others.len() > 0 {
        for etym in others {
            result += etymology_entry(etym)
            result += [ ]
        }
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
    #entry_heading(data.metadata.headword, data.metadata.uid)
    #sedra_id(data.metadata.sedra_id)
    #basic_language_data(data.basic_language_data)

    // 1. Borrowed
    #if "etymologies" in data and data.etymologies.len() > 0 [
        #let borrowed = data.etymologies.filter(etym => etym.language.starts-with("< "))
        #if borrowed.len() > 0 [
            [*Borrowed:* ]
            #for etym in borrowed [
                #etymology_entry(etym, short_form: true)
                #linebreak()
            ]
            #align(center)[───────────────────]
        ]
    ]

    // 2. Aramaic etymology
    #if "etymologies" in data [
        #let aramaic = data.etymologies.filter(etym => is_aramaic(etym.language))
        #if aramaic.len() > 0 [
            *Aramaic Etymology:* 
            #for etym in aramaic [
                #etymology_entry(etym)
            ]
        ]
    ]

    // 3. Aramaic before+after
    #text(size: 0.8em)[
        #aramaic_etymology(data.etymology_contexts)]
        #if has_content(data.etymology_contexts, "aramaic") [
            #align(center)[───────────────────]
        ]

    // 4. Semitic etymology
    #if "etymologies" in data [
        #let semitic = data.etymologies.filter(etym => is_semitic(etym.language))
        #if semitic.len() > 0 [
            #for etym in semitic [
                #etymology_entry(etym)
            ]
        ]
    ]

    // 5. Semitic before+after
    #text(size: 0.8em)[
        #semitic_etymology(data.etymology_contexts)]
        #if has_content(data.etymology_contexts, "semitic") [
            #align(center)[───────────────────]
        ]

    // 6. Iranian etymology
    #if "etymologies" in data [
        #let iranian = data.etymologies.filter(etym => is_iranian(etym.language))
        #if iranian.len() > 0 [
            #for etym in iranian [
                #etymology_entry(etym)
            ]
        ]
    ]

    // 7. Iranian before+after
    #text(size: 0.8em)[
        #iranian_etymology(data.etymology_contexts)]
        #if has_content(data.etymology_contexts, "iranian") [
            #align(center)[───────────────────]
        ]

    // 8. Greek etymology
    #if "etymologies" in data [
        #let greek = data.etymologies.filter(etym => is_greek(etym.language))
        #if greek.len() > 0 [
            #for etym in greek [
                #etymology_entry(etym)
            ]
        ]
    ]

    // 9. Greek before+after
    #text(size: 0.8em)[
        #greek_etymology(data.etymology_contexts)]
        #if has_content(data.etymology_contexts, "greek") [
         #align(center)[───────────────────]
        ]

    // 10. Others
    #if "etymologies" in data [
        #let others = data.etymologies.filter(etym =>
            not etym.language.starts-with("< ") and
            not is_aramaic(etym.language) and
            not is_semitic(etym.language) and
            not is_iranian(etym.language) and
            not is_greek(etym.language)
        )
        #if others.len() > 0 [
            #for etym in others [
                #etymology_entry(etym)
            ]
        ]
    ]

    // Metadata section
    #data.metadata.comment
    #for (i, contr) in data.metadata.contributors.enumerate() [
        #text(size: 0.8em)[#contributor(contr.name, contr.contribution)]#if i < data.metadata.contributors.len() - 1 [, ]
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
