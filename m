Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5515E606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBaO3hIC
Received: by kanga.kvack.org (Postfix)
	id 0104B6B05B5; Thu,  3 Dec 2026 05:02:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F29FF6B05B7; Thu,  3 Dec 2026 05:02:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E40626B05B8; Thu,  3 Dec 2026 05:02:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AB0C66B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:02:42 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F1015140625
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:02:40 +0000 (UTC)
X-FDA: 85502232480.15.05C6292
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 894CA80004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:02:38 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBaO3hIC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292158;
	b=UzzD6O7UYPh5BufJYoSsGIh9UJCApYhTWVQzZlZF473fNvdFY/kHWMRt9iZ38ya2nUfIFT
	4RqMau/WbAvCMIPc8uNn7pKa0nruS6+IVe9qFiyuR5krEwU7pOR/VMd9aY+5zj7NDY4OXu
	ttdN6vgU/IvYWT5ZcSTXxzLo+C30I1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zHRmyFcDs0xR5YAZKIGp5n56MB5BY4OSEoESCFFJpjk=;
	b=BY4ycibwuILLQFaabXioIGc0WGYbzSXMBCSM6k0mfYTQ430Ur2ju6MOnu4LF7DhhT+Q7Gk
	qOT3M+tZQExqEVYwaMynVR3nQPJ2+pbQ8mHhHjQniFkfaLDD2UgpnSW/ziDr7WcjbU9MsV
	WbiATYepWtHN7ILd0uMEfT9Uo4qXCR4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBaO3hIC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA8724121E;
	Thu,  3 Dec 2026 10:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5FB51F000C1;
	Thu,  3 Dec 2026 10:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292156;
	bh=zHRmyFcDs0xR5YAZKIGp5n56MB5BY4OSEoESCFFJpjk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QBaO3hICwpFPigPnntB6vY7BR6gsaepSBSO/LCo7Yu3buZFHNofZ+4M6hkuaaz2Mq
	 aFI0pqASQLIMTcXgIn+xSzg4BhOgFRMGd0JaHDn9Mn0aE/CMphsV7VO1DyL+9eoQJ+
	 TdyTBexZNm+j9Y9Bq/gYEan25nwb660VWyaSWqu8k7FZCNjQDTlMGotydjNrPVthjI
	 BAPpQbFSNBEJ+sqyqaRslzU3Zm0xhGcpLTn7JC9OA/4fcSP77d+353ithbCktOerSS
	 VXWM5BOVD3k6ihrzYepI4tAD9bu6+W7hiZ5YlZSYPhmPJEJKue2DzxNnLIA9iGUGOw
	 C0y9y2TuaGVrw==
Message-ID: <9755d72b-d081-44a0-9de6-0f9deda1e339@kernel.org>
Date: Thu, 3 Dec 2026 11:02:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
To: Naman Jain <namjain@linux.microsoft.com>, hch@lst.de, axboe@kernel.dk,
 akpm@linux-foundation.org, viro@zeniv.linux.org.uk
