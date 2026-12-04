Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F253F606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:52:15 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 27DFC6B05C0; Thu,  3 Dec 2026 23:52:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 255D16B05C3; Thu,  3 Dec 2026 23:52:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1933C6B05C4; Thu,  3 Dec 2026 23:52:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EA59A6B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:52:14 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 73C7AC0246
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:52:14 +0000 (UTC)
X-FDA: 85505078988.27.C8FBBAD
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	by imf13.hostedemail.com (Postfix) with ESMTP id 897E820004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:52:11 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.51 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796359932;
	b=eVO/0nfIgpiXDZ2V0xXz5fqU/945qQIgz6dW4EsFCDPO82k1Qtjsp9i/X6bA0drgqQSUkd
	Dg6Mp7Ra3WCm43bX3kxlHRXP45APrR5xU0A4hYsGhckIEEBTSfpAHMKNkVCFc/LOIV8L8D
	r9B207ga7iZtucPolKKesXHxtj4Bzyo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796359932;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6UrzbndPOXNwFLlOaxVVsxhQPQF+PRGfe1v5pVGpqhE=;
	b=PWe7lbmXVy88sBhpoPWSnODezYBWAOi2QkPQ64ZA0hz1pKwSSjY3inI5VT5vNRG7jOghIU
	2lWLdgi5J8vJONqkN9PhW2VJaZrGOl4QCllhQUNRhhKjXYb62Gfj6TOxLe8c6EP+WC6L64
	L14f96rhY5pDwGN1YqkCRuxLq9Dpo94=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.51 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO lgeamrelo01.lge.com) (156.147.1.125)
	by 156.147.23.51 with ESMTP; 4 Dec 2026 13:52:06 +0900
X-Original-SENDERIP: 156.147.1.125
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.125 with ESMTP; 4 Dec 2026 13:52:06 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Fri, 4 Dec 2026 13:52:06 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
	nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	albinwyang@tencent.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/swap: skip devices without SWP_PAGE_DISCARD in
 swap_sync_discard()
Message-ID: <axJG9m93sTXfrYmU@yjaykim-PowerEdge-T330>
References: <20261204024446.3612318-1-albin_yang@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204024446.3612318-1-albin_yang@163.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 897E820004
X-Stat-Signature: c7aac5j147ssc8u5c95nqt9raa831nr7
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796359931-492742
X-HE-Meta: U2FsdGVkX1/y+rGrJCDGF9fp0UlLBBnePaTKf0SDitYTI7nXvyeXYFDLvFIeEDuqkJtJXIp3pe3/nDerKNEx0dN0WVKqDhfCQ7ihe7wOpkBi3rPPuelliE6WZGRsNsQnJSxXbMPdzZJ8E756FouJaBNIzWKJm62eu3XKJD6mS0ZTN7PdR5fK+/jija2BeEkTsr3TFKrTxmSunpZRzPpfyLGDOHui5MeDGabSWqsENc+cqk4b5a/jmrCdIKhYi8WOveUwZFoMLNeVO4/ZQyhy+9BXV8peX3VZ0S/5ybHWG+8W/ldGxWxj914hYh/7uC6rtdOntzvNfXbvC4RAzRIf5vlCycgnaHzMxT0lPq+tbD4Abh7gY6tzDcghemYaiwi01MadNUfpjaTxIxJPVTQCGsjvrz8FxeSqOy1FKi0WKA1j8Zw4LQYW3+ZWKWsicR2vFZXFBQhYDSLeL+qpu/ZGx7yjZ6wANGkXsFAK4Ze/uNYHuhgf4lAs0Lz+0/6rjVx7uKjx4VOIN8z5fkH9E3yC0VWAKyStn6lYkstZ2QGai8rrJ3bJWhI/tGHhdh9xMTgVmGHQJW6EkG0InijcdUlXJmYndw95hADvzOmBA7x7sk0eTbcScsVHcvDBuUjCEVe86dV5UCCVHCKNMRAJO0s/na7q9HMAa1f67O5Ls8wXiC4ZZka2OUUpQzEZmLdv39y7wXnayzCB2xPVlPnpb+gFMT2jyzCFxhaqWPyQC9bzx/BOIfoIz1X/kwYyU0kmawi6eajIklfM+FqdQa5oQSD6Nf6qD3ObvqIbt1gOHGGapPmrBD4L+zSZb6KxZYlvDdsbmsVALNGYnVcRjK9UCntEqxKGrc+Q/2SKYkt+SbniVPFnG0mP8nh50LtevamRksKTNxuLVgNJLmhd21on/LPitURi9BU8JCF5vpqV9oFJI1KPYgOdv9Lv53+Z01M3zchEJG3wDcVwlc0SpeUdVhx
 vsxuhePn
 lBY8bbZOYAtjqqNFHfBE725M0YISEVkrspatPbz8m7VPybcxu60DGJy/22UvC6Sx4tDSNbqnBSd0St4xck0RFTkT/tgL9LZkZdP/b2Q234ii4OOrfg3Zf8e0RjCqUgVbrJKc7t7E63wbL8HR8QTu90lmyNuED88rhdpPO+Orxikd5vp49zT9NYQqwNJh3RZa31vXmDaJva7IKp4uAIR5uJXNkVCI4M7cs7ZCy1V8zzliA7OG+tpDUJl6p6QIxYP/4Q7c9PxTrmNa0YjmrI4beLzYEgGaR9yqFdq+H7iRWYvVMFsUzchp6ngQb6x0JycvfwePKIoIOAPKGRrFvDJb38aD6tCo4w7Aiv4ut8DFBUxv/ShEPuEuJPJZqK93uM3JXL/lP2NeMlWFA3OfVXl0s4lXO2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:44:46AM +0800, albin_yang@163.com wrote:
> From: Wei Yang <albinwyang@tencent.com>

Hi Wei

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

Looking at your use case, there seems to be no discard device at all.

What about counting SWP_PAGE_DISCARD devices like nr_rotate_swap, so we
can skip the walk (and swap_lock) entirely when it's zero? Might be a
bit local, but swap on discard devices isn't that common.
It is just opinion for curios about your thought. no serious consideration plz :)

> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Yang <albinwyang@tencent.com>
> ---
> Changes in v2:
>   - Point Fixes at f9e82f99b377 (Kairui Song)
>   - Add Cc: stable (Kairui Song)
> 
> v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com
> 
>  mm/swapfile.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..e553bd2c20a7 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,6 +1509,8 @@ static bool swap_sync_discard(void)
>  	spin_lock(&swap_lock);
>  start_over:
>  	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +		if (!(si->flags & SWP_PAGE_DISCARD))
> +			continue;
>  		spin_unlock(&swap_lock);
>  		if (get_swap_device_info(si)) {
>  			if (si->flags & SWP_PAGE_DISCARD)

This inner check should be redundant now, right? Can we drop it?

Thanks,
Youngjun

