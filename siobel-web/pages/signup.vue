<template>
    <v-container fluid class="fill-height">
        <v-row class="d-flex justify-center">
            <v-col xs="12" md="4">
                <div class="content content-full">
                <div>
                    <a href="/">
                    <!-- <img class="img-responsive" src="@/assets/img/ngeprintio-logo.png" alt="" style="width: auto !important; height: 40px;"> -->
                    </a>
                    <v-row class="d-flex justify-end mb-10">
                        <v-col cols="6">
                            <h2 class="grey--text"><b>SiOBEL</b></h2>
                        </v-col>
                        <v-col class="d-flex align-center" cols="3">
                            <v-img max-height="80" contain :src="require(`@/assets/img/upn_logo.png`)"></v-img>
                        </v-col>
                        <v-col class="d-flex align-center" cols="3">
                        <v-img max-height="100" contain :src="require(`@/assets/img/merdeka_belajar.png`)"></v-img>
                        </v-col>
                    </v-row>
                    <h2 class="mt-0 primary--text"><b>Buat Akun</b></h2>
                    <!-- Alert section -->
                    <div v-if="alert.show">
                    <v-alert :type="alert.type" dismissible>
                        <div class="white--text">
                        {{ alert.message }}
                        </div>
                    </v-alert>
                    </div>
                    <!-- End alert section -->
                    <v-form @submit.prevent="register">
                    <v-text-field
                        label="Username/Email"
                        v-model="input.email"
                        type="email"
                    />

                    <v-text-field
                        label="NPM"
                        v-model="input.npm"
                        type="text"
                    />

                    <v-text-field
                        label="Nama"
                        v-model="input.nama"
                        type="text"
                    />

                    <v-text-field
                        label="Password"
                        v-model="input.password"
                        :append-icon="show_password ? 'mdi-eye' : 'mdi-eye-off'"
                        :type="show_password ? 'text' : 'password'"
                        @click:append="show_password = !show_password"
                        autocomplete="on"
                    />

                    <v-text-field
                        label="Konfirmasi Password"
                        v-model="input.password_confirm"
                        :append-icon="show_password ? 'mdi-eye' : 'mdi-eye-off'"
                        :type="show_password ? 'text' : 'password'"
                        @click:append="show_password = !show_password"
                        autocomplete="on"
                    />
                    <v-btn
                        type="submit"
                        large
                        block
                        rounded
                        color="primary">
                        <v-progress-circular
                        :size="20"
                        :width="2"
                        indeterminate
                        color="white"
                        v-if="state.loading"
                        class="mr-2"
                        ></v-progress-circular>
                        Submit
                    </v-btn>
                    <div class="or-divider">
						<div class="divider"></div>
						<div class="or">ATAU</div>
						<div class="divider"></div>
					</div>
					<div class="text-center">
                        <router-link to="/signin">Masuk</router-link>
						<span class="mx-2">-</span>
                        <router-link to="/forgot-password">Lupa Password</router-link>
						<!-- <span class="mx-2">-</span>
                        <router-link to="/activate">Aktivasi akun</router-link> -->
					</div>
                    </v-form>
                </div>
                </div>
            </v-col>
        </v-row>
  </v-container>
</template>

<script>
import {SIGNUP_MUTATION} from '@/graphql/auth'

export default {
    name: 'Signup',
    layout: 'App',
    data() {
        return {
            input: {
                email: '',
                npm: '',
                nama: '',
                password: '',
                pasword_confirm: ''
            },
            show_password: false,
            state: {
                loading: false
            },
            alert: {
                show: false,
                type: '',
                message: ''
            }
        }
    },
    methods: {
        async register() {
            const { input: { email, npm, nama, password, password_confirm } } = this.$data;
            if (!this.state.loading) {
                this.alert.show = false
                this.state.loading = true
                const result = await this.$apollo.mutate({
                    mutation: SIGNUP_MUTATION,
                    variables: {
                        email, npm, nama, password, password_confirm
                    }
                }).then((data) => {
                    // console.log(data)
                    // this.gotoPage('activate')
                    this.showAlert('success', 'Akun berhasil dibuat')
                }).catch(({graphQLErrors}) => {
                    this.showAlert('error', graphQLErrors[0].message)
                }).finally(() => {
                    this.state.loading = false
                })
            }

        },
        showAlert(type, message) {
            this.alert = { show: true, type, message }
        },
        gotoPage(page) {
            this.$router.push(page)
        }
    }
}
</script>