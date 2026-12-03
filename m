Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89F86606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTA1mgWM
Received: by kanga.kvack.org (Postfix)
	id CE14D6B05B8; Thu,  3 Dec 2026 12:15:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB9B86B05BA; Thu,  3 Dec 2026 12:15:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF4FD6B05BD; Thu,  3 Dec 2026 12:15:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A36C06B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:15:30 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3362A1607BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:30 +0000 (UTC)
X-FDA: 85503323220.05.B936F1F
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4A1C3140014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:28 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oTA1mgWM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ryncsn@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318128;
	b=49kFYk66j+uiURIBoB6h8WY60NoA9zgcgvlL1sWCt7LvjMl4jbqYSolfZY+voPpY3R+Vx1
	u93Evas8Jtkh4UPRcA+uHVTpismcYG7nCByhz4nArqdYcIAHwXIb7vE1QBrAg0HiHWroTB
	GYuK5pZHZleShG3AQvMCxluoe1R6FCY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YCG5AQ8Q/tat/81YSzQlFG3GH3ia5w50MF+7Gub9C44=;
	b=0XgXCE8otkwl1og6lQATP47ura8Xc6uZVO7y18jOrjF4uY6X6FcKSmuz8zZz+8rmAZBAKB
	HJ+lW6rqop27Rseo0vNoLnu5u3Rx2g80wuUwArqdPbqd6iDuteOBS0tMIicjdp4D4uBwUU
	tzhV0F7BWUZC90O+4OY90aHutxfxBf0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oTA1mgWM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ryncsn@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so25116537eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 09:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318127; x=1796922927; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCG5AQ8Q/tat/81YSzQlFG3GH3ia5w50MF+7Gub9C44=;
        b=oTA1mgWMdj+W60oW52wqbxt1Iz9qBKElTyY6i5qllj4LLViteRGUCY0mioxafSQ0Vu
         sjmYukwnWNYkpBe5S41wFphwjWPHL4njgXFBdSLcMwbJIJ0HB6ylTvShcuPbPjUxQ6Zb
         Nd8OTzVZxNSXm0Y+j8HP7v09OuBEOhMtibvspH68wbh+WM2XWRMXpj2Bh2AkfbwDVo6H
         jzoyvIUbiCc2BtRqO5kZvuLOcS56CxnghIS05FGqAoEGzFJnMPJUUBVtoNEXJVEsbFxY
         P2KsH5m/rJIVbGBXeygblwtM90hMOxJG0XmiyCbmNuZ0hvvPf6amBb4aUNIY40+5MI5J
         bb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318127; x=1796922927;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCG5AQ8Q/tat/81YSzQlFG3GH3ia5w50MF+7Gub9C44=;
        b=WwWxQ48rP5B9rgclsNyFsh6yM/3To7bO/Q+uYHiBOts5hgWXtkcNDi3dciCBhjSuMq
         GMxala/O9RGnHsRy4TYY4YH44CrKEuYR+05EDmUFqpgj9AlpQ3VnDvfKyXgwEmIoE4Ij
         lJ/u6z8ITua1xaJy7XDrM/1AWXVB2YPieS42mx2ZCobBOfZkLrb/1bao1amZmYYD83qf
         3EUHeR5JPpEETScf1DcVpqaeESzsHTCAAII9iUF8ePkN+9DzaZNzkSLKA0kGhhHZwUxK
         Kdu+4ILqxuWl3xC60lpyYLrXj8Xua/A+3YEmaI08ZqUMBLaYDzjG1M3jpp6w6VKBUwll
         h5vA==
X-Forwarded-Encrypted: i=1; AL+hErGDRLBCKE01kZlsFHhrjez6qpPbIloDvqOvJeAqj0RyRc0TEiXb2qND9evMBmpaS2rEoQa5QKwigQ==@kvack.org
X-Gm-Message-State: APuU4Z/+0XoLSz9IPGcQuaSLCdlBSJ8eOz6hb/H+5OKZQ6FYJeVpDuiZ
	LG10eH4tRsLorBpp+hww+Zdqj34wb4QQ4AooLMGdSfUKWiQ1xwVhJD1M
X-Gm-Gg: AZFdTZdgHHJVqMl/W1jlOwJNiyoNYpPwA8bT6Lvaj1HVrTSquQapQc1bQeNCVThaJ55
	ezuIF8QANXNp3GGnP7Q+k9nc7m5/UH1CGFKl4QHQAH+N0duo9ZwS41Dv1fP0uIDpAkdLNbVS/tR
	bSl1yhsecNHorIV5DVjwEDjOvRNFd/aOTTrGc7BUjMpbw6A1Ry2s6G7Vwm0DXJO69qmoVWvy1fP
	N0sR0xn9Up/aCjtZm+8XENGoFxloDEjJRLQ0PhMDIAX6unXS/T1M0YrUyW4dvOlUXQXE+BhXgI4
	0/fXYJJDL/6yUmuSsASWWOhO8Ce1+pILtm1JuDb6rVEf07tVs3PTJ2i5V3rIyPjO/IX6uPMUwh7
	FXeSOHOz0jiJ4hY+B7vUE/rQxBNE3rwliIPY2kThdm2r/7F6BY8KpIuPq+xMAwcBVgVbQOgUXrq
	0XYJZTuOZx76S5LLa9B4y5FBBPgcTTI19FS7kFJe/3HLQ+od/szHpn8MDzbeO7eldsnofCaUbhR
	vLtff4pkGXum8fRYH73/byG4JcmHpblczY/Ov28pUgKJj2/wA2nH8l65qhhKtpPyfk6e1hwHp0M
	clcTdRxyHSgIg0Vgdsw20kARkDXSi2gPCrInDP3YdOdsfolg0lmeWmq2rFIP9/dwEMpsQQ==
