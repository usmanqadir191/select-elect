import 'package:get/get.dart';
import 'package:select_elect/model/local/JobMd/apply_job_model.dart';
import 'package:select_elect/model/local/JobMd/create_job_model.dart';

class JobBoardController extends GetxController {
  Rx<CreateJobModel> localCreateJob = CreateJobModel().obs;
  Rx<JobEducationMD> localJobEducation = JobEducationMD().obs;
  Rx<JobExperienceMd> localJobExperience = JobExperienceMd().obs;
  List<JobEducationMD> list = <JobEducationMD>[].obs;
  Rx<ApplyJobModel> localApplyJob = ApplyJobModel().obs;

  addEducationToList() {
    list.add(JobEducationMD(
        startYear: "2016",
        endYear: "2019",
        iStillStudy: false,
        instituteName: "Yale",
        degreeName: "Lawyer"));
    update();
    localApplyJob.value.educationList = list;
    update();
  }
}
