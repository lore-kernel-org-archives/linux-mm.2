Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44906606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl9kglF/
Received: by kanga.kvack.org (Postfix)
	id 640386B05BA; Tue,  8 Dec 2026 15:24:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C8C36B05BD; Tue,  8 Dec 2026 15:24:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3586F6B05BB; Tue,  8 Dec 2026 15:24:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 02A1E6B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 853BB1601F6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:51 +0000 (UTC)
X-FDA: 85521944382.07.27493C9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6FA4F140002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:49 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bl9kglF/";
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf23.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761489;
	b=K1s5t09Zx6lh2p6VrYE/l9U63X/FazicyfcQDFygvziXkP4D+zb3kH3+1bAtEYUoeF9xgG
	Jf0nSdoXu7CYf80IwJSaF5ycM+O/BhxJXVVtK0nK8uTgMvHi10dEaW1L9CP+DnIIKNUrgY
	QBt34PUut8MFTFTc3+rY4bhXegeASlM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761489;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nqa8hyGanV8m8vzRiqazR7VqNGSaDcvl392jo8AFqug=;
	b=QttNY7aTzuSX/q5lfHxPVN/10yf4Kkk37l95GtwBsKnymThQPqL2WGd1s6qJZkigKw/3YS
	PHc2+SR4LMS9ONAY9p0sMf0wa05QxXQgdJM3M5kiR++xUd6BXhixwxTrMm9mpvPpAipl7K
	AwJP5AzC+MVcMIEez+2XAIcwQLfnHL0=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bl9kglF/";
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf23.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5D7162788;
	Tue,  8 Dec 2026 20:24:48 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761488;
	b=QoqAcv2kN0m6LAbsjN1635y0zgZFq9giWzJV++AUDECRGMDnHNq1mgCS2SCzWy4QNkX+
	 dSo47BMGjPBmHcyy7WU9S8T320g6nvsdNbmY9zBeUwTng1p7RnUbneXYpD/cyiZpfk0Wo
	 /H6IqdMje96s7gZV81bdmQzXT7AIspR0F8CXIBrKWDxIjmStJ8fFfGE2jB/yfsklEddvj
	 nTcI1syqj0g4jjzZwQlmpktc/4n3VPaegBGoGJiwcemovuRDqHl/iZ0dPagFhx3+gb38k
	 HZCwHuQ9WVxOxMZwQzKojUze/bvVafxWE1lel9CxiH6b3/T0LDdVPTwWUUoa6256IdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Nqa8hyGanV8m8vzRiqazR7VqNGSaDcvl392jo8AFqug=;
	b=LhZfJ58ReYuj8yapPo8zIA9us/Tg9RmGv39En0ipWRZo0GAEe8YINjhDPJSiyT2G5eVb
	 JZ1VoUPnQzGkWBEjlGUH66mhJ/2DUAIrGkR0eNFS7gD9qnODy4/7F7GX6CoK/WMSCN46+
	 vstV+Frh2QfqDpzYcRrBCF0KONuuy1fAmL17umpIrDWP+BlbtvERl1GJLBMq5cYKpIa5K
	 0a0yOKQwEERomw3IK5AVSlJwrdxZT2b26JJkqWme8SOqDOyZM0VKnvu463euE/52hA/KA
	 zCxyg+AeVwyj29G9UW5tVit9aBKe5TBm10JnNooimFUERyywmvWJLL3DZGSzCY+oCKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18CD31F00A1B;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761488;
	bh=Nqa8hyGanV8m8vzRiqazR7VqNGSaDcvl392jo8AFqug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bl9kglF/8/gj+N+mEUl0UXoA1OFHkZE0lgl3Op2fvYDtmA1eV8rtznbznbHYfXsaK
	 GpjgtDMoxo3RsXyzGFwkqlxVYAI8enSdOwHAe9s+d6VhfWTgXpYn1iGVFRi/bvhza4
	 y8lyiKeGa/xfmcjswXhgI5CFLoxH2tqXyYC6Rgvpm8rXY/qdNUmdJZDyYJUhl2a8Gh
	 tb0Ewwh+NTvFRoJS+ZzcSCCsZ9XQgnpvrMYphNDpNjxyDc+GMAXKhUCweRfc04nYfa
	 454YrUZeKzaOJnFS/kv5gbCsvzbFAmn5BvsuXSzRGcrXe4Zn9ujyO6tls3TO4RKoCM
	 kRzmyt7nMTEDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7FE85156B;
	Tue,  8 Dec 2026 20:24:39 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:39 +0800
