class InfoQL {
  static const myInfo = r'''
    query {
      myInformation {
        aboutMe
        address
        addressStatus
        avatar
        birthDate
        driverLicenceA
        driverLicenceB
        driverLicenceC
        driverLicenceD
        driverLicenceE
        driverLicenceM
        email
        firstName
        gender
        haveTaxBook
        id
        isMarried
        lastName
        phone
        phone2
        salary
        registerNumber
      }
    }
  ''';

  static const myActivity = r'''
    query {
     myActivityRewards {
       description
       id
       name
       time
     }
    }
  ''';

  static const myComputerSkill = r'''
    query {
      myComputerSkills {
        id
        isCertificated
        name
        skill
      }
    }
  ''';

  static const myEnrollment = r'''
    query {
      myCourseEnrollments {
        certificate
        endAt
        id
        organization
        startAt
        subject
      }
    }
  ''';

  static const myEducation = r'''
    query {
     myEducations {
       endAt
       id
       mark
       occupation
       school
       startAt
       degree {
         id
         name
       }
     }
    }
  ''';

  static const myLanguageSkill = r'''
    query {
     myForeignLanguages {
       id
       listeningSkill
       mark
       name
       speakingSkill
       writingSkill
     }
    }
  ''';

  static const myCertificate = r'''
    query {
     myProfessionalCertifies {
       certificationEndDate
       certifiedDate
       id
       name
     }
    }
  ''';

  static const myWorkPlaces = r'''
    query {
     myWorkPractices {
       company
       doneWork
       id
       joinDate
       position
       resignationDate
       resignationReason
       salary
     }
    }
  ''';
}
