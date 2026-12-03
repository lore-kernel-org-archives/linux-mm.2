Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F371B606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2pBI0ooE
Received: by kanga.kvack.org (Postfix)
	id 2473A6B05B2; Thu,  3 Dec 2026 15:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21F376B05BC; Thu,  3 Dec 2026 15:03:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1361D6B05BD; Thu,  3 Dec 2026 15:03:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D79126B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:03:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 76ACAA0148
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:03:25 +0000 (UTC)
X-FDA: 85503746370.02.05A0A61
Received: from relay.hostedemail.com (unirelay09 [10.200.18.72])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3B1A51A001F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:03:23 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796328203;
	b=nMvGMv0ASDHBNQXSmU/wfTmtlnPTnHqTmwH1SVnCyhJVbd40/FOD3VXvs3h+AN5mwsdDcf
	UzuMvZ6LLR2yH7LRRmziyZdV9B/ZEz+18rsR1VJVc1XOChr0bsVlQOs1Xa4NR3jda1KfXO
	62hStrhwcNLz31K/uuKMKzzYaakKxA4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328203;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4k3v/hppPEA47+xfULEu8Eh/9DLMT8TZ4EHpPCJ6vhA=;
	b=pmPBdiY3utgYaRMC9JjKfFo6GrYuZV3GLqVOORZSaGEChsuiLOqX6g36qhWD1Bh+7IHy31
	cQdMHtqdpNnUAQKmZSB5GShUjGMEUaJHWnX5/8gSWr8+w1LbX0NPRxq6PevRIx/rI6JAa0
	k3upfZDw2rFu0APMoZjI/3ayxszb1es=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
Received: from relay.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C30AA80133
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:03:22 +0000 (UTC)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9F302A00E6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:03:22 +0000 (UTC)
X-FDA: 85503746244.27.064AAA6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id DD07A1C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:03:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796328201;
	b=sut9HOu1lS1WTbLPTERGIalT9JcXoxiFUOeeYxzShz96N4KBUC8+JQ61t9Xi9Q3Y2KqiSr
	cbw5ZeW8H/ssbhwWyMpW7Q5dyidCLkUynQyIVIbdebsPqRin0eOc+b5fCeZqZ7Vl6OiPc6
	rL3iC3HH3GjnuABbITjIWKDlzxLJhAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328201;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4k3v/hppPEA47+xfULEu8Eh/9DLMT8TZ4EHpPCJ6vhA=;
	b=r+ZG5aSCoV4Y7kvmrYo2hF7cELD+a5TXWi4uJ958PilAOEI2tfwHXIL4rX9Boi8v6VF+JJ
	JxRGeJKuIZULXBMyRerSGhBWFgZ/aAlzHU0/GA0D8oqMj3/H0LiVtHzM/RSVa84zuAySKl
	x6FEQSte8vtuxRJ8DjKjeZefZX1zu9Y=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=2pBI0ooE;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 091D0434B2;
	Thu,  3 Dec 2026 20:03:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345991F000CE;
	Thu,  3 Dec 2026 20:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796328199;
	bh=4k3v/hppPEA47+xfULEu8Eh/9DLMT8TZ4EHpPCJ6vhA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=2pBI0ooE5ka9rhZ33IT75zPdkGVB8yzWCjizG7nXTE/rKDq1bLyagbO8G0WJXM4Gd
	 lsikfnqP7EDkKta2L+I4t3Un0rLjfTANN+wmB2Z+x6aHDfQ+wajZO5JZQ18Glp19Z5
	 i80kFrXV1CtDztS5GDLh76R0QInGK+GgD85K9l3A=
