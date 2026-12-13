Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FB90606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 05:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XIzT3hG7
Received: by kanga.kvack.org (Postfix)
	id 41D176B00EF; Sun, 13 Dec 2026 00:12:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CDA46B05B1; Sun, 13 Dec 2026 00:12:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E2386B05B2; Sun, 13 Dec 2026 00:12:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1358B6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:12:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 16A1B1A0CB5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:12:45 +0000 (UTC)
X-FDA: 85537789890.25.8F87BCA
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	by imf06.hostedemail.com (Postfix) with ESMTP id E0821180006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:12:42 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XIzT3hG7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797138763;
	b=GEcAmZx7py/p/WFajAGLIjvGSuhimWuw8j/snlsWKc2PjqT2GdysjBeiMZdrJ6X8taUh/9
	yt/NlsCrdt54+BV4FkqKahIWwssT8Nw5icPKviO6Q3JvZxtrFHH0HJoDVpSAiUxPUUA/vD
	iLwRdKIDO3kSvwPOc0vOzi1U0XAL3Yo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797138763;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L0xI8mHw9GxTDyv7w+bMSUMk+eviu56QpTYbNVhdRMc=;
	b=za1bB+mEnQytRDmVFKYdk9I8NbyRGV80J2K7k3Jq7+hJ32G91npvwNhLC4Qaf9tt8WVkDG
	SJo7X5Bu1vvuPcgd1HfkM3bDSGrcX47PJRTt2AVmdD2dd4dpCX3k3Nx5d0VWmS1j/U2tFe
	V/EHDh8ixGV5UP4s7qUZ0bvt7aijGOc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XIzT3hG7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zKHmCSuziXIf9TKnbZdCT6nEs0KM0vgh/MtWBsPiIZ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797138761; v=1; x=1797743561;
 b=XIzT3hG7mBBvtoGn+OzqJeZxVp7DBof2dfM4fUGon0LNVZvNfBs4sYMbvw8IUpCM5EolRKIP
 g0939XSqaDkxTbYwMbpTZIp/MI7ifcc/jxTpNvc1tqihzi2HdBIMJDrIb4FS7FdKcmC3BYYD1Gz
 ITduGdoLSSClSrURohdrd7A8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a95ce490c0c75224;
	Sun, 13 Dec 2026 05:12:41 +0000
