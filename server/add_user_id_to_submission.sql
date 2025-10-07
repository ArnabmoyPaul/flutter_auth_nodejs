-- Add user_id field to submission table
ALTER TABLE submission ADD COLUMN user_id INT(11) AFTER gps;

-- Add foreign key constraint to users table
ALTER TABLE submission ADD CONSTRAINT fk_submission_user 
FOREIGN KEY (user_id) REFERENCES users(id);

-- Add index for better performance
CREATE INDEX idx_submission_user_id ON submission(user_id);










