<template>
  <nav>
    <v-app-bar class="collapse-sidebar" elevate-on-scroll app >
      <v-app-bar-nav-icon class="grey--text" @click="drawer = !drawer">
      </v-app-bar-nav-icon>
      <v-toolbar-title class="text-uppercase pl-0">
        <span class="font-weight-bold">Admin</span>
        <span>Panel</span>
      </v-toolbar-title>
      <v-spacer></v-spacer>
      <v-toolbar-items>
        <v-btn color="primary" @click='logout' text>
          <v-icon left>exit_to_app</v-icon>
          <span>Logout</span>
        </v-btn>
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

export default {
  name: "NavbarAdmin",
  data() {
    return {
      collapseNavbar: false,
      profile: {
      },
      drawer: true,
      items: [
        { title: 'Dashboard', icon: 'mdi-view-dashboard', link: '/admin/', exact: true},
        { title: 'Kelas', icon: 'class', link: '/admin/classroom' },
        { title: 'Dosen', icon: 'person', link: '/admin/lecturer' },
        { title: 'Mahasiswa', icon: 'school', link: '/admin/student' },
        { title: 'Rubrik', icon: 'table_view', link: '/admin/rubrik' },
        // { title: 'Unit Kompetensi', icon: 'toc', link: '/admin/unit-kompetensi' },
        // { title: 'Elemen', icon: 'menu_open', link: '/admin/element' },
        // { title: 'Settings', icon: 'settings', link:'#' },
      ],
    };
  },
  methods: {
      logout() {
          this.$apolloHelpers.onLogout();
          this.$router.push('/')
      }
  }
}
</script>
<style lang="scss" scoped>
</style>
