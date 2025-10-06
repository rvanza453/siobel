export const state = () =>({
    auth: null
})

export const mutations = {
    setAuth(state, auth) {
        state.auth = auth
    }
}
export const getters = {
    auth: (state) => state.auth
}
export const actions = {
}