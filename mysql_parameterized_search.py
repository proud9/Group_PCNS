import getpass
import mysql.connector
from mysql.connector import Error

HOST = "localhost"
DATABASE = "bit3360_security"

ALLOWED_USERS = {
    "Nkole_registrar",
    "Chilawa_Stacey_auditor",
}


def main():
    username = input(
        "MySQL username (Nkole_registrar or Chilawa_Stacey_auditor): "
    ).strip()

    if username not in ALLOWED_USERS:
        print("Choose one of the listed demo accounts.")
        return

    password = getpass.getpass("MySQL password: ")
    connection = None
    cursor = None

    try:
        connection = mysql.connector.connect(
            host=HOST,
            user=username,
            password=password,
            database=DATABASE,
        )

        cursor = connection.cursor(prepared=True)

        search_text = input(
            "Student name to search for "
            "(try Chanda, then try ' OR 1=1 --): "
        )

        # The %s placeholder keeps the user's search text separate from SQL.
        sql = """
            SELECT student_id, full_name, programme, year_level, email
            FROM students
            WHERE full_name LIKE %s
            ORDER BY student_id
        """

        cursor.execute(sql, ("%" + search_text + "%",))
        rows = cursor.fetchall()

        if rows:
            for row in rows:
                print(row)
        else:
            print("No matching records. The search text was treated as a value.")

    except Error as error:
        print(f"MySQL error: {error}")

    finally:
        if cursor is not None:
            cursor.close()
        if connection is not None and connection.is_connected():
            connection.close()


if __name__ == "__main__":
    main()