Alias: $SCT = http://snomed.info/sct
Alias: $ICD = http://hl7.org/fhir/sid/icd-10

Profile: SEAlertInformationDecisionSpecialCareRoutineFlag
Parent: SEAlertInformationFlag
Title: "SE AlertInformation Decision Special Care Routine Flag"
Description: "For example, a decision made during an end-of-life care conversation (brytpunktssamtal) about palliative care at the end of life. This is documented using the decision class in the reference model. The decision is made by the patient, by healthcare professionals or jointly. Medical alert information about a decision on a special care routine is considered current if there is a documented decision on a special care routine that has not been revoked by a later documented decision. Note that decisions about cardiopulmonary resuscitation and life-sustaining treatment imply a special care routine when the attribute approval (bifall) has the value false, whereas decisions about palliative care, issuing of a prescription restriction and referral to a specific care unit imply a special care routine when approval has the value true.

In this guide, the codes in the value set express the decision itself, for example *läkarbeslut finns om att inte utföra hjärt-lungräddning* (doctor's decision not to perform cardiopulmonary resuscitation). Approval (bifall) = true therefore always gives Flag.status = active, and approval = false gives inactive, whatever the type of decision.

[Mapping to UMI](StructureDefinition-SEAlertInformationDecisionSpecialCareRoutineFlag-mappings.html)"
* code from SEAlertInformationDecisionSpecialCareRoutineSnomedCT (required)
* insert AlertInformationCategory(D, D2)
* extension contains DecisionDescription named descriptionOfDecision 0..1
* extension[descriptionOfDecision] ^short = "Description of the decision"

Instance: SEAlertInformationDecisionSpecialCareRoutineFlagExample
InstanceOf: SEAlertInformationDecisionSpecialCareRoutineFlag
Title: "Example: Decision special care routine"
Description: "Minimal example of a decision that can lead to a special care routine."
* status = #active
* category[mainGroup] = SEAlertInformationCategoryCS#D
* category[subGroup] = SEAlertInformationCategoryCS#D2
* code = $SCT#306103005 "Referral to department"
* code.text = "Hänvisning finns till en specifik vårdenhet"
* extension[descriptionOfDecision].valueAnnotation.text = "Vid akut försämring ska patienten hänvisas till hematologiska kliniken."
* subject = Reference(SEAlertInformationPatientExample)

ValueSet: SEAlertInformationDecisionSpecialCareRoutineSnomedCT
Id: 103491000052103
Title: "Decision Special Care Routine Snomed CT"
Description: "SNOMED CT codes for decisions that can lead to special care routine."
* ^experimental = false
* include $SESCT#"133571000052106" "utfärdande av förskrivningsrestriktion"
* include $SCT#306103005 "hänvisning till specifik vårdenhet"
* include $SESCT#"60741000052100" "läkarbeslut finns från brytpunktssamtal"
* include $SESCT#"61921000052102" "läkarbeslut finns om att inte utföra hjärt-lungräddning"
* include $SESCT#"61931000052100" "läkarbeslut finns om att avsluta livsuppehållande behandling"

Mapping:  SEAlertInformationDecisionSpecialCareRoutineFlagToUMI
Source:   SEAlertInformationDecisionSpecialCareRoutineFlag
Target: "https://www.ehalsomyndigheten.se/verksamhet/ndi/interoperabilitet/uppmarksamhetsinformation/"
Id:       UMI
Title:    "UMI"
Description: "Mapping from the elements of this profile to the classes and attributes of the information specification for medical alert information (UMI), version 6.1.2. The mappings for subject and category are the same for all medical alert information."
* insert UMICommonMapping
* code -> "Beslut som kan leda till särskild vårdrutin(Beslut).kod" "A code from the value set urval särskilda vårdrutiner utifrån fattade beslut, uppmärksamhetsinformation (103491000052103)."
* status -> "Beslut som kan leda till särskild vårdrutin(Beslut).bifall" "Flag.status is set as follows: approval (bifall) = true → active; approval = false → inactive. The codes express the decision itself (e.g. doctor's decision not to perform cardiopulmonary resuscitation), so this applies to all types of decision. entered-in-error is not used."
* period -> "Beslut som kan leda till särskild vårdrutin(Beslut).tidpunkt"
* extension[descriptionOfDecision] -> "Beslut som kan leda till särskild vårdrutin(Beslut).beskrivning"
