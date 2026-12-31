Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C13A606A685
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 05:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Vu6FNB5m
Received: by kanga.kvack.org (Postfix)
	id 7F7B86B05B1; Thu, 31 Dec 2026 00:46:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A9976B05B2; Thu, 31 Dec 2026 00:46:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 697776B05B3; Thu, 31 Dec 2026 00:46:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3CCEC6B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 00:46:46 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5A703120A32
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:46:45 +0000 (UTC)
X-FDA: 85603193970.07.003C071
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf21.hostedemail.com (Postfix) with ESMTP id 324DB1C000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:46:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Vu6FNB5m;
	spf=pass (imf21.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798696003;
	b=KUde7nCHASE5OHiofcqrbNQ9Z63Ie2kLiPw7bCzyJe1iSjSXUVvRgitiphMOzSXyjP5bvF
	KjP83WPlpS4M0CkxpT+MUvcJDOJljNVDIt1B3yXhiziBrz0SREY38bIyFEJ4BlNo6DZyjW
	2IQrqNw+ZBfLfqbLYsaLAMlyWEj+uwU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798696003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o1CyFaN1bpZ5UcF/8iyiUUP4mmh/eluzFyJlFsDEnz4=;
	b=kTyxQtGdhUkht7pFWNwX7x8bQqJvtGbi7pGQcC6iUYjpRdzB4eEG+onIgdvGYzraubCmog
	sthEyN58cjJsYEODBCHNfUya2GRYmCta3NPbQ890rEhj/Yn4uzcG2ROiEQRqUwkQHuT3CL
	yK09UCh9Fw06klon+zTtCy9RTW4viG8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Vu6FNB5m;
	spf=pass (imf21.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 54816497;
	Wed, 30 Dec 2026 21:46:39 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BE2213F85F;
	Wed, 30 Dec 2026 21:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798696001; bh=p7BXpDbrvUN9ZijsMYQCTBI9wQXIFlo0RvA8QSpnmrA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Vu6FNB5m97H4Zb1IKgo0JGCW2mBaC8gEzmenUh1A9gbhE3NK/551/PquESTn37wAc
	 GQeAIbaR7N055/hYQnOfXfExaw7xi2LeGnD1Ch9Fw9XJsvnbLXlQdjGwfL3MyVUoU0
	 ODnGU/XPdGnZXe8+mCnb8kz8ujjPljEW+nneFkwI=
Message-ID: <bfc75517-96a8-40ba-8e92-43086d9a6fde@arm.com>
Date: Thu, 31 Dec 2026 11:16:36 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/compaction: skip no-op move_freelist_head() in
 fast_isolate_freepages()
To: Cao Kai <ck@hitmux.com>, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hui Zhu <zhuhui@kylinos.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261230123826.288731-1-ck@hitmux.com>
 <20261230123826.288731-2-ck@hitmux.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261230123826.288731-2-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 324DB1C000A
X-Rspamd-Server: rspam03
X-Stat-Signature: g59ym5z8ta976duud9fujz31jfa7dc3k
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798696003-17527
X-HE-Meta: U2FsdGVkX18jTuI2GuhuKuCrg6rZhkL3dbpYrFO2/OSJeXvCvlwhMcH+eNReadgwv3k2uIZxl7L7MbYlnPrzdKBCVreA1ld/xiinhgPGlGlA//G8x1VqfGyYyBKqzOekl5x4xPuJtuRHMbdEoZwaNQi9tZlQqC/CyBp3fYsvOuaXlPtVzt5eqql9lJSm/nc8U+83aHFpS0s56Dnc9cdihZzw7jc8bOZbeOuwuDOQ6CEYQyDoYPDmJ+2JleZH7IP9kLJs1kINnZF+8nKQxCVYPYAyeAF2FoOdLchEZ9o0MnCwSH5UxWKm7tJNtM2xBosS7IXXGtbHasOXhMjU3yKmdQJFqTwzbI2tZ3NEVrvYWvz9NSpCA+OOK3JAypDwrBbBDlrlFaS6Y9TyYjjsS43s51NMR4QuI0TTxZXKOBGZIf7WwtAWg5YPchpXrDy+e/x9BlhWupAgAOHSRmCRNfmHjY66h9iU6CmC+OgG41nMoOcgqXrOYEYLLhqdEI4Zg8T7/VJKFFaryotAteAmHDfN8r9lYaeGCg0c5lB7aiX05exUIRtfNH22YaYTDLZQe7Xu12hLhP1cXKeaYTCY75bibr51R2d7Ruc4GS7GZj5dQ7wtFxfy76Irx77HL94iKraJfOtEzf00/hDzVolFpzyqCD6iyl8l+CPxn1UlsOVKeCQGWkFNP7w24tHVCXUXRqFn3m9NAX9bLbQ08CmKF/nN6pEtqrlpl5/F1KF32y20taNKVPgb6nk3lev3ykCctHB4myAm3ZQP0I1nbKV44DF405xRKjx98p6BGIUIUpxDPGN6esm/s2Zkpeh594NU7DgLUwIB5VkQgCQLTItRdT3WbMJGUWl0sBEuFI7esFxzA3OjrzB89pbVRH3XXPogp8DTG7Q7EASqv83tkMDLWYSZOR90Vf4UZEs4PD/5ILw3NdVY3a9GMvQWzyAS3guomIMsvAi7UzSl01S0Xjq0zYX
 /LrPn2c/
 AERyLgq11elryh95oFaFEt9/4c/IS/z1ux73wDVSLJSVe2b9amZykH1F/SxqJy8Yl1CASDtaOkNhLq7Wq1lVczR565LO5mlN7b2qww8cmt30GTjnL8cgEcHLIHGGFoHeDfh2MPEec5MAECZ+j9M2pnogLzL7E6ataF/MAo9ZRygOVVuELpE3GY3R1SGoeeUe6rzlOCKhNBE2b4mJZXYQ9M7Wg1VvJVJVpgKQCF3qspCqg8gzjhF5Zt9SVET/+PgiJ+ixk+vPIpXT7aiAv4skFXek+43x0f2uk8pVd1wFw0W+lw+GbVGggi8D32/cbtKdvzqIuFFVeNAMEIoBTOqbFmYmLurzYP4vcmiNf8Jy9GTvn610v3Vl6EL+MJzsZMtQNtqPwdn3+GxBXCWppZ6Y1m+aS94i8fvSo9Rtdr2SXlasrigelIRcYfMXlIHve7MqRitaG/YADmdMI7QJgTnJBKjG14gC6r7LeQDUcFOpOpYVxzv8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/12/26 6:08 pm, Cao Kai wrote:
> In fast_isolate_freepages(), when the reverse scan over the
> MIGRATE_MOVABLE freelist exhausts the list without breaking and no
> fallback high_pfn candidate was found, freepage points to the list head
> sentinel. Passing that sentinel to move_freelist_head() on a non-empty
> freelist fails the list_is_first() check, so list_cut_before() cuts the
> entire freelist into a local sublist (transiently leaving
> freelist->next == freelist) and list_splice_tail() immediately restores
> the exact same order.
> 
> Guard move_freelist_head() with !list_entry_is_head(freepage, freelist,
> buddy_list) to avoid these redundant pointer writes under zone->lock
> and to prevent the transient false-empty window on the freelist head
> visible to lockless free_area_empty() readers such as
> __compact_finished() and __zone_watermark_ok_mt().
> 
> Under fragmented order-9 THP direct compaction in a 1 GB 4-vCPU KVM VM
> on linux-next (next-20261221), instrumentation confirmed this non-empty
> head-sentinel path triggers across all tested workloads (hits / locked
> order scans, with total fast_isolate_freepages() calls):
> 
>   Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
>     176 /  9,993 locked scans (1.8%, across  9,778 calls)
>   Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
>     1,883 / 45,347 locked scans (4.2%, across 43,199 calls)
>   Concurrent THP + slab churn (5 runs):
>     614 /  8,084 locked scans (7.6%, across  7,408 calls)
> 
> Signed-off-by: Cao Kai <ck@hitmux.com>
> ---

Makes sense to me. I think we should move the !list_entry_is_head()
check into move_freelist_head() itself.


>  mm/compaction.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/compaction.c b/mm/compaction.c
> index b4031348a..42e490d36 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -1651,7 +1651,8 @@ static void fast_isolate_freepages(struct compact_control *cc)
>  		}
>  
>  		/* Reorder to so a future search skips recent pages */
> -		move_freelist_head(freelist, freepage);
> +		if (!list_entry_is_head(freepage, freelist, buddy_list))
> +			move_freelist_head(freelist, freepage);
>  
>  		/* Isolate the page if available */
>  		if (page) {


