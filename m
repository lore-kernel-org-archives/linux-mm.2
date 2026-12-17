Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8BF7606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 03:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jf7l9gBg
Received: by kanga.kvack.org (Postfix)
	id 3DE2D6B05B1; Wed, 16 Dec 2026 22:00:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B6346B05B2; Wed, 16 Dec 2026 22:00:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CC4F6B05B3; Wed, 16 Dec 2026 22:00:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 877D46B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:00:20 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D261C1C2302
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:00:19 +0000 (UTC)
X-FDA: 85551971358.24.0A32EDE
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf13.hostedemail.com (Postfix) with ESMTP id D96BC2000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:00:17 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jf7l9gBg;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797476418;
	b=vUEJFwwfWhzTtFAecfFZqBreR3dzNhaELMvAEEuOCgQHrOGKj/Qp4Nx3vltpOKxzWq1kx0
	v2mtvL96JQT7TsxbmY7Bq5sehK/8k8h0ObVNiV+bcjIzCPK87DFq8ARrL/IqDHpqss1ICG
	4oJEkn/Y0+H4NA8J3syyE98B/ak7zMI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797476418;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
	b=f4XYIAl9A/eBkvrjghf8b+zFgJE6RrPE5b6uf9p8c/UGFD9xOTX6WlCpMnBjuEaW+QKb0H
	cVSx3Wfmf/eWtlNlQASEYH6Z9sYrXsf1E0XrBNtlhcKa8sQAk/JjuJweoQpDR8EgVGj19D
	Q6HWVXF4x5tlhDdP8a+1tI5TdXD55OY=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jf7l9gBg;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so1928615e9.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:00:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476416; cv=none;
        d=google.com; s=arc-20260327;
        b=EHHcmBBm6gOE+6MDOLPTK++3b5MA5uy4B5U+ID/mbLOtI1mcuSN04ms8Eh29gOuU3r
         mq1AA99CBvrLDjgmPLVpoZnMgTb/yVBcYcCssvs4w4bBonAUz+eUP45j0ichTmd+RsGG
         sI5MKL8iIJ7mCNlzZGudtUgwGn6cDO5c1tOTrBc+j2WN5PUxyR6uPXB2CchQuocsPkfR
         RnGlf9ZIgJzI2BJAwFnSuzvT/qWOn4VoPzxcy2BzSsun6iCx1PXt13tUKGXjpNCXqt3a
         08vPYULO6HkbpWOLSOUaYJAax2RsAT7z4YxATHhsMcppAupuQajH04dBuCXtWybr19p8
         EH+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        fh=7a8hBdZITEVTMrg9Rv4/0sxOzFG5Ogd4r6uA8zxoXfQ=;
        b=ALskMAw9UnExmoPoKDLDdXREmxeKjO+Xn3A5Rgt4IyIuypBCTYVBVFDyMZ9ZlQy5jd
         sIAGF8yW6N/SeQPjjMAvzAFX2WVoiWcigx0vRoXwOxY/Opb1xogUEHerCzwyBRB4oOlB
         P+1rEGfYqPxgC2DwH8P3pGJ1b/RZ5BZBc888KQAIJS6OlLzu2CC+tmHgdFuIpQTrUslZ
         91yqqkwCEug85dCcgEEwpmoChcO10hO/P+qHmqguqLFMW/5ByeFfWKJrojmJ+8jN1TRX
         zqcA+bW+aNmRFjInt80pU20gPA50w2JLVHQNXrfqm1yE0mtbgshNV/skiFzEZhpZqZTC
         Tlhg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476416; x=1798081216; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        b=Jf7l9gBgz9olHTxK7W0sBMRXuRAVo8dApfykUOGJ8Hrs8e/ONBOoRXER86JDSjl3Cg
         H4mu/HiL4Gdppihx9M0ghAUDMzrmhrlIiGTC/r3rS9KJ3ijrmD/WEEY0huzoUaKj3JB8
         s2mrIfB3TTAICvgqE81cs9B12U6eSrWvNqx4IRgBiKs9xaW6fQBcT3bs51mI530OmGV0
         qMc3SbSLF4+DvKgIAL6YuGol9KM8VbmbY+wXeHjNnbO31jWIpLWe+ei6xi7iZDa62K27
         MM3eDTXcC4g6QLnLD0kaDyun3vHiK/fbEHLaBiXXP3en2SpR6dT0Lpozegb3khv38stm
         BxHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476416; x=1798081216;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        b=0lfrMlwOIIYrAWN2EQ+2S/Nj2YGE5xoufm02BpQm5Ij3kJh3YoJGr09xk1nZP2Fz7J
         GUmSFoQDA9k7ziek5wfGlN4fPGWMIcnS3s+cJsYpYDdsnjjXZ6nWyMADNVtTGbkikizq
         Ifiwt1Ki/XBBSJaLXKmSGH7VnhwwwKWF037iu2xTu6w7gClMLdrr2SKzj87AWyAKqfm6
         z+bK2mu1PU4FpT4t0QgpZquADLPo2yssbguhRjp5i89oLI1RM31iJiEUwYocLAzKzrAb
         SmYh2KALo10kozpjDSdwiB/Rb9lKHR6dwFLnI0pKFw4kp6AtwBceyVb4AEcW+kx9y+ji
         1IVA==
