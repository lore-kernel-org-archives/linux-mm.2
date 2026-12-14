Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB55F606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPU/ifDe
Received: by kanga.kvack.org (Postfix)
	id E71156B05C0; Mon, 14 Dec 2026 03:34:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E48256B05C1; Mon, 14 Dec 2026 03:34:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5E906B05C2; Mon, 14 Dec 2026 03:34:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9A8E26B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:34:38 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0C41C1202BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:34:38 +0000 (UTC)
X-FDA: 85541927436.10.6F3E56E
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0D88A2000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:34:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="IPU/ifDe";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797237276;
	b=2rteR1dXrPxW9PlD+2RBxmSePLQLUYzh6So5ifWnvucxIhgoti90mVWq+oxBszQEfz+bya
	+9ca/YYyZFZaMZAuZml5RZ6AVtI/kwRUblv243pRTPN1FRrTbkn0/OiQNqKzi6Tamm416O
	4sGkbDKPnvQlfpfu+rTizWY8vNvLeps=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237276;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
	b=mA1HQNTXuOgs+RYD+JJg/xD6pZjn7H5ZbkuPC8luk8c2s3AXjggAjqONIBfdEkpf8g9crp
	4HWWQXm3JgMDChTuGuibZkagKCd/w85jDSypIfSaJAahwfAPdf+IRD3HsyjHlZuWurz9Ja
	2aBHYdhBTcoK/XwiW9f6Lr/Mvc6XJjA=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="IPU/ifDe";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce12248de51so1181867a12.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797237275; cv=none;
        d=google.com; s=arc-20260327;
        b=al0uhpdkxBWA4A09eT4dKiRA422xAZor9P2hReXDcBhDangGZ2kPQTmqHzMegeHuW2
         i06wDda4rqKzEVGnN5fV9c0CkcdVJWovm5aKsuHwffxlmpVsc0jRWmsz/wVVXFTL3tjy
         DBRhch6Hwz5ADWkQJc1CQIcfZZfy7cq9d8rZoCm1h+N0ReRzfnvNSP0tKAUtrU0WcEjQ
         XPozMVHr+L0IFrDcQ7A0h+72seAJtw9aG7FwmtAHMayW6dOWIq+Ebr2MVQJQA8XjYGMd
         mZmoC4Vii7IasXIYVpwwpIEkVNFH/2MjFxIA/rJKXsAxog4HMi4IBHnr5Hv+rLzgtO9u
         auHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        fh=cvAVVC3gkrmMORiEXd5PyyuWJo5TMZ1mFVaBp/vuMvU=;
        b=bLNo+Mj0O0gBFEYMjFolpP6P3sWRBlAtEMYSa0BuRzi9ithVQvzJ11+LKEdsK+IcXG
         MgHe7i4OwtlMJ6uG7R6CpaPSlVB1SxocoyP4jWsEm6fvAD4m7kcVXPj/eVEC3nsckS8k
         4IpgWE6xvlDBf8LGImrFZHxWI9KqXo0ie2p93dtBAgu30PsA7Xwfpj6+OpULjsRKq8kN
         9xR9XtozObPUW7nyrxiTizFNmB07BGqytkl1A0osb9YIgAlfzwV7QuYUoZEOLgwxcWtA
         WD1G72jUWd9l96iTabOCPGOQfro5MKc6qug91wtL5wZ9AcoTK9rQZLlJfC89P67zzNnF
         p7nA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237275; x=1797842075; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        b=IPU/ifDeYK0woAqY0lHUQXE6Ou+cicAJcQQBVdY01ZyblXGi0cSuytgFUyXxhr091y
         Y6Frct7KH7IutR+bGBd8dSrMXhH6XIoYha4P4TepXTMJkm4sdNMabETyMbAgwATrPE36
         /aD8fikYnMvUIa6skNr2ZAcltC3O6B33GMoBc8yrqv2M3rJAhEc4ES9uJO4kd1CQjb02
         Q/j5FfDvpyt/JkzHzqfKI9XtsMTPmQ8PoPvKw3nwDsIc3MiGvaAFDJBpfdkbS2Qeol25
         qbD90cajoFGOAbvEcrUSsnn2dDor844JLDrns3uS7XDt8IFmmE5a02XEqQ90oa+kK7fd
         cA1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237275; x=1797842075;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        b=pTC4EQAyVnB9A2/iKXRm2CuJqGj0ZZoG2Daobu8Pt/nOebtvumjdNcVYX5bK15+6Pm
         dwShhl5oVEsyl7enjAWAc2iPYJYNlnZwnw8kupDtCh+YagQTJ00+O2lvS2QnMCvzEYio
         u2y4PghN9oyHOKk/66KYvAZbAXIZSB3442+lTPZuFBbn1D91m57YFxrKM9roZ2BlDAsQ
         5M5oQnTbTe/xGG1DV6KJ+JoshEIoieqvUUMi95WWq6/M/r1SKV6mtYo76IPsUMLrhgKW
         w51zbnfMrdixniRz2MhxJUg2Ym4gLB3Gm3wqs8O6FNBQQjoWmsow2SixnzZ2j3ZYZt1g
         Z6XQ==
