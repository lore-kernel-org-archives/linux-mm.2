Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24719606A6A6
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/JLVzzM
Received: by kanga.kvack.org (Postfix)
	id 7F48F6B064C; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CC2E6B064D; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BAA16B064E; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D3826B064C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C3A0781046
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:36 +0000 (UTC)
X-FDA: 85496529552.15.56104EA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id A89FE18000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="V/JLVzzM";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156374;
	b=6qzxYyUEGEV6ya1eWtCV9x/6eI2vByPm4TCLBOWLRJt9Zq1pVIzej1yKmn767Ha26n3+kq
	L3R44cA5AJTUDps0ANjjEILLzcQnj0++YVoD3CMRJ0F5n9KwjMw74Y3MmhOAn2PyRTpG3Z
	yQLohnJrnxAU6twUSBaty87EJkSr8wM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156374;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T7v8Yp4MHNbIUJp0souvsEjuSKCWSOh51yOICoGtbRc=;
	b=eQh9xvPBavxURFTaCvDNE4nQZOxZesnmSzDa/BOf7gtG6lpLKw/0l8J6LeuVFF3GWQOK+V
	fhB5TDR0TUMVbnM9bdqrF+wgZPJB6H5YeqFu4oALp8rNugPUWmlxkeSl9n9L2uNTxdCSy+
	tfsOdOOilrP2P8nxdoAvWpW5zF0udNc=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="V/JLVzzM";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E49361299;
	Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156373;
	b=VB+ZpJwR2AR7l1cymNxnokO3nI7IhJj8ZNqP94cYY0wu7MS/P1luEjB3c+WgCX/YZafG
	 OdVUxTMJ7bD2BrrjMjggWpUCRz8+7G0So65aw9bv/Ip0fsrDAC6LBFrBNOnGQzr5WvHLp
	 1cSpeN/vwfQvWeFv9UpA1IoM0xj6lbViMJ1UrVF6QP2HgZ/gIwiPUJj358p8oEx/gcji9
	 OlXkmKCfV5sj1Pdm+74mcx1OMzEcMH5mEpLftVklDHFGC6XtZlJ+LA8b5kUU9iAc1pHJk
	 BrFJ7Gq+ifkwxQ4d/GtVEMuhFkNIkEc7JnAwy+aivyF5wj1KEQog1wR63/jgpB4pnxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T7v8Yp4MHNbIUJp0souvsEjuSKCWSOh51yOICoGtbRc=;
	b=r+QMeq7kQetiogZ//H2LyQzYtLqC668t7MwC2WmQN7hn4wRH/XFMhrKdBbr3th+uMco4
	 pVN5WQB4qJY2McCk9ILcgBPgSkG0gzeUJyDVVIXgEFKlyoB0x1sdNtVAZvwabeNJo9G9W
	 p/2MHpTwPsWtpzWms/NLWXsUu5vBhe2SCqMjxwgfxRvt77Uh9AHAagM9CQMqP6DFOS2p6
	 UVcwwdZdSUZ411nAEMu0P6TPvdTkw4jj3gTayLYZwuK9mUzBrqPW7gtc6cYKLC6D/B8qA
	 pFoZZM/h6OZ3VpXqkxE4CuGgZaNtuh/JCITaZa3OkZociikrjFXiZ6hMAAO1zQl22BQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5FE81F00899;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156373;
	bh=T7v8Yp4MHNbIUJp0souvsEjuSKCWSOh51yOICoGtbRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V/JLVzzMKGgirab8ISbHptoyLf654x9acrD2MwFDVkOJDFq4CrycLdCAZAHor4ez8
	 VMP8Mv3blj8CQRUcSmMu4OhOlsMdSKfcZGqGLKwfTv/wIwKXbWYdFYjk0L9IlpD+cL
	 GNcTmCd+uA5vvvnRxBB8BSYcVtJP69fNoqkElVwL+tEqhzmy5uQ0RikV6rtlr4Qwnp
	 yWbd6Mr0Npy8fqZASNDOggywKwuzgVcRaLooQhVbGujCNWQwI3EKGGpsgwxQLocOWW
	 +G36IlfACejFvJ1b8LIM6fapVWMMel2RqhKjifr436HZa/wWTUpmbnfM4aFXOQK8du
	 lLlkvkABdpLbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D76CE4F0A3;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:44 +0800
