Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E5E3606A685
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 02:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NcJAf5YT
Received: by kanga.kvack.org (Postfix)
	id AA8086B05B1; Tue, 15 Dec 2026 21:34:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A58CA6B05B2; Tue, 15 Dec 2026 21:34:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96E4B6B05B3; Tue, 15 Dec 2026 21:34:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6D7A56B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:34:59 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D0C93C05E5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:34:58 +0000 (UTC)
X-FDA: 85548278676.02.9D356D5
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf17.hostedemail.com (Postfix) with ESMTP id F12854000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:34:55 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=NcJAf5YT;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf17.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797388497;
	b=CgxAwYbxKcaaPrS1FCnn7IX+3rKVVRCxUWPWfYg2evDKUs3b3rYzGG7lJAK3Jz41GGrpJE
	oMGQdOd22FsoXm8uxmf21dKO03CFinydRe4MhH7e8ECyFRwAgWPTi2myyMqxc1WvMgnpS2
	gWt7j6foBDvL5KI+Q4MWEBjuSXkaYFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797388497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F8TnhvByE56brWPcRvpW2Pdx1kfwUqf7ZR66Ao7pa8E=;
	b=149jUykCkGbiIFIuzn5u9C4DoHkjKRAbgcJ3X7nAaOLDB9m5xvRtW56+932UqxEGaEHk0N
	TvOwcuP/7GUQyTDrlnuLdJVcllryrm26LOQg/FrDDREWoq4S2SrKGsxmFfiqqLiUs8jE7f
	az7XwCwn00I6F/C75kU/fpr+jI2Xi7M=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=NcJAf5YT;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf17.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797388492; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=F8TnhvByE56brWPcRvpW2Pdx1kfwUqf7ZR66Ao7pa8E=;
	b=NcJAf5YTtS1Y1OBREJj/sKtc4reslJR2kJO/0guZUqhLi03dsEPnKjisX0BvVaUUptRVUM4DyM/oHk57sJ+rrCEB6NcNOIw8L5lO8BTAETyYIuZzSJGMlP76AVzHR85lP6JBozMAviislvhblLDsEq58PT16AM4LF8JZQ8+H16Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHW16le_1797388486;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XHW16le_1797388486 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 10:34:47 +0800
Message-ID: <32098079-8c15-4a07-973a-f5fc52d50409@linux.alibaba.com>
Date: Wed, 16 Dec 2026 10:34:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ixo6x88do6ietfjh9xfo8o54afeanzcr
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F12854000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797388495-384250
X-HE-Meta: U2FsdGVkX19JVaESXbieqt4KPyXO9La5sfg8qvBLx8s3Jau9pIVV8cENA6sN4UOeAToH13Ju8tEzURH0sobNSYHjdybLFqxNr2NrhTQ2iHTIVnVnf7fd8w60LSSspMuNaoBhW4YiicoznfsWr0bYNTWkiy+gk//6dwS7R09sDjd3sTnez80wPHGy5BTpU42V5mhHRbZu0+dGyaiuQ51A/lvIBmckGoR7XqicP52Y2mktTqjKxsfYMynmx6VNSjIMH5Zv64eHdOvwOsCEGU0tXBeD8Hjm7hJY/9Na+GidTYMog/JFoW2ea/L01oyUmOU67xoBRcQ+J7v8rw0FYWgWL4b8+Pk932gTkIt/yOaxSye4OpP4fR8DaEbPC93qqEHr+K3JOgLFYPpY0LnyarSs1IewfuAL6pAdVAnLkM4nQPwhPvk5uBlBtRmemHX7ycPKAjdrkUfgmpSKj++qzdm+GGYJkGzf9n03j5B3aZIyKlmYwcXBPY4KnRuFYR+2VxXG7WjZH1bxWcTpriu1qJrCUeJUU4PagMSb/DRzJx1F8rOiAb7LHXALqW3fkVBd6e2hzA+nPv2zlsfuVn4BSn+SQRFlxpA70FaJR+GyUjdSeEHqkVzUo36QfUJJYyt40lwnpCfk/O7miG0XzelnEZZFL2VnX0rSqQY36sYeWXItKnsrFGk2OGo/OUGGLSMupag+sSPyocvO+ht+5UQudmBzsLkKFRgloUCAaNsBcb9NjVUZ4L9NQKGxTUIcxsr7L0dJjK8Og/dbFEd4421yPhkRB3ftpmTpHBBB2h4/GhV2G+2qfJsPVPKBC8JLkfgiAHP+AwF3JGcIY1RYu1vEom0O8rM8nWxTDJQzykdtSzGXX5y1n8jQZbxEtv2xOjhnbs4xOl05bnlU/dvAgvgVzjsoZLYyscxSf7Ck+ACB9Vlkw3Kb36p7r/1eJEWfICBU6fhB/aMNUNzkLkmHsVI/zX9
 xVxCN2Ox
 v5RXRgAFxDE/BJdEbJ4D7R6503Sd1LD2HPBQY5ZYt/tzmyT6vf7HPfJawcpdHYO4tc6LTid+vI5EUgWwqrFgo5cqqcZCQlWTM4SefD3IAXSFn+1JccE+2xT3PfqbKrNOP0G3F1aG5Wl+l8OY25GGknhRCzrORrmlXxL3CXJkJoNqkUfuFW41DM+kvesz1524ch5XYXkJlhpVqB/z1mAQa8Kh7I8S+5HHWObXtCEGzNButxdYGmsOBTa/ePZ8CFpbZ/LwGRpbDDX74vVna1Q2mOPiWB/OTdlB2qaFahE48iAsqAnVMa8zd0pDzS1aJs+YzVxZeAZSBS1FbdAYLnjFin+6O4Gi5auIr1CZyT2u5/A8L87HXhDZ0zY0B61mddE0gGw64JQd4pzv3BFkx6SezqgfMhqZFR3CL6tfx5HCIkcmU1en4tn2nNKYgcwpq31wSz38Dii/pKwNpGF9iQxqa4CCtOnUNaFW4cDywmwVUaXwwpUL23Q4++C3Ur38SNYUoMwQj05f/WSsz+RT4rpjVA1FtJpjlkpM/P0gEmhzgQMMCZkWHtC88/DNNpqI/vDTpSRSi1gOz++kFsjR2CdNI4ak8QrrxfuqnIvtiKMZUcSIY9bVUn3BxEaCaodQBHm8SrSMuq6TWUtC7Z9D2K3D2hmnWOS4oCRMRHRTPBUc+7s404rCRVfKU1zmKexq2PGB9L4FM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 12:46 AM, Lorenzo Stoakes (ARM) wrote:
