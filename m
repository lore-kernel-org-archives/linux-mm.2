Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9E80606A684
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBCSq6NX
Received: by kanga.kvack.org (Postfix)
	id A8D886B05CB; Tue,  1 Dec 2026 15:19:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A64A66B0652; Tue,  1 Dec 2026 15:19:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97A7C6B0653; Tue,  1 Dec 2026 15:19:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6921A6B05CB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:56 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F0819A903E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:55 +0000 (UTC)
X-FDA: 85496530350.01.4291668
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id B8853C0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:53 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RBCSq6NX;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156393;
	b=TrOUiSs4T1G3Q1i0+9hIHK/3xUDxrkq6jOKOqu5ShBoQaNOQACunOerwOc4hhPDVUkRKaI
	7C1GvqYHXn1j/F+hj31uIBQpRzKlwor1oQt9dFcKqXJKNuj64tQp0SAmq1bgfaloU9vqeG
	p799ym+aas3Rgj088iqoWIIb+KBDXpQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156393;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d+/THulD3ffcc7482FU1Hrb59IfXkJ0+UwmyX2pjA5E=;
	b=SnvkPtfEl1rhkCIqVkwxjoD9/QS9sMRs6nnltUavA2YtiGBXnTBbKNmZQ7fhNjs6mg3O5D
	TIWfLeKJI5MfzdOIKhjl4Q7AgWdqz7SJUZAj4yuv8w46V9UOFl68ntRRZ3z9vxbZNUW8ro
	7+MiuKhSMTQsVkwkkd/+muc/RJp8GXo=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RBCSq6NX;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27094400EE;
	Tue,  1 Dec 2026 20:19:53 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156392;
	b=p2bWc18pGqyS0j7q9gEa3D+cZx6kaBn5NK6Huu8z1kWeGLuY1hCNBsR6DJmLJ20RZEt6
	 ofD+6X+wgFk1JbVjoxhsvPmoq46+CgFbO3bJXJaD/lgJEDoxCyFABeWP3S261Myn2XKvV
	 JzNh+N+JMRnjcHhBnnDY+PARJ/FIy+eXEDruWlQsnp/fXhAUVi0lZcFgVk9WjmV5tfGuu
	 0fMAkkzU5C0E8nUZDFGs0VSUlq/aFEMK1IrcLHIhSJRqhR4L4TPRJgZFsP2ga044gJeyd
	 I33v0SEsWCMBcNUzb14wgO18+gWTGjUOUagyf0vxSwOhU/0ccXQ+L/veF2DoBwzP+gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156392;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d+/THulD3ffcc7482FU1Hrb59IfXkJ0+UwmyX2pjA5E=;
	b=N5s8ZlOz2WdPxdMhlmLv9Ru/ehDKCVUsMGiv+GIi9ktLMhjs14ssk9zmXjsZvNpBcv1V
	 C7pZsAeiVkmgWWIFCWoRq6evIIOyVjsb12aC9QeHOFN22YcyCg9ZvY8P+pj0guCucvIxi
	 jD/ZJ5gbw4u48EKHx3vgx4oJlOgs6nLVJuGtML5ZJENikCQzZCGGJMi+B0E+U8Mkf9Xp9
	 17h0/tfHL167C5FN6CsF/ZoArCq0NFFKfXQsL0Aw0p50cYQ34XFN15yHzoPAp+m6PGKWE
	 eJIxqHDhfYRtclZhhdVPfSs5Mgo2YlfSKR19KpX3uAg7LRNmRlsrpbkzjcjcCaOjD0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE5D51F00932;
	Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156392;
	bh=d+/THulD3ffcc7482FU1Hrb59IfXkJ0+UwmyX2pjA5E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RBCSq6NXQ61Awbtf2Dzd2y9Et4b5wtZ9tKuDNya5dfkQ0Ju9cWFt5y40T3YvVH6zq
	 Sfh786RF+bLPBerg97aUwHCPfI/56sHFoMlPNFOV4+jpXbSQ/jqI0G0YjKq8iOkVp2
	 Il/5PEtA3YU9yvwXIvdQxfCbRLkLi9DDoKSk7YBmn5viX33FzQPXhjZY14wbf0VPO3
	 dYzrgnk6RdOY88ILZcwh+7hjLJMGpdGi80uXi4SxR4Uqr2TsVJGCrY+lcPkZbRtDTZ
	 08x1bLROc8xlqRuArvguLlqnydoqIIPvmWOcuSGpFwC4d9tpLLwCQOXlF2NsZrFLxd
	 KK+k9ebxXrzPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5B444F0BB;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:50 +0800
