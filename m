Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACFE9606A339
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaBeJcmm
Received: by kanga.kvack.org (Postfix)
	id CE4666B05B2; Mon, 14 Dec 2026 16:54:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C94D96B05B3; Mon, 14 Dec 2026 16:54:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5C996B05B4; Mon, 14 Dec 2026 16:54:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3A5C06B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:54:43 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 352F38057D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:54:41 +0000 (UTC)
X-FDA: 85543943562.25.50FB810
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 559B3140010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:54:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DaBeJcmm;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797285279;
	b=7607qhEIqrvLhDsTj5tdwXQxSV/OrlPxj0hdWCUx9zC8w8IQX5THNWj/qdQLoAzmplFHS0
	RCRPiWgnkebuaHQBu1fdi9a17dUOE4T8Pfli0Yo0mMdoi7xz1j9HJDsSumWZs6hRR7kkDM
	j6S++Um6pQXYVIXl4m0VgOUpGuMLUUE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797285279;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rzT+4KmKkSxYu01pZ99f7mPnfYhERRY7UNPU4knFG5g=;
	b=4VV2xLEYKtRSbmRPsp7GVWJ9kjX2/Dkaa+IIbZk02jPUFVLQPGDOJmss+WzRK93hW/Us7R
	aADWAPSKBKJ5o6pmlxRbus9S5dQyvdMGyemIEmZxuUpA2I8KI8QIBNSD2EFr+65tJF9Qnt
	qYESdcV0IyEuw4tquK21xltnS9BX+Mo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DaBeJcmm;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67C4B6020F;
	Mon, 14 Dec 2026 21:54:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA061F00936;
	Mon, 14 Dec 2026 21:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285278;
	bh=rzT+4KmKkSxYu01pZ99f7mPnfYhERRY7UNPU4knFG5g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DaBeJcmmVYDTzDmvQkzv4osgFbgSePY3nZVFukjoY/y1d5GQNXDj6BCNKvnnuMggD
	 J9eR161v0c2W8u/XLMj3SmGAugUa/p+i228Wa6Qi+WlzzIIzYDvnraW9moonpjlEcC
	 /Xkqh3XVUh1eJJuXfec+EysEtRPGGUwsLSiz5J9YarCMWFiCeZnTt0efnYsxVBCmZs
	 eg4IGIWzfiKxyyZfRdKH8vbfNbygLkA/00DixioRsogruGEeBt31BvyV6DoF4119sF
	 qFuITnj5OGBhYHnxdyy4wwI6XChRej8zRP4eBcXMznTANNEv2CREAm06hYFdCnqN/A
	 UQorsAyq14EfQ==
Message-ID: <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
Date: Mon, 14 Dec 2026 22:54:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/gup: check write access in memfd_pin_folios()
To: Ding Feng <dingf3ng@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Kevin Tian <kevin.tian@intel.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-mm@kvack.org,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org
References: <20261213005548.9685-1-dingf3ng@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261213005548.9685-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 559B3140010
X-Stat-Signature: uc9pc8p8ut74yjexxxrag5ctagdxqx7b
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797285279-79499
X-HE-Meta: U2FsdGVkX18ltMBJUf4wJ2NIQwQ+dVnFZWPho8zgyHjRWfWX9NlssvF/FZwPwwU7LAKMFI8XCrzF3iIo+EkPJ872HjVT1QoSkuzpclMup2P8uG7Gq1V1682DWmfFX3MBoXKVOFtpD/+9mSuXeqy9D60Hu2ib8sFtDXmBt4Egsj8PAndS9EUZp8GWY/8q6UyOEBSQ5aIE4aQbVObOrVQtCYVaa3fixIvIb2APydXqWZvZnro3vVnFcJAPbUwNqFFCXfLJJ2qSzBiMAN1TiWvYNnXZHojHYg4AvMFt9R7lXhQv5xIafRTRDK9EsCjpawV2DV9fkRUP815BgNUdPGmcxXP7+n4b4F+zbSJbkHA3P5aFvVZHNkGwDtshYZtsWuQUHvy2Esdqe+vK0tXFh9uGA8y/X3IAXcpWkIMRKGzP9NKtmABxvF+zxfnA+XGUfKVg68SBd+c6Q9rc2m/gCdLArtQHsHLcjWHO44o6wEjf+w0xHtZTXmQ0XDRktjP5qJQeHFEniORrZUEBHjgDthZVKTSxKA2/hK/yQIlc4NfLuYJ2lOEfSXZaxfMSL1VrWTgKxtf2R0QsEr0LSyIwuT9LMnbLAGh9mxxz09unMNErLg2wR2JYK/rqdYIsHNhPD9qcFUG8DgTTdnzI8m51bDMhfHBHF7jbnIyB2MvO1nbTwemW+xUUa38gst+08y0IjFM2sYh7Sd3tt3tGUm6WrrmxaPkQmSsIKMleLCRa8GGANSrXQo8bKiOPTHwfONbQyD1ftW3znNgp5E5s6JSEkO8qMUkro4BwsiP2exYiGsnF56cNF+mEoZaAoliU/rKAiMhb2dBB/ZA9a4+Mu440GLN7X7gm+rFQP/sCiGSmiMq2M5tYW9hXevgtxD8liqlP5fYqE6ucAj09Cw+gZ3L2/UFE2+4TISpRRnAkcckGmo8Do8vN8ZJr/81UzJdxvl74V+CkSJhKlbpJQsEFeWX2XKJ
 mCTkrqDl
 c0a3Hzdta0ihxAlSVqxdydQnSRvCqv/LYOiaVYQ9Svag2oeMxRwURhGvwl9w/S6FjtVljd9Q3Q4U9XhPUSciox+t/unbYYURhWxNYhFzVcitncRltJzW9Ew7twZ4jjZnQJ2UyBBx7icY8bqyx724tb8kHg7KDql71ZNlz0g1bPqtKXwHzM8YO2P2tHxIhpcwIlXtuQlKQRTSvo+nw/3Qnu4dO9ZGxEHkXsltsAQfLO/YB1ETfUAjTNKKjS3WMrs4eKZGsajF2IBGevwW9Ct1NZ2Rj+cJNoBOUXPop5EV5KmMD1TnYgPO0xYVsHy+oWvdk6j0EFO7aRKPburDIhnUbp6dIlBvJC9OIbXLlIQHOpfKg4KJ8Z9J83Os/emXv6aqjsC3o1vALoXTpLu6Go7h9Z7xD024P0l6plTPN/kmd/qMCXk1YNAXkckwNYDRosIfp3wEn2n8Zj1V5AR7sYaiug3r7pSmbV9vGKhVRLZxn+Sa7Zpx6DXs6pTftdlQ/zPAupwlPdyMXIK3wNwkgUfzVx/PA8VHEZYZz61JgijLf6KObwb50ri8P7GPGsDjCEy5gEUS5cOwHWV7CHnLnJoOVCMTHy2u5aBsJuuXhSb6uVmge2BAfKgajpCwf8Awm970/+QxNY60vrkY0Y40boMkrHa++iBYheuhY90l2IvEXTJ06Etu+zQ1InFyIEg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/13/26 01:55, Ding Feng wrote:
