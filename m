Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45436606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmotep+k
Received: by kanga.kvack.org (Postfix)
	id 44C2C6B00EF; Thu, 24 Dec 2026 03:53:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FC876B05B0; Thu, 24 Dec 2026 03:53:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 312496B05B2; Thu, 24 Dec 2026 03:53:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0AEAB6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:53:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 74209A0B08
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:53:11 +0000 (UTC)
X-FDA: 85578262182.13.86D6FC5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7C5EA100018
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:53:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kmotep+k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798102389;
	b=zC00TO10kicm3mRDNpSxQls+A/oJG752c0po3MhCKWiycm5hEJfczRaL/LNvAaaYzN7Lf2
	3c+9thcVow8ep6mphjRKC6cRA4iugNi4zJsePQsLRpfB5djjD5hyISD1J8OjtA0SymTQ6j
	7w4HPxVTzQGkMJfvJmdHztpzsKgBoU4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798102389;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6/w/CW+DNlG/yx5qMMkBfpYNIaBLtuBJ4o6cNQ3fCs0=;
	b=l8B5P6+nEro2Wf5auV4I/tBHFpp3uKVyqitLWsfcbpebe+RXxpBvSPvDpiVZV8iiZMLGn2
	Ym3vf7pfdpK2gJwXd4fR6XxRFYDz2mOeJP0V/R3SyLFmQH5k7OXvzDyC8OaGOuIqbZrJCK
	m9AY/R95iiV4a3taVwf+fkc/HifUZR0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kmotep+k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B08D74161D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:53:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C471F008B5
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102388;
	bh=6/w/CW+DNlG/yx5qMMkBfpYNIaBLtuBJ4o6cNQ3fCs0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kmotep+kn3TaW2Uy9H1F3GipdN/WFD8kmIWmw+R8OMPY6wPVIJZhFvtIxQpWijB2Y
	 jL4J5Bxviozpl/jNs9XYasYRu33i9brxQP6ABqmw+QBG1LiIj1MImltuFoZgJpm4k0
	 IfXMDPwbUSz/ouzx/86xSNb/hilVGcTB+WwoYH7Rf/uQT/j9kMC57HM8Gy3KVFK344
	 Jyi9kxKFmqTfuethd8+Yaad8vD4sJpXRyDvdd5pYD5zrLPCtXUJ89n8qHUk2NZQlYR
	 D3GG5OP/LOcXK8Yd+48Lo+6dt/HiNzhkEhjBIUuEsqeuHx082YyW8Z6mxXb5q4pl6z
	 FCMGWt/30KR1w==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c3441515fso305243585a.0
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 00:53:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSMIRGAsk97sb6mXnYHQqoq49JVD1M0M/ilphArPfPuBrBzbD+OYytFN4T4+5lfdhXUATHGO97dw==@kvack.org
X-Gm-Message-State: AB4q+uEBojTv9Y8IOavD+plDCCKu6RJsq1OQg4gX6CTI/7XaqV740/wY
	vtrIXxhizhbdVYNI03gvDN1kwFgKi9Au64EUY+Pnl80yJj2X9Jui0JZV5Gom2hB3wcYBg6UJlal
	rW68aSqp3+OycMn41JaH7N+/HM898Q84=
X-Received: by 2002:a05:620a:3193:b0:953:a388:7d17 with SMTP id
 af79cd13be357-9559e611e01mr1752652085a.5.1798102387913; Thu, 24 Dec 2026
 00:53:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224082902.65005-1-hui.zhu@linux.dev>
In-Reply-To: <20261224082902.65005-1-hui.zhu@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 16:52:56 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yfg2pZUPOgrjdfJ2euJAd=5wqFvJZ=vXcY2b92CvvSfQ@mail.gmail.com>
X-Gm-Features: Aa3M54qPy-ACvmUHSCRoWNbFixDMabH3T6Cx8ZYzTbq2v_9MC_a1MsSafQFiMqM
Message-ID: <CAGsJ_4yfg2pZUPOgrjdfJ2euJAd=5wqFvJZ=vXcY2b92CvvSfQ@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: hardcode MIN_LRU_BATCH in evict_folio_lists()
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Koichiro Den <koichiro.den@canonical.com>, 
	Yuanchu Xie <yuanchu@google.com>, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rfaugdgih8ep413xdpy7m7paietppnju
