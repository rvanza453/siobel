<template>
    <section>
      <v-layout
        column
        wrap
      >
        <v-card v-if="!state.skeleton">
            <v-card-title>
                Penilaian Mahasiswa
            <v-spacer></v-spacer>
            </v-card-title>
            <v-card-text>
              <v-row>
                <v-col cols="12">
                  <v-simple-table>
                    <tbody>
                      <tr>
                        <td width="20%"><b>Nama</b></td>
                        <td>{{mahasiswa.nama}}</td>
                      </tr>
                      <tr>
                        <td><b>NPM</b></td>
                        <td>{{mahasiswa.npm}}</td>
                      </tr>
                      <tr>
                        <td><b>Fakultas</b></td>
                        <td>{{mahasiswa.jurusan.fakultas.nama}}</td>
                      </tr>
                      <tr>
                        <td><b>Program Studi</b></td>
                        <td>{{mahasiswa.jurusan.nama}}</td>
                      </tr>
                      <tr>
                        <td><b>Kelas</b></td>
                        <td>{{mahasiswa.kelas.nama}}</td>
                      </tr>
                      <tr>
                        <td><b>Dosen Pengampu</b></td>
                        <td class="py-2">
                          <span v-for="(dosen, i) in mahasiswa.kelas.dosen" :key="i">
                            {{dosen.nama}} <br>
                          </span>
                        </td>
                      </tr>
                      <template v-if="mahasiswa.nilai_total == null">
                        <tr>
                          <td><h3><b>Nilai Sementara</b></h3></td>
                          <td><h2 class="grey--text"><b>{{nilai_sementara}}</b></h2></td>
                        </tr>
                        <tr>
                          <td></td>
                          <td class="py-2">
                            <v-btn @click="kunci_dialog = true" color="primary"><v-icon left>lock</v-icon> Kunci Nilai</v-btn>
                          </td>
                        </tr>
                      </template>
                      <template v-if="mahasiswa.nilai_total != null">
                        <tr>
                          <td><h3><b>Nilai Akhir</b></h3></td>
                          <td><h2 class="primary--text"><b>{{mahasiswa.nilai_total.nilai_total}}</b></h2></td>
                        </tr>
                      </template>
                    </tbody>
                  </v-simple-table>
                </v-col>
                <!-- <v-col cols="6">
                  <v-row>
                    <v-col class="d-flex justify-center" cols="12">
                      <v-avatar
                        size="125"
                        color="grey"
                        class="profile"
                      >
                        <img src="">
                      </v-avatar>
                    </v-col>
                    <v-col class="d-flex justify-center" cols="12">
                      <v-btn color="primary" outlined><v-icon left>phone</v-icon> Hubungi</v-btn>
                    </v-col>
                  </v-row>
                </v-col> -->
              </v-row>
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
                </div>
                <v-expansion-panels multiple accordion>
                    <v-expansion-panel v-for="nilai in rubriks" :key="nilai.id" expand focusable>
                        <v-expansion-panel-header>{{ nilai.keterangan }}<v-spacer></v-spacer><span class="d-flex justify-end pr-5">Total nilai: &nbsp;<span class="primary--text">{{countScore(nilai)}}</span></span></v-expansion-panel-header>
                        <v-expansion-panel-content>
                        <v-simple-table>
                            <thead>
                                <th width="20%">Indikator</th>
                                <th width="25%">Bentuk Kegiatan</th>
                                <th width="10%">Sifat</th>
                                <th width="5%">Bentuk</th>
                                <th class="text-center" width="5%">Nilai</th>
                                <!-- <th class="text-center" width="5%">Point Maks</th> -->
                                <th class="text-center" width="10%">Tgl. Upload</th>
                                <th width="15%">Aksi</th>
                            </thead>
                            <tbody v-for="(indikator, x) in nilai.indikator" :key="x">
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
                                      <div v-if="kegiatan.submisi != null" class="primary--text">
                                        <span v-if="kegiatan.submisi.nilai != 0">
                                          {{ kegiatan.submisi.nilai }}
                                        </span>
                                        <span v-else>
                                          <v-chip color="error" class="px-5" small>Belum</v-chip>
                                        </span>
                                      </div>
                                      <span v-else class="primary--text">
                                        -
                                      </span>
                                    </td>
                                    <!-- <td class="text-center">
                                        {{ kegiatan.max_poin }}
                                    </td> -->
                                    <td v-if="kegiatan.submisi != null" class="text-center">
                                        {{ kegiatan.submisi.created_at }}
                                    </td>
                                    <td v-if="kegiatan.submisi == null" class="text-center">
                                        -
                                    </td>
                                    <td v-if="kegiatan.submisi != null" class="text-center">
                                      <v-tooltip bottom>
                                        <template v-slot:activator="{ on, attrs }">
                                          <v-btn target="_blank" :href="kegiatan.submisi.path" v-if="kegiatan.submisi.path != null" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>remove_red_eye</v-icon></v-btn>
                                          <v-btn target="_blank" :href="kegiatan.submisi.link" v-else v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>remove_red_eye</v-icon></v-btn>
                                        </template>
                                        <span>Lihat File</span>
                                      </v-tooltip>
                                      <v-tooltip bottom>
                                        <template v-slot:activator="{ on, attrs }">
                                          <v-btn download :href="kegiatan.submisi.path" v-if="kegiatan.submisi.path != null" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="indigo" dark><v-icon small>cloud_download</v-icon></v-btn>
                                          <v-btn download :href="kegiatan.submisi.link" v-else v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="indigo" dark><v-icon small>cloud_download</v-icon></v-btn>
                                        </template>
                                        <span>Download File</span>
                                      </v-tooltip>
                                      <v-tooltip v-if="kegiatan.submisi.status == 0" bottom>
                                        <template v-slot:activator="{ on, attrs }">
                                          <v-btn disabled @click="preparePoint(kegiatan)" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="primary"><v-icon small>edit</v-icon></v-btn>
                                        </template>
                                        <span>Tentukan Point</span>
                                      </v-tooltip>
                                      <v-tooltip v-if="kegiatan.submisi.status == 1" bottom>
                                        <template v-slot:activator="{ on, attrs }">
                                          <v-btn  @click="preparePoint(kegiatan)" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="primary"><v-icon small>edit</v-icon></v-btn>
                                        </template>
                                        <span>Tentukan Point</span>
                                      </v-tooltip>
                                    </td>
                                    <td v-if="kegiatan.submisi == null" class="text-center">
                                      <v-tooltip bottom>
                                        <template v-slot:activator="{ on, attrs }">
                                          <v-btn disabled v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>remove_red_eye</v-icon></v-btn>
                                        </template>
                                        <span>Lihat File</span>
                                      </v-tooltip>
                                      <v-tooltip bottom>
                                        <template v-slot:activator="{ on, attrs }">
                                          <v-btn disabled v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="indigo"><v-icon small>cloud_download</v-icon></v-btn>
                                        </template>
                                        <span>Download File</span>
                                      </v-tooltip>
                                      <v-tooltip bottom>
                                        <template v-slot:activator="{ on, attrs }">
                                          <v-btn disabled  @click="preparePoint(kegiatan)" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="primary"><v-icon small>edit</v-icon></v-btn>
                                        </template>
                                        <span>Tentukan Point</span>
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
            <v-dialog v-model="kunci_dialog" persistent max-width="600px">
              <v-form>
                <v-card>
                  <v-card-title>
                    Kunci Nilai
                  </v-card-title>
                  <v-card-text>
                    <v-alert prominent text type="error">
                      Nilai tidak dapat dirubah ketika dikunci,
                    Apakah anda yakin untuk mengunci nilai mahasiswa?
                    </v-alert>
                  </v-card-text>
                  <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="grey" text @click="kunci_dialog = false">Batal</v-btn>
                    <v-btn color="primary" text @click="kunciNilai">Kunci Nilai</v-btn>
                  </v-card-actions>
                </v-card>
              </v-form>
            </v-dialog>
            <v-dialog v-model="add_nilai_dialog" persistent width="600px">
              <v-form>
                <v-card>
                  <v-card-title>
                    Tentukan Point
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
                                    name="name"
                                    :placeholder="edited_keg.nama"
                                    id="id"
                                ></v-text-field>
                            </v-col>
                        </v-row>
                      <v-row>
                          <v-col cols="12">
                              <label for="">Tentukan Point</label>
                              <v-slider
                                v-model="edited_keg.submisi.nilai"
                                class="mt-2"
                                :tick-labels="point"
                                :max="edited_keg.max_poin"
                                step="1"
                                ticks="always"
                              ></v-slider>
                          </v-col>
                      </v-row>
                    </v-container>
                  </v-card-text>
                  <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="grey" text @click="add_nilai_dialog = false">Batal</v-btn>
                    <v-btn color="primary" text @click="updateNilai">Simpan Point</v-btn>
                  </v-card-actions>
                </v-card>
              </v-form>
            </v-dialog>
        </v-card>
      </v-layout>
    </section>