Subject: [PATCH v7 04/19] mm/mglru: make generation page counters atomic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-4-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=5951;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=dE7KrY9glx0aw8rzEMVdEniUBkigh8q3k/+4SpahVFc=;
 b=t2Bfq3cp5eyEp7DeZhhMezUfwJYwHnjfyRo9iffzr82F/Z5rnraaUwau1mVf/L7pSTpKtdi27
 XBHGWnFsFdjADBa2+uDc2dGjCz53NsK2RrlCn4kTiatFQ3nSroxF4IG
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: e9cad76pig5uccwgtepfuwpcqse6oy1q
X-Rspamd-Queue-Id: A89FE18000F
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796156374-147916
X-HE-Meta: U2FsdGVkX18NSClqDeiuR1zo+BPeA4JM1FPJdPsx8Fe3t1Ji/JuEDzsw58sf828cRxqdtGn2bRmm1ST301KivZzwGoK88nh3qvsTcBQGhYVxKrHOMHgDavP/s6Ubq9zUOgvcXoO4kNeyNcOKWsANYGGLis13ziiXewo0sdeYniKeuHJCA2WJYdPiZmEHF1+wwSz6NGNUjdNZKBQ/Os0523ou0jVIhEZ7InflyDX9VfTuj0eNLiCHp1GkyLaCu2frPbPruVwXfz5eHhBwGt+jkq4+J7aDlT1URAm4gzJgSft8bHxsYdV+Uh/ztei57jUyLmjz51GFgg/o1Ls30wLbdTYGvCwj+qRgqm5AtzrfELMUuCbj+aUhAjClErF6AmYA0AFFBsP0kqRS3inS5gdch1FQ2ExleVfh9DmEWgP7JndX3K1ALJlN8Vd2pqmb5j9GyjyBRGPvfWZ7DOZVIFWYK+0hP7jj0k2GJs5L1DDanq/l9BUGcxfdkwMUcumm30o6dFaWDILYdFZ6KXGZrJA/hbVN4bYEQMjY8T4M06c5VTmlAqA/+kGfRq0+4CGfGG/HlAL5SuZF3n7y8nr4GXtQcde5TABVfqtqcLxlrjbNho204Q1VZ2YaY2+OjpXrv3rCz8N+O2J1If8E71YCrhD9vNMVvl51PkC8ZK/ik3IyYWpPIE4kzVsE2jh8LTQUxJsNB+XkWuSvAeinc/zKzXfYnkNk0G+00Te/IPZ2oGSmBErIlzr6V7N15OMGPq91smW1EQxQ5snrVWHmHsGUppnI87FpfuF1hHqF//jTtQ5aWp2O9JUjuP6jQFOzZqfv/jVDidhLHIGHZCLS8LzWHSy2DEZ/KmSGxOofWyAmCqDfMLOrI8BjQ5DPsIfVMB4pIR+mT44bzz/HcGXVmXepMjfTuReAY5bTtIKEpcoy6fQULacdab3/XTuk6tz/sAAamKLl/rsbiZTICvVifGo3mqd
 baUC+U3W
 X2eqXuAs48YoyXA2iDayIM0d/KfY87YBZBHgcGYKoEARM6jL+oLo9h443/j2dVKXIrtgyu85ozG+NtjLdjytA+fy8h4d8siLgd7Iv5T4lIUREhAeMN+MIN28rlA9/Vq3fiF/g8bv+8QGxTw8yrDOYm10oLnc93kvfWXwLhalOp5K5aCJDw/UEONPsZD0PZaxT34HTKYPS++51ems7AqfteGWWKK6MiHOPoVOkFQer8HeMnjPyW6b4zxllkuSJLCYYlkn+7jgQhV9x1IF3Pb2G6WGZg4ihhnK2dijn669tGI4Rpvc13xoc+8vEH4ErYUERu/mMyKGKUKXOcx+uZjTomrV6IN/59eL7TJnuDI+LTOHJWeq8TlkYtBqBCw667Wii8+buiC84oc09vhkjyBRA0/3rUej7T+T0oCfqWgXv6NWfdCjwdAb10mPXMcoOvRYVKgmdrjfZxs2/qW3ehE/0pDm/FuBFdq0PZUBzv08NLWihP+GgsbX6Gx+EogpaeSgEQSi9ex4COsE1R2SiTxlDD3vTdCE9mIy/VnKUTXbpA0vnhBVfBitwmeh+e7ItGdnJiE8tG3uFBoWZFFL85DaJeFbE9FbkSbEGgx8Ie9a6hr1xibw3nZRl9kluePxtcZBKNa1cc9hVw9eSk5SM1vc2+y88sss5635U/55IbhE/E8xIznPoODV0Lb9Jo2kGMlKYd141y7TAUbbfJ1edPWrRMeP/k53DY+tFJj1AaYp4sqJJDrvxbijpUxNCodTZHge1lYq+mctFIC2UrNs+cOJQKniW04f+t/cXbzCxQb4Sbd0XOI591G+f2Pwyej+T27I9BdsLCCxSsp06Uc0k0iiXrA5lwVePdPVn3Y40kG6SHJXwbW14cilnXnC7Zt8m41AQQcxNHy56ZyYUGxE=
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

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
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
index 99cb209797b4..34014a58b044 100644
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



