Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84903606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkkQYZf9
Received: by kanga.kvack.org (Postfix)
	id 8AE0C6B05BB; Wed,  9 Dec 2026 04:44:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 885556B05BD; Wed,  9 Dec 2026 04:44:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79B296B05CE; Wed,  9 Dec 2026 04:44:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0A5416B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:44:21 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7CECE120344
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:44:20 +0000 (UTC)
X-FDA: 85523959080.07.982E1D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 984F214000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:44:18 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dkkQYZf9;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796809458;
	b=0dnaxo1Br870DJmbVBy5MOS6R7TWq5oQQ8cjxIQlen1byOi8UdF3UmSDrN0AE/ys7HvY1V
	IJhoiIhds2fPUZi2OMMqkhXnIa8hBo9ciNqbbIGP1aGNQjcbaqGHG65dzV5v2OiJ5I/Juf
	neutjzo8zaOzlZ+om/RavqkIGAgCTw0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796809458;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QMWHjWNcI7AEIA9tUa2pnimCvH4RU9KYRRpz0GoYlcY=;
	b=BFarIpsrCunzXOontVAf0Q5TeFXXOKsCvBgyXGgjkLLwFsOtJS3OLdVNfRjWQ/2LhSqflm
	W8Art1BsLat43+vbymfljagmN1V6+XdfhsXjzbF7+jtxibY37FuVJvqcs4wmIeL8rSZp63
	yIDLwXZm/RJ7jCdC8d06bGZop9nJnbc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dkkQYZf9;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2FE943A18;
	Wed,  9 Dec 2026 09:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0043D1F0092B;
	Wed,  9 Dec 2026 09:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809457;
	bh=QMWHjWNcI7AEIA9tUa2pnimCvH4RU9KYRRpz0GoYlcY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dkkQYZf9KUzvhTeDK6pC/giqMoLQ2xB+2yWdPe5uBvevfeWZFf5rcksF26kzcR6Js
	 IsNLOChLo9ytMxFoHA0IkgT5kue8smwxTGxD1uMWwczKJnQX1NFVebIFBIFnA7DgAs
	 kqCAVFmYXn0HZUAW7ib27OEEigub1TMKp4zdGy3abpOIJTucDEuqr9qCUBsoAbl9Lo
	 Zj67eX7bFxVi+eEBku+Rgzy/UKul3Grdn5+wPVpkT8IdhiQHxG8wnEFhV2eaPuB7sN
	 3Wlp8r51YRsUqZdrloaAB6ki7LecsTG8pghfGsMx/ECWyMAbV0qgn1RtVO7RNCcmTD
	 Ur3R1wtfBOntg==
