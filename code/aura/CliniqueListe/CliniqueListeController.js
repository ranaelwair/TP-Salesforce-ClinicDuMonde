({
    doInit : function(component, event, helper) {
        helper.charger(component, "c.findAll", {});
    },
    rechercheChange : function(component, event, helper) {
        var searchKey = event.getParam("searchKey");
        component.set("v.derniereRecherche", searchKey);
        helper.charger(component, "c.findByName", { "searchKey": searchKey });
    },
    selectionner : function(component, event, helper) {
        var li = event.currentTarget;
        var id = li.dataset.id;
        component.set("v.selectedId", id);
        var myEvent = $A.get("e.c:CliniqueSelectionnee");
        myEvent.setParams({ "clinicId": id, "clinicName": li.dataset.name });
        myEvent.fire();
    }
})
