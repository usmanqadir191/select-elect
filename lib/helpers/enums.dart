// ignore_for_file: constant_identifier_names
enum UserDataEnums { fName, lName, email, phone, password, confirmPassword, currentPassword }

enum PoliticianNameEnums { prefix, firstName, middleName, lastName, suffix }

enum PoliticianOfficialInfoEnums {
  about,
  email,
  dateOfBirth,
  phoneNumber,
  streetAddress,
  gender,
  officialWebsite,
  facebookLink,
  twitterLink,
  linkedInLink,
  youtubeLink
}

enum PartyDetailEnums {
  name,
  affiliation,
  partyLevel,
  stateName,
  county,
  about,
  partyPosition,
  ideology,
  spectrum,
  missionStatement,
  geographicalLevel,
  partisanship,
  partyAffiliation,
  organizationIdeology,
  typeOfOrganization,
  address,
}

enum PartyContactInfoEnums {
  officialWebsite,
  facebookLink,
  twitterLink,
  linkedInLink,
  youtubeLink,
  email,
  phone,
}

enum VendorContactInfoEnums {
  officialWebsite,
  facebookLink,
  twitterLink,
  linkedInLink,
  youtubeLink,
  address,
  email,
  phone,
  tags,
}

enum VendorDetailEnums { name, about, unionShop, cityId, stateId, services }

enum ProductDetailsEnums {
  name,
  categoryName,
  subCategoryName,
  categoryId,
  subCategoryId,
  isTopProduct,
  price,
  description
}

enum AddNewMemberEnum { status, email, address }

enum AddCampaignDetailEnum { campaignName, email, phoneNo, website, bankAccount, address, about }

enum AddEventDetailEnum { name, category, partyAffiliation, location, politicalLevel, description }

enum AddEventScheduleEnum {
  startDate,
  endDate,
  startTime,
  endTime,
}

enum AddMeetingEnums { agenda, date, startTime, endTime, type, venue, meetingLink, description }

enum PageTypeEnums {
  Political_Party,
  Politician,
  Organization,
  Business,
  User,
  Page,
  Post,
  Comment,
  jobs,
  Event,
  Issue,
  Compare,
}

enum VolunteerTypeEnums { candidate, party, organization }

///Followable type enums
///
enum FollowablePlaces {
  politicianDetail,
  partyDetails,
  organizationDetails,
  businessDetails,
  userDetails,
  issueDetails,
  generalSearch,
  discoverSearch,
  discoverMain,
  discoverSeeAll,
  newsFeedListing,
  userLikesListing,
  userFollowersListing,
  pageFollowersListing,
  pageLikesListing,
  postCommentsLikesListing,
  postSharesListing,
  evenHost,
  associatedPoliticians
}

///verification documents enums
///
enum VerificationDocumentsEnums {
  state_id,
  passport_id,
  driving_license_id,
}

enum StatesEnums {
  Followers,
  Followings,
  Likers,
  Likings,
  Endorsements,
  Endorsed,
  Volunteers,
  Volunteered,
  Shares,
}

///device type enums
enum DeviceTypeEnums { ios, android }

///post media type enums
enum MediaTypeEnum { image, video }

///post privacy enums
//
enum PostPrivacyEnum { public, followers, private }

enum TimeDifferenceEnums {
  now,
  sec,
  secs,
  min,
  mins,
  hr,
  hrs,
  yesterday,
}

enum NotificationStatuses { read, unread }

enum TimelineTypeEnums {
  Newsfeed,
  PoliticianTimeline,
  PartyTimeline,
  BusinessTimeline,
  UserTimeline,
  IssueTimeline,
  EventTimeline,
  Search,
}

enum CategoryType { product, event }

enum ReportProblemEnum { title, description }

enum ReportTypeEnums { Comment, Post, User, Event }

enum IssueTypeEnums { general, custom, report }

enum MeetingStatusEnums { manage, upcoming, past }
