Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51377606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA+A7KXE
Received: by kanga.kvack.org (Postfix)
	id E076B6B05BD; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D91F16B05BF; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6D746B05BD; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 802D76B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 04C45401E6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:52 +0000 (UTC)
X-FDA: 85521944466.03.27F5D93
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id E8EE340010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bA+A7KXE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761491;
	b=5svoMg5ZXe8VMrcPue7/5uM5iuSYPP0EBNLQ7qbNpUvATrE/WRwtQpC36oqN2bhV2u+ewR
	79mZkOIypkOqiv+u9YivLdYF7aXk8TUSFK7nEw6fim03QUfi6OTAQkYqJuIhSe+DkhH1ni
	bpHBsLKwGody/fWUKTFUxs5+1zE0L8U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761491;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	b=hevBQdl0OzAViLFS8L5pNg99ZTf9I9fbErgW4hBSQPtu9jdi52l4JA/+1zt9exuXdfKjol
	o7FXHEniNgBTYafuTlP74vMrPL/Y28DhmozjUoniBpYx5M/NsSk6RrUf3VbVNy1Q3jk1BM
	Br7Swi7r8e8VEX3fAyxw3M6M9LZwQqs=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bA+A7KXE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97F39627B0;
	Tue,  8 Dec 2026 20:24:50 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761490;
	b=OgHi55Gs1rHkyMPgn+tDgMiNiX3eD1usvwzUbX0x0vv62gsZgxuf0SPUKWfEj5055j61
	 AOa0Mim1FHWCVEX29v7Q2G3RstvOk3V66OVlu+3CTuJdvPNq3lMnnhNqmypHXn1LmuzPY
	 zW041oSVhBgVaSQEQxtyOpjFc6SZWhB8vPPJCCAoHDHRGM8bTvRgkvIgy/taEY2ERYh0E
	 xhYmVKxIiHAOppMLcZkVyOpCEyX68xBcfeu19qmzAOZc6YyE0AFdUTf2iz7EaFZlzeqBp
	 W+ONcvjBhNoicW0CeOFyPfeyePWdXhMQ2WE3QHuKZX4QqaPROL/1iS4FINX5GxQyf9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	b=vhF+ljQnoQMOY4Y27yvfkBAq2DDtb9bOp++a0oEi9NjA61MVI3vJSHZ0dySJCqfBskWk
	 0yrAyfyADTBAhtY5TXV/RhRIo6LHtpSvV7x3FktUOWhz4S3PWpZntPHcoK0nMAoyzNbjl
	 KwnlMtk4h+HPHkZbyChQTkPeVksbF52e1jBN/dhN5L7utvh0ECppes2ff7b4nrcKvfKhM
	 2xPNWroer9o0LGTSNS7MiUKtHU6an1/Tlp6qe1eQV+onMr8BiADK2EOJbplKmT8m+kp5i
	 noI7rgS5kXvj3p3Bvb4UHBU11vem/dE1Q1/70ZCrFi7iOXxDyzgqNrvfFTp6/JNbGSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAE1C1F00A1F;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761490;
	bh=5YPbol5Djy38fr/YvBWZs2nB0+9dYe6G958JQT/lBmU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bA+A7KXEgUwGmKxiXoOGqcNLQADAcCK9JqVp8BGZxhnSZhR7qCKwfM9I6IMVM8MQR
	 Vuzo75DDaQhaKLDzKQBbkORH7h1WRLfR5gL0YD1ApC7ZMISfqdkXHet4fxy0jzKb67
	 A0gfJ3sSHdPwaM5OQp01MBS4zzM1YqSY6fU1CGdMEC3eDUlv/n1Y+CQQ1v28WTntrY
	 P9g9xK062eXYW7HdTbjyh/IlN8Ixvru8WqLa9/95mcFk9aBOZDc9CvXfjm5+XSIgga
	 Re4tuieIXhyexaoBxL9T0l2SSRoz2qn+bhjHc+cwi25o3EwTX/EQEqYbF+r7vxC5TY
	 J4+YFSZtlFGWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E92951577;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:42 +0800