X-Forwarded-Encrypted: i=1; AL+hErHd0v4B0g3YK6OCKRtyV6cUdVq4xsxXsQTdwpwSJGyjqr7Peyl8bHltSkkegwfNAsxquWmCjyNejw==@kvack.org
X-Gm-Message-State: AB4q+uHnf4feN1gBioGI1lzZmk3BtZ5Ei+yFHIlU12x8nUFk6kQswuOo
	V66iXMpGC0aLhGA6Vz1IvzOpBG/NkmEKaErvZSININQQcr78L2Fmv9tuzpRNF+M85H1DduzhtkV
	/vC13RwYICZYyWvcn0GZToifOKD7CNbY=
X-Gm-Gg: AZFdTZd0KKEYm8KDfl27OWLu+3HWy3d5gKu8IdxsnBOlKzC8F0Z9hnVdOcf506lVuDK
	IMIHUjgbEb5ISaobCIl3gq7iC7SKQsQFRsCxoTOLZz74KYEG05CijzO0pAmM78zJpvL7kiMU/Sy
	MKn6grm4jAl+5osr1aGwSuPRqJdHNyTWhPw3cbdhZPNKVx3nTvg/Mi391zdFTlVB1wpzOsKcDQh
	VN/Ifd3fhiJh4PM8Ms6f02BZwsYKA83EUBRpRk6Rlg2BIgGdrtl6Z3sBfzUf1x/NF0A7Ke8Jk3n
	+WIQ7kE5RkjKvPFIjDuKwM0Pil1k7NVco5+63ok59U012TNSHCGCxipbjQo7/JrOnsII4oE1Bmp
	L1xw3Ypmkd9R0OHivPUAS9GVICOwQMwHplKcnbSyWeh7FUW4ucb+/rZ+AtXNMRCNkwpFWHA==
