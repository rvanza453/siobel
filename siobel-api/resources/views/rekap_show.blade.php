<table>
    <tr>
        <td colspan="4">REKAP NILAI PESERTA OUTBOUND BELA NEGARA SIOBEL</td>
    </tr>
    <tr>
        <td colspan="2">Fakultas</td>
        <td colspan="2">{{ $headers[0]->fakultas }}</td>
    </tr>
    <tr>
        <td colspan="2">Prodi</td>
        <td colspan="2">{{ $headers[0]->jurusan }}</td>
    </tr>
    <tr>
        <td colspan="2">Kelas</td>
        <td colspan="2">{{ $headers[0]->kelas }}</td>
    </tr>
    <tr>
        <td colspan="2">Dosen Penilai</td>
        <td colspan="2" rowspan="0"></td>
    </tr>
    @foreach($headers as $header)
        <tr>
            <td colspan="2"></td>
            <td> {{ $header->dosen }} </td>
        </tr>
    @endforeach
    
    <tr></tr>
    <tr></tr>

    <tr>
        <th><strong>No.</strong></th>
        <th><strong>NPM</strong></th>
        <th><strong>NAMA</strong></th>
        <th><strong>NILAI AKHIR</strong></th>
    </tr>

    @foreach($datas as $data)
            <tr>
                <td>{{ $loop->index + 1 }}</td>
                <td>{{ $data->npm }}</td>
                <td>{{ $data->nama }}</td>
                <td>{{ $data->nilai }}</td><s>
            </tr>
    @endforeach
</table>