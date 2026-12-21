Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8F2B606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 20:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bslniP1X
Received: by kanga.kvack.org (Postfix)
	id 798D06B05B0; Mon, 21 Dec 2026 15:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7498B6B05B1; Mon, 21 Dec 2026 15:35:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 637F26B05B2; Mon, 21 Dec 2026 15:35:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3B8306B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:35:40 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 943B6C173E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:35:39 +0000 (UTC)
X-FDA: 85569145998.29.6049F8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id A21BA4000B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:35:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bslniP1X;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797885337;
	b=GK8JpcDEEJGK9yFNhaCCOhIIvRUPdg646dlIs0jJb7vnHDt4ED8xR50wMG+6VAhKlMb/P2
	nj3TnjBZPB98YZzjSzfjziCrTji2awEtAlLwXc3MEioBnWm2XYJ1HFmX6kiLkcNMaywj3Z
	DFOHzQqfVSAsOTmhwpekkodtL3cc3+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797885337;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E2DKDvHTdHxMP7ZgIc9Cj2phKEBqdXDjxsfodY9XPIo=;
	b=A8vMtEWO2P6y6KtHa7sWoFocbQQb0y4pg6pyfxwKQNpVRH6tvV7XkBTwbkuzZXwHNWWdPv
	+Dm1sd7xCeVOES6DIXm+jwcQ5tgtnxZTBgNAR9iCUxzlrUGgh4cjLq0F3CdtjvakC/iLZv
	AcUaHMC/R4ZYuP9hQKIZyxlFxazswT8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bslniP1X;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4480060E1D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:35:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8D61F000D9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885336;
	bh=E2DKDvHTdHxMP7ZgIc9Cj2phKEBqdXDjxsfodY9XPIo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bslniP1XgLIjzgk7Bk4bUfxnv/e1LY9zUFQIM/IxjwZJFPtvVlwsJWC1NxSTJxWbN
	 hdd12y9xCtCdx/ReHYMnr/4+bC0+E6SdTB/wHG+6IH/tWabsDQXDTVoaTfasfuFqal
	 WrPtAwWiDfKUJpU9JWqv99S/vE3qJM3OfqjLAoldxN6vjbMSush5XFS5fH4XY3lf95
	 sbuN9UpGXOyAKCsEeeGlvJAQhn+BXGoOofYfpfMDUPNGFF8yp/ej+o2/PllTJJhh5M
	 d2wT65ynCK2GoUxuKafyVCpNHRS5Pr68BBv1eRtvEe6PX6zFRKC5BR/WEBw8RnmVaB
	 73kyPY2oB/F1Q==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5690bc00e9so29219466b.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:35:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEbGiDaR5ZjW1VgUfoejtJMkb+RrBgYpBve7dooVKSotQHGgFkMEeThjsq+V0KDnE7KHQfud2Uq5g==@kvack.org
X-Gm-Message-State: AB4q+uFUM1whtThTAzU8tU858yP1Yzsn3W0C8uMnBHauwMk2VlYY/Hca
	tl3HEVZhFZyTitOYc8geSkeyZDWyB0cLIu3PKpoATrqyI76qB0OKXRhCNM5oPZY1KHEgBLb7XXK
	Ht+3ydIEQp5YEGpu8hwXsy13HbSLKPWg=
X-Received: by 2002:a17:907:3e0d:b0:c51:a239:835d with SMTP id
 a640c23a62f3a-c599c200ac8mr592154066b.4.1797885334885; Mon, 21 Dec 2026
 12:35:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com>
 <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com>
