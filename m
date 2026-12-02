Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDE56606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ZMwwhgDk
Received: by kanga.kvack.org (Postfix)
	id B2C936B064A; Wed,  2 Dec 2026 10:14:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B045A6B064B; Wed,  2 Dec 2026 10:14:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1B2D6B064C; Wed,  2 Dec 2026 10:14:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 855626B064A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:14:05 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0A9C6A7E18
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:14:05 +0000 (UTC)
X-FDA: 85499388450.01.73B41F6
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	by imf12.hostedemail.com (Postfix) with ESMTP id 216974000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:14:02 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=ZMwwhgDk;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf12.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224443;
	b=WMe7ZE6o3kbAdt1UnrBjFKu8tjq1yl47g7MI5jMaT/2VTpxJYdMMZ4CoJkCNE1qTJfdGIX
	dbs5dGc9S1rtfy2iplSPGvf6DPewAiIPyQU/8xnUT8dxh3M0LblTq2yUyPOX95FjvmUTBe
	6wf0JePbFxcIvsRubxtiIXKT5rzBNow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LveoBJfS8P4ZJTcDgzcRxmkbpKTtKEUmc2I+j0bQjN4=;
	b=1g0Ted0Vuj/1A2crIGMgEYAGqagzEdaldzNlsWWsm/4D+zt8T7XUTKh1Rc+mMa0+BFPUbF
	NaLZWCcCAMPOqtlYb9X/9ULYoRoykZaya0xh16NG8GtBhPwAzQP4cp+QD2pGGCt9DPfT/u
	UPeIJB9ci5LNvhFEIGqPDp/PLGSai9M=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=ZMwwhgDk;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf12.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 028D44BB;
	Wed,  2 Dec 2026 16:11:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796224279;
	bh=quGnnxkg5kTjqlTseR6azc0RAHq8irYP7ZaC3VXjtVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZMwwhgDkH2pj9MFpzUNWJBKrG3j+4oah92EXnwnublv/6BVsLgmBJNYwrJLk6RZNw
	 RWyReQ4R2pCq7LWwSDM2WtS6S8+AiVFMjVfD+/Hv+uRURDBh8NTUsqsdoiXgkPcuTv
	 t0tZmPVwFRWqOdWZF9U25QgIlCo2ndPAdrqJMYSA=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Wed, 02 Dec 2026 15:13:50 +0000
Subject: [PATCH 2/2] mm: cma: Pass ACR_FLAGS_LAZY to
 alloc_contig_frozen_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lazy-cma-allocation-v1-2-af432f823fbd@ideasonboard.com>
References: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
In-Reply-To: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2204;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=quGnnxkg5kTjqlTseR6azc0RAHq8irYP7ZaC3VXjtVs=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrEDWzaCuaMxjstCX53CBbBSls84P7OP5jhwN0T
 29wTXmWii2JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCaxA1swAKCRDISVd6bEV1
 MmbtD/9xuYpMDVQoCSpUyljwrf6nILwYCrdJWCCdh/N6UfyNY8WmE1mxrjqGgZcfXCQA92nSEHD
 +MeuDU4Tcp/zHkpY6ZxdmypJYEJCMBcvcdw0Z/FMTQM9edMrMBUReC+tBEwGCKPzZL9jd4kEcQf
 NhbhdmPAwnZuWjCnOZvBANIFotyk9wgtXAI/mVq96WFU4M7+hKSBJC4XyG4eVimfuJ9ahoZ56TB
 bH8Rz5+LgeAddnc/2FE6seHXUifzQBc72dYkeA2aUUdofD6FrP4QFZaypzgN46xTBrvsQzlrAc4
 x9MKPDVQ43adD7ETiBGEUtFLZ8wcEJa0i2sfUgWWd8x7AIK+gNurB7iLgZk1uwxhmNDCjurY3cT
 gvVaaC1AP5BKWgqLo4AT2hks1QzzvWbh/oKEH8eVekfuPk5ohmqyQRhN+1Y7o2L3N5Nk2+DbiPS
 xS9W0qY975lsfEgaMF+WH++GpI+PZIeCMet/31p1A0xbV1AQ0O9wnpT7OTbVUXM4d21GH7/pYC+
 xv4Z311i9Ie/MfLz8xkiQE2EPHiH+IHcaJQFyX8UFTpoHl3f6qFwZpsyiEHLT7WQ3rjBH0N2BIe
 yrA1JIZXHxdjHdPmqdHBrP5NsqLYhO22yUrCsuL+O5IL1gm99YILT0OT7ns6XgryqrPrep6JjAS
 4d2kd/dte+yZw6w==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-Stat-Signature: u35xeqtksp4gtgaaatp8bs7i84aciyj6
