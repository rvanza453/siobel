<template>
  <v-app light class="grey lighten-4">
    <NavbarAdmin />
    <v-main>
      <router-view class="pa-sm-10"></router-view>
    </v-main>
  </v-app>
</template>

<script>
import NavbarAdmin from '../components/NavbarAdmin'

export default {
  name: 'App',
  components: {
    NavbarAdmin
  },
  middleware: ['isAdmin'],
}

</script>
