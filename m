Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0595B60A263E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOOIMSgG
Received: by kanga.kvack.org (Postfix)
	id F21D76B0670; Tue,  1 Dec 2026 15:19:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF7FE6B0691; Tue,  1 Dec 2026 15:19:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE6FA6B0692; Tue,  1 Dec 2026 15:19:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B66B86B0670
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:46 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 48C9080F48
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:46 +0000 (UTC)
X-FDA: 85496529972.19.AA0F887
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3986A120011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XOOIMSgG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156384;
	b=MC1CZCSZWx+BKP+w3Zkd/rZgjhDNnIVzIG9mDnguVmCHIgRbr6ljRHg1DJMitlwd7Ft3ew
	gWxmPkpiT6eYkGAKVU2HAsIHzXDsx+eeu8DwnL5gkXhV1GlxQj63LvkousQuarYOxkSJu/
	USe4pgkGZrFa0MpM174XxCETcKT1SVg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156384;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3qTcxbFirWxF9Z6sp8s949iu8mLyAPVjtRchFNxclMI=;
	b=FcuCwR4FbPUBi/1kkAGxNWPN2TJDiRL9BwjGnd5EyV9bEos6k2t/g5E5urF5gM3NJlkCah
	yA9j21qxwDrm98Xh863STuyVB8R4cccMW2q3aG4i1T2dIvtVHgDS8RcYe63cK7RfZCmIU3
	3LQ4szQgIiIy36vVaV+nRc6m0pMJV1Y=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XOOIMSgG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BCEE3611AD;
	Tue,  1 Dec 2026 20:19:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156383;
	b=DhIjn4y2cFWegzFd3e5HnGPifg9DEHRWCu5RLghf6A64316RGAv50cgSr+QbDg3jf8yz
	 md29kdFDhfOhK8fY4W8jxMcmGoF0h6MCnVBySniF01DzMNsMWAFBflyVHGZqeRwYZlgej
	 Ssf2NMBXVJNIENgpNp71DUamLQ4x/VUpjQrcYbSqC+E+CEpvE/+J0PhikXB0Cb6utdR3M
	 49pG0sajXXCosIGEFaOZ8hW+XUGxXuWozlq0BUnCW1odbLVxE4gmdr+dzNaZZnyCk8mOO
	 tK3yLPFjOhnb7e37MB77LU8u44x121rS26JfHXPd9kYC9xh4Ray5I9C6Y5ImFaDyEdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156383;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3qTcxbFirWxF9Z6sp8s949iu8mLyAPVjtRchFNxclMI=;
	b=RaG4qUf6FGKzhFAusS9wUKfZgYOJEwiEcCOE8k6lX6v2co6FnFVOFc0W41FpCQucvh1K
	 EN2ff8Krhbc+z2pOvNgSa5kLa2ragRoLXfHyVmBHkWToEmMBrGTddm/kTw6U8QVuQvzoL
	 LyeiaY1VV3vuJwOF64aJrldZyJ0qEiwyDP8iDUlbWeYVSrqs+b0T6pE/zORNQnKezWYr+
	 lKC3ULqEHaHKWBy3q/pb+YM0sQHUb6I7q8OAiribWeJPtsH7RqVoyRVeQMPNAcAWBbxcB
	 sk7LP/w8xjjdtDrM6xQa9tfICFYyPNhD4Llth9HMpMoLOelhpxx/HIeMZTNoS6TpPdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 472DE1F00925;
	Tue,  1 Dec 2026 20:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156383;
	bh=3qTcxbFirWxF9Z6sp8s949iu8mLyAPVjtRchFNxclMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XOOIMSgGsuiPy4tIHyZX6EG2iAc7q7ntdJt3Hy/ItEQdLTZBIrDDiY35w/pzaYmjc
	 Wqa09k6ClzAMLfOYj0/MXtztQilsHfKu2jytOAFRbEGOyl/SC4ELjDk9Fp6w3QxMSw
	 egXMoKwBEu/f0qvGkj7MzkV78POyWJJH2EPOSupAjv73LjJXmBSp2XWeK5YwZ92Hc6
	 z0zJS/LuthBXICqQmrPC3izbZs/WLou+2kqnUFuTxnF58JxgDohc2pcNuILQ3no2JY
	 VY6UulQGSkg3LLG45KmGPNx7W8t1OsHD7W311m2UOmcDUAA9py1JLhlZxDTa+xM2Sn
	 9yTe3G+BEXPPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31EA04F0AB;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:46 +0800
