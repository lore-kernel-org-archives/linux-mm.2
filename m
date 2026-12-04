Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBD0F606A683
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AoA0OJfS
Received: by kanga.kvack.org (Postfix)
	id 0450F6B05B6; Fri,  4 Dec 2026 02:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F37376B05B7; Fri,  4 Dec 2026 02:18:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFF4A6B05B8; Fri,  4 Dec 2026 02:18:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C36876B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:38 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4F8C3802AB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:18:38 +0000 (UTC)
X-FDA: 85505447916.25.C556469
Received: from mta0.migadu.com (out-119.mta0.migadu.com [91.218.175.119])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3B7131C0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:18:36 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AoA0OJfS;
	spf=pass (imf18.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.119 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796368716;
	b=yZ6sU19+ExNMAUOiN6uf8pu78c8JTUkABrbiXnh2gQw+9oRRYYEJ3HlK2Ve4j2z57jHZk1
	CGArgmm3xVFDIIB5qa5cpfmCT2kD72KdRk/G/sfZmxMw4rxkxQHJ3Ic4/8BHIZZKxbmDXo
	RBDOieta/dE83Eqra9KkdShjigbGfWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796368716;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dqbJ0CR1vs11rb9GYYLr0AryAalAflrmNVEOlL+CAqA=;
	b=VC2zSFhCT+gv4Hm4vs7dOW5nscp3hGmrqQ8Vm61JbUdGeDQ93CzGJNIgslqJ3sjO5A4Iac
	jb34s+EtzB0YmBDIEJ42/3hTjZLjsRX93rJpyWVppdbmxOKZdniBXL3Yc4l18DHDdK5+fV
	17Mb/uYTLVA4MDIYVZxMyIvb5El0Vro=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AoA0OJfS;
	spf=pass (imf18.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.119 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mzdhJ9qum5/bwSN/dmDvc16AmyMWBohL93qA28+pXuE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368714; v=1; x=1796973514;
 b=AoA0OJfSelqUgfWYAOFDNgDXcDB7f1R75gp390NfdgOruYRwgz112pZi/h8XqvwNdKsC2Fb5
 R/7Q/4fuYPUFmfOjLoTScsbP1TWzluwI8OlW/G19eU+X/veDfliiZ/E5jWpPcD6g5mp6Y89SwzF
 8TcEl3RxHOWdfC3Gj3hPRanM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cdb65f14498677c1;
	Fri, 04 Dec 2026 07:18:34 +0000
X-Mizu-Trace-ID: cdb65f14498677c1
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>,
	zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] mm: memcg: fix zero throttle delay on 32-bit kernels
Date: Fri,  4 Dec 2026 15:18:19 +0800
Message-ID: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796367145.git.zhuhui@kylinos.cn>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h7rrrt7simshh3q8krip3sywq3g3h6p7
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3B7131C0009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796368716-647674
X-HE-Meta: U2FsdGVkX1+nB1edkqbS2/58b4iHDlj6HRdgU5w6p0iEkhd9tnMeG3gkaR11wlg6LTBPX5/VrZ1hFNjlqk9p8FE6mqYWjhNwT+UoZK+SbS3fTezUQGzAqvhx7mhD879l40fLhQO1QcLuwgM1UeMGyoCHdH8df3kOhEUmLUjNQan+qUE5e76uIqbKCqw5IQHPrmyA1PEo1ZF6SwwYvx5D1DkOkrnTUXprP4lMssMuNktmzS5GumQJKKzkpcmyWiF7m2RiHpQaijqyC5YyL9VSNMY15EfMKgat4IH+Gn34RtUiHEdBPSrNbHNPAv8AC/NKGkzRR46fa+pTr/tjOimVIWlZ0mEj9h2K4lnzSOyP25twbN2vvE3ERp1+cunh7cnzrk9qR3uIsD9KkvjGxt9kyq4iW76XEdCFWE8lMFDC44xBwopo+a9AGKXvzU7mcAjn/D92Qnmxzpbdwe1oLi85yLW5rQhzd1Bh2Okk6DT7k27z62OeqljgYj5YlBNIQ42W7flqtOaszHUhP0C+8tu5ss3exKsOS59B3TSdYkAT/BLMa3uNqFwvptVvrfG7eZs2ZrU2o+SIn+SWJx/LoHu8m9gsUpDs6xWOVX7qI0FTvnxFBhnPmi8dBS4VJo1CZ9oy8F7DsQ3sGMqRkyx7NMd5M92czp+cqEF5DdGLVz+1bBkCSglO+DljzlAe0QpD3Q08fG9U0LP81UPZIrSNvpBkjNSErxv6owxhkLkDRkD4JAOcg1L8v7hO1fKg+U1jCyqT84Hv75rZS+CAkOMd/ZPzSnmOGXwMscvYg6T+c+NLgEy63sNEptfgNUL84RqKG0v/VwRxWgBsnx+RTlA3kWYTEDYpO5yjG+HumTGtH0SX/tEkxrcCwveqipMiNyrE5Gs8JXgzAUNjRhTUH2EHqMwITwMynwoglOaZOY+FITYsP/cJZxMLzQpamNawmmKx1HrKeKBS3gBr8/oRejC81S2
 FEZUEyBx
 A8z4JeQxkT3VuxqdB2jIBP3e8HpmumaCG+deYiOeMlikyaiQzkhnVnqb8DBehYsJx/RYPCSzRIl6VCzULXhN1oYyUF03+LmZXQih+aNocUvqud27lXiowtlYKT90Y5gplSv67KXqfFCne7JqOxEi6oZWBwKB/X7GmXfkTNpNigJEq3yh3yThUwj8vga54jv7XFjaa98KmrCFTKikM7jb2hZOXCV9EflA8hgVrgsrmiAVkrslvx/83p+dF98TzBlXoDrsWx9BzuJjV4vkUL2A/iHsSE9YYGreEYvGTi0ZZQB9rtFNOjZcnDpYLOCAsqo48qzmrM8F//A3gpPGeICLkz22G6SEam5s4TxMBJgJp7BEx+9PaBI1uBg1PppmDU+4nofOyYff6Pi8FODBi7cW3cOKUx7yB3iNn+r7wJejIwA3ZN6A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

calculate_high_delay() stores max_overage * max_overage * HZ, computed as
u64, into an unsigned long before shifting it right by 34 bits in total.
On 32-bit kernels the store truncates the value to its low 32 bits, so the
shift always yields zero: memory.high and memory.swap.high throttling is
completely inert there. And since the caller reads "penalty_jiffies <=
HZ / 100" as "nothing to do", the MAX_RECLAIM_RETRIES reclaim loop is
skipped as well.

Keep the intermediate in u64 so the shifts see the full width. Also make
the function return u64, and the caller's penalty_jiffies u64, so the
value is narrowed only after the caller has clamped it to
MEMCG_MAX_HIGH_DELAY_JIFFIES. Nothing changes on 64-bit kernels, where
unsigned long is already 64 bits wide.

Fixes: e26733e0d0ec ("mm, memcg: throttle allocators based on ancestral memory.high")
Cc: stable@vger.kernel.org
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 84f4a8fd4d16..2625107a1096 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2573,10 +2573,10 @@ static u64 swap_find_max_overage(struct mem_cgroup *memcg)
  * Get the number of jiffies that we should penalise a mischievous cgroup which
  * is exceeding its memory.high by checking both it and its ancestors.
  */
-static unsigned long calculate_high_delay(unsigned int nr_pages,
-					  u64 max_overage)
+static u64 calculate_high_delay(unsigned int nr_pages,
+				u64 max_overage)
 {
-	unsigned long penalty_jiffies;
+	u64 penalty_jiffies;
 
 	if (!max_overage)
 		return 0;
@@ -2611,7 +2611,7 @@ static unsigned long calculate_high_delay(unsigned int nr_pages,
  */
 void __mem_cgroup_handle_over_high(gfp_t gfp_mask)
 {
-	unsigned long penalty_jiffies;
+	u64 penalty_jiffies;
 	unsigned long pflags;
 	unsigned long nr_reclaimed;
 	unsigned int nr_pages = current->memcg_nr_pages_over_high;
-- 
2.53.0