Subject: [PATCH v9 09/19] mm/mglru: move add/del LRU size accounting out of
 lru_gen_update_size()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-9-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=3547;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=eADr8BkWxCsM1r4n3tQSVnxRIlExUOfNQPgEnd7pdIE=;
 b=go3y3Dxu0UOT6Sc+mXZq/MofDcFR2liBSKf7JI0kFhB0MUQOKTiPbbzKmbsCSnEmZJNJtGdkZ
 KdQWIbx0M6oB/8kJ4LdWkK2k+cEtaRyQFS5zJ/FfFtst41ouRE/C9Lg
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 6FA4F140002
X-Rspamd-Server: rspam03
X-Stat-Signature: dm7uhzk9bc3ipfbrak7pe5u614w8tun4
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761489-501539
X-HE-Meta: U2FsdGVkX19M7Galfd/moDbYPjzA4MtI2Ju6VOnTVn+QPiQNkDg3dHGOUiHTkO/hOzG/NHbxcoNyaSIP44NO872VtBqa8OYyDEvn+wumotDBrtmE5w5IqMMX7Rc4Rma+1S6d8LcryBvUOJ4LQd32aOvXN/PvDAYfwcKR55WrUAq4N040X2WscdijsxOSARbFVmBhmOAD1AjGcdFYPDolM/6H8YkoolikB4Q4UHuoCFaoVCMCKxlxr7Z81WkntNboj6ENfiVUvS8eNviEDfdTqFjTWTvB56vl10WmMsLSZHfWVMhTH/pIIWCPWqt3XN7kgPcRBOiOKC72L5XoZ9EsL+/CaBTp2AAp7aEnHlAo5C2PJ93jHG/wQ+R15vURtAfUldxQ5/YCxPP963gjR589Q4zuo7y744+AMMuEEB/8DzgigdjHCykUINmvKkjhGF1wVjgXUq65pf7KZaKsF7nG8RhCR4KzocHEmVbsMRKTgzTEHTO6Q9IF8r/RFrmU+4V0+2iHe5rhg/2KNZKusHV3uWZy3ATx/Zs9LJW5e6OaC8eU4VUN9XtM/E3rFp8hj/dNGixbO58Q7VkJl7YNV30TpfjLq8AS4FV9d5bE9hr9XbYEH7FAdRKZySNq878jJtxbI59Z1tw3wE04OpTIiFb5lyZ6QRAbDSiqyLQfBBvyJZ6oZxvOfxiVzoI83KD8CQp0CEuGSdYyEaxYAJ+n1/PGYMHemQ/fwu4+iN55w0Xo6+qJf7sHIAWKF58TR+KZgHuMFKu/pFLmVSjtPLeI+x3ql6i5s4MNQ7lq/U1mc9wNFwHMloBaCRUsWd0bMYlGMTXQE+IQhieZxS+VGlgawZlI0J2kR91eb6cWDW9OPMrIc70HcK5ZCugmlyiOIllSfKODBe7O/t0TX2UcqiCv6kAGwA9O9zXtWMk/ZUmky4etdQ1YxsemhE//7jmlcMaA7T0TdKg8M5iwI4BO5HFUXCu
 xEs5fxmH
 YZ9xt160tlDEI2FW4KoG4frFMmDnADFoooenAAIWldnCJ68j3FNhhpGrkFZW0VbSR+2fYCcPthIw9JtJoP8oG5zQk7DKcs5K4Rs2fenUmrCbcTOF9sNG8nyeIlk9gH3J3iUcEp10Cx9w2EnwDsQZ1n3qGJqdkheIIkLi3jZVc4VCM32WOen1bhNFqInoXpBWctoZQZai5AYRK5VHd994RrojBGuTDY/TF4qWcLrVqHlTlunC8yvKp/1o8Gp//5GtXfN+3ac97PkJAFQFSPEaH5X6sdwK5GU3h4hO0g415JrVx0dWF3ldYJo289pENx8XfQPxGuvygBSwsVE5i0hbAFw62E5aWsDFarOrK/icA56G+KeFsgNcoqlEwfUSF3ZYyjBCLqHw1WxWccZUuubhBV7T7ujRIvfM++EyYLz0GXVSBxM2btnTEGKVSSz5/IqlAPnFv/viEMyZUZikHx22toZS05r4l/fJWpDEDfkj7Fchnkvy/zWgaen6Pzge6nGKV0UQ/jmtIWbgtZDhyUsQwD351um7SSRnzzAHcbMKVYU3xMN1Q91NKUhY8bHvyWW6QtvFwOUOPEISHFQC6GqVb6RXnhgfeoIFEef41XoAmaOeZorm4ECT19EShKy5eDSfBQ8kV2rV3ZPTNglDKCqOiFLnaLjKV8MTASoiOQPIDO0Vu4ajgk8NgJ89ydPmBeryxCqf0Tc3pKTIphXFdfXUumnlbyL5eW5r9sGUWmIe3hYg4mL2qTNoe+z5UfO166SRljwlJMVa+VzU/AiT0ChzVbp9LeVRxgft0XAvzSEBHk/ThljyEhOqm4dRs4LXEyP0UL8HDphcy3+4OUdndMFrqKUSdGw7D6xGnRaKNAPNm+mNhWQav+DhJ5DNB6ekwzK9QpUFteY7d20v6Sc+Mf/wyx+PZXR6lhR6YbP+r5FcWk0OwfAw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Pure code shuffle, no behavior change.  lru_gen_update_size() now only
