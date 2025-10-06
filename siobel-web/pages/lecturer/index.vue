<template>
  <v-container fluid>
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
        <h3 class="mt-0"><strong>Selamat Datang di <span class="primary--text">SiOBEL</span></strong></h3>
        Hai <strong>{{ this.profile.username }}</strong>, selamat datang di halaman Siobel UPN Jatim Online. Silahkan klik menu untuk mengelola website.
        </v-alert>
        <v-row>
          <v-col cols="12" class="col-md-3 col-xs-12 col-sm-6">
            <v-card to="/lecturer/classroom" link class="rounded-lg">
              <v-card-title>
                <p>Kelas Saya</p>
              </v-card-title>
              <v-card-text class="d-flex justify-end align-center">
                <v-icon color="primary" size="80">class</v-icon>
              </v-card-text>
            </v-card>
          </v-col>
          <!-- <v-col cols="12" class="col-md-3 col-xs-12 col-sm-6">
            <v-card to="/lecturer/penilaian" link class="rounded-lg">
              <v-card-title>
                <p>Penilaian</p>
              </v-card-title>
              <v-card-text class="d-flex justify-end align-center">
                <v-icon color="primary" size="80">table_view</v-icon>
              </v-card-text>
            </v-card>
          </v-col> -->
          <v-col cols="12" class="col-md-3 col-xs-12 col-sm-6">
            <v-card to="/lecturer/rubrik" link class="rounded-lg">
              <v-card-title>
                <p>Rubrik</p>
              </v-card-title>
              <v-card-text class="d-flex justify-end align-center">
                <v-icon color="primary" size="80">menu_book</v-icon>
              </v-card-text>
            </v-card>
          </v-col>
        </v-row>
      </v-layout>
    </section>
  </v-container>

</template>
<script>

  export default {
    name: 'index',
    layout: 'App_lecturer',
    data() {
      return {
        profile: {
          username: ''
        },
        items: [
        ]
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
