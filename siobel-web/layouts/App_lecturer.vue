<template>
  <v-app light class="grey lighten-4">
    <NavbarLecturer />
    <v-main>
      <router-view class="pa-sm-10"></router-view>
    </v-main>
  </v-app>
</template>

<script>
import NavbarLecturer from '../components/NavbarLecturer'

export default {
  name: 'App',
  components: {
    NavbarLecturer
  },
  middleware: ['isLecturer'],
}

</script>
