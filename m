Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27D1E606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 06:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o+4OXLjk
Received: by kanga.kvack.org (Postfix)
	id 29B156B05B2; Sat, 12 Dec 2026 01:57:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24AD26B05B3; Sat, 12 Dec 2026 01:57:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 161D76B05B4; Sat, 12 Dec 2026 01:57:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E23BE6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:57:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6451EA0C7C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:57:57 +0000 (UTC)
X-FDA: 85534426194.13.D2F8DA3
Received: from mta0.migadu.com (out-233.mta0.migadu.com [91.218.175.233])
	by imf19.hostedemail.com (Postfix) with ESMTP id 47CFD1A000B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:57:55 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=o+4OXLjk;
	spf=pass (imf19.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797058675;
	b=EDVm3AW8Iv8UPEkjzc0r1T5VddKhywG/TXKswRS0qsCSt++uKxrwH4eJXLWa5Ggd5K0zOd
	PbZr9fmUuU983aCeTPjdWjjuNQRmlUBPsPg3Bvd0MQFyziUffWjBMhaaUQipA1kAe9wJLh
	tZloy3Qu6tfYpxeAE/QlccFzFvIDeik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797058675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q49yLnJofFP1MH0YHMr9AJGY3CIbW/2gQHL+e2lcMz8=;
	b=1cKJxEMNE39xvSsXSReSZB621yMgeQDW0w9V9IHVGVsXq8nJGpbZQGBFW1I9FO4y+wNEDp
	wbdd8P9v1a7AU2u2bdByK1kDPHsoG5fwY4QMvJiFBWHKvYe0/+WsEJ1EllmxVFBdZwrkZG
	MxTjbSixBVXGgEpdjavoCCJ3GTZyVQw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=o+4OXLjk;
	spf=pass (imf19.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=L592qmodmDpwI0K0YT/4XPpRcbc1x5Zb7MHVNvx3HUU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797058673; v=1; x=1797663473;
 b=o+4OXLjkCSTDP+4M7/TnU+PNUqFejhA4lFLmfiLwBgMg2p3LlZYA8Vp6lGsOST/L/PI+M+FF
 vitjnxrZ+L0pDZeRL8yRGREJSnQomPQvSxtXTSUKV/wHoj/D5rZyhQSCR5h/rLD4bjUQZUJi6kK
 Oa/YyDwoqwiKK1vPZ/8i1/cU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8b73e6953f7ea8dd;
	Sat, 12 Dec 2026 06:57:53 +0000
X-Mizu-Trace-ID: 8b73e6953f7ea8dd
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: hca@linux.ibm.com,
	muchun.song@linux.dev
Cc: akpm@linux-foundation.org,
	osalvador@suse.de,
	david@kernel.org,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	gerald.schaefer@linux.ibm.com,
	luizcap@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	arnd@arndb.de,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/7] mm: make page-table allocation orders generally available
Date: Sat, 12 Dec 2026 14:57:44 +0800
Message-ID: <20261212065744.40528-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210115613.2684136-2-hca@linux.ibm.com>
References: <20261210115613.2684136-2-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qj5nwjex33gwyhocup6rss7aiaejhpjx
X-Rspam-User:
X-Rspamd-Queue-Id: 47CFD1A000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797058675-921762
X-HE-Meta: U2FsdGVkX182wFVeDflvtgjnXdaOBcFBvw9YAmZXOcees0V2h680AIpPMwIGOJv9kqjAJXyUoFusIdiTExgxRDDx394BpZkSgZFgoEETvtMwz5VCu/HXRYLyd49Vyezfp8kU3l7aDv/6FMK/G6eo896SvUi3p1OYQfVLWwx1hDbl5FaMMgt/x2wNg4d82mlLrD6rEDeoJ4Q0/42Nmle2n7iLNliyH2fQtae4LsMjUpgI3vClxm4CdkiZDVl/3IATyTRNjwkvXK56QJvwgAaKe6i1d6wIN2wnIvSR2jS9fejjQ6k+9KpiBHDPTfuD2vgL8vLXNi8SrnptwPmdJ5Km51+vqUmyOxE4jtnhL7+8ndInMe7X3motAWJvgGUCyGzPotTcv/oydgPUs8AcILz7cy50pyR/nhM76U3hsPdT1ssgaRUHlLNMnAobwdB/h+YMHoQcxuh5ZXituDi3VppHk0/ZltVV1afoybqu0Sol1KzhWjvswuId4K+UiE66ohlkBrC2V/YfzlmWWGqASW4ies6uQF78AInD/xdgnaQ0okYW0Md0E6bzFZyPEp2DtvouCEGb1zSp8LcbKFuFOWsHl2bVzJuJpdvz1OI7T+DLcMtfTld1L1DkSwzVqf9LlzReDGIHH4fOI4EmVDHE8Tfe6Uf6kqxnT867pFufFAxd5D0NauNiw6WLHfh/97FtvCV2+AQiscqE/aYRR6OiK5yUHCGc5ZZulBu2WTQzkzWFclVe3/e+HknkxGvE39f2zaE2IxRAG5gAlR874Y4vVNnJUx81W9GZ42c4OcJGWqm6a5EjR3t6/wnhUpPnZ6hInsH+W75MyTaEmYwHmEePo/lMbfTsxvuyhgB06JNdNKojCo6jLnmf7kPgSFAtrV0MXdvb6huaT4wV/9CtIA0goL62VNk4UPIYnNAPldz69DkFVvMoZMGaNdHJfb/aJo8zWJFE446dFIvJkycKi581Q99
 IPMY2hqC
 6RuEqVeXqLCNK2pT3qsnKzHqACpRw+2l7VFkTNCo+bJYnePm+ERy5tu1MFYbfWsYE8ncIr+qCiY8WDzrEPqMumbKe5LsxWCz41Vow+5gFXpHg5+22zDju/0JTi4pQau9lD8l19M9esRzfptv8R/ZS65lMDL1ykFI0RwYJlOUj1OWOTPpMzPjfiYmQX+XA65Ceet3mJROwRxbTq7XqUm8XlAN9xG3UCRgyun63fQf9NqN31MlV6fq9mcIf6U4aNRqyoPk2Tn/SXpwJ6gznCme3NUSt8j3Sbq7K8I1G8XcXStS2nnZ1+Oc8WJjO8sXmSPrSaEqJTx/OeQo27ejASgLM+3mwAP0L/HgihgHRnTKa2gVA48iLDQeY7QMEpa42h929B84eMNcXg2kmbRvixljOPC+XMJXAysZmVMMFv0fi8d1HKga5bdIEdLMa3rIG/0aT+R1gE29nFCEpizDPkpyPjD6Zv7LO+qHIRR1YjIM0Rm4Q/ffRvkaHVv2yLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, Dec 10, 2026 at 12:56:07PM +0100, Heiko Carstens wrote:
>From: Muchun Song <songmuchun@bytedance.com>
>
>PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
>backs a page-table level, but their defaults live in
>asm-generic/pgalloc.h. Generic page-table users outside that header
>therefore cannot rely on them.
>
>Move the defaults to linux/pgtable.h, add the corresponding P4D order
>and initialization hook, and make the generic P4D allocator honor both.
>Architectures that need multi-page tables can now override the orders
>and initialize the complete allocation, while the default remains
>order zero.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>Tested-by: Heiko Carstens <hca@linux.ibm.com>
>Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
>---

We now have:

    Level   Allocation order   Initialization
    PTE     0                  kernel_pte_init()
    PMD     PMD_TABLE_ORDER    pmd_init()
    PUD     PUD_TABLE_ORDER    pud_init()
    P4D     P4D_TABLE_ORDER    p4d_init()

I like the symmetry, nice work!

Reviewed-by: Lance Yang <lance.yang@linux.dev>

