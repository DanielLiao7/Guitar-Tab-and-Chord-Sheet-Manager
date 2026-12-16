# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#

4.times do |n|
  User.create(
    :username => "test#{n}",
    :email => "test#{n}@test.local",
    :password => "Pass1234"
  )
end

Artist.create(
  :name => "Matt Redman"
)

Genre.create(
  :name => "Worship"
)

Song.create(
  :title => "10,000 Reasons",
  :user => User.first,
  :artist => Artist.first,
  :genre => Genre.first,
  :key => "G",
  :time_signature => "4/4",
  :bpm => 73
)

SheetType.create(
  :name => "Chords"
)


SheetType.create(
  :name => "Tabs"
)

Sheet.create(
  :name => "Chords for 10,000 Reasons",
  :sheet_type => SheetType.first,
  :song => Song.first,
  :capo => "No capo",
  :tuning => "Standard",
  :content => "D/F# = 200232

[Intro]
C G D/F# Em
 
C G Dsus4 D
 
[Chorus]
          C          G
Bless the Lord, O my soul,
D/F# Em
O my soul,
C             G    Dsus4 D
Worship His holy name.
          C        Em
Sing like never before,
C D  Em
O my soul.
     C              D        C/G  G
I'll worship Your holy name.
 
[Verse 1]
    C         G           D       Em
The sun comes up, it's a new day dawning;
C            G            D     Em
It's time to sing Your song again.
C            G              D           Em
Whatever may pass, and whatever lies before me,
C2         G                Dsus4 D  G   Gsus4 G
Let me be singing when the even- ing comes.
 
[Chorus]
           C          G
Bless the Lord, O my soul,
D/F# Em
O my soul,
C             G    Dsus4 D
Worship His holy name.
          C        Em
Sing like never before,
C D  Em
O my soul.
     C              D        C/G  G
I'll worship Your holy name.
 
[Verse 2]
       C       G                D        Em
You're rich in love, and You're slow to anger.
      C       G               D         Em
Your name is great, and Your heart is kind.
    C        G                D       Em
For all Your goodness, I will keep on singing;
C2           G              Dsus4 D  G    Gsus4 G
Ten thousand reasons for my heart to find.
 
[Chorus]
           C          G
Bless the Lord, O my soul,
D/F# Em
O my soul,
C             G    Dsus4 D
Worship His holy name.
          C        Em
Sing like never before,
C D  Em
O my soul.
     C              D        C/G  G
I'll worship Your holy name.
 
[Verse 3]
    C       G           D            Em
And on that day when my strength is failing,
    C         G            D         Em
The end draws near, and my time has come;
C        G                   D        Em
Still my soul will sing Your praise unending:
C2           G                 Dsus4  D  G  Gsus4 G
Ten thousand years and then fore - - vermore!
 
[Chorus]
           C          G
Bless the Lord, O my soul,
D/F# Em
O my soul,
C             G    Dsus4 D
Worship His holy name.
          C        Em
Sing like never before,
C D  Em
O my soul.
     C             D     G
I'll worship Your holy name.
 
           C          G
Bless the Lord, O my soul,
D/F# Em
O my soul,
C             G    Dsus4 D
Worship His holy name.
          C        Em
Sing like never before,
C D  Em
O my soul.
     C             D     G
I'll worship Your holy name.
 
[Ending]
            C             D     Em
Yes, I will worship Your holy name.
           C             D     G
Lord, I'll worship Your holy name.
"
)
