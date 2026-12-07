Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DECC5606A680
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=quZfMIcv
Received: by kanga.kvack.org (Postfix)
	id 1930C6B05B2; Mon,  7 Dec 2026 04:49:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16A8A6B05B9; Mon,  7 Dec 2026 04:49:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A6FC6B05BA; Mon,  7 Dec 2026 04:49:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9ABEB6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:49:12 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E29DB8093B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:49:11 +0000 (UTC)
X-FDA: 85516713702.09.DF68474
Received: from mta1.migadu.com (out-8.mta1.migadu.com [95.215.58.8])
	by imf08.hostedemail.com (Postfix) with ESMTP id B00B0160006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:49:09 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=quZfMIcv;
	spf=pass (imf08.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.8 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796636950;
	b=7gYJJEHmQgz0ZSMbC4GojA1NoDIEKiVFJVK8rcw+kF//qyvYSmNZnw/lJtGG8Gz04Y52Eq
	I8XYaGzLWxSKr/IIZZdMPtArYVJCU3sFPldPqi6jM0DgVN0wydwaDnlXNXxKjt9LIhh1hp
	xcVPH1ApzrLN2ovjZoszBId6jD3Y5XU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rmZCzTudq+2BD2x4tiG/ZpLVpnP1Ao3wUf5D1EuFL6g=;
	b=1ts1QjbDHYJyyHmNgdnmEC2f7vm5hwTZDrn8rQZtu2k30Y+UCmpN4lPm4fAINWejjLnMnb
	P6UX3vptgpCSeAH4JQYkSMaa/wYZkepBlUlFqFosDY6VaXK5uFUlBgF65evXeV5q5BH71i
	IyvAiYncbiKn3gPyb51b5Cnfiuc4AlE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=quZfMIcv;
	spf=pass (imf08.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.8 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=o7AEi6Cd8WuCBJ3CiTDAA9RTbccXEv3RKnavDEprqig=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636948; v=1; x=1797241748;
 b=quZfMIcv3Hv9dW+AV6uoHWVRF/GDSMw7wI5drvTCMuemUsJd5JGnKquatvWe/M/UAQmJ59KC
 tgQT4uE/ytPMhQsyhA7IVJakH6go3WQMpATrg6QP+6hvNL4Z+2cmPrbZ8wJNtGBA8loXEzttXXz
 zyJYN6R+w31W46fsj7N499j4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id bad14448baef1107;
	Mon, 07 Dec 2026 09:49:08 +0000
X-Mizu-Trace-ID: bad14448baef1107
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:49:00 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
	nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	albinwyang@tencent.com, stable@vger.kernel.org
Subject: Re: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in
 swap_sync_discard()
Message-ID: <axaBDLDp1wgbaNW_@fedora>
References: <20261205031449.319131-1-albin_yang@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>
X-Stat-Signature: a9dmb8wqbyud5i8xtt55wsda7mggxj7c
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B00B0160006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796636949-315821
X-HE-Meta: U2FsdGVkX181L5GjpAzM1FWSnzCrM2ecTj2L+d8UIUoBAsHOvKWO0xw5huzlw4teuxQVIxlL4aMH1mA72CdOMLN095nuFVptv/zBpN1IZIhkjrBf/YjQZuySd1WeI84Pg9PLHAxOzy4wz5drSbDFm+YLCraFty+wDlu8T8uPFttFZX2VFjDYLfLIxRQURcXAmJ2EjqQjfqXZQ2mrQZFSfRDEp6uMhcj0625B4l0Wy5O0JUKf2WqE4f73k83LOr3j1rdXVNE1/X0QMPiQxv/TucR7Nq5lIpmPW9nTtyOVBQmRSlukTW7gXy+Z4AJKRV8/VLyg2OiSI7wKlqP/SjB/51/l+iZEjLUoAUIl/tmiZva9zswCdGYG2krg8ezXmsUGurIXBSfZwON/ShnQv48BMNIU/4fm/KYo1KMyiO+wrclDrS3flsu8NNfWiEifJhv+Yo6tlM+M2/yy+jue2h8HluC7HCFjnmpAd7CThrun3k9KURCFxdOIuyJGWZ4rSc5bb5PS04xUAfNwXMgK8d+9BnimwHCfJHAChCIT/htBfqV31VfLMYB7cRfH30SvbduxBja0xU+BhQwEeFqG1AoM51Ou5yskXemrOn8kEXPACkTHCBmswZZwoLsds94w2joMk11xGgJMo5yoH+5gdMJ5eCkIAL2Fus8b2Cr2ozM51C72FfJ98/IBX1Qyt5v+zZZx7WrSYmMM2qFeY9f6wgzMpgTVhlH0dzeHNjE6kSC3kFxihkXltAmI8Xh7n0igLoJcem5q4qgufjD6eMec06U85aZw0Z5Y3GHh6cMq/Iisn7XH5E8++4jbOyYcLy+aE0OGVk06CWWdVEMibzX1adu32BGlyyXHeGk2vQfdbpL297XeOKTUTcuk3tc9HOs9E64Hb8De6sSfCcgg9rpop4pwqqGI/4m9j52K6OvjDhCE+lZZdj36HkhjaC2B6qLBFaFXwCbeYuCizE7p04Ox2lU
 D+Q0hr1w
 bvWT6gBdhpLgaseU09ymqWvduzh7RsY1521TLIJ5c4bgP+Hcf1Amr0/slL5IwyXyfT+WbtgjXSQPHY1WLlJ3164wrNW3nM+sc9ggBomRipSo3A9+IpJw2rXoU8Fv2BZfDBG29TtzNiuzw2Kux2ECSzxh+hnEyQ9DqSoROBqwuysX+gd5npOb6c2c0wKNgSumZMHqsSzsGzx49fu1nijoPiKFAuGD+y4V087a6wxpnFnGz6KjHrAVZs4h2avzXzYzJDKu5L+serLQU5So2UjFftOH+aroiePeCaJak3x1+kxLpUvj36OnlapENHKJ7geJHJ6HP5nmA8JChxZHeUITSf6cHrbr3ZAJYFvrwCRvD8NEcxrM3CKTJc2JsIGNhWFwqJSjWg+lCx7Y57RUe5i6wRpLlYPT8Cue/qPd8FNiaLOao5sWCadbRMnmtasbkIVI1zgDGPYe3REup1xdNIP78QWSrCuS0vgMtn0dNr4cJcMfhg1t8hoxOh+ilYtjQAw3AbchW4ume4lRx5+UBYMPnw6If2k7o6EqVfQgS1bxDCne1nFyish9tLPwPaKNK7qBlE4URhjAFsXzAx1ROVPqMQ1dsUDcux5KQ8SSZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05/26 at 11:14am, albin_yang@163.com wrote:
> From: Wei Yang <albinwyang@tencent.com>
> 
> swap_sync_discard() walks swap_active_head and, for every device, drops
> and re-takes the global swap_lock and does a get/put_swap_device()
> round trip.  A device without SWP_PAGE_DISCARD can never make this
> function return true, because swap_do_scheduled_discard() is only
> reached under that flag.  For such devices all of that work is pure
> overhead.
> 
> Skip them without dropping swap_lock.  A skipped device cannot affect
> ret or any global state, so folio_alloc_swap() behaves identically.
> Holding the lock keeps 'next' on the list (plist_del() takes the same
> lock), so the plist_node_empty() re-check below is unnecessary here;
> visited devices still unlock/relock and re-validate as before.
> The inner check after spin_unlock() is redundant, so drop it as well.
> 
> We backported the upstream swap sync-discard changes into our 6.6-based
> kernel.  LTP/stress-ng swap stress testing then drove swap 100% full
> and triggered a hung_task panic: the vmcore showed 17 of 256 CPUs
> spinning on swap_lock here, with 25 active devices and none carrying
> SWP_PAGE_DISCARD, while the mmap_read_lock holder starved on block
> tags.
> 
> With swap full, each failed folio_alloc_swap() on an order-0,
> non-swapcache folio walks all N devices, costing 1+N+N+1 global
> swap_lock operations plus N get/put round trips.  The walk is over
> swap_active_head, so an empty avail list no longer lets it exit early.
> The same code is present in current mainline.
> 
> Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB
> swap devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap
> 100% full), unpatched vs patched:
> 
>   folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
>   allocations in 30s         916,734   ->  6,216,609  (6.8x)
>   per-page                   30.2 us   ->  4.0 us     (7.6x)
>   spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)
> 
> The per-allocation cost used to grow linearly with the device count
> and is now independent of it.
> 
> Semantics are unchanged: swap stayed 100% full in both runs, so
> allocation outcomes were identical, and swap_do_scheduled_discard()
> had 0 hits.  A separate test with 25 no-flag devices plus one enabled
> with --discard=pages confirmed that flag-bearing devices still take
> the original path: swap_do_scheduled_discard() was called once per
> folio_alloc_swap() call, with no hung tasks or regression.
> 
> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Yang <albinwyang@tencent.com>
> ---
> Changes in v3:
>   - Drop the now-redundant inner SWP_PAGE_DISCARD check (Youngjun Park)
> 
> v2: https://lore.kernel.org/r/20261204024446.3612318-1-albin_yang@163.com
> v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com
> 
>  mm/swapfile.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..89abc9e09b27 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
>  	spin_lock(&swap_lock);
>  start_over:
>  	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +		if (!(si->flags & SWP_PAGE_DISCARD))
> +			continue;
>  		spin_unlock(&swap_lock);
>  		if (get_swap_device_info(si)) {
> -			if (si->flags & SWP_PAGE_DISCARD)
> -				ret = swap_do_scheduled_discard(si);
> +			ret = swap_do_scheduled_discard(si);
>  			put_swap_device(si);
>  		}
>  		if (ret)
> -- 
> 2.43.7
> 

