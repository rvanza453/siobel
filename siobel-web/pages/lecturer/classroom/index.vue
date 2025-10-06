<template>
    <section>
      <v-layout
        column
        wrap
      >
        <v-card flat>
            <v-card-title>
                Daftar Kelas Saya
            <v-spacer></v-spacer>
            </v-card-title>
            <v-card-text v-if="!state.skeleton">
                <v-row>
                  <v-col v-for="(kelas, i) in dosen.kelas" :key="i" cols="12" class="col-md-3 col-xs-12 col-sm-6">
                    <v-card link dark color="primary" :to="`/lecturer/classroom/${kelas.id}`" class="rounded-lg">
                      <!-- <v-card-title>
                        <p class="ma-0">{{kelas.jurusan.nama}}</p>
                      </v-card-title>
                      <v-card-subtitle>
                        Fakultas {{kelas.jurusan.fakultas.nama}}
                      </v-card-subtitle> -->
                      <!-- <v-card-text class="d-flex justify-center align-center">
                        <span>{{kelas.nama}}</span>
                        <v-icon></v-icon>
                      </v-card-text> -->
                      <v-card-text>
                        <v-row align="center">
                          <v-col
                            class="text-h2"
                            cols="8"
                          >
                            {{kelas.nama}}
                          </v-col>
                          <v-col cols="4" class="">
                            <v-icon size="64">mdi-library</v-icon>
                          </v-col>
                        </v-row>
                      </v-card-text>
                    </v-card>
                  </v-col>
                </v-row>
            </v-card-text>
        </v-card>
      </v-layout>
    </section>
</template>
<script>
  import {GET_SELFDOSEN} from '@/graphql/lecturer'

  export default {
    name: 'index',
    layout: 'App_lecturer',
    data() {
      return {
        state: {
          loading: false,
          skeleton: true
        },
        dosen_id: localStorage.getItem('user-id'),
        classroom: [],
        dosen: {}
      };
    },
    mounted() {
      this.getselfDosen()
    },
    methods: {
      async getselfDosen() {
        const id = this.dosen_id
        const result = await this.$apollo.mutate({
          mutation: GET_SELFDOSEN,
          variables: {
            id
          }
        }).then(({ data }) => {
          this.dosen = data.dosen
        }).catch((error) => {
          console.log(error)
        }).finally(() => {
          this.state.skeleton = false
        })
      },
    }
  };

</script>
<style lang="scss" scoped>
</style>
