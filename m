Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3079606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X2RB9C51
Received: by kanga.kvack.org (Postfix)
	id DDF616B05F0; Thu,  3 Dec 2026 13:18:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D90726B05F1; Thu,  3 Dec 2026 13:18:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C57E66B05F2; Thu,  3 Dec 2026 13:18:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A08326B05F0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:18:47 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2D6CD1A0381
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:18:47 +0000 (UTC)
X-FDA: 85503482694.06.9FE47FF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4EAC8C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:18:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=X2RB9C51;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321925;
	b=QNxr2t6HSuyOOkcNIdJJS7+rkb/7Y9IGsb0LD3WIOjrZqcEf5jex0GhOTBtkHYBfWY2cbv
	RfynfeTG8kXzGVnx8+eigeXNoc3UgmrkSrM+T5bxEGHlL27b7As9lmuhJYL5ZOVEfwuOEr
	NIzwcwxLbCuGQDbDmRureX92+JrwqgA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321925;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8tvxeo7ih1ienpmgaeWh/WH1I2IIyvEQRFwy8PVKbfk=;
	b=XavT+ch56fpRhlpF8GgWjMnwJQj2xYFLccHq65F2mwIPF1r5qQasLyOR57pJVNF3p7eunS
	Mrz5PNAPlrkJHZCAKPO7TArzAzYH9RM3Ge1ye2jsmrYdTxh65riejkV+pEgA7NiAsJktUc
	3d5a1MMhaRvC+XzBcbDkWHy2/g6A4A8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=X2RB9C51;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 309E5448B7;
	Thu,  3 Dec 2026 18:18:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CAA1F000C1;
	Thu,  3 Dec 2026 18:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796321924;
	bh=8tvxeo7ih1ienpmgaeWh/WH1I2IIyvEQRFwy8PVKbfk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=X2RB9C51nMl3q7+0Jn5WdwmvU+cfM3ue7Ra6HqfDPeXYUnezQS28DVFNiWcNcVeex
	 PVMHysoVqMnYjADvhAhMXl8oApZw218jrNGV3eLrOP42yyDHoBPDoMD9npL7WCwRe1
	 sb/DkRhe1stkzn4pYudIJ0XQDTmQeBL0fIMNoGyw=
Date: Thu, 3 Dec 2026 10:18:42 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kasong@tencent.com
Cc: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>,
 linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>, Muchun Song
 <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, Ying Huang
 <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He
 <baoquan.he@linux.dev>, Nico Pache <nico.pache@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, David
 Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie
 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka
 <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Nhat Pham
 <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, Zi Yan
 <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins
 <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes
 <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, Vernon Yang
 <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, Tal Zussman
 <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, Xiang Liu
 <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, Zhao
 Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>,
 Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>,
 Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi
 Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 damon@lists.linux.dev, linux-doc@vger.kernel.org, Ridong Chen
 <ridong.chen@linux.dev>
Subject: Re: [PATCH v8 00/19] mm/mglru: frequency guided promotion
 (MGLRU-FG) and flag cleanup
