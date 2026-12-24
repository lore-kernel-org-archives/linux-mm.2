Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D3EA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 03:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=hj0eYg/p
Received: by kanga.kvack.org (Postfix)
	id 4F9956B05B4; Wed, 23 Dec 2026 22:49:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4ABA76B05B5; Wed, 23 Dec 2026 22:49:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C1786B05B6; Wed, 23 Dec 2026 22:49:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1CE836B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:49:37 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8B799140A98
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:49:36 +0000 (UTC)
X-FDA: 85577497152.12.7A46BD8
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4BDE810000A
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:49:32 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="hj0eYg/p";
	spf=pass (imf05.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798084174;
	b=PTNDEIw07EDYDRavbATzaRj1Zr2JRIqv08E3asPKGIZnx3pvJzesnNPYHxLLPZlJMGacks
	j2rfQlFHua1EN50HCOpkcBqZ53oIQ0KXVPQ5Ybk7Ti9brGXY7Xi0Bk2bODBn4VklL+b9rB
	SpzUwxwJuSrS8uZkE92YYQ90UcAICMs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798084174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=bkEWyLc1frZhMYaPpJ9XpuzQ22EW3erW7Y9JAKslEWM=;
	b=AHupP+WTG75TIfhektjOQ6XhW2Hz/xoDLbe+E8YwDTLmqi6B1IfZd9/kYceBkfHotY+NNl
	PsANjyJoNwdtcXMFbri6Ft+4ut5VZmLaox0baDM4b5LfM+r62o/xdXjJnvrNnIsIasgNSZ
	Fisg9VzZn1C6O/ECUO63j61D6T5LIpA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="hj0eYg/p";
	spf=pass (imf05.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=bkEWyLc1frZhMYaPpJ9XpuzQ22EW3erW7Y9JAKslEWM=;
	b=hj0eYg/pR5R61Q8qz+4sUX6AzGI4UlWUj6ahLlC8520lrFagpPUh3poeAve/Zb4e3yKf9076e
	d/NVYXSULdODRni7vVa6/dGBOySRmos9Hb4xhxp9BR5S8lcPYRZICbdblwdI/zmd6x2ihyA5LJG
	v2CQG9FhiAQBPMM9N9tcjKw=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvvvg30Pbz1K97w;
	Thu, 24 Dec 2026 11:47:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 813CA40586;
	Thu, 24 Dec 2026 11:49:20 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 11:49:19 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <hannes@cmpxchg.org>, <mhocko@kernel.org>, <roman.gushchin@linux.dev>,
	<shakeel.butt@linux.dev>, <muchun.song@linux.dev>, <harry@kernel.org>,
	<akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <axelrasmussen@google.com>, <baoquan.he@linux.dev>,
	<baolin.wang@linux.alibaba.com>, <cgroups@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2] mm: let mem_cgroup_get_nr_swap_pages() accept a NULL memcg
Date: Thu, 24 Dec 2026 11:49:38 +0800
Message-ID: <20261224034938.2193023-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4BDE810000A
X-Stat-Signature: qa3gwpsbfriny4jn6daa76h8hoaxgd91
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798084172-796313
X-HE-Meta: U2FsdGVkX1/PzvdUKb0XCnOwuyNf6hxpCIUqJ/iG0Izcvj7J93KT0xDbdkQ03J4ld6szofZulkWPe0mEgBnB0B8REFbqbRqkP0obFGKGjD77NLHiG+u8Cz6W04tXiMzjToLKjI1HOnwbcOPTIiHo/rzSl6MexNhQ+O3otudAoGVDttH6rE1K6q9nI+lkYq+zFy7ydFnghAXkfztghSF3pO4muwnTsF/I2tgZ/5dgoUu5xFmrhBu+BFADAjj3LnF+pw6V7INVA4se3ib4Rmmhi825BKxGsO93hnKQBKSS+O3GrANQ5eJhI/H9nNU04ZpJdyoib1aZ/jAqaePVqrYZ+GPmE5u0SDDkiMlsBxosN3lcXA7mGyTT3TjMamuJI9/1mSA2bY+BFHeBRI43fqUj+F89/J0yFyie8lmbbqiC4XIe09QL2lhwwEdjHDTtcbKoYhrylZ9PK5jVAS+95iHpwnZG/oi3WZHBJl4zoAI+v/OxelID3rowfMLEkJAxY+AZO6BVn7dA36pp9byrzioim+b06cE14oqmnWvxO0SDUT5SWVAsJBTr1o6s0czecdDFZduU/RZoTHjCTih79dJwi2DAXHJ3KteN2cekIlE2micHZ5+ZFvt5k7Tw8m5P5VPBO2VDca6/sfcs6LCCxPDPTMsBKoPbjuSxSVl1t/FVVsUuzKXyT1ZPYz530pzkh1Vt/jKkhBTX8mMouJHTeiEh4QCD1L4A4W6XfdbvUjHrgTU6bDGdmHE5fL8jB3dGYtIyQZt+SPruCvsL+vzx48PUCHh9EVLQ3sbuidri3ZF3+YD9JOqnjGLzhRK1cq4ZJvNJVX7GRRyksvWUfZZd6LOyK3rsOmSTO1XbI/+aZIvtkBeuAyYRT/uK052IY1Eryf6tFzZaNVm4/QQd7YwOWeRn5hnZHwqBY/9i1Rly0d890un77/fo2nSjQDezBIuu/JudXCFxHQJoOSI6QtCmOG2
 LEQMSR8a
 o05LffwKSMZODKENOYGUhdqaovYAHyvE9Nm6OefFngfpY1882Vo2lA08XLzCrz9mIUWPh6Xc61RCzxxgoQxlxoeWK3o4z5MHQyro0u6ofNdoWBtmhHgRMMbi/CZwv6PCWwrItHBsQ5Jaa83LjJQxCEHkXeu6pJSNW3M/rO2PAZ00w08udyNZzf+c5Z9Wzf0XTRTxyO8tAjUPXGy0TxboIIZX/K9kRAVns1pqX2DrYPXEPTkBU1bOLXqOz8EiSFAvXc5p72njCSMMpwlvzRje5MWAPSe7qeDhLaeYn30cTGne6+wr1wf5+OIl/VignxIQAMJh6Ame/HSVfpgotzIM4cuhQmCytfW8CkuwW34PsuqUgkFy7lfCAHjr4WzS+13UJFJjJX+KwXsYvwgAKEC153raGA8LfM70rpfVozYaS6EWpI9KBPunEWwITJXDxkxMv4Vxh9WT1fdPnRyJ5BRRUwGy779/fVArYvrD10mCSE1QkA64bJ7h7hnLNs1/W/50kzOq0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

can_reclaim_anon_pages() duplicates the swap-space check for memcg and
global reclaim, branching on whether the memcg pointer is NULL only to
pick between mem_cgroup_get_nr_swap_pages() and get_nr_swap_pages().

Make mem_cgroup_get_nr_swap_pages() return the global swap space when
passed a NULL memcg, and drop the branch. Callers like get_swappiness()
and workingset_refault() already pass a memcg that may be NULL when
memcg accounting is disabled, so this also makes that contract explicit.

Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v2:
 - Drop unnecessary layer of abstraction, and instead make
   mem_cgroup_get_nr_swap_pages() return the global swap space for
   a NULL memcg (Barry Song)
---
 mm/memcontrol.c |  3 +++
 mm/vmscan.c     | 26 ++++++++------------------
 2 files changed, 11 insertions(+), 18 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..199ff69a53ca 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6132,6 +6132,9 @@ long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg)
 {
 	long nr_swap_pages = get_nr_swap_pages();
 
+	if (!memcg)
+		return nr_swap_pages;
+
 	if (!mem_cgroup_disabled() && !do_memsw_account())
 		nr_swap_pages = min(nr_swap_pages, page_counter_margin(&memcg->swap));
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..c3b2e2736086 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -298,24 +298,14 @@ static inline bool can_reclaim_anon_pages(struct mem_cgroup *memcg,
 					  int nid,
 					  struct scan_control *sc)
 {
-	if (memcg == NULL) {
-		/*
-		 * For non-memcg reclaim, is there space in any swap device?
-		 * And under GFP_NOIO, is there enough swapcached anon to make
-		 * scanning anon worthwhile?
-		 */
-		if (get_nr_swap_pages() > 0 &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	} else {
-		/*
-		 * Is the memcg below its swap limit, and under GFP_NOIO does
-		 * it have enough swapcached anon to make scanning worthwhile?
-		 */
-		if (mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	}
+	/*
+	 * Is there space in any swap device (or, for memcg reclaim, below the
+	 * memcg's swap limit), and under GFP_NOIO does it have enough
+	 * swapcached anon to make scanning worthwhile?
+	 */
+	if (mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
+	    !reclaimable_anon_is_low(memcg, nid, sc))
+		return true;
 
 	/*
 	 * The page can not be swapped.
-- 
2.34.1