Subject: [PATCH v7 06/19] mm/mglru: skip the flags cmpxchg when nothing
 changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-mglru-fg-v7-6-5965a96d86d0@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=4140;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=V6DorPkD4F5tkYfjdiNN4Mt8zyh5JoUi9t3HbOCrHEQ=;
 b=1qCKma9Sjq4koXZtbBCIGq9mdhoBOcSsjDPwjudwtUuAaLNONKa2R+DYruB0RBJ/vtLDA0bPo
 VSx8GimnJCaCA3QJ0f0v/Uw8Fx66iJmp3QVbxNOmljuHKZ5tK7yRAK2
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
X-Stat-Signature: xo4cqyboywro5uy95gehdhcu31ieampj
X-Rspam-User:
X-Rspamd-Queue-Id: 3986A120011
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796156384-743916
X-HE-Meta: U2FsdGVkX1+Lg6nVro2YrTgWwLVACG3dGiATuFokNvBwxOP3dHPwh58p2oMZcrXyCzz24MMBrQdmW/i571nHS2MER4IVCpozw7KsIy9WORDNkQGFa943TxzYH7L7wjTxlhdamIAK5OvIuB+D6ws9hthvr7vv53/fXqMc036UFV8cUiTbS/tFEiYpd/TeUGJCvzuHGZxHA7FcUY6zt6Jxz7Bq3DwStkbl440TXIJFA5P6rQEny9UccOVqIwhuNArb+jmKV9TC+ua0yHgZ4aQuTAcb3DhtjEk0morU3b9s5OTjd7achAEeuS/yjmVrLRTaXYdezJ5MAYQsGmCFyOwSoWbAmw++UJR/0jJxsZBnX3yORkrLz3nUUxnhroLUQj0PsahDgAYnltAJg70wYbi7PxCIjyByWqHKl9Kl7CD6Qch4fGEv6XoonXTTDVht2ukKDaDLrSpMhUxICjLm1H91BxvLiHgIHVJc6crbCTYhAvTrW0BaNpRoog4n3YQmFQIFONURwcK9HOSsnRUTu8N818aG2AfHrlNnR6v/g/1JJytJFyrOXaKE35TCZ3yRFx0sxht9yMC01EaT28beMUUboselPPhj42K20uEgaMon/m1eBvBp1UtcpMsTieDXZzQvpzDA3A+bEmXBWu/OGF5krrbaUeYKnqiic4tiHgCRRyej1guqTtCj29QqB8P09MGvvUW23WidMigI4T2vckJ3FIOBFxz/5TCX+sS8gRKkpgT5FHymFNapTMrABluXgV66XPeJP0Z/Ol6xvsO9fQwId8nw97JHVyVACllX1iCVMrj47AJ6GfJrl15dqQTKfxkrzkI9KJbY+w2NxTojPpBnvGZxCacC5E385O0o4Oj5RBm8NNpj9Ei0rGULPVJ5/IaPF2KJ0yPqFPWe9HBt0bk2MA2eYZR0SWQwjyYi8WVdm9T2SFjpojFqtlXREkdG7H0ZovJy9OxgE6vlzFt/PwT
 ViXQ0QrU
 xyw+fzVdxnfLYt79yE3YUqsS9leHqksJe1/LqDR0eTyMLRsjVrqxVmkFnzkWSE7a9vL1bjLWgw3sw8UbjdZQTrDULnRKFPzOPekOW51lgvTCRP93PKZdOF6oSUfHsFEb1x6Oe0r63lX9pDgvjo6JUXUXqx6PXWrSXnCuTsxJ+GMWO4FSVktJ0cogNpKl/gUapXeiX20RnhzSrrvnRljvx+JovdM0S0qDXYdoR1WYKGBkRD0yGW4o8w+XbLgqcNB7UP2PaFNWtHt/sOvJRcHtmdI2CtN2WrNVNdW+ag6op8x2fy4/jA3p0zALKL8mWrSid3oAWej0+zcJAyt4ne+HYrxSDCirVtgfN2G0QiBFQwI9J+buaNv7coP/xHiZeYATJEdk64LUH8LwfAeRP1ha5dqTZCuacnQHaY50zry2dus6kcJGE3/DhdGYT4sLuejAft4732Ge1iw55TUDxlcBKBAODNJxU6WpCAxGpEXg82v1FVVHPZvl9NhvoeEuGbW1kLZ/BKE5WIFUIwD8+3lTgE+9cs2TTZc20dmLotN15uYDz383+d8BFgzdov4sJN2mY3ZalQ+66234XLKrBsgsDNjhbuhTcMihDmU8vcy/8/EL8HgK8QucSOEjlaQ6IzAoQivWraSmvMmV4sf3xUI1dQqfc4FWnQwSF0PLFdFlmsPHYZuBDavKOeSCjmpmnB9rgfdo4dyu0wSkWnnb4FLZyrr5uxNNaNkZe8cOUNW7u60UMoXJHHni6PHQFzpvJuMf6WaMBtFoANvRHT5CGvhf4izfWPJpLInndXObeEkTdmK6c8oCaQyWgYCTqm22KiH9Y/6b/8BYgcnHOZjnOKCWNfFdIPw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ridong Chen <chenridong@xiaomi.com>

