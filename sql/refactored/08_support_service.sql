-- ============================================================================
-- SIMAK SUPPORT SERVICE
-- Database: simak_support
-- Version: 1.0
-- Created: 2025-11-11
-- Description: Service untuk helpdesk, chat, banner, API keys, dan system logs
-- Dependencies: simak_masterdata, simak_student, simak_hrm
-- ============================================================================

-- Drop database if exists
DROP DATABASE IF EXISTS `simak_support`;

-- Create database
CREATE DATABASE `simak_support` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE `simak_support`;

-- ============================================================================
-- SECTION 1: REFERENCE TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_issue_categories
-- Source: wastu_service_kendala
-- Description: Master data kategori kendala/issue
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_issue_categories` (
  `id_issue_category` INT(11) NOT NULL AUTO_INCREMENT,
  `nama_category` VARCHAR(100) NOT NULL,
  `deskripsi` TEXT NULL,
  `sort_order` TINYINT(3) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_issue_category`),
  KEY `idx_sort_order` (`sort_order`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kategori issue';

-- Initial data
INSERT INTO `ref_issue_categories` (`nama_category`, `deskripsi`, `sort_order`) VALUES
('Akun & Login', 'Masalah login, lupa password, akses ditolak', 1),
('KRS', 'Masalah pengisian KRS, mata kuliah, jadwal', 2),
('Pembayaran', 'Masalah pembayaran kuliah, beasiswa', 3),
('Nilai', 'Masalah nilai, transkrip, KHS', 4),
('Akademik', 'Masalah umum akademik, cuti, pindah prodi', 5),
('MBKM', 'Masalah program MBKM', 6),
('Teknis', 'Masalah teknis sistem, error, bug', 7),
('Lainnya', 'Masalah lain yang tidak terkategori', 99);

-- ============================================================================
-- SECTION 2: TICKETING SYSTEM (HELPDESK)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: tickets
-- Source: wastu_service_title
-- Description: Helpdesk ticketing system
-- ----------------------------------------------------------------------------
CREATE TABLE `tickets` (
  `id_ticket` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_ticket` VARCHAR(20) NOT NULL UNIQUE,
  `id_user` INT(11) NOT NULL COMMENT 'User yang membuat ticket',
  `user_type` ENUM('MAHASISWA','DOSEN','STAFF') NOT NULL,
  `id_issue_category` INT(11) NOT NULL,
  
  -- Detail Issue
  `judul_ticket` VARCHAR(255) NOT NULL,
  `deskripsi` TEXT NOT NULL,
  
  -- Priority & Status
  `priority` ENUM('LOW','MEDIUM','HIGH','URGENT') NOT NULL DEFAULT 'MEDIUM',
  `status_ticket` ENUM('OPEN','IN_PROGRESS','WAITING_RESPONSE','RESOLVED','CLOSED','INVALID') NOT NULL DEFAULT 'OPEN',
  
  -- Assignment
  `assigned_to` INT(11) NULL COMMENT 'ID staff yang handle',
  `assigned_at` TIMESTAMP NULL DEFAULT NULL,
  
  -- Rating
  `rating` TINYINT(1) NULL COMMENT 'Rating 1-5',
  `feedback` TEXT NULL,
  
  -- Timestamps
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `closed_at` TIMESTAMP NULL DEFAULT NULL,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_ticket`),
  UNIQUE KEY `uk_kode_ticket` (`kode_ticket`),
  KEY `idx_id_user` (`id_user`),
  KEY `idx_id_issue_category` (`id_issue_category`),
  KEY `idx_status_ticket` (`status_ticket`),
  KEY `idx_priority` (`priority`),
  KEY `idx_assigned_to` (`assigned_to`),
  KEY `idx_created_at` (`created_at`),
  
  CONSTRAINT `fk_ticket_category` FOREIGN KEY (`id_issue_category`) REFERENCES `ref_issue_categories` (`id_issue_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Helpdesk tickets';

-- ----------------------------------------------------------------------------
-- Table: ticket_messages
-- Source: wastu_service_chat
-- Description: Chat/messages dalam ticket
-- ----------------------------------------------------------------------------
CREATE TABLE `ticket_messages` (
  `id_message` INT(11) NOT NULL AUTO_INCREMENT,
  `id_ticket` INT(11) NOT NULL,
  `id_sender` INT(11) NOT NULL,
  `sender_type` ENUM('MAHASISWA','DOSEN','STAFF','SYSTEM') NOT NULL,
  `message` TEXT NOT NULL,
  `is_internal_note` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1 = catatan internal (tidak terlihat user)',
  `is_read` TINYINT(1) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_message`),
  KEY `idx_id_ticket` (`id_ticket`),
  KEY `idx_id_sender` (`id_sender`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `fk_message_ticket` FOREIGN KEY (`id_ticket`) REFERENCES `tickets` (`id_ticket`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Messages dalam ticket';

-- ----------------------------------------------------------------------------
-- Table: ticket_attachments
-- Description: File attachment dalam ticket
-- ----------------------------------------------------------------------------
CREATE TABLE `ticket_attachments` (
  `id_attachment` INT(11) NOT NULL AUTO_INCREMENT,
  `id_ticket` INT(11) NOT NULL,
  `id_message` INT(11) NULL COMMENT 'Attachment dari message tertentu',
  `file_name` VARCHAR(255) NOT NULL,
  `file_path` VARCHAR(500) NOT NULL,
  `file_size` INT(11) NOT NULL,
  `file_type` VARCHAR(50) NOT NULL,
  `uploaded_by` INT(11) NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_attachment`),
  KEY `idx_id_ticket` (`id_ticket`),
  KEY `idx_id_message` (`id_message`),
  CONSTRAINT `fk_attachment_ticket` FOREIGN KEY (`id_ticket`) REFERENCES `tickets` (`id_ticket`) ON DELETE CASCADE,
  CONSTRAINT `fk_attachment_message` FOREIGN KEY (`id_message`) REFERENCES `ticket_messages` (`id_message`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Ticket attachments';

-- ============================================================================
-- SECTION 3: LIVE CHAT SYSTEM
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: chat_users
-- Source: wastu_chat_user
-- Description: Users yang bisa akses live chat
-- ----------------------------------------------------------------------------
CREATE TABLE `chat_users` (
  `id_chat_user` INT(11) NOT NULL AUTO_INCREMENT,
  `id_user_simak` INT(11) NOT NULL COMMENT 'ID user asli (mahasiswa/dosen/staff)',
  `user_type` ENUM('MAHASISWA','DOSEN','STAFF') NOT NULL,
  `display_name` VARCHAR(100) NULL,
  `avatar` VARCHAR(255) NULL,
  `is_online` TINYINT(1) NOT NULL DEFAULT 0,
  `last_seen` TIMESTAMP NULL DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_chat_user`),
  UNIQUE KEY `uk_user_simak_type` (`id_user_simak`, `user_type`),
  KEY `idx_is_online` (`is_online`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Chat users';

-- ----------------------------------------------------------------------------
-- Table: chat_conversations
-- Description: Conversation/room antara 2 users
-- ----------------------------------------------------------------------------
CREATE TABLE `chat_conversations` (
  `id_conversation` INT(11) NOT NULL AUTO_INCREMENT,
  `id_user_1` INT(11) NOT NULL COMMENT 'FK to chat_users',
  `id_user_2` INT(11) NOT NULL COMMENT 'FK to chat_users',
  `last_message` TEXT NULL,
  `last_message_at` TIMESTAMP NULL DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_conversation`),
  UNIQUE KEY `uk_users` (`id_user_1`, `id_user_2`),
  KEY `idx_id_user_1` (`id_user_1`),
  KEY `idx_id_user_2` (`id_user_2`),
  KEY `idx_last_message_at` (`last_message_at`),
  CONSTRAINT `fk_conv_user1` FOREIGN KEY (`id_user_1`) REFERENCES `chat_users` (`id_chat_user`) ON DELETE CASCADE,
  CONSTRAINT `fk_conv_user2` FOREIGN KEY (`id_user_2`) REFERENCES `chat_users` (`id_chat_user`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Chat conversations';

-- ----------------------------------------------------------------------------
-- Table: chat_messages
-- Source: wastu_chat_content
-- Description: Chat messages
-- ----------------------------------------------------------------------------
CREATE TABLE `chat_messages` (
  `id_chat_message` INT(11) NOT NULL AUTO_INCREMENT,
  `id_conversation` INT(11) NOT NULL,
  `id_sender` INT(11) NOT NULL COMMENT 'FK to chat_users',
  `message` TEXT NOT NULL,
  `is_read` TINYINT(1) NOT NULL DEFAULT 0,
  `read_at` TIMESTAMP NULL DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_chat_message`),
  KEY `idx_id_conversation` (`id_conversation`),
  KEY `idx_id_sender` (`id_sender`),
  KEY `idx_is_read` (`is_read`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `fk_chat_msg_conv` FOREIGN KEY (`id_conversation`) REFERENCES `chat_conversations` (`id_conversation`) ON DELETE CASCADE,
  CONSTRAINT `fk_chat_msg_sender` FOREIGN KEY (`id_sender`) REFERENCES `chat_users` (`id_chat_user`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Chat messages';

-- ============================================================================
-- SECTION 4: BANNER & ANNOUNCEMENTS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: banners
-- Source: wastu_banner
-- Description: Banner/announcements untuk homepage
-- ----------------------------------------------------------------------------
CREATE TABLE `banners` (
  `id_banner` INT(11) NOT NULL AUTO_INCREMENT,
  `judul` VARCHAR(255) NOT NULL,
  `deskripsi` TEXT NULL,
  `image_path` VARCHAR(255) NULL,
  `link_url` VARCHAR(500) NULL,
  
  -- Target Audience
  `target_audience` ENUM('ALL','MAHASISWA','DOSEN','STAFF') NOT NULL DEFAULT 'ALL',
  `target_program_studi` TEXT NULL COMMENT 'JSON array of prodi IDs',
  
  -- Periode
  `tanggal_mulai` DATE NOT NULL,
  `tanggal_selesai` DATE NOT NULL,
  
  -- Display Settings
  `display_order` TINYINT(3) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_banner`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_tanggal` (`tanggal_mulai`, `tanggal_selesai`),
  KEY `idx_display_order` (`display_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Banners & announcements';

-- ============================================================================
-- SECTION 5: API KEYS & AUTHENTICATION
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: api_keys
-- Source: api_key
-- Description: API keys untuk integrasi eksternal
-- ----------------------------------------------------------------------------
CREATE TABLE `api_keys` (
  `id_api_key` INT(11) NOT NULL AUTO_INCREMENT,
  `app_name` VARCHAR(100) NOT NULL,
  `api_key` VARCHAR(256) NOT NULL UNIQUE,
  `api_secret` VARCHAR(256) NULL,
  `username` VARCHAR(100) NULL,
  `role` VARCHAR(50) NULL COMMENT 'admin, readonly, etc',
  
  -- Permissions
  `allowed_endpoints` TEXT NULL COMMENT 'JSON array of allowed endpoints',
  `rate_limit` INT(11) NULL DEFAULT 100 COMMENT 'Requests per minute',
  
  -- IP Whitelist
  `ip_whitelist` TEXT NULL COMMENT 'JSON array of allowed IPs',
  
  -- Status
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `expires_at` TIMESTAMP NULL DEFAULT NULL,
  `last_used_at` TIMESTAMP NULL DEFAULT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_api_key`),
  UNIQUE KEY `uk_api_key` (`api_key`),
  KEY `idx_app_name` (`app_name`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='API keys untuk integrasi';

-- ----------------------------------------------------------------------------
-- Table: api_request_logs
-- Description: Log semua API requests
-- ----------------------------------------------------------------------------
CREATE TABLE `api_request_logs` (
  `id_log` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `id_api_key` INT(11) NULL,
  `endpoint` VARCHAR(255) NOT NULL,
  `method` VARCHAR(10) NOT NULL COMMENT 'GET, POST, PUT, DELETE',
  `request_body` TEXT NULL,
  `response_code` SMALLINT(3) NULL,
  `response_time_ms` INT(11) NULL,
  `ip_address` VARCHAR(45) NULL,
  `user_agent` VARCHAR(255) NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_log`),
  KEY `idx_id_api_key` (`id_api_key`),
  KEY `idx_endpoint` (`endpoint`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_response_code` (`response_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='API request logs';

-- ============================================================================
-- SECTION 6: SYSTEM LOGS & AUDIT TRAIL
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: system_logs
-- Source: wastu_tb_log
-- Description: System activity logs
-- ----------------------------------------------------------------------------
CREATE TABLE `system_logs` (
  `id_log` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `log_level` ENUM('DEBUG','INFO','WARNING','ERROR','CRITICAL') NOT NULL DEFAULT 'INFO',
  `log_category` VARCHAR(50) NOT NULL COMMENT 'AUTH, ACADEMIC, ENROLLMENT, etc',
  `log_action` VARCHAR(100) NOT NULL,
  `log_message` TEXT NOT NULL,
  
  -- User Info
  `user_id` INT(11) NULL,
  `user_type` ENUM('MAHASISWA','DOSEN','STAFF','ADMIN','SYSTEM') NULL,
  
  -- Target Info
  `target_type` VARCHAR(50) NULL COMMENT 'student, course, enrollment, etc',
  `target_id` VARCHAR(20) NULL,
  
  -- Request Info
  `ip_address` VARCHAR(45) NULL,
  `user_agent` VARCHAR(255) NULL,
  `browser` VARCHAR(50) NULL,
  `os` VARCHAR(50) NULL,
  
  -- Additional Data
  `metadata` TEXT NULL COMMENT 'JSON additional data',
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_log`),
  KEY `idx_log_level` (`log_level`),
  KEY `idx_log_category` (`log_category`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='System activity logs';

-- ----------------------------------------------------------------------------
-- Table: audit_trails
-- Description: Audit trail untuk perubahan data penting
-- ----------------------------------------------------------------------------
CREATE TABLE `audit_trails` (
  `id_audit` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `table_name` VARCHAR(100) NOT NULL,
  `record_id` VARCHAR(20) NOT NULL,
  `action` ENUM('INSERT','UPDATE','DELETE') NOT NULL,
  
  -- Old & New Values
  `old_values` TEXT NULL COMMENT 'JSON old data',
  `new_values` TEXT NULL COMMENT 'JSON new data',
  
  -- User Info
  `changed_by` INT(11) NULL,
  `user_type` ENUM('MAHASISWA','DOSEN','STAFF','ADMIN','SYSTEM') NULL,
  `ip_address` VARCHAR(45) NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_audit`),
  KEY `idx_table_name` (`table_name`),
  KEY `idx_record_id` (`record_id`),
  KEY `idx_action` (`action`),
  KEY `idx_changed_by` (`changed_by`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Audit trail';

-- ============================================================================
-- SECTION 7: VIEWS FOR REPORTING
-- ============================================================================

-- View: Ticket Statistics
CREATE OR REPLACE VIEW `v_ticket_statistics` AS
SELECT 
  DATE(created_at) as tanggal,
  status_ticket,
  priority,
  COUNT(*) as total_tickets,
  SUM(CASE WHEN closed_at IS NOT NULL THEN 1 ELSE 0 END) as total_closed,
  AVG(CASE 
    WHEN closed_at IS NOT NULL 
    THEN TIMESTAMPDIFF(HOUR, created_at, closed_at) 
    ELSE NULL 
  END) as avg_resolution_hours
FROM tickets
WHERE deleted_at IS NULL
GROUP BY DATE(created_at), status_ticket, priority;

-- View: Open Tickets by Category
CREATE OR REPLACE VIEW `v_open_tickets_by_category` AS
SELECT 
  ic.nama_category,
  COUNT(t.id_ticket) as total_tickets,
  SUM(CASE WHEN t.priority = 'URGENT' THEN 1 ELSE 0 END) as urgent_tickets,
  SUM(CASE WHEN t.priority = 'HIGH' THEN 1 ELSE 0 END) as high_tickets,
  SUM(CASE WHEN t.assigned_to IS NULL THEN 1 ELSE 0 END) as unassigned_tickets
FROM tickets t
JOIN ref_issue_categories ic ON t.id_issue_category = ic.id_issue_category
WHERE t.status_ticket IN ('OPEN', 'IN_PROGRESS', 'WAITING_RESPONSE')
  AND t.deleted_at IS NULL
GROUP BY ic.id_issue_category
ORDER BY total_tickets DESC;

-- View: Active Banners
CREATE OR REPLACE VIEW `v_active_banners` AS
SELECT 
  id_banner,
  judul,
  deskripsi,
  image_path,
  link_url,
  target_audience,
  tanggal_mulai,
  tanggal_selesai,
  display_order
FROM banners
WHERE is_active = 1
  AND CURDATE() BETWEEN tanggal_mulai AND tanggal_selesai
  AND deleted_at IS NULL
ORDER BY display_order ASC, created_at DESC;

-- View: API Usage Statistics
CREATE OR REPLACE VIEW `v_api_usage_statistics` AS
SELECT 
  ak.app_name,
  ak.api_key,
  DATE(arl.created_at) as tanggal,
  COUNT(*) as total_requests,
  SUM(CASE WHEN arl.response_code BETWEEN 200 AND 299 THEN 1 ELSE 0 END) as success_requests,
  SUM(CASE WHEN arl.response_code >= 400 THEN 1 ELSE 0 END) as error_requests,
  AVG(arl.response_time_ms) as avg_response_time_ms
FROM api_request_logs arl
LEFT JOIN api_keys ak ON arl.id_api_key = ak.id_api_key
GROUP BY ak.id_api_key, DATE(arl.created_at);

-- ============================================================================
-- SECTION 8: STORED PROCEDURES & FUNCTIONS
-- ============================================================================

DELIMITER $$

-- Function: Generate Ticket Code
CREATE FUNCTION `fn_generate_ticket_code`()
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
  DECLARE v_code VARCHAR(20);
  DECLARE v_year VARCHAR(4);
  DECLARE v_month VARCHAR(2);
  DECLARE v_seq VARCHAR(6);
  
  SET v_year = YEAR(CURDATE());
  SET v_month = LPAD(MONTH(CURDATE()), 2, '0');
  
  -- Get next sequence
  SELECT LPAD(COALESCE(MAX(CAST(SUBSTRING(kode_ticket, 8) AS UNSIGNED)), 0) + 1, 6, '0')
  INTO v_seq
  FROM tickets
  WHERE kode_ticket LIKE CONCAT(v_year, v_month, '%');
  
  SET v_code = CONCAT('TK', v_year, v_month, v_seq);
  
  RETURN v_code;
END$$

-- Procedure: Create Ticket
CREATE PROCEDURE `sp_create_ticket`(
  IN p_id_user INT,
  IN p_user_type ENUM('MAHASISWA','DOSEN','STAFF'),
  IN p_id_issue_category INT,
  IN p_judul VARCHAR(255),
  IN p_deskripsi TEXT,
  IN p_priority ENUM('LOW','MEDIUM','HIGH','URGENT'),
  OUT p_id_ticket INT,
  OUT p_kode_ticket VARCHAR(20)
)
BEGIN
  -- Generate ticket code
  SET p_kode_ticket = fn_generate_ticket_code();
  
  -- Insert ticket
  INSERT INTO tickets (
    kode_ticket,
    id_user,
    user_type,
    id_issue_category,
    judul_ticket,
    deskripsi,
    priority,
    status_ticket
  ) VALUES (
    p_kode_ticket,
    p_id_user,
    p_user_type,
    p_id_issue_category,
    p_judul,
    p_deskripsi,
    p_priority,
    'OPEN'
  );
  
  SET p_id_ticket = LAST_INSERT_ID();
  
  -- Log system
  INSERT INTO system_logs (
    log_level, log_category, log_action, log_message,
    user_id, user_type, target_type, target_id
  ) VALUES (
    'INFO', 'SUPPORT', 'CREATE_TICKET', CONCAT('New ticket created: ', p_kode_ticket),
    p_id_user, p_user_type, 'ticket', p_id_ticket
  );
END$$

-- Procedure: Close Ticket
CREATE PROCEDURE `sp_close_ticket`(
  IN p_id_ticket INT,
  IN p_closed_by INT,
  IN p_rating TINYINT,
  IN p_feedback TEXT
)
BEGIN
  UPDATE tickets
  SET status_ticket = 'CLOSED',
      closed_at = NOW(),
      rating = p_rating,
      feedback = p_feedback,
      updated_at = NOW()
  WHERE id_ticket = p_id_ticket;
  
  -- Add system message
  INSERT INTO ticket_messages (
    id_ticket, id_sender, sender_type, message
  ) VALUES (
    p_id_ticket, 0, 'SYSTEM', 'Ticket telah ditutup'
  );
END$$

-- Procedure: Assign Ticket
CREATE PROCEDURE `sp_assign_ticket`(
  IN p_id_ticket INT,
  IN p_assigned_to INT
)
BEGIN
  UPDATE tickets
  SET assigned_to = p_assigned_to,
      assigned_at = NOW(),
      status_ticket = 'IN_PROGRESS',
      updated_at = NOW()
  WHERE id_ticket = p_id_ticket;
  
  -- Add system message
  INSERT INTO ticket_messages (
    id_ticket, id_sender, sender_type, message
  ) VALUES (
    p_id_ticket, 0, 'SYSTEM', 'Ticket telah di-assign'
  );
END$$

-- Procedure: Send Chat Message
CREATE PROCEDURE `sp_send_chat_message`(
  IN p_id_user_1 INT,
  IN p_id_user_2 INT,
  IN p_id_sender INT,
  IN p_message TEXT
)
BEGIN
  DECLARE v_id_conversation INT;
  
  -- Get or create conversation
  SELECT id_conversation INTO v_id_conversation
  FROM chat_conversations
  WHERE (id_user_1 = p_id_user_1 AND id_user_2 = p_id_user_2)
     OR (id_user_1 = p_id_user_2 AND id_user_2 = p_id_user_1);
  
  IF v_id_conversation IS NULL THEN
    INSERT INTO chat_conversations (id_user_1, id_user_2)
    VALUES (p_id_user_1, p_id_user_2);
    SET v_id_conversation = LAST_INSERT_ID();
  END IF;
  
  -- Insert message
  INSERT INTO chat_messages (
    id_conversation,
    id_sender,
    message
  ) VALUES (
    v_id_conversation,
    p_id_sender,
    p_message
  );
  
  -- Update last message
  UPDATE chat_conversations
  SET last_message = p_message,
      last_message_at = NOW()
  WHERE id_conversation = v_id_conversation;
END$$

-- Procedure: Log System Activity
CREATE PROCEDURE `sp_log_activity`(
  IN p_log_level ENUM('DEBUG','INFO','WARNING','ERROR','CRITICAL'),
  IN p_log_category VARCHAR(50),
  IN p_log_action VARCHAR(100),
  IN p_log_message TEXT,
  IN p_user_id INT,
  IN p_user_type ENUM('MAHASISWA','DOSEN','STAFF','ADMIN','SYSTEM'),
  IN p_ip_address VARCHAR(45)
)
BEGIN
  INSERT INTO system_logs (
    log_level, log_category, log_action, log_message,
    user_id, user_type, ip_address
  ) VALUES (
    p_log_level, p_log_category, p_log_action, p_log_message,
    p_user_id, p_user_type, p_ip_address
  );
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 9: TRIGGERS
-- ============================================================================

DELIMITER $$

-- Trigger: Auto update conversation last_message_at
CREATE TRIGGER `trg_update_conversation_timestamp`
AFTER INSERT ON `chat_messages`
FOR EACH ROW
BEGIN
  UPDATE chat_conversations
  SET last_message_at = NEW.created_at
  WHERE id_conversation = NEW.id_conversation;
END$$

-- Trigger: Auto log ticket status changes
CREATE TRIGGER `trg_log_ticket_status_change`
AFTER UPDATE ON `tickets`
FOR EACH ROW
BEGIN
  IF OLD.status_ticket != NEW.status_ticket THEN
    INSERT INTO ticket_messages (
      id_ticket, id_sender, sender_type, message
    ) VALUES (
      NEW.id_ticket, 0, 'SYSTEM',
      CONCAT('Status berubah dari ', OLD.status_ticket, ' ke ', NEW.status_ticket)
    );
  END IF;
END$$

-- Trigger: Auto update API last used
CREATE TRIGGER `trg_update_api_last_used`
AFTER INSERT ON `api_request_logs`
FOR EACH ROW
BEGIN
  IF NEW.id_api_key IS NOT NULL THEN
    UPDATE api_keys
    SET last_used_at = NEW.created_at
    WHERE id_api_key = NEW.id_api_key;
  END IF;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 10: INDEXES OPTIMIZATION
-- ============================================================================

ALTER TABLE `tickets`
  ADD INDEX `idx_status_priority` (`status_ticket`, `priority`),
  ADD INDEX `idx_category_status` (`id_issue_category`, `status_ticket`);

ALTER TABLE `ticket_messages`
  ADD INDEX `idx_ticket_created` (`id_ticket`, `created_at`);

ALTER TABLE `system_logs`
  ADD INDEX `idx_level_category` (`log_level`, `log_category`),
  ADD INDEX `idx_user_created` (`user_id`, `created_at`);

ALTER TABLE `chat_messages`
  ADD INDEX `idx_conversation_created` (`id_conversation`, `created_at`);

-- ============================================================================
-- END OF SUPPORT SERVICE SCHEMA
-- ============================================================================

SELECT 'Support Service Database Created Successfully!' as Status,
       'Total Tables: 15 (1 ref + 14 main)' as Info;
