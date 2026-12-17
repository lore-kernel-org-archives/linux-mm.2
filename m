Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9B29606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gl8M2xRo
Received: by kanga.kvack.org (Postfix)
	id 9EC9B6B05CE; Thu, 17 Dec 2026 02:15:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99D2B6B05CF; Thu, 17 Dec 2026 02:15:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DA4D6B05D0; Thu, 17 Dec 2026 02:15:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D1FF6B05CE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:15:39 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 04FA0A7834
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:15:38 +0000 (UTC)
X-FDA: 85552614798.13.409E19E
Received: from mta0.migadu.com (out-169.mta0.migadu.com [91.218.175.169])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1D773180008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:15:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Gl8M2xRo;
	spf=pass (imf16.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.169 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491737;
	b=enM069k7wKCTcMT+nTXoP2m8QdRqpaSS0gETHFGhN+ouWYAhDw9lBsA2zukeOPsD/SlOK7
	K3r8e4lEOePWbPb0zy6iL1r5YtT3czIZ++zwi+u9H/PngBZtgTaT1+vlxt5lVEGSahRUTX
	q3oAUJ219qbIdEoH0zuqXj6oFB/axUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=juH2jXvL8z7vBcm5/L4wsGBTvT/6/G00Ruq3t3x64Ww=;
	b=GGJd6srWwcfq3ufTyYilHVgmJKTuzAz8XV+uKlqG/x4SuDVDXljee+BwyYM6ur7udkGmQg
	djjv2Qqh4jTepk2JKvown7ab4G5m/a1WZd0AhnFdoLo4ZXrQ9PGVJOJBhDF9sSKMtSNTrl
	n/44cisd+S2TX1mRIrEQM/UOPqf2DJQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Gl8M2xRo;
	spf=pass (imf16.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.169 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WjF+45FxUxu2jdN131QyUDGV7cCqqj7wfckNP7/kzaI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797491735; v=1; x=1798096535;
 b=Gl8M2xRoyFZWOkUiiP84C+b2+AKdgwKX2DppwbPvYSKh/1oyK76fh5mcN5XKQ0NmygER1qky
 uURBuCAMP9BIoPVlYC+M7bSbDY4fT8r8Ys9qX9kMe9INkkS6rfKb/1UqjoySnLhdkaeS4zNorVm
 dnqzKXGiHOqSXBGOQHDEsGbw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 1577107bf1048ee8;
	Thu, 17 Dec 2026 07:15:34 +0000
X-Mizu-Trace-ID: 1577107bf1048ee8
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH] mm: memcg: remove the redundant rcu_locked flag
Date: Thu, 17 Dec 2026 15:15:15 +0800
Message-ID: <20261217071515.382495-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1D773180008
X-Rspam-User:
X-Stat-Signature: jfbyuct77dunfnao3gpggpu1oeaoy6ag
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797491736-107223
X-HE-Meta: U2FsdGVkX19OO9FNQG8A8rsy7gX1D34VYCcb/YVqtlZR90qY9pFxWU1Og7qy9l80FfAobB7kXOJHZDm7QpBnd8NOnFfEqz9QH2VSKMlIa5FKigNWX/ByCzDIlUdesq9nyReSIfGvzOzNhY706FGJ8/GqS6ozHrIa3YxIV+ozh3aAKAwncTL7wCc5BLx0zu5jHW2NBoCWFlFA1AWcHR+oGRGhjJqIMv6SSFIUoeF7HnmQsoMM/Zk0sSBNvBjvnDyD9aYzSWkVB0G+9XNtBFoOirN4zrJYdFUOcTVB+Umo4XiZ1rhhyqCBnlUDU/0ZRvNQEBdWdc1aGhZZKtFpN4ZBNHHAVSju5HoFRHeJlG7h6a/7OIPK5b1F0ebxOwM7/z6BJWlfyYIxu8QYUVWa1u3a2tn1XnMnZ2j1a0o75HmYDx9kcniGyJ6vCHVK9AgRtV/DmqyjiZAhsc5K/9/EYOjjAAJCK101hcgnYw1/tkk+5lA9f/TgbDPzZh7JE8nYdGzCfQYnJn3+lvimrFN539/3a1/WOFz4mmmcjj+d7qEnwB/5tFXlldqFDQVfnJGLX6oIam+RJHlZfD6JA7MSd1cHf5QfIkr7bb2TR2ZXqywOtHj9R2htcsLc9qY0omsw0d+AGzE/qtFOrQNPdZNcSqWBWzqt8U1zwJZ2TvkUlDhtfoxQTlWhLtLSvlOFl+Y3PbXWpRfinBxUIedJ6O9oPtKMGORnsBm+P8z6k02ej7MO/bM1F2sIJ+0OuX5bnEGVwJsNKu5V4Wf8wB+hDm8GY3c22KAplY1oF7PqN0fT2qgH7Hxsi+t6+7CL2so2yJb1+qeGrskFIokEs7CKEObv9z7Pr/W+XkCCMoicOPDPKrhhu+G+MY/ZwBqwwLIU7YQnJyzrXqoaH91WbhGSXnF5sD7xqL2mI45S08KO19xZADioYuaCYvRaltQlQM7qGaADErE7sosSqcVIciAexDoc2JS
 wn/VLFVB
 TxfTHCQVbae5T1/8CgJiqh2yKcF7gw3jrY14bYVjct4eGH0v5BoFX9r39iBS4IeCOHm/6JfVjdV6q7QgEH2Fv5Q1X9p5G/aYo7WQ4Y+5obPHZmKCtzuqRX36nOyG8Aauyb2VD4L5DAkI5yfmzzTBjAz2iNvNfJ9BlplTQnV2enf3zyrsOiezw3r9CC+00rPf+LjMQXmgmi360vnyEF2fZLFbHmbyGlU1l1wBOgkSmzl5MWoqJoTthkJRw/9b2xcN90wX6/WN9Hxnyj6nILKUeDkeY+fHO1RcbCJEk+ur3xAcPdod1KxxYEX2noQ15QitosyZnWnNnYg55ka984CASAaEpDG/f8Xb2DVqMAUoP9B/+TvhdFf6XhcC0SHBEUjW9ySxs0w1bEvtsvfK5ofU6Z10vhhqwUf+q5c2h7xZyCBuzVFNn3ZtwP0x141R5UjB6tBbnTdXZjiMIp2Zs7CuWwya6BBQ/wyPAYMnUDUo2tvHvQwYcIreBcVyb0yyYm1Q3bKfCopmXuYB53DCgnBZTMfYhXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
the flag from both helpers and their callers.

No functional change.

Reported-by: Yosry Ahmed <yosry@kernel.org>
Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f077e59a339f..688cedaa69e2 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -911,10 +911,9 @@ static long memcg_state_val_in_pages(int idx, long val)
  * memcg is rare, so do the redirection for all cgroup hierarchies.
  */
 static inline struct mem_cgroup *
-get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
+get_non_dying_memcg_start(struct mem_cgroup *memcg)
 {
 	rcu_read_lock();
-	*rcu_locked = true;
 
 	while (memcg_is_dying(memcg))
 		memcg = parent_mem_cgroup(memcg);
@@ -922,7 +921,7 @@ get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 	return memcg;
 }
 
-static inline void get_non_dying_memcg_end(bool rcu_locked)
+static inline void get_non_dying_memcg_end(void)
 {
 	rcu_read_unlock();
 }
@@ -956,14 +955,12 @@ static void __mod_memcg_state(struct mem_cgroup *memcg,
 void mod_memcg_state(struct mem_cgroup *memcg, enum memcg_stat_item idx,
 		       int val)
 {
-	bool rcu_locked = false;
-
 	if (mem_cgroup_disabled())
 		return;
 
-	memcg = get_non_dying_memcg_start(memcg, &rcu_locked);
+	memcg = get_non_dying_memcg_start(memcg);
 	__mod_memcg_state(memcg, idx, val);
-	get_non_dying_memcg_end(rcu_locked);
+	get_non_dying_memcg_end();
 }
 
 #ifdef CONFIG_MEMCG_V1
@@ -1022,11 +1019,9 @@ static void __mod_memcg_lruvec_state(struct mem_cgroup *memcg, int nid,
 static void mod_memcg_node_state(struct mem_cgroup *memcg, int nid,
 				 enum node_stat_item idx, int val)
 {
-	bool rcu_locked = false;
-
-	memcg = get_non_dying_memcg_start(memcg, &rcu_locked);
+	memcg = get_non_dying_memcg_start(memcg);
 	__mod_memcg_lruvec_state(memcg, nid, idx, val);
-	get_non_dying_memcg_end(rcu_locked);
+	get_non_dying_memcg_end();
 }
 
 void mod_memcg_lruvec_state(struct lruvec *lruvec,
-- 
2.43.0


