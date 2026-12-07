Alias: $SCT = http://snomed.info/sct
Alias: $ICD = http://hl7.org/fhir/sid/icd-10

Profile: SEAlertInformationPresenceOfInfectiousAgentFlag
Parent: SEAlertInformationFlag
Title: "SE AlertInformation Presence of Infectious Agent Flag"
Description: "That the patient carries, or does not carry, an infectious agent, i.e. disease-causing organisms that cause infectious diseases, such as viruses, bacteria, fungi and certain parasites. This is documented using the observation class in the reference model. Medical alert information about a specific infectious agent is considered current if there is a documented presence of the infectious agent in the patient, and no later record stating that the patient no longer carries it. The infectious agents that need to be highlighted are listed in the [value set for presence of infectious agent](ValueSet-1.2.752.116.3.1.16.1.5.html).

[Mapping to UMI](StructureDefinition-SEAlertInformationPresenceOfInfectiousAgentFlag-mappings.html)"
* code from SEAlertInformationPresenceOfInfectiousAgentVS (required)
* insert AlertInformationCategory(B, B1)

Instance: SEAlertInformationPresenceOfInfectiousAgentFlagExample
InstanceOf: SEAlertInformationPresenceOfInfectiousAgentFlag
Title: "Example: Presence of infectious agent"
Description: "Minimal example of medical alert information about presence of an infectious agent."
* status = #active
* category[mainGroup] = SEAlertInformationCategoryCS#B
* category[subGroup] = SEAlertInformationCategoryCS#B1
* code = $SCT#432415000 "MRSA (methicillin resistant Staphylococcus aureus) carrier"
* code.text = "MRSA (meticillinresistenta Staphylococcus aureus)"
* subject = Reference(SEAlertInformationPatientExample)

ValueSet: SEAlertInformationPresenceOfInfectiousAgentVS
Id: 1.2.752.116.3.1.16.1.5
Title: "Alert Information – Presence of Infectious Agent"
Description: "Codes for medical alert information about presence of infectious agent (Uppmärksamhetsinformation Förekomst av smittämne): the SNOMED CT subset. The code list for medical alert information also gives combinations of ICD-10-SE codes for presence of infectious agent (Förekomst av smittämne ICD-10-SE, 1.2.752.116.3.1.16.1.5.1); they are not part of this guide yet."
* ^experimental = false
* include codes from valueset SESCTInfectiousAgentAlertInformationVS

ValueSet: SESCTInfectiousAgentAlertInformationVS
Id: 59851000052108
Title: "Presence of Infectious Agent Snomed CT"
Description: "SNOMED CT codes for medical alert information about presence of infectious agent."
* ^experimental = false
* include $SCT#432415000 "bärare av meticillinresistent Staphylococcus aureus"
* include $SCT#431109006 "bärare av vankomycinresistenta enterokocker"
* include $SCT#762988003 "bärare av ESBL-producerande bakterier"
* include $SESCT#"61751000052107" "bärare av ESBL- och karbapenemasproducerande bakterier"

Mapping:  SEAlertInformationPresenceOfInfectiousAgentFlagToUMI
Source:   SEAlertInformationPresenceOfInfectiousAgentFlag
Target: "https://www.ehalsomyndigheten.se/verksamhet/ndi/interoperabilitet/uppmarksamhetsinformation/"
Id:       UMI
Title:    "UMI"
Description: "Mapping from the elements of this profile to the classes and attributes of the information specification for medical alert information (UMI), version 6.1.2. The mappings for subject and category are the same for all medical alert information."
* insert UMICommonMapping
* code -> "Förekomst av smittämne(Observation).värde" "A code from the value set Uppmärksamhetsinformation Förekomst av smittämne (1.2.752.116.3.1.16.1.5), for example MRSA."
* status -> "Förekomst av smittämne(Observation).status, negation" "Flag.status is set as follows: observed presence (observerad förekomst) and negation = false → active; observed presence and negation = true → inactive. entered-in-error is not used."
* period -> "Förekomst av smittämne(Observation).tid"
