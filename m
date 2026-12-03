Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C25D960A2634
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si+HD+Yw
Received: by kanga.kvack.org (Postfix)
	id 489D46B05CB; Thu,  3 Dec 2026 12:03:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 460DE6B05CD; Thu,  3 Dec 2026 12:03:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B1036B05CB; Thu,  3 Dec 2026 12:03:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9C4B36B05CB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:27 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2E156C083C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:27 +0000 (UTC)
X-FDA: 85503292854.07.A67E310
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id E3CD44001A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:24 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Si+HD+Yw;
	spf=pass (imf01.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317405;
	b=cP/X0wcQHebhnkKnD4pIGddVG//jkk9+lgcLQeMN5eMpbQPvwm37UrXTY2naTTx6DdlM7Y
	JiioPTLDn7HkRRm69z/AeQu0jTggEy0hgJmIGkUP2O90N17hb5tSmMpPm0i7VvwDfZuUMS
	Ki0KUtCSWHakwpry2abjlkE9zCgveMU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317405;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S9+NWzlnwN/zSiWQFYGmDtKl7bddAekFQsC33x4MK8U=;
	b=FgI52VU28+ROESFgM4mzKWnGQcnMTjQpmnTLd1g1zuwKnXSRU3zOm45d9M+zWTIL1Z1T4V
	UDIDp35jobppaoVoWlTQBQt25fv7M/qjX2sv5Wt1Wn3Qch4hpB9k6+SId10O7gAeq3GkFH
	b//8nVBQo/vpxazzVveVjFn4eAlJpTU=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Si+HD+Yw;
	spf=pass (imf01.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B9D362BD9;
	Thu,  3 Dec 2026 17:03:24 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317404;
	b=AnC3SbnNCZNZ6kq8s7p+Fge7IKkHTJKxMDaHXBR0wq5uNS36y/KzqwRUalMkCpVO+o4d
	 3mmPezdJLcWgBPDiqm7HlKPsjDZWIo94L5ZmKke8azUTP0vci08x0qGipQLGdunR0q4nv
	 Xpg2AABzGuscL1j8md7DG2Du3pojmYxaOMS8uxYkV1K/5s2Td4BEkEah4/Lk/UMKk9tMW
	 rRa0gzS3SNjtQwB/16CFgbEvF7LEFU2Y5TNMtGy9xVQsFNTz4t1z5Xy+sOl2UNFIZDfor
	 2ZYvmJFmevqRlKQ/IWGJByY8oWbFb3e75TI5xvi6p0ZQ2CKnAsjRepSHpJzdyvLG/FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S9+NWzlnwN/zSiWQFYGmDtKl7bddAekFQsC33x4MK8U=;
	b=X3E7pRFXnqPXliHBOziIsY8fXI+Y26M9UBgOdczUWRhHvBI6J9NrtyE73EnYjgmHjogR
	 E6DpbcOJ3USiUckU7XKsfJUTCPvh+lDGtqXz7yf+LlKmKba2ZCag5/wujWu4l02L1ymMm
	 O8exuHf5+k+g8YxPpcCyPAvF5FLuFY9wtBspCStiVCJvDxU8wCVlVzMsKTEfmJ6Rc+dYR
	 9pLibFBXbsmGLkPf9odhLLXII+0xWEjs085C98K+/in+aTeM2SAMArUvhGUqJR0F0wHHc
	 opxOLi3zwRUIhG6U39COEOLaghLONDaD0GX3jXuzBs0luwFfC7I+P/vOvV+fL/Pkgaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD7041F00925;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317404;
	bh=S9+NWzlnwN/zSiWQFYGmDtKl7bddAekFQsC33x4MK8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Si+HD+Yws1uoKjn97TumrcDFet8oqdjiQTrL8uZeWFnX1k6l0q5mwQ9uMO9OvzWHj
	 VBSplZMuvMdHtMLBwKdXs7AqNIXPGr10KCpYtCrLdGyflizKAd6oGySQX6ektlJf1p
	 aRezEZXHsaaIMfU72fH9NHRc2ap1/A9E26hctSvYHAFD0/nE1xGoNBhA2p1oK5/Xnp
	 UJbQhmenunnZRXC1tJLJrUkhfKAvC2ANHAtlfb93QCyobXyhQJ2CW/Kub9bj2ssoR8
	 RnIagKawdfAIDcONxPWfWR4WZmy3IXsjx/B/mIvOM6pwXIDBxy+fMrA/Vhs9xI/303
	 MMrcwouh++hLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B30F54FA5F;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:41 +0800
Subject: [PATCH v8 10/19] mm/mglru, gup: mark folios referenced via a fast
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-10-64f81c876c15@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=5957;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=BH+X1KlVzGfpPx1Q/bUI/67H3LCTwyPtRN98XB7sMpU=;
 b=XTbWJ5cK83D3tviC8rLJBfIRxO9n5XhpqCJoASUVFsZ5OrJMeSP4B/RciR4nU3YQCWc9oR/i1
 kvdzZk3YkdEA6hsvskeGqbhYDPoLoskTlKW9acB/yKhrT/yFLSzc4D4
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E3CD44001A
X-Rspamd-Server: rspam03
X-Stat-Signature: p4zhafhej3kyqukgt68rcyz9nffat5dj
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796317404-564260
X-HE-Meta: U2FsdGVkX1+zWVoTqUFdTDzhwg8FbECH9MIMHShjZ7L+vS6A7q5JDVkQzf3qzUeA2Ok+b052GHa/YoV/uTnVnrvUVuatuGv2U/N3Esfgw2w7ro/ssx2FOMJilT7cKiavmkDFvA6nnWD+RAoZOCYYARW2h20uqiBT99jAzfuljIELLo33Qa8fzCjvxOjdM8Qg3G34HbeIQKFnWLkqZLfeMEhoZhSdI/T/aS4SdQjwrUbd2GAw+8//J79XyKTSivDFpXBq6WgkaEZq3iA9WGkPQJbsHj0r4CnYAjTy0TuYMfijKTegPljLX4StXu49oDaInf6zaA4K4hxJYxTkHJGC9vknGVyjjR0KLZygWJZYWLcC4ypGJ5g9Mi1VnQqXV05xYzw/ALhFiOarPLnnwb572icBPvCz5RqDpLq64qht/MAcWGxmH5hTsdhK7Kdukgg45AZMhqTRqNwHRCAcWY58QfwVnCipbzv7BycxFO+GVaF/IDq3nNd9eQr+rynCCaAWWkn6WcTEXECZ9jz8Xfh4eq5d87yMzfSG9q1scsHFLBaY6nkyAJs1tIK3S+22e+r5YS+vPfjQtjcGj6YVOnekSsoGk57S2WUJzRcCscG4ey4EFVY6pekEVaJ2+KiUHv6wNVfzRU3fFVV64LNvBizO8ldaaNn1+HZ4BPPOeLv+q9p765NU/VS8fQO1bVSRJ3sSm1KJypc7RToEfOV2rXrpsy4IGuO7Tn73NXdgtRpWWy6dJ0D9KU1W6Ngdeo8bJf4kZCbLXhSYQkbgcBk5Vx3se+Txio3DZ55ryazaW3kC4WBQ9cKqCDP3UcPfonbkWH/tiz+BmhFUAEz/twM0nd4FYmP60Eo6P2dvwdU5b/6kvQIp+zbenDymeOk48XBEbteUPt1tYSP7RtliW9m5B2FDa9KQi0sRxUxvLsNLfGkTCdxdh8PENMqbAyJ0qrXbLbaKlmzpbJtKttHQJ0Ia1gC
 tch1DBi1
 bIrILQbWjJAVDYHBmoickSaERLAXaKZHvj7SsUmABswB8jn5Y7ph9fCnNCx6uVVYxeJbjSgZCVzBEUAEdgw8Hgt2MdqwA/ZwuirwoiPS8jDtkpXUgyXi49ws3TcEckL6pOD0KuWHyxvLEjyVMmIcoU5UCyJimG/c8r3IhMfunpEyU4KWWnIqXBCmW0AlhjMloic4w+LQ7EEJKI17lP8mviDwtTltbDCzaC931F0mA6S5ku/W/ILTpueJ3nPRLszjJoS71/Az7F7LTsPMRIZAqq8OzItwOysSXCiGKJpXI8OeopZpN6/nus8mGQZazuR+CkL1FikPKnJEp9rQIxYCZAtMBXeVvA2rZW+sjzJ80h75uCzdLqc+Pb54KecifUttZU3rXKUEHbIRGKkgYnO9bgB5qXAfDTud4WRMBgoEI6htTVIPpffR0j1/LCvqwOpKDfQs17SXnURPMS/4U1Bd3tVUvwvsFBLeel8GQRlA4MCNxT3mUksfsK4Ag2DU2g/YPTssvcU+N17LN63II1+NWvHPT11c4+2ypcZoHuXYM5FCN0xsJ8ectv8qui2Dc4eGsoDWIeww/5dHZLQXm5d5gchMS8e/qEGIa0T+w5USzRSzi+391KIMm4SV4T7RzuEUf8y409uHKVIclnW5gEFbUlKR7i302uFGo7KMlbQ0V9Fgb82f9qL05N46/x/e4OWCuq8yvp4P83Knl3oJ6/dkG2FClb3ps/do9EVjcnMeHCuYSkZZkQfkCa0E0xob33njtzT+tXHKcQwtNadL7ASakEVF1yD8J2hO3HQCPo5sxnN91FUi0R3HvNWkqx5jXmN++FUvRLyMyu8em9Y4hIu0r0br0shcqxmQ+e9gzTiwchDeTpBCEU0PFDmyTXQtvDzPnZrcLka5qpNKiW7Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Introduce folio_inc_lru_refs_fast(): raise refs from 0 to
LRU_REFS_REFERENCED via cmpxchg, or just set PG_referenced for the
classical LRU as before. No counter update or promotion is needed,
nonzero MGLRU refs are left unchanged.

The classical path is taken for a folio that is off the gen lists while
MGLRU is off, not on lru_gen_enabled() alone: while MGLRU is being
turned off, a folio can still be on a gen list after the static key
flips, and setting PG_referenced there would bump its refs count.

That check uses lru_get_gen_flags(), so move the helper out of the
CONFIG_LRU_GEN block, it is now built with the option off, where
LRU_GEN_WIDTH is 0 and LRU_GEN_MASK is zero. Keep the decoded value in
an int so the subtraction of the offset-by-one encoding cannot fold to
ULONG_MAX before it happens to avoid -Woverflow error with CONFIG_WERROR.

This helper only aims to be fast, it exists so the gup fast path can
stay a fast path: folio_set_referenced() would corrupt the MGLRU refs
count, of which PG_referenced is bit 0, and folio_inc_lru_refs() is too
heavy, while this one only raises the count to LRU_REFS_REFERENCED and
never moves the folio to another generation, so a cmpxchg is all it
needs. The new helper doesn't account for refs above LRU_REFS_REFERENCED
but that's fine for now as GUP never used that or anything similar for
CLRU either.

Convert the gup fast-path sites. No behavior change for classical LRU,
no regression for MGLRU either. Just prepare for the following changes
by providing a helper that follows the new convention.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Link: https://lore.kernel.org/linux-mm/20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org/
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 58 ++++++++++++++++++++++++++++++++++-------------
 mm/gup.c                  |  6 ++---
 2 files changed, 45 insertions(+), 19 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index e88229aeb641..0f3d1fe0e0f6 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -127,6 +127,22 @@ static __always_inline enum lru_list folio_lru_list(const struct folio *folio)
 #define MIN_SEQ_UNBOUNDED	0UL
 #define MAX_SEQ_UNBOUNDED	ULONG_MAX
 
+/**
+ * lru_get_gen_flags - Return the LRU generation number from folio flags.
+ * @flags: folio flags
+ *
+ * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
+ * -1 if the flags indicate the folio is off the list (e.g., isolated).
+ */
+static inline int lru_get_gen_flags(unsigned long flags)
+{
+	int gen = (int)((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF);
+
+	/* The gen is stored offset by one, so zero means off-list */
+	VM_WARN_ON_ONCE(gen > MAX_NR_GENS);
+	return gen - 1;
+}
+
 #ifdef CONFIG_LRU_GEN
 
 static inline bool lru_gen_switching(void)
@@ -190,22 +206,6 @@ static inline void lru_set_gen_flags(unsigned long *flags, int gen)
 	*flags |= (gen + 1UL) << LRU_GEN_PGOFF;
 }
 
-/**
- * lru_get_gen_flags - Return the LRU generation number from folio flags.
- * @flags: folio flags
- *
- * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
- * -1 if the flags indicate the folio is off the list (e.g., isolated).
- */
-static inline int lru_get_gen_flags(unsigned long flags)
-{
-	int gen = ((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF) - 1;
-
-	/* Exclude the legal -1 from the unsigned MAX_NR_GENS comparison */
-	VM_WARN_ON_ONCE(gen != -1 && gen >= MAX_NR_GENS);
-	return gen;
-}
-
 static inline int folio_lru_gen(const struct folio *folio)
 {
 	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
@@ -493,6 +493,32 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 }
 #endif /* CONFIG_LRU_GEN */
 
+/**
+ * folio_inc_lru_refs_fast - Bump folio refs count without promotion.
+ * @folio: the folio
+ *
+ * Raise refs from 0 to LRU_REFS_REFERENCED and leave hotter folios
+ * untouched. For a folio off the gen lists with MGLRU off, a plain
+ * PG_referenced set. This replaces folio_set_referenced(), which corrupts
+ * the MGLRU refs count, for paths that must stay cheap like GUP-fast: no
+ * lruvec lookup, accounting or promotion. Use folio_mark_accessed()
+ * everywhere else.
+ */
+static inline void folio_inc_lru_refs_fast(struct folio *folio)
+{
+	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
+
+	do {
+		if (old_flags & BIT(PG_referenced))
+			break;
+		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
+			if (old_flags & LRU_REFS_FLAGS)
+				break;
+		}
+		new_flags = old_flags | BIT(PG_referenced);
+	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
+}
+
 static __always_inline
 void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
 {
diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8..da04bebfff43 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2921,7 +2921,7 @@ static unsigned long gup_fast_pte_range(pmd_t pmd, pmd_t *pmdp,
 			gup_put_folio(folio, 1, flags);
 			goto pte_unmap;
 		}
-		folio_set_referenced(folio);
+		folio_inc_lru_refs_fast(folio);
 		pages[nr_pages] = page;
 		nr_pages++;
 	} while (ptep++, addr += PAGE_SIZE, addr != end);
@@ -2990,7 +2990,7 @@ static unsigned long gup_fast_pmd_leaf(pmd_t orig, pmd_t *pmdp,
 
 	for (i = 0; i < nr_pages; i++)
 		*(pages++) = page++;
-	folio_set_referenced(folio);
+	folio_inc_lru_refs_fast(folio);
 	return nr_pages;
 }
 
@@ -3032,7 +3032,7 @@ static unsigned long gup_fast_pud_leaf(pud_t orig, pud_t *pudp,
 
 	for (i = 0; i < nr_pages; i++)
 		*(pages++) = page++;
-	folio_set_referenced(folio);
+	folio_inc_lru_refs_fast(folio);
 	return nr_pages;
 }
 

-- 
2.56.1



