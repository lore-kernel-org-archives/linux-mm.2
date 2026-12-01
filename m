Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFFFB606A6B1
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzFPzp1w
Received: by kanga.kvack.org (Postfix)
	id D4D2E6B0651; Tue,  1 Dec 2026 15:19:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD5376B0691; Tue,  1 Dec 2026 15:19:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC1DF6B0651; Tue,  1 Dec 2026 15:19:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 51C9A6B0651
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:51 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B39A4140D5D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:50 +0000 (UTC)
X-FDA: 85496530140.16.74657D8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 965B0C0010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:48 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gzFPzp1w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156388;
	b=fP+jIUCSBuj1zTjnmVuACRCg0iF38WaXubzxI1ivCRSnVDPIPU8mrHpIJapJxSLUL0cGKt
	sV5ncPtrPhs/p5YYB4t8wlsFD0xNZ5N3i2aIb/JczQwjv66tCWpeFtRX8zcM9E29pJ7bcv
	W6CU6BogLnmQL5i0GqMo1kSwYFH5S+8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156388;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yyPMj0OKDd5RISKBFWjeDT15AzLswsLSF/TDrqUeMSE=;
	b=QWjcRseR4vxigTZrNkTTO4pzFqv7L+wvjViQQJs0sZo5t9euUxYQri3wuO7WOCXIWeH2Lq
	Wb6BbgPmn/OACoffL+4Bmrz79Iq68bcDNoL93Vj93d6Jvn0hlkcsqs1KOiQQaUbhfTQMrX
	ohptoh3Ph3v5bnjf5jwhjqEY6E+VRjk=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gzFPzp1w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDC0B454C6;
	Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156387;
	b=xlWohW+qwgQt0Ry4Ebn3sWO2BYVWmwafMppAViAY3tUF/hYd/GWFAFrg9yf5B8YtrUC4
	 cH48bT0Vm9JBkM6/HbO7NifUM6X12+mNU/bIBpF9nLRT3yxBJmHfb3aJiEQL6wMPC88gS
	 NCs8ZzVqpnpnL79sv0RUoEBLQOo0pav+bJpXONF3xX8RluMjKgc9SDy+ulBtQ8X1dmrOX
	 OXIcbYTx6ULPZYKsAELGVnzmNQI/BS+ra95YVjxQ6l+O5/lAvmQTiBx/NxS3PgS7NLHbJ
	 /RmuR8uFxd8Lgxi0b7eVW+GLJhQ6iEcgE8TxcuFWFGWOezOtTALgyi4ibIpUTIHBOpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yyPMj0OKDd5RISKBFWjeDT15AzLswsLSF/TDrqUeMSE=;
	b=awE8mazt8rqytwc/UP4dDjCbino8z0Nbggf33VE656SI7VxFWEsYKA+wxDRrpiC4LaFg
	 igHF62kCB1Ed0AYGtiz1Xn7fTB8nUoScFM1b/Ce0HOorNNAi2HldMUqR+GCAhnR5sxjuj
	 A5NuGxOGd38uuUKLdCVe5+XDWy1ZsU1L+TYJPCq2mDNXuc4cKX8ZZs/HOK+uEza0BP1VT
	 4+2wVBKMHQAplc3xqDp80LpWFPSoSYUaIGOdlCBc+DSs6twgKksePvJj+bJs/cmfEciCB
	 CqQ7GGywjSixmeCoySTDjcZfy6Wi48lvt+zlP7AIPVgj8p24PtZv2di2lcdyXaVKi6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F3F81F0092C;
	Tue,  1 Dec 2026 20:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156387;
	bh=yyPMj0OKDd5RISKBFWjeDT15AzLswsLSF/TDrqUeMSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gzFPzp1wIpTRNGGM75JefD5NTgFg+33FbZkMgruc9Auj3lzXgRBn1J6ko/NcHu/Yy
	 vT2XmSZYxVGEc53RZE/OzNapesupouSThE5jQFFzVpz7WKiD8qFA0KCSDPbuB1r322
	 sKXpZqhl9mzn36iYZs+kB/BXWj2nv0bWLt5k58MGE7trFYN9BrEUFVm5gzyfGc6sfx
	 gegjUKwB3TAm3nwHSqkm3OFLmtissPjdd+Qx7rqRnVn7c8xTszcy9xz+E3dnmOIU9M
	 z6jkwYQCQDJvO0s1hwYhDlkwWl7o8q9pbF90I/cekyjH3Y+rMPHdhfVRKITedCRvpq
	 TfutyCVqXu2bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1EEC24F0C3;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:52 +0800
