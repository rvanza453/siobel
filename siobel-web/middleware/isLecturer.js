export default function ({ store, networkError, app, redirect }) {
    const hasToken = !!app.$apolloHelpers.getToken();
    if (!hasToken) {
        return redirect('/signin');
    }
    if (networkError === 401) {
        return redirect('/signin');
    }
    if (localStorage.getItem('role') !== 'dosen') {
        return redirect('/signin')
    }
}