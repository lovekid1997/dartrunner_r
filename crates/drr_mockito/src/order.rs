//! The order of the members of an interface in analyzer 5 and 6.

use std::collections::{HashMap, HashSet};
use std::rc::Rc;

use dartr_element::{Ctx, EId, ElemRef, ElementId, InterfaceElement};
use dartr_link::dump;
use dartr_typesystem::inheritance_manager3::Name;
use dartr_typesystem::{TypeExt, member};
use drr_core::element::accessors;

/// The names of all members of a class: first its own, then those of its
/// supertypes. Classes read from a summary have the accessors of fields first,
/// then the declared ones, and methods before both.
#[derive(Default)]
pub struct Order {
    known: HashMap<EId<InterfaceElement>, Rc<Vec<Name>>>,
}

impl Order {
    pub fn of(&mut self, ctx: &Ctx<'_>, class: EId<InterfaceElement>) -> Rc<Vec<Name>> {
        if let Some(known) = self.known.get(&class) {
            return known.clone();
        }
        // For a class that extends itself.
        self.known.insert(class, Rc::default());
        let mut names = own_names(ctx, class);
        let mut seen: HashSet<Name> = names.iter().copied().collect();
        let supertype = ctx.element_supertype(class);
        let parents = (supertype.iter())
            .chain(ctx.element_superclass_constraints(class))
            .chain(ctx.element_mixins(class))
            .chain(ctx.element_interfaces(class));
        for &parent in parents {
            let Some(parent) = ctx.interface_element(parent) else {
                continue;
            };
            let inherited = self.of(ctx, parent);
            names.extend(inherited.iter().filter(|&&n| seen.insert(n)));
        }
        let names = Rc::new(names);
        self.known.insert(class, names.clone());
        names
    }
}

fn own_names(ctx: &Ctx<'_>, class: EId<InterfaceElement>) -> Vec<Name> {
    let data = ctx.interface(class);
    let mut out: Vec<ElementId> = data.methods.iter().map(|m| m.raw()).collect();
    out.extend(accessors(ctx, class));
    let library = ctx.element_data(class.raw()).and_then(|d| d.library);
    let members = out.into_iter().filter(|&e| !dump::is_static(ctx, e));
    members
        .filter_map(|e| member::lookup_name(ctx, ElemRef::Base(e)))
        .map(|name| Name::for_library(ctx, library, &name))
        .collect()
}
