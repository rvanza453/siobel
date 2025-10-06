<template>
    <section>
      <v-layout
        column
        wrap
      >
        <v-card>
            <v-card-title>
                Rubrik Bela Negara
            <v-spacer></v-spacer>
            </v-card-title>
            <v-card-text>
                <v-dialog v-model="add_indikator_dialog" persistent max-width="600px">
                  <template v-slot:activator="{ on }">
                    <v-btn v-on="on" class="mr-3" color="primary">Tambah Indikator</v-btn>
                  </template>
                  <v-form>
                    <v-card>
                      <v-card-title>
                        Tambah Indikator
                      </v-card-title>
                      <v-card-text>
                        <v-container>
                          <v-row>
                              <v-col cols="12">
                                  <v-select
                                      :items="nilais"
                                      v-model="indikator_form.rubrik_id"
                                      item-text="keterangan"
                                      item-value="id"
                                      label="Nilai"
                                  ></v-select>
                              </v-col>
                              <v-col cols="12">
                                  <v-text-field
                                      v-model="indikator_form.keterangan"
                                      name="name"
                                      label="Indikator"
                                      id="id"
                                  ></v-text-field>
                              </v-col>
                          </v-row>
                        </v-container>
                      </v-card-text>
                      <v-card-actions>
                        <v-spacer></v-spacer>
                        <v-btn color="grey" text @click="add_indikator_dialog = false">Batal</v-btn>
                        <v-btn color="primary" text @click="addIndikator">Tambah Indikator</v-btn>
                      </v-card-actions>
                    </v-card>
                  </v-form>
                </v-dialog>
                <v-dialog v-model="add_keg_dialog" persistent max-width="600px">
                  <template v-slot:activator="{ on }">
                    <v-btn v-on="on" class="mr-3" color="primary">Tambah Bentuk Kegiatan</v-btn>
                  </template>
                  <v-form>
                    <v-card>
                      <v-card-title>
                        Tambah Bentuk Kegiatan
                      </v-card-title>
                      <v-card-text>
                        <v-container>
                          <v-row>
                              <v-col cols="12">
                                  <v-select
                                      :items="nilais"
                                      @input='selectIndikator'
                                      item-text="keterangan"
                                      item-value="id"
                                      label="Pilih Nilai"
                                  ></v-select>
                              </v-col>
                              <v-col cols="12">
                                  <v-select
                                      v-model="kegiatan_form.indikator_id"
                                      :items="selectedIndikator"
                                      item-text="keterangan"
                                      item-value="id"
                                      label="Pilih Indikator"
                                  ></v-select>
                              </v-col>
                              <v-col cols="12">
                                  <v-text-field
                                      v-model="kegiatan_form.nama"
                                      name="name"
                                      label="Bentuk Kegiatan"
                                      id="id"
                                  ></v-text-field>
                              </v-col>
                              <v-col cols="12">
                                  <v-select
                                      v-model="kegiatan_form.tipe_submisi_id"
                                      :items="tipe_submisis"
                                      item-text="nama"
                                      item-value="id"
                                      label="Pilih Format Tugas"
                                  ></v-select>
                              </v-col>
                              <v-col cols="12">
                                  <label for="">Sifat Kegiatan</label>
                                  <v-radio-group row v-model="value">
                                      <v-radio label="Wajib" value="1"></v-radio>
                                      <v-radio label="Pilihan" value="0"></v-radio>
                                  </v-radio-group>
                              </v-col>
                              <v-col cols="12">
                                  <label for="">Tentukan Poin Maksimal</label>
                                  <v-slider
                                    class="mt-2"
                                    v-model="kegiatan_form.max_poin"
                                    :tick-labels="point"
                                    :max="5"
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
                        <v-btn color="grey" text @click="add_keg_dialog = false">Batal</v-btn>
                        <v-btn color="primary" text @click="addKegiatan">Tambah Kegiatan</v-btn>
                      </v-card-actions>
                    </v-card>
                  </v-form>
                </v-dialog>
            </v-card-text>
            <v-card-text>
                <div v-if="alert.show">
                  <v-alert text :type="alert.type" dismissible>
                      {{ alert.message }}
                  </v-alert>
                </div>
                <v-expansion-panels multiple accordion>
                    <v-expansion-panel v-for="nilai in nilais" :key="nilai.id" expand focusable>
                        <v-expansion-panel-header>{{ nilai.keterangan }}<v-spacer></v-spacer><span class="d-flex justify-end pr-5">Target nilai: 20</span></v-expansion-panel-header>
                        <v-expansion-panel-content>
                        <v-simple-table>
                            <thead>
                                <th width="30%">Indikator</th>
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
                                                <v-btn @click="prepareEditKeg(bentuk_keg)" v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="primary"><v-icon small>edit</v-icon></v-btn>
                                              </template>
                                              <span>Edit</span>
                                            </v-tooltip>
                                            <v-tooltip bottom>
                                              <template v-slot:activator="{ on, attrs }">
                                                <v-btn v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="error"><v-icon small>delete</v-icon></v-btn>
                                              </template>
                                              <span>Hapus</span>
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
  import {GET_RUBRIKS, ADD_INDIKATOR, ADD_KEGIATAN} from '@/graphql/core'

  export default {
    name: 'index',
    layout: 'App_admin',
    data() {
      return {
        profile: {
          username: ''
        },
        dummy: null,
        slider: null,
        items: [
        ],
        state: {
          skeleton: true,
          loading: false
        },
        add_indikator_dialog: false,
        add_keg_dialog: false,
        edit_keg_dialog: false,
        alert:{
          show: false,
          type: '',
          message: '',
        },
        selectedIndikator: [],
        edited_keg: {},
        point: ["0","1","2","3","4","5"],
        tipe_submisis: [
          { id: '1', nama: 'Dokumen Pdf' },
          { id: '2', nama: 'Gambar' },
          { id: '3', nama: 'Video' }
        ],
        value: null,
        nilais: [],
        kegiatan_form: {
          indikator_id: '',
          tipe_submisi_id: '',
          nama: '',
          max_poin: ''
        },
        indikator_form: {
          rubrik_id: '',
          keterangan: ''
        },
        bentuk_keg_form: {
          indikators: [],
          indikator_id: '',
          tipe_submisi_id: '',
          nama: '',
          max_poin: ''
        }
      };
    },
    mounted() {
      this.getRubriks()
    },
    methods: {
      showAlert(type, message) {
        this.alert = { show: true, type, message }
      },
      prepareEditKeg(bentuk_keg) {
        this.edited_keg = { ...bentuk_keg }
      },
      async addKegiatan() {
        this.alert.show = false;
        const { kegiatan_form: {indikator_id, nama, max_poin, tipe_submisi_id} } = this.$data;
        const result = await this.$apollo.mutate({
              mutation: ADD_KEGIATAN,
              variables: {
                indikator_id, nama, max_poin, tipe_submisi_id
              }
        }).then(({ data }) => {
            console.log(data)
            this.showAlert('success', 'Kegiatan baru berhasil ditambahkan')
            this.getRubriks()
        }).catch(({graphQLErrors}) => {
          console.log(graphQLErrors)
          this.showAlert('error', graphQLErrors[0].message)
        }).finally(() => {
          this.add_keg_dialog = false
        })
      },
      async getRubriks() {
        const result = await this.$apollo.mutate({
          mutation: GET_RUBRIKS
        }).then(({ data }) => {
          console.log(data)
          this.nilais = data.rubriks
        }).catch((error) => {
          console.log(error)
        }).finally(() => {
          this.state.skeleton = false
        })
      },
      selectIndikator(item) {
        // console.log(this.nilais.filter(x => x.id === item).map(x => x.indikator))
        this.selectedIndikator = this.nilais.find(x => x.id === item).indikator
      },
      async addIndikator() {
        this.alert.show = false;
        const { indikator_form: {rubrik_id, keterangan} } = this.$data;
        const result = await this.$apollo.mutate({
              mutation: ADD_INDIKATOR,
              variables: {
                rubrik_id, keterangan
              }
        }).then(({ data }) => {
            console.log(data)
            this.showAlert('success', 'Indikator baru berhasil ditambahkan');
            this.getRubriks()
        }).catch(({graphQLErrors}) => {
          console.log(graphQLErrors);
          this.showAlert('error', graphQLErrors[0].message);
        }).finally(() => {
          this.add_indikator_dialog = false;
        })
      }
    }
  };

</script>
<style lang="scss" scoped>
</style>
