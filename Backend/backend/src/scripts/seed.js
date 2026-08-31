const axios = require('axios');
const { pool } = require('../config/connection');

// 100 Unique Authentic Indian First Names (Single names, NO last names)
const indianSingleNames = [
  'Aarav', 'Ananya', 'Rohan', 'Priya', 'Aditya', 'Sneha', 'Vikram', 'Neha', 'Rahul', 'Pooja',
  'Amit', 'Divya', 'Rajesh', 'Kavita', 'Suresh', 'Deepika', 'Karthik', 'Swati', 'Manish', 'Ritu',
  'Deepak', 'Meera', 'Sanjay', 'Anjali', 'Arjun', 'Sunita', 'Varun', 'Shreya', 'Gaurav', 'Isha',
  'Nikhil', 'Tanvi', 'Siddharth', 'Bhavna', 'Abhishek', 'Pallavi', 'Pranav', 'Payal', 'Harsh', 'Radhika',
  'Kunal', 'Rashmi', 'Vivek', 'Nandini', 'Alok', 'Simran', 'Akash', 'Shruti', 'Tarun', 'Komal',
  'Ayush', 'Riya', 'Mohit', 'Kriti', 'Yash', 'Sakshi', 'Chetan', 'Vidya', 'Mayank', 'Preeti',
  'Dev', 'Sonali', 'Sahil', 'Nidhi', 'Rohit', 'Chetna', 'Sameer', 'Rashi', 'Vishal', 'Tanya',
  'Ashwin', 'Jyoti', 'Ankit', 'Vandana', 'Harish', 'Ankita', 'Bharat', 'Rekha', 'Gautam', 'Shilpa',
  'Hemant', 'Lavanya', 'Jay', 'Manisha', 'Lokesh', 'Poonam', 'Naveen', 'Garima', 'Pankaj', 'Archana',
  'Rakesh', 'Dolly', 'Sachin', 'Geeta', 'Sandeep', 'Karishma', 'Saurabh', 'Leela', 'Tushar', 'Madhu'
];

const indianResearchTemplates = [
  {
    title: "Layer 1 Scalability & India Web3 Ecosystem Adoption",
    notes: "Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions.",
    rating: 5
  },
  {
    title: "Smart Contract Growth & DeFi Protocol Inflows",
    notes: "High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia.",
    rating: 4
  },
  {
    title: "Tokenomics, Staking Yields & Supply Schedule",
    notes: "Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes.",
    rating: 4
  },
  {
    title: "Market Valuation, Liquidity & INR Pair Trading",
    notes: "Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification.",
    rating: 3
  },
  {
    title: "Cross-Chain Interoperability & Enterprise Solutions",
    notes: "Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases.",
    rating: 5
  },
  {
    title: "Technical Support, Volume Profile & Momentum Analysis",
    notes: "Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation.",
    rating: 4
  },
  {
    title: "Decentralized Governance & Community Growth",
    notes: "Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs).",
    rating: 4
  },
  {
    title: "DEX Volume Trends & Liquidity Pool Depth",
    notes: "24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact.",
    rating: 5
  },
  {
    title: "Macro Hedge Characteristics & Digital Store of Value",
    notes: "Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation.",
    rating: 5
  },
  {
    title: "Emerging Web3 Gaming & NFT Ecosystem Traction",
    notes: "High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding.",
    rating: 4
  }
];

