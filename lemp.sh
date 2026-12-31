sudo yum update -y
sudo yum install -y nginx mariadb105-server php8.6 php8.6-fpm php8.6-mysqlnd
sudo systemctl start nginx mariadb php-fpm
sudo systemctl enable --now nginx php-fpm mariadb
sudo systemctl status nginx php-fpm mariadb
