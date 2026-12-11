Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42B3A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDmGEhW5
Received: by kanga.kvack.org (Postfix)
	id E59246B05B5; Fri, 11 Dec 2026 16:22:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E09AB6B05B6; Fri, 11 Dec 2026 16:22:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF8116B05B7; Fri, 11 Dec 2026 16:22:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AF67D6B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:22:33 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4895B1C45E4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:22:32 +0000 (UTC)
X-FDA: 85532976144.05.3DD1171
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id A329B80005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:22:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eDmGEhW5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797024150;
	b=YzH3mQLN00jvjmMFGcwgWeDtVOW0JvuW7pKbGCXZ3daq//2X9/xIp4mlPf4d2ZkO7v7KBq
	0ZFmpeQgTdV7Am5cl79JpOzpK2z1CqtdaAlaQnFLIf/5UJuKCTDuffdCJcVAHuB4/l/PHi
	/18Yn/VNx+u2wNza4mZYunhQjkRmeK4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797024150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5UMEuU8u1Z/CDSqu8YX2ak2WyUocA7YWx3xVqzcQFhg=;
	b=aNY0YO4zplsYGmzp9wEokGx59e9qECcfuHKIpZOaLxUAnBKEDmFZCY0qccnZgjinY1bgWf
	hTT/26b1bU1u5Sb0w1rrzGYoM1a1QqMT3+WW/URHJjLxL3U4C/Xr/hJJrWfhmPi05BcLfx
	pteR8K3onTGreRunz4BTxZNmbnh/YxI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eDmGEhW5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C14441839;
	Fri, 11 Dec 2026 21:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF481F01562;
	Fri, 11 Dec 2026 21:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024149;
	bh=5UMEuU8u1Z/CDSqu8YX2ak2WyUocA7YWx3xVqzcQFhg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eDmGEhW5u4JnE4W+lSEmXySNtxV+G1oP7+4/cxmz8nGj027wvFnTXqh1GZVNzGU65
	 ibplHNxSJSuwlvW32mQNYqjvtLwlfp7wx068I3+0PM8LiGt/n1d30IPsRJsByuaPKO
	 rC7a6f1EqqPikK/OdlRV+R6iBAsN/O8GGX3NisbKjrSeirHqqDK8d0QHgX4TncBr8Y
	 S5UpahnO3K3Wwv+9VQAg0gdwdqK9MaWzhtIvcpj7/xG+aq4lh+GF3/l1gsi/oYl3Rq
	 YyE29TrrExCshkPU321DcfRcs77zrROdu/a5iMJ1x/nI9McrPkW8eQV3EwR5ql0Tme
	 Hv9yvL7fXwf3g==
Date: Fri, 11 Dec 2026 21:22:27 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Mike Rapoport <rppt@kernel.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, Wu Fengguang <fengguang.wu@intel.com>, 
	Haicheng Li <haicheng.li@linux.intel.com>, Andi Kleen <andi.kleen@intel.com>, 
	Christoph Lameter <cl@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/page_alloc: uncharge non-compound pages before put
Message-ID: <axxjzFKjp_qoj5e1@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
 <20261211-pgalloc-ai-hotfixes-pt2-v1-1-37c5a6be380c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-1-37c5a6be380c@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A329B80005