X-Rspam-User:
X-Rspamd-Queue-Id: 216974000B
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796224442-388678
X-HE-Meta: U2FsdGVkX18owRBYm4w+EZ8VbSlXPcJ/pEg7xVXyh2kTLS9Ut0ujLX5m+otMpZ8UoZVSgL3ewcyYawESG+hHY3v/XD0+JK4KfVHzjQznkiT4OHpeYAKbxGtQyCfzxGMAIbXgyXljEmpNIiUKIISqyWOSnoK5zjcF/l0UTKByqqdkd3uF19dZD73RqvYMsNsRRCJR4eOJ6ApZKT7uuzzu4qEwA6tc1AY0WReW16phXiA61XWTsdbTVHHfP+nDnfg393pjjSPu3/Wjbax9Sk/IIC5Iuk4rK0oM5MhGQY2eyNBFqRgtgpUcYIaZbVZt+P8AN1/JzbHr9tgKJ3YWtSEnkkegKG4dR43wP4NeVO5+dCYj5iY3Mv1l4Imwig5OhGiWqjtpibvO9Znl60h55kgzcKoQQCEXlbK6fJHS9gEed0KaBZIhsccc1hhmC+kZxcilCcwaFCpveHd7c/yMm/n+aBb88gvifmGInWrbRsBNlrIyDfrmyp+9zY7/ciNLzZTcfv3Lmcwk32k4loveOTHwc6Ui2ode+NMHI2p/aO4pidr+yOci5+R0LsLAqyjVffvz3O5vZ0Ya6UJWIELncQzad7Az7c70lmNPibSjbpyCki5/PBcsWEAFnlwF2uyVPs5Xtrd+JoDKdk3nwro6RzvJeMOnNICF5TCONKzxEd96xa7EcQ1Mu2L1kDaRJBEvR32rTmH2GEQDMEDqIvJE0Ir6rrsCXA9Tc0hbjV8L+4G0tabBTgZiBhjKm7MghbiMxeQEZvf8G2s4ah/oqXKR8cNGQMP9UVLkxnEID6c5LJczcf/DW+sQRp2Kb0FnII7cYU3rzx+WNz3G+UoT5REur6Pjac5HqOFsy5dyWBpE115wxWm7Q9o/IrpGuCvtEKckhv0DvcbJ/pvwtMVMK6hfLQvQ8ZIh7doSd3H+pAP/srhwgU0xlyqxfIOcJr5niwIWancbEyg+mDWkJbIfCwS1FUH
 QDnLrIP3
 fs+VxAD0UcimG/E+6mfa11k6/beQWzYKrLH5n2yjELH0HWPQtwuX7eDxuY4qMrsOyK+epq2frC3RCOw/Bb/yZeDg+HZ6sFL9dl3au2S91A3N/pFveCjwXQwOE21U+ZFZH5CrD81E4P8W2LAxNYgZ2mEdqHhNKz+ElEm6MBVN0s/0MhLbiANp9PdrLhxuhBVTq9QdMzmodpL6VOVs2IYr0nBngR1ZKYdLz016vYhQKLIpoKS7zm6U5vXSzjuCQO060+nNZ0mwKarBlRD+6kFP/mQq6CvxS6kbaM1w/UQClIgmGvkW7Ez/cVj0srTgXYKOjKjmmSdDOJI/GMaO37QkPNAbhoqsfIeDr9ftseH7aRzRpfO9aDJ5RLvfi63pCui/1+gKwOgkuhasUBYOqSXVfKE07hWaaCSeNeQEq7J/xzAjVG6GV7AUyXTyyxKXG2Q7W/h2AElkvyUHIlUKGOtLDC1+CI2KbR7DpieQjZho87zozuwZRVu5nQ6BlKQ==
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
 mm/cma.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 0c97aadcfea4029411171dce3760d68de66047e0..22a9c203cafb9dab38ef4f1441442f99e4e7ba36 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -706,9 +706,10 @@ static void cma_debug_show_areas(struct cma *cma)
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
@@ -766,7 +767,7 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
 		spin_unlock_irq(&cma->lock);
 
 		mutex_lock(&cma->alloc_mutex);
-		ret = alloc_contig_frozen_range(pfn, pfn + count, ACR_FLAGS_CMA, gfp);
+		ret = alloc_contig_frozen_range(pfn, pfn + count, alloc_flags, gfp);
 		mutex_unlock(&cma->alloc_mutex);
 		if (!ret)
 			break;
@@ -786,6 +787,21 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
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


