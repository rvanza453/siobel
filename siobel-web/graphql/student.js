import gql from 'graphql-tag'

export const GET_SELFMAHASISWA = gql `
query($id: ID!) {
    mahasiswa(id: $id){
        id
        nama
        npm
        telp
        image
        submit
        temp_nilai
        user {
            id
            email
        }
        nilai_total {
            id
            nilai_total
        }
        kelas {
            id
            nama
            dosen {
                id
                nama
            }
        }
        jurusan {
            id
            nama
            fakultas {
                id 
                nama
            }
        }
        submisi {
            id
            path
            link
            status
            nilai
            created_at
            kegiatan {
                id
                nama
                max_poin
            }
        }
    }
}`

export const ADD_SUBMISI = gql `
mutation(
    $kegiatan_id: Int!,
    $tipe_submisi_id: Int!,
    $path: String,
    $link: String,
) {
    addSubmisi(
        kegiatan_id: $kegiatan_id
        tipe_submisi_id: $tipe_submisi_id
        path: $path
        link: $link
    ) {
        id
        path
    }
}`


export const DELETE_SUBMISI = gql `
mutation(
    $submisi_id: Int!,
) {
    deleteSubmisi(
        id: $submisi_id
    )
}`

export const SUBMIT_SUBMISI = gql `
mutation(
    $id: String,
) {
    submitSubmisi(
        id: $id
    )
}`

export const UPDATE_MAHASISWA = gql `
mutation(
    $mahasiswa_id: ID!,
    $jurusan_id: String,
    $kelas_id: String,
    $nama: String,
    $npm: String,
    $telp: String,
    $image: String,
) {
    updateMahasiswa(
        mahasiswa_id: $mahasiswa_id,
        jurusan_id: $jurusan_id,
        kelas_id: $kelas_id,
        nama: $nama,
        npm: $npm,
        telp: $telp,
        image: $image,
    )
}`