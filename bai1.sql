CALL CancelAppointment(1);

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE current_status VARCHAR(50);

    SELECT status INTO current_status
    FROM Appointments
    WHERE appointment_id = p_appointment_id;

    IF current_status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Không thể hủy lịch đã hoàn tất';
    ELSE
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
    END IF;
END //

DELIMITER ;