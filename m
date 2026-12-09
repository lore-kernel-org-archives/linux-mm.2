Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4E29606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YawYwAhS
Received: by kanga.kvack.org (Postfix)
	id E48576B05B0; Wed,  9 Dec 2026 07:31:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1FC26B05B3; Wed,  9 Dec 2026 07:31:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0EA66B05B4; Wed,  9 Dec 2026 07:31:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B38E96B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:31:43 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 50ED3A7E2B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:31:43 +0000 (UTC)
X-FDA: 85524380886.01.D665ED8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9E128100004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:31:41 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YawYwAhS;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796819501;
	b=jiS3jte4+S7re6vBG2myEHknb1WKNtse9chV7w90wQa1ZfHAIbBiT4xTyjmw0UIl+7eHMa
	zgq5xiIHV+dXYXObDrUWnZq4QPCeyC19rGfwmlDFYDd1BJfTkFXmtydFRy2+nZ+8YlAhaT
	1R/810IjpeR9jNoZAGwFNnrAphhWJGM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796819501;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yoZI5jty2SvknBSJnA7w/MfK+Iur0l7OFemtyDeblTc=;
	b=JjPPTRXSget1fc61fmI8QFi/RloNvfRdfFc628ARgxzf1rQgXPVlvtS9xAIoO3W2PotYME
	bNAC8HM36lKXtsXVoERzocMmqfqe3/+OnCjs4Xj9WTdH37gmzew3osulXLq132RT9xzGVP
	Xk54a6BS5rW1Nyzvr5XiFrBO2tLJHMg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YawYwAhS;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD86342A0E;
	Wed,  9 Dec 2026 12:31:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4004A1F0092B;
	Wed,  9 Dec 2026 12:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819500;
	bh=yoZI5jty2SvknBSJnA7w/MfK+Iur0l7OFemtyDeblTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YawYwAhSVR8rJmeK9Zm6NMprCTEmz69kvmMJQSFXZvYKLz7mUmRhHQv6RxC4gOaPS
	 GEI5mRDG8QuPKLg/6/C15zugfVWelDDWBvUIOL2UhjWYsKCIsiAXB5blehBfbzQa7o
	 fsqaZ93/pfN8UHyhhPKC3SOKnbS4lglvathWgGFwYxQicNvMpv+IspVTuPaSB9md6p
	 zQlaG4mq7Ut77NsYAtLJ9kerEUaFVXZE8A5/GSKiITgI8SrRBX24KiOOSKl/yTtsVS
	 1sLtIUWgmFwXbk1OsN3o5A3F7TfectEh84SWtqFj0rmOCCFsTMdK4OLNjAJlLGBtrb
	 2UX2Yl5s34ytA==
Date: Wed, 9 Dec 2026 12:31:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Xuewen Wang <wangxuewen_ky@163.com>
Cc: akpm@linux-foundation.org, liam@infradead.org, vbabka@kernel.org, 
	jannh@google.com, pfalcato@suse.de, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH] mm/mincore: batch page-cache lookups for page-table holes
