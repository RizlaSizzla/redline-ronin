# Redline Ronin: campaign story

**Logline:** a broke kid with a tired Roadstar earns a place in a small tuning shop, then in a city's drift scene. Along the way they find out that the league everyone wants to join is rigged, and that its masked champion is the shop owner's son.

It's built on the web version's story: the rookie, Mika Kurose (harbor), Ren Akiyama (mountain), Hana Tachibana (city), Daichi Mori (rainy mountain), the Masked King (final), and the rigged league. New in this version: Gen (the mentor), Taku (the rookie friend), Kai Domon (the Iron Shogun enforcer) and the reveal of who the King is.

The full mission script, with dialogue, maps, objectives, rewards and music, is the data in `tools/campaign_story.py`. That file generates `scripts/campaign_data.gd`. There are 9 parts and 49 missions.

| Part | Title | Story | Pace |
|---|---|---|---|
| Prologue | First Ignition | Gen tests you. A ramen delivery turns into a drift bet with Taku. A night tandem behind Gen's old Roadstar. Gen gives you an Alpo Works. | calm |
| 1 | Nobody Knows Your Name | The harbor meet laughs at the Roadstar. Mika calls you a tourist, then loses the crane bay to you and gives you a nod. Taku makes stickers. | rising |
| 2 | Ghosts of the Mountain | Ren teaches with three words at a time ("Brake once."). Uphill, downhill, snow. The duel on Myogi is about the line, not winning. | quiet tension |
| 3 | Concrete Kingdom | Hana's Street Syndicate is half crew, half small business. The Redline League flyer shows up, and Hana bets the Syndicate's entry on a race with you. | funny, loud |
| 4 | Kings of the Harbor | The League qualifiers. Kai Domon leans on you. The scoreboard is rigged and you're cut (the setback). Mika finds you at 3 a.m. and gets you back in through the wild card. You beat Kai at the harbor final. | peak |
| 5 | The Long Road Home | Gen sends you north to Daichi, an old builder. You drive his wagon slowly. Taku reminds you racing is fun. A photo reveals Gen's son, Sho, is the Masked King. | reflective dip |
| 6 | Beyond the Limiter | Every crew is in the championship. Hana's timing logs expose the director, Kuroda. Kai learns his own scores were padded and asks for a straight race. The drivers run the final themselves. | build |
| 7 | The Last Ronin | Gen explains: Sho kept the rigged league alive because it paid drivers' rent. Two qualifying stages, a tandem with the unmasked King, one last party night, then the duel on Myogi. You win the Legend-class Arashi. | climax |
| Epilogue | Roads Never End | Thursday runs with Ren, the Starter Cup in cheap cars, and one last drive in the original Roadstar "so you remember." | warm |

**Story cars:** Alpo Works (Gen), Hayate Kaminari 84 (after Mika), Hayate Hiro Spider (Ren's practice car), Akatsuki Kinako 4D (Syndicate), Kurogane Kaji Wagon (Daichi's wagon), Ryujin Chochin SR (semi-final), Ryujin Arashi R4 (the King's car). The kei truck, the wagon and the Roadstar come back as loaners in later missions, so cheap cars stay relevant.

**Missing art:** there are no per-character portraits. Scenes use the five chapter strips and the key art as panels, and each speaker gets a coloured name plate. If you add portraits later, `_story_next()` is where they'd go.