X-Forwarded-Encrypted: i=1; AL+hErFams0723p5PSL5QiISHv3+UO8BhG7rsKHRuyHY1IhvmWCDwOZZldfONwIOwL5jmSkjiUBCKULYTw==@kvack.org
X-Gm-Message-State: AB4q+uHLiAWcL3M614SqbcsB0rR/Z9XqAQA7c3WI/dMmjMpcZKvFBrhZ
	zoXGQm+d+1vHKOQUy6NUME0i73m47kHphUNO7dM9wTJ/iWzu7MqPWg23YtZulbnsu4BZuEcLc62
	BVwPxB2f2lGOD7hpxrlobUTsOWi1t/9k=
X-Gm-Gg: AZFdTZeVhVg5L1PmZKu3P+NsSySdtrTfAxkiNFQGRr/HSnVSb3yIiU1T/mjwPyMKlbW
	rEr0bUB/hQdGDq6NJz+K6l9Wy7FcG+vnvK5uF2/mzFgKGKWfuU/PTogNrE6/DTxLu1XQ1rQ+1uO
	u/KhBoSJUchQWgjTbMAOMNdffX6fHgrR6sJl9P5zOblZbazrJfkdxDZ4FDkSuZeH0r+Fl1JWPBb
	vsfYJXdLcc/kcLzAIAtRnWsS3Y+0hacrfBnE+qZyId4ecjEzlZDFbVu2EO/FNQPWtrfANMsU/ws
	IzYpur2v5FMCDolzb3EoKbXbEVRhwNTEkaBxSjBpDef6oqUojSlT5CIekIMX2tkx6TRwTkf6/HC
	cNhclEueD21kxheFy0UR4/XEOk5bI3Vjq3bJicr91MELdXy5t57wm+ux1vntcOUtjXVyOjljKDk
	UTNbFPrmq3Eo2bYTof8yM5qoi/aJMd+Abjv8aPEU3eqr4Nz0cZ0Fs05nUaXwQCE1RMzFmyod44O
	bfq1zqIIymvSsXCGGuAHrL/
X-Received: by 2002:a05:600c:6209:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bd9dee265fmr8559355e9.0.1797476416366; Wed, 16 Dec 2026
 19:00:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:00:05 +0700
