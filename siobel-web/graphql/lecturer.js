import gql from 'graphql-tag'

export const GET_SELFDOSEN = gql `
query($id: ID!) {
    dosen(id: $id){
        id
        nama
        nidn
        user {
            id
            email
        }
        jurusan {
            id
            nama
            fakultas {
                id
                nama
            }
        }
        kelas {
            id
            nama
            jurusan {
                id
                nama
                fakultas {
                    id
                    nama
                }
            }
            mahasiswa {
                id
                nama
                npm
            }
        }
    }
}`

export const UPDATE_NILAI = gql `
mutation updateNilai (
    $submisi_id: Int!,
    $kelas_id: Int,
    $dosen_id: Int,
    $nilai: Int,
) {
    updateNilai(
        submisi_id: $submisi_id
        kelas_id: $kelas_id
        dosen_id: $dosen_id
        nilai: $nilai
    )
}`

export const KUNCI_NILAI = gql `
mutation kunciNilai (
    $mahasiswa_id: Int!,
    $kelas_id: Int!,
    $dosen_id: Int!
) {
    kunciNilai(
        mahasiswa_id: $mahasiswa_id
        kelas_id: $kelas_id
        dosen_id: $dosen_id
    ) {
        id
    }
}`