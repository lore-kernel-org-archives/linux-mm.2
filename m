Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B403160A3809
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx6Gr8Yr
Received: by kanga.kvack.org (Postfix)
	id 6370D6B05C0; Thu,  3 Dec 2026 12:03:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60F796B05C2; Thu,  3 Dec 2026 12:03:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FD236B05C5; Thu,  3 Dec 2026 12:03:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B8AB86B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:15 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3BC741607D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:15 +0000 (UTC)
X-FDA: 85503292350.06.79D7008
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id E8D4518001B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tx6Gr8Yr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317393;
	b=zIushAvRICggxi1Wr3xwNpIxUcA4VpE4lILKOoPm7kdsHreUlqG7LnEoa+GF7uL5VWoeq0
	wtdEW7szCxyz4dGnaBMosQUdtfm+eh5czuU63d+vZH2phM8ZfVEXj3CU+icieri/FaRKpb
	L6DJ/QbcnK0p7tjNyZF90HwscTOTaXA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317393;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cz7HOmP1lU2+L/KkVqKxbeQMKvODQ7VspjNoVeomkvc=;
	b=nAJU9D9dm9XGYCLHjXojZx2G/hPX2VSVlxJZ4bv3mYfoo5am+/x21/4lwC/Be0TtkDjSms
	k3j4eQLu+HJOlXTzF91UHCiubW35ga8Q9tkNoMUeuR2Zuim6ojxHIRIAmtSpVVQQZxmgC0
	Qzz3WMEIhwYp3tZDJcboUEGz9UeXP70=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tx6Gr8Yr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 792C862BD9;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317392;
	b=O+xUMMuUdMCktLhzrKhHPfZUyy+UN58iZ5Nwqn6islErH9F7sgoPUpC0xwYE0yQUr0NH
	 DNQ8QQp8g5SNhQruWIcmWNGo4gedB+284RyjHXDx7DCcyv5+9GDz6u79mCalDyIrFohIX
	 Dzy9AmHjuMF19SwTRZmy5tOYu4+1xZ5XOsVOnBYJweZv26L41YKS02B4aIL9FIzdk3eZ8
	 2THNZ+pD+ds6xb3fzqh1mpPEqG0UiJ2/pVjrbW0SHD8KYPGba2ABnJiLGBm3gh2ptFOQy
	 EPSXH+78poLNPgrCNvpXEEtauK2TtW5hVhYbaGkzINTEvqRmCtZrl3wfvABMY0Ec7mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317392;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cz7HOmP1lU2+L/KkVqKxbeQMKvODQ7VspjNoVeomkvc=;
	b=NP1smG9J4wcNUFywKJjw5TqE4eju0q73i8r/TrtHvoByx9tdBhsXnIkxyMduCDjoiM42
	 JbsCRYIjmz4RcN/ZMvlDojFRrDG8AqJ6loohEN4rExm1sGGAw9Z7tZw3XYayjQ6rF7L5Q
	 mO5KlOyn6bPw0LVZdpZGzvDFNEKhH7zqrNo6pMYyP79MREea/p1bYJpNwQoxUAh0IPC+b
	 cOMmTaGqxTusd3dCg+QRtRoGOsst3hEQydS3wM6DbPU4CAxVcRz+Rc6B3vQlcQtMzpK4n
	 sC9jvL7U4v0D9DvWwC8we6kfEphiKCNMFBKWHjGZrSF0S6nNbFPwUHFBC+OEKRouSpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DEB11F00933;
	Thu,  3 Dec 2026 17:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317392;
	bh=cz7HOmP1lU2+L/KkVqKxbeQMKvODQ7VspjNoVeomkvc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Tx6Gr8YrwSwud1FtlbdlBz8RUmidJNeJivFB/DtRmqxGK5NznnHSaiSfjmXRYE3/l
	 1FEs7yFjgr9YX0ezv9lFCZyN3DknnLv2agcBiFD3ZCIIP2VhdOFXPzGLGA+kttU10E
	 HSeOMbSbcBP6Z1/IQKD8PuMMuoNQ0FNjdpuWUNh/xrP1e7O9/PqK7eX7KpFZU3B6xy
	 xVvwbqqWcvArC0vCTmJ/kWjWHM58k4GwZ3YKkS85+wcDEZ0Cw+muWJYP4ossVO6J5P
	 eCYYBHRZ4SuET0MEvkRujaedgkP7HWCdRkp0m+rCXKJt973tOE2g3y3bClEgsO698i
	 sWii5c2prK8sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D52B24FA4B;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:36 +0800