X-Received: by 2002:a17:90b:3901:b0:3ac:b867:81df with SMTP id
 98e67ed59e1d1-3b8ea011428mr4216707a91.39.1797237274744; Mon, 14 Dec 2026
 00:34:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212091933.58467-1-baohua@kernel.org>
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 14 Dec 2026 16:33:56 +0800
X-Gm-Features: Aa3M54p7pSsVjm0m6x1Ar2qc27357DBNSmxmceaiCbayh5Tln5f9Ia9EkJD9BGE
Message-ID: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, hannes@cmpxchg.org, 
	mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, yuzhao@google.com, 
	kaleshsingh@google.com, mason@kernel.org, stable@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 46xc7rpnhdngqynor5sinkaacm99jipt
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0D88A2000E
X-HE-Tag: 1797237275-833249
X-HE-Meta: U2FsdGVkX1817MP4pLkaR1PrLsPOY0zcnLUWw+1/PF/IpPv3/fBSoSh402nlkemNMcRODyHm9YMFDL1PP0VYwQsUY/c1FWDrC3l1o1/sIyxLw81637pmIOyqnF4F7/EGrOTYeI2y9mj4wERUOA2XbD/RR1TipBOVuetTyqemUj4pLHy6nXAVUHQRl225tvOHMUIvFyIYzcBPevzjKYIgHvsu2XHjiGqDFJ06+tUtqX/gA8CO3+67sAd80SqHMzAsc/b3Ixf6OpTPQfPsormoLtboEfCTHk1gLIwruWTN5gZvm8wn2B1Kty4w+vFuQLYJgM9/B2vDbpjMMn7iEpOwqSt+/yGfCfqlQCzGFnhItrddN1PV75xIE4Q5TE8Yakazo7Y7QZuFpBOr6kLBU1Xxm6C0zusWnuua7zkluQi6Enx6/X43HG90m9cTbVGa3B6/ocMkU9EzAx5uzgzarWi9AJykG1WTzI7TI80kFCk0QrR6JwC9zHB+oif90iiP1pWNAXFPdi07ezrmiCf3SAvJoFYJxEdj4eHEjNRDbXC+XpL0EM2JUmK+wEPFzaI0oZe6evW4CFdcNWTTCtgSyPHeDDvUng3rSNxdTISeGcOwJwB3htdntJB0rr4CVBjPm0h9jVOgr7pC1XXMwd/BbYqzNSMPxYY/SImEkO89UimLo6P2Ua3+nxOnF5gfNsgDOgM6U4sUPbPlU6r+bEkTspWD7ObtNqrqAMmNCvZeDZ2/1NPyPIqAUBdp0EhL+MAij6LGWssx0ZIBnlQyE9bV1+SVs9urjZIGaaA6tux89Ml5xTNcucf17Kugsri2czfT9I18VTGuMx7bzUuQWOBp7ZxzfEc2r78PB7psrkyGzin082prOTG7H2K3eepoYx9Y6kFNaVr9mHTrVy23YTX0aJJ0A/AfPvvtNf668F53bgYSXhVe0A93C68qg8o6x517ie3h9ZxgVvq9yc4DjB4cYZU
 8sSvAnvy
 CQueWfjaa4oXhgFQFfmPjV4+osyiozFZMw9pOILGdkjb23S0dPEFYA4OT1yzkJINEq88144jInd7QAdXgD50qnQxY/609fMwBzTKi2bp0PB8y/ceovq015pLU0iOODEy4sAi7a6civP2Xkm8jt6C+0Qb3UNY3IM/9QMT/X8fmAI+5QrTjxKUiPxGdHlbsjl/T3WLosBl1gpG1xwPbe4XVNxTjsW8dSSP0DsgnaFuBStygvCq6vM/koG0aecFBgdYRZ3Iu2/P/U9dsWKoZXRh7ZFmO687q3E6HgVRhLC+nsrPMSp0/9VDgsZy5TJoxa6/rzw9yHxdTbmz4qg9ohUFNi54WRLOPKG5mopBbto3ZRGARPx+TC+FdtDIidp7SO15uucCCaQOx08rCFscUfA7cATCbdMve9p0Pg8TLXZbFOHBJiBE1FzzctGBopGbHxNPeYL09FFaOFmMVpUQ/GKzIR9TvOyV6qdSev8B60kzYBVSg0hTp19gbBp8LwVoMTJ9SacAP90/YWmHjvqkp+Mirn/mcKMmf0yBhG+wW+EbkXC9PQE2iDvZh/y/Y6cO6mU4W7K0T+ak8kVPYbxm7GgPdjIx/M1zOLEt2rSVqBB6+PF7QDwbRUXGQwWWL43/eknebWeCpWRr1C/5119usAdtrdCOsrZklbhkz42/f7OOdaJen70RydyeRzfkDr0LHLyPkDWrjns6I/JLn5iC+kC/ti8HAZV9eCGrfvHWG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 5:19=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel.=
org> wrote:
>
> From: Chris Mason <mason@kernel.org>
>
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
>
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
>
>     walker 1                          walker 2
>     =3D=3D=3D=3D=3D=3D=3D=3D                          =3D=3D=3D=3D=3D=3D=
=3D=3D
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first =3D true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] =3D=3D NULL
>                                       iterate_mm_list()
>                                         first =3D true
>                                         reset_bloom_filter()
>                                           filters[gen] =3D=3D NULL
>                                           filters[gen] =3D bitmap_zalloc(=
)
>         filters[gen] =3D bitmap_zalloc()
>
> Nothing points to walker 2's filter after that, so it is never freed.
>
> The fix used here is to call reset_bloom_filter() before dropping
> mm_list->lock.
>
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Clarify the patch title to highlight the memory leak]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
>
>  mm/vmscan.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..73ec56bdc4eb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3428,11 +3428,11 @@ static bool iterate_mm_list(struct lru_gen_mm_wal=
k *walk, struct mm_struct **ite
>         if (*iter || last)
>                 reset_mm_stats(walk, last);
>
> -       spin_unlock(&mm_list->lock);
> -
>         if (mm && first)
>                 reset_bloom_filter(mm_state, walk->seq + 1);
>
> +       spin_unlock(&mm_list->lock);
> +

Hmm, the problem is, we will be allocating under mm_list->lock.

We will have:
mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
__alloc_pages_slowpath() -> read_mems_allowed_begin() ->
__read_seqcount_begin() -> seqprop_sequence()

Here mems_allowed_seq is inited as:
seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)

And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT, spi=
n).

So it may grab alloc_lock, on RT I think.

However, we have alloc_lock -> mm_list->lock in:
mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
-> lru_gen_del_mm() -> spin_lock(&mm_list->lock)

Or in kernel_clone().

So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
use cmpxchg() + bitmap_free() for the race instead?