> memfd_pin_folios() pins the folios of a shmem or hugetlbfs file, but does not
> know whether its caller is going to write to them. udmabuf does, and so does
> iommufd for a writable IOMMU_IOAS_MAP_FILE. Neither of them checks that the
> file is open for writing, and iommufd does not check the write seals.

Do both of these interfaces allow for passing in a read-only file?

> 
> Add a flag, MEMFD_PIN_WRITE, for callers that write. With it, the rules of a
> new shared writable mapping apply: the call fails with EACCES if the file is
> not open for writing, and with EPERM if it is sealed against writing.

I don't quite like the WRITE indication, because it gives users the opportunity
to mess up :)

Ideally we'd just not support read-only pinning ...

> 
> Raising i_mmap_writable during the call keeps F_SEAL_WRITE from being added
> before the folios are pinned. After that, memfd_add_seals() sees the pins.
> 
> Both users now refuse a file that is open read-only. iommufd still accepts
> one for a mapping that is only readable.
> 
> Yiming Qian and Keenan Dong reported this for iommufd and sent a fix there.
> In that thread Jason Gunthorpe asked for the check to be in
> memfd_pin_folios(), and David Hildenbrand suggested a flag for it.

Yes, that makes sense. But ideally read-only pinning just wouldn't exist. A man
may dream ... :)

> 
> The udmabuf part was found with the AI coding assistant Claude. Claude was
> also used to write the patch and this text.
> 
> Fixes: fbb0de795078 ("Add udmabuf misc device")
> Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
> Reported-by: Yiming Qian <yimingqian591@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Reported-by: Keenan Dong <keenanat2000@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
> Suggested-by: David Hildenbrand <david@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> Yiming, Keenan, are you still working on this? I did not find a v2. If you
> have one, please ignore this patch.
> 
> Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
> selftests. The results are the same with and without the patch: udmabuf
> passes tests 1 to 5 and then stops in the hugetlb test, and iommufd passes
> 236 tests, including all that map a file, and fails 5 (area_auto_iova in
> four variants and reserved_overflow).
> 
> I also have a test case for each of the two, which check that a read-only
> file is refused with EACCES. Both pass with the patch. I can send them to the
> maintainers privately. The check for write seals in iommufd is not tested.
> 
> The check runs when the folios are pinned. From reading the code, an
> IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
> read-only file, and the error comes when a domain is attached. If you prefer
> the error in the ioctl, iommufd needs a check of its own as well.
> 
> Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
> different patch there.
> 
>  drivers/dma-buf/udmabuf.c     |  3 ++-
>  drivers/iommu/iommufd/pages.c |  6 +++++-

I assume memfd_luo_preserve_folios() doesn't need care (read-only)? Worth
spelling that out.