X-Rspamd-Queue-Id: 7C5EA100018
X-HE-Tag: 1798102389-731179
X-HE-Meta: U2FsdGVkX19otQ1aGUWrtPmbsnKir8iVDZ+2prVLaJOLaY0cJkQBGqXwOrWWq5JPyJujFWFuc5gKdSxBk+AUeV3CjpXccIYbAChesbZNk0/1bUIUFPS9bGzh5hapxghDUV+GhmAwpo0q+korm7Nb5gKM42Ue2RsQ12UB/I+k0Do8h6e82GVJEpKFTx/HhRchsNRBXx/MkiTsh2zceOX9oDaIllMTwJXa1Qhj7D7vizMGqITkKRyWls5D//JCWOLQaSIXHIMj1FPyKwwmxJMoxwmKaSeJLfKf2foeWd5YQx3KIEzdaxbo4UInj59SyQuhNV+/TfX5QX9cSASx5RLhBBFD3EQI1E5mBmt3gz7jsFs54hq2ZE6WkCmbbeBQ+TvG1GXeA1u0IpcczMYSH385DUNSMysq60b4dCLh46O4x510CGu4z4nPmBvFcSVKdDto6vqeu/cOqoPLcEfEN1ZEckNXvYdAZtFbICtVbWoTVmD/ldxOjCcNu/+BH2/JMwZ044yN2hIBeIdjPH/92uwVHzOB374AeiaAM3Z5+wW3i9i3/8yC8vpz0LtlNeKmTks/i27jvKSYZawPVtSQdhDagPKsCaTnkaafkSTfVZIXdG3J+xJgCphk56oawRPSRg9H/aVtv0zgG6FIWuem3+zr9G/WmXiYd/T+b3U/HiZGpgJPqqMId9cZbBAmPcNtYmwAKce0Z9TAMc+fOwMXRIFRJedVwRu+jfWkHR1XgAdGAqGxclfR2IWZt7barYRGOk1Iq6ImI8nzzhGa1EZqGCWw5X5mI2R9fABXMf8uL/IvGxDFE4zdh004S597+1Duv05jijMcCm36x1TAgoUQuHdN0YXLtmueey8rRQi8xKxv7publKwUbml4Xtb5wzGzyaOpbO8q8lHDt7Mke8PzZ0X2+0el6HzWPhvhCzLYrfqDqxmtxLizOwZMKxlvg7iEpijQJJ8xoMdXprQ8UuKmoI5
 ublezk7O
 nUosQc8G6HwtwzJNWsgew2b7oB4noscNGlaXJJqK/SdEyUmchyro4i5bDJo/k4NoKK25Rk2xaD7gLbipl/eun9xwGRDG6ia/S5/SoSBfiGXRTg18BNn6KotOgM+HlWl2X8wAjLkcuSnUvZpNoZTjcU3rtwZkjy8izoKm9Au8LSC9MUVbYPQJ2E6X0T8I/88MJVF9TGJchGiV7dpAFSEIE3PSl5OBnj6lgWAnQaegEP9Lk2fS6fh30DpyR/+sCRboFmNn3703mNTNDJx6irxK6msAfBQtdXkEa9OTytg0cNrdkBr+CDm11voiunb4JHQRM+glgkQmZf1OgUn9NfIa1+oV9Q9nXNrDVcESg1t3cFYghJJFHct2D1afEhrpDnCAYkrzRwSnJeLwUSnf97eaicWOkzXEP+8QfqU8KC8AIu1LDMejxotBpdldBJtwWx5/xoK7fwsD/fwidmE80ZGksheANTzbl+ii6nNkjaPu1+Zc6k+O/UIFrbhIoaYg1AmlYQxzWLAB0R+33ccRTwWYyHFvrmpkFBt75GgWlvvkYDgRX7eItSKRTXuJo8WohWvcdErN2gOTyC1d2ZnI45tbd3D5GbxM84DB+iRWUFfj5raW4xKQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 4:29=E2=80=AFPM Hui Zhu <hui.zhu@linux.dev> wrote:
>
> From: Hui Zhu <zhuhui@kylinos.cn>
>
> run_eviction() passed MAX_LRU_BATCH (4096 pages) while
> try_to_shrink_lruvec() passed MIN_LRU_BATCH (64 pages), allowing the
> debugfs lru_gen interface to hold the LRU lock for up to 64x longer
> per scan pass and overshoot nr_to_reclaim before the outer loop checks
> progress.
>
> Both callers now use the same batch limit, so drop the max_batch
> parameter and hardcode MIN_LRU_BATCH inside evict_folio_lists().  The
> outer while loop in run_eviction() iterates until nr_to_reclaim is
> satisfied, so total reclaim throughput is unchanged.
>
> Fixes: af827e090489 ("mm: vmscan: apply proportional reclaim pressure for=
 memcg when MGLRU is enabled")
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

I think hardcoding the batch size is just an implementation detail.
The real issue is that we're trying to address over-reclaim in
run_eviction() by reducing the batch size.

For example, we could achieve the same thing without hardcoding
the batch size, with just a one-line change:

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..1e51e755db9d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6214,7 +6214,7 @@ static int run_eviction(struct lruvec *lruvec,
unsigned long seq, struct scan_co
                lru_gen_balance_scan(lruvec, sc, swappiness,
                                     nr_to_reclaim - sc->nr_reclaimed,
nr_to_scan);

-               if (!evict_folio_lists(nr_to_scan, lruvec, sc,
swappiness, MAX_LRU_BATCH, NULL))
+               if (!evict_folio_lists(nr_to_scan, lruvec, sc,
swappiness, MIN_LRU_BATCH, NULL))
                        return 0;

                cond_resched();

I'm fine with hardcoding it, though. I don't think we need to
overengineer the debugfs interface.

Ideally, we'd avoid calling lruvec_evictable_size() and
lru_gen_balance_scan() for every small batch. For example, we could
have an inner loop similar to the one in try_to_shrink_lruvec():

while (nr[LRU_GEN_ANON] > 0 || nr[LRU_GEN_FILE] > 0) {
    if (!evict_folio_lists(...))
         break;

    if (sc->nr_reclaimed >=3D nr_to_reclaim)
         break;

     cond_resched();
}

But again, the extra complexity might not be worthwhile for a
debugfs interface that is rarely used.

So I'm fine with the current implementation, but can we change
the title to something like:

mm/mglru: fix over-reclaim in the debugfs eviction path

Also, over-reclaim mainly occurs with large folios. It would be
worth highlighting this in the changelog, as you did in v1.

> ---
>  mm/vmscan.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)


Thanks,
Barry

