Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EBED606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:17:11 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7655F6B05B2; Fri, 11 Dec 2026 09:17:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73D856B05B3; Fri, 11 Dec 2026 09:17:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 654326B05B4; Fri, 11 Dec 2026 09:17:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F03BE6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:17:09 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7FCB7140A2C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:17:09 +0000 (UTC)
X-FDA: 85531904178.13.4BD4245
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7D7D94000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:17:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=none;
	spf=pass (imf12.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796998627;
	b=exnCufeDbCMty5pr2OJjMO/x7MXhpj5YRmzTkDkhDc5T6p6/1PMvN9OWC0czKQCQEpFEa5
	ERwz/gUTH5gzPf6cfLJfKcTU+ppqt0T/CX1BggVycaO2ICOCNFjJzknDB664osprKnbVx5
	i8wMk8rJRXa8xyVBSQC34qG3pkE8/us=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796998627;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Jz+bg33VyuzfL2nxupsS6t8W2dAo5oOtvyuCm7EBiiU=;
	b=ZT2Dwdkyf7O9+3y15E5bcqVlDhv0vS8rDSsb2arQZjihJLWFseKqF+0fkPQp2eoOkFt/+f
	U47zE8QtyhBh/Xw1IdShsHyHwLajaAboBOAYbGwP2eJKktOMXm9EBZnVQYV+TFU3gveDrN
	ih9L3sQpFusvsDq4NXJahcArg2WBMlw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=none;
	spf=pass (imf12.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id B277B3EE4A;
	Fri, 11 Dec 2026 14:17:02 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH 1/3] mm: shmem: don't leave a stale ->index on a replacement swap cache folio
Date: Fri, 11 Dec 2026 15:15:46 +0100
Message-ID: <20261211141555.1093608-2-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141555.1093608-1-alex@ghiti.fr>
References: <20261211141555.1093608-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTGuAau1pzDza6tvDGAEs1BweTkyoXemeWyZD4kCaWydsEKvO3ey4CCgSyiEuEhUytC5NsiUZR7nXelCeBjiWA5Nak4AdjidAMzivYuo/h3bMl4i4bpzsvWHAQZJUiQdcHZqHizA/wEHxc3pjHKM3FbBaA2+L/B6pi9xEiFI3lFc8i/zJj3IjOA6XHo42ZiSxTTbiKl3QwvqiclgWwRcmQs9FqBhm3aEQpgvhvgEkzDw8rcs1rOHqIQFUsBUOr+lax3BOTPlfNsLGZQAUX1R2pOhF3QxiOYjB7XRlraWxnPU0iWwjB42rNM1aU3uZEY31LPqz7S6TWw51jbVIct6/vehIe4BRsKdUf0r+nyfmQKGso7nnwfmTaLo5pZSPmiCw2Cm6VmDv68ndPNCiKQfhH7koQQh1tYTiSiz0h9HliUMJ4zqekMUOM1HyDirfwqd32Ms5iYAzNnivcTat2CrmYwzbdIGFdshcvCPUvxrcZf0lgNsKE5x8WF61IT1ICnxVG+/cr/22nTuRhyY4+lxf/qf1cuqAVSJY0wb0tkOjgqlX+lKbMGrrcmUR7DeIo+PxZN7FMwdSEj9z866p8HMOcm55iR8gZqIePsvolbYkk4b6A+FlcYmgIU7C8uZBdlwEgR+ogpb0l50fK/GJi34X9UZUoyfAJ6E2SujgYTmeb9lpQ
X-GND-State: clean
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7D7D94000F
X-Stat-Signature: qc691fwdrifateptn9gtu7oz7as3fk6r
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796998627-757341
X-HE-Meta: U2FsdGVkX1/yXndgRtFjxM+gH9VCzKcNZH6qCUVzMZQNcuA0J2BCk/dEkodNNIrZMtGTxrwOMtDd7yMwH7ylE9/utelUuS9q2lslbV4Vmn670WgEXP8p0NWOyhu/W+y7MHqi2RUm2R00aILsvQ3jx331nC3oD2zfF5NkbHyQ2/PEPSuwYU3QtqmijSFHqscpuhrbmcKFePxU3/LT5we8ETZSNMxgTq+PAOKRQ0ac6nr93KWTzi6H+dEezeE2TFkLkLF0t+j/tpR43tLmpexI2ertoCZCJW4UhgALAGP3caYF62D9IoQULuQe+6BhPqrGlc5zdcgs+6Y1+Qnm8vyenUXPAAelZIPuTrkhMAeCEO7iFKMDZbwJXp4pZZU5JEvFNRViSJdKwT3CEddt1NvatD93Z8mkgXrGZnyw0Un1/5GiOYyyYQg9dBsAoMpMJRwjyM1kbTmstJcBFJ+7kjLpKUb7lBQWLriA0wG87ApnJzTyYl4jEk+O+9Zn6RLmSY6gShTW49vpUaTglrvmB89BgjQXNeYfApnOSn1ZbV1CfBFjLLpWgJbxMSLLfQDTtsM/iorfql498rUoV6pcTDEpsl6PQrK8c0XbQFfU94XxZkL2/NUUOFYoeudIlA3FZ/ps7REUoVN0ez1QyYuvZ5SLPg9gjxeam8yZOI8fM+VBkYgpPJsr/ydojU443GdNsMuWQFwPYDe2utDQIdbFKkqafyhl1cCMVixqE5KskfAJyBjeXJ23irtceHuW19HBajpRxxAtqfSu6F2I4BcvbqGKDw8FKvCWdlzfE0w+k7dbIOV/vBIqJUFxBGSW4PxitBw73uh4+BAPk2bwu9zOa/4nTKnJYu0z96EdrWReVmVgrRNEaZa4XGngdCswby8Qu+GLo6wJqvA4djzF9Hyi6KtYSDVG5sI0AKiH9Ag8LDVsDjVnTF96n0b0eKkBV2GCKTP+VAKC7WGZKAfI4J5aGc6
 XT7iS4Ch
 q2fKlCJfvP6MXm0L0A2Ezv2+NCT37l3PLKB4KR496dNzB7qBmrJGVGim+edyydRmTa2Llmn7GHnu60YMtOcDvkymfLJqREt8FapH4JqBS9PNVwBJJl5gaieiQ3U1iqR+lTRnP+/FfNcZgL4KaISZHKum1MqG4bZdNS2KKhZjtYk/Ke2zq4t4zOVOzLl/CG+9wiwMNR0IcrtR00UJEAyUecNJdMeZwmXSH89FgLBe3juOEpX9TNz6BiKWE8272yXiLQC8jNl5e2p4uwfg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_replace_folio() allocates a new folio and puts it in the swap cache
in place of the old one, before shmem_add_to_page_cache() sets its ->index.
The page allocator does not clear ->index, so until then the new folio
carries whatever the previous user of the page left there, and keeps it if
adding it to the page cache fails and the folio stays in the swap cache.

Copy ->index from the old folio, as folio migration does when it replaces
a swap cache folio.

Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/shmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index eba2a22af9a0..2875c90db9aa 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2394,6 +2394,7 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	__folio_set_locked(new);
 	__folio_set_swapbacked(new);
 	folio_mark_uptodate(new);
+	new->index = old->index;
 	new->swap = entry;
 	folio_set_swapcache(new);
 
-- 
2.53.1-Meta


