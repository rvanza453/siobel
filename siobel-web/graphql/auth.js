import gql from 'graphql-tag'

export const SIGNIN_MUTATION = gql `
mutation($email: String, $password: String) {
    login(
      email : $email
      password : $password
    ) {
        token
        user {
            id
            email
            token
            role {
                id
                nama
            }
            mahasiswa {
                id
            }
            dosen {
                id
            }
        }
    }
}`

export const SIGNUP_MUTATION = gql `
mutation($email: String, $npm: String, $nama: String, $password: String, $password_confirm: String) {
    register(
      email : $email
      npm : $npm
      nama : $nama
      password : $password
      password_confirm : $password_confirm
    )
}`

export const RESET_PASSWORD_MUTATION = gql `
mutation($email: String) {
    resetPassword(
      email : $email
    )
}`

export const CHANGE_PASSWORD = gql `
mutation updateUserPassword(
    $password_old: String!,
    $password_new: String!
) {
    updateUserPassword(
        password_old: $password_old
        password_new: $password_new
    )
}`