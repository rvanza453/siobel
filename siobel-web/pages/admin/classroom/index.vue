<template>
    <section>
      <v-layout
        column
        wrap
      >
        <v-card>
            <v-card-title>
                Kelas Bela Negara
            <v-spacer></v-spacer>
            </v-card-title>
            <v-card-text>
                <v-dialog v-model="add_nilai_dialog" persistent max-width="600px">
                  <template v-slot:activator="{ on }">
                    <v-btn v-on="on" class="mr-3" color="primary">Tambah Kelas</v-btn>
                  </template>
                  <v-form>
                    <v-card>
                      <v-card-title>
                        Tambah Kelas
                      </v-card-title>
                      <v-card-text>
                        <v-container>
                          <v-row>
                              <v-col cols="12">
                                  <v-text-field
                                      name="name"
                                      label="Nilai"
                                      id="id"
                                  ></v-text-field>
                              </v-col>
                              <v-col cols="4">
                                  <v-text-field
                                      name="name"
                                      label="Target Nilai"
                                      id="id"
                                  ></v-text-field>
                              </v-col>
                          </v-row>
                        </v-container>
                      </v-card-text>
                      <v-card-actions>
                        <v-spacer></v-spacer>
                        <v-btn color="grey" text @click="add_nilai_dialog = false">Batal</v-btn>
                        <v-btn color="primary" text>Tambah Nilai</v-btn>
                      </v-card-actions>
                    </v-card>
                  </v-form>
                </v-dialog>
            </v-card-text>
            <v-card-text>
                <v-simple-table>
                    <template v-slot:default>
                    <thead>
                        <tr>
                            <th>Kode</th>
                            <th>Program Studi</th>
                            <th>Jumlah Kelas</th>
                            <th>Dosen Pengampu</th>
                            <th>Kelas</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr v-for="(item, i) in classroom" :key="i">
                            <td>{{ item.code }}</td>
                            <td>{{ item.jurusan.jurusan }}</td>
                            <td>{{ item.class.length }}</td>
                            <td>
                                <ul>
                                    <li v-for="(lecturer, j) in item.lecturer" :key="j">
                                        {{lecturer.name}}
                                    </li>
                                </ul>
                            </td>
                            <td>
                                <span v-for="(classes, k) in item.class" :key="k">
                                    {{ classes.class_code }} <span v-if="k+1 < item.class.length">,</span>
                                </span>
                            </td>
                            <td class="text-center">
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on, attrs }">
                                    <v-btn v-bind="attrs" v-on="on" fab class="rounded-lg mx-1" x-small color="primary"><v-icon small>edit</v-icon></v-btn>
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
                    </tbody>
                    </template>
                </v-simple-table>
            </v-card-text>
        </v-card>
      </v-layout>
    </section>
</template>
<script>

  export default {
    name: 'index',
    layout: 'App_admin',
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
        alert:{
          show: false,
          type: '',
          message: '',
        },
        edited_keg: {},
        point: ["0","1","2","3","4","5"],
        value: null,
        classroom: [
          {
            id: '1',
            code: '011',
            jurusan: {
                id: '1',
                jurusan: 'Ekonomi Pembangunan'
            },
            class: [
                { id: '1', class_code: 'A'},
                { id: '2', class_code: 'B'},
                { id: '3', class_code: 'C'},
                { id: '4', class_code: 'D'},
            ],
            lecturer: [
                {
                    id: '1',
                    name: 'Dra. Ec. Niniek Imaningsih, M.P'
                },
                {
                    id: '2',
                    name: 'Cholid Fadil. S.Sos, M.Pd'
                },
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
      prepareEditKeg(bentuk_keg) {
        this.edited_keg = { ...bentuk_keg }
      }
    }
  };

</script>
<style lang="scss" scoped>
</style>
