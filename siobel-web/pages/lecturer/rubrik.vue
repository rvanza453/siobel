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
            <v-card-text v-if="!state.skeleton">
              <v-expansion-panels multiple accordion>
                  <v-expansion-panel v-for="nilai in rubriks" :key="nilai.id" expand focusable>
                      <v-expansion-panel-header>{{ nilai.keterangan }}
                      </v-expansion-panel-header>
                      <v-expansion-panel-content>
                      <v-simple-table>
                          <thead>
                              <th width="20%">Indikator</th>
                              <th width="25%">Bentuk Kegiatan</th>
                              <th width="10%">Sifat</th>
                              <th width="10%">Bukti Kegiatan</th>
                              <th class="text-center" width="10%">Point Maks</th>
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
                                  <td class="text-center">
                                      <span>{{kegiatan.tipe_submisi.nama}}</span>
                                  </td>
                                  <td class="text-center">
                                      {{ kegiatan.max_poin }}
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
  import {GET_RUBRIKS} from '@/graphql/core'

  export default {
    name: 'index',
    layout: 'App_lecturer',
    data() {
      return {
        profile: {
          username: ''
        },
        items: [
        ],
        add_nilai_dialog: false,
        add_indikator_dialog: false,
        add_keg_dialog: false,
        edit_keg_dialog: false,
        state: {
          skeleton: true,
          loading: false
        },
        alert:{
          show: false,
          type: '',
          message: '',
        },
        edited_keg: {},
        point: ["0","1","2","3","4","5"],
        value: null,
        nilais: [],
        rubriks: []
      };
    },
    mounted() {
      this.getRubriks()
    },
    methods: {
      prepareEditKeg(bentuk_keg) {
        this.edited_keg = { ...bentuk_keg }
      },
      async getRubriks() {
        const result = await this.$apollo.mutate({
          mutation: GET_RUBRIKS
        }).then(({ data }) => {
          this.rubriks = data.rubriks
          console.log(data)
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
