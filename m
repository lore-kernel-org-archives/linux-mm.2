Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F518606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+OF5PXG
Received: by kanga.kvack.org (Postfix)
	id DB9176B05BF; Tue,  8 Dec 2026 15:24:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D698D6B05C0; Tue,  8 Dec 2026 15:24:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C31EB6B05C2; Tue,  8 Dec 2026 15:24:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B9116B05BF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:54 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1AEFE160124
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:54 +0000 (UTC)
X-FDA: 85521944508.28.DF3BA88
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id E7017100005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X+OF5PXG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761492;
	b=BcPmZrsHguPuk7R1wvRX3+l5Yi57eDozSwBx9UUi9k6wODj5P0xz598l1XonC6UEwRbdrL
	+HD1H79wYL/e8Qka/Q+mg3wCKvRPELWBqB/AIymtttk3pfN9n+k3fdYnJBWaU77kw+8MQO
	sr+sfjPYnFcmhKllgwFdWH99AM42agM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761492;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EktkWgjb2oGll4FVSIy8BQxKA9BZeCmoVGWAIjL/w1c=;
	b=cH+4L6bxvI4rKUaBdgWPMwT47yjDmiwXAgo6ipRl/Qj13rAjYQy62O2L69PIJvsHL3VrTD
	kB50HSvBzWZr+o757FPs165vkb7ifpsJmdxdsM5gsZ0IB5VGfNz8NA55KwxkaFvGWlZLqn
	Gara0iRMKYwS1lWjc8ppTi5LaWuiV8M=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X+OF5PXG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8025D627A3;
	Tue,  8 Dec 2026 20:24:51 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761491;
	b=RTpFlClOJF57vLFUGnhL7SUqFVkilPxQc3kPirLth8RgRHy+2pR2kz2IZTSIpmFSYYvJ
	 QQGAszJvyiM5A5CxIBJAiCnFIqtKDXGktuv1uCs5d1IZaKdLdiO6zaC7CBENHwABp2KxG
	 xK0ar5qSjiy0lZQfnvMe+fJHQZNfSqBFv7aA3q2GTaKre26e30a34MwPjbbcR7LSRO2Zo
	 5RANS65E16z/U6bTKrZ75zugcSAXvXT89jxBZ+M2VvjmmqT7kqxQ40anHIHItlKk88wdk
	 zWPP92znEVlo85mCPuqQufJ27zq42FKxrunQXzl4J+7/YO48dyw9xk5uM1UthYSsMAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761491;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EktkWgjb2oGll4FVSIy8BQxKA9BZeCmoVGWAIjL/w1c=;
	b=NIGHcRfSyAgyrwu+cYql6NpCQ0CWkYidv27MCS/3NjmIi316mdU1z8HLXCFtzcbQvdwP
	 uPF9MNXKmz9p8O6FW2qSbd5FyLWKLDhUqO0Xah/z8zlGkBrqgyQvyzIp1yyVQU/5uylhB
	 VnYszJyfmpAsdX74qSrk66Kow7TkbOM9pRJA82vBzZr46uXR3Cr9NynQW2saDiE4eJNml
	 7PytxjvckIPMKF7MUQPQNra1tF4U53fHTORu7KQxd7akYIokgrXOPwbLbEW4AXnnRnlLg
	 0N9JqYfjdckZpM+ULZ34hXm9YcLPoP4Tnl5lhlTp4C5IiG5y6ZeBjz+v/foH2/jwwlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C1401F00A2B;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761491;
	bh=EktkWgjb2oGll4FVSIy8BQxKA9BZeCmoVGWAIjL/w1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X+OF5PXGmsiXVCHpqCs1MTHblHn9rJb0nurBu8mdIM6ILK+w2nJD1ZkuruT+auyRc
	 Dl2Tici6tkfVn1aWyfaRPpRmSJj+6R3VN5c9QdDEZSXKVOPd5gk2XprrJ1RfDTCGp8
	 oM/Yv9I4b1zaNWhZqNySnyMmL1f5oDur6fGPCoIwiwACxBSroKV0uyoeJe0FWFkvh+
	 GWmc+ofMs4M3WP1xldxK3sIYfw2g5qy+3SvOIOyL1MJ/ZH6eva4IslQ/qtMDyJdtIi
	 RELSOF1n6oBQuFNm6PhxfFubZAbTZQmBKUxoffeJQHqEu4CyFW23In30oddDZ1l7h0
	 I9nNlJS/ytesQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14F0E5156F;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:40 +0800
