<template>
  <v-app light class="grey lighten-4">
    <NavbarStudent />
    <v-main>
      <router-view class="pa-sm-10"></router-view>
    </v-main>
  </v-app>
</template>

<script>
import NavbarStudent from '../components/NavbarStudent'

export default {
  name: 'App',
  components: {
    NavbarStudent
  },
  middleware: ['isStudent'],
}

</script>
