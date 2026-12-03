Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C7AA606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiSL91oP
Received: by kanga.kvack.org (Postfix)
	id D63FA6B05D7; Thu,  3 Dec 2026 12:03:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9F056B05DA; Thu,  3 Dec 2026 12:03:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF0D66B05D8; Thu,  3 Dec 2026 12:03:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1B0FB6B05D6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:52 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 91D0C1407FE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:51 +0000 (UTC)
X-FDA: 85503293862.08.94D5263
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3A5C71C0017
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:49 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KiSL91oP;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317429;
	b=ogVTwVisFEzs2BdX6doIRxJY3DGkUrnV7nYlFxxVU8AdugCI568/OqXqYXSpD9GssfNYJo
	mdZ/t3EuCqX9q6vgA5Z0MU98PvOwNYuhb/ffJiwZmOnoceocVCr07WHfPLekIYUXs6nURH
	B36hN8b+ymmG5xbRFpVLQQhAW5JxSvY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317429;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	b=RC1iD7iAnQBEErElXvH1gF4K8vMuF7NxOQ50rWcB0ZklWLHgm89odJ0L6FDDQcisbFGFcC
	CFz8saoNpov24BtEkjIt7r8IFoWL+O0CCgqBHtInIXnYnT4YGvA9Wf6MieedCHEdb4BFDY
	w2sr60agZW9NmEbAX2FWMSDGLAXBNm0=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KiSL91oP;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86C90455BF;
	Thu,  3 Dec 2026 17:03:48 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317428;
	b=uYXEfanwcb4a79+rE1fZA4Zta7I0bBZmcoy4rs8Ol5m0PiDkrpSDqofvOKGZDRxf5KXz
	 0Khrwy3f9CWA4C9BcpwnEzCzM3q/+1RHzpIMQlsgB4n4NFvjdzLJpCnc0xrHpgdmtG079
	 AOhnJaPRsIQsxD7d/FNWVnbZVNW3iomYCbJeISrSTWGCC3a9nYntXwj/QHdo/rGdMlEod
	 aKwzg/FJE/RrZOqdDn/ZQGX6Jn4CtiL+Eq+8Si3LlD7WHihih89eSiAtonkmXVXxIWG9q
	 ueGPxaVRFB/oeAQX0pB5+Co16UsOb179BR7b3nkLPKg1Ld0acb/liCaGVuc/G7NA0AA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	b=KntAZDgPbJCL5f3uziuG8A8zBRi6JILufAKzmZVmAGyElTUzfj9c55DOXjjqJlrARnJm
	 p5puIPwnu8S4CVTq8UU4ASuKRILKSD3oqpj1NWQmW+Ww1anzO/eNPllGAIoT3QFD6Xrq/
	 OCbVFa5xoYAs9Z5GhZblt+v9Ad6oRVmT5Ly7k8H1uB7m0Mq1KYXDAoaTeTxAykHPBxyUv
	 uS6zDOUWOTGWt67XkmFRNKUlISn60KdqW01VO/k596YZco4pLjr8PRnVNyJrO4il3qnSB
	 vsiRwSTrxe/st6V31RPeIoF5Q7NnAzAJzruprCF1kImLliL/ACPIkjav6sCIHpkjMQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C5151F00A1A;
	Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317428;
	bh=/YThi6t3/6TEgfYGoPFisXrOqRjurRjWFoGiDzLqRCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KiSL91oPQCCjQ0nUufxOeVrJUfz0Z/VmGvlcE2ALEaq/s0KSSeigrgWrTZZxXq25P
	 +g2X9KgTSwH0HsalVBtcFQKUFapo2XP/7S+MX1RXMkT+yy5LE+Qm+0w2q7bFs+1u9Z
	 Uk9lFgY2HTuW8z942szkdRqW/yS/sukDwfvZrWXgXCsJYLZPK848xRbl9Se3LRNiw1
	 pPRo5zEkvezkr0177vAHfhrE6WT1YSWoOfUfdenDVdeF+4ADxXtoLL11b2q1skgQuo
	 OheThplnNpV+GCfu7gEmvsRkcpp9ZqNsTqtPMGBTw+TQX1dgDdQuyD2R3rQQTBw0xg
	 9wBZRTbXIqIqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 483E54FA83;
	Thu,  3 Dec 2026 17:02:53 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:50 +0800
