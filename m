Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3F5F606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrVqEqu8
Received: by kanga.kvack.org (Postfix)
	id 56C066B05B3; Sun, 20 Dec 2026 01:03:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 543756B05B4; Sun, 20 Dec 2026 01:03:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40BCE6B05B5; Sun, 20 Dec 2026 01:03:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1D3096B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:03:10 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 87DAB40FFB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:09 +0000 (UTC)
X-FDA: 85563318498.07.1B4F869
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id DBCAA160019
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BrVqEqu8;
	spf=pass (imf08.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797746588;
	b=RuZtiL2J190IGHV0jcRm6KLqstkKqmk6Ho3WgBqApzBR0XUxhDkCyzwyp++4pPeqUnE50k
	bieFNWbNAcBF61EJS1Ju2p6Nd7IHlBuG19tFEQR4L9f5jbXvBRieqfGLQQGYPwNTQmpzs+
	dv6qY+b4C7416svMffvmayTIcUSfqy4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797746588;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B/JyEWoG0qA68ocGIjt17eey2dzIRuk9b76XC9AaAUU=;
	b=rwZEbsKVDpialsMV5IhZgDm+eAEULcTgrU2u7xYLks0Sx0AkjjQVbQQfcX6n0u2IEe4Kfq
	9RB7LU6LoKH9LHRHEh0+6krIo67uNkA2a2qNjpd0LobC9OnA9OljR4C/jFa9b+ULyI9oxw
	k/zW8BFgp6747tY9b0pAE0/w8uLqrRw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BrVqEqu8;
	spf=pass (imf08.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3AC00414C2;
	Sun, 20 Dec 2026 06:03:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BD01F000D9;
	Sun, 20 Dec 2026 06:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746587;
	bh=B/JyEWoG0qA68ocGIjt17eey2dzIRuk9b76XC9AaAUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BrVqEqu8XY/IoHyeuQjWcQO7eqzyvMtHVrxsXtoE8qHYDoqxmfmjSGzMy6oG+4onm
	 VkT5sD3/bNV/IB32U8mmP2k96k5YRGRTRc0AexbgxT0E5IcHGFs47Po+Jdi5xMmrzG
	 YRsmNqSKwgp4mr2yw/J/9ZYnd0pgdxn0dglP35fJWAmZT4hzLlaO56jt6JgqSrTQ6P
	 IS3c5I5XEXprx9dDPUP6xe99mHKvSkZ/IezlnsbgHNbC95Z0W4UeJ1PDIICCVFU648
	 v/+odpFnK5iZjZdU5PxGWcR1eQzTkEARYMPGI+pps7rAlgcWUpZyesksvdwu0MrFp/
	 x7GltEzLe21rg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: kasong@tencent.com,
	hannes@cmpxchg.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mhocko@kernel.org,
	wangzicheng@honor.com,
	ridong.chen@linux.dev,
	hanchuanhua802@gmail.com,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [RFC PATCH 4/6] mm/mglru: avoid per-folio RCU read-side locking
Date: Sun, 20 Dec 2026 14:02:43 +0800
Message-Id: <20261220060245.11903-5-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DBCAA160019
X-Rspam-User:
X-Stat-Signature: fpptp5sxiuniew55ofpyoxoyfy5op9ab
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797746587-868061
X-HE-Meta: U2FsdGVkX1/Tu9rZAosmuqki5lDqVcqSDb6IH8tqNaACTbFhrb2pl5ObCK5Xf2vs8uGQJ0JqPJetrBk/9RLe+Oq2QgRIoIwkZjaV8opnemb3/prdD8nkUfwr08aaDa+ShUTV8QM6cGfAS7zA3pCXLxrdVvgR1MyahXqjgPDuxXjlp/nPgrhzDTP18uwzDVKNM14IpwLcjxyj/jFC01xHBqzBI/GZl4RPyZtRpJpK6Zjt2fxo4nd1MugVjeqTFI2N1YUY7TFzPI0JSEF+ehsgMozfW4IAlH7Z/PWannImSQmpUtPBJVQSIJdGWqFz/ZFedt1wEQfNlJo5JQYWXjxx4/xSVbn1FnYwijTTpT/Pq6HsmZqA2J413n4QNVBv3YwVihLzPs0QdVeAVLMNPTwb9H89ejy7892TS8BoZXO//OZ/kYSt48egfcCjFqsUgMNQKV4J/Hspb/jvSXQxSumgTG6ztjUo96Mz2J/oMDy/nkSnylIBBnJZth1BA0Yl7uapKnERstnp6Wl75QhRXwfwWoc/synpzNAJDPx08h4lmx7tZFGz+4pRfI/KzZX3HuAEpbky1ztqt+ph+O2lOztnLurbQuZ1kipR46XuEmZ9wab7W343O0cmyfDFznwBMY6gVLDqvH4McYe3Ftvcy/tjFiI6gPUd2pJVNqnF0oFWWoTRg8cZeYFz+jiuvwc48NDVikZvqVpREx09BOAHTBXb4pXOjfB7WeZFcatt6Bz4/SgxS1i5ATIIyeGwGRuKd37j2DL6IOxBj3AhmXVqtOGTD8htlwAnyea/kwOMDaEl6LcdEcaNIbHVjCI/EhoW11azpEyJII3+5DZ16pLBhAsKws7Es8uuvOo1uCTkxJ/IJelaa/Ojd7rcx+tjkgZEiPzAJ+/7Ou9M6TV6v4rLPPaCB5hUT9B+d+5YaObdmhkzf57gvSqMi8LTlexN2zFzQAbafcfQAuffnL5/s2JXw3g
 1NeHJG01
 3BL9AFVNg4PNCQr8YqE/9sFu5jf51VFCLhr8VSh91QJP2528YcqqBOOBRje5IC2S7NdMoqDe36tPp/ri6+2R1QVLZARX1QX/gNJVgEGZGWIxTWbcCn5nor0jBq83FyzXSqKVEAVMgBziyA0Hevg71jSHG8QtG2m8arfaXVvMz7Yh8/tkXAA2BBvU4XiFVrllrDDShRODQJJOxd8k0XTl4QEmmqhkeeFNe5Y9yStZ0FdjSh7V6D1bZ9SA7FkBBUGY2pEK0VDHgSX4Q1/e5ea3tCBprD7VHW1bgHZxBlO/rEA2ZZMeqHPNVLTG/grNrpmBioMIZn9wDaHuTewj+hUnSwBKkVolqCMVF0emnmlOsPgpXU9Px/Dc/MgclPhbHFfXtha5tcutVor1xac3HeSs+3WByUfwYuz9PrjirxfDzh342wwMhY/PqqM3lhGk0AOvarRvLjQUB6YNLNGxRCBfrvvLr+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both walk_pte_range() and lru_gen_look_around() already hold
the RCU read lock through their PTE mappings. Taking it again
in get_pfn_folio() for each folio is therefore redundant.

Move the RCU read-side critical section out of get_pfn_folio()
and protect the entire batch in walk_pmd_range_locked() instead.

This avoids unnecessary RCU read-side nesting in the PTE
scanning paths and amortizes the RCU overhead across a batch
of PMDs.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 35914b15941c..d20d4e4e31f8 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3802,10 +3802,8 @@ static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
 	if (folio_nid(folio) != pgdat->node_id)
 		return NULL;
 
-	rcu_read_lock();
 	if (folio_memcg(folio) != memcg)
 		folio = NULL;
-	rcu_read_unlock();
 
 	return folio;
 }
@@ -3952,6 +3950,7 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 	if (!spin_trylock(ptl))
 		goto done;
 
+	rcu_read_lock();
 	lazy_mmu_mode_enable();
 
 	do {
@@ -3990,6 +3989,7 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 	} while (i <= MIN_LRU_BATCH);
 
 	lazy_mmu_mode_disable();
+	rcu_read_unlock();
 	spin_unlock(ptl);
 done:
 	*first = -1;
-- 
2.39.3 (Apple Git-146)


