Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7918606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7j+/RNS
Received: by kanga.kvack.org (Postfix)
	id C5AD16B00EF; Sat,  5 Dec 2026 02:05:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0B716B05B1; Sat,  5 Dec 2026 02:05:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF8C96B05B2; Sat,  5 Dec 2026 02:05:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 815756B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:05:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 372B31602EA
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:05:50 +0000 (UTC)
X-FDA: 85509044460.25.B149A45
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3B5041A0009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:05:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="G7j+/RNS";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796454348;
	b=YGAZ8sPSyFyc5XBoenWwgjMkJxte1GMhXqWhqPEvEwNH8Fmd6bcnvje5n7SHSJpCgflGzJ
	yh04uoUxdjL92dqmxkpWlmC0do7q2k+5QsbxIUchzlFyJ65lA98RgTKONh+b21xEgmIICE
	LGph3ZhX7kb2cn1GRt9N6/HzpRtVljs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796454348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
	b=xYr0k3XvksrCgTZS37AYLzVADNgMCGUOuZUYcFwqTC8+hXpUAZMLPP+M6r+sXbopMpyBGA
	Po70EYB15S8ZLXxUlQYehSsFpwj5uJxmpklFUgQWNBtQH3YSouJtVFL0ZYZp53+yt94sle
	DPgZ/RrwrVu/9YGALGjBiBgML5thVDo=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="G7j+/RNS";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5126505cb3so276717266b.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 23:05:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796454347; cv=none;
        d=google.com; s=arc-20260327;
        b=od6nkAvk4x3HbCps2cLRGdDiwWew7q1v5qUFAm1sTaDnyrY16cjjM1K+JN6yS86s49
         UxgAW1Kmuq4oyja+X0MYQ1vaj/tYGKxv72GvAOL/z1KUup0LKLFBv1zNdcOGgr3spVGY
         WGii/Jcr0lAWJsyujVztcbPBQ78oln2VRGQ59gRr3/09F6pTO0w1i6E8wPeroCiP7hjL
         2dkaTUxpAXnsfoXW2psg6JflT+sPYPdAGbM9C41r3IZtZQvWJtQ3S2/XF+HXu4N0Cncs
         zUUCRMj1Z6kPhY1y+b/vaQkwrIRURYl1MoQuKhADM+9lgrlqVsLjLDQk1ea3kMGD/zM7
         l1yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        fh=MIqgMUfO6q1+cT66MSHweENQ6pY3arPwZQ5MElhLkUA=;
        b=jDyAbA3qjdSg2TqFv4Yn1FR4rTDG9cNBW25FgvBxlAFrfOcG3Bpyibl7FOyzv+cSLp
         N8rb95pZYYmR/XoXRCEClovkWty8nGIwZ6360e4cKviMjSh5yXlfvNU+Ku3nBIErwNk3
         mfb3o751aEN3mw2aVpivTglDlHwFCpx/LxwZ3VjCf+sPmnLpcoYBtU2pMfY3CMso+wRi
         ko++oXcuqBL+06hRjXGgPayu/pHoZpSS4cP+4vr5D2I4HqJrvNpUCbbmSigmKfBiqQys
         jeqcpSCciLrwjdtTNAEtE3z9f4yOGlZSzUJJEr20WGdUwFJTEBSe4hsPqps3e02XqUqE
         zh6g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454347; x=1797059147; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        b=G7j+/RNSzDbQgY5rZjPPsyQeBpevxyKOxpD9A2n1YqCDh1lmXvPD/Ow4KpJYMMdV39
         RgBaKAY+OIej39G6eFMg63wjo21Dn9+yP81hRfTr9ZbK3FJsfwL1K12O5pXtKF7z4Wmr
         x1rD2lze00SRzc4/CeKJsZ1Yz43T2wr2HWqUqHuQHfzhj/ZvWlZWdZaWekuJIaDlzHOa
         Ln5NYwvBdKj3aW/5Ie+AAFh7Q7KlO1dhSz/DOr1bQx+61XWn7m1KHVrWIToMCLF/5DyY
         oLcXpf3NbSoF0SO6UglaTMpepfSLVVEJUvsGibzPAPTG/GhrR7/5TgJbJv7uFnusDJmU
         FWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454347; x=1797059147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        b=b27L4vBWESxPeLLELfOqdohQcB3hEFY6XhyBhMxNaxyoUbU7TsecR2g3VDL3/PM7Dh
         WprSihlI7/O55OEZiEzbYRVtTXDHwwJsxp18Vx/uVlxw9CeUNhW1oXTejV28KYSicHiJ
         QwpyXBQDa6opjuKGglBAAAXXx2LkckDkgMpncZAGvsmzgv1h5kb4IU2tzt6WnDd+9Nn7
         tubBCiRoVIA5xSpl5/f5WOiWMeSG0RS9atKIge+Okr/Kdy1a6CJytomODDU8gHcsvrzv
         Dn3n2XoeO6YDMrCtytN003O2Go27pAZ2v7BtsDCVK1IwZlKgpS/r3J5Wbx4IBJCUnGya
         5TTw==
