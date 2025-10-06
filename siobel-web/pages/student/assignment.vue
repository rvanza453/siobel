<template>
    <v-container fluid>
      <v-layout
        column
        wrap
      >
        <v-card flat>
            <v-card-title>
                Penugasan
            <v-spacer></v-spacer>
            </v-card-title>
            <v-card-text class="py-0">
                <v-alert
                prominent
                text
                type="info"
                >
                Silakan pilih Indikator Bela Negara di bawah ini untuk unggah bukti penugasan.
                </v-alert>
            </v-card-text>
            <v-card-text class="py-0">
                <v-alert
                v-if="mahasiswa.kelas == null && mahasiswa.jurusan == null"
                prominent
                text
                type="error"
                >
                Anda Belum memilih kelas dan jurusan, Silahkan menuju halam profil untuk mengisi
                </v-alert>
            </v-card-text>
            <v-card-text>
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
                <template>
                  <tr>
                    <td><h3 class="px-3"><b>Nilai Sementara: </b></h3></td>
                    <td><h3 class="grey--text"><b>{{mahasiswa.temp_nilai}}</b></h3></td>
                  </tr>
                </template>
                <v-expansion-panels v-if="!state.skeleton" multiple accordion>
                    <v-expansion-panel v-for="(nilai, x) in rubriks" :key="x" expand focusable>
                        <v-expansion-panel-header>{{ nilai.keterangan }}
                          <v-spacer></v-spacer>
                          <span class="d-flex justify-end pr-5">
                            <!-- Maksimal Point: &nbsp;<span class="primary--text mr-3">20</span>
                            Point Sementara: &nbsp;<span class="primary--text">20</span> -->
                          </span>
                        </v-expansion-panel-header>
                        <v-expansion-panel-content>
                        <v-simple-table>
                            <thead>
                                <th width="30%">Indikator</th>
                                <th width="25%">Bentuk Kegiatan</th>
                                <th width="10%">Sifat</th>
                                <th width="10%">Bukti Kegiatan</th> 
                                <th class="text-center" width="10%">Point Maks</th>
                                <th width="15%">Aksi</th>
                            </thead>
                            <tbody v-for="(indikator, index) in nilai.indikator" :key="index">
                                <template>
                                    <tr v-for="(kegiatan, i) in indikator.kegiatan" :key="i">
                                        <td v-if="i === 0" :rowspan="indikator.kegiatan.length">{{indikator.keterangan}}</td>
                                        <td>{{kegiatan.nama}}</td>
                                        <td class="text-center">
                                            <v-chip v-if="kegiatan.sifat == 1" color="primary" class="px-5" small>Wajib</v-chip>
                                            <v-chip v-else color="warning" class="px-5" small>Pilihan</v-chip>
                                        </td>
                                        <td>
                                            <span>{{kegiatan.tipe_submisi.nama}}</span>
                                        </td>
                                        <td class="text-center">
                                            {{ kegiatan.max_poin }}
                                        </td>
                                        <td class="text-center">
                                            <v-tooltip v-if="kegiatan.submisi == null" bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn disabled v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>remove_red_eye</v-icon></v-btn>
                                              </template>
                                              <span>Lihat File</span>
                                            </v-tooltip>
                                            <v-tooltip v-if="kegiatan.submisi != null" bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn target="_blank" :href="kegiatan.submisi.path" v-if="kegiatan.submisi.path != null"  v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>remove_red_eye</v-icon></v-btn>
                                                <v-btn target="_blank" :href="kegiatan.submisi.link" v-if="kegiatan.submisi.link != null"  v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>remove_red_eye</v-icon></v-btn>
                                              </template>
                                              <span>Lihat File</span>
                                            </v-tooltip>
                                            <v-tooltip v-if="kegiatan.submisi != null" bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn download :href="kegiatan.submisi.path" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="indigo" dark><v-icon small>cloud_download</v-icon></v-btn>
                                              </template>
                                              <span>Download File</span>
                                            </v-tooltip>
                                            <v-tooltip v-if="kegiatan.submisi == null" bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn @click="prepareUpload(kegiatan)" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="primary" dark><v-icon small>cloud_upload</v-icon></v-btn>
                                              </template>
                                              <span>Upload File</span>
                                            </v-tooltip>

                                            <v-tooltip v-if="kegiatan.submisi != null" bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn @click="confirmDelete(kegiatan)" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="error" dark><v-icon small>delete</v-icon></v-btn>
                                              </template>
                                              <span>Hapus File</span>
                                            </v-tooltip>
                                            <v-tooltip v-if="kegiatan.submisi == null" bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn disabled v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>delete</v-icon></v-btn>
                                              </template>
                                              <span>Hapus File</span>
                                            </v-tooltip>
                                        </td>
                                    </tr>
                                </template>
                            </tbody>
                        </v-simple-table>
                    </v-expansion-panel-content>
                    </v-expansion-panel>
                </v-expansion-panels>
            </v-card-text>
            <template>
              <div class="text-right">
                <v-btn @click="confirmSubmit()" v-bind="attrs" v-on="on" color="primary">
                  Submit Tugas
                </v-btn>
              </div>
            </template>
        </v-card>
        <v-dialog v-model="assignment_dialog" persistent width="600px">
          <v-form>
            <v-card>
              <v-card-title>
                Upload File Tugas
              </v-card-title>
              <v-card-text>
                <v-container>
                  <v-row>
                      <v-col cols="12">
                          <label for="">Bentuk Kegiatan</label>
                          <v-text-field
                              class="mt-2"
                              disabled
                              solo
                              hide-details
                              name="name"
                              :placeholder="prepared_upload.nama"
                              id="id"
                          ></v-text-field>
                      </v-col>
                  </v-row>
                  <v-row v-if="prepared_upload.tipe_submisi.nama == 'dokumen'">
                      <v-col cols="12">
                          <label for="">Upload File Tugas</label>
                          <v-file-input
                            v-model="prepared_upload.path"
                            class="mt-2"
                            accept="application/pdf"
                            label="Upload file dengan format .pdf"
                            prepend-icon="mdi-file-pdf"
                            solo
                          ></v-file-input>
                      </v-col>
                  </v-row>
                  <v-row v-if="prepared_upload.tipe_submisi.nama == 'video'">
                      <v-col cols="12">
                          <label for="">Upload Video Tugas (Pilih salah satu)</label>
                          <v-select
                            class="mt-2"
                            solo
                            :items="video_type"
                            v-model="prepared_upload.upload_type"
                            item-text="type"
                            item-value="id"
                            label="Pilih jenis upload"
                          ></v-select>
                          <v-file-input
                            v-if="prepared_upload.upload_type == '1'"
                            v-model="prepared_upload.path"
                            class="mt-2"
                            accept="video/mp4"
                            placeholder="Upload video dengan format .mp4 (Maks 10 MB)"
                            prepend-icon="mdi-file-video"
                            solo
                          ></v-file-input>
                          <v-text-field
                            v-if="prepared_upload.upload_type == '2'"
                            v-model="prepared_upload.link"
                            solo
                            class="mt-2"
                            name="name"
                            label="Pastikan link video tidak dikunci"
                            prepend-icon="mdi-link"
                          ></v-text-field>
                      </v-col>
                  </v-row>
                </v-container>
              </v-card-text>
              <v-card-actions>
                <v-spacer></v-spacer>
                <v-btn color="grey" text @click="assignment_dialog = false">Batal</v-btn>
                <v-btn :disabled="state.loading" color="primary" text @click='addSubmisi'>Upload File</v-btn>
              </v-card-actions>
            </v-card>
          </v-form>
        </v-dialog>
        <v-dialog v-model="delete_dialog" presistent width="400px">
          <v-form>
            <v-card>
              <v-card-title>
                Hapus Submisi
              </v-card-title>
              <v-card-text>
                <v-container>
                  <v-row>
                      <v-col cols="12">
                          <label for="">Bentuk Kegiatan</label>
                          <v-text-field
                              class="mt-2"
                              disabled
                              solo
                              hide-details
                              name="name"
                              :placeholder="selected_kegiatan.nama"
                              id="id"
                          ></v-text-field>
                      </v-col>
                  </v-row>
                  <v-row>
                      <v-col cols="12">
                          Apakah anda yakin untuk melanjutkan menghapus tugas ini?
                      </v-col>
                  </v-row>
                </v-container>
              </v-card-text>
              <v-card-actions>
                <v-spacer></v-spacer>
                <v-btn color="grey" text @click="assignment_dialog = false">Batal</v-btn>
                <v-btn :disabled="state.loading" color="primary" text @click='deleteSubmisi(selected_kegiatan.submisi.id)'>Ya, Hapus Tugas</v-btn>
              </v-card-actions>
            </v-card>
          </v-form>
        </v-dialog>
        <v-dialog v-model="submit_dialog" persistent max-width="600px">
          <v-form>
            <v-card>
              <v-card-title>
                Submit Submisi
              </v-card-title>
              <v-card-text>
                <v-alert prominent text type="error">
                  Tugas tidak bisa dirubah lagi ketika disubmit,
                Apakah anda yakin untuk melakukan submit?
                </v-alert>
              </v-card-text>
              <v-card-actions>
                <v-spacer></v-spacer>
                <v-btn color="grey" text @click="submit_dialog = false">Batal</v-btn>
                <v-btn color="primary" text @click="submitSubmisi('1')">Lanjutkan</v-btn>
              </v-card-actions>
            </v-card>
          </v-form>
        </v-dialog>
      </v-layout>
    </v-container>
