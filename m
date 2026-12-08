Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99511606A682
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6QhnU5H
Received: by kanga.kvack.org (Postfix)
	id 775CC6B00EF; Tue,  8 Dec 2026 05:33:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74CDF6B05B0; Tue,  8 Dec 2026 05:33:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 663146B05B2; Tue,  8 Dec 2026 05:33:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E7DA26B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:33:18 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6F142160868
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:33:18 +0000 (UTC)
X-FDA: 85520453676.10.FBEE7AD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id A9E544000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:33:16 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C6QhnU5H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796725996;
	b=KuUBXuGkFVph5oss3dq9iKqAM0+IZ5+KgJNgsEY3k/L0lFUzZvvy4nMfrneQaYdJ0CUkTs
	2u9WApksyy0wcMkrzprQLCZ3uGNMoW2ky8V88Cvi1GjI6eDTkry19eDPT3bOHhtAokWnY9
	/JNYlyKDDGadygE1k3QhrFZJddl/kNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796725996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jm4JXZwY7TIslUFLv3+A0ltaz4KlG3Djaz19XeGl334=;
	b=R1DLDtBniuNGtDOQUmdWtO8iFZ/NQOVuDzLWQnM18fvJhhHhAqGddnRh0Ufq1Y/G92M+oe
	DMlRZfp5sPEhAhlVLqgjOhy/r1hsEGp/HTSyE9qyFSd6V2mpb+mTJlXh86rvEdObRBSqEj
	HmA8o2/1pVMleMT0zHwbIHWHQE0Gd48=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C6QhnU5H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C1F3611FD;
	Tue,  8 Dec 2026 10:33:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41181F00936;
	Tue,  8 Dec 2026 10:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725995;
	bh=jm4JXZwY7TIslUFLv3+A0ltaz4KlG3Djaz19XeGl334=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=C6QhnU5HkimU4B2+C+STSAFCtSf3ENbJxuC6loVX1SYMJSQSqVa0jdjLFvfxbE7o0
	 4S2WGm4IMcYyZPhcrH3VY15erhOQ0TbtZ2tF1zUK2qT5ZwHMRvBVQg06xp8hUuE4DR
	 M9AF9jecjGfa327JORzSLmbSHlfef9iXmi8aGfeSokPp8ITB/SCWC4tIK0yOkv5UPS
	 OM8jYaJrJrqj7k8PoIBxkkgnlbNpkVVSEPkEnJ4EGMgjTb0Fl2O0NUFvJ9c5INjRHv
	 noKRrAy2HMNuGr4WUO8mLQosvuCqGhbHgbLhVdVz41c1Fai2wsjjK9HsimKLmMV4zz
	 Rk6ZPOCQTuMww==
Message-ID: <adc09181-d09c-4235-ad35-0d65780f4a7e@kernel.org>
Date: Tue, 8 Dec 2026 11:33:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: fix /proc/kpagecgroup oops during large folio
 allocation
