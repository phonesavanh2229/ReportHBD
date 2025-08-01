package Process;

import database.dao.DbHappyBirthday;
import database.obj.GetListHappyBirthday;
import java.time.LocalDate;

import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import org.apache.log4j.Logger;

public class ProcessHBD {

    private static final Logger logger = Logger.getLogger(ProcessHBD.class);

    public static List<GetListHappyBirthday> process(String roleFilter, String department) {

        List<GetListHappyBirthday> todayBirthdays = new ArrayList<>();
        List<GetListHappyBirthday> allBirthdays = DbHappyBirthday.getListHBD(department);
        LocalDate today = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");

        if (!allBirthdays.isEmpty()) {
            logger.info("List Birthdays " + today.format(formatter) + " today");

            for (GetListHappyBirthday birthdayInfo : allBirthdays) {
                LocalDate birthday = LocalDate.parse(birthdayInfo.getBirthday());


                if (birthday.getMonth() == today.getMonth() && birthday.getDayOfMonth() == today.getDayOfMonth()) {

                    if (roleFilter == null || birthdayInfo.getPosition().equalsIgnoreCase(roleFilter)) {
                        logger.info("===================================");
                        logger.info("Happy Birthday to  " + birthdayInfo.getName() + " !");
                        logger.info("Staff_Code: " + birthdayInfo.getStaff_code());
                        logger.info("Name: " + birthdayInfo.getName());
                        logger.info("Gender: " + birthdayInfo.getGender());
                        logger.info("BirthDay: " + birthday.format(formatter));

                        logger.info("Position: " + birthdayInfo.getPosition());
                        logger.info("Department: " + birthdayInfo.getDepartment());
                        logger.info("Phone number: " + birthdayInfo.getPhone_number());
                        logger.info("===================================");

                        todayBirthdays.add(birthdayInfo);
                    }
                }
            }
        } else {
            logger.info("No upcoming birthdays.");
        }
        return todayBirthdays;
    }

}