folio_update_gen() and folio_set_lru_refs() always end with a
try_cmpxchg() on folio->flags, even when the new value equals the old
one. The locked instruction still takes the struct page cacheline in
exclusive state.

That is common in practice: a folio mapped by many processes is visited
once per mm during a page table walk, and after the first visit it is
already in the youngest generation with refs cleared and PG_workingset
set. isolate_folio() and the eviction paths also call
folio_set_lru_refs(folio, 0) on folios whose refs are already zero.

Break out of the loop when the flags would not change. The update is
complete at the point of that read: the flags already hold the target
value, and a concurrent change to them is ordered after it. When the
cmpxchg would have succeeded, the value written is the same, so no new
state becomes reachable.

What the patch drops is the retry. A retry re-reads the flags and
recomputes new_flags from the newer value, so it overwrites a concurrent
update with what this CPU wanted. For folio_update_gen(), a walker that
read an older max_seq can lose the cmpxchg against a promotion done by
another CPU, and then write its older generation back on the retry.
folio_set_lru_refs() can likewise clear a refs increment that raced with
it. Breaking out keeps the newer state.

No caller relies on the full barrier that the locked instruction
implied on the skipped path: the eviction and isolation callers run
under the LRU lock, and the others (page table walks,
folio_mark_accessed(), lru_gen_clear_refs()) only care about the
resulting flags value, which is already in place. Note that
lru_gen_inc_refs() already returns without any atomic when refs is at
LRU_REFS_MAX and the folio is in the workingset.

Tested on an i7-13700HX with turbo disabled and the performance
governor. N processes map the same 2GiB tmpfs file (huge=never) and
read every page, then one aging pass is triggered on their memcg
through /sys/kernel/debug/lru_gen ("+ <memcg_id> 0 <max_seq> 200 1").
Time per aging pass in ms, median of 5 runs of 10 passes each, averaged
over 2 boots of each kernel:

  processes    base   patched
          1    32.9      31.7   -3.5%
          8   195.1     160.2  -17.9%
         32   755.8     592.2  -21.7%
         64  1597.2    1260.6  -21.1%

With one process, every visit changes the generation, so there is
nothing to skip. Before the patch, perf annotate attributes 53-58% of
the walk_update_folio() samples to the lock cmpxchg in the inlined
folio_update_gen() in this test.

Reviewed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: adapted and rebased for the series]
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Vernon Yang <vernon2gm@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 2 ++
 mm/vmscan.c               | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 48d617bb04e2..a86f680f1257 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -255,6 +255,8 @@ static inline void folio_set_lru_refs(struct folio *folio, unsigned int refs)
 	do {
 		new_flags = old_flags;
 		lru_set_refs_flags(&new_flags, refs);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 34014a58b044..e6dd61583607 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3337,6 +3337,8 @@ static int folio_update_gen(struct folio *folio, int new_gen, int *type,
 		lru_set_gen_flags(&new_flags, new_gen);
 		lru_set_refs_flags(&new_flags, 0);
 		new_flags |= BIT(PG_workingset);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
 	*type = folio_flags_is_file_lru(&old_flags);

-- 
2.56.1