X-Mizu-Trace-ID: a95ce490c0c75224
X-Migadu-Flow: FLOW_OUT
Message-ID: <ef662947-6630-4ea3-89f6-ca8bd2aaf1c4@linux.dev>
Date: Sun, 13 Dec 2026 13:12:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] mm/sparse-vmemmap: honor page-table allocation
 orders
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-3-hca@linux.ibm.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261210115613.2684136-3-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: a3j4mfrc9kncqxhhs8scjfcxjyeoz11e
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E0821180006
X-HE-Tag: 1797138762-689335
X-HE-Meta: U2FsdGVkX1+vWEnrhPXET8OvzPeKdFI8j9jZqX7tjMdJI9CN2U6vTGmQ0bnCtYKVQZtnHx/h0MwKTef3vQVPgjmwp/fVGvC/cfCnraH5oZnZEKJn0ZB6er2oTlkESXQPpxnGEaOwjuoHhfLpymnuN+Of37fmH7bVzhl5S3ll4A369SqgPmtd1uJD3pffbyhcnScpL1RMzD3oww+qx517XKS8FfpI6a0Ap2JMxEWO7vatJCza59yP9vKktaz0NCK5m+Lo+nptoqvTtEjx4lqcklcnPDddVH5JiNqCxwUj9I4j4Bqj+ys3YYX6udXALMH3FeEvOZfMyHwkZjSfjWjgquJ4h/gpNscyeugYdo8f4sc307gUNM39Gzt3fS6KyVD0uhmhzDrjwmJVv7Kd1Sk/Iw3L7qmkyvpa+uCmlSQgLTQCDuwob+7jRFeLD1+kP1OLqLXC91SdbqyKYQ9eRgmg5XPtn/kMkkWNtILerkrxDuKipVCtcmXG4LfZzwU1Xly9795C5r455myL+5bckiCtKXxpzAR7K92MaFHDXJx8lsGMvRk45dD3DVXe4M8YZxOwysh63qkDrtm15tI/2bKlCtGLJy75MmoiZWRqGQ4caMfWpRRwd66hvawuPHyjE0L3NnNQMrcJ5qBlprPmOC6Jtdovp17N+38m2O7tIl9ivUj2aqymUUazeveVS+/OwS2xmLPjybsbmTFmbgNyhEO8bsia+2RoNQq7AnXWbberTJ86n6/umTzyng2lbgW22WBdkHy3KpxUsA22L+jGwSsyLBFQhrTFCPUMNFAK4vn+Lag+lGp5m3XMPLyE3YuLvS6/MgiSyepgo/kP1X7OdBTcpVLHkPSIcESyAhcja+l9i4m5L6tB0RwkA2t8842dwpCSmUvqWkAhFEuITR1UGT+SQGZrkyZ9+STlnfOEEEG3Y3ihoh/mzkI7QqPyyA7uw6pIDor+z/sg2FrPmchELnm
 qLBmjEoH
 +POUn+jfwQ7LKaiphZQWxLkYoS0pWmhc2wW4YGKUznCQPdKMIz8tbqV7nqP/eaog9O0T2ElCTthhDizEG65wl0VgeyurJzo8/dK1WaEvwK/XcVIPk7ZMJqM+41e0bWKe+4b9ukGF5M83DPibmZmxbjNvP7lZQU/7s7DGBw9Fl9L1Gc7c53CUNWqIZONHou4D7YBhc6ovuJJ77VQ5Mx/4AjeUl5PYF43VcBR6E0vK15VvVOnD78ybRxX6l0J9cI2ULtQWUWDvUM9fLFJgDbQywpG5CUP34m/+Wu8E+8Wuin4f6iYMCZ9qwGVYs3tBN49pXGflndJkXpUXn6MC7zA/wNKcCwwbHIUEf7G3b4iUBjl5Uv9ze0IoELlAMOSQi9q/RqJWjGNyqrHFOM7DgOxhRLCIYVTlQBDMoAVPEr9ZszMvPgfhj5O7Cy30BbDsDMnOCnlIBtKPJMh+dLnSIoPrEzfTTAxRXT0SM3nb/d8fpoS7OiBoznpHHcjtw1NFJbfJlQxs/6hP9532noVLgMPMDrJ6I8KGuC/LB4422
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> From: Muchun Song <songmuchun@bytedance.com>
> 
> The early sparse-vmemmap page-table path allocates one base page at
> every level. Architectures whose intermediate tables occupy a
> higher-order allocation cannot use this path even when they provide
> initialization hooks.
> 
> Pass the required order to vmemmap_pgtable_alloc(), use it for the
> allocation size and alignment, and initialize P4D tables like the lower
> levels. Runtime allocation continues to use the standard page-table
> allocators once slab is available.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Tested-by: Heiko Carstens <hca@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   mm/sparse-vmemmap.c | 18 +++++++++---------
>   1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
> index 7c41b751cc03..310951f4ff3e 100644
> --- a/mm/sparse-vmemmap.c
> +++ b/mm/sparse-vmemmap.c
> @@ -317,12 +317,11 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
>   	return 0;
>   }
>   
> -static __ref void *vmemmap_pgtable_alloc(int node)
> +static __ref void *vmemmap_pgtable_alloc(unsigned int order, int node)
>   {
> -	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
> -					       __pa(MAX_DMA_ADDRESS),
> -					       MEMBLOCK_ALLOC_NOLEAKTRACE,
> -					       node);
> +	phys_addr_t size = PAGE_SIZE << order;
> +	void *pgtable = memblock_alloc_try_nid(size, size, __pa(MAX_DMA_ADDRESS),
> +					       MEMBLOCK_ALLOC_NOLEAKTRACE, node);
>   	if (!pgtable)
>   		panic("Failed to allocate page table for vmemmap\n");
>   
> @@ -335,7 +334,7 @@ static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int
>   		return pte_alloc_kernel(pmd, addr);
>   
>   	if (pmd_none(*pmd)) {
> -		pte_t *pte = vmemmap_pgtable_alloc(node);
> +		pte_t *pte = vmemmap_pgtable_alloc(0, node);

Ah, PTRS_PER_PTE * sizeof(pte_t) is always exactly PAGE_SIZE, so a PTE
table never needs an order.  That is also, I guess, why there is no
PTE_TABLE_ORDER.

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