X-Received: by 2002:a05:7300:fb97:b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3856ff5db0bmr59803792eec.25.1796318126750;
        Thu, 03 Dec 2026 09:15:26 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm118373373eec.20.2026.12.03.09.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:15:26 -0800 (PST)
Date: Fri, 4 Dec 2026 01:15:20 +0800
From: Kairui Song <ryncsn@gmail.com>
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, 
	nphamcs@gmail.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, albinwyang@tencent.com
Subject: Re: [PATCH] mm/swap: skip devices without SWP_PAGE_DISCARD in
 swap_sync_discard()
Message-ID: <axGdI7_BgsQhC54b@KASONG-MC4>
References: <20261128134810.3203203-1-albin_yang@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128134810.3203203-1-albin_yang@163.com>
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 4A1C3140014
X-Stat-Signature: i4fzzqnrz1kriiqhyyiunjzentwu51sn
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796318128-790486
X-HE-Meta: U2FsdGVkX197FMWc45CpfvsLY+u8PvKf+iXnX7j6O4tSVZVTiVC4z0QGjr+7PnfSWxk3fGPp0ySctC7MlgERDMj6hhLjGdF5Ut4Nl+U/BA88BpiHC4bTlYTT1HeCr0GqolkwtgvWmCpTB8VsKSn+IoDmLM4r9+nD+A0q7h384QK3NlmLoTwk1xt7U+1wn/pQrM3hoBkK2oc64o3k3H7OT6/UmxcqP12bprQdtUBzXnDBEaYE/Btmv3tbNYFRXdE3fgEy8CuASb4B1oBi1qIt34+IJjyrljLFBVVJLgyC4xi8QrvqpMDN8MdexGNhwMhM2o6bSnqKfT/K7DfnXVDTmUTtUQXhz2mgcVux0Yz5QScw5UXRQoVgXnoBhRAGDV5QfONgDKM6R26FDSvoy1gbuVX0lw/5g3AnI2EXZ3WzM5B1zuT6s0f5cawvYy+WMbOLIk6PW4ImBkHugkROgVQtoOK8uHeOeMav+Z5918YfFElzHuXBGOlpDSyuESB9jbSiyioHVIWeaO+iP/F0YSlkrAKcyOi7bfZoiaRVbrkkVBmuFgcCgVVyeVt4VtdwrKaEYWPfcTij9R73X2JVDtl7T7Hw+aVOpC485BtGTxX8MZTUeWWXih+IEC6HLHfiC5MSAObAb2KIg1tdLblyfMzrK8PjVG6WDQuPHZFrSbBbZn3E8+pH9ou0CRu0lCmRhjCGdE/N2Mniy+KaMljiaigBoINs9u7xbFXKdykIMiCNI7dPxDusCSZw47jd5m0ODxX/gJe2DrZXqFywVAwldOLuYxQyBMhjuZ0m4+YddPuIJqXdB4zfboeT66Bn0VHpj892aHsMIcL0hKZEcNewfn+Y73cS7pJ1vcd2Sbajz9xwyCwN/GvTmxHUxGF/f2fjQGMK/WX4v0uz0OnHLOtwHfrlyfdOVao5tNTwxxl6tOtGE7EsU1PMDprPmTe6ICvVKvWhmUCgnQBNdAvB1QW3AWm
 ELXuNeWf
 WY2ErJCJkj/QxNPQhNUoz0F9ayZdnaiRIZA20HiwiylBZuyp81YmYMbpyzVk5IOgpi7pxlPmNrdgJXo0Pp2Yg1Rucl4oYgni97XffT1e0g8opLM5ThHOThKgP5iYuymFvvx2pTnv5QrvWh+jIUX6Egy7HMFEAcx+Pyn89OUiaaK7bsdB0KojidHgrij7k/4Nkzu9eVFvio3OdAG0BoeTLoK3okvAfe8bhgnNSwTVmcGHZRdrL6hY2pSRnZdVf24JTJgu9v4yA92vyNIXU4sqvfIhAFIzAyvXoJiLJMqhn0F17qA/fDuuIhJU65shStilok+xR7C4Wq2VDzvxEVR55atuWK2N0GSs65hqJcINhcF0JdQ0VH76PGMl7OoRQH2eqmHMnVxwOjCyrXLrkcvHOqq5PY5ZFcqIYFibbUNLRwJaggntWBPOeks2xg4hYnNK9/Z6Zm5ITVBe9FwN6uvfnrEIj56cVpn13ub42SpXKqb1jsAyg28HGkbRKVOqsBNBRBOMdYyD5z5rmJ8OQ5i1axQnL2EN0R5I7ptSyINf2fx+8DBfZuXtb+4K/3N8IOJv+2jsKts9hsqLKRcqXXUFx59QhSOWv4/HKfiWKknWHwLa9j6Xf1a8hoVQsRRvlMjhGqQUOgyulzr63Cj0lDG565Aacuvmys0F0EcqGmPYpixCvrCnoqyK3W8MFYjma09LFVYsLCTFeLDhEGKR+HVgg3JGirnI9SJOcgElckh48sPfyrBU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 09:48:10PM +0800, albin_yang@163.com wrote:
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
> SWP_PAGE_DISCARD is only set or cleared at swapon/swapoff time.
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
> Fixes: 9fb749cd1507 ("mm, swap: do not perform synchronous discard during allocation")

Hi, Thanks for the report and fix!

Maybe should be f9e82f99b377?  The per-device lock churn came from 9fb749cd1507, but
that version walked swap_avail_head, and full devices are removed from it, so with
swap 100% full it iterated zero times. The reported hang needs the
start_over/plist_node_empty() restart that f9e82f99b377 added IIUC.

And maybe need Cc stable?