To: daejun7.park@samsung.com, Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>, Zi Yan <ziy@nvidia.com>,
 Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261208-kpagecgroup-alloc-v2-1-06a9ba0f700b@samsung.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208-kpagecgroup-alloc-v2-1-06a9ba0f700b@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ibjceuxujqnbouyu5wwetrsucfuyzkqo
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: A9E544000A
X-HE-Tag: 1796725996-887418
X-HE-Meta: U2FsdGVkX19A4JiYSnDg/tSxuO05wvydwOGZ6uIVjVaRhHVKXuz6TU28OqyqZo9vVXT/m93edlJW21JLwMtCEac6pogKs4Pjwk8y6d0Bz8N/C9DaYnBYpHwrd+AXOoc+UaZXWz67lt1bx2qltJqA5b30w9yGuc9GWxthmHk8polzYStNx3GyJ5owDrRJMOm8p7m536F4Di1Eb0kKAOP88S3zshfYjz5qdPyN4WX8BeTvC4XMSS2YTVisBESm/i08dAHZGeebNG/I/8szygYloJyUUT5RVHxuXT8CvJUflXYvltKpTP6BCeUFgy+D5NLOu4bFLAktDz29fY7PnI7WmpaXUedXpUa2jwSoicYEkTkg+mCPLw3v4MDJBWdSuVyUxNi/h4PBb9We3KCvNTfyHMjKUyuzMErQZUG9Vf8syMdq3ap5Pv13fCuocj91DjVaiT47stcfWEap4EAwuOZ6+/4aTNsgeM9hd6ahWsZoQPW7vinkiOcPEMTCXFdnV+mRhL9xL8+NDEX5wGI1rmfbdQp/cOweQ/IZerTbvoJ61JXDpT+dnj5WjtdFDA7lK2s2VbwzRm96grX3XHPTxXP9jsaCbV4KlnyFK9FW3zOuXE+ZJlKqyqB3pRPemcZKhuf4bztjlPGICmKS3Yq/ZTpO293glevHLFmR7t/j72N/AqfzqD5BClM2ukHY0TinM8kOeh8m7ywgPp+yAUZTQa7fdA8V33NSld6L4TfyyrOjRZ4rh+qDCdXVJVovSRRCTtwxEK6LJdWNQVI0zFFQIJE9Mh9S5Bf8P5+pwh4yQTYbjdNLHGjbkVSG6YbowLEJQjo+Fq4DN9fXaMlKxXfLgkfoylTHeVxiFBQRVl3msNOY73BpMfU/w/rXCe9JSVdO9WvPNRGUS5C31XfUAjBm+hsSnY12LKe+VbmbYZ8M2gUtveBsFeF1mhAaiVjxRvyEhsHVQecCI4gIsBsMh6BPJEp
 m4l3bjjz
 znnm1z4o2e0ZgRPMrf7xk1ksLwnvU8nLTxRQNmkU1m2LLXUkMs+fRYiL+njOazmJSWFBLbWlYk85LtYz2LRETYhvY6Op9OrXAJfMuhz6uhGSw5q9PhIrMPnTVQbyYR9OFuEu0Ivi85KA0SdcyzCtJkWo16CF44HY3BLxITN2dZ1WxiLYubn4YoCV5zTH9fH3jZYCccY0hVi/9sYlTvipF16uJG2UIYN+jwuSOrmSCkT3bpiNcRey5gXbX8vgZ/fL99sdMy+wHWuD18wTdyd+EAg9dSAVOsC2zXoM4f6YGEqJ2Nbywt17ttMgMu4+rjqs4qKc7pHRjJ3s2Ryln8wYyvXN/m/5t8ynCESYCGcnq8xpj/rRbx56pJCTeZxEOeio/aMZi4z28BJPkHcEC48NUebRPT5JT/7BO2jjB7To9aPYdCRUjYDpyx5Qw00ynAAMiJlmO5FhjsVdWj0/NoL/wCwJ9hxwpfcaxH1234XrglDVVcvFfHv4hhEwCjQhWwubSIhS892dS8pXTdBgJwx9Nn0o75Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 04:46, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> Reading /proc/kpagecgroup can oops when a large folio is allocated at
> the same time. Reading the page_owner debugfs file can oops in the
> same way. Both need root.
> 
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer.
> 
> A PageTail() recheck after the load misses a folio that is freed
> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
> page_owner tests the same bit to print "Slab cache page", so also
> check PageSlab() there.
> 
> Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Tested on x86_64 with KASAN (mm-new) in an 8-vCPU QEMU guest: six
> threads read /proc/kpagecgroup at head + 1 of PFNs where another
> thread keeps faulting THPs in and unmapping them. Base oopsed in 4 of
> 4 runs of 300 s, this patch in none. With a test-only udelay(200)
> before the memcg_data load, base oopsed after 0.23 s and this patch
> ran 300 s without one. Not tested on big endian.
> 
> The huge_memory.c hunk updates a comment from "mm/huge_memory: set
> memcg_data before a split page leaves the folio". With this patch,
> that patch and "mm/page_owner: also check PageTail before reading
> memcg_data" only make a split report the memcg (by code reading).
> 
> Changes in v2:
> - Subject and opening paragraph as Andrew suggested; drop Cc: stable.
> ---
>  include/linux/memcontrol.h |  6 +++++-
>  include/linux/mm.h         |  2 +-
>  include/linux/mm_types.h   | 14 +++++++++++++-
>  mm/huge_memory.c           |  2 +-
>  mm/internal.h              |  2 +-
>  mm/page_owner.c            |  6 ++++--
>  6 files changed, 25 insertions(+), 7 deletions(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 72a2a385b35..2ac07098ab4 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -365,7 +365,11 @@ struct mem_cgroup {
>  extern struct mem_cgroup *root_mem_cgroup;
>  
>  enum page_memcg_data_flags {
> -	/* page->memcg_data is a pointer to an slabobj_ext vector */
> +	/*
> +	 * page->memcg_data is a pointer to an slabobj_ext vector. The first
> +	 * tail page of a large folio also has this bit set, in _nr_pages,
> +	 * and holds no pointer.
> +	 */
>  	MEMCG_DATA_OBJEXTS = (1UL << 0),
>  	/* page has been accounted as a non-slab kernel page */
>  	MEMCG_DATA_KMEM = (1UL << 1),
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index abd427c1364..7f03468a11b 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -1913,7 +1913,7 @@ static inline unsigned int folio_large_order(const struct folio *folio)
>  #ifdef NR_PAGES_IN_LARGE_FOLIO
>  static inline unsigned long folio_large_nr_pages(const struct folio *folio)
>  {
> -	return folio->_nr_pages;
> +	return folio->_nr_pages & ~1UL;

The whole reason of folio->_nr_pages is to ... not perform calculations.

Otherwise we can just do

1 << folio->_order;


Isn't there a way to keep the (unimportant) /proc/kpagecgroup working without
harming the (important) fast path elsewhere?

-- 
Cheers,

David