Message-Id: <20261203101842.7f85da8e6bc5deaf7bedb59c@linux-foundation.org>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4EAC8C0008
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 9mpj1dpukxwjcaot5t1zkxokqjeyc1br
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796321925-360448
X-HE-Meta: U2FsdGVkX196YrS1M+T7FPnjhXqnqbGHH8AfYuJIh8QFQWQNnDgXFzsYquO9l+XzP5Bx/2uk5nHXvDg1n41zTB0sqjskqJZHpThfEgn3ue0Ra3BMOD9Hb3LnkxLziyLCWzkxe4Z7rzG0SO4whftP7AgBdLV7KrtQVY7q/+0n+YnLhqYfCxt6i6D3ty3juKts+efau8DSd26AsWtljA4TPV2yZlyUoN8LYSxZ+13WG9qJ5yISGMNhnn1GLak9YkC0S6TOnS0279vwfZOkYyOUyXwwHS9ww6HOLiw3ayuUulDvpvXpv24TmRKthxaYkFP2Ureo09IMDxkQ21aWikKYlD4GzPrnqwIrAd3nnDE4siVmMh7+1ihZgqdNwz6bZVE2cKkZdf2qET/MmiRoWOq/DKp7R3g+UBLKQZNk+A8mhegcae00bVaYx8kzfbx1TBYEMrxbLxK3Fxj1eb3XL1xjs/wytS+qIhMXGXC/APyRYom5Jld2C/T0g6ccBiYrqqan8U70o1I+I0qCl+6LMHSi3BUx7VK9Mydpcpl3q4jY0uyh5FmH5+T9iwLCK/2r5QZZeQxmntUBH6SZDVoDcUmkEyGhlcjooebd1i+pVYULDSUMM5DiyPdrfrId76+wmEwM/xURwrKxYJgQ2ybXkhZA3TBbAMy7J5521hdpijF/3FBFU2NyvdIlT7B31gjzhSA/+qfHcTvMspSXdrZsldMqonzjJAuDauUkKQo3ireDKRqO9GiczujqBQcTv9zPoXBDV0T6/EEpx0Y2Oj7aPbAWUoeSbN424ZVncfkiyr+hemezJnp+mPDWn5cp578COLkRNXEezzraseGTPmpH0LzBFw50x804+XM/FDmcpVjVrVtCvD2un1eQ/t70u80Kj6QsaFWV4edWwK200P3FOwoidRnZniHfaVoOZYIhlvcGz2j55Fh15ADOzLNkXzCakxLlrLXKkDK1IEj+7ltwQcE
 Nyk8dkqD
 R7NbJ9ONz+uMxuU2TYFKXLCKjZTtdS4ZRAGO6j0r2GlWQTrYtj05aCX6t4iVdm4T3gIh78rh8q/n1OWU9u0wdpjpaIRZcUjOUxLIunTraUgGWCaWJDOsiROvUsc0FX0gBryDW06xO6fpVQNO9qrOUuybWwjFH792qpMeZsDrZKiw3COl72iZM2u1NovcX8GWvJAyovtqJ49Qni5rYjoNY+itbxfDotpYsnSF6tOqPVT8Adjbv9tKy9PneEZoU1YALp8Eu05a3uKYpkU4FRlqmYQkdj/2dGY4EvaEVkGdCiNkIqjBrEeFFL60wAAZuRD9h4avyLK/UHR0g9CfjueC4Uo0tNnMwociagcfn61LFecWeRU8vBbm9xb03qD3WuEpsOPOdJJB5fxlVzwPBP5vjmAHEvSkzB7ur9vPympC402HwOU/4xsdA4FHQGR0/kTKwHb/I9WdnvN+NTBjv2S1u/ni3Q1nE6GD3R8Nzi0OqUtkWHrDBkYmS1LAz7Zb/ElSScVLLGGfQ/MoutmKIg+2uc/EINsLp0wQ0ou3A1d5TPOtuC1UWH8kDIzWf00ExyqxJ3sz5ss3+vK6UY5mX/w9bpg21Pe+ovbndcyzosKWKMtWRBt6idAtcZzF/CrpNmXjlDVM872ezlnP4IyXSx8CL+tr1dceIDhNeJmc+5gWq5KTLac7lDYCd6WyZg2ipCd9l7pdNKKYxSk9PIpmIw7Xk3zwTu1/MwY/nobVKv8bVNuQsx0Kw8tO62h7BeQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 01:02:31 +0800 Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org> wrote:

> This series implements MGLRU-FG following the idea proposed at LSF/MM/BPF
> this year [1], based on current mm-new. Depending on the workload, it
> improves the performance or reduces IO by roughly 10% to over 50%,
> fixes multiple long-standing issues with MGLRU metrics, and drops one
> page flag.

Thanks, I've updated mm-unstable.