>  include/linux/mm.h            |  6 +++++-
>  mm/gup.c                      | 34 ++++++++++++++++++++++++++++++----
>  4 files changed, 42 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index 0189374..b77ad3c 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c
> @@ -320,7 +320,8 @@ static long udmabuf_pin_folios(struct udmabuf *ubuf, struct file *memfd,
>  
>  	pgcnt = size >> PAGE_SHIFT;
>  	end = start + (pgcnt << PAGE_SHIFT) - 1;
> -	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff);
> +	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff,
> +				     MEMFD_PIN_WRITE);
>  	if (nr_folios <= 0)
>  		return nr_folios ? nr_folios : -EINVAL;
>  
> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
> index 7187a3f..096fc54 100644
> --- a/drivers/iommu/iommufd/pages.c
> +++ b/drivers/iommu/iommufd/pages.c
> @@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
>  	struct page **upages = user->upages;
>  	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
>  	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
> +	unsigned int pin_flags = 0;
> +
> +	if (user->gup_flags & FOLL_WRITE)
> +		pin_flags |= MEMFD_PIN_WRITE;
>  
>  	/*
>  	 * todo: memfd_pin_folios should return the last pinned offset so
> @@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
>  	 * if upages == NULL.
>  	 */
>  	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
> -				   nfolios, &offset);
> +				   nfolios, &offset, pin_flags);
>  	if (nfolios <= 0)
>  		return nfolios;
>  
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index f5c9519..b4323c8 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -3637,9 +3637,13 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
>  		    struct page **pages, unsigned int gup_flags);
>  long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
>  		    struct page **pages, unsigned int gup_flags);
> +
> +/* memfd_pin_folios(): the folios will be written to through the pins */

s/will/may/ ?

But also, why do we have to specify that only this flag is for memfd_pin_folios?

> +#define MEMFD_PIN_WRITE		0x1

We should probably have a dedicated __bitwise type for that. See fop_flags_t as
an example.


> +
>  long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
>  		      struct folio **folios, unsigned int max_folios,
> -		      pgoff_t *offset);
> +		      pgoff_t *offset, unsigned int pin_flags);
>  bool file_is_memfd_compatible(struct file *file);
>  int folio_add_pins(struct folio *folio, unsigned int pins);
>  
> diff --git a/mm/gup.c b/mm/gup.c
> index ace9e68..2b73e8e 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -3606,6 +3606,7 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
>   * @folios:     array that receives pointers to the folios pinned
>   * @max_folios: maximum number of entries in @folios
>   * @offset:     the offset into the first folio
> + * @pin_flags:  MEMFD_PIN_WRITE if the folios will be written to, or 0
>   *
>   * Attempt to pin folios associated with a memfd in the contiguous range
>   * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
> @@ -3620,13 +3621,17 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
>   * would be controlled by the userspace. This behavior is effectively the
>   * same as using FOLL_LONGTERM with other GUP APIs.
>   *
> + * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
> + * @memfd must be open for writing (-EACCES) and must not be sealed against
> + * writing (-EPERM).
> + *
>   * Returns number of folios pinned, which could be less than @max_folios
>   * as it depends on the folio sizes that cover the range [start, end].
>   * If no folios were pinned, it returns -errno.
>   */
>  long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
>  		      struct folio **folios, unsigned int max_folios,
> -		      pgoff_t *offset)
> +		      pgoff_t *offset, unsigned int pin_flags)
>  {
>  	unsigned int flags, nr_folios, nr_found;
>  	unsigned int i, pgshift = PAGE_SHIFT;
> @@ -3648,6 +3653,23 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
>  	if (end >= i_size_read(file_inode(memfd)))
>  		return -EINVAL;
>  
> +	if (pin_flags & MEMFD_PIN_WRITE) {
> +		int seals = memfd_get_seals(memfd);
> +
> +		if (!(memfd->f_mode & FMODE_WRITE))
> +			return -EACCES;
> +		if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
> +			return -EPERM;
> +		/*
> +		 * Fails if F_SEAL_WRITE is set, and keeps it from being added
> +		 * until the folios are pinned. From then on memfd_add_seals()
> +		 * sees the pins.
> +		 */
> +		ret = mapping_map_writable(memfd->f_mapping);
> +		if (ret)
> +			return ret;
> +	}
> +

This function is getting ever longer and uglier :(

Any chance we can move that into a helper?

>  	if (is_file_hugepages(memfd)) {
>  		h = hstate_file(memfd);
>  		pgshift = huge_page_shift(h);
> @@ -3745,11 +3767,15 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
>  		ret = check_and_migrate_movable_folios(nr_folios, folios);
>  	} while (ret == -EAGAIN);
>  
> -	memalloc_pin_restore(flags);
> -	return ret ? ret : nr_folios;
> +	if (!ret)
> +		ret = nr_folios;
> +	goto out;
>  err:
> -	memalloc_pin_restore(flags);
>  	unpin_folios(folios, nr_folios);
> +out:
> +	memalloc_pin_restore(flags);
> +	if (pin_flags & MEMFD_PIN_WRITE)
> +		mapping_unmap_writable(memfd->f_mapping);
>  
>  	return ret;
>  }


-- 
Cheers,

David