X-Gm-Features: Aa3M54rnWhrsqh01bT7bmTDDSskSUr2hVWvBySL0oizbUfo_two2j1Z7SZwq1o8
Message-ID: <CAKEwX=NFxOfv8Z73h6YKNg-RRjAr9OejDO1r2g6J87FUUnoCBg@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: D96BC2000A
X-Rspamd-Server: rspam03
X-Stat-Signature: eanzfs1mu63njpp1jzozu1e3sadqm5bf
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797476417-476396
X-HE-Meta: U2FsdGVkX1+11R0WQFpkRyOmgfJn5uZXq6p7jWdTY0BkoTdPTDqpkVnXSo2NCuprkQfN6FrAHg+jDNWMiAfel0XKFnz/SCz4WZIziS0XvQpmdpcuXvGvIKq+oXb4XXytT1kHAbuJBZOnvjaf4/fF6+2VhI3XlQ713huMsb0/5QJ7B2bH1brk3pDBeYL5TRIRoqNH9FMSTwFk6spgeCmBi8/DMycOyK99kRROPUIxHwcMRtsTQWARXXOWbCDJ8ppFmXzO33Z80WIgs01I96Y4T9qM09ZV+4rlYYBKnJvVi4OVjFmrIm/LfvbSeXxz5fWdwLHICgfLnjTgnIdVXAGG62Oou5e8hlsyJaqBkjcqAjmaXHqHLbL/kOqKpHgWlQxhgFI4R37ubA1iGjAicj8DWaBTIxCLENmTRqjeE2vqMn2r0u1z3uCzSNP9UZfbnn2WHQ3NVnyD/7aYn0IWjSQjfvW+g6K7q1ICe8bRFUKY0ZxeDpl1TL52Nh6f4sSakVtRgPi/De+WBSumTN4P4tYGhjwK6AgZ9ocX6jxjbAZ/PTevLTYkZSlfEszF/e710V93jjIeyt8wBxN55I4lUdh6tFcoSHv3lEma37X2tE4et11ujSREouYsLVbMyYDfwM4nf4yorSrDneqBpA2/VkJUqW8vEdWvPc/n4rN9Mk1Q2gjW6HeY714xDfH1GlsGdg/BFKgDeu0uijggSxswkDO0MjbybqMBFbEBoV/uZ/GFyFhlu2UOJgfQ4wZm6YjJSJCw/g5vNwlRuwV3Hv4dKTCRTib5AxzBtWT5OBjk5QS4HtKaEwE7kto7LlJInQkdzHwFvvriLPgq6o3MgrIbe5xxsU4ukUvvocMfd8PDtjUviMdqK5J1xvAUWuxky4K7d0bq5FF4koo4VwB3anQwODPjk0m+KYybHA4DIc6JqaRIN0p+YCEX5bPo207zUwUEoRXWVfPF6ZWtPVKq5Hu4lk9
 n0ewT2sP
 p5C+7rywBreynJvumMCxJXvPDiuLYCVk2coFHnqSa5fZjUkGEuDgLihftRv/EGiCGW2IzAwa1v4FX814C8q8oRgvo0BGqpZFilZRrPlPbU7HQW8P5FooYUdpj1ZApvrB1rGYSvrezQrpK/S+aLhorZ74I2WevUN/J9agp1ouMaU60OP3eqe17P4/yXfOtMuY9HBskjRYldzslfbDh20W1V/mxGxjptIPH5Z7O4OhMs27Z31Y+GZlqsSFyTu5b9xCqcSR3/U2rnf8NgDek+DIUSgrRvImZyDVxohim7vuakofTJXIjIoiQcVA2MwS3S6m7vs4YU7sldmwgNyOtXdyXQsAddvIrbrKHPqeppwvSSWSIURJsQRSNxOaN1usZFM6vZfzppy+/Dhqs3DdLGCNblvhHx2Vg2KQ0tQmX7rMD1nCHJ4crd4Vxt+T6pdlpRrUDHcDdUboF+jaxOLudwS9QoQOS2nBtCf4VkS6wtZu3G2ZxNQXWYyHwwKtCAN//kxS/wnVNE9VhwmdJWRvtVjUm2oY+nJ0g1p7YCo5XL1SE9qJ1R6+xSJ/GA2hJkChY3ewashgIQcpS5MqAe5sUKHWs4AgCmKTEOhXe0bmnASrNXlMKyyHhtch7z/wViLuN9QH6194QMNp4zEeHo0un2sURYZkrNevRTaEXVPWFmNof7eidUZKwnmsHIrWWwXa25bGbRyDMo8yxQMd15v3D3XjdR4Fvlg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
> v7: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> This series is a spin-off of "v14: zswap compression batching with optimi=
zed
> iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zswap
> compression batching enablers. Resuming work on this series following a g=
ap
> since v14 (January 2026). Please note that my email address and affiliati=
on have
> changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail.c=
om. I
> have retained the original Intel sign-offs on prior patches for historica=
l
> attribution while signing off v7 of this series with my current address.
>
> Prior versions of this series unambiguously demonstrated the latency gain=
s with
> the new batched zswap_store(), that includes both, store batching and com=
press
> batching, through accurate zswap_store() bpftrace measurements and co-rel=
ating
> this with the higher usemem30 workload level metrics such as Sys time and
> Throughput. The bpftrace data also established clearly that store batchin=
g alone
> was not sufficient for the latency gains: compress batching improves late=
ncy due
> to various optimizations such as reduced locking, compact set up of SG li=
sts for
> crypto_acomp_compress() batching API, consolidated/localized error handli=
ng with
> minimal state unwinding, caching of folio's writeback enabled status obta=
ined
> once, upon the first compression error on a large folio, for reuse in sub=
sequent
> batches of the same folio.
>
> The main focus of v7 was to address Sashiko's and Yosry's comments, and s=
tress
> testing to quantify the performance improvements in workload level metric=
s and
> zswap_store() bpftrace latency incrementally, using usemem30 with the Sil=
esia
> dataset [2].
>
> This was done using an Intel Sapphire Rapids bare-metal instance with 48
> physical cores and by running "usemem30", i.e., 30 concurrent usemem proc=
esses,
> each of which allocates 10G for 10 iterations at scale under stringent 2x=
 memory
> over-commit constraints applied via cgroup memory.high.
>
> The environment was set up to minimize performance jitter so we can under=
stand
> the system-level/workload-level advantages of zswap compression batching =
when
> running workloads at scale.
>
> To summarize the main contribution of this patch series: Batching is intr=
oduced
> in zswap_store() of large folios: we carve out a large folio into batches=
 of
