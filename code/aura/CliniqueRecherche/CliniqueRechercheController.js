({
    rechercheChange : function(component, event, helper) {
        var myEvent = $A.get("e.c:RechercheCliniqueChange");
        myEvent.setParams({ "searchKey": event.target.value });
        myEvent.fire();
    }
})