Subject: [PATCH v7 10/19] mm/mglru, gup: mark folios referenced via a fast
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-10-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=5939;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=Wy+3pP+FafsAGVPcSELRFZ94CElt6T7HVh4OKQaqEWY=;
 b=AJY12ae6+3FBtnnor9asxk3/PAP/gZNUdr//a5OMx0uKznvYR+xI/CojCyWIesvDhOsgp5NoC
 /hUIw4bSIC4Co5mw3N+7XytsazklU0xGd2GtT+PqmnrS4ThzXoZytV8
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: m3qjfq771edsb7yk59fjn3esbc4a73od
X-Rspam-User:
X-Rspamd-Queue-Id: B8853C0015
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796156393-761262
X-HE-Meta: U2FsdGVkX1/PNLxflstzK9Z18JH3vey7USbjBRhZCBXAl/VrhCZdHU2S+qesZ/lxJgrcWXBGKvW9B42p6W/GBX3BRRwToEg5gRizemdiQyWaCaql5Wwe9kBhZZOVAAesGhMLN03rqXD0ACpgBNxD2hs1BOXR3myvpJiE2crG/h9OhRnb6bJIkEthPikbmJQm5KLhFA2tGKnG+0vlcLoY51eXjYL3MsIv4EFYoeIPqblSOxxutphaS1EAlednKaW5DBNGjxtHqy4L+XghFbETiBgOFUze31tzW8mrCWZT2RSpMXMaT+2CM0O39FNXGdAlqi2nHAVda1mhSwDvpuOtvcR7qheL6uzdddWoUjQf6eJwBSt/uhYoRUPTnt1TFnpXB4oLRg7ogx9Y9GqMGc225g+/xCr+EnSLNeKjifhj5cVBFTLxX0bAIMVBs7XTq2genfTkqzhFhYE+pSMKpkMYSBToXmeOEeY7nJMrmh9XcUNgAp/G0FLE94+W1aCHbfeibRONH03KqR2uPJFz48Y5IYX+8/jrtZcRDuT6TVjECkA/VaX2kzb7c571dn4zzBwIZ8q18w5kbjvb6GnWEOeKi6QexDc22EPrtYwjJaCDAX+hXFaswroZqZSWJmocBVJe27AypDCl7ziCQchEtPGFLqfqvTbYHnzDF6w4wJ0m/VLMEmre6vGCjrqk1WatHB1LgtjCgR7z96iDcdX6KkQbvJE8j9/mlWfe0YhS1/YIFb883A5S6WlOO6AZOyqwsiKWQ7N5YV8YQoJSSs81+vQS0bbBm64K7cTvASA6RFIjr9i6sU98sLs8whOk/4LoD2gRrUuS+mkCrMA3lhZzn30uqvrArAFGXwaXJN+dxAIyyG65PBbFrUvNASpr5rDC4L/P9rpPE4Hid1GUZpe8XR4DndtR8BKsMU2elRGHC+tmb3InPnsNExc5pBnSdsSjAgEjXEetpMTwB2mCUTMwXps
 y1PTo2ie
 H32a5eP7Iz9RgPI2gfuycdOYawgYKaZ9+/jJ6v6x4TLODDnYqfm+qN5NIpt2oENrWqw64CX3EQ7SxVqz+8oZlHJbcNiYOWzN5zizyAwhv8JdyisEmRV/kOEuWN2S03mkKt3m+faxfe7RmK0nNb0taChWoWax5eF1K1m5Q57fAgUR0k7oQFzUpaxOA5rF0kQ6JgxaOTMrJB5yehLRQqJ7B4JyZD2FrZjVnySPPd54Bg94/+RBknC17iS3rib3CV7De/MSutYb2Ob9UOkI/8y3OEKcYLZS0ORrT8Jw8xlwpvFZ9aERrhqQ/+RJ8y4INLXIEvAzm24d3xCmLO+7JhFy68n6fkWgojc2u0DZn53UtNqdo3bZ0g/ea/hpGEDeedMnkOx6UFJQmnrZIhtUPgxrQHhwkH3io/GzlXL/ZCTsz015OrG0sKMrhmeC2MWg+R4jkmPqi5luDVtbjz69YN7kt/H8wRm7DvmDMkpAbS9JT3t6gzU/EuNplKn0jWN4Xo5uOajtwdK6P33mHrE5iasNtWTnA0lBzXAzCAqMztfUZjciXpRT0l6/P+Jd6Jv93yKd0svo+HZ1jqcBqkuhpfQtITwLebdv0D9GhvoHHRWEtMKj6uYiIyTuw4l5LtX/0kSQ53wmpA+OMSP9aUidLQ9a6j0JZ/eVZSakfsbC7onbgoqwA2EMTCdRR01/8aUtJ4Z8XJ3MYLvXAdZDCUcIHnUZ+BVNPOQTI6WAlw1SpKLp15N183cyjAMetvCvN/H7IW3Y47Jt0YYcAeworyilJEC99814A9WGKYr/qSF/ANPCFKopDSBR9KK45eGo7fanqve/lqCTI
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

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 63 +++++++++++++++++++++++++++++++++++------------
 mm/gup.c                  |  6 ++---
 2 files changed, 50 insertions(+), 19 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index e88229aeb641..dde3fc6e7c0c 100644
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
@@ -493,6 +493,37 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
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
+static __always_inline void folio_inc_lru_refs_fast(struct folio *folio)
+{
+	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
+	unsigned int refs;
+	bool has_gen;
+
+	do {
+		has_gen = lru_get_gen_flags(old_flags) >= 0;
+		refs = lru_get_refs_flags(old_flags);
+		if (has_gen || lru_gen_enabled()) {
+			if (refs)
+				break;
+		} else if (refs & LRU_REFS_REFERENCED) {
+			break;
+		}
+		new_flags = old_flags;
+		lru_set_refs_flags(&new_flags, refs | LRU_REFS_REFERENCED);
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