Subject: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=5952;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=FOAGFdQYUBs5uZmZw3cVtEQ7d+x5dYdk5M3r1x/CR3c=;
 b=H3HPHL3rNKLXtZaPhPD4OJLhjL4XJ9WOw5odGvTAV4/ngyO5vOlvfjClzyugVgdBFwYCISG62
 RyiEkXcNIBxDwz3tx4OjKDqLpcyIe3Sn3ktr9nQtRO7vGIE67OuzkYE
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: E8D4518001B
X-Stat-Signature: 7ocp3sxqp7fbwdupzs6tigy8g5n1pp1z
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796317392-247362
X-HE-Meta: U2FsdGVkX1+DNepCjSLYCO01mDpNM7oyO/zXtq2X1b5MmkVh0gCfFkMD6I6tXmBtjqUJdmIYBnApFKbnV5qIE9k4uqepsBbnTPTXY7/Ds3i4OjVvrf3Zgqx7OtkZ/MC89yS6q7HP8k4gnYOnsOM8RFu38NQ0W8nQSC6LAonsdXkzkXl0zRNpzNcWCF4+S7OiCNE0e8jm7FwmRsYMn9Ir60WHEMe2nSFD0/T5q6ZOvjjl2spvHv61W/cMRUoYXevqvkAH0FaJYS75V2O49lSngJkesnHj83nh+ekRfQ7CpIk5Mck8O5+ck5kL90h0QHIbbtQroPXMycikVh4OLfId2okhw5GKHbUfoVSqjHuCTlFRz4F6zrNdK+wj8vOzQPjrIf6eTWlMsaXKJLFvDmbbw4tI1TgXXRuVCFaEpDfKuaabGlA0DLt6a/v93a67skqPTqaF9EkO+z52E1vaOyjVppSCzpA3tW3yztQTvNbuePotxjAgidpFDMM0ANaLPwluLBPjOn0BMRLjK46D+6esa3PunwWUFwcUyk72RdBQLUUCJG9AnjUAJ+JfzOtVEGZS8Wi3KbaCU63vMCwzGjYCvjxH0ZZ7KKXdAzzAPwEJ4We80/RBhKB56JB0PYIYCDXNSLe9meVmcsj4SHhP2QKDYzQEGwxVSn7QFPujSohxLie6Uzf8T+afHqIAgETnfxLgY6KynjIecCKyMZnHOXNSWTyCfTg0r0gJfhwCsvkGS/0SRll3VwCSHEUKKYqR8zyTqTGLJjARn9sVs6mNn2T3GqOj+DrLveKk3NSgCSZB9mwqB0Q9d9NLJTSspTRcFGT3TomGeUZhQZIxqolHELjLoyStAlEtsAA4E3FZOd7vmkoCNJS2BxPB1/1GH0TCAH0Jq7xyUeOLNepiGhXUDYXvcesX9+uzB0dUc4v9HLUlqj0glsxvXbAPcXaqSHbcQ/BER/JsOv2so3lrUyKsj/Z
 dE+Ymnil
 Jaxw2NeYb38SI5UrYbhSFa2rUQkUFodDj5qnA5FG7dMmycFDlf16r9WUNdkboshhj4XD99NjQoc/1bBOsRD5tG09oluXjeytkjGc6yJXd0vLNSJda3hD+CLOKdo2vI9lj9N97aQScC4hVGvg/N7vtzJmPXITQxdF6FtRGp28mTHNkbKUVzx0DMvIT7DSUkiHhiRmkqjDqfmlApUsyXo/At9oTN52QKuPJQ36XPGcNZQwPWxNJQiJdHE3NMK/fIL8/cbLT9fsmlVNOHm09CE6/QqoKDu7jknnfElIN23k/+pu83QVnjE2pVhfSYp5b0YyH+5djP702x9YpLVwgjJkqZIkH8m0mGHxktxrKfIdU3QJie3Mt26xpIgU7T7kttbDyWAkVWNhcHL2krpxLpdsskcqD5AnSnXs1dqYBvQVJRwHH8/1Yn1/oXyePPhniKNToF64smLabnbDZ1AVKlpKlltJAVwH/2ofjaTbx3LYRBsNUU/dOoaoPCIILcyg8plMnN+6D4QNFHRu9bsYDG8sr90gwyvPSH/Nus8tKLce/XAKs5y1IRdQqXL5dst29Xlq0z6yxGBeAmKfJ+t404+yWPUZ/cPST7sSG088SPLYw1x4kPRwVliaXtoGkTQpMIckbwWTDWjefoPSANDGI3A+xzWDWhUhzyzGMWCWfEzxGiW/UzB/cJysPxdAFZdR1yCVHWhaop8ekFQKl/QJD493van8QX021c528wCWbaXFRtZsFXQBcni8lhNdNK+NzTryOvKGwc1NqfV9pV9NnS+yYzlFVeK3umXiUDr8A8TY6un56qHjj6g3Dhng+j2efpJthPpV8fISLGZ1jJr6Ay/ToowiWuN5cc9yJcSYWcz/zIF8g2LRaPnxBrW6+AG8HyPJweHmEiCVNO6+Upsk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

