Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89B97606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBPnH0CL
Received: by kanga.kvack.org (Postfix)
	id 6E3686B05B3; Wed, 30 Dec 2026 14:43:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66CD56B05B5; Wed, 30 Dec 2026 14:43:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 561C76B05B3; Wed, 30 Dec 2026 14:43:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2D0B36B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:43:41 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9E34640C9A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:40 +0000 (UTC)
X-FDA: 85601674200.25.3B64C41
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 01D9718000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:38 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iBPnH0CL;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659819;
	b=nZ4mxX6fo9PaYwIWNG0w9uaLABjyyv28HnXypP85FhkKBZauNZrEC29lShyhEQBxLPEDmW
	wl21sTwqLVk2PMY8cB4OSYxbYSWIGH7CxbBTj5Cc5dnfAKSFXr/0UIKntiOEJzlKXuJR4m
	Gnwj0ml5qE2usn9A/sJSoIHaLYym1L4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LHfcu4CcTE1hk/3kAQwE0mBAAx6oiQuA1ONUr81Xh7U=;
	b=eAqKIQIe1xYNsgOOQeicH3ssND9CBufaIPfXjZgTfvePMaYWVc80krZWXQu0QFlwD5DhdW
	MMC90oCBaqrWPQ+uR97pa47NsAKHLOA2/xZv8KGefnOz94ZcbbX6SkC3IfgVN9R0bQo8Fb
	w/RSO7TzDsUUiQwJnc+JD4yZDaltoFc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iBPnH0CL;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4702940BA8;
	Wed, 30 Dec 2026 19:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687DC1F000DB;
	Wed, 30 Dec 2026 19:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659818;
	bh=LHfcu4CcTE1hk/3kAQwE0mBAAx6oiQuA1ONUr81Xh7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iBPnH0CLNJnvi1a56ys2Hx5q2pDopmwXqZtomlo07TC19OpDJKzWnQ2m0t0d/YqhU
	 TxHL4bgV+oO1Jgpq3oJ8VeRKz//ZIXpoMkFpANOhWToSTTaBAGXhrWOzPZiEUhrohk
	 eS38OkftONXx0Qy9TXQA/TKXw+iq4sDYZShn4+1VuVAfCwLleTW+Uz+xtKQaUNIh9l
	 reSdq7jMwlqFGVn3eAkpIlKBdtnz/YRVRFNLNDqIje0XlmgEJ1XGclhl436FzXCU28
	 YI3xsq092QoAWwrgzeSVzM997RXu8u9/smnxcSJbfRALXKAdLBicGOKu8waGBGEPas
	 zASSNixMSw9xw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:15 +0200
Subject: [PATCH 01/39] mm/page_alloc: don't export
 __alloc_frozen_pages_noprof() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-1-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 01D9718000C
X-Stat-Signature: 7ip3k3ixeggr1asd8w8aw7aauuk9zqhy
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659818-424470
X-HE-Meta: U2FsdGVkX19F7xguUum1/95ZZsT07BA5WqpjW8EbHdWRriil9FEqkuw9jG6nyn3gYaSzxwau4HCUD7eJGq1AzSX/R7CeV8lnsuEBzZxtYWUHB5nuP5dN7NL9HVqSJrjtlJsai9M1UFsc/L7tHvdCX7Rbd6ekm8ga01bcVEmd6KIhigfUHXafyJg6XglpxPqmQHUH4Z3aWi1WEmYCqKkd97aqBlvlZtSAPBBo7HEyOiU3X8tTukoL+A88xYE1M/ST2JryZ72C4Dv/pYkRHJ91Kkv8IXhDt489upRNvUWBfoYBib1qMvGucitWY7b72mFs/lsfIYnMPble4QUCoHFGOXmgBiH2SSv2VtP3UR7NdH6TzuW01BcJ/Y+S+yPKqX+8LAu2bee8MOwcnogAwAR8rslhGO/VRpDmTB6NGGB+kXKUMAayKOD8vg0mAau7+2HtY9uNNjLOcdJToxDeJbSgV+2FZyaeSpzVi0Wr80k7kFKRC52ZKFjTUOs+H9wdX9NAKRSkRT4g3meTMrKAukHQKu7Ufj1WMA6GddD1tjEP7vqzXYOGWUbku+F4LGDh9hA+4pIx0Amu85dUEAhcyOpIe1vBYsgt4WOmVvykLcxQ2RpbvcJcCTbWsXWwGJntTWhug8Ae1mitK2PMTWwjDP1+2Pgh83TPhbslhKNABfluEATzSDZ1RjBUIS9Me5tJssbQOXWDMAU/GTClFrq8RK5pBYnVOarD76kmqUktITGs3DQAlXrG6qLLNPkD4k5QjkPi46PP9gkFlNW3r7jT1oZJV6LrqH+XRH0er6Pi0C6hftFRxvzuBs9KRYCQtpWeO0xf+5Zn5tfyeXjr69S45HBYkj95+o4pAzEhz+vhio/+taGErGnaUZXuCrzuZbTOgyQ+4bL7WLl1187ZMRbZ39wQVIm64J526JOjfCHFzu9RUQhBSceWTEre5gsOGqfxiQg4GwwXnvZYrM8iZtK1yw3
 m6+rimem
 0jrxL4s1Zq+C0JDCCYmi4157JY6GqDVLgXMIRS0QGfZhNN4CqinOvvAFWF9jFvj/zSo0upemtuF9jbho5WFct1bQaRYUl6yXlKCg/HAmSKlV/t8+fGSPVazQ6mbcjHRYR5RPEmkR6cS0WUJoF05S7zJu/xhK2074DsV05c9pp50o/4aKQnw9jOmTXPwi5cMbNPpBdKta4M1p4XfgcRTSGxAJ8JJKLMYcmIUM7EeRkOGcoNCo/yw7BAxHm9ggIBkESze7DLVQNJ54L9D8P9JwZtGH3urCl3DB4BLSzsEksM1bDrp4RiWBHzW5447Z2eweDmSuROnBQcfOGxoGPALblMyyeVdxhxSs/ED0hxwCdblFSuHz5DZbhlE3HfwvljLlHqwtLif5+QcQ3eieVro9sILZI+ooocBugzf8oqaa9hrx7Krk0WcFWakMadFSOj2Xf2ise0AL6zUD6XOUYHKWQrGOI53jFr21kXQ9O6OQyg62UGu0KUiMjc5+cXbC/b1e/I3tlacgjveFjoofjM6mdBNopmDo6Q01yhwsY0ZzqhLZrHLzaT0MB8si3YdVWT7XD/Np9yhcXcUm8l3XQtR72xfR/BA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used __alloc_frozen_pages_noprof().

Modules use the exported __alloc_pages_noprof() wrapper.

Remove EXPORT_SYMBOL(__alloc_frozen_pages_noprof).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index eb64be8f8848e..12f668e4bb23e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5607,7 +5607,6 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 
 	return page;
 }
-EXPORT_SYMBOL(__alloc_frozen_pages_noprof);
 
 struct page *__alloc_pages_noprof(gfp_t gfp, unsigned int order,
 		int preferred_nid, nodemask_t *nodemask, unsigned int alloc_flags)

-- 
2.53.0


