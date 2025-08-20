import psycopg2

class OtpEmailDbesellingLibrary:

    def __init__(self, host="awvmstdb07.cbgrgaqzax8j.ap-southeast-1.rds.amazonaws.com", dbname="db_ptn_st", user="db_ptn_st.app", password="BjAHRingSIT@App", port=5432):
        self.conn = psycopg2.connect(
            host=host,
            database=dbname,
            user=user,
            password=password,
            port=port
        )
        self.conn.autocommit = True

    def get_latest_otp(self, mobile):
        with self.conn.cursor() as cur:
            cur.execute("""
                SELECT otp
                FROM ptn_st.app_otp
                WHERE mail_mobile = %s
                ORDER BY create_date DESC
                LIMIT 1
            """, (mobile,))
            result = cur.fetchone()
            if result:
                return result[0]
            return None