X-Forwarded-Encrypted: i=1; AL+hErGZ2JPRfe6OpPprdJwrgqpcHDHaYWXzOvP/2johHE/eJW/4aD48xFRSTcWOz3dHrr7l86raOrKZKA==@kvack.org
X-Gm-Message-State: APuU4Z/7BvSZvb90eA1Li1xLQaP3hN75rAQb2qIlJQZ/0Bhi9jFcROiL
	K+JKSTYeOU8i0g6Vgp7Sx8OfcYvdObUwOWvUYfL7kYc7Np83haoXt3zIJ24xMXSJOx/433N882X
	8qq1drFtDvkOCuTvawtEB3pOM6f/v4Ns=
X-Gm-Gg: AZFdTZdzy222cqGXlVKE41zJ4qd9CHakrB2FNPzdXBlczdG0KHg7My3uqV6UtdDnOwY
	9YwCi1CGYNl04rSCizNW8ywmd9mDqLBw6fq77cSYlYxVr2RyHEK8qQ5XoLomTGPYo2/TjQqAJJ0
	oZKHsrm5gkDWdfqwxVGj9YX7NGC2mkMJRzBj6RJ3XqntLGrqo4sRXj5unh0dNnGaUGUja6ea+9t
	nXCaOzNpSVXnvD1YUyX1YDLE5Fe16Xpqj9VRwMLXxh33ROvEglrCAcRjtQAePQlBzOpubBzbfUJ
	Q22nhEIgyginYioXJx1bV6psqfb/hyDfdN+Er3eOkKpC3L8+X7DNFII+fc+Y544kzF/U7MXX8LM
	Vhi46fPLTnymBeCLf1MBPCaYCpG6icNE58ILZ1ruouXVk+iFIKkp79v7f/Iztfp2kS1B5skLKz7
	bhKw7GfuMSn78OyvBP
