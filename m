Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A1FC606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzKmnk0w
Received: by kanga.kvack.org (Postfix)
	id E2E0E6B05BB; Tue,  8 Dec 2026 15:24:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB7816B05BD; Tue,  8 Dec 2026 15:24:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C31846B05BE; Tue,  8 Dec 2026 15:24:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 89DF66B05BB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:52 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 204D41A01F5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:52 +0000 (UTC)
X-FDA: 85521944424.21.6FD30A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 081EF1C000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:49 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OzKmnk0w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761490;
	b=j7PAba3IUamCGCU9H03u4hQzaN2m415no/Nkk3YWJuEyBtkrjSlWnPmQZTU1UKFUYV8Ieu
	jc6nBaG9PDNWv9Cyb++BgUMkFXR+pgxj/CbaRedotomIv4d7Bal6hcXjmPCGZrLde8XMwI
	Q8NBqDCnXOc0PTivAbPOkZBc1h2vZN4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761490;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=ZGF9Vo6xUTY7zo3IPD2BPJa1KPxpP+MvhfOyllFznnc9QRkXCI9ax/XB9V5HhaxkfE4jJ3
	0ov8w/R7hu7ZFIW79+S0BNy6ut9A9HP3AFMPysbiLJVs9QAkpeBPaTV9txJStS0LphXq5x
	FDJhbAotjQ0feNHCSVs92W4fcjmnNpM=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OzKmnk0w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 988C96277C;
	Tue,  8 Dec 2026 20:24:49 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761489;
	b=lF9uEfM9dwgzydSRBFvv8SJ/yz5EwC2ZcYlOVziT35Xi7bWtss4bXAF0xAqgYlYvu59E
	 WT0U3OdrSa+Q+uqrwqRpGWELXSQcxeaYkKO/Zybfv0QDlifSs5y+KnTxnxUaMI8C/h/1t
	 NAtEmg8c4FnGF8bSo0Bu+CwSrWZBKhX8VgXvOWAz3hMnnGkWzjkIkaxksBo9BG5OyBxhp
	 Hi0CsBh+jAZ2FcGa00WpeGP8Vg5Dre9TuyaRSd8YLjklAU1TrRqtPrJ8qsKcnIPIUoPFn
	 CoqOlQWZV5p5tXZOMCgO+JoRvXwfnD8ricrcArIwVM7uWijJiRtjTDJnUIzF+OfUFtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761489;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	b=MA9L+uoYh73qeMOp7cw+ZUzFDwm84KuDhEAOvv2yC9PVxs3aR5L4PBoSid2SkFMcHQtU
	 5ePNyPnOwY9NzxHbXQJo9wZjciUC5QG8KfhUF3MyYB0lca221CR8RZ6/GWY6zXE2FzoOc
	 IKnfN96UWYC+MBjfyvDfDJ1UpmBcdjvOXwex43D0jGH7oTFvb3ZDEgQTukeuF/XJv2Mte
	 Q4CfcEUA2s4jV/oBgSUzXFYdlkz5AHs+xZ0GN4UsnWbrdadQyy1q5EVgLQ2kU7zUoHhHB
	 JKn6xz+XdqvbqBdQC49mj9a+Jv+52MCSUn8xTOqkVmPmVIM3jd5/XAxlkmyEn0WMeMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CDB71F00A3F;
	Tue,  8 Dec 2026 20:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761489;
	bh=Dn3f9P2um6U5XyRVrFNqtssqROBv8F4tlfUbPXaqHK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OzKmnk0wnF5tJ0bx/ylbmHz7STeRbVHmNuZgxjfUp+GpJK/ETpVfLpl2LBLFMmHd6
	 KvvIHiXSuIwVggmweI3b6qepgB2Nu+WYZDWF3/bNBLbZ4Igmg/HqF1kKUwrhlyw48C
	 PUXwvaGv/8B6qw+E7cZywQh4Acn7oD+kBBmwaI23OPmkEyupGC9B4Vs5T6DUTkkovy
	 czTicOaKmZXlxEtsHYgs3xmQ9wIHTm4oCLoQ/IYXyoFhD3+iDDliZcsdPTEOorlZOY
	 5Vq4zMmCApX5xBNRZ+nETWiUUH7vam8wF7DXwXAEEdgKbHQG5Gd9NN4mLe6XdheYW7
	 jXNuDzLe7p5lA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B3805157A;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:43 +0800