> A swapped out large shmem folio is stored in the page cache as a single
> multi-index entry, which however contains the swap entry of its first page
> only.
> 
> mincore_page() as a result incorrectly looks up this entry for every page
> in the folio's range and checks the swap cache for the first entry only,
> thus misreporting residency.
> 
> This is an issue as the swap cache may contain only some of the folio's
> pages if it is partially swapped in.
> 
> For instance, madvise(..., MADV_WILLNEED) could read in only the first page
> of a folio, after which mincore() reports the entire range as resident.
> 
> Fix this by introducing shmem_swap_entry() and using it in mincore_page().
> 
> This function looks up the entry and its order under the i_pages lock and
> offsets the swap entry to that of the page at the specified index.
> 
> While here, de-duplicate shmem swap sub-entry lookup with
> shmem_swapin_folio() in shmem_swap_sub_entry().
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> Cc: stable@vger.kernel.org
> Reviewed-by: Rik van Riel <riel@surriel.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

> v2:
> * Factored out a helper for offsetting into a large swap entry and used it in
>    shmem_swapin_folio(), as per Baolin.
> * Collected Rik's Reviewed-by, thanks.
> 
> v1:
> https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> ---
>   include/linux/shmem_fs.h |  1 +
>   mm/mincore.c             |  5 +++-
>   mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----
>   3 files changed, 66 insertions(+), 6 deletions(-)
> 
> diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
> index f89b4b151133..fecdc466a614 100644
> --- a/include/linux/shmem_fs.h
> +++ b/include/linux/shmem_fs.h
> @@ -171,6 +171,7 @@ static inline void shmem_uncharge(struct inode *inode, long pages)
>   #endif
>   extern unsigned long shmem_partial_swap_usage(struct address_space *mapping,
>   						pgoff_t start, pgoff_t end);
> +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index);
>   
>   /* Flag allocation requirements to shmem_get_folio */
>   enum sgp_type {
> diff --git a/mm/mincore.c b/mm/mincore.c
> index 0fe50f8a7e62..1e4e8ab3bc57 100644
> --- a/mm/mincore.c
> +++ b/mm/mincore.c
> @@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
>   		return 0;
>   
>   	if (xa_is_value(folio)) {
> +		softleaf_t entry;
> +
>   		if (!shmem_mapping(mapping))
>   			return 0;
> -		return mincore_swap(radix_to_swp_entry(folio), true);
> +		entry = shmem_swap_entry(mapping, index);
> +		return mincore_swap(entry, true);
>   	}
>   	present = folio_test_uptodate(folio);
>   	folio_put(folio);
> diff --git a/mm/shmem.c b/mm/shmem.c
> index a5713109c843..783e4ac07471 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -1238,6 +1238,66 @@ static bool shmem_free_swap(struct address_space *mapping,
>   	return nr_pages;
>   }
>   
> +/*
> + * A large swap entry is that of the first page in its range, so if index points
> + * to the middle of it, offset it to get the sub entry.
> + */
> +static softleaf_t shmem_swap_sub_entry(softleaf_t swap, pgoff_t index,
> +		int order)
> +{
> +	pgoff_t offset;
> +
> +	if (!order)
> +		return swap;
> +
> +	offset = index - round_down(index, 1 << order);
> +	return swp_entry(swp_type(swap), swp_offset(swap) + offset);
> +}

Thanks. I like this. :)