Subject: [PATCH v8 19/19] mm/mglru: make folio_inc_lru_refs lruvec lockless
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-19-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=8762;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=B6cfyKHpHRtxbghC1y18NMl8/bjdbkbGO+Yh1HGc54s=;
 b=QRjTqe8aaxx0PRf/itWHSlpPih+DuC/yLUJU394WAosb7IEZGBV2ZM/FfQYt/tZdxDyK/0LS/
 OTEzCw79wXVAkWqePC27NuNzfShPU61voQExHvB41rBtuM/j5Th2Xu0
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 3A5C71C0017
X-Stat-Signature: sm9dn4ajgyff1a891soakid7innwhgka
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796317429-413328
X-HE-Meta: U2FsdGVkX19DSyQgO243AzhiAkSaJzUUpCxoe/W8TveRlTvtsklGajnZZHUaIAC9pj3kYJHl6dranCay0+tGZUviMc/pkO3k3xawBackoRToGt+L0rSeueGFWZnG/LOUexmmFYDUlMOFmzmf1WwM5oYXKinpcIeToBgZzEZ1CK1KgWjr8F7bF1tu7VRAc1ayjOK/ZHEIO+BpMjBTjh29BhH+n+sHs9c4OeX5cNahttYMv76eLi0gs+A8ICnSYyQcwpY1a7LeAXIP1f7GSy4zVWssOkl7yzNujeEdj6HQM/3XSs7N/vr5uRgviw1J7sa4D7tq7t4RZ/wvcB1R8fM05Z5zr7lJEagEdhKZro7Qf3K25lqZMbrWPX5te38jdKpXwAEk84FgCXfYoRygBH6NR/rk3q5K0AByx3C010qj+SZfPTxDu00QsqDG8gz+8nQAb/XIeW9LXZU62A7HU7uHWYuycudUnvmHbskqkvBCwBi/6dTPwt7yQ9J73WSv4cMYq7/eSj2Y0R166lD3yGGk1APxao328O+47ecbhIaB8wOiyYwKtCaGU0PEAyN8UHXJNftzg/h8CIrklHGzoOYIURZq8DDr0SShgHLo+ir32FKaD+jq4RgEUqG7aTihHpBoEL5D2nKRLowkzGkgH4A83fi0jVKidN2kB0qTgaLnIW3cxOZjdQfD8a6nyF0y/vv13ipw7mhvamT6dy7G4jS6pgS26XnaULt3Oyr1kQ3oLbK6eCvq1oLpX8ldq1PH0G+ih6ILJsVhJKzxoNkrl8hirqxQP81fUH57ZwzCI16n0Re7A7uc/mGgjgZl+G3mjpqPVDQks+VPRRiwdK9nHjMoc0bWzjpvfxtyDsk7PuDtBrA6Q6DJzq5DeT/mr0GaDpMPr6QluYJb7Izi34uCyJop58uXj+Kdnuqp1aVXfD11stl4R3BuJ9QjzG+GvTyXxQcLMEjTSEIVsr4wc99I40V
 FNFjbrQf
 Eaca6zBaR8N5Z06gPhmZXjwlGxcGUyxmwMvK5kZYaZBS421UzSCpENToDDSklA6kZbu3UZCic8gsvikH8avF6N72YCU7r0+hQVHqDm8Gnd82rECq6ZXyEMeinFCQ4kJsqhPXCqnx6jQPhg3kTQ6dTb0qn5qkM7EtFOgHNZGKBQWu5I9Sut6gDU0jJo8Ggoe4yoQkdum3emn+CPww1bSFVU16gMMF8zT0cc4BqeLfhB64Au3WRAqu6+CZk8Ac/0APb5g++9eLoxtdOnGcosTZuEqWInGLigxGuhhLuwxnVnhGgY/F2j3gwb7OBm6f61pGE7LJMK613TS0z4A2Kj3cdkiAE/CTcTK9+zciec8i/AFB0cD8vIJGnpVPPCVTjYjowv57+jz8FQewyMxOyGOCpSv4Sik0q6q+klMhw1LqBJia79XZEFZ+6UUXmnse1rR7J4FTQoKCHf1rshd6wYQTpPZr94O79OhwzNy1q/IC+KJl9K1cyGBEXWwu0maXBrsfy78uoqbmNE2FLCECT99KMdCjjmSLzowoCv+clk6+Nl1whPthl2b91xbos1LfYk1xFzyn5OOdFzI9s2Hnzb7qkYDmRCCKmGDMoG6YqrNvOf3J8KY95Yip3ywYaB7aya2SuTO5qSzF61oSi/dYlPi75f3USwq6L+ZLNZnq8ieA28yLeJ7Ji31JfSdfuErWGykDelErdqvfMAQJhYC68xmSRPRfj1Eyh1HYEinvlW224uS2prGU44HH6kqJWznpr0xiSFzDNcx96C0VJENqPRvkamXpRoqJovcbHGGTRmUSTWqcdllkVMZJ/83P/qxZvR56w3GD1k8m8G24JkjDgWz/oPTwr2fsjOKoFoZdjjTrNG75hzTs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The lruvec spinlock in folio_inc_lru_refs was only taken to keep