> Changes in v8:
> - I ran a few end to end test, no observable difference from v7 as
>   the code is basically identical, but micro benchmarks seems very
>   slightly better.
> - Fix Zhengzhuo's tags, collect new tags,
> - Foldin a micro-optimization from Andrew:
>   https://lore.kernel.org/linux-mm/20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org/
> - Fix a racy usage of folio_set_workingset in MADV_COLD path, due to a
>   rebase mistake in v7.
> - Fix a potential RCU lock warning during intermeidate commits, do not call
>   folio_lruvec without holding RCU lock first. Final code is identical.
>   And slighty change the patch order, helpers come first, then MGLRU changes.
> - Link to v7: https://patch.msgid.link/20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com

Here's how v8 altered mm.git:


 include/linux/mm_inline.h |   22 ++++++++--------------
 mm/madvise.c              |    2 +-
 mm/vmscan.c               |    2 +-
 3 files changed, 10 insertions(+), 16 deletions(-)

--- a/include/linux/mm_inline.h~b
+++ a/include/linux/mm_inline.h
@@ -464,8 +464,7 @@ static inline bool lru_gen_del_folio(str
 	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
-	unsigned long max_seq = READ_ONCE(lruvec->lrugen.max_seq);
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 	if (lru_get_gen_flags(flags) < 0)
 		return false;
@@ -482,7 +481,7 @@ static inline bool lru_gen_del_folio(str
 		gen = lru_get_gen_flags(flags);
 		refs = lru_get_refs_flags(flags);
 		new_flags = flags & ~LRU_GEN_MASK;
-		if (!reclaiming && ((max_seq - gen) % MAX_NR_GENS) < MIN_NR_GENS)
+		if (!reclaiming && ((lruvec->lrugen.max_seq - gen) % MAX_NR_GENS) < MIN_NR_GENS)
 			new_flags |= BIT(PG_active);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &flags, new_flags));
 
@@ -535,24 +534,19 @@ static inline bool lru_gen_del_folio(str
  * lruvec lookup, accounting or promotion. Use folio_mark_accessed()
  * everywhere else.
  */
-static __always_inline void folio_inc_lru_refs_fast(struct folio *folio)
+static inline void folio_inc_lru_refs_fast(struct folio *folio)
 {
 	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
-	unsigned int refs;
-	bool has_gen;
 
 	BUILD_BUG_ON(LRU_REFS_REFERENCED >= LRU_REFS_ACTIVATED);
 	do {
-		has_gen = lru_get_gen_flags(old_flags) >= 0;
-		refs = lru_get_refs_flags(old_flags);
-		if (has_gen || lru_gen_enabled()) {
-			if (refs)
-				break;
-		} else if (refs & LRU_REFS_REFERENCED) {
+		if (old_flags & BIT(PG_referenced))
 			break;
+		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
+			if (old_flags & LRU_REFS_FLAGS)
+				break;
 		}
-		new_flags = old_flags;
-		lru_set_refs_flags(&new_flags, refs | LRU_REFS_REFERENCED);
+		new_flags = old_flags | BIT(PG_referenced);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
--- a/mm/madvise.c~b
+++ a/mm/madvise.c
@@ -380,7 +380,7 @@ static void madvise_cold_prep_folio(stru
 	if (!lru_gen_enabled()) {
 		folio_clear_lru_refs(folio);
 		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+			__folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
 	} else {
 		folio_test_clear_young(folio);
 	}
--- a/mm/vmscan.c~b
+++ a/mm/vmscan.c
@@ -1004,7 +1004,7 @@ bool folio_reset_lru_refs(struct folio *
 		reset = (gen != lru_gen_from_seq(seq));
 		if (lru_refs_is_active(refs)) {
 			enum zone_type zone = folio_zonenum(folio);
-			enum lru_list lru = type * LRU_FILE;
+			enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 			__update_lru_size_lockless(lruvec, lru + LRU_ACTIVE,
 						   zone, -nr_pages);
_


