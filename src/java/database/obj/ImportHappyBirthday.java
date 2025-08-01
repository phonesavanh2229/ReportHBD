/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package database.obj;

import java.util.Date;

/**
 *
 * @author stl_sdd_phonesavanh
 */
public class ImportHappyBirthday {
       public static final String ID = "ID";
    public static final String STAFF_CODE = "STAFF_CODE";
    public static final String NAME = "NAME";
    public static final String GENDER = "GENDER";
    public static final String OBJECT = "OBJECT";
    public static final String POSITION = "POSITION";
    public static final String UNIT = "UNIT";
    public static final String TEL_LA = "TEL_LA";
    public static final String TEL_VN = "TEL_VN";
    public static final String MAIL = "MAIL";
    public static final String BIRTH_DAY = "BIRTH_DAY";
    public static final String BIRTH_MONTH = "BIRTH_MONTH";
    private Long id;
    private String staffCode;
    private String name;
    private String gender;
    private String object;
    private String position;
    private String unit;
    private String tel_la;
    private String tel_vn;
    private String mail;
    private long day;
    private long moth;
    private Date today;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getStaffCode() {
        return staffCode;
    }

    public void setStaffCode(String staffCode) {
        this.staffCode = staffCode;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getObject() {
        return object;
    }

    public void setObject(String object) {
        this.object = object;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getTel_la() {
        return tel_la;
    }

    public void setTel_la(String tel_la) {
        this.tel_la = tel_la;
    }

    public String getTel_vn() {
        return tel_vn;
    }

    public void setTel_vn(String tel_vn) {
        this.tel_vn = tel_vn;
    }

    public String getMail() {
        return mail;
    }

    public void setMail(String mail) {
        this.mail = mail;
    }

    public long getDay() {
        return day;
    }

    public void setDay(long day) {
        this.day = day;
    }

    public long getMoth() {
        return moth;
    }

    public void setMoth(long moth) {
        this.moth = moth;
    }

    public Date getToday() {
        return today;
    }

    public void setToday(Date today) {
        this.today = today;
    }
}
