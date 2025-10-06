<template>
  <nav>
    <v-app-bar class="collapse-sidebar" elevate-on-scroll app >
      <v-app-bar-nav-icon class="grey--text" @click="drawer = !drawer">
      </v-app-bar-nav-icon>
      <v-toolbar-title class="text-uppercase pl-0">
        <span class="font-weight-bold">Student</span>
        <span>Panel</span>
      </v-toolbar-title>
      <v-spacer></v-spacer>
      <v-toolbar-items v-if="!state.loading">
        <v-menu
          transition="slide-y-transition"
          bottom
          offset-y
        >
          <template v-slot:activator="{ on }">
            <v-btn color="primary" text v-on="on">
              <v-icon left>person</v-icon> {{email}}
            </v-btn>
          </template>
          <v-list dense shaped>
            <v-list-item
              v-for="(item, i) in navItems"
              :key="i"
              :to="item.link"
              :exact="item.exact"
            >
              <v-list-item-icon>
                <v-icon color="orange lighten-1">{{ item.icon }}</v-icon>
              </v-list-item-icon>
              <v-list-item-content>
                <v-list-item-title>{{ item.title }}</v-list-item-title>
              </v-list-item-content>
            </v-list-item>
            <v-dialog v-model="passwordDialog" max-width="600px">
              <template v-slot:activator="{ on }">
                <v-list-item v-on="on">
                  <v-list-item-icon>
                    <v-icon color="orange lighten-1">lock</v-icon>
                  </v-list-item-icon>
                  <v-list-item-content>
                    <v-list-item-title>Ubah Password</v-list-item-title>
                  </v-list-item-content>
                </v-list-item>
              </template>
              <v-form>
                <v-card >
                  <v-card-title>
                    <span>Ubah Password</span>
                  </v-card-title>
                  <v-card-text>
                    <v-container>
                      <v-row>
                        <v-col cols="12" sm="12" md="12" class="pb-0" v-if="alert.show">
                          <v-alert v-model="alert.show" :type="alert.type" dismissible>
                              <div class="white--text">
                              {{ alert.message }}
                              </div>
                          </v-alert>
                        </v-col>
                        <v-col cols="12" sm="12" md="12">
                          <v-text-field type="password" v-model="form.password_old" label="Password Lama" required></v-text-field>
                        </v-col>
                        <v-col cols="12" sm="12" md="12">
                          <v-text-field type="password" v-model="form.password_new" label="Password Baru" required></v-text-field>
                        </v-col>
                        <v-col cols="12" sm="12" md="12">
                          <v-text-field type="password" v-model="form.password_confirmation" label="Konfirmasi Password Baru" required></v-text-field>
                        </v-col>
                      </v-row>
                    </v-container>
                    <small>*Wajib diisi</small>
                  </v-card-text>
                  <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="grey" text @click="passwordDialog = false">Batal</v-btn>
                    <v-btn color="primary" text @click='changePassword'>Ubah Password</v-btn>
                  </v-card-actions>
                </v-card>
              </v-form>
            </v-dialog>
            <v-list-item @click='logout'>
              <v-list-item-icon>
                <v-icon color="orange lighten-1">exit_to_app</v-icon>
              </v-list-item-icon>
              <v-list-item-content>
                <v-list-item-title>Logout</v-list-item-title>
              </v-list-item-content>
            </v-list-item>
          </v-list>
        </v-menu>
      </v-toolbar-items>
    </v-app-bar>
    <v-navigation-drawer
      v-model="drawer"
      app
      color="teal darken-4"
      dark
    >
      <v-list-item two-line>
        <v-list-item-title>
          <b>SIOBEL</b> - V1
        </v-list-item-title>
      </v-list-item>
      <v-divider></v-divider>
      <v-list
        nav
        dense
        shaped
      >
        <v-list-item-group color="yellow darken-2">
            <v-list-item
            class="mx-0"
            v-for="item in items"
            :key="item.title"
            :to="item.link"
            link
            :exact="item.exact"
            >
            <v-list-item-icon>
                <v-icon>{{ item.icon }}</v-icon>
            </v-list-item-icon>

            <v-list-item-content>
                <v-list-item-title>{{ item.title }}</v-list-item-title>
            </v-list-item-content>
            </v-list-item>
        </v-list-item-group>
      </v-list>
    </v-navigation-drawer>
  </nav>
</template>
<script>
import {CHANGE_PASSWORD} from '@/graphql/auth'

export default {
  name: "NavbarStudent",
  data() {
    return {
      collapseNavbar: false,
      profile: {
      },
      email: localStorage.getItem('siobel-email'),
      state: {
        loading: false,
      },
      drawer: true,
      items: [
        { title: 'Dashboard', icon: 'mdi-view-dashboard', link: '/student/', exact: true},
        // { title: 'Penugasan', icon: 'design_services', link: '/student/assignment' },
        // { title: 'Penilaian', icon: 'table_view', link: '/student/penilaian' },
        // { title: 'Kelas Saya', icon: 'class', link: '/student/classroom' },
        { title: 'Rubrik', icon: 'menu_book', link: '/student/rubrik' },
        { title: 'Profile', icon: 'mdi-account-circle', link: '/student/profile' },
      ],
      alert:{
        show: false,
        type: '',
        message: '',
      },
      passwordDialog: false,
      form: {
        password_confirmation: null,
        password_new: null,
        password_old: null,
      },
      navItems: [
        // { title: 'Profile', icon: 'person', link: '/asesi/profile' },
      ],
    };
  },
  methods: {
      showAlert(type, message) {
        this.alert = { show: true, type, message };
      },
      logout() {
          localStorage.clear()
          this.$apolloHelpers.onLogout()
          this.$router.push('/')
      },
      async changePassword() {
        if (this.form.password_new != this.form.password_confirmation) {
          return  this.showAlert('error', 'Konfirmasi password tidak sesuai')
        }
        const { form: {password_new, password_confirmation, password_old} } = this.$data
        const result = await this.$apollo.mutate({
            mutation: CHANGE_PASSWORD,
            variables: {
              password_new, password_old
            }
        }).then(({ data }) => {
            this.showAlert('success', 'Password baru berhasil disimpan')
        }).catch(({graphQLErrors}) => {
            this.showAlert('error', graphQLErrors[0].message)
        }).finally(() => {
          this.state.loading = false
        });
    },
  }
}
</script>
<style lang="scss" scoped>
</style>
