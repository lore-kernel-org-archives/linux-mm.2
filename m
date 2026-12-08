Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D37F9606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xGNRII15
Received: by kanga.kvack.org (Postfix)
	id BA7176B05B0; Mon,  7 Dec 2026 22:35:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B30F36B05B1; Mon,  7 Dec 2026 22:35:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D3176B05B2; Mon,  7 Dec 2026 22:35:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5297B6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:35:47 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AB8881C3AC7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:35:45 +0000 (UTC)
X-FDA: 85519401450.22.BD0B3A9
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	by imf07.hostedemail.com (Postfix) with ESMTP id 590874000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:35:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xGNRII15;
	spf=pass (imf07.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796700944;
	b=WOErkh0I2XvenP1N0YMcZudIFyY7VcASGQ4zQQWx5bkmUGrES06WZnaFjTGHfXAHRa73yZ
	mtuilKhhA+cYiJk9zeuC1oB9YabjGrdpd900zcKXv5UGE+4TMf7vuXDgZQBUtKz2EmiMnM
	PgqavdlfIZtwIcs8TlXg5bK++lOkv38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796700944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pe021QohI+hrenM7n5s9KGP1iWdgCoVEDrjPIKVseAE=;
	b=TMd4faYP/mpZ/IGiTMxBGxim2/vKPeQHHRySJNd5lGv3+giLEGvT8bf4sXFVYKaVXkmN9n
	qleUo4qGB74k6BEFT9KgRxSX3pVIDxQ1gLx+Zbt1BF4wZG5IPGfhygMJh/emkzza3mhJhM
	U0I8c4r2sP26MU/6QKFFbmEQQpIcMqg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xGNRII15;
	spf=pass (imf07.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796700938; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Pe021QohI+hrenM7n5s9KGP1iWdgCoVEDrjPIKVseAE=;
	b=xGNRII15g7RuqHUC96kJTkkxGiJWlm70NhPnIq/DGiqUoInNbCaBCsqRONgK8VaKaXMoNHRTLi5KR9D8pOdBjGfJuU7rM4T8uF6mEip02XIkjmZCxc3UVIcjCJ5k9z5lCX48iFQPzOmnK2iJuWxRxGPqsmfExB7iu8rUKch0Vhs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R631e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGejJso_1796700936;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGejJso_1796700936 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 11:35:37 +0800
Message-ID: <f28b1f73-c0ed-4f13-a4df-af705ac3535d@linux.alibaba.com>
Date: Tue, 8 Dec 2026 11:35:36 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mincore: use correct swap entry for large swapped out
 shmem folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 stable@vger.kernel.org
References: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 590874000C
X-Stat-Signature: exxhuxoak31mshnmzor88ia8yojp4cme
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796700941-516454
X-HE-Meta: U2FsdGVkX18sJQQ+OovC5lRyehuVrnZ5OiyAT9Qxe4WeEKDaP7gx8Lbf/+lM6WBBFm6nZdRE+iS3qRGCEAGCWqjoq8v211rQIP5ZcMpkSnK8ThJxvkQURH8Iekx8xCMFlr5/DQTRqT4GP2USq8gDQe/CClmqIth334nWxuAl8EhxgE7F0vGztZGgYYFBKx2pf02Qr14lNwNd3ToXTdbi2X8pBjsooCDS+3mUsPcTR1B/Cac9YbEmJY/2FabbCBKVZUWI34siwhw0WXJH8YRYuiv3wpSErOZbY2cp4+AOG6imLYyVn7+FIR3ymPLj2Ua4KJw8SezoL245nqm8D4tUHe4Yci1SdUtGzcbZY6IgOHdoO12zqmv97eUUkWDLMr2iUD8k+VnqTMknIcoBSnlO7zGDnnue+Yza3atZlhpcksm8xTdbYU05Lu5d01JKhhaYMNPxq0sqbP2SofQ1bhvYR1DG63p1XqHKsTo/QJFOwAVyO2mDn+vzf19QtuV1sirtvtG0Flh8+MC8RehUId3tVk8Fnp7t1pVCiRlEv9n14oX2AyTjtDcJzA07NP9H/5J2CmZPSnCXxoLa4vq2iuk2EWqYdMlOVQTY6KPXH8AXfVghRW7dcH34wSUOMQr9TXI4DM6z0a88RoNULhPdIaLXx0Ydd188zFnT7Xv9eAIXPt7tVno27b6HNa93fRr+EdFIExzjYcokBtUJq5BIRPFtncw+2siTMIS4NfS7d4C5NmD+AUTYHrrqgNThl8CdEX64TPGaSR/gcdSbvcF+RXlx0+1LyYQMb7QBjx3heiEAV3ZjSKsKlWLTXbQ9Bx6XEE45EvLA2Bl0hOBbQsCH+BlWcuNAe6oABf7UPqR52tVcS5d506HE9N6YiPxtPLUI8CW+SsTltdJRhLRgZTskq2FL3RbLH2WSlLP6SfqFCO8TStmuA9I95pcPV+GbX+drJHa8eq5gqytsA5ExHWCABOJ
 QCP9SKql
 TlofLN9oKetu4Ygk3Tme4pckLPNQW3hcY409ZfR5B+2Gpz0XDhpFiHmY5jvAULd+Eoayt0r3HpPo4X8MekBAt0+7TPq+eBjZXeS9S3zIFvbtBkdwe0OWVjLaSEr/MVnyg1D+/0Tc5MN8m+JzGFUm0joVo25X/XqOhL3v4SIOvdvS+V+rLw70GfSGUo90FjyoQwl2/AfNBbadcnq2KNObsCt9XvUBdZC+GhPUITE7gSLgeQWTMjgYWwp3g1jvxHjXGe7QaLrmbbOdgG4Losj6z+2phYgUXhArxsWN+4PwVA+yyGi6z4keTO5LonlarSwTPAZ0grR4jCUNLJBduFF9n2LNAE0mBREFVR24W0fp4KndSo0qMNVugq1sbRNaOelyXNh097rE1inNlJwCLMARjXAEFvSmiraGpbriV01xasThfZ+ERd1d3p+OCF1M+kunFTMdydCoE7KklngZBfQIRI7u0FkgTIZwymiMB/Qs2xon+8oPvhZAKf6zefvBhguNaeMQAORMtOy9WKSEw6j09WOf82QcjWTj9OBsJpGL7C8JHZPUJKQSN9LbSRStALf2oyfx8TRKs9TwWNL0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 4:16 AM, Lorenzo Stoakes (ARM) wrote:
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
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

Thanks for taking over this fix. I also think the shmem-related logic 
should be moved into the shmem.c file.

>   include/linux/shmem_fs.h |  1 +
>   mm/mincore.c             |  5 ++++-
>   mm/shmem.c               | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 53 insertions(+), 1 deletion(-)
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
> index a5713109c843..cf2ac194df49 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -1238,6 +1238,54 @@ static bool shmem_free_swap(struct address_space *mapping,
>   	return nr_pages;
>   }
>   
> +/* Get raw softleaf entry at specified index, and the order of the entry. */
> +static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
> +		pgoff_t index, int *order)
> +{
> +	softleaf_t softleaf = softleaf_mk_none();
> +	XA_STATE(xas, &mapping->i_pages, index);
> +	void *entry;
> +
> +	*order = 0;
> +
> +	xas_lock_irq(&xas);
> +	entry = xas_load(&xas);
> +	if (xa_is_value(entry)) {
> +		softleaf = radix_to_swp_entry(entry);
> +		*order = xas_get_order(&xas);
> +	}
> +	xas_unlock_irq(&xas);
> +
> +	return softleaf;
> +}

shmem already has a similar function: shmem_confirm_swap(). Could we 
reuse it?

> +/**
> + * shmem_swap_entry() - Look up the softleaf entry backing a page of a
> + * swapped out shmem mapping.
> + * @mapping: The shmem mapping.
> + * @index: The page offset within @mapping.
> + *
> + * Large swapped-out folios comprise single entries in the mapping spanning the
> + * folio's range, so account for this by offsetting into the entry as necessary.
> + *
> + * Return: The swap entry of the page at @index, a swapin-error marker if one is
> + * present there, or an empty entry if it is not swapped out.
> + */
> +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)
> +{
> +	int order;
> +	const softleaf_t entry = __shmem_softleaf_entry(mapping, index, &order);
> +	const unsigned long nr_pages = 1UL << order;
> +	pgoff_t offset;
> +
> +	if (!softleaf_is_swap(entry))
> +		return entry;
> +
> +	/* The entry is that of the first page in the range, so offset it. */
> +	offset = swp_offset(entry) + index - ALIGN_DOWN(index, nr_pages);
> +	return swp_entry(swp_type(entry), offset);

Logic is correct. But shmem_swapin_folio() has similar logic. Seems we 
can factor out a small helper.

/* index may point to the middle of a large entry, get the sub entry */
if (order) {
	offset = index - round_down(index, 1 << order);
	swap = swp_entry(swp_type(swap), swp_offset(swap) + offset);
}

