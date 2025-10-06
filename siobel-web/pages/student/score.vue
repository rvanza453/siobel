<template>
    <section>
      <v-layout
        column
        wrap
      >
        <v-card>
            <v-card-title>
                Penilaian Mahasiswa
            <v-spacer></v-spacer>
            </v-card-title>
            <v-card-text>
              <v-row>
                <v-col cols="6">
                  <v-simple-table dense>
                    <tbody>
                      <tr>
                        <td width="30%"><b>Nama</b></td>
                        <td>John Doe</td>
                      </tr>
                      <tr>
                        <td><b>NPM</b></td>
                        <td>1634010091</td>
                      </tr>
                      <tr>
                        <td><b>Fakultas</b></td>
                        <td>Fakultas Ilmu Komputer</td>
                      </tr>
                      <tr>
                        <td><b>Program Studi</b></td>
                        <td>Informatika</td>
                      </tr>
                      <tr>
                        <td><b>Kelas</b></td>
                        <td>A</td>
                      </tr>
                      <tr>
                        <td><b>Dosen Pengampu</b></td>
                        <td>Dr. Boyke</td>
                      </tr>
                      <tr>
                        <td><h3><b>Nilai</b></h3></td>
                        <td><h2 class="primary--text"><b>80</b></h2></td>
                      </tr>
                    </tbody>
                  </v-simple-table>
                </v-col>
                <v-col cols="6">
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
                </v-col>
              </v-row>
            </v-card-text>
            <v-dialog v-model="add_nilai_dialog" persistent max-width="600px">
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
                                    :placeholder="edited_keg.bentuk"
                                    id="id"
                                ></v-text-field>
                            </v-col>
                        </v-row>
                      <v-row>
                          <v-col cols="12">
                              <label for="">Tentukan Point</label>
                              <v-slider
                                class="mt-2"
                                v-model="slider"
                                :tick-labels="point"
                                :max="edited_keg.point"
                                step="1"
                                ticks="always"
                                tick-size="5"
                              ></v-slider>
                          </v-col>
                      </v-row>
                    </v-container>
                  </v-card-text>
                  <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="grey" text @click="add_nilai_dialog = false">Batal</v-btn>
                    <v-btn color="primary" text @click='addNilai'>Simpan Point</v-btn>
                  </v-card-actions>
                </v-card>
              </v-form>
            </v-dialog>
            <v-card-text>
                <v-expansion-panels multiple accordion>
                    <v-expansion-panel v-for="nilai in nilais" :key="nilai.id" expand focusable>
                        <v-expansion-panel-header>{{ nilai.nilai }}<v-spacer></v-spacer><span class="d-flex justify-end pr-5">Total nilai: &nbsp;<span class="primary--text">20</span></span></v-expansion-panel-header>
                        <v-expansion-panel-content>
                        <v-simple-table>
                            <thead>
                                <th width="25%">Indikator</th>
                                <th width="20%">Bentuk Kegiatan</th>
                                <th width="10%">Sifat</th>
                                <th width="10%">Bukti Kegiatan</th>
                                <th width="10%">Format File</th>
                                <th width="5%">Point</th>
                                <th>Aksi</th>
                            </thead>
                            <tbody>
                                <template v-for="indikator in nilai.indikator">
                                    <tr v-for="(bentuk_keg, i) in indikator.bentuk_keg" :key="i">
                                        <td v-if="i === 0" :rowspan="indikator.bentuk_keg.length">{{indikator.indikator}}</td>
                                        <td>{{bentuk_keg.bentuk}}</td>
                                        <td class="text-center">
                                            <v-chip v-if="bentuk_keg.sifat == 1" color="primary" class="px-5" small>Wajib</v-chip>
                                            <v-chip v-else color="warning" class="px-5" small>Pilihan</v-chip>
                                        </td>
                                        <td>
                                            <span v-if="bentuk_keg.bukti_keg == 1">Foto dan deskripsi</span>
                                            <span v-if="bentuk_keg.bukti_keg == 0">Video</span>
                                        </td>
                                        <td>
                                            <span v-if="bentuk_keg.bukti_keg == 1">Pdf maks 500 kb</span>
                                            <span v-if="bentuk_keg.bukti_keg == 0">Video maks 10 mb</span>
                                        </td>
                                        <td>
                                            {{ bentuk_keg.point }}
                                        </td>
                                        <td class="text-center">
                                            <v-tooltip bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="warning"><v-icon small>remove_red_eye</v-icon></v-btn>
                                              </template>
                                              <span>Lihat File</span>
                                            </v-tooltip>
                                            <v-tooltip bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="indigo" dark><v-icon small>cloud_download</v-icon></v-btn>
                                              </template>
                                              <span>Download File</span>
                                            </v-tooltip>
                                            <v-tooltip bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn @click="preparePoint(bentuk_keg)" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="primary"><v-icon small>edit</v-icon></v-btn>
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
        </v-card>
      </v-layout>
    </section>
