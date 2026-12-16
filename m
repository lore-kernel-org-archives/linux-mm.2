Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C77C3606B546
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6H1zPQF
Received: by kanga.kvack.org (Postfix)
	id D58BD6B0627; Wed, 16 Dec 2026 15:05:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D30D26B062A; Wed, 16 Dec 2026 15:05:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1D1D6B0627; Wed, 16 Dec 2026 15:05:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9AC706B0627
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:05:14 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7BE3BA0AF6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:12 +0000 (UTC)
X-FDA: 85550925264.24.05E0952
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id AC4C14000D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:10 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f6H1zPQF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451510;
	b=ziatit2Wl2JDF15koTvo65luV5t1rU9leBmD+QlTnDE60GYKulwN3LwGu8Y2NZZaHXCoq9
	vNvfH1rCxKLD9uJbbgZJyCiVwx3zahLk2Kdud3tIPQWyKRhlFiQDjwtl0soBQ8E2h3sfWN
	LvaoeHr6zMElCvxJOq6lTRR5xu7tUdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=38JzkfmN9GVtfv4j8RyvH67a2If2lhYkEK5KlSS81F0=;
	b=QHVipUd+hROujsKJRkDBzSjCgXf4bGj/bA+bvDT7ET7w94gumG2zvlWFAi8F9ve4MsY8eC
	g+NUYQToOMF5ZmOFkTqLJLJ9W6Hq8rjb4GlopFivDVi1VEEtjhhubWATVLRo8lp7JNWNZ4
	7yglSSkUxu8dP87rkxry+QJxy7SNoeg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f6H1zPQF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECB2843F2B;
	Wed, 16 Dec 2026 20:05:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAEB31F01562;
	Wed, 16 Dec 2026 20:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451509;
	bh=38JzkfmN9GVtfv4j8RyvH67a2If2lhYkEK5KlSS81F0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f6H1zPQFCEliYsglj+ThwYq/IezEJsXg1/lZzZKyhmEyB81dpn8k2c3fTbdafgoFj
	 MrXQMJO87muTMccor5h1TYcJFphNbGI36oBErlylXynTLU4/QZPU7eOwcXyhdbBvbS
	 Fc+dgshi2xi7FU4OCUe52cwPU/cSHVXWio9iQH4II5I7uvsNFMGJ6pTXQsvS6EziYE
	 rk1xC3Rq3k8fEElqtKZhZhQA0cGBHaNnnaaXFWO6R1de0mOFjE8CsJHWrJu95obAT7
	 SoOYp4AeSKVwlj1h+tMYQaaMhPPec3hnSe0DB3RAmsLoM3DLFBWJs74mQSgC0PdhKz
	 FcT4iI+90gBUA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:07 +0100
Subject: [PATCH 07/28] mm/memremap: remove the KASAN shadow under the
 hotplug lock on errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2076; i=david@kernel.org;
 h=from:subject:message-id; bh=jtL928N+Y3qTirtCiWCsu/tcA0ggF8WAqF0nsTxPwjI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXfe8XSq9x1+WWxSsoyjrN1ArO/vL0lMTFq4baDi
 y6FROz+1FHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBErNcwMiySijq9oSphV0pt
 juWbpoqLXeHPP6fe1bwrbDRv4qOe6fsZ/gq4rHzKdOuFpf/p6IVvvaPlTOdVdk/O/Xi7xtf9xD2
 ROTwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AC4C14000D