updates the per-generation counters plus the promotion move; the
addition and deletion active/inactive accounting move to
lru_gen_add_folio() and lru_gen_del_folio(), which know the generation
and can apply the active-window test directly.

This prepares for counting the active/inactive LRU size from the folio
LRU refs, and for folio_inc_lru_refs() promoting folios without the
LRU lock.

The unevictable case is untouched: unevictable folios never enter
lru_gen_add_folio() and keep being accounted by lruvec_add_folio() as
before.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 0f43507fa6d0..407ece24fa22 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -344,21 +344,9 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 	if (new_gen >= 0)
 		atomic_long_add(delta, &lrugen->nr_pages[new_gen][type][zone]);
 
-	/* addition */
-	if (old_gen < 0) {
-		if (lru_gen_is_active(lruvec, new_gen))
-			lru += LRU_ACTIVE;
-		__update_lru_size(lruvec, lru, zone, delta);
+	/* return now if not a promotion */
+	if (old_gen < 0 || new_gen < 0)
 		return;
-	}
-
-	/* deletion */
-	if (new_gen < 0) {
-		if (lru_gen_is_active(lruvec, old_gen))
-			lru += LRU_ACTIVE;
-		__update_lru_size(lruvec, lru, zone, -delta);
-		return;
-	}
 
 	/* promotion */
 	if (!lru_gen_is_active(lruvec, old_gen) && lru_gen_is_active(lruvec, new_gen)) {
@@ -416,6 +404,8 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	int gen = folio_lru_gen(folio);
 	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
+	int delta = folio_nr_pages(folio);
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
 	BUILD_BUG_ON(BIT(LRU_GEN_WIDTH - 1) != MAX_NR_GENS);
@@ -433,6 +423,10 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	set_mask_bits(folio_flags(folio, 0), LRU_GEN_MASK | BIT(PG_active), flags);
 
 	lru_gen_update_size(lruvec, folio, -1, gen);
+	if (lru_gen_is_active(lruvec, gen))
+		lru += LRU_ACTIVE;
+	__update_lru_size(lruvec, lru, zone, delta);
+
 	/* for folio_rotate_reclaimable() */
 	if (tail)
 		list_add_tail(&folio->lru, &lrugen->folios[gen][type][zone]);
@@ -446,6 +440,9 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 {
 	unsigned long flags;
 	int gen = folio_lru_gen(folio);
+	int zone = folio_zonenum(folio);
+	int delta = folio_nr_pages(folio);
+	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
 
 	if (gen < 0)
 		return false;
@@ -459,6 +456,9 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	gen = ((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF) - 1;
 
 	lru_gen_update_size(lruvec, folio, gen, -1);
+	if (lru_gen_is_active(lruvec, gen))
+		lru += LRU_ACTIVE;
+	__update_lru_size(lruvec, lru, zone, -delta);
 	list_del(&folio->lru);
 
 	return true;

-- 
2.56.1