Subject: [PATCH v9 13/19] mm/khugepaged: convert to LRU refs based
 operations for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-13-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=1413;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=cQAcnNasFU01mvUvCF9GvuMPL667mUAjek+BDTy8wbQ=;
 b=Xp4aI2wT2eIhd9D4E3F/gfUEuOKlT7VkQI0S2JoY0lk+gD0FWQFZy+QeYcN5jNR8BcHaYyoex
 23KTh+ElNvFBQtiLuxxZsiLtcul8v2AnPlSLZ0b+FQGfd/OStnmlh5c
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: a9xigu4hagfffezd4s6rb4dffwbeadc6
X-Rspamd-Queue-Id: 081EF1C000A
X-HE-Tag: 1796761489-728660
X-HE-Meta: U2FsdGVkX1+3ETECcy+8u4/adfA+T0RhrZQq7pnoNQEFyta5MA/ig1LE5A+8W0o4hP+3Y7s4nAiFJEeZyQsIo5KR+57ocHAblqCYvG6UPyXTJxhGbIyljoJZDdbXuC/h0X8QJB8pU2nDT019qjbBLbG8Cxfm8LvvCbcxpGHtDU4o7MyQPh/wg7Q+odekO6qhXgqM1mLlql4dbzvD/mOtV8xbd0hEzU77/8nxFGI3R0R7VelWol37VtXCbAX7jIV2LIZk4gZ/MFyRtMh1msfcLb9WflvQ+bupjJozqCHst2nFrpKSIbUjTdIb7c6e3M277ru1xEttmUj+qabur+86xqh03v8McO8m07fxrs3tAYOT7bbHCk4veTBegypixQiI7fNPblTL3wZ/q7LT83KZvw44vqfwZjkU+4Rslmbtsf/RINnIx2+S8y6hnZ2HfubKOU0morZotAG4g28BrWGm/xPL1/3IJCjBtdjXPGBkvSKZaXhFeYoIR7sb4QSCvzmpRZ6sE+wMYE/0lBUyxouw3n79Gbnl6d/+XJCdI96ENH5aLv3HIipVxjove6VyzJ7RpwD+hUW5XRe956AQTyWfU/hmtHAebCyV9Y9MNOK0UUGOjewi/Ag4OfeZUyunGoUWVih7Vt7izGJU9DU6YcgqnfFDvOa31pSylInQIJAiAu1GXGX0b9J0QaIrPWsPmXdhOG9va9ud8f/PgqgA/U4Rbjs0k9u4gm63fmZCjdqhmKzTvEwHNRAcAIVuG2RcBJnb1xaPYhRlaAJZpfiolpHcL8IRGFb/xBEd3NJWHbBqQVknIT/jYuxAGwq+ZFDMPGu4mePaZ0KlbUeUNt22X9JZ1PlQs+638nBi8dK/0fCsdz9xNoGUY23wDMz4Y3ovzc0iGqigioPrZkSvK3tS+92Vxtw0zIgQNrJXZBSpwsn9cKEOzWYZQod80hn07mJqVIFAD6lQaJZha7B91UV2C+M
 MmQVXUsy
 UPQkQs0+IJ5m0XkkvpMPLdNJuBHbty9P5vq9BMQIRLLIme3GZEEqQLcbU2t+T6kDrGlN2W1PVdR6x1CtKtBbNAxofcXLKtP9leSJFwo6IEGEmYKU61N8vF3ISRU7peHSK3EWaSlH0ZWIvQucXDRrFrC5kLbI7hqitN/DgkhHs1EcuHBKIkfOvpJh277fx9vCmb8HUpdjB9QaHPeHcWLMcy2f2qLSppj2qsT3DtlL1xpzsFDjiiQMukbB9WK+oOrwbgHgQejqCl6in52mbExACoVz4VO4fQtJ3xxIKb2Sf8J1CwonouwY4gaKf9yTyGqj2ZJKR5AUI7/O0kGUalR0Npj211QDVaMGriEwLnlms3398XowLTMFu5yd2tIngw07iUSSAzrBFx787pK7OltJ/wdXHFaPOtOD2e4z/A4umD4Yi1aCqgslMu+U0UxN8732+XO+kxy3KUfoBiq4B/l5ODU3q6m4uehi8ImmD6HYZz8xBeJ6eTaPCKWpi5bo8Mr4XCmXJ0oVJqVRqDgbyCrTenHcIi0960T0HDToeghFvw5HjH5Gc141tiNcrvMZ5yEk63luc8KRqX1/oo24yy5JuSytteILX8NdQQZUU1++iJ2/CI+Am1X80c9svPYzIfGm0G2+EGZaHMgcKlCCxJz+HKXuyzR2K2Kje4EcMIhMhKTETULBDU9bNPei3CZZiOQcCLrpERU4acfxfLEUrfBMLky06mSS9vGruCSIOYW4QnOBCvoea+AiK9Iewc5v25G0/sfSW+S8378sD/ZKhwJ+kzKRe/dLbisWJx7XlPmABqq0Zm53TyHYHLOKY0C9VCNU6MESO5ezsrLSyJIDJmUqn3LtLs4+rIsyYghSG8MzvMJ2ptizuvXTKJPxp6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

For MGLRU, PG_referenced is only the lowest bit of the folio LRU refs
count, so folios with nonzero even refs no longer have the bit set.
folio_pte_referenced() testing the raw bit misses hot folios at
refs 2, 4 or 6, under-counting the referenced folios of a candidate range
and aborting otherwise good collapses with SCAN_LACK_REFERENCED_PAGE.

Test the refs count directly when MGLRU is enabled, mirroring the
smaps conversion with folio_test_lru_refs(), which also covers PG_young.
The classical LRU keeps the plain bit test.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/khugepaged.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index c27c967d3b66..9fdbf2f148e2 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -579,7 +579,7 @@ static bool folio_pte_referenced(struct folio *folio,
 		struct vm_area_struct *vma, unsigned long addr, pte_t pteval)
 {
 	/* The folio was referenced previously ... */
-	if (folio_test_young(folio) || folio_test_referenced(folio))
+	if (folio_test_lru_refs(folio))
 		return true;
 	/* ... or the PTE mapping was recently used */
 	return pte_young(pteval) || mmu_notifier_test_young(vma->vm_mm, addr);

-- 
2.56.1