</template>
<script>
  import {GET_RUBRIKS, ADD_INDIKATOR, ADD_KEGIATAN} from '@/graphql/core'
  import {GET_SELFMAHASISWA, ADD_SUBMISI, DELETE_SUBMISI, SUBMIT_SUBMISI} from '@/graphql/student'

  export default {
    name: 'index',
    layout: 'App_student',
    data() {
      return {
        mahasiswa_id: localStorage.getItem('user-id'),
        profile: {
          username: ''
        },
        items: [
        ],
        state: {
          loading: false,
          skeleton: true
        },
        assignment_dialog: false,
        delete_dialog: false,
        submit_dialog: false,
        selected_kegiatan: {
          id: '',
          nama: '',
        },
        alert:{
          show: false,
          type: '',
          message: '',
        },
        prepared_upload: {
          upload_type: null,
          tipe_submisi: {
            nama: ''
          }
        },
        video_type: [
          { id: '2', type: 'Link URL video (Rekomendasi)'},
          { id: '1', type: 'Video berformat .mp4'},
        ],
        point: ["0","1","2","3","4","5"],
        value: null,
        nilais: [],
        file: null,
        upload_field: {
          path: undefined,
          link: null,
          status: '',
          upload_type: '2'
        },
        rubriks: [],
        mahasiswa: [],
      };
    },
    mounted() {
      this.getRubriks()
    },
    methods: {
      async getRubriks() {
        const result = await this.$apollo.mutate({
          mutation: GET_RUBRIKS
        }).then(({ data }) => {
          this.nilais = data.rubriks
          this.getselfMahasiswa()
        }).catch((error) => {
          console.log(error)
        }).finally(() => {
          this.state.skeleton = false
        })
      },
      async getselfMahasiswa() {
        const id = this.mahasiswa_id
        const result = await this.$apollo.mutate({
          mutation: GET_SELFMAHASISWA,
          variables: {
            id
          }
        }).then(({ data }) => {
          this.mahasiswa = data.mahasiswa
          return this.mapSubmisi(data.mahasiswa.submisi)
        }).catch((error) => {
          console.log(error)
        })
      },
      prepareUpload(bentuk_keg) {
        this.prepared_upload = Object.assign({}, bentuk_keg, this.upload_field)
        this.assignment_dialog = true
      },
      async mapSubmisi(submisi) {
        for (let i = 0; i < this.nilais.length; i++) {
          for (let j = 0; j < this.nilais[i].indikator.length; j++) {
            for (let k = 0; k < this.nilais[i].indikator[j].kegiatan.length; k++) {
              for (let x = 0; x < submisi.length; x++) {
                if (this.nilais[i].indikator[j].kegiatan[k].id == submisi[x].kegiatan.id) {
                  this.nilais[i].indikator[j].kegiatan[k] = Object.assign({}, this.nilais[i].indikator[j].kegiatan[k], {submisi: submisi[x]})
                }
              }
            }
          }          
        }
        this.rubriks = {...this.nilais}
      },
      async convertFile(path) {
        return new Promise(function(resolve) {
          const reader = new FileReader();
          reader.onloadend = function() {
            resolve(reader.result)
          }
          reader.readAsDataURL(path);
        })
      },
      showAlert(type, message) {
        this.alert = { show: true, type, message }
      },
      async addSubmisi() {
        this.state.loading = true
        this.alert.show = false
        const kegiatan_id = this.prepared_upload.id
        const tipe_submisi_id = this.prepared_upload.tipe_submisi.id
        let path = null
        let { prepared_upload: {link, status} } = this.$data
        if (this.prepared_upload.path != undefined && this.prepared_upload.upload_type == '1') {
          if (this.prepared_upload.path.size >= 10485760) {
            this.showAlert('error', 'Maksimal ukuran file 10MB')
            return this.state.loading = false
          }
          path = await this.convertFile(this.prepared_upload.path)
          link = null
        }
        if (this.prepared_upload.path != undefined && this.prepared_upload.upload_type == '2') {
          if (this.prepared_upload.path.size >= 512000) {
            this.showAlert('error', 'Maksimal ukuran file pdf 500kb')
            return this.state.loading = false
          }
          path = await this.convertFile(this.prepared_upload.path)
          link = null
        }
        const result = await this.$apollo.mutate({
              mutation: ADD_SUBMISI,
              variables: {
                kegiatan_id, path, tipe_submisi_id, link
              }
        }).then(({ data }) => {
            // console.log(data)
            this.showAlert('success', 'Tugas berhasil terkirim')
            this.getRubriks()
        }).catch(({graphQLErrors}) => {
          this.showAlert('error', graphQLErrors[0].message)
        }).finally(() => {
          this.assignment_dialog = false
          this.state.loading = false
        })
      },
      confirmDelete(kegiatan){
        this.selected_kegiatan = kegiatan
        // console.log(this.selected_kegiatan)
        this.delete_dialog = true
      },
      async deleteSubmisi(submisi_id){
        // let submisi_id = this.kegiatan.submisi.id
        const result = await this.$apollo.mutate({
              mutation: DELETE_SUBMISI,
              variables: {
                submisi_id
              }
        }).then(({ data }) => {
            // console.log(data)
            this.showAlert('success', 'Tugas berhasil dihapus')
            this.getRubriks()
        }).catch(({graphQLErrors}) => {
          this.showAlert('error', graphQLErrors[0].message)
        }).finally(() => {
          this.delete_dialog = false
          this.state.loading = false
        })
      },
      confirmSubmit(){
        this.submit_dialog = true
      },
      async submitSubmisi(mahasiswa_id){
         //mahasiswa_id hardcode karena sudah dicheck di serverside
        const result = await this.$apollo.mutate({
              mutation: SUBMIT_SUBMISI,
              variables: {
                mahasiswa_id
              }
        }).then(({ data }) => {
            // console.log(data)
            this.showAlert('success', 'Tugas berhasil disubmit')
            this.getRubriks()
        }).catch(({graphQLErrors}) => {
          this.showAlert('error', graphQLErrors[0].message)
        }).finally(() => {
          this.submit_dialog = false
          this.state.loading = false
        })
      }
    }
  };

</script>
<style lang="scss" scoped>
</style>