In-Reply-To: <20261219103917.15356-1-lianux.mm@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 21 Dec 2026 12:35:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
X-Gm-Features: Aa3M54pgYQHnVvGQJVYyHl3XtIIG1sBKnwb4grg2M2i3XQxU7R_GaF60CBEvYJ0
Message-ID: <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Lian Wang <lianux.mm@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: A21BA4000B
X-Rspamd-Server: rspam03
X-Stat-Signature: yrsfh7gsa4ugmsjyqdhytmifhfgs1cuz
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797885337-5543
X-HE-Meta: U2FsdGVkX18Sa1lEg5CabUPFwYL3vTg9jbY/6mrfyLNt2CKS1WI3jACKoHXDzgE65AjTaI5wJ+mm+o5SqhKWsIeqZriAqg8/bfI3qzJ6HvRUSDqB8tcdj2GG7kaO7pDAUL/IGgkE3sV5Ow3pySbl3ycui9pbqz5YMBdws9jGAxQFxcPgrJFBmnPdjf5I8pChajOOmICEZ1ds2L7/rtirOC69/m0S/jTDYRtO+IcKOsghy+ipWku+8MLuFOddFkZBD6Av8G9pgo1RpVsdhfdHTAWTErc8dyWuX5dOQIa/braO9IcHTgimtCzM5qewme9i7q6qHD0YJS6aI73JnOFsWAMqLLxzQNeqYzVsME10F8mGmjJ0VXPRC/VKLsoidI0k0EHjFzidXn6ZGriGmcj85ZEGJaF8TLQc4yaL0j9NEYZtREz8TLUTA9Mjb1i19XM4YzwbE835nPI0I7fweb/4gD65WW9vdn0lyhfCeIL0REozkEl1AlUVEv5CZiLOIO7JwoOuoye/Kfqqi7Qdc9xVQlC7rrELN13RtpKCFdyxueajJndmEXfMLJJd0X14In4P1ylZUOwaN5zdTcERIU7Rh72SXSmizuuz0g5TETZtQOImrG4jPsI6D5GOoJtwk+QuisjxHHV31WpVpI+ybFLOYm1qEt2HY1TnUGMq0N1lDyMW7UXi/PT/5qTWcdZsZhzUYTiZCC/1epmqCkmQ+sIMUdClHRrvGo8SQ7fQJ9NfcjAJPimG6J48SfIST/F/CdVYCtPxly6ELXVrzPyoM0RLVCy3wCqOWlxL5z7Wc7YDPq7aFIeha0UzfZ1lLkJv7iR7RQO3CCQT440PdJMh5tNOllMcGWUerXoKVPldZTNRfT43L7fm666HWZvSNPmdILeuw4l4Lm9nouxKY/eFuUeirx7AHiBTJcbf7PH9DaBh37zwjGejl7kCVwt4+YGA7Sq0evC3H7tSEXq6cAdpJI3
 70qZYlI1
 9qpvhswc1w+orXUhoS54ANoOlEaeaP0iGj4C3n53twQ/ANT7V+OkXO/9Cpt5DuYINndt4kiJVYTbwuOWCOyurjbzylmZRKqNimNhk/jCdf3yioUrs3+2pmptLzlK6jI/UOdsp1F0Wi5DXrub5ZEIHqbweX+E00XtYzgoS8v8pzbS2d/kixDFRWBRsjrjNO5MS6kn5Qzln7ED78x/+KvzZa00sjpUuhlB8qhmfm3AaL8iA32NCGFolv5QCG3d/lXgZkKJCA4EqE9Lm3N4av0TqWud0eiOFzELK5/o2DXRo7ZZMYpljtlzwdGeWp5uVBbJUTt/fKXFu6uAliDbY/OcRLBai0PkioshLNeKSUS8sK0oH4VRkh1/K1HuD7iv943xLEojVoDhuaBKfucq0+bOLMjAhHRsrtD8UOHAFxI938pf6B9FuKDBgMzUfE8MgLpaLTgSh1e7qpMPmrcsnzK0rJqA//70a7VUBPAaf4ntVeoLNegejiYuArF3dNKHl79DFhppdw+y5NRHrbPOEUkAWmd9ZuTQC3wn0it+aXUo9ZPec+OfIeJwkklf/7ZHhTdc5TWi4XdhGYpfU1nigp8xymqoQW4U4IXwbq6VkNSpKtZqzN8Ila/fHBXT44F/Vx7LV3/qL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 2:39=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Sergey, Yosry and Barry,

Hi Lian,

Thanks for the analysis!

>
> On Sat, Dec 19, 2026 at 04:00:22PM +0800, Lian Wang wrote:
> > I haven't measured the CPU cost of sorting yet.
>
> We increased the concurrency of our production workload and
> collected another 30-second trace covering about 2.34 million
> objects across four zram devices. We observed similar patterns
> of interleaved size classes at higher concurrency.
>
> I replayed the size class IDs in userspace to get a rough idea
> of the sorting cost, using the same batch boundaries as before,
> with up to 32 objects per pool within each
> swapcache_free_entries() call.
>
> Compared with merging adjacent frees of the same size class,
> sorting gave the following results, including short batches.
>
>                            Consecutive slots    Gaps allowed
> Extra lock acquisitions saved          1.20%          33.64%
> Extra CPU time per object            1.43 ns        22.46 ns

I don't understand what Gaps allowed means? I thought it meant
batching class->lock acquisitions from non-consecutive slots (i.e. via
sorting), but the previous email has different figures for the sorting
for whether gaps are allowed or not.

>
> With gaps allowed, this works out to about 84 ns of sorting per
> additional lock acquisition avoided.

What is the tradeoff? How much time do we save from avoiding the lock
acquisition? I guess it's more nuanced because contention reduction
has effects across different threads while the sorting is just local.

> One thing I found interesting is that batches with fewer than 32
> objects accounted for about 69% of those additional savings.
>
> The replay only measures the cost of ordering the class IDs. It
> doesn't include handle lookups, locking or freeing the objects.
>
> Based on what we've seen so far, I think batching looks quite
> promising for our workload, especially if we can batch frees
> from the same pool across gaps in slot numbers. What do you
> think?

We were looking for numbers from production workloads. If
sorting+batching is a net positive for most workloads, then we
probably want it?

> I'll start working on a zram prototype based on these findings
> and compare adjacent merging with sorting in the kernel.

You should look at Hongfeng's series:
https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0212@=
gmail.com/

The plan is basically to merge both (and separating the zswap-only
changes). I would coordinate with Hongfeng to make sure the work is
not redundant.

>
> I also have a few other ideas for reducing lock contention that
> I'd be happy to share. I plan to post an RFC with the updated
> code and measurements once I have them.

Looking forward to that.

>
> Thanks for the suggestions and the discussion so far. It's been
> really helpful!
>
> Thanks,
> Lian