Cc: osalvador@suse.de, logang@deltatee.com, leon@kernel.org,
 kbusch@kernel.org, ssengar@linux.microsoft.com, linux-block@vger.kernel.org,
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261203084315.3776182-1-namjain@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8rmi7od4fhirms5sdtdpfg733t4fp487
X-Rspamd-Queue-Id: 894CA80004
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796292158-580504
X-HE-Meta: U2FsdGVkX1//vdxwWgU+9fexWGesumYUbvg/E03J1hmP1XVwtZMjYymLtcbL0CP/vstlMehgV+ue+7OMjKNNaA1mv18kM82vd8igXUMMUCvIFnyFGn5uYxpUm3MWRgbVm/Bt64yVgK3lHcDpOmkm8tKosuQcT42O3hnWVI/uwHXpiJIEkZrA0/cjp+Wb3lUhljcobqXtacWeFeMH7cxRqZGupaPG1AYw7q92T46DjdW3F1x3OTT1ztRNud/VKXoOLpVeBr8fBl+aexwMHM4fKdLrtq66xftPH8jZkU0f4YxCQD+fqWT9x+NvmbbnSE49/YJRgu9NaraErIrt4ICMs/A1x61S0NedZjuqbkNyUcqwAEXiS7C8GPBrFriwB+r1S4NRkng/eeZqW12dpCjwg2tublVunJAZH5q8SSyXZ9G5oI87OLlk/stPANI0OxjWZfaFoiua7FJHRvKDCRVVUD6cLsPB/lYOeeISQDPWyRH1yPqjCiR92jZkyxslybKySOtDYClt7ITRNT8ajxdKRER9Fj8fDFYO9oJGj/N9uHORrSOPEpdL28RkOOG5lP2c+vo4ZRdR+sGSNRejEPw6LYEiohU6mXawEiL6H472+VqPSZtDF2U98A3tMGnRvQp07SazZ6Oyd7pNNWdMzlsAlkDCqR9tPsULrylKdHrAwOl4xQYQCw1cZ1TRxHgM54/CioAEDJLtMnxs79iZp7F+eRRLQswoMJ8QIU4YRpCwMjH6Jrq+PAW6VmzuH719e4zXuuM33o5E4xbypq1Q5gq95uZadGO+HhXGflWvkr+o1WIwOg45UpEyVh80o0Kt1GYRKcvoKyYCZckDaIlY94QfPJT3Xtw9CQYNy9kp6Qi8fRAYlriq0FvKLCP4VT60FyucHBpflzyHbGYH/x6rHimR0r56ifTZog0G1P2KD8xyY1+JvfUN7byqN4Mb5z659rQpB6rg/RC6lXuv4dZPx9l
 acQSqmMb
 sqDf7FsOJbdtJB4ROJ/+dozkksKfowi7xiH6jr5tYGJhZg0U2PRS/Xa8qMCe3VB2gOmKA5AeJA+8PCuOigwMwh8r+T85znjDJg1fw94rvYvn6FFy1k1G985kx8cwyJhBMkT3wCLbxEDf2e/ivl7D27kvOU84W8ffqt9rRJsKdaSiPXys3S7EO3IKoTEz5DcSyoCR6NDxHfm7clQrcihSjmp+6hgyWyrTQROZoLOqCu4Al1uIpoDhj+fvv0R6EaDNVZbkn54EdySIVkKdtJaZOIQrr7Ge/hk22sks03M2S/Dzf4Ojpl6yPwC4ZinsX11cKKxOtK20mSn3Oiflsgo63OsN+IBqGGd2Os6CyF5IevO2i2eGI9W72rxkAONHGsoh2YXXX+bVeNczK3IWWmhjOWlrUQUxQ9VTEaGqn0ouX9tq51Vmnyago6Rb6xFnOSaf9r+BY+fh6121V76x5vohPvHSBvPqe39Yqrsn3xgex6kntmV6kC6xYl9WqRVl24swVISL7N8FRfBQM/B9521AoXu+B2jEv2OuhSJJ09eKQHs791U32WWwGjgLpsQrFKXQ1Bo9+jMfzTDtrU1s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 09:43, Naman Jain wrote:
> Commit 38446014648c ("block: don't merge different kinds of P2P transfers
> in a single bio") made bio_add_page() reject pages from different
> dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
> with compatible DMA mapping requirements.
> 
> Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
> compatible zone device pages") allows these pages in separate bvecs.
> Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
> prevents physically contiguous bvecs from different pgmaps from being
> merged into one segment.
> 
> But iov_iter_extract_bvecs() still rejects pages from different pgmaps
> without checking their DMA compatibility. Direct I/O uses this helper,
> so a non-atomic request submitted as a single bio transfers only the
> data before the pgmap boundary and returns fewer bytes than requested.
> 
> Fix this by moving zone_device_pages_compatible() from blk.h to
> memremap.h and using it in iov_iter_extract_bvecs(). Rename the helper to
> zone_device_pages_dma_compatible() to make its purpose clear.
> 
> Fixes: 38446014648c ("block: don't merge different kinds of P2P transfers in a single bio")
> Cc: stable@vger.kernel.org
> Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
> ---

[...]

>  static inline bool folio_is_device_coherent(const struct folio *folio)
>  {
>  	return folio_is_zone_device(folio) &&
> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index 56c59a2b589d3..32b57f5747782 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -4,6 +4,7 @@
>  #include <linux/fault-inject-usercopy.h>
>  #include <linux/uio.h>
>  #include <linux/pagemap.h>
> +#include <linux/memremap.h>
>  #include <linux/highmem.h>
>  #include <linux/slab.h>
>  #include <linux/vmalloc.h>
> @@ -1968,7 +1969,7 @@ ssize_t iov_iter_extract_bvecs(struct iov_iter *iter, struct bio_vec *bv,
>  		unsigned int nr_to_add;
>  
>  		if (*nr_vecs > 0 &&
> -		    !zone_device_pages_have_same_pgmap(bv[*nr_vecs - 1].bv_page,
> +		    !zone_device_pages_dma_compatible(bv[*nr_vecs - 1].bv_page,
>  				pages[i]))

Nit: ^ I'd just fit that into a single line to de-uglify.

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

