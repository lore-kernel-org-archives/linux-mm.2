Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E2C1606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp7sl5jO
Received: by kanga.kvack.org (Postfix)
	id 422436B0645; Fri, 11 Dec 2026 02:06:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D28D6B0647; Fri, 11 Dec 2026 02:06:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 299F46B0648; Fri, 11 Dec 2026 02:06:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DFFF96B0645
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:34 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 41D3E1C4350
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:34 +0000 (UTC)
X-FDA: 85530819108.06.02DBBDE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2010640008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:32 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vp7sl5jO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972792;
	b=Ddl8hNrzcN5o+nut/+bq9tCbOid+UBwttwzb2C98SJvzwWPntEZT9l79sC90C+9bGFS2XW
	uMMDkGA/G6FZFhKISPQEpFyNtl8lF0VW7fnW0ihQuel+pJoleg4DLZdJnvE5rF6Heym8p4
	hEcc7PEnb2IQe4wGVDB4B2VvkvXXrXg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972792;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o7IS09P4/lsyU048Pv+m2Cf71Df3h21OiwGRPPA0qrc=;
	b=tAK5Q6mBuoS+05vZstNX3mxasB16grogG1Ig5pfCEYcKq7yGMbqlBGY5/q4F/EOy4Y27HT
	9Zs6975v8cDHMgviTFCPfK0Qaf4773uWDFoA4Le8WWAZz9LfA/t+IO4JYyS9zC99J2KQTG
	IkXxlyzdk9X6RFvCblKPvsWm7zzH2rw=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vp7sl5jO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B52D6446A9;
	Fri, 11 Dec 2026 07:06:22 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972782;
	b=Ke1opzmlAHU7oIWuZ6mrx+c0MGtvphIEElN6hFrN6PTIsUCaEGM6hd3/C3p1svaGO20N
	 B87MxcG/tBi9OGDC3UCerKLOptxSlN5LJ4PJ+7rsIoYSrYxIXKCtEN3rCmemIWz5oJFLt
	 Lv5YyxGFFYeKbtami4Q86JWfwyZp0RZbSLY9pXkFiy/WYz1+uDQyMVh/RmJ//zzhCaIYP
	 s+4IW1cTRX3IpqGyDXkTK3kV30fefR0nU0pTT/F7P/8iyCxF43qCj4PER0k9nwellrYwX
	 2TCiRbsUNGaPa3q6Bi179gYoyjRgD8av/BK05PZMFWW+ygzNBJswMqkv6222twNKyFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o7IS09P4/lsyU048Pv+m2Cf71Df3h21OiwGRPPA0qrc=;
	b=TIcgxBdXPYsxB/w/Bd6j9BU5zlBMW6SmK69bY2c1FbrG/JJ9PNB6rmRi1BiEnM5knvki
	 nIQSM2ZZBkoGmmmSUo3lusntVTf+VL2gsBGwAFWwfqUNw2vyt2CizNpklhNFCkwJbyg/g
	 zq2kdxxfQmoPodFpax07i/K2w3xRzrk5k/xIXY9VciMCuVE0ut8SNWL5iAjUIUwG1g0Wa
	 Ctz2tsGjWe1U0zhTKJC5RlZmTKdeUSuZ0CqdOYyADOADHX3EG88DyTHuU/BtEsCbthA12
	 6fWCnZjJNggAQh6b8I8Z1mu3QxfTmbMBIuseflCcSYmVAIp1f8tYi3+5OMH+ZQe1qOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECE231F0182C;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972782;
	bh=o7IS09P4/lsyU048Pv+m2Cf71Df3h21OiwGRPPA0qrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vp7sl5jO/kYgFLo7VdmBSG7l9dGnwp2tAL3g9iHqzGWclySm8f/UsZi1dzdhs/w4C
	 QE7Bw6JVOV7UnfJhc4ykupiz9+4T8LOOddu5gHgJEkizKQ/eaqNPJzvQFv/sJmgDDb
	 0HrwvAWpc6ahAVwqlHklGwKX5+zhKkYxM3CbDA4g7jYyxVS0h6tNSnCUSsyUjrZbW/
	 x+zB2lo+5ShoEpGoxEgh9veYq1dC7dFcdTzhX2c6sp7zNKsKCMO3aXGMVxfdpfxrKk
	 UFQDSX8jkeVh0okhL4k2JxAmqW1i0toi5wUuhBc/c1LIr9wK84VnHN5BUMcAxDRCy/
	 lSHD+gFwA7ETw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 709E6526A7;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:40 -0500
