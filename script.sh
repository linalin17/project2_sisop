#Direktori untuk mencari file dan direktori tujuan backup
source_directory="/home/herlina/Documents/project_file_manajemen"
backup_directory="/home/herlina/backups"
log_file="/home/herlina/logs/backup_log.txt"

#fungsi untuk mencatat log dengan timestamp
log_message() {
echo "$(date +"%Y-%m-%d %H:%M:%S") - $1" >> $log_file
}

#mencari file yang dimodifikasi dalam 7 hari terakhir dan berekstensi .txt
find "$source_directory" -type f -name "*.txt" -mtime -7 > file_to_backup.txt

#membuat arsip tar.gz dengan timestamp
timestamp=$(date +"%Y%m%d%H%M%S")
archive_name="backup_$timestamp.tar.gz"

#melakukan kompresi file dengan tar dan gzip
echo "compressing files into $archive_name..."
tar -czf "$backup_directory/$archive_name" -T file_to_backup.txt

#cek apakah kompresi berhasil
if [ $? -eq 0 ]; then

#jika berhasil, catat log dan beri notifikasi
log_message "backup berhasil: $archive_name"
echo "backup berhasil: $archive_name"
notify-send "backup sukses" "backup file berhasil dibuat: $archive_name"

else

#jika gagal, catat log dan beri notifikasi
log_message "backup gagal"
echo "backup gagal!"
notify-send "backup gagal" "terjadi kesalahan saat membuat backup."

fi
