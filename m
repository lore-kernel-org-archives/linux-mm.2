Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A12F1606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N71b5/UE
Received: by kanga.kvack.org (Postfix)
	id 2EF716B05BD; Wed, 30 Dec 2026 14:44:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29E2A6B05BE; Wed, 30 Dec 2026 14:44:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 166386B05BF; Wed, 30 Dec 2026 14:44:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 890016B05BD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:44:30 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EC0EF1C43E1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:29 +0000 (UTC)
X-FDA: 85601676258.13.D02967E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5A4EB180002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:28 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="N71b5/UE";
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659868;
	b=m3xpSPqFeAPONzJApF76aY8vwnnC5tx/VMjmdlQCW9DdVwp+8/5C/zaw36N2612cuGpnup
	DDw1Wu2Sa8j+CrQIEUuUAAbYUPdmZXQeg5elbK6JQ8KfSo2XpDrC8fKPSMn2loxt6w3SA2
	OxYtJDNRdvA2rgxUpsmKKOJ6R4SYLno=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659868;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cJrRGD7fJ2JWsGruL0B33xvy+yqBIj0d4h8srhLHNf4=;
	b=JAIBIk2BRF4rQRZnq0izxc9+HVEuBwesyvdaQe4Oe0+lsUnguCL2tdxDnttw87JYf0F48P
	ilay4tQs9BwavC95SRlMFTQsX0I5P1Z0BGxajD6Ut1+F/pXAshNj6CBPNnTRgR2tFVEaeY
	Af80JpoFQMutdbkXRda838ZZtrEcYlA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="N71b5/UE";
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AAA7C417A2;
	Wed, 30 Dec 2026 19:44:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC14B1F000DA;
	Wed, 30 Dec 2026 19:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659867;
	bh=cJrRGD7fJ2JWsGruL0B33xvy+yqBIj0d4h8srhLHNf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N71b5/UEaFjQz8hSOhyDxpC1fROu9I1WO8NI6uTh4Xp8hNg+s5UBjv7FEDDKqDoYb
	 D/fHnzJBBQgIqHU7X2WMll/+mJuR8q/2/pVfOeYBSFtg7vkYWO8eswSK9yscvMwQKi
	 QtnbRnYOuWjXKQkAjzM3YZ8PYTymhsgvscaiOvPQDF9M153I3tnr7BVV/AGzcjd6+7
	 CMNFQQObUagj9rWCn8EKU9LcFWW756r6sz0tJAfLN8BtUdcoCgPJWDwhgdLJrFNiiF
	 R6oTSRU2AdRz7Jz5bOzI4PDW69GmF5KUZH+/AG7TrBsfv1M8FA8p7FUtba/k7cntXM
	 TRo7zfygMzFSA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:21 +0200
Subject: [PATCH 07/39] mm/page_alloc: don't export
 free_contig_frozen_range() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-7-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5A4EB180002
X-Rspam-User:
X-Stat-Signature: emnatxdqzihtewbdbjfo1giz3rp4ykxs
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659868-727580
X-HE-Meta: U2FsdGVkX1/71qogmxDmQ9F1Z6IIHQxWWShrmQeyQSAdx/h2zC6SX4c890xRvpsSAkd2Xbz/dgbwPFlrh7qyTZnbjEUxUGDz87bAcAQts2oLiHem2J1WK0J8GKeC8qwuZ68kzuEh0CPuMK0q4F33/CEByif3heTYb7jwX29VAcGPGWe1JkgFzkKR/rsqoUJKQowSg9ugb8g7U0N/pRz1dTEdy9W11bRRNvRYHXfFEzUvtqCLg6va6+GzAmG3IUUvYMRvzy0J5IByQS3ymTSZJBDifFSlfzNJd1S8l1d3unNl2haIyhfJtZ9DLMqcCukGO2NBlAIGsjpwitV8SvYdMRgvK/VMaXre8tBFllEl63hHKc6RBs4UrlVvniiGXNiBStRBFWyUfuZMMsvLIk7T4XtZ7qZsx2r4wLmvSigOE8fndA63Oc9LHdkp8AbNeOCATBaMXt/6XDJnvo2RK+0Hh1O2yuUCQDqoizavOdrvrrMbc9b0SX926NVsTBbNYG92KEBxC3uFotZbsgLecgkvCpcoCk8dZElugwA9v2jOTfNRh0xflE3Wzw6UEuoo9eI7nK7l8m/98fSHgIw/2/ALkk6/oEllpt/XijiFDCHaR4TXccAAMjaDG7A3fU0vOFepj7NnYMjtIupjKPKQmZW/Isi/kVndUR0J12YuqxUGxbYPE6eIDJQIdTeanDUbFQobK6rQLIOLWArEs0R56Xm3rkDFBENW31xNZtVC+2/VoB7heWu15tPwjlFxbpFgmJepWJkfAx9rxgO1ughKw4mKO33Z4JyaxdhOnYMN70RHCmNhTmPjJaYdYJVQpsPeNZAVCM3EDO10erKNsF40NEECThqYnltO2duuq2c9rBKlOL+7ZydA322Ckj+zfxXm3jQ7rDjv/cWr2sjw8E09lVKCK+Fx4RDMXVYpvmgDR+YbUkb/4hUlQ48WDvuXXHVRCIrKTPc3nTBifeDYomcwwJo
 PLtgBsXx
 OCxoZn/VoH6QscCXA5Kct3PzYOkat17L1AYLGrjB+BKJI4To65JkRmV0QBFEm3mShVqKhKTgCin/ReoBKXSwCggeReiS3MthAKBkZffRaCrucknAEwwmO4qUqcHsKV+fhmMTxEofW0DyGeiH8vvgRXE5tJiFplV8NTBGVUzHEWwyp3fpUBkUidUTYetS3P4HjIHyXO12HF91uzkqgo/zBQywysMzWo+fYrEPKrmVQ58HzWpsjBqRcWALhku8iRRinNfOQE5sI/PCqNa/ZIooylPDwfLHC14EqUJz+gvCSO74fyh2qD2fx/+oXHPTl9DCrYzFrUqbe1WnzEs0mf5qV451YmDvXP1ZPNs1pcBDnxjDhOjtpxpUnazTGlCTht9VzDJx2f11/ANVWkFxWMQqQ30JgHoKB2zopVfi96R5rkLCa+LiLU/odIzXs96Xz20HnpHNfUNUjxRpsDQpRqk8O/ik0GzHSocpkkFMSUqSA9IWKRcywZ4kjym56DBhNAHkIV2LxFFPTlf9+eQ0R08VNLZOJ8jlctbPwI7zFEVzRLnGI8q7PUBQyPp1m5ECE1yJfVJ5P/T5Htwyflkncpv684siWXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used free_contig_frozen_range().

Remove EXPORT_SYMBOL(free_contig_frozen_range).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 3a74f7959fca6..cc504c2f96823 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7829,7 +7829,6 @@ void free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages)
 
 	__free_contig_frozen_range(pfn, nr_pages);
 }
-EXPORT_SYMBOL(free_contig_frozen_range);
 
 /**
  * free_contig_range() -- free the contiguous range of pages

-- 
2.53.0


