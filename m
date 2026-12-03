Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8950E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ehQ1sfX+
Received: by kanga.kvack.org (Postfix)
	id BA3B96B05CB; Thu,  3 Dec 2026 06:58:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B72906B05CF; Thu,  3 Dec 2026 06:58:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EC8C6B05CD; Thu,  3 Dec 2026 06:58:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 705F06B05CC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:58:29 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0E1EAC066C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:58:28 +0000 (UTC)
X-FDA: 85502524296.08.692EDFD
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	by imf05.hostedemail.com (Postfix) with ESMTP id DDECA100009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:58:25 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ehQ1sfX+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.242 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796299106;
	b=ZU1JzmGHDKCEoIaGyXl2X6bT18sl5gNm+uk+GaMTQAKOBSozu0eFC3TuALxbSq52aIqPnk
	5euC2LYdcAiu0ABUuxMv9ykm2FwCoXs/BuapYHrtMTut+/3vh4CMqM7R5dAYJt8Yc3fznL
	5NRP9zRxbgQl9/1NnAUKnPNhoPqKtPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796299106;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H+VZ68acM0iJAh8+w6X5hges2xwpKi0ZzUk3qCuxJTc=;
	b=xXiWxxl8/PT3ZMK95gAxZaMBe/VSNjRt5+4oNcaALYi6Z9pR6+E3H/gBRIiI9Qbc492tCL
	RhGUYYLw0gVSnFlvyWVMprYXZfS8mpsXUEkL/heiuIxS07BkHx7kGNk7Tb+Guz8kPOlnmk
	kmiYRjC2ZD/bLv1fp8UTOo3eDQXEOL4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ehQ1sfX+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.242 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=LtNswJr5c20bf7z5BGmTiTcBdP4fBTIxJpP9F3IvMuw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796299104; v=1; x=1796903904;
 b=ehQ1sfX+cTEMtYf6VcRHppq+7AVEYhbkSszq4N6d43pUc4p4hgiBq9mzeG63WJxyaGm8KJMh
 pOLY19ao9quNR4FJ6kiu/uZTa5pTPMaRWDsBI3w9doYF6aDha6WuE+F8v6IFWSUJ06fghizJ9YN
 88wa9wHBoCehQ3tr/SnP+9S8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4fa716cbd2977bcb;
	Thu, 03 Dec 2026 11:58:24 +0000