concurrent aging from corrupting the size counters.  This is no
longer needed: the per-generation counters are atomic, and the
active/inactive ABI counters are updated per folio and linearized by
the CAS on the folio flags, so concurrent aging can no longer corrupt
them.  The same argument is what lets folio_reset_lru_refs() update
the counters without the lruvec lock.

Use folio_lruvec_live_get()/folio_lruvec_live_put() to hold the RCU
read lock around the lruvec lookup, drop the spinlock entirely, and
update the active/inactive counters with __update_lru_size_lockless(),
like folio_reset_lru_refs().

Without the lock, aging can advance max_seq while a promotion is in
flight.  Generations are indexed by seq % MAX_NR_GENS, so the folio
flags can return to the value read earlier and the cmpxchg succeeds
with a target gen computed from a stale max_seq.  Recheck max_seq after
a gen-changing cmpxchg: if it moved, account the committed update and
retry with LRU_REF_FORCE, which promotes the folio to the newest gen.
The retry may count the access twice, which is acceptable and avoids
folio_activate(), whose LRU lock causes latency jitter.  smp_rmb()
orders the flags read, including the one returned by a failed
cmpxchg(), before the max_seq read.

Also simplify the post-CAS accounting guards: gen is only assigned
non-negative values after the old_gen < 0 early exit, so gen != old_gen
implies gen >= 0, and lru_gen_update_size() needs no explicit guard.
The active/inactive ABI update keeps its gen >= 0 check because an
off-LRU folio has no lruvec to update.

Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++-----
 include/linux/mmzone.h    |  3 ++-
 mm/vmscan.c               | 63 ++++++++++++++++++++++++++++-------------------
 3 files changed, 46 insertions(+), 32 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index e198456e0607..fcedcb41ff8c 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -358,10 +358,9 @@ static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 	       gen == lru_gen_from_seq(min_seq + 1);
 }
 
-static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *folio,
-				       int old_gen, int new_gen)
+static inline void lru_gen_update_size(struct lruvec *lruvec, int type,
+				       struct folio *folio, int old_gen, int new_gen)
 {
-	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
@@ -443,7 +442,7 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	/* use the refs from the atomic snapshot to avoid raced update */
 	refs = lru_get_refs_flags(flags);
 
-	lru_gen_update_size(lruvec, folio, -1, gen);
+	lru_gen_update_size(lruvec, type, folio, -1, gen);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, delta);
@@ -462,9 +461,10 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	unsigned long flags = READ_ONCE(*folio_flags(folio, 0)), new_flags;
 	unsigned int refs;
 	int gen;
+	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 	if (lru_get_gen_flags(flags) < 0)
 		return false;
@@ -485,7 +485,7 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 			new_flags |= BIT(PG_active);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &flags, new_flags));
 
