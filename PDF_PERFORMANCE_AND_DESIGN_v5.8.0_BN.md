# VoterSlip Pro v5.8.0 — PDF Performance ও Slip Designer আপডেট

## পরিবর্তন
- Candidate Profile form-কে প্রার্থীর পরিচিতি, নির্বাচন/স্লিপ তথ্য এবং আপলোড করা ডিজাইন—এই তিনটি ধারাবাহিক অংশে সাজানো হয়েছে।
- Uploaded slip template-এ Candidate Name, Candidate Photo, Election Symbol, Voter Information, Polling Centre, Voter Area, Ward এবং Election Date-এর আলাদা editable layer যোগ করা হয়েছে।
- Candidate name layer সাদা বাংলা টেক্সট রেন্ডার করে, যাতে নমুনার গাঢ় ব্যানারে পাঠযোগ্য থাকে।
- Designer-এ একাধিক layer নির্বাচন, নির্বাচিত layer-গুলো একসাথে drag এবং group scale (+/- ৫%) করা যায়।
- Template layer-এর অবস্থান/আকার ০–১০০% সীমার মধ্যে normalize করা হয়।
- Export চলাকালে per-voter temporary crop image draw শেষ হলে close করা হয়, যাতে দীর্ঘ batch-এ অপ্রয়োজনীয় memory retention না হয়।
- Bengali text artwork cache-এ color-ও cache key-এর অংশ; একই টেক্সট/বক্স/ফন্ট/রং পুনরায় rasterize করতে হয় না।

## যাচাই
- Python unit tests: 48/48 passed.
- Synthetic benchmark: 1,860 voter slips, 6-up, 310 PDF pages; standard layout প্রায় 4.28s.
- Synthetic uploaded-template benchmark: 1,860 voter slips, 6-up, 310 PDF pages; template overlay সহ প্রায় 6.07s.
- Benchmark-এ একই source crop/page পুনরায় ব্যবহার করা হয়েছে; বাস্তব PDF-এ পৃষ্ঠা সংখ্যা, crop geometry, ছবি ও কম্পিউটারের গতি অনুযায়ী সময় পরিবর্তিত হবে।
- Windows Electron installer ও TypeScript build এই পরিবেশে dependency installation timeout হওয়ায় যাচাই করা যায়নি।