Subject: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=1115;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ij+uw66SCwkILtC9f3LGsPHu7vXRtdA4Wh/ijadEuac=;
 b=vZ77+/WY4CwAgMJTrCGMF79RI1ss8kh3MeXv+dJi3R705+qAFcX0FkdIRKiotHmuZvj7XvPeC
 KDT1ca4T8RBC8ajlv9KFmtTdFdm7zRG8oPVpGtavigAH/194izJCuir
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: h4sh6mymejo64uygw3bnynjaar6qu6bt
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 965B0C0010
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796156388-251747
X-HE-Meta: U2FsdGVkX1/per0vCy3w5Zj81ASS8Zs+mYyXbyLIxlGaAxUWsUadrqq9+1qxxNOVusSlShzvf02yFMWamcOygBo1yZvrwaqBGwX0wk8D8IjL6/RishUe7ogz+8TNBL/nh5i64+f0jkDHinTPECRabG+N5bPSRkq9MZdQ5cXCUZXTJ3LA0Yv/zt4Rib9tsw5SopdAH9naMZSYk19xmPJh+ykZ4THHlj3ck3kXJK7BwGJ3MRpoUgRzgqOs/VYpIAnI/bU2YKVGWGQDy9VTpTqX0GB9cf+qGyXZUHW2YVne/Rg3ncBczhxaDRLNgDBuBSgDeAPmYkH7eA0FcSfIrLOHLv22NtZOzXKfjSLq6s5GYa2QzwgAFkZUivkdJVSEDwuY8vzek8Iy6m9hulw+7PaS4JUkoJi77MVsK4o2q5IWynctCrqeiUTU8Wlf6SiXK5Rekvo/LAke+C+KFVfIiRL/B05Sscg3+rDXdg6DF/Y6V7s0TS2duQdlAYE8YI6FoCf/QVcyOlV0ufrpTt3hX6wHqUIlMWXlDJfwsCHmcVYRO5u2bIWf4LAoDSoWxgzxh7wRRb1NkweLIZc3ZOcf4rLOdEwoo8lHHAYh15Hh+C2ZyTHNN68YTV5BPOrFUFjqNFuv2bKu12uMz9GdKUcgjFrXOVjXlnAhLmyreUVHTqHExbXEB1UtE7Xxx/V5PCAF8vHEuCtf1hvybK4PK0EBIQbyeYlA/PTtw4mPQR3Mv99bpNmYKabsBKlkd1Mxn6V3djlJXotzne+q5Lt5EKiWGb2MwHVJDGDavQT9ddeynikWQ7euO2zUJ8A1aBhzks2q0JtKE5ftIWYkj1kO9c3+o+PrMziMwhVutXnh23UKKpBiWQCftMgqIVmSda2XpWuBTQn8AWJT8ochugRemgI5kRMQdw/hRANKqGL8WJNwKKJDYOBn9WPxQwEm5dgDKf4WTUsOT3V0RDPbqRFYVsFYVWZ
 OFBZPZ37
 mTxEGjJv2kWbTIKG7N+ZIdK9pFRLzoC83LH5+vknyF8Kd3Tehl15eI/guD5IihhUHkfSEXlTQzcY5waslDj+uT1m6H/T3ODPIBUp2jlAYZmxivqeSMFLC+sc8t67/lCIzZG/IhqbRHEkiyL6d/FjCOQ+76KUCulgZO6T8ybpNOM3s4l+DFi26XrDnkumCONMEQucoTKTpVrDC9crVx+sSAvJIcmjBHblY5gqHYljpJXZ1jcxCtQ1cVebdKjPLvOyIs7CcYwxua3/59faTCUh8rJMdcTQ5fEzz+Qx0BAnk4Kb0ynS3oifHRHb5UpM2jqgxEV+MJxHFLv5ZQC6CFXvgD6F4qbMvyb2aEaTiJr7VET4Rj2ftCbyhK65iYLw6MMKmMe0jTfGAVCLUdDdy1wYUoZMcM4hqSITV3x5dfv497GHS6ftBAWK/rGmNPIkqcuP8vcC7LnFHqkXRf8oR04hMP2WI6KBUWiIHAgCA6h/kzYzxi57H1tHFNAA8hi6KTWNuLKm7JdJ1aDg+rsjQRouGUuCeAFD08C7qzogsqDdn/asY/pAd/NmusQ0J7B1xnqy2pFPGKXsFAqJGzKJH5OjczpuyfLPzj1uMa89p/23+GnRLO/p0S4Dj6RWqTOmyJxkdls9q28/tjTEBUURdMNl3jJ0wNureVE3Msfrr6Um1utw+T1JUv83NUZ1Z2JMmm+r98alZrz4BoLEXpNieP5tyYxyJnj8tXliuVkhuHkKyVKefvlIqCXRKk+CnEI8Fa/zAw57jY+FxMCd/Zu2dsoiorNLYdZHgJHj7jbj4CX2aW5n53D0LYWSyDzuDMKN74SJPUdj/AKe3Syom9V947oRJoiV2yKwBJLSvMs62b3Tc/JzvGJa18x8Lm3GINA==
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

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/damon/paddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index b9d83e64a588..4104b8eb76f6 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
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