Subject: [PATCH v7 54/65] mm/madvise: restrict reclaim advice to
 reclaim-capable memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-54-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2521;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=Ng0xekhCJ0imRLuyF8zlZiX9fpnHQNBdb+o2dEYInu0=;
 b=F3H/ZFnnhymadkXURsO7EXIKMIHy66nmj2I74Idawzwwbapao5giEU7kGoTYf/ClyWD1EvP/R
 lVlTax3E9ykBaP7vXLR/97Lz474k6Yk5SJ24Hh5h71hHJ8ByL8MmT5A
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3dw1r4memujwu8obpfcgkkook1jyy64u
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2010640008
X-HE-Tag: 1796972792-790767
X-HE-Meta: U2FsdGVkX19VE9jRJDf3hMCio1omEdl32+OnanrkGQWNpDyqzRPdQN5+tMV+Dr4acy0iL9ZVsB3Vv3o4chTF3I8Qc/plw2V4HiR4x/nJ1yiuU7OqKMLzmg9d5Mil5IfiT43MzPAZosdYDfVc5bKX1OGO5yB3FCxTqR5YMloE+0m0Eu8XuugSkgdV2hEqZm2zXP6GMklXUBtiS33GrKpdCTvHV0Hhb34EUVPcfsBfzNKaozyfjZRUeFFmHJr2b+QGmzSJYb26HwQIQPIRqsSlvhMhRzSUklwf3Ia9dveaxWMHLm9M1mzpt+zxwT8B9h44uqXYNtSqDfMdRzZ0V5XMdaBcD5a2lSCPjIuViXU/sGJfDRy+5ViUy2fbtsj+DUb1SOPf2AV9yz2Y22nvwsVu/i3+7K1GKixxRlDgIfwPxhqRq45Rz8TC2yYrSI4r7hrCbQ18gbPjzccPzTzS50w1Yy8Bl9xoHVPtz61m0x3hEise7Vh+HggHhnT9/K2c/kX+j0+z1+SG7WFsLcGEUNulM4v7sazyjp9MbLTPKH3+GnomK6/EVjD5zDT2msiJo9+rMOIh5re4hVaG/ezDSR6L9fDPLzCX37ItmJUQRVs4RmfDsTxnqfhbghdOCOOlsW9A8/sCQAd/ePGcPZInuM0FKyUY+vEtOlYXXockKdtYcxXMvGlL8QNOnudJsttMQEwTIHfb96llqt3VI661uqdH1uRLIKP1uuri8ApKLA5iOY9pIQfn6t79GMfhnXTBLjpbG/yBChC9OzEmgsM74UY91BSEUPHzDHr+wBVX8gGBFfeBOddr7Px6xBPNO6tfrfgD3/CULsYiC9hulw4s1clgWoXONkObIKFj55ixfRe0WLByIvMRpLTmuat5vgj2U5pXfyeqNOIFFBclBdnJmeBi8aC32kXof5p+8M8irDFrPZ71MVHLpldeY4jgsY0zrjgeQTkjMikWkwiY2E/ZWiy
 VAQQhuxt
 wJr2cVNLMNKe+0Aq1baCq78K3Pib+JfrlN4dBepYEuj3N3JiinvAvsHprCd3EzdxxkbPdySprgjZK9efPV4KrDpMG/Km8g6EZU9iepKbXxU2cFkuxBCABq9wxgeoevZo/l/0LoaXswpdHasS3UH5SiMhFiZ5pRDHNRc8omqb6iqJ4Nb9Tw8nJ4Fs6ZXnmArfFLEPRwO5fPdSM7MUBEp2BSxrlod8eHADJx2ilWXCjvMBTsC/4I2W95H6NMkmqPoazFw8lRCZ+HVM6XYPj5LT/yvyB5h5UAW4b0CcOZzcYVgT15ocauwoQUhZ/6QFvZIWmaFvzfh7kedWVqt8+s3BZgyLVzwzHVZevE+k8jvsF5XowzfvFAYj3l61j22JyzFwnAcX1/3wi3ry193X01M//Zt/en5Yd9kM4v5xvSVeyiPdrGyCMXVueU6kYagCyTkdufcshG53FN+hCYRHfQDU1XLHEtq/ynAWGlFLQOFw9JFsKhPfHeC6Sd57sPBtxgui+lKFhuGec8Q/loUjqFU532deHmlWo2wn4fN0j76edhirH0F8vStF4pjQ2oCU3KY7nmTZ/sABFRZnsAWOUlsvGSics+EHXeIpmftp93OpnJFT2tPlt7D4hxUWSyAt5E1coUJd0JMKbUlKeI1VZywxrCTpninsAaEFyhHu++ibtbJtObkwoYQ7Lre3GhF2AoqJe9Nr5LSMAWbvQsathjjEMeQkiRa4LngPDl9hfXKjN/h21gY6Nex5RNF2TVPC6OSIIAojRKieCWR2iPtM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