-	lru_gen_update_size(lruvec, folio, gen, -1);
+	lru_gen_update_size(lruvec, type, folio, gen, -1);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, -delta);
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 42afb5375c27..14c58bbd1606 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -540,9 +540,10 @@ enum lruvec_flags {
 #define LRU_TIER_MIN		0U
 #define LRU_TIER_MAX		(MAX_NR_TIERS - 1)
 
-/* Access source flags for folio_inc_lru_refs() */
+/* Flags for folio_inc_lru_refs() */
 #define LRU_REF_MAPPED		0x1U
 #define LRU_REF_EXEC		0x2U
+#define LRU_REF_FORCE		0x4U
 
 #define LRU_REFS_REFERENCED	0x1
 #define LRU_REFS_WORKINGSET	0x2
diff --git a/mm/vmscan.c b/mm/vmscan.c
index f30c80c738ca..8d365f80f43e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -876,38 +876,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	long nr_pages = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen;
 	struct lruvec *lruvec = NULL;
+	bool aged = false;
 
+retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		new_flags = old_flags;
 		old_gen = lru_get_gen_flags(old_flags);
 		old_refs = lru_get_refs_flags(old_flags);
-		file = folio_flags_is_file_lru(&old_flags);
 		refs = old_refs + 1;
 		gen = old_gen;
+		file = folio_flags_is_file_lru(&old_flags);
 		if (old_gen < 0)
 			goto out;
-		/*
-		 * Lock the lruvec if the folio is on-list. We are already
-		 * doing lazy promotion so in theory we don't need this,
-		 * but for now, concurrent aging would still corrupt the
-		 * size counters.  This is a temporary limitation and
-		 * will be lifted very soon, so the lock here is not a
-		 * performance concern.
-		 */
 		if (!lruvec) {
 			lruvec = folio_lruvec_live_get(folio);
-			spin_lock_irq(&lruvec->lru_lock);
 			lrugen = &lruvec->lrugen;
 		}
+		/*
+		 * Read the flags before max_seq, paired with the store of a
+		 * gen, which samples max_seq first.
+		 */
+		smp_rmb();
 		max_seq = READ_ONCE(lrugen->max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
 		if (old_gen == max_gen)
 			goto out;
-
-		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
-			/* Promote second page table access or executable */
-			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
+		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC | LRU_REF_FORCE)) {
+			if (lru_refs_is_workingset(refs) ||
+			    flags & (LRU_REF_EXEC | LRU_REF_FORCE))
 				gen = max_gen;
 			/* First access only defers eviction of an old generation */
 			else if (lru_gen_is_old(lruvec, file, old_gen))
@@ -932,20 +929,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
-	if (gen != old_gen)
-		lru_gen_update_size(lruvec, folio, old_gen, gen);
-	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && old_gen >= 0) {
+	if (gen != old_gen) {
+		/*
+		 * Gen-index reuse can fool cmpxchg(). Retry locklessly, accepting
+		 * an extra reference to avoid folio_activate() latency.
+		 */
+		if (unlikely(READ_ONCE(lrugen->max_seq) != max_seq)) {
+			flags = LRU_REF_FORCE;
+			aged = true;
+		}
+		lru_gen_update_size(lruvec, file, folio, old_gen, gen);
+	}
+
+	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && gen >= 0) {
 		enum lru_list lru = file * LRU_INACTIVE_FILE;
+		enum zone_type zone = folio_zonenum(folio);
 
-		__update_lru_size(lruvec, lru + lru_refs_is_active(old_refs),
-				  folio_zonenum(folio), -nr_pages);
-		__update_lru_size(lruvec, lru + lru_refs_is_active(refs),
-				  folio_zonenum(folio), nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(old_refs),
+					   zone, -nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(refs),
+					   zone, nr_pages);
 	}
-	if (lruvec) {
-		spin_unlock_irq(&lruvec->lru_lock);
-		folio_lruvec_live_put(lruvec);
+	if (aged) {
+		aged = false;
+		goto retry;
 	}
+	if (lruvec)
+		folio_lruvec_live_put(lruvec);
 }
 
 /**
@@ -3595,12 +3607,13 @@ static int __folio_inc_gen(struct lruvec *lruvec, struct folio *folio,
 /* protect pages selected by the tier PID controller */
 static int folio_inc_gen(struct lruvec *lruvec, struct folio *folio, int old_gen)
 {
+	int type = folio_is_file_lru(folio);
 	int new_gen;
 	bool gen_increased;
 
 	new_gen = __folio_inc_gen(lruvec, folio, old_gen, &gen_increased);
 	if (gen_increased)
-		lru_gen_update_size(lruvec, folio, old_gen, new_gen);
+		lru_gen_update_size(lruvec, type, folio, old_gen, new_gen);
 
 	return new_gen;
 }

-- 
2.56.1