Message-ID: <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
Date: Wed, 9 Dec 2026 10:44:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
 sashiko-bot@kernel.org
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 984F214000F
X-Rspam-User:
X-Stat-Signature: ydjgcdj9w93kat14qigaomiutssmjjc7
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796809458-748556
X-HE-Meta: U2FsdGVkX1+iaVTDqB9ajxHf4ymkCYVDLo6i5U0nIbstBA7RF/IMpsyfifjHAMnqxgAqIpzwg/HvVYA4V2MzsA/Fqr6wJf+9EkVK8wjgQcvXfYmut9m++zo4htw4EmqrihokPsoSj3csYdw4qUflJeuHnLLkQjcSfiaN3JcH7/enQeH2Q/OGaT7u1tXYIdLCPjQ9p0LRKJzAseKJsf7q/029c5LS4TjO/N2f1sRO4sSl5rj+XK04f5CNYS603IHZvPkFtMt84LG+VT0W2zFpHMhODJH220EdYB0L4kFZsn2nQCBAWYl+zEeP2mrb/VuJg4yLyxDFbsyTyDdc3oimZayTy4rejy3ziem1WYZ7WoIR5muW0FkFvfr7XhsUiYcyho98hv81rBzyDdq1x/SFhmYAfFQJgBiHGFnlJKqImRsDE6dXt69xYrLJ18uurdT5kWyk0Qkg9R3iYRSuENwxWCDZi18S889vaU0XRuXcpbxb6/xPZbsvEbZetynzJUkaYHzvFZfDYN1otRa++RF2Tl5vlyP5diQmRLqmnGwOW7VnpNvsfYoGT61v7OJxTTCFlqYyXkYTxdJj6xgevwCDK7GUieqFjzHiPtKNXtWDgVyRgcsgkWFHhl3vwBlrjp+2KQIgSiKCgfhbIKYkOhtpGCfU0Lks5MADxNB6QT52qj3RUiGFhW/92kjZ6/umuuNvoUa94oCsdwsDYs5sO4IKM3wCXYR27XC+wKSA3vB49zrSx8PCL2fea8iaVpvWe/ZQuXXufS7omS7qR/C2LReEYjOS/hgKAxzoeabee9FvKP+eTz8Fq0EfGDSvZWL33CE+GVGSCykcEAR7cCnWhD1qlgP+4NlovyYw7gGZObMbVtlyJ9DKa4+/KXIepR8Zs8Gjr4D7vHnHzG/0MV6Vx2d4oKtMVMBPMdrjRiDf5qFrazdaEM4ji3QjN3vuK6VikkOkLumiBwaBfa3LJTeIMov
 HE32He/A
 Pcn/zrtrncqTxTxriqSWRGYm8iC0BYQRJOr+w/7UVjFkCPQmd3/03s0RG51GwNelkw9f02t9GVBs+bZGPIeZXDmrxLmF/uA2A3+6EjiV06VCUQeGD2sFO8nPVBt+S3aFOzVdnHr82fQucRy4hrFFzkRVfjwnOYx4u2JN3MmDvzNGeX3QRLLqqIGW5U5EkynyATeA5/rLQBnu0GuNAZSrhbkQwoO21aRNR1XahYgPoeh0RALZLeWledQMazLAP0XjkflGTc/uyIijM5vhMMMMyeGOEvc+UJmWSfZl9YzdDRYXR85cNSe0u2Q/CcgBBBCw6gH3HO+zhjFVPx4hbUgX9WR9apPPVpQtN2QC5jpyyUS5MqsjW9f1k89W4s60jXYjPRKq7mBZWKWaYi4kt3wAT3nTh7bVvpKY22k1MOy6iH/t0FfaePGaQba8HrV4d6VTizsJxXtTGGw8BYNzch6cq8+i/CvgKjyR+VoUWGmXL/hsVahyLzgNTuqGQYCbSTWBYzQ//
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 22:10, Chris Down wrote:
> From: Suseendran Bhaskaran <suseendranb@google.com>
> 
> When single-range CMA allocation fails with -ENOMEM (for example, across
> a memory hole) and falls back to cma_find_free_range(), the search
> passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
> choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
> mm_core_init_early() while kho_noprsrv_only is active and before
> kho_memory_init() reserves preserved pages in memblock.reserved, so
> ignoring choose_memblock_flags() can place multi-range CMA areas
> directly over KHO preserved memory.
> 
> To fix this, honour the active memblock allocation flags so KHO
> preserved memory is skipped, excluding mirror-only filtering since
> free-range iteration does not fall back to non-mirrored RAM.
> 
> Found by code inspection.
> 
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
> [cdown: update changelog for pared down patch and reduce to flags]
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  mm/cma.c      | 12 +++++++++++-
>  mm/memblock.c |  2 +-
>  mm/mm_init.h  |  2 ++
>  3 files changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/cma.c b/mm/cma.c
> index de35cfc02340..3e5f69f315db 100644
> --- a/mm/cma.c
> +++ b/mm/cma.c
> @@ -508,11 +508,21 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
>  static phys_addr_t __init cma_find_free_range(phys_addr_t align,
>  		phys_addr_t size_align, int nid, phys_addr_t *basep)
>  {
> +	enum memblock_flags flags = choose_memblock_flags();
>  	phys_addr_t start, end, size;
>  	phys_addr_t max = 0;
>  	u64 i;
>  
> -	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
> +	/*
> +	 * Only use memory that memblock itself can allocate from. After a KHO
> +	 * kexec, the rest may hold memory that the previous kernel preserved,
> +	 * and that memory is not reserved in memblock yet. Mirrored memory is
> +	 * only a preference for memblock allocations, so don't limit the search
> +	 * to it.
> +	 */

It's absolutely disgusting to leak these KHO details all over the place.

I hate it.

-- 
Cheers,

David