Subject: [PATCH v9 10/19] mm/mglru, gup: mark folios referenced via a fast
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-10-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=6005;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=3KFvpgHXIhwc4F/QG9Apu0qO0qrzQd9TlDxR6MJz7T0=;
 b=mNdAWjWzuQbEEMDvyhTUzwjof5QLKztVOJN6/qDYV8eK1TVm39zHJMljVlZFSrZh504JwcN+b
 PicS8fA9KEIDG1hyxJlxv27rghxxHvAwEZxHJtdUG52aFcLXQ6x/zS2
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hwaxqt6xhkm71pyr8e739mwaf4gro8xa
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E7017100005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796761491-386303
X-HE-Meta: U2FsdGVkX1+y+GzQ9Mkk/sEtbvbasoKxn3Om0856FXwpBEk4sTEk7wHkGjs5Ra9SAwWVEN7HltXfmVughjooFLgzX7n1m6Grrjek0b3x1Gok7cX0QRbztAgrkZusI0gM1WPR63yEdTZoSztdXXm4b81cwc4SPsoiQgRqx+OusbZdfeiMTcyqQV1fCINa9hfZFF4kVGdsiu0WOrJB/QYYMJtISKzV/fCVK9IeprWe9SuEnXBFzwXfs7CXBHpyPgw3vn/rhF2sJhX5idcQ6vDMvijHu6DtnxMG/NDH63g7EPzBW0GcYfRObExr1jzJrktTyVPI9gALtnEeXCRe/V8het1o5WmovxFmN7PWLwRF/cOTvakMQVimQIywELQWpxO3TVpRfbtuqA93sOL8TdLFbfy5i6ddyRr9gpXx5RzKXo8VuOfc1GB2cIApiBq8Ls6tIfsQMPuY0Vxn+KQ4WvwaduLjaR9s7l3SzzoOSH/oDUstz+iGPcVwuFoC5LbOxaypCdnFr35aXYDyNG1DFKx+AcFdsn82OhxUmm6JDIFedJsS52tfFdT4wijZrU0kwB2gfqVol8Wn+xOj40ClqymNdOtbKWNQnGol6/SDGaJw7em9uk6jcbq9qCQaIaRqjQ+jcAXJNBDvP5YINTnCQWu+r75RnK5MURN9KULb7t+q+cMEnCEpXpgP7w5V7yRlm3and2lmGb1GAiH4Thy5qmJz1QgHoAAeFs8xhritFnvAKxEem7pLgewfAKhoNKvOE/fly+SAWD/9Yw3uYDJg6ICfDE9aV8Og5iKRygGunCLBANymsqx4qA1y4J16Faywbuv9gltuxZXUyrjY3c70OhnVbgkJZTZkzyxbQqLBEzBIJ2ApzdNrmriZyh5DKRSE8ZFvUJyvrbsc/wWuvIwKyoDX2Ki0P6sJdPjLGsZPsMsFjLIg+1A9nHTO0DtMmIYLVlQ06IIQOa64ABwAksjsRX1
 eznZ1DM2
 GRqSmGKGufNaDaz7o2BqG3cBiR+5NUxQqrarG0E+G+JCnQl/tiaeM4vl/W6+VU4Fjk4n3d5fcpg4PvRQA+SWmBkKyEG8Moj87hQ9RugFW6H9V9gXXB1YVbE2Z1OhWoCBz2eDaPx/+poE7jrioUhrRZQryEnh2hYyop9a242JbFaZNPWGBCW/jFMSM/a4pbArIFLnt5zg5x8QfwhdUZKZZMhYvGZVZ2XfGcLu3UyU2XfTaLprDcMO8YcIKdbCzaCFWll63Or+S0+Get3upE4omE1/iHd3JziBL8TKV1snKEHmKn78k1+JpADIuF9T8pA6DKRA7vzLwcpujvd1kXOYa1uEhPNzdd7KKKkZZhZoe/jyH1+nZRkAaEMvgRodBCuqXbfBoXIxdxkMb4WfXLnOYkSD/qYKd/m+ApSsGj1FDqQFc7w8tdE1LsnQz8IztJxZUda0dWZRo/4GCP49iN9KOe+IXEgDlkWtr2KMkBjB1pCSivn161U5OgFesCvWeF6Y+FTYKo4qSVrbWkl37mapi9m9jtszildxDo+uhClXj5CHmm4LyJtxsHuGv93q6OEDVSvUofnCvXefPwHP94Rr2srAnO65vObMDIdmA7zVh424RbaPv7445DlGVAF693F75+9PBvqkoXHS6UAX1YuwuoOICK+bl28Kr+ZB2rxTGOAyxjdF0CZ5p8PaN7jjiN+Z7oH4OW01+WCOZjjED9E+nIXhbe9SGjGAUczcdYcYZp07slVey1qa+Rz9iAeZc0JW/1hKtrq8GWOgnuCA8F/Ut4JD3iwXx32Tmke1hexXIGeW9MsLunNY1xKFe5WF4OYcvmKN67rJ5vSwt7UqVF+7+UVtap0jeRsS0hIyHJkXK9SRiKGN0bF6hMNq35Lk+t2/epGNv4yJLSkHJFz0=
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
Reviewed-by: Vernon Yang <vernon2gm@gmail.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 58 ++++++++++++++++++++++++++++++++++-------------
 mm/gup.c                  |  6 ++---
 2 files changed, 45 insertions(+), 19 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 407ece24fa22..7e3241e6cf74 100644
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