Date: Thu, 3 Dec 2026 12:03:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: hughd@google.com, david@kernel.org, baolin.wang@linux.alibaba.com,
 hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com,
 baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-Id: <20261203120318.93fa59f7c29f7a030338df8f@linux-foundation.org>
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-HE-Meta: U2FsdGVkX1/R0lYCTyMn+1zDn/FoO6bB6ZHblTmxxqMkQOoikZvttENhBXMq01we8eRgSEsGAiFuALyD01UdjH5ci6jRmhBrJZhl4wolGmTHb0k+GH4K0iLhaVhVy0xtnI1VPU5UP4vZ3sbk6ijMRX9iQupw5l9N5SFgHXyBlja5f722cjwJXE3/YCHaBaF7POJ7sryR9VIjvmaSjXmSQVknDknjGtsB8P9V4ucXTjVbrqksg1Y50kVtCu74s+ZdKDh5jFmipz0LNCMU6Rjzt/icTTUzkX52cS6jwaxFPHr3B5tdcm5A1bLlWmKdr5qS9+QjfncO1dNpat+btcnXCxuWDUzaeJwNZJBXIHy7Am1+hb55p09L9ntHD+qwzMT8s7iivB4Yvu329OA3zGDU+YS3k/guEoo231rqOqDiiFIYkUGXSjwMcNLIH5d7ogOsK5+5H4nizT87Iy9Q7eii5t+D5FOk6dPY+PsVEtLe7u2h6RFQYs/oQdpbV0Shr1L8wlHPSSnGGzfKXZuSkIVa91Ixf1wQLY17viU2cdKrF78s++P/Pxdrgg6+mzNSduNKgJBJO5ymqYxqcEGsufmpSnrfVd3UA/bvVWV7PWBrvfC8RGGHFGXXenHH+g7wCCT3nKBUE4qMSwwU4LTgH9IWW6k+1J0qU6nWgm2whM4+0djDfmTcn3jE7MoMs3oy/b++TU3mgZMcDx6yfqRJMP96RI13xeYAmTRhEnJOgn0hWals+cGepWAe4xXuGLCziN9f63MEcjtlITrpZataCZsp5htF6QDigxKWVwHGC4irhXCsWKW6IvuBdU2GHnlYNa8U5qEDgjrsTPjRXQMRJEhmSmfdP0zeeRpfrL9/JMCnOteX+vosBUB9e73+o7WEfhpthQHfW035T6WVevaT94nyPSVl6u1Uf8lfF8+fWUPe3KYLiw3bywItJLgOkvPxSxSOuT0DwKi99Uv+fMW8G4o
 x/3k0FFW
 9a98lv+aiXaMtT6MaoKY4fzu5jHf5fF1eWvsRrPOi5ruw0PSbooeikX5zamGQ4n8icnxXNO99fV55fhMQJSHX6u6XMCAFVtdDk4a+DHV3tpyQaLZHqMdk/UYoTLv15Z3Og45w++aN4o+6jacVDDNo+tzTC3mrwFBX6VBepcq+hIDWjlNGTuVxf8Re5zCk3zfRNNLWWp69E2DQJ9YX8TKS8Rni6+MrQVHrYeUSK9bDJrhRFzFBlMkpqSYReLIAD4ZZzU6tTcwPUQXm+i6FlUrqbjmt8TieCz9lURffiHvMN0C9jJ22pLT7aOsX3ZdJ9jhsWqdRyWIve59aIo/9iVkwVGdmuWFQ4QIcgryV+7TB1Qqj8Xyi5rAe0d3ULx3pCB9orH8dV+QiDUA5puyCtqq1MTDKhknH6PK2iJhHTD25JfFLhMnmcWH4UMDxyA==