async function seedIndianSingleNames() {
  console.log('🚀 Updating database with 100 Indian Single Names (NO Last Names)...');

  try {
    // 1. Fetch 100 Real Coins from CoinGecko
    console.log('\n📥 1. Fetching Top 100 Real Coins from CoinGecko API...');
    const response = await axios.get('https://api.coingecko.com/api/v3/coins/markets', {
      params: {
        vs_currency: 'usd',
        order: 'market_cap_desc',
        per_page: 100,
        page: 1,
        sparkline: false
      },
      headers: process.env.COINGECKO_API_KEY ? { 'x-cg-demo-api-key': process.env.COINGECKO_API_KEY } : {}
    });

    const geckoCoins = response.data;

    for (const coin of geckoCoins) {
      await pool.query(`
        INSERT INTO coins (coin_gecko_id, symbol, name, image)
        VALUES (?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE symbol=VALUES(symbol), name=VALUES(name), image=VALUES(image)
      `, [coin.id, coin.symbol.toUpperCase(), coin.name, coin.image]);
    }

    const [coinsInDb] = await pool.query('SELECT id, coin_gecko_id, symbol, name FROM coins ORDER BY id ASC LIMIT 100');
    console.log(`✅ Coins table verified: ${coinsInDb.length} coins.`);

    // 2. Insert 100 Single-Name Indian Users
    console.log('\n👥 2. Updating `users` table with 100 Single-Name Indian Users (No Last Names)...');
    for (let i = 1; i <= 100; i++) {
      const singleName = indianSingleNames[i - 1];
      const email = `${singleName.toLowerCase()}${i}@crypto-market.in`;

      await pool.query(`
        INSERT INTO users (id, name, email)
        VALUES (?, ?, ?)
        ON DUPLICATE KEY UPDATE name=VALUES(name), email=VALUES(email)
      `, [i, singleName, email]);
    }

    const [usersInDb] = await pool.query('SELECT id, name, email FROM users ORDER BY id ASC LIMIT 100');
    console.log(`✅ Users table updated with single names (e.g. ${usersInDb[0].name}, ${usersInDb[1].name}, ${usersInDb[2].name}). Total: ${usersInDb.length}`);

    // 3. Update Watchlists
    console.log('\n⭐ 3. Updating 100 entries in `watchlists` table...');
    await pool.query('DELETE FROM watchlists');
    for (let i = 0; i < 100; i++) {
      const user = usersInDb[i % usersInDb.length];
      const coin = coinsInDb[(i * 3) % coinsInDb.length];

      await pool.query(`
        INSERT IGNORE INTO watchlists (user_id, coin_id)
        VALUES (?, ?)
      `, [user.id, coin.id]);
    }
    const [watchlistCount] = await pool.query('SELECT COUNT(*) as total FROM watchlists');
    console.log(`✅ Watchlists table updated. Total records: ${watchlistCount[0].total}`);

    // 4. Update Research Notes
    console.log('\n📝 4. Updating 100 research notes authored by single-name analysts...');
    await pool.query('DELETE FROM research_notes');
    for (let i = 0; i < 100; i++) {
      const user = usersInDb[i % usersInDb.length];
      const coin = coinsInDb[i % coinsInDb.length];
      const template = indianResearchTemplates[i % indianResearchTemplates.length];
      const title = `${coin.name} (${coin.symbol}) - ${template.title}`;
      const notes = `${template.notes} Research report compiled by ${user.name}.`;
      const rating = template.rating;

      await pool.query(`
        INSERT INTO research_notes (user_id, coin_id, title, notes, rating)
        VALUES (?, ?, ?, ?, ?)
      `, [user.id, coin.id, title, notes, rating]);
    }
    const [notesCount] = await pool.query('SELECT COUNT(*) as total FROM research_notes');
    console.log(`✅ Research notes table updated. Total records: ${notesCount[0].total}`);

    // 5. Update Price History
    console.log('\n📈 5. Updating 200 real price history records into `price_history` table...');
    await pool.query('DELETE FROM price_history');
    for (let i = 0; i < geckoCoins.length; i++) {
      const geckoCoin = geckoCoins[i];
      const dbCoin = coinsInDb.find(c => c.coin_gecko_id === geckoCoin.id);
      if (!dbCoin) continue;

      const currentPrice = geckoCoin.current_price || 1.0;
      const baseTimestamp = Date.now();

      for (let day = 0; day < 2; day++) {
        const variance = (Math.sin(i + day) * 0.04) + 1;
        const price = (currentPrice * variance).toFixed(8);
        const timestamp = new Date(baseTimestamp - (day * 86400000 * 7));

        await pool.query(`
          INSERT INTO price_history (coin_id, price, timestamp)
          VALUES (?, ?, ?)
        `, [dbCoin.id, price, timestamp]);
      }
    }
    const [priceHistoryCount] = await pool.query('SELECT COUNT(*) as total FROM price_history');
    console.log(`✅ Price history table updated. Total records: ${priceHistoryCount[0].total}`);

    console.log('\n======================================================');
    console.log('🎉 ALL USERS UPDATED: LAST NAMES REMOVED COMPLETELY!');
    console.log(`1. users: ${usersInDb.length} single-name records (e.g., Aarav, Ananya, Rohan, Priya)`);
    console.log(`2. coins: ${coinsInDb.length} real coins`);
    console.log(`3. watchlists: ${watchlistCount[0].total} records`);
    console.log(`4. research_notes: ${notesCount[0].total} records`);
    console.log(`5. price_history: ${priceHistoryCount[0].total} records`);
    console.log('======================================================');

    process.exit(0);
  } catch (error) {
    console.error('❌ Seeding failed:', error);
    process.exit(1);
  }
}

seedIndianSingleNames();