X-Mizu-Trace-ID: 4fa716cbd2977bcb
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Thu,  3 Dec 2026 19:58:14 +0800
Message-ID: <20261203115814.30106-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-4-songmuchun@bytedance.com>
References: <20261201115651.3400202-4-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a3gkiicbi856qytp5q374gf6tqj6cmut
X-Rspamd-Queue-Id: DDECA100009
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796299105-611892
X-HE-Meta: U2FsdGVkX1/IsFX03SUuDhnP1YY977yb+63gXcCfCoNzUbO90GxD0JHSf609Ki3pXUi+h7H6590lW+yf2Nx0hwg5vY6nFOzfMrsiUp0vFasaazLQxt6Wyy1LJRiCed0wlqO5Eky/u9KkHkXejuiqZkfAJ/680FYG8OtYKTO3+Oq42JhO3Wls/o29M//1+WmVuUTbwOiCJUxIi8VCupbZth7WQEYTsTecKOsRBf1heHBqoFtPhQI5JveIaknHurbhQnnTAoABP4TSCbNbBer71uL5q7V1bxasr/l8M95Z8IJyfX+xN+QncghQ9DrWp8tBFcWDQx7Vt4llcnOUZ+Z5+4aAkWupHGU2nfkutBWgAJmGAhapVGt8JhqNGi8DlDx2O+4jl/7DgRXhgwvE/w8xqQuYgs1uw6O7rDDX0SgHrBY2CFURXcD6Uv8Pt5nsahXdEXQA+DsO5O4lwaMEnjI2D4swVNyO7EphUoHuyb0xuv8SMT+RWj9ggB4iRjP0WuzjDGwBHlKvkmrVmcRsOGc+jmYscedCkmKTvXCU0CcLwm6JN8guLl2jI2DU1HW1xx3xP76O9bSktUOZJSMTGVDL+K67ZaFD6mufI+zlgVxlIRjbXqmFZ40jdBSiNU+l6eSIeX9cnK52QH+byHmKtTSVcVL+VaiMjz00CWIp4faqebxMJxB/Z+JBLLyIxqbG8tjxHnI8N0ImIho3uLA+AZ98/JhP4uPyzf1Ze4iLoKzPQ4klXao04NU0X9Pl24giVXzF2WhAhwairiIPQOgwTt7Zrew6ZQIKkbTGSvDF3alANuNUqa7Nha795s8pKW8CHRq1/JWDHA3KOt7rKyF7TcjYIpK/cUaVMy7TSJJaLlBTa9IDzv5Cw8DLwKHLIKqF9pvYWEN0JoIf+LTuQsgdRleyLrISgCjIFtpRXgFEAzOC5b7mODVlI6Ct3Kp0Nfr3dNdWwsIuQYBFLTaDBhZSexi
 1BvFXWnL
 FPmxLSaMLX5HZQS0qWIkMowSrxyqAXKdGD9qTXlj4ubzDwtH8n6d6JbiTRJrDJZwhetoe7CpMTX63whJP+h6NAzCsTcYVKJNfPqPTpKU06io+Ld9JZNpoKVDT1+9tiOmgjoq1gHJFBetxIXaxxXtXnSgj/BAww1Iy6ZUT1sjB8yy07+m/LnZepR0s/qsfQH0/39gm5V3ateCeMl02qrH5LWkpUja50ecoW5/tjlV/1nvM/NwcI03jOhfG7U1Xt21fnc1mCEO8/Du1H6by9y1+HhW1Y5Qr0Sc8Sm3kNukEg4hukuJeTxK/aXL7vypU2cWCNwU0tdX5T9fLP1LxFCFDBmo6RCUMW1wEih0adLBBSqu64MoyGX7jl/aRVMgWXSESUAQHbf/jgV02pSlqZw1yy/fvK2+yaQH5AiWZ0xv0/t/CQ0wHbyk4Tpboon+UMfSnDOL52VRQx600BDCw77zlQ72MnY1x5tsTheedzHCXX4xYOItUgTxFb9MnxAqyFsyZi3FoLBD0I+IQu/4OolQuLxQKfDSDmkRoiqBBL90LD2kLd84f9FLltYfT8utlWvwyul8oKVNdzgpqP//RvPkhxkynUyyUNPYeJd3KBMMi/YTX5mk3g3fZn2iuRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:47PM +0800, Muchun Song wrote:
>Generic vmemmap population rejects existing PTEs in optimized tail
>ranges, even when they already map the expected shared tail page.
>On PowerPC with 64 KiB pages, multiple sparsemem sections can share
>one vmemmap PTE, so successive section population may encounter an
>existing shared tail mapping.
>
>Allow an existing optimized PTE to be reused only when it maps the
>expected shared tail page, without acquiring another reference.
>This is needed before PowerPC radix can switch to the generic HVO
>vmemmap population path.
>
>Factor this handling into a separate helper to ease a later move of
>the generic vmemmap optimization code into a dedicated source file.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
> 1 file changed, 27 insertions(+), 21 deletions(-)
>
>diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>index 4ac4c09b1bf8..6ec0cac8eab6 100644
>--- a/mm/sparse-vmemmap.c
>+++ b/mm/sparse-vmemmap.c
>@@ -235,15 +235,14 @@ void __meminit section_vmemmap_optimization_disable(unsigned long start,
> }
> #endif
> 
>-static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
>-		struct vmem_altmap *altmap)
>+static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
>+		unsigned long addr, int node)
> {
>+	const unsigned long pfn = page_to_pfn((struct page *)addr);
>+	const unsigned int order = pfn_to_section_compound_order(pfn);
>+	pte_t entry = ptep_get(pte);
> 	struct zone *zone;
> 	struct page *page;
>-	const unsigned int order = pfn_to_section_compound_order(pfn);
>-
>-	if (!vmemmap_optimizable_pfn(pfn, order))
>-		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
> 
> 	/*
> 	 * Before slab is available, vmemmap optimization is used for early
>@@ -257,7 +256,10 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
> 	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
> 	page = vmemmap_shared_tail_page(order, zone);
> 	if (!page)
>-		return NULL;
>+		return -ENOMEM;
>+
>+	if (!pte_none(entry))
>+		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;

WARN_ON_ONCE() sounds good here, like Chris suggested, may save the day
when something goes wrong ...

And, yeah, better to flag what’s off early instead of staring at -ENOMEM :D

Otherwise, LGTM, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