X-Rspamd-Server: rspam05
X-Stat-Signature: 9t5msdneffsp5wi55jygw8dngyg6ae7j
X-Rspam-User:
X-Rspamd-Queue-Id: 3B1A51A001F
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag-Orig: 1796328200-772335
X-HE-Tag: 1796328203-465397
X-HE-Meta: U2FsdGVkX1+4OZpkww8eEBCVsnDDIYRDPGMr0eo3w44GeAkaRzs1Y6S1TNGMvzBuJtE68/HAlOgOJrj4TKyn7eJqmA2d2ApHBL01zH9QeuGAYX7tdNlzncUKm/TCcUw53eJhZbA8qK3XNENSI0vBZwBIpDVEXn+b4JKESDEAIHguGCSa2+YihWPDoaHPjRJNXgR08EmQReLgDf7zEY+DT9Fql2zGfu48BW1+a1zjgGPrZTymV1ritF3AxNdDW+1GHMpstPa+vRf26Vt8gTCtACIBVxB2dazXfAivwbZuFGxOqTpcHbyFQ+fMUeVUsdYp+4MzumwXR/qtGHbZtKISAKYKQAyITHFI9F+fVvFdmFQ1xtyrHEZIn2a1qrpBBPl90rwUnIWcdgCx9hmyk1VxADAxFc553yB6jHUiGi+BDZzgaoBd5fc6MGpm+bk+oYr8YsKLbD6NPPeu8NLgVTdH0j1D8Axd927BAFsUq7wPJ5ySG9lzEBjVhnjTniLuDq6Gl8Sde2wLJ4PZsvcLxgrOfwHtWVtnE6XtLarJy32pbOCxdDEuQFbBScuXlzQJAViwdG9BHjBzGggsK7OgKwqcmF00KRPGatrug5HPd6M5hYtL8QbB8lkuJaLL8ahYL7+hz9TscW0VIM6tncXI38hD+TPc+XHtbKIVeRruqk/VG4RtvrZyfA7N4vhltIwwXrVBCXbjGBEkBgyi6OI0H56nP6SL+QMJhZNPjp78hagjRGFo+L5icSVDsyUrF7ECZx57ScyiYkOB3CGS6eFtNe4rlsR8d39sLkG9Zhig0XY0bVDK/lQCXrgV0AVlyGFD/7RV8DqDSD555Eqcgb65RTXQAQ7ezDecxVlJ/vB9Y3AjMBCSgm0kg5t68VYmmSN0w1tpyS8F83c8uLmXjCGVREo8wKy4maM8oOlfIWvRj5N5h4EK/wTDGuWAjf1xRA44hEUeR/HOEhgb7xcnegizAgA
 xhTH+jVl
 ZKfvM3HuqyKxeeJCTg1TlZ5HxVE1/F8dlPP7meyCICnnCzRWauHX5+/acZlHmdqueY+FcQ7l0KrSOOq6ZBPLmIwlrFis/UHhHCSEBOlZy0Suq6/CfUQpKyzh10OZDqIYOiuy89lhxWYKA+T9to5O+7hc+ybzHb5iXGmcSOqP4CKDMBNLDkRbNlKs5CMIk69AH0N7ZsyjXG2T985QO7FKazvQf5KKd/N8pwzs4se9eebN+P8BQ/bhbPImsDE4Mh9d83DeFirMdCdLn31vRoDz7quBISRbigu6kXyLsxNIQPi7KJSGoLEuXs5L13A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 10:02:53 -0800 Usama Arif <usama.arif@linux.dev> wrote:

> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap")

That's in mm-unstable.

> made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
> 
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
> 
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.
> 
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pages
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
> this change and none after. The memcg grew 24 MiB less and the faults took
> 12% less time.
> 
> ...
>
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>  	/* Look it up and read it in.. */
>  	folio = swap_cache_get_folio(swap);
>  	if (!folio) {
> -		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
> -			/* Direct swapin skipping swap cache & readahead */
> +		if (swap_entry_synchronous(si, swap)) {
> +			/* Skip readahead: synchronous device or zswap */
>  			folio = shmem_swap_alloc_folio(inode, vmf, index,
>  						       swap, order, gfp);
>  		} else {

So I'll add this as a squashable fix against Alexandre's "mm: bypass
swap readahead for zswap" if that's OK.


