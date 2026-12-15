create database Instagram;
use Instagram;
create table users(
Id int primary key auto_increment,
Name varchar(100),
EmailID varchar(255),
PhoneNumber varchar(25),
CreatedAt datetime default Now()
);

create table userMetadata(
Id int primary key auto_increment,
UserID int ,
FollowersCount int default 0,
FollowingCount int default 0,
PostsCount int default 0,
Bio varchar(255),
foreign key (UserID) references Users(Id)

);

create table Posts(
Id int primary key auto_increment,
UserId int,
PostDesc varchar(1000),
LikeCount int default 0,
CommentsCount int default 0,
PostedDate datetime default Now(),
foreign key (UserID) references Users(Id)

);
create table PostMedia(
Id int primary key auto_increment,
PostID int,
ImageLink varchar(255),

);