</template>
<script>

  export default {
    name: 'index',
    layout: 'App_student',
    data() {
      return {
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
        edited_keg: {},
        point: ["0","1","2","3","4","5"],
        value: null,
        nilais: [
          {
            id: '1',
            nilai: 'Nilai Kebangsaan',
            indikator: [
              {
                id: '1',
                indikator: 'Menjaga tanah air dan pekarangan serta seluruh ruang wilayah Indonesia',
                bentuk_keg: [
                    {
                        id: '1',
                        bentuk: 'Bercocok tanam',
                        sifat: 1,
                        bukti_keg: 1,
                        point: '3'
                    },
                    {
                        id: '2',
                        bentuk: 'Memilah sampah',
                        sifat: 0,
                        bukti_keg: 0,
                        point: '5'
                    }
                ]
            },
            {
                id: '2',
                indikator: 'Jiwa dan raganya bangga sebagai bangsa Indonesia',
                bentuk_keg: [
                    {
                        id: '1',
                        bentuk: 'Memakai batik pada saat kuliah',
                        sifat: 1,
                        bukti_keg: 1,
                        point: '3'
                    },
                    {
                        id: '2',
                        bentuk: 'Menggunakan atribut lambang negara pada perangkat pribadi',
                        sifat: 0,
                        bukti_keg: 0,
                        point: '3'
                    }
                ]
            }
            ]
          },
          {
            id: '2',
            nilai: 'Nilai Kebersihan',
            indikator: [
              {
                id: '1',
                indikator: 'Menjaga tanah air dan pekarangan serta seluruh ruang wilayah Indonesia',
                bentuk_keg: [
                    {
                        id: '1',
                        bentuk: 'Bercocok tanam',
                        sifat: 1,
                        bukti_keg: 1,
                        point: '3'
                    },
                    {
                        id: '2',
                        bentuk: 'Memilah sampah',
                        sifat: 0,
                        bukti_keg: 0,
                        point: '3'
                    }
                ]
            },
            {
                id: '2',
                indikator: 'Jiwa dan raganya bangga sebagai bangsa Indonesia',
                bentuk_keg: [
                    {
                        id: '1',
                        bentuk: 'Memakai batik pada saat kuliah',
                        sifat: 1,
                        bukti_keg: 1,
                        point: '3'
                    },
                    {
                        id: '2',
                        bentuk: 'Menggunakan atribut lambang negara pada perangkat pribadi',
                        sifat: 0,
                        bukti_keg: 0,
                        point: '3'
                    }
                ]
            }
            ]
          }
            
        ]
      };
    },
    mounted() {
    //   this.checkAsesiData();
    },
    methods: {
      checkAsesiData() {
        this.profile.username = localStorage.getItem('lsp-username');
      },
      preparePoint(bentuk_keg) {
        this.edited_keg = { ...bentuk_keg }
        this.add_nilai_dialog = true
      }
    }
  };

</script>
<style lang="scss" scoped>
</style>
