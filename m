Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34CBA606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=fCEhJZeQ
Received: by kanga.kvack.org (Postfix)
	id 5980C6B05B1; Mon, 14 Dec 2026 08:16:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56FD36B05B2; Mon, 14 Dec 2026 08:16:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AC7C6B05B3; Mon, 14 Dec 2026 08:16:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 241BE6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:15 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6010280394
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:16:15 +0000 (UTC)
X-FDA: 85542637110.16.9FFFEE4
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7A930100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:16:13 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=fCEhJZeQ;
	spf=pass (imf14.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com;
	dmarc=pass (policy=none) header.from=ideasonboard.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797254173;
	b=HVQZAidkBwIfdjS7wHA6ees+A70EhvttfvdW4oDuWlW0uw3ARs70yPFewYGYXJrkjCLb9j
	m971tucB/LtFiOUSzn+gYeyg7jAgjexdUl5TqynI8jHudx4bYR1DI7Y7uum9N10Sn/h2Nq
	6d35pwgoDRFnXSK/TzAW9L8c8Dr1Ceo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797254173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/kDAkAibVhbDmzWH/6IL7LGJ9p73XoM7v2o2umB15AQ=;
	b=7eMZdgNaONWKetMU63+FzToDyL80YKxqyX8coTbwNxtBhfBNq7xMjtNlNLocWf9yyAdl5A
	yrj32tyy1QQMJc2HLpYmMLYgmkpqb/mvY8tyvzj57vD4e3JnnsY7d0ZIzLHr3RjlFg8CcA
	Hey3dlBCbjmh0mXWHXLh3hyMawwdVp4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=fCEhJZeQ;
	spf=pass (imf14.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com;
	dmarc=pass (policy=none) header.from=ideasonboard.com
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 136A3C64;
	Mon, 14 Dec 2026 14:13:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797254000;
	bh=CQh4UaxVFqUpoINrihIeOTIu2tjPwOukhtH/5kZd0j0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fCEhJZeQoPtZyM+Ihp5oC0qxo3YGzDGA2o1DBwJnOkilkqaBx396NAbGzaKFe0Ftl
	 8KjQ5z/rAuseswBiRS1OsT1SwcM5Q0+M3/12AKeCvzC6e++FEvk1zinn8sZ1JEXNvF
	 +NgeLa69iv7AnBAwUX+nMtqN/tOw6ebFic4CEvIk=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Mon, 14 Dec 2026 13:15:53 +0000
Subject: [PATCH v2 2/2] mm: cma: Pass ACR_FLAGS_LAZY to
 alloc_contig_frozen_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lazy-cma-allocation-v2-2-699b2f27708e@ideasonboard.com>
References: <20261214-lazy-cma-allocation-v2-0-699b2f27708e@ideasonboard.com>
In-Reply-To: <20261214-lazy-cma-allocation-v2-0-699b2f27708e@ideasonboard.com>
To: Vlastimil Babka <vbabka@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2240;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=CQh4UaxVFqUpoINrihIeOTIu2tjPwOukhtH/5kZd0j0=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrH+wVvSBuRHcnNJbE7O1cUog7FHQ3rvqJq8N5w
 PBw18MHHoeJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCax/sFQAKCRDISVd6bEV1
 Ms6VD/wKGkW99xcu6BpbzApEZAbLxRlVHSERRUkdqu+o/1CLUufL+l3wY+83NhXBtFbu/qMIoXC
 /tEbzzkmUnYtO5vhvCxyn8nlAAhR/PBdNJs4EoEqZu04AiiCoSv8SRkaZCa0KmNG2KIOVTBRQfu
 +rV1gq4PPEaprrfhfhMcchvtZF6hxOoEFSd0MxTA8h3pW91QYullZn5cm+YTKYb3y3lvGquwRtD
 YBCubGyT2m/9IfyqvjZEXWSndc0xVYInuqjbc+RQUPan85fI8TSrJ7gk3e0vNJr69SBELXye5Cl
 OcF/CUz9Ya2wgGDIZ8iEJqbO7G0XZRLnSq8QZb93/i+0piqG/McgyL/uTfwojse+qkiiTbvg0Ch
 +eMSSs4wVuia8VoidBQ1eBsZquubaEZk64Wvso3+57O54CB713i+BDB/PUxSyoc6Wqy6seHHFQL
 3ixKecN7/vb8lztXpqFmhxCh5d395yO/3DQUk3O0vUiON6QXqf6uFV+Lrc7KDPvwhK+Zw55zzcy
 AKUYD6VH00RjT8NuO0YUGHfePq80LoNeBgW4H0LzWhuDa18dxHIZGf5aaqNkCMDixDOm/8MbSzc
 EdqZ/9bAKPXQAnqBIvWfnYlsPJ3ZBtQmP2nyxYUvj+7dom8uaH9SFRpC7SpoOggY8+4uMo0Kj9W
 gRr5Q/+fAUiX4SA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7A930100012
X-Rspam-User:
X-Stat-Signature: 4ohf5yxzi6tmiwoxtc4nk7ixde4193yr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797254173-139755
X-HE-Meta: U2FsdGVkX1+rq17ABm7pOhnKwlHIzNfnUjsl38+4XVCMaZyMQ88UxIe/XYhdUcwxChpgdQg1IdbnosQGk/DrjclgxwqUfvyFvCe4AX1ZVSp2Mwi8036eVQyQ3OZ4tqJVvY+zL1xR40W/2rGoFxtx9CLcDBwLdDeFUsd5/zXglbFi071OmoHIeW0zG+EIXDK9KxHte9B2EKbToBHrA65m8NLGLEpOBoJCyh+Et0MD6gYaJWBrSrIe/hL6wOMizTgMifB7+HWebZ9YpF3EPpX1crP2yiZTV1EvtqfK5IlPQq9uIMu4lI47JK+8ylGXJIby3BBvmnf0QLftNxMoqfimQvonkEyOsMG2U6AqKu12wo0sjwUwRkIaXC99DrbTK4zW1nWgHuhw+O3FJkCTd88ujwXyK7VNhDVMVKcE4OES5cfFgd/VRLPAzKugQyfxuQ9H07Rkjm+5LOsvz6LBXzTW9hgtQCpsH6pHpteW+k0PvXa7pOyIvwdrU0f+Xa/i2zKu0YFDCHopHWNYmIEYcuLhIJet7vr6h2uxoBRI0o8H29L0HilsAuKkUcA6OoG5rUwv6YPz5g3i2MsXfxpTHJrLD2LH0FEHSOasa1pDlZJ54GsYUaSHLEfKYlyY5Ay2MQgzuFQVCFWVbPK7TSvNcNaRSJQub3ei/N3J56iiECPOQSsp36EjTfWiPgsYESHJpn3sWLZCEzVuE2TupYjBgkAz2MmiKhgcZLEy+Xc6lmGlBNPfqWACux7XFwBq8w9zOmhVeIAfFuEFbaZKXSsqpBN1J1AB3QhEKYeJxbJkmr1UNSUn8hWAXx8NLxRqmlWpUY4ylazN/6pwjLJdE02CTtk1ntWfvgK9Qf6Ep3GJJhtd54FeFYV04dR36iPRt1MODkxhDuWdTvDY7kDrbGMxo5srQDiSKGTwoBqQIk8rfonvfaBnE34HyP/fBmqgoNtATcv/m3QkNfSPyiXYBhDv1sx
 doYUToGE
 6bKC3AhycRqGobtZxbx92GvSuom6UaPCR5tcmKlJznQubJ3rQWLvvU/x+ci+U2t5PDJJSwnpAO4RGJHzZgz/7/KUUMyWkEpwnYTm8NCvhTS/02g6GSMKMRazRefeTtlBAwm21mgRvI1MQWOpw+GcC3V7h56ZqSZl87bbyc8M3yhOgaaDrrKtIzVbWMOHgwnNeFtpcZ5ExIgkUYqJRooyFADqJ9ZLb5CR45peuCrVrhNIWwc4NnBi2H/4giVLbMBQG+9RhlCStrEyT15kIaeh8XC6cZZRQ25tsEwReDplotjyKsg3g7ped/Tskz3wJGxx6QIe6Ws8G87x1EU5AS4KNY5f/tVL7J/EaLOros7UplYR2X96dftY8Rw1JbEmhnthdxN7ErkyC4MNOVxsICtqrJ/l45T6GKUaJeiN/w5J9AmLvMbumU1UKO/ge5vHfnieuPJiU9ZZ+izGYUO0RAnMVPr8I1o1O5LKNXVVimepl1gkiBvsbGThVGhyI1A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Re-work cma_range_alloc() so that two passes are performed; once
with the new ACR_FLAGS_LAZY to try to get a successful allocation
as quickly as possible, and if no free block is found a second pass
without the flag to try the more likely to succeed but slower path.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>

---

Changes in v2:

	- None
---
 mm/cma.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc0234045184d55ed902c05e48ff18f3b1c..596ae03d05e0244e734202614fa3b415a8853c5e 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -711,9 +711,10 @@ static void cma_debug_show_areas(struct cma *cma)
 	spin_unlock_irq(&cma->lock);
 }
 
-static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
-				unsigned long count, unsigned int align,
-				struct page **pagep, gfp_t gfp)
+static int __cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
+			     unsigned long count, unsigned int align,
+			     struct page **pagep, gfp_t gfp,
+			     acr_flags_t alloc_flags)
 {
 	unsigned long bitmap_maxno, bitmap_no, bitmap_count;
 	unsigned long start, pfn, mask, offset;
@@ -771,7 +772,7 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
 		spin_unlock_irq(&cma->lock);
 
 		mutex_lock(&cma->alloc_mutex);
-		ret = alloc_contig_frozen_range(pfn, pfn + count, ACR_FLAGS_CMA, gfp);
+		ret = alloc_contig_frozen_range(pfn, pfn + count, alloc_flags, gfp);
 		mutex_unlock(&cma->alloc_mutex);
 		if (!ret)
 			break;
@@ -791,6 +792,21 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
 	return ret;
 }
 
+static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
+			   unsigned long count, unsigned int align,
+			   struct page **pagep, gfp_t gfp)
+{
+	int ret;
+
+	ret = __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
+				ACR_FLAGS_CMA | ACR_FLAGS_LAZY);
+	if (ret == -EBUSY)
+		ret = __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
+					ACR_FLAGS_CMA);
+
+	return ret;
+}
+
 static struct page *__cma_alloc_frozen(struct cma *cma,
 		unsigned long count, unsigned int align, gfp_t gfp)
 {

-- 
2.43.0


