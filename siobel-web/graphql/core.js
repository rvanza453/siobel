import gql from 'graphql-tag'

export const GET_FAKUKTASS = gql `
{
    fakultass{
        id
        nama
        jurusan {
            id
            nama
        }
    }
}`

export const GET_FAKUKTAS = gql `
query($id: ID!) {
    fakultas(id: $id){
        id
        nama
        jurusan {
            id
            nama
        }
    }
}`

export const GET_JURUSANS = gql `
{
    jurusans {
        id
        nama
    }
}`

export const GET_JURUSAN = gql `
query($id: ID!) {
    jurusan(id: $id){
        id
        nama
        fakultas {
            id
            nama
        }
        kelas {
            id
            nama
        }
        dosen {
            id
            nama
            nidn
        }
        mahasiswa {
            id
            nama
            npm
        }
    }
}`

export const GET_RUBRIKS = gql `
{
    rubriks{
        id
        keterangan
        indikator {
            id
            keterangan
            kegiatan {
                id
                nama
                max_poin
                sifat
                tipe_submisi {
                    id
                    nama
                }
            }
        }
    }
}`

export const ADD_INDIKATOR = gql `
mutation($rubrik_id: Int, $keterangan: String) {
    addIndikator(
      rubrik_id : $rubrik_id
      keterangan : $keterangan
    ) {
        id
        keterangan
    }
}`

export const UPDATE_INDIKATOR = gql `
mutation($id: ID!, $rubrik_id: Int, $keterangan: String) {
    updateIndikator(
        id : $id
        rubrik_id : $rubrik_id
        keterangan : $keterangan
    ) {
        id
        keterangan
    }
}`

export const DELETE_INDIKATOR = gql `
mutation($id: ID!) {
    deleteIndikator(id : $id)
}`



export const ADD_KEGIATAN = gql `
mutation(
    $indikator_id: Int,
    $tipe_submisi_id: Int,
    $nama: String,
    $max_poin: Int,
) {
    addKegiatan(
        indikator_id: $indikator_id
        tipe_submisi_id: $tipe_submisi_id
        nama: $nama
        max_poin: $max_poin
    ) {
        id
        nama
    }
}`

export const GET_KELASS = gql `
{
    kelass{
        id
        nama
    }
}`

export const GET_KELAS = gql `
query($id: ID!) {
    kelas(id: $id){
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
            submit
            jurusan {
                id
                nama
            }
            nilai_total {
                id
                nilai_total
            }
        }
        dosen {
            id
            nama
        }
    }
}`