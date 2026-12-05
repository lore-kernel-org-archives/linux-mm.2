Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 259BC606A691
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gP6xd+3m
Received: by kanga.kvack.org (Postfix)
	id 8066C6B05B5; Fri,  4 Dec 2026 23:06:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B59F6B05BD; Fri,  4 Dec 2026 23:06:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CCE26B05C0; Fri,  4 Dec 2026 23:06:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4341F6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:06:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B7B8B1401B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:06:52 +0000 (UTC)
X-FDA: 85508593464.16.D6FF7C2
Received: from mta1.migadu.com (out-114.mta1.migadu.com [95.215.58.114])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8538180005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:06:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gP6xd+3m;
	spf=pass (imf30.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.114 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443611;
	b=ruEoC7BIxVKvTDV4Xbec/m9ViJO6wcJyDtqeQ04nPTrILvJrqehGkUCqezmh9fkOhOgvlz
	sJ0ijdzH0//fZDERtPUkg45IQx/u6F2G2OfdsZ59bEuipxI8y8TrLgMw0Bm3iqkJxKCuGH
	lB1gaWS824CTmZJvSSbxfx5A9s/mDm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pWvwEB7/4j6g6jHQVJzIuehGthaTqwlKZDMQWUCNPz4=;
	b=OAaYX9aFYXqu+J4jMaSz/Wt+bzLHnNK5sRVkpS8W+XjSu2u7vOtqu/JGcsBkAxEJ8zUaCX
	M2NOPtbOVbWU28U5TTj6HIpGxvWDs1qThqQq1JPECKgFJdWBlCdKTgWAW/Wc8NvwQSCjzf
	Bj2/XPp8yhrTkqGTrhmkG9r5k29oOPw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gP6xd+3m;
	spf=pass (imf30.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.114 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZMMEf4YuR74i+ObrxBpWieBAJdPhJEETpD7gluptCc8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796443608; v=1; x=1797048408;
 b=gP6xd+3mjGLOh8peVMX1W7mqdgvQZQsHYr19SN5+qnzHl+PEXaeTNlsMpvvKjzvKUvb/QQOl
 9s2wjkjSOtVQpZXMtybP3g1yhotAOYQCXtrQzeF3wp2JanBu2GbeszGUSycFiXfarXdUNDb+rTH
 Ne5umDlZb6+lF9drWrJfBtUg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e6d18f8230e7b0c4;
	Sat, 05 Dec 2026 04:06:48 +0000
X-Mizu-Trace-ID: e6d18f8230e7b0c4
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com
Cc: david@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	vbabka@kernel.org,
	harry@kernel.org,
	jannh@google.com,
	kylebot@openai.com,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	balbirs@nvidia.com,
	apopple@nvidia.com
Subject: Re: [PATCH v2 1/9] mm/migrate: do not clear device private entry in set_pmd_migration_entry()
Date: Sat,  5 Dec 2026 12:06:42 +0800
Message-ID: <20261205040642.59485-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-1-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-1-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8538180005
X-Stat-Signature: 6ef3jy9zj1nsfs36atazgm1wra46jtie
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796443610-176940
X-HE-Meta: U2FsdGVkX1+0fsBoJy9/gePMJ5SmnOAJTLShXLz0eZrHFbS/7gpVsoer8LpYBHYoK/De0ZKBNBI1BFE8JAF42g0PVBXFpc7wUQ0bln8A2h5873IRPqAbYxMlpsxeKVtmvdBJr4NYiYSmcLkqhWfutQxuTTrDmhnRMDr7ao+ipmGUMlh/2sj+VUBqEMle65hHLXj4gNnzfkku0/gWfdVT0l29DPHvhxWlDOEsJnV54hFrHUldBs4DhPKfU1ZLHf3cecLn37ikb/7QSGlul6ouDb7o1M288vRAMlxKxxrhf+ESlMv9TSyh/3Ioeq5MkpOcimFbhm/5NJ+X8m5HadwHWzXx28MuZDN75Iuasw2/FGWtCYawL2br6BXFmtgMUrARhKwWwg76Sjk8WY/+hxtNx6EEhCMzC0HfMtK0+9InzixQcwMLhNHZMXDgCB4yM1l6eS3O2Km72Zxgarc0CyCSEZz+D5jfm9HfsDaM6WPgzfQCLE7g8tycSCw7vwdiMKlDPqa4PG5PGlzmjbMOPtlIG1DRWOHzOQLkm57jAvXGdHdtl0lCpPn8X90PAaCtgRrBdWrghcUlVZxFQk45aRmyLoE8w/VowKD93PdFpZVn0onlrK1pjDibeyCcgPAxMs3LjlPpiY6oi5n8jbMeN/IRwvCU9BhLa/apWoF1mrqIReekqIVImjbpNI2pydjT4LtLk9MMmXQ1h2SUrfD3CXsrB7HT4543JFSu4Z0mVLWnW+zT3NATzpCDHj+wHdTfrYDb284wO8U+DgFOjfFC2eo6UqQh/GeFVRgG3Zbhywq1i7koBzCZbRwdKmJYLecVbscD0hLPgImXcjmGDBpilcScIny+KvYZgjvSZGpqoXuhn3kUn10cP4wweHfGBjRpQoLWdn+He6VQFHB/8mq3BcwmnLwQ0RoNMkzlCiGF1OSV18uViiL3h9qBO6Zp9bBWuQpCgo0RoXbNpJz/RtZv9pz
 pcia/BNU
 MuYd7EPnwbCFgutcMn8AssyUdBGCmPAqDDfA0wm8uTI/fhr0+NN81GioFpSabD6ppRNVQyh0s8xdDO/MClmis+dcPBErrxhYDql94F0v/nKaYDoA5sLIki/+Ak3X8HJc+MB2hPo742wQJAZCiWJkb71kat5q7No6u1yfgHJBT1y9io4k4xeVH8KRwMTE/dOekPDKGTDXxiyqo9kxQxg36XHWcBJRYjUJKWuNH1kctPp8jSIsJmWLp8SPxgus9n7Z+cFwRYgRDmoXpdEQ+xS9Jnq4Xmv+kVAczo23wa8qww7XFXcJxkBO3LGqDgyIWEoZWbgGj0bjdnLuw2yS4FLisM1C9at/0fMaxCJ1X+O9zhDFXiAqKOotnb6kH2gOGujlYSlMehQxElmnHLc8mCqNsxLhgsyW5Hw/8MqgswBFTeoPY7hGPcm/T+mRIwuXOafxvjezPiNiRl0jUTB/jzJ93ScaPdqh5NDv2/jKwrV5nLw1jG8Vf7bVtcy5DyvrpwnpymhuBJsUHYFQ1W9aXRTF0KIzJllTyCn4IBOM0LdoHmeXusTHfEh6F6deMQFMxZaT4ZJWSsZ5OJSXauW2CUn/6g3dTYWwQzIHg2TNVFncQYTWjXP5/biQsR07qukg2J1J5qJhvd2GhPCvMi3f/kcNArnJYY5iHcpl9SV8595kaXtxzdqc4w9/WO7bYmtJDUXd3IpqfhrxKWGZJ0UGphxvBf8or5fev7y5cSJcNMzA1slHeDRUrxzo21MRcmSqtwfCFxbwZoB0Mi1gZ9p5hXANuLEIzdyTNLkaE4DMxwZ8RD8SPEPY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, Dec 03, 2026 at 11:17:49PM -0500, Zi Yan wrote:
>A device private entry is never followed by GUP-fast, so there is no need
>to clear the entry to avoid it. Furthermore, clearing the entry creates a
>none PMD and a concurrent zap skips it. set_pmd_migration_entry() might not

Nit: maybe "a concurrent zap or mremap" here :)

>hold a VMA lock nor a mmap lock. As a result:
>
>1. When racing with munmap(), a "bad pmd" can appear, deposited page table
>   can be lost, and RSS stats can be off.
>2. When racing with mremap(), the PMD is not moved, so the new address
>   faults and sees zeros instead of the original data.
>
>Fix it by not clearing device private entry.

Right. Going straight to the migration entry without that none PMD in
between:

before: device-private PMD -> none PMD -> migration PMD
after:  device-private PMD -------------> migration PMD

And, took a quick look at GUP-fast and folio_try_share_anon_rmap_pmd()
too, and neither cares about keeping the entry around :D

>Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support device-private entries")
>Cc: stable@vger.kernel.org
>Signed-off-by: Zi Yan <ziy@nvidia.com>
>To: David Hildenbrand <david@kernel.org>
>To: Zi Yan <ziy@nvidia.com>
>To: Andrew Morton <akpm@linux-foundation.org>
>Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>Cc: "Liam R. Howlett" <liam@infradead.org>
>Cc: Nico Pache <nico.pache@linux.dev>
>Cc: Ryan Roberts <ryan.roberts@arm.com>
>Cc: Dev Jain <dev.jain@arm.com>
>Cc: Barry Song <baohua@kernel.org>
>Cc: Lance Yang <lance.yang@linux.dev>
>Cc: Usama Arif <usama.arif@linux.dev>
>Cc: Kiryl Shutsemau <kas@kernel.org>
>Cc: Balbir Singh <balbirs@nvidia.com>
>Cc: Alistair Popple <apopple@nvidia.com>
>Cc: linux-mm@kvack.org
>Cc: linux-kernel@vger.kernel.org
>---
> mm/huge_memory.c | 7 ++++++-
> 1 file changed, 6 insertions(+), 1 deletion(-)
>
>diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>index 6305b4e2a6b68..91f3c7e7a044a 100644
>--- a/mm/huge_memory.c
>+++ b/mm/huge_memory.c
>@@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_mapped_walk *pvmw,
> 	} else {
> 		softleaf_t old_entry;
> 
>-		pmdval = pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);
>+		/*
>+		 * The device private entry stays as is since GUP-fast
>+		 * never follows it and folio_try_share_anon_rmap_pmd()
>+		 * below never fails for it.
>+		 */
>+		pmdval = pmdp_get(pvmw->pmd);

LGTM!

Reviewed-by: Lance Yang <lance.yang@linux.dev>

