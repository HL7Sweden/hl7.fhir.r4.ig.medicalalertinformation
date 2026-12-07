Profile: SEAlertInformationUncategorizedFlag
Parent: SEAlertInformationFlag
Title: "SE AlertInformation Uncategorized Flag"
Description: "Uncategorized medical alert information refers here to historically recorded medical alert information that does not meet the current requirements for information structure, as well as medical alert information that is not nationally agreed. This is documented using the document class in the reference model.

Since the information is not structured, Flag.code has no binding. The information is given as text in code.text, with a code in code.coding only if one is available.

[Mapping to UMI](StructureDefinition-SEAlertInformationUncategorizedFlag-mappings.html)"
* insert AlertInformationCategory(E, E1)

Instance: SEAlertInformationUncategorizedFlagExample
InstanceOf: SEAlertInformationUncategorizedFlag
Title: "Example: Uncategorized medical alert information"
Description: "Minimal example of historically recorded unstructured medical alert information."
* status = #active
* category[mainGroup] = SEAlertInformationCategoryCS#E
* category[subGroup] = SEAlertInformationCategoryCS#E1
* code.text = "Patienten har en historiskt angiven uppgift om överkänslighet mot jordnötter."
* subject = Reference(SEAlertInformationPatientExample)

Mapping:  SEAlertInformationUncategorizedFlagToUMI
Source:   SEAlertInformationUncategorizedFlag
Target: "https://www.ehalsomyndigheten.se/verksamhet/ndi/interoperabilitet/uppmarksamhetsinformation/"
Id:       UMI
Title:    "UMI"
Description: "Mapping from the elements of this profile to the classes and attributes of the information specification for medical alert information (UMI), version 6.1.2. The mappings for subject and category are the same for all medical alert information."
* insert UMICommonMapping
* code.text -> "Ej strukturanpassad uppmärksamhetsinformation(Dokument)" "The uncategorized medical alert information as text."
* period.start -> "Ej strukturanpassad uppmärksamhetsinformation(Dokument).dokumentationstidpunkt"
