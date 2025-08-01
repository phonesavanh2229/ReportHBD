package common;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 *
 * @author stl_sdd_phonesavanh
 */
public class Common {

    private static final String countryCode = "856";

    public static String standardISDN(String msisdn) {
        try {
            // ถ้าหมายเลขเริ่มต้นด้วย countryCode (856), ตัดออก
            if (msisdn.startsWith(countryCode)) {
                return msisdn.substring(countryCode.length());
            } // ถ้าหมายเลขเริ่มต้นด้วย "0", ตัด "0" ออก
            else if (msisdn.startsWith("0")) {
                return msisdn.substring(1);
            } else if (msisdn.startsWith("2")) {
                return "20" + msisdn.substring(2);
            }// ถ้าหมายเลขยาวเกินหรือน้อยกว่า 8 หลัก, ตัดให้ได้รูปแบบที่ต้องการ
            else if (msisdn.length() >= 8) {
                return "20" + msisdn;
            }
            // คืนค่าหมายเลขเดิมถ้าไม่ตรงกับเงื่อนไขข้างต้น
            return msisdn;
        } catch (Exception ex) {
            return null;
        }
    }

}