> ZSWAP_MAX_BATCH_SIZE (4 pages) for software compressors, and store each
> batch. Moving the fundamental operations that need to be happen to store =
a page
> to now work at the granularity of a batch offers opportunities to optimiz=
e them
> from these perspectives:
>
> 1) Allocate all zswap entries for a batch upfront; do objcg and pool refe=
rence
>    count increments and objcg zswap charging in bulk, for a batch. Compre=
ss 4
>    pages at a time, store 4 pages at a time in the compressed pool.
>
> 2) Hence, we keep the working set for each of these core store functional=
ities
>    to be focused on a batch, thereby minimizing cache evictions and benef=
iting
>    from cache locality.
>
> 3) Along the lines of (1), we obtain the comp_ctx mutex lock once per bat=
ch,
>    compress the batch, store all pages in that batch, and release the loc=
k
>    once.
>
> 4) Any zswap store functionality that works on a batch can potentially be
>    optimized via bulk-processing/parallelized as a next step, to further =
improve
>    performance.
>
> Performance validation methodology:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Validation was done with ZSTD as the zswap compressor, with mm-unstable a=
s of
> 12-12-2026 (Baseline: commit 596355856fa1) and with this patch series.
>
> These settings were used to minimize variation:
>
>  - All cores were fixed to run at 2.4GHz with "performance" scaling gover=
nor.
>  - Turbo boost was disabled.
>  - CPU power-saving C-states restricted with:
>
>      GRUB_CMDLINE_LINUX_DEFAULT=3D"intel_idle.max_cstate=3D1 processor.ma=
x_cstate=3D1"
>
>  After booting into each kernel:
>
>   1) Enable PMD mTHP (only).
>
>   2) Constrain the cgroup's memory.high.
>
>   3) Run 2 warm-up iterations of usemem30. Don't use this data for benchm=
arking
>      since sys time typically skews higher for initial runs.
>
>   4) Next, run 10 benchmarking iterations of usemem30:
>      - Log these high-level metrics: Sys time and individual usemem throu=
ghput.
>
>   5) Benchmark summary data includes Sys time and Throughput components f=
rom the
>      10 iterations of usemem30:
>
>      - Total Samples
>      - Mean Value
>      - Std Deviation
>      - CoV (Variance): Coefficient of variation (relative standard
>        deviation) measures spread relative to the mean rather than
>        statistical variance.
>
>   6) zswap_store() bpftrace latency runs were done separately, so as to n=
ot
>      allow bpftrace overhead to skew workload level metrics
>      (Sys time/Throughput).
>
>      a) bpftrace script aggegrates nsec spent in zswap_store() calls.
>      b) bpftrace script uses lhist windows: Much better accuracy than log=
2 hist:
>
>         PMD folios lhist:
>         /* 10000 us - 25000 us in 15 us steps (1000 buckets) */
>         @zswap_higher_order_folio_store_ns =3D lhist($lat, 10000000, 2500=
0000, 15000);
>
>         Order-0 folios lhist:
>         /* 0 - 500 us in 500 ns steps (1000 buckets) */
>         @zswap_order0_folio_store_ns      =3D lhist($lat, 0, 500000, 500)=
;
>
>  All experiments were run without the zswap shrinker enabled, and with de=
fault
>  vm.swappiness of 60. An LLM was used to help generate the benchmarking a=
nd data
>  processing scripts.
>
>  Validation platform:
>  --------------------
>  Intel Xeon Sapphire Rapids bare-metal instance with:
>  - 48 physical cores
>  - 190G RAM
>  - 200G SWAP disk partition
>
> Performance validation with ZSTD on Intel Sapphire Rapids:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  100% memory over-commit, 2048kB mTHP enabled.
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  Workload: 30 concurrent usemem processes, each allocates 6G, and copies =
the
>  Silesia dataset into the allocated memory:
>
>  The original usemem creates synthetic data, which compresses to one size
>  uniformly, which is not representative of real world workloads. To study=
 how
>  zswap compress batching works in realistic scenarios, benchmarking was d=
one
>  with a locally modified version of usemem that does the following if a
>  --read-silesia option is set: it reads the combined Silesia compression
>  dataset [2], which is ~202.12 MiB. After each of the 30 usemem processes
>  allocates 6G, it fills the allocated bytes with copies of the Silesia da=
taset.
>  Hence, we get realistic data being compressed/swapped out and swapped in=
.
>  This helps to quantify the realistic performance benefit of zswap compre=
ss
>  batching at scale.


Or, can we try something else that's not usemem.

Usemem's access pattern is also highly synthetic and simplistic, not
just its data. It can show worst-case overhead - I use it a fair bit
in my vswap testing - but for optimization I think it's not very
relevant... Sure it improves per-zswap-store operation by 1%. How much
does that matter?

Hmmm maybe some sysbench, kernel build, or sth a bit more realistic?

(I thought I saw kernel build, but I can't seem to find it in this version)=
.