X-Received: by 2002:a17:906:794f:b0:c2e:6a4f:a88b with SMTP id
 a640c23a62f3a-c5261830631mr261303266b.0.1796454346443; Fri, 04 Dec 2026
 23:05:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205031449.319131-1-albin_yang@163.com>
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Sat, 5 Dec 2026 15:05:09 +0800
X-Gm-Features: Aa3M54qqZ2TmdgWCIVXpNAfLdWh-5LQNSsd8RXhKMI-TO3q0TtbnkCYve73Dt3I
Message-ID: <CAMgjq7DGHwB2cW6z=W89YHD4DaFjdnh8WVHVPigP=5WSbZCyxw@mail.gmail.com>
Subject: Re: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, nphamcs@gmail.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, albinwyang@tencent.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: sy4ric8m7f8c8tke8qi1runx93f7nqjw
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3B5041A0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796454348-812353
X-HE-Meta: U2FsdGVkX1/b5DqMvEv45g/Yok6yFP45s6fVig9NHEKTVFBPftJhoiIsvR8VeDXJNIn3QqHz16Mq9/Pwpj3ZXiqzwCB+z4iSnQwjioI3G7DZaXyWKawaYIhe8Lfcqu7TD6mMKBeIikIV5d0X3VXfnHzrRXRMkvMCkR/rdtetxRD5kl/i062VFgKQzEur8FWUhfggmW2eg+P6MfauG+Y7QOY1ZcYshK/XsG05l1wmfdYn6Et2PsUuvHjwStew4RHTQqzou59m/NOj04+mrys0y3b7UvlwizP4M4gpEZJ+fXmCXD80pq0L1CfcJq2K+gbI/82msG6zsaAfFhfUS9zAJAdK8uGkFr+SKCd00+Lelc/oLM2kNyr0dzS+vFtLN3u7p85I6tt9dfVBrWC/pOARR4ekFvPIinSdk2+go6qcu7eAqb39acjy8VTPNN21QP9o6rHbONp9R+vK9Ak11jVHnd/FP5Dm1h9HBwLp7G8PS1fMnl84TQjpvEZ4yL+GRJ3ylvNxJDvOyGjDii2RoLdySpdUuXe9igKCkVn4nU6l3DFORgwO/3Ll5kV3MYjJBLHBA3sWtB+Y2C5JDmfP4EjNeS5Dc6NmxfqRpyLny6QSZOaswC/9bam1aIO7hR4wwNphyYBUyt/n3EeWrxzC4G9Y0F3gNQ8SNphfqQU9xOXGQENO+EBK9YQ16DijuYA7qXUeY676rJeARbOizDFMI/laINywDKKA+fbuQQ+U+Z7LGyjNJpJtnqF/rmOpn2YVyIcVOskF0ipTF2jcv9hZFo5E3fbPbm8G0IjXWNNdEQhNnn1CTQMF/1J42ys29rnaIVyqltHVIb2U2McG2lnuEJkSpwsccrv01AAgHiLANiARLS1ajZSrTUZQFIndks/Zk1gv9I5TGxp6/nQ+/ZI13V5V0nsA7pDtHApCGnrvTptlA8NM7h9s/EWAJqBDNHCVorj4IWa5bg4iUy7aJqfpr68
 IM8Hw+BK
 i6EQ5G3jvxGSmy/mznjaTK36HsRfFZWPmB+/bOrz7Eu848FjXjr1NDvqmsAitNL1ei/kwSZ0Dk/uCfsAzaNNiBF/zqfFKJPDMqQEwWAqZX6rRVAEfSkJezABqu3mX1ayynDhmagzdAjHieA0CcklH2doPkQ8CCNtOvtaDip3yAGzLBfxfxkWJT+gBb1e9i8UMjwMq6nxhuOjVYxGgYidEASlDSAYEnQJ3Ef78LqiQ6w7Tq3gDSpc7SxhkdOK73wAbv5rPSiHQkE6MKn9t12+9P8ZtO1l/fNSSIEb30OF/dNDxzWaZb+Ccau4SZQTfmFmmulms+Yq3G0oWGKo8TDis9V/CYqf9OLIFWWqNC892lP87uKTuucknWDaZ9aFiMcADkZFx7Mp0C3Wnc2kVxCYNZcrEU5vp82k5sA+Jc26GKF11xh39QrnTaZ1XaMUFLFcvyhisWc4P/WnAKzCYRG6JJRHfuuw4JvD3E1bgMMETLacAY7ow1e6GuT2E07dnaQXqgK7KcVCvAwYjHWHOZyY8PnzN1k2L5zqO7ok9hX2BnYyMmvdbckU16cFm+io+mQu4cFzdlSf2EhyusDAIfGvMTUhQ2qeOkR4oEd8cdi+z8T0o3RBgWpvjRINANGi8rDfYcJfc/6+UTAWGgqnCGiEKXk2TuXlZzHdHxCIbVxPULAS4cZl7BVhCerHW5dE7ctqh6QVAcj73L6f14boYJcHfv2g3eRxL4ZK71wuSH0pQXNVhrCs=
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
> +                       ret =3D swap_do_scheduled_discard(si);
>                         put_swap_device(si);
>                 }
>                 if (ret)
> --
> 2.43.7

Looks good to me now, thanks for the update!

Acked-by: Kairui Song <kasong@tencent.com>