Message-ID: <axlIyZQO2zdJH_A2@gremlin>
References: <20261209121128.2132438-1-wangxuewen_ky@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209121128.2132438-1-wangxuewen_ky@163.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9E128100004
X-Rspam-User:
X-Stat-Signature: c5yh13yemzie61ama1iy9mkmxutczbjm
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796819501-501137
X-HE-Meta: U2FsdGVkX1+AUSy+fIL3sPtb4DeJ8p84DMelgItbE+bqNndha00XCGRpKrt6LmJDtn/oPgFkv7QNlR/X4yj5gHI4abkZ1bF1PvBwIUsJ3gqhRpZJvJW1mfJnyTtcq+P0cSLd06PleXG1RqK62rmfDIyz4flVKKNsQglc2tV81Bju47fYhEXNQPZXmJs8eM3UTdQ+DmC+OF0TUUorsC6zN+2TkG8nV7b+/jWd71cOmqT8EOV2GNJxd/NaAZB0sUfcLkz2ySaHubMjiWTdc6utEX0/lejC8hA2/pwr7EJwS0q76ebozDNmxvdSERaX4Tdz4+SzcU0V60Me3u2mA3SxQzeuiKnAZYgYqVDufue5sRUaV9VJ+dBVKNw9MOz1PZQ03ZumasWuMIc/uMbDn5dmqjSdjhsAGhrcHXIyKK+BRVOs5HY+4/0UePwnELxaU29zGdj7Z0o8WMcUxl5xUsxTNqRK8Ury48HuKxEuU+U3t+BOuGnGNOEYLB3U7E3E8fSWbv/CjluXi6h5YWaCpZT3f6G1NydG7NDM5QeZthwKpleURdFkPIZ90utt+lHhIsMQ/YUJYwAMf9IXjy02zhfpVUUjP6lNeTd1YNhBqMJniot4p+1tVEtFtEDXLVwMyiTEIdIMyoTLy1ImV9uG7aP1nc8F/30ijBUXzf5mWll1E27izC3U0pVM8EEU1+37SGgSeNs6xmKId754IYrySqXGOWOcu35x76V0bAfbp/Yfs+A20ojt7bmzkOzF8wL5u5iszRfLEUNHE087jF7wUD7P3P5DOyavgGwdi4wWhQKS9CPykgH07IqCZwBBTNinyoBRAkVeqPamnAbWCyG+buMCjoJm1hJ6oL+BpJLT+hvoTQzQWd22FZMenPnqjjBVenW++5YajvzgBOA78PuLcxlpCM9EHgUi5bwQotEw9tSpniXHsZ+qiPbAN5FE7Lthe0PMe3edhHmWPf4r2wpskkk
 YjbGDXIG
 2NRSKCjBofEIzH+69LtEyQdMW2ktzG/nHruOeMGLqqaKy4uBKZid/OzlaOoTaozBLwTuxzYnli2SUSjU4fTrEL48asN+FUJGNX7X8eM8dcfjZlOxwt2DtvH1dR+RZE7kb57hkJ5hH8wB/OzSmV+Cwu1Zsr3WMs4iE8B7aaNHsgQvh8S+JIcknSBr5MZmh+fdMoOBqZA0HFKE+xJXyCuicIA6+SYYKmPR4kvykGrcXpSJEsXELMHlzVSqLItLYmT6ZzqNb8TStTa9RVeAZ8k2cDSWoWD7xUjcLsl3EYSIcNSqsGCM7nKYPlgbaghM27agurHmckskjtiyxMwAMnNuZBg5V8SytNDIVIt/9V5yImEgNQfyMwfLvJltSM3yTOZ8HyFh3hmkcAQnqnCJraMq8GHZ8I1x5WGZMjcULYzu5PvluI68tlnB/DIF0A4NxauaOTqME5NPi8qTWmWkCbu3FV5v3/CZZ0+f+OxmLBpO7q/9lM++Kt5i3bgrY9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:11:28PM +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
>
> Page-table holes currently query the page cache one index at a time,
> repeating lookups and reference operations within large folios.
>
> Use find_get_entries() to batch these lookups and fill each folio span
> once. For shmem swap entries, continue batching adjacent indices. If a
> gap may cover a multi-index swap entry, release the batch and use scalar
> lookups for the remaining range. Release referenced folios through
> folios_put() without draining per-CPU LRU queues.
>

A commit message should say why you're doing something, this doesn't.

> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>

You've not said why this matters what workload actually motivated, user-visible
effects, really anything.

In any case, we're not really accepting this kind of change [0], esp not in
-rc6.

And the code is really horrible, not upstreamable at all.

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

> ---
> 64 MiB KVM queries on Xeon 6766E and Kunpeng 920:
> CPU time change versus the unpatched baseline (negative is faster).
>
>                                       Xeon     Kunpeng
>   Resident large folios, tmpfs        -98.55%    -98.91%
>   Resident large folios, ext4         -90.48%    -93.01%
>   Order-0, cold swap                  -15.53%    -30.25%
>   Large-folio prep, cold swap          +0.38%    -58.63%
>   Order-0, swap cache retained         -9.65%     +0.55%
>   Large-folio prep, cache retained     +0.42%     +0.01%

What are you actually measuring here?

>
> Resident-file results query page-table holes. Large-folio preparation
> means >90% compound pages before swap-out; reclaim may split them.
> Warm swap retains swap-cache pages; cold swap evicts them with guest
> memory pressure and verifies zero residency bits during measurement.

I can't parse this sentence at all.

