-- Remember which alert status (Segera/Overdue) was last pushed per vehicle
-- maintenance item so the daily check sends one notification per item per
-- status instead of repeating it every day.

CREATE TABLE IF NOT EXISTS push_alert_state (
    vehicle_id UUID NOT NULL REFERENCES vehicles(id) ON DELETE CASCADE,
    rule_id UUID NOT NULL REFERENCES maintenance_rules(id) ON DELETE CASCADE,
    status TEXT NOT NULL CHECK (status IN ('warning', 'critical')),
    notified_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (vehicle_id, rule_id)
);

ALTER TABLE push_alert_state ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE push_alert_state FROM anon, authenticated;
