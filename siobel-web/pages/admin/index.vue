<template>
  <div class="">
    <section>
      <v-layout
        column
        wrap
      >
            <v-alert
              class="px-10"
              border="left"
              colored-border
              color="primary accent-4"
              elevation="2"
            >
            <h3 class="mt-0"><strong>Selamat Datang Admin</strong></h3>
            Hai <strong>{{ this.profile.username }}</strong>, selamat datang di halaman Siobel UPN Jatim Online. Silahkan klik menu untuk mengelola website.
            </v-alert>
      </v-layout>
    </section>
  </div>

</template>
<script>

  export default {
    name: 'index',
    layout: 'App_admin',
    data() {
      return {
        profile: {
          username: ''
        },
        items: [
        ],
      };
    },
    mounted() {
    //   this.checkAsesiData();
    },
    methods: {
      checkAsesiData() {
        this.profile.username = localStorage.getItem('lsp-username');
      }
    }
  };

</script>
<style lang="scss" scoped>
</style>