>
> Medians of boot medians, 11 samples of 128 calls after three warmups.
> Regular and warm-swap cases: eight and four boots per variant,
> respectively; cold swap: sixteen on Xeon and eight on Kunpeng.
>
> Functional, folio-split and concurrent swap/truncate/punch/regrow checks
> passed on both platforms. Separate x86 Generic KASAN and helper
> ASan/UBSan checks passed. x86/arm64 builds were warning-free and
> i386 mincore.o compiled.

What actual workload motivated this?

This whole thing feels like you asked an LLM to be succinct :)

>
>  mm/mincore.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 73 insertions(+), 2 deletions(-)
>
> diff --git a/mm/mincore.c b/mm/mincore.c
> index 3ed3ce06adf2..41b0fa69fd63 100644
> --- a/mm/mincore.c
> +++ b/mm/mincore.c
> @@ -9,6 +9,7 @@
>   * The mincore() system call.
>   */
>  #include <linux/pagemap.h>
> +#include <linux/folio_batch.h>
>  #include <linux/gfp.h>
>  #include <linux/pagewalk.h>
>  #include <linux/mman.h>
> @@ -136,12 +137,82 @@ static int __mincore_unmapped_range(unsigned long addr, unsigned long end,
>  	return nr;
>  }
>
> +/* Only used for page-table holes; single-page PTE lookups stay scalar. */

A single AI-sounding comment...

> +static noinline_for_stack unsigned long

noinline_for_stack?...

> +mincore_file_range(struct address_space *mapping, pgoff_t first,
> +		   unsigned long nr, unsigned char *vec)
> +{
> +	struct folio_batch fbatch;
> +	pgoff_t indices[FOLIO_BATCH_SIZE];
> +	pgoff_t index = first, last = first + nr - 1;
> +
> +	memset(vec, 0, nr);
> +	folio_batch_init(&fbatch);
> +	while (index <= last) {
> +		pgoff_t batch_start = index;
> +		unsigned int i;
> +		unsigned long done = nr;
> +
> +		if (!find_get_entries(mapping, &index, last, &fbatch, indices))
> +			break;
> +		for (i = 0; i < folio_batch_count(&fbatch); i++) {
> +			struct folio *folio = fbatch.folios[i];
> +			unsigned long offset = indices[i] - first;
> +			unsigned long pages, count;
> +			unsigned char present;
> +
> +			if (xa_is_value(folio)) {
> +				if (!shmem_mapping(mapping))
> +					continue;
> +				vec[offset] = mincore_swap(radix_to_swp_entry(folio), true);
> +				/* A gap may belong to a multi-index swap entry. */
> +				if (i + 1 < folio_batch_count(&fbatch)) {
> +					if (indices[i + 1] == indices[i] + 1)
> +						continue;
> +				} else if (index == indices[i] + 1) {
> +					continue;
> +				}
> +				done = offset + 1;
> +				break;
> +			}
> +			pages = folio_nr_pages(folio);
> +			count = min(nr - offset, pages - (indices[i] & (pages - 1)));
> +			present = folio_test_uptodate(folio);
> +			if (count == 1)
> +				vec[offset] = present;
> +			else
> +				memset(vec + offset, present, count);
> +		}
> +		folio_batch_remove_exceptionals(&fbatch);
> +		folios_put(&fbatch);
> +		/* Swap entries can cover multiple indices: retain scalar lookup. */
> +		if (done != nr)
> +			return done;
> +		/* A folio ending at ULONG_MAX wraps the next index to zero. */
> +		if (index <= batch_start)
> +			break;
> +	}
> +	return nr;
> +}

This code is utterly horrible. No thanks.

> +
>  static int mincore_unmapped_range(unsigned long addr, unsigned long end,
>  				   __always_unused int depth,
>  				   struct mm_walk *walk)
>  {
> -	walk->private += __mincore_unmapped_range(addr, end,
> -						  walk->vma, walk->private);
> +	struct vm_area_struct *vma = walk->vma;
> +	unsigned long nr = (end - addr) >> PAGE_SHIFT;
> +
> +	if (vma->vm_file && nr > 1) {
> +		unsigned long done;
> +
> +		done = mincore_file_range(vma->vm_file->f_mapping,
> +					  linear_page_index(vma, addr), nr, walk->private);
> +		walk->private += done;
> +		addr += done << PAGE_SHIFT;
> +	}
> +	if (addr < end)
> +		walk->private += __mincore_unmapped_range(addr, end,
> +							  vma, walk->private);
>  	return 0;
>  }
>
> --
> 2.25.1
>

--
Cheers, Lorenzo