X-Stat-Signature: isbiyajj4xbnjksjcueien7359oa1m5s
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797024150-216389
X-HE-Meta: U2FsdGVkX1+RNQpcONhhBCDbK5zlaEXM34qwLgcqxo4+KkD8w9uQOg8M82UFUaNeB2qu4sr/BzFMJiB4gaSL0a7r1b94TlHphKU1a283yCy8bJI8PqRC1skVvdn1+PR36eMfbNlMxN/q6DuBA6Zmrk6X4lNvPtcYK/WOIwsMTZgK22c26H+IasU6dpnDcJMfkInV9/fLPyQs+5uF+agEBLoqrNi904hboO4nC9GLGrz8IU7bbIDQ1BrxHxm8gshurqndWOVsLGlcmUq0RiWyQBHML4crVUQNzRnSuXzR/nxFw67b7Gg/J6JzMoVRpZ4NyxSWF36bPJ+XmfxwFhdqBUAD+koUymdigfq8eCaQr2/aeKTYNV9VykmR0YlDx2zkZn1cOQa2BAvYpfqr36IByse6C/wRWROMnTyraktz6wvUWAaPwkvE0YD6Ci6E8Ai2eBzl9jcUgcuHtoI0jzD0nkkWTZn3HqCPT/B/uMn8KB6+xh559jbvznG2MYuAm0E7diecFq5NeG039ybomvjdxuWKiCyiWxTihtGW/4IFrjCAeANAPTrkBRtWmQHE4GbwJx69OG+hDb70gqXFrMiUThghJnz8xnYeFhJilf4rK76BTl7weH7cxdZZzRDtaQhXmITracJaUqLTda0UhCmAQJ1MxKujWBSbKjvVYpmOCWXichmUGPNXHRpZ09TkhFTazb82nT5x6mYDY4ZG7HO1RMxyx1g2/Pjko2p7CjhI3VUC9OD6pmqkdbbf6baOsbRnjUSQ77VvY++J0fpo4ueXgPxIM515Lv0LVdk9AR6ALy6kwNBOdIAFqEKEwyMBM/OcyZujbBUbVoQM5xTGK9L1q2pa+DrDko5ZTEFW5ob4f3DAxzqmvfqieM7huAyHrawuESLIgirxajfMR/Z0HTnOHVharv0/r0AguthTdmIlONeOimEOdOw2U3CfjKAUPhX/valS9NBfrdR3yMIzWT9
 tc7XrYcQ
 e5sALZ7k+OR/fjEy3EDLCRMp/uauReGF83vORyzEo8vAI4vjP6eTsfploDvnm5Gqi9aL1/uHIM4mE3hf6obwXDS1Ywfj2YlNdgr1msR+nOY9ueOhAZ5pI28Y0F+66nZH5Ax9SadQmLRtx6VNXO6jhfLHhVKkaZiF5vglGjlLf4SbFyHeGe+VYfPULBym/kpmbogpJc3YBpcpRKJCyUzR5MdQ5bKQFvkT2rsQcki/Trubg0g4NSfEU7/1rZm561kJy5+9x18Ojy/1a3gur4hLiJ+KN/Nmu4FFzn97FzZiTkPEeGbcKb85kacv3is93wv1JUw/8bxM1OHi6s0pxQDGjftTHDtW17g/+bZj7Lww9JNBurlZ6ESo+cXGxSpk07ZI2mvzlrYVOGqS25iOYczAFEvz1p0wlOBh8hcZMKhEreV2YSGEi47Zi84YxcKmlG9j46ImWw4jVw5qlq01zshkDDDZ7iKC2Xw1xxPC+bmokNkIM9KLiDVjwhWfyOWAjepRHLScXFZex8egyNE8E0++JO4LnxB9eZ/AayK39RUWL9KrMVco=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 06:42:02PM +0100, Vlastimil Babka (SUSE) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> __free_pages() leaks the memcg charge for all but the first page of a
> non-compound high-order page if it doesn't drop the last reference.
> 
> A __GFP_ACCOUNT allocation charges 1 << order pages but sets memcg_data on
> the first page only. If a speculative reference makes put_page_testzero()
> fail, ___free_pages() frees the remaining pages without uncharging them,
> and the last put uncharges the first page as an order-0 page:
>
>     __free_pages(page, order)          speculative reference
>     =========================          =====================
>                                        folio_try_get()
>     ___free_pages()
>       put_page_testzero()  /* false */
>       __free_frozen_pages(page + (1 << order), order)
>         __free_pages_prepare()
>           PageMemcgKmem()  /* false */
>                                        folio_put()
>                                          __folio_put()
>                                            mem_cgroup_uncharge()
>                                              uncharge_folio()
>                                                nr_pages = 1
>                                                memcg_data = 0
> 
> The fix used here is to uncharge the whole allocation in ___free_pages()
> before dropping the reference.
> 
> Fixes: e320d3012d25 ("mm/page_alloc.c: fix freeing non-compound pages")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

reminding myself how problematic the interaction between non-compound
high-order pages and speculative reference was...

The fix looks correct to me, so:
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

>  mm/page_alloc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..01d3b0eb76b9 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -5599,6 +5599,10 @@ static void ___free_pages(struct page *page, unsigned int order,
>  	/* get alloc tag in case the page is released by others */
>  	struct alloc_tag *tag = pgalloc_tag_get(page);
>  
> +	/* uncharge before we drop reference, put_page() assumes order 0 */
> +	if (order && !head && memcg_kmem_online() && PageMemcgKmem(page))
> +		__memcg_kmem_uncharge_page(page, order);
> +
>  	if (put_page_testzero(page))
>  		__free_frozen_pages(page, order, fpi_flags);
>  	else if (!head) {

-- 
Cheers,
Harry / Hyeonggon

