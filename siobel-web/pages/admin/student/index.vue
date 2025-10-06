<template>
    <section>
      <v-layout
        column
        wrap
      >
        <v-card>
            <v-card-title>
                Mahasiswa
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
                            <th width="5%">No</th>
                            <th>Nama Mahasiswa</th>
                            <th>NPM</th>
                            <th>Jurusan</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr v-for="(item, i) in students" :key="i">
                            <td>{{ i+1}}</td>
                            <td>{{ item.name }}</td>
                            <td>{{ item.npm }}</td>
                            <td>{{ item.jurusan.jurusan }}</td>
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
        students: [
          {
            id: '1',
            name: 'Ilham Ade Widya Sampurno',
            npm : '1634010091',
            jurusan: {
                id: '1',
                jurusan: 'Teknik Informatika'
            }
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
