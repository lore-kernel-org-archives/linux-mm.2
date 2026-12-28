Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56DCD606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 17:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ife7IDpK
Received: by kanga.kvack.org (Postfix)
	id 206676B00EF; Mon, 28 Dec 2026 12:20:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B78C6B05B0; Mon, 28 Dec 2026 12:20:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A5FA6B05B2; Mon, 28 Dec 2026 12:20:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D3D8D6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:20:37 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 446271C3DE6
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:20:37 +0000 (UTC)
X-FDA: 85594056114.20.9226293
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 50E56C0017
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:20:35 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ife7IDpK;
	spf=pass (imf10.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798478435;
	b=ZR/YI24Maf4DDbwhSbqn3YBsZ/TBDEYI6pCvmAAMCIUh6kS+Lr+93EUHTWz5Ic55pLyBD1
	rT8lyBdN1je5KEVOWOWiaB4AmjUy+27eMdvmq1JUhkxpWEflZwAjiKi2ojcOcB6fB9Whab
	PtHpidb04rczqu6ZmI9fJ4X1kCo6yrc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798478435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jkW/d1ITWPCr+lyhWGggvah7HmUfjOrjGW9/mwMByAY=;
	b=Fha8gvFaKoo3n+C6sC+x8N92JyuNYjv7Xq6S0tenmGv8uxpHUG3LCALMGA2zPVqXtwuWIS
	2x+9cIxJWo3kksgism2GsRSBCu7ZtauycV9uSFldBJAq/Vh/zkEE8eKo0csGzXoG3kAJV4
	lrzEE2C4fRmNRpwafzJ6C2UsDkLC9xs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ife7IDpK;
	spf=pass (imf10.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA79D61339
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:20:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90F121F000E4
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478433;
	bh=jkW/d1ITWPCr+lyhWGggvah7HmUfjOrjGW9/mwMByAY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ife7IDpKZLxUjYAzFZEDKxmbvfxAg2ju8HOFBEKIvarjBLgfKXeKm2WWIeHYjPuN3
	 nkMg8vzAQ6fMwaaq7rbnn2Dz6nr6UTNo6FLTkR9Hb+GG0KCGH5Oyo3Tam9tYOE1wV3
	 KXRgLUdrj04MQKeeL9S/LwcaxKrK89tZiutjOLC1UD78GL56DOIrico0kAfXeD0dQM
	 W7JqwOvTfO60m5MF0kdplgZg4vCuhZ6qL9yGzuarCx72dCS9hqkW+HfaRI8E+Ul0W2
	 ZDTF4/bCLY93XBe5htQBNzluOPJdp3xMdWzX3O2tlhMRL+soVVZhJekdnLFLOVcomY
	 FbaY+6TBMZZYA==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso5383320a12.2
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 09:20:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF9KiNx80ki/Vcrx70BTL254ajzvHwMNn5Ar3dSPkhllsiw624nTrhZlZkYrWuEJ/zzCiRqrYHCwQ==@kvack.org
X-Gm-Message-State: AB4q+uGrgyvOlIPjE6UmLJaUb5a8K2PMVOC3pku1lugBwaFSMjkDTuqU
	GiW5eKZZ/Gutsz2hrwAc1yj22h4bGu9TAecK5xSCcYQS43NOjC4nCxeSNyl19ZrEyO+jYt9fTkb
	rUfoA59dVgGKPUscVfxbxA7qYuc3DBEU=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id
 a640c23a62f3a-c59ea7ffca3mr1214555366b.13.1798478432461; Mon, 28 Dec 2026
 09:20:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com> <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 28 Dec 2026 09:20:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNtXnVJoXU_42NxOX2RRu30z5AiRwDCvWB77Os-h0_aqQ@mail.gmail.com>
X-Gm-Features: Aa3M54oxZE9rPpNMRvBrzGPGkMyUj5rdGrM0e6tKI1Z0g7vkTB1yEe0TPCO7_r0
Message-ID: <CAO9r8zNtXnVJoXU_42NxOX2RRu30z5AiRwDCvWB77Os-h0_aqQ@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Chris Li <chrisl@google.com>, 
	Kairui Song <kasong@tencent.com>, Lian Wang <lianux.mm@gmail.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: f4hcrtg9kty4i11bh3ykk3dt5q85e164
X-Rspam-User:
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 50E56C0017
X-Rspamd-Server: rspam01
X-HE-Tag: 1798478435-642960
X-HE-Meta: U2FsdGVkX1/IKTdztEGXaEKauMkoXeZMy8vx2kykQLM1JEZGhj3B4RhG2YssFuP2PWZknqsZQfnDM+XMCB3EbDQQlVdKouteUKAG4pY8eB5inZF0sPBMUyv8pmoLbXFtM5fnmkO8cOzaeeevrVyoo6miF8khR9ExyCSNbrQXyFLkvvlCWFLxmyIcZKo4xW+pJR1eiwHV/8ZEinz2OD5M+4+dstZsbZ1ToKAf+d0wRQIkBCwnziNo3bVOg0n8yiF6yGw+MCBDc6UltpyeqrW2z9Scu3Z/EVct19PNYZ1S5PcJDFB/s8mJAnvO7QrGDGJ8rKZhLAzuMEmt21SmCFDOh78zXgML9Kb82le+ij/iJliNvNz9HVPm7Gz6T+bb7DjH71Kb/s2qk3tmcgPQRSADlLdxZbaimhVKbboiImjP4/3MVVIgPdqYx4qOOslqz5tsvrIoqa5BFuPvowYyIWJyFvJRDV6+DRiox21hjR6df+VPI1qJhlB2RlmhwIhdIQTLO+wLwv9AP/TT7sGpNpNLUFx4uoJ4KQrQFjd9af8F9sGvQMENbQw+iFwcUm4IQ16Ik1Cbl8t2JlQ73YstsRZB/rndPJamxhIAJWaMfPcPYbj3b4XpcSYcyUeQh8U5IZAn5tp6zqgAz0xnWlOMFDXPgermWZvuZhSoaPfeVK2CF72lQonq99gsEJF1OWQl65pjz2b0d9iAcDiDCOgm1x6CXfkC7m2Eb/ma1gOgqBd/gLpLpgJNvnYLJYWurGBAkIpDMy9oMAU4XVSQnyp5RaVt2DiRg5A0JRzepZakrdG5uoH5YeWQyoJa0ZfC46MTiav655eZ2/7Z5UuDHDRfBQTE2mT7yOfRUYOfH+WwUhWNw9LwyzcEYT/bZu+cbzk6BbFW+CAr7brBwC5BaAQ9K5XEv5jtZlMW5AZpG5yODzvGbFpeVxTodddUk67zhG3tK6Hwq0vixm6VgpzJwfNj0Hc
 ssSbJy4+
 seqWwgXWQ+3O2lyr0TxYwX/WQGfAc02TQS6BkKfZAGAo38uM2HKcCvoCwYSVdVAvOOiSLUGPLSfcWOVfMoW9779hHy7A7kHHEDkDTIEIhxUuMC7RVujCoW/Hy3+mLBE4lD0lP0TDB4LATHnbzIbJEuuNLmu081Pkv5W6kJZeR0Xu3jBjTQCSWKqhTtMKNH3hRI2pZ0UaMe/kQUIawzx9wpq86b1PFGShgPZhH1KxOyzWabkac7PBnQhtI2Woe3R18Fe200ktjpVl4+Ag5HIcau2+SW7cMr8S0XL0wlGCGxl3fw968yv0p3/T5zI7voWyEb8O2NbqhjA5Y0wyFh/1Xnuz/rOdd6lsx3PEtQ6v5cFlDu5T2v6hib//slVW23ZV3GNYWZh60TKlwXV5usY5mtVhQoZ8KpzFAv4BI+Rv+tpeTSjh+WBrl553M83SeJ3pSGOi+9rmDkzBR9qBfRtEKFgpV/Ol5uKh4zLhWdS1a/MR3sW0Ur2mGVKIkqkNMDpePT1Mu8HMNMBoWdUs/CoScJLbpkTTx9C2sesxgzXECVkPmegR9eXZ/7LpwYYp9KBTAAJT9RsLmsJI2ISLbBraQc1VlpD3lRJnKvfcxzsZkzvRukyNIdXpDOsR4Qsf+SCww8Sgu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 5:37=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> Hi Yosry, Barry, Sergey, Lian,
>
> Sorry for the late reply.
>
> The test uses 662.35 MiB of anonymous pages captured from Douyin (the
> Chinese version of TikTok, a real-world workload). It copies them into a
> fresh anonymous mapping, calls MADV_PAGEOUT, and measures munmap(). The t=
est
> program is:
[..]

> The kernel patch combines these two series:
>
>   [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
>   https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0=
212@gmail.com/
>
>   [RFC PATCH 00/10] mm: zswap: batch entry freeing
>   https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.=
org/
>
> Only after combining the two series can zram call zs_free() with multiple
> handles.
>
> The baseline reverts Yosry patch 9. The comparison retains patch 9. Tests
> run on RK3588 with 16 KiB, 64 KiB, or 2 MiB mTHP.
>
> Test results:
>
>   16 KiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1     132.563 ms   144.425 ms    0.918x
>      2     166.806 ms   178.430 ms    0.935x
>      3     201.675 ms   210.344 ms    0.959x
>      4     230.460 ms   244.270 ms    0.943x
>
>   16 KiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      51.749 ms    56.273 ms    0.920x
>      2      67.671 ms    71.372 ms    0.948x
>      3      76.370 ms    77.853 ms    0.981x
>      4      86.570 ms    89.550 ms    0.967x
>
>   64 KiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1      93.516 ms   108.696 ms    0.860x
>      2     128.179 ms   143.041 ms    0.896x
>      3     162.247 ms   177.160 ms    0.916x
>      4     193.361 ms   204.946 ms    0.943x
>
>   64 KiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      39.240 ms    45.066 ms    0.871x
>      2      52.877 ms    58.139 ms    0.909x
>      3      61.929 ms    66.584 ms    0.930x
>      4      75.471 ms    81.044 ms    0.931x
>
>   2 MiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1      79.622 ms    97.110 ms    0.820x
>      2     108.788 ms   124.620 ms    0.873x
>      3     142.355 ms   158.969 ms    0.895x
>      4     169.331 ms   186.760 ms    0.907x
>
>   2 MiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      34.751 ms    41.953 ms    0.828x
>      2      46.205 ms    51.839 ms    0.891x
>      3      55.735 ms    62.377 ms    0.894x
>      4      66.787 ms    73.708 ms    0.906x
>
>
> Class group distribution before and after sorting:
>
>   16 KiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.66%       83.62%
>         2           7.33%       10.91%
>        3-4          4.00%        5.46%
>        5-8          0.00%        0.00%
>       9-16          0.00%        0.00%
>       17-32         0.00%        0.00%
>
>   64 KiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.51%       70.43%
>         2           8.05%       16.63%
>        3-4          2.13%        8.48%
>        5-8          0.76%        2.98%
>       9-16          0.56%        1.48%
>       17-32         0.00%        0.00%
>
>   2 MiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.50%       63.14%
>         2           8.14%       18.48%
>        3-4          2.14%       11.01%
>        5-8          0.70%        4.88%
>       9-16          0.35%        1.70%
>       17-32         0.17%        0.79%
>
> After sorting, over 81% of class groups contain only one or two objects.
> The results above show that the sorting cost exceeds the class lock reduc=
tion
> for this workload.
>
> Leaving patch 9 out of the combined series for now may therefore be
> preferable.

That makes sense to me. We can always revisit later as needed. Just a
note, if you drop patch 9 I believe we can also drop 4-7 as they are
just prep for patch 9. So basically you'll be just taking patch 8 (and
possibly 10, depends on the ordering) out of my series, right?

