/*Retrive the name of all tracks that have more than 1 billion streams.
List all the albums along their repective artist
Get the total number of comments for tracks where licensed = TRUE.
Find all tracks that belong to teh album type single.
Count the total number od track by each artist*/
use spotify;
/*(Q1)Retrive the name of all tracks that have more than 1 billion streams.*/
select * from cleaned_dataset
where stream > 1000000000;
select count(stream) from cleaned_dataset
where stream > 1000000000;

/*(Q2)List all albums along with their respective artists.*/
select distinct album,Artist from cleaned_dataset
order by 1;
select count(distinct album,Artist) from cleaned_dataset;

/*(Q3)Get the total number of comments for tracks where licensed = TRUE.*/
select sum(comments) from cleaned_dataset
where licensed = 'true';

/*(Q4)Find all tracks that belong to teh album type single.*/
select track from cleaned_dataset
where album_type='single';

/*(Q5)Count the total number of track by each artist*/
select artist,count(distinct track) from cleaned_dataset
group by artist;

/*(Q6)calculate the average danceability of tracks in each album*/
select distinct album,avg(Danceability) from cleaned_dataset
group by album
order by 2 desc;

/*(Q7)Find the top 5 tracks with the highest energy values*/
select track,max(energy) from cleaned_dataset
group by track
order by max(energy) desc
limit 5;

/*(Q8)List all the tracks along with their veiws and likes where official_vedio= TRUE*/
select track,sum(views) as total_views, sum(likes) as total_likes from cleaned_dataset
where official_video= 'true'
group by track
order by 2 desc
limit 5;

/*(Q9)For each album, calculate total views of all associated tracks*/
select distinct album,track, sum(Views) as total_Views
from cleaned_dataset
group by album,track
order by 3 desc
limit 5;

/*(Q10) Retrive the track names that have been streamed on youtube more than spotify*/


select track, 
	coalesce(sum(case when most_playedon ='Youtube' then stream end),0) as streamed_on_youtube,
	coalesce(sum(case when most_playedon ='Spotify' then stream end),0) as streamed_on_spotify
from cleaned_dataset
group by track
having streamed_on_spotify < streamed_on_youtube ;

/*(Q11)Write a query to find tracks where the liveness is above the average*/
select track,artist,liveness from cleaned_dataset
where liveness > (select avg(liveness) from cleaned_dataset);


/*(Q12)Write the top 3 most visited tracks for each artist usimg widow function*/
select artist,
		track,
		sum(views) as total_views,
        dense_rank() OVER(partition by artist order by sum(views) desc) as ranking
from cleaned_dataset 
group by 1,2
order by 1,3 desc;

/*Calculate the difference between the hightest energ and lowest energy values for track in each album*/
with t3 as
(select 
	album,
	max(energy) as highest_energy, 
    min(energy) as lowest_energy 
from cleaned_dataset
group by album
) 
select 
	album,
    highest_energy - lowest_energy as energ_diff
from t3
order by energ_diff desc;
	


