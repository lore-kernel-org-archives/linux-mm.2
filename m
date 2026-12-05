Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F686606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nywWmkft
Received: by kanga.kvack.org (Postfix)
	id 6A02A6B00EF; Fri,  4 Dec 2026 23:39:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62B276B05B3; Fri,  4 Dec 2026 23:39:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CAF36B05B4; Fri,  4 Dec 2026 23:39:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0F40D6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:39:20 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 81F3C120116
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:39:19 +0000 (UTC)
X-FDA: 85508675238.30.D0CBC92
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 927E6180003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:39:17 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nywWmkft;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796445557;
	b=OEQJmaJfga/cFwYdS01vgb7lZrivcoe7flyAgxtZME1PNRROco7XbhJNz7K/rhhob2/3aX
	ANGNK1i/e7c4HsX0OMdlVCi5ZbsDwxRkXC/HdlR8/i4/uyLE9APbOSiZxwCun4xChtDVlC
	3WDRJ8WlkFb2k2CYzBJzltQk08Fkr10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796445557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UQJush2NVEgGqIB4IZiDnRLAR1v29kKG4h0Io3bwQM4=;
	b=KACo4ra+AkJC9EQH6yOTutKKg7gOWJjmcv3OMUUcD0xvzuE7DNSlmEUSmxN/jgMBOWfI7q
	Pt8ba2PfepclzFwytL9ixbF1kllxeDN4ymZi/flywJouQ8220udmlqL5t+XSbWGIN8isMo
	Xa45iR4UpDk+jqw4KGxkTbOrXabANec=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nywWmkft;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10B3E61B3B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:39:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2E61F00A14
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796445556;
	bh=UQJush2NVEgGqIB4IZiDnRLAR1v29kKG4h0Io3bwQM4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nywWmkft9BQGg7qwWu3MiFqtaeePflVPZvxRG04ZK5JmPZYaYhk5cKjcui2lncd8N
	 QMYnrYWRsXm2yp9h0ukJfNMEFV7e2RrbkT6nmdo7NXjsrtWt4SzfrC61aT0BQ2Pr+H
	 hi3A261ufQwnU6fmQh1BeEHxGCmY4a0h8C/9DFyV8a7kwsp+MzLRz1HrMqLk069dX3
	 DFOwktqRf6zsYpnIwLjo0b7ZY4oNFaS2iSWS2z6QomXNlTPSlZhyjrah6iv+CHVdD/
	 jru2HiLSuWraoBe+tmw7GVfiDo/3iJHOJq4wWYa7Lty4ir6j7nuLQFXT/T7pbFoqeR
	 +P5UxVgcMCMSQ==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94960131b30so146801485a.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 20:39:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFT79feov8Z/ojQEeliktQBB8BiuFJZcPN9Ym61gkVRH9UeipmhYW0jZWsrWP7LAlwoHP/fwPCn+Q==@kvack.org
X-Gm-Message-State: APuU4Z+Ee28HtWjIhtMiLl89ODEuz4nWN/ihIxdQJ84RDMZ/1ZGQ7rKj
	kNP74fMoBctvkG+k8RwaGsKLngZLxI0TrM8+Y8+5ZTMQgl8cSjM8QoRMF44mBoII9UO0zQqXUv0
	7wq2KORIzzCJzQHNfgn5I3y0+6C9p7jE=
X-Received: by 2002:a05:620a:880c:b0:947:1d0a:c8b2 with SMTP id
 af79cd13be357-94a82e01369mr653099185a.45.1796445556094; Fri, 04 Dec 2026
 20:39:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205031449.319131-1-albin_yang@163.com>
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>
From: Barry Song <baohua@kernel.org>
Date: Sat, 5 Dec 2026 12:39:05 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xTKF3v2d2Cq5EXOwtBBZHF1josShYa4OG93ZJRQwCKuQ@mail.gmail.com>
X-Gm-Features: Aa3M54qVvBOXdvKsoS_svFCpYTZixUQTN4zGqEfx45fRHeTSik5XpGV1LSfSzxc
Message-ID: <CAGsJ_4xTKF3v2d2Cq5EXOwtBBZHF1josShYa4OG93ZJRQwCKuQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, 
	nphamcs@gmail.com, baoquan.he@linux.dev, youngjun.park@lge.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, albinwyang@tencent.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 927E6180003
