class Puppet:
    def __init__(self):
        self.users = {}

    def add_user(self, username, password):
        if username not in self.users:
            self.users[username] = {'password': password}
            return True
        return False

    def remove_user(self, username):
        if username in self.users:
            del self.users[username]
            return True
        return False

    def change_password(self, username, new_password):
        if username in self.users:
            self.users[username]['password'] = new_password
            return True
        return False

    def list_users(self):
        return list(self.users.keys())