X-Stat-Signature: obpou9gmeu1b8rbfzow4dpyb1os7nhjr
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451510-892924
X-HE-Meta: U2FsdGVkX1+NvP84UIOR3pP2GJd9jNatDG/vf7JrAHHdka9QGVAcLO3uxlDSjgktvHlc9BFAknMU4Tzy/W0jfR2pE09zzoKkCeWpV0kSCT/jJEPbmTgZHVorMRYTxOwJgeQwspotWRQxvExyIZ5E5+bYSHIkz7ehiLFAXdTF8U+o8HWbVA4mFu0LYrNorsd7Dj9ZX8a5yQRH3kXnrhDG+mI70Lv9Zm3MauOfFcVzO9/QtwbMyrcGuNKUeiD+GWr3Iu3DKHiEmQxOsy6o4S7zDwVbakdjnsZ7IsMVkQvQisPX39oxoOaQzPZ4Oux51SshdtL/MLp91q4JkSLwmAmlfpWj9qaIWfnOZUZJkKbhTRwKFUwg8+zHyaoDrUt5/hwNORWaQR5MAJEOuOs26+N1xJ3YnFEjzxWGLl9UYo9nma6mLVBiIoasbCjAwMRenIrwyn3KiSKzdZ0JzneyOJ35osz7XbxUDQkvV1/pp6dREntqFbsS78vgyKP9xhGBv4ukrVfa3JHVUBJ3SXzFqVcmqI95CBLEb2/DG9N+/Cr2bmJDit2d3Y0lJy/l5JyWKa944JwydzpeBcb1qMMtc3x1aMgV6vGTK0KLz6t5CziWzPreSa9xDgKmPUb9GL1D+kbsnpWONogeKGseVdesL3nJUJ2o0vNqIDdYmaSzyfIe6vnh+pHMoxBrO/Vj3fAk3Jan2RnBeEtIMYcgSRIU2gdW4AIhiFnfnEx0AVcHJSxwZYE4gc8VlvyQJ8vgzG7JfILM1CltH/SqSEUK7yQAiywoLwwxOF/Nwrs5OLrog7MnhQyyRK9g73ktc5Tn7AHONqZerTraA1W2UuqvH9YUNy6fNyqb2VAiRysgavZBI+yS+/UAIDPz/Mz41S0sKGzfBA45TJsls1SC1MVx2m6RFQYluL/37c+850CFFjDmXduunZ+1nSFmV/6d4vmHxWRzZ86ztQ30Icr4iDtX9Ew3vRl
 hU6u5u8Z
 PNEid0U8JebMtxq8Hwlzt0Ev9kSMuGe4WaHYKKHVC5ZWXuK1rjuFIbGDh/G6a20K+wd9fhSYwuBe9oe3AAqJ+Oo0vy0iwqjdVzHDkKdKNaKPO3z8xVoBB7KeT3F8/QNG+MK9yxPSdgSSf6YbK+fKkpAyMxJJDCD0yvS4epTdGFkv11qZxd6BDpP0gwUGzOUkRGvlYAC+z9xc7e2fokuqyzBY9Z5zWStt9SuGm5+lp/YuPT+2WDO/zkYYMguo9P6H2SJpY+FfKme8MqHhJ9wKrOJV4aYPtGCuBGFZXFjSPwV+5UC1/bBUzlOX2vzA8GL6z3ZLcpPZJuJJW802NGc2xBjiSJ92XuUGaE9qQiFmaTqukoBxIgy5JiI5TcZDn1SfPnEFgmLCaAMSi9OzdRaqByaCWXKqtO6zSMVDCglXVx58SsxdGlMTs5umR2UkRhb+FaE4IL636ih6mwhzJvQvxun4ioS855PpAG38ScRZCMUSuXznzfLz+unQz3dLfpu8nsBbTSRl6Vr/LXHKmarMs31IKafhNqAPLAey9nFUD/KxlZNg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pagemap_range() adds the KASAN zero shadow for the range under the
memory hotplug lock, and pageunmap_range() removes it under that lock.

However, if arch_add_memory() fails, pagemap_range() drops the hotplug
lock before removing the shadow in the error path.

Consequently, kasan_remove_zero_shadow() can free page tables while ptdump
walks them, or modify them concurrently with other users of the hotplug
lock.

Let's fix it by removing the shadow right after arch_add_memory()
failed, before dropping the hotplug lock.

This has extremely low urgency and was not reproduced as the setup is
pretty special. No need to CC stable.

Fixes: 0207df4fa1a8 ("kernel/memremap, kasan: make ZONE_DEVICE with work with KASAN")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memremap.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index 96e61b93469fb..d5510b133a394 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -220,6 +220,12 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 
 		error = arch_add_memory(nid, range->start, range_len(range),
 					params);
+		if (error) {
+			kasan_remove_zero_shadow(__va(range->start),
+						 range_len(range));
+			mem_hotplug_done();
+			goto err_kasan;
+		}
 	}
 
 	if (!error) {
@@ -233,7 +239,7 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 
 	mem_hotplug_done();
 	if (error)
-		goto err_add_memory;
+		goto err_kasan;
 
 	/*
 	 * Initialization of the pages has been deferred until now in order
@@ -247,9 +253,6 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 		percpu_ref_get_many(&pgmap->ref, pfn_len(pgmap, range_id));
 	return 0;
 
-err_add_memory:
-	if (!is_private)
-		kasan_remove_zero_shadow(__va(range->start), range_len(range));
 err_kasan:
 	pfnmap_untrack(PHYS_PFN(range->start), range_len(range));
 err_pfn_remap:

-- 
2.56.1