No feature change, convert them to atomic so we can update them without
holding the LRU lock. A temporary underflow is fine: readers clamp a
negative value to zero, and the counters only need to be eventually
consistent.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h |  6 ++----
 include/linux/mmzone.h    |  2 +-
 mm/vmscan.c               | 26 +++++++++++++-------------
 mm/vmscan.h               |  2 +-
 4 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index b68b971d5a25..48d617bb04e2 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -287,11 +287,9 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 	VM_WARN_ON_ONCE(old_gen == -1 && new_gen == -1);
 
 	if (old_gen >= 0)
-		WRITE_ONCE(lrugen->nr_pages[old_gen][type][zone],
-			   lrugen->nr_pages[old_gen][type][zone] - delta);
+		atomic_long_sub(delta, &lrugen->nr_pages[old_gen][type][zone]);
 	if (new_gen >= 0)
-		WRITE_ONCE(lrugen->nr_pages[new_gen][type][zone],
-			   lrugen->nr_pages[new_gen][type][zone] + delta);
+		atomic_long_add(delta, &lrugen->nr_pages[new_gen][type][zone]);
 
 	/* addition */
 	if (old_gen < 0) {
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 6a2ad0cff795..4e85bb520f76 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -554,7 +554,7 @@ struct lru_gen_folio {
 	/* the multi-gen LRU lists, lazily sorted on eviction */
 	struct list_head folios[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
 	/* the multi-gen LRU sizes, eventually consistent */
-	long nr_pages[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
+	atomic_long_t nr_pages[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
 	/* the exponential moving average of refaulted */
 	unsigned long avg_refaulted[ANON_AND_FILE][MAX_NR_TIERS];
 	/* the exponential moving average of evicted+protected */
diff --git a/mm/vmscan.c b/mm/vmscan.c
index be89bc2528a9..bd70cbdf461b 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3413,8 +3413,7 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 			continue;
 
 		walk->nr_pages[gen][type][zone] = 0;
-		WRITE_ONCE(lrugen->nr_pages[gen][type][zone],
-			   lrugen->nr_pages[gen][type][zone] + delta);
+		atomic_long_add(delta, &lrugen->nr_pages[gen][type][zone]);
 
 		if (lru_gen_is_active(lruvec, gen))
 			lru += LRU_ACTIVE;
@@ -4034,11 +4033,8 @@ static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
 				break;
 		}
 		flush_lru_batch(head, &batch_end, target_list);
-
-		WRITE_ONCE(lrugen->nr_pages[old_gen][type][zone],
-			   lrugen->nr_pages[old_gen][type][zone] - delta);
-		WRITE_ONCE(lrugen->nr_pages[target_gen][type][zone],
-			   lrugen->nr_pages[target_gen][type][zone] + delta);
+		atomic_long_sub(delta, &lrugen->nr_pages[old_gen][type][zone]);
+		atomic_long_add(delta, &lrugen->nr_pages[target_gen][type][zone]);
 		if (!remaining)
 			return false;
 	}
@@ -4156,8 +4152,8 @@ static bool inc_max_seq(struct lruvec *lruvec, unsigned long seq, int swappiness
 	for (type = 0; type < ANON_AND_FILE; type++) {
 		for (zone = 0; zone < MAX_NR_ZONES; zone++) {
 			enum lru_list lru = type * LRU_INACTIVE_FILE;
-			long delta = lrugen->nr_pages[prev][type][zone] -
-				     lrugen->nr_pages[next][type][zone];
+			long delta = atomic_long_read(&lrugen->nr_pages[prev][type][zone]) -
+				     atomic_long_read(&lrugen->nr_pages[next][type][zone]);
 
 			if (!delta)
 				continue;
@@ -4693,8 +4689,13 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 	child_lrugen = &child_lruvec->lrugen;
 	parent_lrugen = &parent_lruvec->lrugen;
 
+	/*
+	 * The child is offline and the lockless updaters, which hold
+	 * rcu_read_lock() over the update, avoid racing with reparenting,
+	 * so the read/set/add operations below are safe.
+	 */
 	for (gen = 0; gen < MAX_NR_GENS; gen++) {
-		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
+		long nr_pages = atomic_long_read(&child_lrugen->nr_pages[gen][type][zone]);
 		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
 		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
 
@@ -4702,9 +4703,8 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
 
-		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
-		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
-			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+		atomic_long_set(&child_lrugen->nr_pages[gen][type][zone], 0);
+		atomic_long_add(nr_pages, &parent_lrugen->nr_pages[gen][type][zone]);
 
 		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
 			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
diff --git a/mm/vmscan.h b/mm/vmscan.h
index c2cea36289f3..6551f0a6691a 100644
--- a/mm/vmscan.h
+++ b/mm/vmscan.h
@@ -126,7 +126,7 @@ static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
 	unsigned long size = 0;
 
 	for (int zone = 0; zone < max_zone; zone++)
-		size += max(READ_ONCE(lrugen->nr_pages[gen][type][zone]), 0L);
+		size += max(atomic_long_read(&lrugen->nr_pages[gen][type][zone]), 0L);
 
 	return size;
 }

-- 
2.56.1



