<template>
    <section>
      <v-layout
        column
        wrap
      >
        <v-card v-if="!state.skeleton" flat>
            <v-card-title primary-title>
              Kelas Saya
            </v-card-title>
            <v-card-text class="py-0">
                <v-row>
                    <v-col cols="12" class="col-md-12">
                      <v-card dark color="primary" class="rounded-lg">
                        <v-row>
                          <v-col cols="8" class="py-0">
                            <!-- <v-card-title>
                              <p class="ma-0">{{kelas.jurusan.nama}}</p>
                            </v-card-title>
                            <v-card-subtitle>
                              Fakultas {{kelas.jurusan.fakultas.nama}}
                            </v-card-subtitle> -->
                          </v-col>
                          <v-col cols="4" class="py-0">
                            <v-card-text class="d-flex justify-end align-middle">
                              <span class="text-h1">{{kelas.nama}}</span>
                            </v-card-text>
                          </v-col>
                        </v-row>
                        <v-card-text class="pt-0">
                          <v-row>
                            <v-col cols="12" class="col-md-6">
                              <v-card-subtitle class="white--text px-0 pb-2">
                                Dosen Pengampu :
                              </v-card-subtitle>
                              <v-card-subtitle v-for="(dosen, i) in kelas.dosen" :key="i" class="pa-0">
                                {{dosen.nama}}
                              </v-card-subtitle>
                            </v-col>
                            <v-col class="d-flex justify-end align-end col-md-2" cols="12">
                              <v-btn @click="getRekap(kelas.id)" large color="warning">Rekap Nilai</v-btn>
                            </v-col>
                            <v-col class="d-flex justify-end align-end col-md-4" cols="12">
                              <v-text-field
                                class="rounded-lg"
                                v-model="search"
                                append-icon="mdi-magnify"
                                label="Cari disini..."
                                single-line
                                hide-details
                                light
                                solo
                              ></v-text-field>
                            </v-col>
                          </v-row>
                        </v-card-text>
                      </v-card>
                    </v-col>
                </v-row>
            </v-card-text>
            <v-card-text>
                <v-data-table
                    :headers="headers"
                    :items="kelas.mahasiswa"
                    :items-per-page="10"
                    :search="search"
                    :width="headers.width"
                    class="elevation-1"
                >
                <template v-slot:item.nama="{ item }">
                    <nuxt-link :to="`/lecturer/penilaian/${item.id}`">
                        <span>{{ item.nama }}</span>
                    </nuxt-link>
                </template>
                <template v-slot:item.submit="{ item }">
                    <v-chip v-if="item.submit == 0" color="error" class="px-5">Belum</v-chip>
                    <v-chip v-if="item.submit == 1" color="success" class="px-5">Sudah</v-chip>
                </template>
                <template v-slot:item.nilai_total.nilai_total="{ item }">
                    <v-chip v-if="item.nilai_total == null" color="error" class="px-5">Belum Dinilai</v-chip>
                    <span v-if="item.nilai_total != null">{{item.nilai_total.nilai_total}}</span>
                </template>
                </v-data-table>
            </v-card-text>
        </v-card>
      </v-layout>
    </section>
</template>
<script>
  import {GET_SELFDOSEN} from '@/graphql/lecturer'
  import {GET_KELAS} from '@/graphql/core'

  export default {
    name: 'index',
    layout: 'App_lecturer',
    data() {
      return {
        class_id: this.$route.params.id,
        headers: [
          { text: 'Nama', value: 'nama', width: '40%' },
          { text: 'NPM', value: 'npm', width: '20%' },
          { text: 'Submit', value: 'submit', width: '15%' },
          { text: 'Nilai Total', value: 'nilai_total.nilai_total', width: '15%' },
        ],
        search: '',
        state: {
          loading: false,
          skeleton: true
        },
        dosen_id: localStorage.getItem('user-id'),
        kelas: {}
      };
    },
    mounted() {
      this.getselfDosen()
    },
    methods: {
      async getselfDosen() {
        const id = this.class_id
        const result = await this.$apollo.mutate({
          mutation: GET_KELAS,
          variables: {
            id
          }
        }).then(({ data }) => {
          // console.log(data)
          this.kelas = data.kelas
        }).catch((error) => {
          console.log(error)
        }).finally(() => {
          this.state.skeleton = false
        })
      },
      getRekap(id){
        window.open(`http://127.0.0.1/siobel/public/rekap/export/${id}`, "_blank")
        // window.open(`http://siobel-api.igsindonesia.org/public/rekap/export/${id}`, "_blank")
      },
    }
  };

</script>
<style lang="scss" scoped>
</style>