MADV_COLD, MADV_PAGEOUT and MADV_FREE reclaim or age folios directly,
bypassing the node filter reclaim uses, so they act only on common
memory.

Add folio_allows_reclaim(), which requires the folio's node to permit
reclaim, and use it instead for those advices, including their
huge-page paths.

No behavior change to common nodes.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/huge_memory.c | 2 +-
 mm/internal.h    | 7 +++++++
 mm/madvise.c     | 6 +++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 6f58bd00de16..fbbe0543dbdb 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2455,7 +2455,7 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 
 	folio = pmd_folio(orig_pmd);
 
-	if (!folio_is_common_memory(folio))
+	if (!folio_allows_reclaim(folio))
 		goto out;
 
 	/*
diff --git a/mm/internal.h b/mm/internal.h
index ac7bc0873ff4..4904aa1e4f98 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -103,6 +103,13 @@ static inline bool page_is_common_memory(struct page *page)
 	return folio_is_common_memory(page_folio(page));
 }
 
+/* May reclaim act on this folio's memory? */
+static inline bool folio_allows_reclaim(struct folio *folio)
+{
+	return !folio_is_zone_device(folio) &&
+	       node_state(folio_nid(folio), N_MEMORY_RECLAIM);
+}
+
 /* mm/vmscan.c */
 unsigned long zone_reclaimable_pages(struct zone *zone);
 unsigned long try_to_free_pages(struct zonelist *zonelist, int order,
diff --git a/mm/madvise.c b/mm/madvise.c
index fca470f8467b..1d7f5f87eb2b 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -444,7 +444,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 		if (!folio)
 			goto huge_unlock;
 
-		if (!folio_is_common_memory(folio))
+		if (!folio_allows_reclaim(folio))
 			goto huge_unlock;
 
 		/* Do not interfere with other mappings of this folio */
@@ -523,7 +523,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 			continue;
 
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || !folio_is_common_memory(folio))
+		if (!folio || !folio_allows_reclaim(folio))
 			continue;
 
 		/*
@@ -778,7 +778,7 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 		}
 
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || !folio_is_common_memory(folio))
+		if (!folio || !folio_allows_reclaim(folio))
 			continue;
 
 		/*

-- 
2.56.1