Subject: [PATCH v9 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=1249;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=JCVKYHgYCgfJ0ZBrHWk1aUWpcVlYTfDqdfVNPXPgeik=;
 b=0ZNXxWCN9qtbMg9V1lELZFHPO3/U5sxOokKclPimYfcbpMZ4iDMjtm+JvQ+SrQyKKDNiL1H2X
 WVpg3bduVbuDP5wSOiojU1GkQSazcowOiyhS1n6Vpw3fACt17TsDHxk
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5y3o5c68bfz7149yaukittq1d4su9pqz
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E8EE340010
X-HE-Tag: 1796761490-228939
X-HE-Meta: U2FsdGVkX18B7eNoXLXcB66aDGUnrNtxKgWUQ7iD7Y/1I1rn7WEiqDUYi7T8nno5NsmRdMtP5RlYmQGpXQqvTS/Otk/GUwHgMK9/L4KxuE/TqsA1lJ9fryGAVn58e6aqLWlr8SgQ/zo0u+mQQSaLJ68odfpFoMU2cTyQrewMkcQDl9JmTiETyBoNRIOqa6RFQUZzUlSreIO+IZJoht4Don/SsaIh9esiPSO0IjZ/zacK4Uu0trvH8Isl8JGtCDyDuMiyQM15RI1W897+u3m2AzTJ0MQHlsN3REoGWdPNXKzUanMgd2keMCHudR9UFWrct25dZcNKoYDDD8z8BqiFMMUy09L/WrJwDeo4fRgya92NZT28fGbGRxNkR6UQRFYjX1wJlxufpSE4F1OG/pRajzH1ZL99t5jF9JnXiuWcqbCS3V/sVnp8hdHIH/4bLKiYsb9YrMm6taf+1mYyr1U5rAojyxpYvutoAKIuE1kNevAXrVsuSH9dm/AElBqeteUz4efxihuyLGd+ta7/Kbs4QdSMexJ7XW09r6fkCE/i2H7LPwJqVRwujgenFZbBIrNBgcJkk9LkT1GKYGQs1+GGH/MWoAH5DYOTRGWc/RiZc8IPyMClVlVLVXcM3oo+PTWgNnUDc9ivsg4lj6J4JHsNpVa6cDZI3fCnhhVKp/fsLtTegRMnvbzj/3aTMTZ6WahxU3MWKr0jZuE8jnVoPuZiMH0u53Yr8EEEp/CYEaUaQQuqN7afkNk/Vy2POc44PGaGH7Ca3vfNeTXXi7tGKNAm9B6ZpHSTtbRGwD7Yu8wnhgmzozGNpg56Blzy3t0AI+tAhr0jkNRRw8vrUc/Js+ay4iuTJrUgPPg5X40AxG55fHdDBvHeEmSYcg1KSsqO440MRSTfwfUzn5rjmb2kXt7TrKqzpvP+IKMGlwTkrUnzM1bKotyHxX9PENeVDX4v7qwQhQVtODDIou9bN9+jjck
 5jbLpNXN
 IE9jPgbvoMOvyPNgcEKU6XEQcwvU87ANrXLrLH7cbv6CSKCqZe6MvZqhWRLJqv+SlzZ2qKdI+eEdbj8ymWMnyJJM4aGIF7BeO9GyekT3ydigSq5Uv+/Jg6DMJoJjOORdxUNidqpJhhtWNKjHI0mv5iMLn3D1cyT2oCJnMgZM0OKuIGCtaGlCVU6gQ5Fs/vK4PGQRynbYfBxiwLeW3OfVxUTEYGUqS/FYi7BDQSRLjMbqcJK6atmwwlIjQPOgjwXHuXwXLR+sz73iLHf5NgxWO1Mv9U2u0TjtamHz/kyUU6wGWisrWwq+YGU+9OOmUQcjU6kTba+nnwCF1j09dEUD21MvDTXH6pQ63vm9KKkFLC/zem9nZxuWoJToQcxqqabXmkZgGuAjz8N1n6VpbD1UHhkFUEMEnDtC2oURnzTBU9lR0iPqMiRJEKFZj6ufOpx/4JfyS1nVwqSmRRgOgdRGPivsB1NQrPM+8T2Ns3hsYYwa9Q+dEKsYnhNLv7Mwmb0B+M+NzrmOwSgbLFFTJi9Xle4DDW26h6is1TAOk0+scniki/l192FUwRaeg4Yb+VwfcybGpoYcxX1w/9vBjpnW7C+jxUYI51B5QPcwtIvV+srNbyCZdGdT4Lc8xXGOxCfuWXWZjMYcf4q8aRH4YdR4y7iCNvAVgcyHJYEKpm1Ao+4Fnw/pZZCQAIvZNmGHvK87Sm5qswSktTrCiO6iCKceYZ50OivVPpFxe+iMewaQKX/IORWN+HKKqjTe95xS4HG4QHQaoKTPFgeNB2ZDtczKknAJiyqu8eYkWfvae3ewzn2qajcmvq1dqaYaR4yYygsSEIt49rnUpK0qaRcm0exHfVULIUBAX+NqTsMWJ6empMf3rss0vToYq1AXFiV4Gn989+TG8DtFKKfDwyH4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
corrupts the folio's refs count. That flag is now
bit 0 of the count (LRU_REFS_FLAGS).

Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
also clears PG_young.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/damon/paddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 550170c21d43..d392c83fb5ac 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -293,8 +293,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
+		/* The region is cold, better drop the hotness info. */
+		folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		if (folio_test_unevictable(folio))

-- 
2.56.1