X-Stat-Signature: 73c7eegiuygn5g691n5mxijucrrtuwia
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796445557-875823
X-HE-Meta: U2FsdGVkX1+jqxdFxz9EZhrduBEk/poUyrMqA/apSFyJoNDdKHgavJLLBL46KE298Gt5e2VWX+GYBK2WMb3pUllUzBaJycY7HzcJgcMAardt29j6VU7iyJzrcB5q2jzG0Vp7g8yhJzUDf3gu+EI84hPKKeuREw5em42O5OYObFwObo7Q+zuVcZvzUaswfh8jufp3Bakqq//eVJDlIljlaC8Bg9qYQokA6Zf01t+Ar3b9TaUhqJaQObB1ZWR2CZ+FHcC0AgujgBY+UhOdHSAn3lYdGsvu76HNv3bgtBN0mrX5iOr52OBroGQbYHvIUvr9BfuPHbrRoFIZuuQSWQYlEI+PS8SZsSbzp8qniI9RzIABsdxHPQWqRjyERjeYcrcn9Ze9C3S0zBPTc8MSTx6W1XsCdTbo1IEoKg20AyDXbETlJCuahlFTXucPJNk1fefnxT64SFOwuZFY3OtOjwGkAwp/SdsfMk6oIVxTvyhGnHH4h19sb+NqcEq25rDaJHVuC0BerBSkmkutJFbBqt+tc+OinEtMjK00KLfWcUbV0kG9J4ljUh1bSpaMiRSngkprYL39NC4jRDYVEZDfPTJYM4nmrcBEKoqnDccwoFalRVGLZQKfFlsP9MlolgBjZysHWs+nmSTbUZjgzUQqlNPHAOtxICcS8vio98MiiCRwVlGWtCfs9pYRA1vjhw+8tUm0Va0vPp18vvvHZme7xnSvVJ0vIaEeMTqsLug4GSbKCl4Xo1B+PbrDyUsT0JY0g0jEwR0+PBXrqkxpA/f3AvIu4Dy+VDbH3f7TMJzb5PSHFhoJb2+udQBn0C7hUwX+B7yZkh288xYsUeikA9hi1Wyq7DkepGUYmbHbzrxL2MawA0AdLBgwqtjAtXn/v66xu1gHj3VHGVVNek3jVitQll8XFPJPe0OrUuO/LP8WxOhEhlQ7I2pNXveetXwlSNUd3ARQVehdulwFeiYtOH7PKsw
 465lTJrE
 LxfwZPTIwDlyjb/LaoxaSxncL+RwXM4K30ptcEv105FXB/QkONpMCNu8lWKUImpkFT/vZjK8Iyr2YwkAuSS8yannqCQM9SYW5IuogPijEEO98gjSZWdxPPB+VKzh4n7Ikiswj7rU9iEWwlZ7nIR3+Rg79bnl9cgKk43/PVwIOUzr34mtTOyMGTbpW9+BTFWvebYI/QV7KtkpD7i0007FS8e5FEdrypVW44RhLlRm4C9FhTn1Ep9QWuhJAaCTcg5FNZ3elPjtsZllPrSrivq/8bd+11Z6iYqAxJn30Ptdl81mGVC8DgqV3iMk/A6+AX9esfHq4a6eIgH6eiB18KGPITp6j0ur+tcmxORp8n6fmg280Yj5OauGUnDH92Ftr4QSxAFOJvYbgXuRRKHHghSreEa0eMp/Lv9WBSlmHLoxDjyE/mLAWud8pxMhKlbia5gT36/DPCqPFBh2rfICaX2zxECP59B4mUX+2bovMX2ouAv3a/cwX3uHFJbnQnv4x0flrEyPUoFOWehSaWEV7qaAbAm+ZGt/ERbxjoKbTpRgx7aQvVUD9UR5SAAIAkpo4dn2fS4wuWa6+jYtKGujn+7C/Pq2tYWmTfZqPcYLeCQU7xwED/37le+M1ctF5PA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 11:15=E2=80=AFAM <albin_yang@163.com> wrote:
>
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
> with --discard=3Dpages confirmed that flag-bearing devices still take
> the original path: swap_do_scheduled_discard() was called once per
> folio_alloc_swap() call, with no hung tasks or regression.
>
> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is r=
emoved during discard")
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
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..89abc9e09b27 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
>         spin_lock(&swap_lock);
>  start_over:
>         plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +               if (!(si->flags & SWP_PAGE_DISCARD))
> +                       continue;
>                 spin_unlock(&swap_lock);
>                 if (get_swap_device_info(si)) {
> -                       if (si->flags & SWP_PAGE_DISCARD)
> -                               ret =3D swap_do_scheduled_discard(si);

We drop swap_lock here, so in theory, a concurrent swapoff could
clear si->flags:

SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
{
        ...
        spin_lock(&swap_lock);
        p->flags =3D 0;
        spin_unlock(&swap_lock);
        ...
}

A subsequent swapon could then reuse the same si through
alloc_swap_info(), with a different SWP_PAGE_DISCARD setting.

However, this should still be safe. Even if we end up making an
unnecessary call to swap_do_scheduled_discard(), the discard list
should be empty, and list_empty(&si->discard_clusters) should
prevent any actual discard operation.

Overall, the patch looks good to me.

Reviewed-by: Barry Song <baohua@kernel.org>

> +                       ret =3D swap_do_scheduled_discard(si);
>                         put_swap_device(si);
>                 }
>                 if (ret)
> --
> 2.43.7
>

