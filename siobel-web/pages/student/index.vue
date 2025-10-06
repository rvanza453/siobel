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
        Hai, selamat datang di halaman Siobel UPN Jatim Online. Silahkan klik menu untuk mengelola website.
        </v-alert>
        <v-row v-if="state.loading">
          <v-col v-for="(skeleton,i) in 3" :key="i" cols="12" class="col-md-3">
            <v-card class="rounded-lg">
              <v-skeleton-loader
                v-bind="attrs"
                type="image"
              ></v-skeleton-loader>
            </v-card>
          </v-col>
        </v-row>
        <v-row v-if="!state.loading">
          <v-col cols="12" class="col-md-3">
            <v-card :disabled="mahasiswa.nilai_total != null" to="/student/assignment" link class="rounded-lg">
              <v-card-title>
                <p>Penugasan</p>
              </v-card-title>
              <v-card-text class="d-flex justify-end align-center">
                <v-icon color="primary" size="80">design_services</v-icon>
              </v-card-text>
            </v-card>
          </v-col>
          <v-col cols="12" class="col-md-3">
            <v-card :disabled="mahasiswa.nilai_total == null" to="/student/penilaian" link class="rounded-lg">
              <v-card-title>
                <p>Hasil Penilaian</p>
              </v-card-title>
              <v-card-text class="d-flex justify-end align-center">
                <v-icon color="primary" size="80">table_view</v-icon>
              </v-card-text>
            </v-card>
          </v-col>
          <v-col cols="12" class="col-md-3">
            <v-card to="/student/rubrik" link class="rounded-lg">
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
  import {GET_RUBRIKS, ADD_INDIKATOR, ADD_KEGIATAN} from '@/graphql/core'
  import {GET_SELFMAHASISWA} from '@/graphql/student'

  export default {
    name: 'index',
    layout: 'App_student',
    data() {
      return {
        mahasiswa_id: localStorage.getItem('user-id'),
        profile: {
          username: ''
        },
        state: {
          loading: true
        },
        items: [
        ],
        mahasiswa: {}
      };
    },
    mounted() {
      this.getselfMahasiswa()
    },
    methods: {
      async getselfMahasiswa() {
        const id = this.mahasiswa_id
        const result = await this.$apollo.mutate({
          mutation: GET_SELFMAHASISWA,
          variables: {
            id
          }
        }).then(({ data }) => {
          this.mahasiswa = data.mahasiswa
        }).catch((error) => {
          console.log(error)
        }).finally(() => {
          this.state.loading = false
        })
      },
    }
  };

</script>
<style lang="scss" scoped>
</style>
