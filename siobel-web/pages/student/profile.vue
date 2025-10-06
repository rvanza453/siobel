<template>
  <div class="page-content-wrapper-inner">
    <section>
      <v-layout column wrap>
        <v-container fluid>
          <v-row>

            <div class="col-md-12 col-xs-12 pt-0">
              <v-card class="mx-auto">
                <v-card-title>
                  <span class="headline px-5">Informasi Profil</span>

                  <v-spacer></v-spacer>

                  <!-- <v-btn to="/asesi/edit-profile" outlined color="primary">
                    <v-icon small class="mr-2">edit</v-icon>
                    Edit profil
                  </v-btn> -->

                </v-card-title>

                <v-divider></v-divider>
                <v-row>
                  <v-col md="12" class="px-5">
                    <div>
                      <div v-if="alert.show">
                        <v-snackbar
                          v-model="alert.show"
                          :color="alert.type"
                          :timeout="-1"
                          top
                        >
                          {{ alert.message }}
                          <template v-slot:action="{ attrs }">
                            <v-btn
                              dark
                              text
                              fab
                              v-bind="attrs"
                              @click="alert.show = false"
                            >
                              <v-icon>close</v-icon>
                            </v-btn>
                          </template>
                        </v-snackbar>
                        <!-- <v-alert text :type="alert.type" dismissible>
                            {{ alert.message }}
                        </v-alert> -->
                      </div>
                      <v-form>
                        <v-card-text>
                          <v-row>
                            <v-col cols="12" class="d-flex justify-center">
                              <a>
                                <v-avatar size="150" color="success">
                                  <v-icon dark size="120">
                                    mdi-account-circle
                                  </v-icon>
                                  <!-- <img src="src"> -->
                                </v-avatar>
                              </a>
                            </v-col>
                          </v-row>

                          <v-row>
                            <v-col cols="12">
                              <v-text-field v-model="mahasiswa.nama" name="name" label="Nama" id="id" outlined dense></v-text-field>
                            </v-col>
                          </v-row>

                          <v-row>
                            <v-col cols="12">
                              <v-text-field v-model="mahasiswa.npm" name="name" label="NPM" id="id" outlined dense></v-text-field>
                            </v-col>
                          </v-row>

                          <v-row>
                            <v-col cols="8">
                              <v-text-field v-model="user.email" name="name" label="E-Mail" id="id" disabled outlined dense></v-text-field>
                            </v-col>
                            <v-col cols="4">
                              <v-text-field v-model="mahasiswa.telp" name="name" label="No.Telp" id="id" outlined dense></v-text-field>
                            </v-col>
                          </v-row>

                          <v-row>
                            <v-col cols="6">
                              <v-select v-model="kelas" :items="kelass"  outlined dense name="name" label="Kelas" item-value="id" item-text="nama"></v-select>
                            </v-col>
                            <v-col cols="6">
                              <v-select v-model="jurusan" :items="jurusans" outlined dense name="name" label="Program Studi" item-value="id" item-text="nama"></v-select>
                            </v-col>
                          </v-row>

                          <div class="d-flex justify-end">
                            <v-btn @click="updateProfile" color="primary" dark>Simpan</v-btn>
                          </div>
                        </v-card-text>
                      </v-form>
                    </div>
                  </v-col>
                </v-row>
              </v-card>
            </div>
          </v-row>
        </v-container>
      </v-layout>
    </section>
  </div>
</template>
<script>
  import {
    GET_SELFMAHASISWA,
    UPDATE_MAHASISWA
  } from '@/graphql/student'
  import {
    GET_JURUSANS,
    GET_KELASS
  } from '@/graphql/core'
  export default {
    name: 'index',
    layout: 'App_student',
    data() {
      return {
        mahasiswa_id: localStorage.getItem('user-id'),
        items: [],
        state: {
          loading: false,
          skeleton: true
        },
        alert: {
          show: false,
          type: '',
          message: '',
        },
        rules: [
          value => !value || value.size < 1000000 || 'Ukuran gambar harus kurang dari 1 MB!',
        ],
        // date: new Date().toISOString().substr(0, 10),
        menu: false,
        profile: null,
        image: null,
        selectedImage: '',
        jurusans: [],
        jurusan: null,
        kelass: [],
        kelas: null,
        mahasiswa: [],
        user: [],
      };
    },
    async mounted() {
      this.getselfMahasiswa();
      this.getKelas();
      this.getJurusan();
    },
    methods: {
      onPhotoSelected(e) {
        const imgFile = e.target.files[0];
        const reader = new FileReader();
        reader.onloadend = (imgFile) => {
          this.image = reader.result;
        };
        reader.readAsDataURL(imgFile);
      },
      async getJurusan() {
        const result = await this.$apollo.mutate({
          mutation: GET_JURUSANS
        }).then(({
          data
        }) => {
          this.jurusans = data.jurusans
          this.jurusans.unshift({id: null, nama: 'Belum Memilih'})
        }).catch(({graphQLErrors}) => {
            this.showAlert('error', graphQLErrors[0].message)
        })
      },
      async getKelas() {
        const result = await this.$apollo.mutate({
          mutation: GET_KELASS
        }).then(({
          data
        }) => {
          this.kelass = data.kelass
          this.kelass.unshift({id: null, nama: 'Belum Memilih'})
        }).catch(({graphQLErrors}) => {
            this.showAlert('error', graphQLErrors[0].message)
        })
      },
      showAlert(type, message) {
        this.alert = {
          show: true,
          type,
          message
        };
      },
      async getselfMahasiswa() {
        const id = this.mahasiswa_id
        const result = await this.$apollo.mutate({
          mutation: GET_SELFMAHASISWA,
          variables: {
            id
          }
        }).then(({
          data
        }) => {
          this.mahasiswa = data.mahasiswa
          this.user = data.mahasiswa.user
          this.kelas = data.mahasiswa.kelas.id
          this.jurusan = data.mahasiswa.jurusan.id
          // this.items = { ...this.mahasiswa }
          // console.log(this.mahasiswa)
        }).catch(({graphQLErrors}) => {
            this.showAlert('error', graphQLErrors[0].message)
        })
      },
      async updateProfile(){
        const mahasiswa_id = this.mahasiswa_id
        const { npm, nama, telp, image } = this.$data.mahasiswa
        const { jurusan: jurusan_id } = this.$data
        const { kelas: kelas_id } = this.$data
        const result = await this.$apollo.mutate({
          mutation: UPDATE_MAHASISWA,
          variables: {
            mahasiswa_id, jurusan_id, kelas_id, nama, npm, telp, image
          }
        }).then(({ data }) => {
          this.showAlert('success', 'Data berhasil diubah')
          this.getselfMahasiswa()
        }).catch(({graphQLErrors}) => {
            this.showAlert('error', graphQLErrors[0].message)
            console.log(graphQLErrors[0])
        }).finally(() => {
          this.state.loading = false
        })
      }
    }
  };
</script>
<style lang="scss" scoped>
</style>