</template>
<script>
  import {GET_RUBRIKS, ADD_INDIKATOR, ADD_KEGIATAN} from '@/graphql/core'
  import {GET_SELFMAHASISWA} from '@/graphql/student'
  import {UPDATE_NILAI, KUNCI_NILAI } from '@/graphql/lecturer'

  export default {
    name: 'index',
    layout: 'App_lecturer',
    data() {
      return {
        kunci_dialog: false,
        mahasiswa_id: this.$route.params.id,
        dosen_id: localStorage.getItem('user-id'),
        profile: {
          username: ''
        },
        items: [
        ],
        add_nilai_dialog: false,
        alert:{
          show: false,
          type: '',
          message: '',
        },
        state: {
          skeleton: true,
          loading: false
        },
        edited_keg: {
          submisi: {nilai: 'null'}
        },
        point: ["0","1","2","3","4","5","6","7","8","9","10","11"],
        value: null,
        nilai_sementara: 0,
        nilais: [],
        rubriks: [],
        mahasiswa: null
      };
    },
    mounted() {
      this.getRubriks()
    },
    methods: {
      showAlert(type, message) {
        this.alert = { show: true, type, message }
      },
      countScore(item){
        var sum = 0
        for (let j = 0; j < item.indikator.length; j++) {
          for (let k = 0; k < item.indikator[j].kegiatan.length; k++) {
            sum += item.indikator[j].kegiatan[k].max_poin
          }
        }
        return sum
      },
      async updateNilai() {
        const submisi_id = this.edited_keg.submisi.id
        const kelas_id = this.mahasiswa.kelas.id
        const dosen_id = this.dosen_id
        const nilai = this.edited_keg.submisi.nilai
        const result = await this.$apollo.mutate({
          mutation: UPDATE_NILAI,
          variables: {
            submisi_id, kelas_id, dosen_id, nilai
          }
        }).then(({ data }) => {
          this.showAlert('success', 'Tugas berhasil dinilai')
          this.getRubriks()
        }).catch(({graphQLErrors}) => {
          this.showAlert('error', graphQLErrors[0].message)
        }).finally(() => {
          this.add_nilai_dialog = false
        })
      },
      async getRubriks() {
        const result = await this.$apollo.mutate({
          mutation: GET_RUBRIKS
        }).then(({ data }) => {
          this.nilais = data.rubriks
          this.getselfMahasiswa()
        }).catch((error) => {
          console.log(error)
        })
      },
      async kunciNilai() {
        const mahasiswa_id = this.mahasiswa_id
        const dosen_id = this.dosen_id
        const kelas_id = this.mahasiswa.kelas.id
        const result = await this.$apollo.mutate({
          mutation: KUNCI_NILAI,
          variables: {
            mahasiswa_id, dosen_id, kelas_id
          }
        }).then(({ data }) => {
          this.showAlert('success', 'Nilai berhasil dikunci')
          this.getRubriks()
        }).catch(({graphQLErrors}) => {
          this.showAlert('error', graphQLErrors[0].message)
        }).finally(() => {
          this.kunci_dialog = false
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
          this.state.skeleton = false
          return this.mapSubmisi(data.mahasiswa.submisi)
        }).catch((error) => {
          console.log(error)
        })
      },
      async mapSubmisi(submisi) {
        var sum = 0
        for (let i = 0; i < this.nilais.length; i++) {
          for (let j = 0; j < this.nilais[i].indikator.length; j++) {
            for (let k = 0; k < this.nilais[i].indikator[j].kegiatan.length; k++) {
              for (let x = 0; x < submisi.length; x++) {
                if (this.nilais[i].indikator[j].kegiatan[k].id == submisi[x].kegiatan.id) {
                  sum += submisi[x].nilai
                  this.nilais[i].indikator[j].kegiatan[k] = Object.assign({}, this.nilais[i].indikator[j].kegiatan[k], {submisi: submisi[x]})
                }
              }
            }
          }          
        }
        this.nilai_sementara = sum
        this.rubriks = {...this.nilais}
      },
      showAlert(type, message) {
        this.alert = { show: true, type, message }
      },
      preparePoint(kegiatan) {
        this.edited_keg = JSON.parse(JSON.stringify(kegiatan))
        this.add_nilai_dialog = true
      }
    }
  };

</script>
<style lang="scss" scoped>
</style>
