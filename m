Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43E56606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLi52uIs
Received: by kanga.kvack.org (Postfix)
	id 6FF846B05C0; Tue, 15 Dec 2026 14:24:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 689056B05C1; Tue, 15 Dec 2026 14:24:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C67D6B05C2; Tue, 15 Dec 2026 14:24:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 445436B05C0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:46 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EA8661C18C7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:45 +0000 (UTC)
X-FDA: 85547194530.03.C9A1687
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 1C8F8120017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:43 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WLi52uIs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362684;
	b=iGyGwZWMT/6m2G0HABBkWYnqwZvZWF3hOBWCg/joqomFjKqYi32bwX8axAlwc0mQL4OLEe
	EdoiriLX4+7nSSAiE4+1fMGqaNkBoh0QkFM/X6vnHMmtV6e6E7z5z018qjIjDpLtu2WxXZ
	N1rT4SD8FdkWofA5aIy9j1S4QMPHJ0w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Ii1ohZ3jh6dFCpuxyEs39HIpJN7ndr+mhfsywEoOlg=;
	b=0yr8dJHVq/WGH61HZgkvojtRtOgXX8VO87mUZUwIaLgJcrBZEzoh5+hX0K5r+xpbhbIEHn
	CZxnH0e0GBkwfG187AIEV9+YtgubbnpVnRH924qSdEdUYFi89bKs0d/4GEEBaG41Hi/8no
	e3Eli3lnlxLEIhtWAq12NrbliYra408=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WLi52uIs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF01161342
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6688B1F01566
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362683;
	bh=+Ii1ohZ3jh6dFCpuxyEs39HIpJN7ndr+mhfsywEoOlg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WLi52uIstU9XWL6SPIyE8x3MaYyyyOiMbMECLrS5JJAO2l07azla9Zp3+BX5aoiLP
	 g9BZyVhqotXr1Dyp5plZ2aD2TgcC2+mdy4JtxWjrUWnhtO/8l2bdv4MXd5shk9BMT7
	 DIqmwUJlVzVbCsAxCfY28rsxFXEY1jK01exdDGif80mqB10oPSWyzd6C5YgGhCg09U
	 EK8bEXdqfiCZ6dQfVhsqZZVuSBiILarr1EC/SXyruqt5GxftvF9kzWm88NFoy1zAKR
	 kP5OdFRjjezg9+zxI3DK0236+MXIJcWPOsBvPxvRYNax+BdI9mOkAphx9lbJS0lfl+
	 XnU2Xn8x5Rc1Q==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a192844so200646166b.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:24:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFjEMiyk5moVX0Z7ygR/YmsAl7T9A4COkqM7Thb9q72l3/hAIoVYl2dG9jXEDRX8xlidRvJitZDBw==@kvack.org
X-Gm-Message-State: AB4q+uGWII8A4vCcVbNjBgfR3cfnVLtaySVUzTjydfxO5w1EfpvQ3/Nw
	H2QF91L5iGghJr8wbuv+bQxsOyhKwZeZUrsXL4TnsJT692yY2u+CqHsHrNEnO5aFA94e2Fha5Xo
	KYTKWfxpU4iDnj1ym5VMrCailA3XbDL0=
X-Received: by 2002:a17:907:c641:10b0:c55:c939:6ddf with SMTP id
 a640c23a62f3a-c566e7588c5mr40865166b.40.1797362682387; Tue, 15 Dec 2026
 11:24:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com>
 <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com>
 <awXr6iHBR54wBB05@google.com> <179732683649.64448.17440753114125554794@gmail.com>
In-Reply-To: <179732683649.64448.17440753114125554794@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 11:24:29 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
X-Gm-Features: Aa3M54oYZDo9CSl4BD5azqCThsc1l-RqQFaznKOjr5Gji1Zbg51UqPzGYAiIvrg
Message-ID: <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
To: Lian Wang <lianux.mm@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 985r9qdg37rz81nqor5ka6w6b1yqt15p
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1C8F8120017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797362683-336267
X-HE-Meta: U2FsdGVkX19b5j8D2SihtKDproA0qzYgbpjSisvU4rYbPs5isRcNWLSVUCBPSawvuvP2VFAte5lIDpRdCuvg7u0WV0QnlXIFkVmxhe7uAqTO4qzGbgmkpjb8tms/WRHkigGyUev115KJHtnJ1BfKqwJ1vrUPp3hUHbwy7hz9VKbHKSSLtKHaJ7LwKCccTqyjiIA+T+nAjxiyCLEs6qbMnsvK2tneXdC7WamT4xSxouhXgtRbzGWZdLJJwQGy/weSetkGCAp0ZUAEKWSQmQKboZz9RZgchu+jI22rLtIDYleCEBYumsT8A+riJrMD5lfXGkQJLU2umdW/rb/vzaE9zAO7c1rOaZoMpQeaKPIcYhDnDUl0/e4C2r3XAkX2MpZpozoi7X3THJ+qiyWxVXpicaTarIuWex46QNqsel9GeKFO8WmnCsf5AHAzB4M0ghqFTD6KKrigxQhsDtgUr2ethFBFg9Ax098ERMTcmvoWEKuTTTDKGpRHRgmy7vlAHogjwGx4yjtEmz9MoAatqDMI979Zdqpj1stYsqfTopY76KuHzLNCJuwbVVrVxNNaxRfmvv8ypTnNS+psqeiTw/5woJwcYSh+0cQF3w/mZVlD6xgxflm4o2dc8uPqv7ilPKE7b/PEKduNtPF6t5Fz+QsEkbadajuGFieb8vWULiK4Sn553GQomHfgduti/dbkCNuYLLBRgvKLLS3Fezq9l8MsniXtZ6/SM3e79ohV545CahXHIuCKS2nwt06rzCLudbR89nXS7RUM+Rl6OuEuRqm1+YaqtFZM5aLz6HfwzCWdd/dxqRBfUZ18GPxM3YAM6jR3oXWaquTwUrA6uhnYqT7IA9x31YyBGEa72I14rfeDlJACW76tqULINOqt1RF42ztt9rfs2yciRhYH/CtqqM0nPhU2UBZfMzcL8t8FMf8MfF3zUEk5dmoABvAuzPqXhjR1tDcsFrCbYuaprqzdE3W
 LncCaYxP
 pQ5QnqucO2K4gMgWIPAXwZ7ipYqe6ZQgWw9HwD3pQGnNJ07m5YOz4rl+/Fi8ADNR42wMHNRfg3Om1x7T6mQAxeR0VGFiJDoVVKB87iq5KLXkDsloyN0Kf3yzA5WCBAnV0u2MXV/Nk7gJ7Et1R79vPqpXmxO1TzyH0w7TNv4q0jb+8uBpmS1n6hULXsnb/pxl36hVZqK5glLBe+f6O8PLzOKtnXk+rPpfU2kqRdF9GruE+oo2rOefLhvJ84oFYqhGb+RTV4gziCWBMWpzvAOHzynPZvXtCv80ze5lsSt469B2gW7JdMLuFNv1UJUkw7aPO1EqwhQKtRcxV4bKkK2DDSbD5QMhPJ8sD+uTOgAq7798iw08U36HZCEJM9ieLygB1J9EAhDkSFF8jOfnnb44GNAc4hfXJrg4uXAwYhwaenhaJR4pd8ZVVW8dgbUQKc23hv/q55enV48/vHE1U/SB3fvVZ95LI1B7DJikg+ECPDLleU7fQHRL8G5FXkulbj3Zdm2JcLYt3sX4VFgehkWkk8NUdcHRayXje95HKAcaH4apKJdAaeA/mStaUm/JPNFQYEG5edkJ1WIo4XmwJMZMjd3m5eRIoBeF8hwS4lSv8VHURoKyDnbWs+89p64m9UPQCv46oMU4hfEzryH8ey3G/X3jpdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 1:28=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Yosry,
>
> On Tue, Nov 24, 2026 at 08:29:33PM +0000, Yosry Ahmed wrote:
> > [...] I confirmed this by a hacky patch to shard the class lock
> > into 32 locks, which caused the same usemem improvements [...]
>
> I saw a similar bottleneck in zsmalloc with a single zram device.
> What stood out was how much the page contents mattered. Depending on
> the workload, many workers could end up contending for the same
> class->lock during reclaim or when faulting pages back in.
>
> In one controlled test with zstd and 32 memcgs, most objects landed
> in the 288-byte class. Splitting that class four ways roughly doubled
> refault throughput. Splitting the 32-byte class instead had little
> effect. With a mix of object sizes, the gains were much less
> consistent.
>
> Sandboxes running similar workloads on a shared zram device might
> also put most of the pressure on one class lock. I haven't verified
> that in production yet.

It would be interesting to see how real data from production workloads
is disturbed across classes.

FWIW, I have an RFC series that batches zsmalloc class->lock on the
freeing path, it won't help refaults but it is attacking the
class->lock from a different angle.

>
> I've also been working on the swap queue series with guidance from
> Kairui Song and Chris Li. In my tests with the series, spreading
> swap writes across four zram devices reduced lock contention and
> improved reclaim throughput. Within each pool, though, a single hot
> class can still become a bottleneck.

I am honestly not a fan of alleviating kernel lock contention in
userspace. Userspace cannot control things like fragmentation among
the different devices here for example. I think lock contention should
be addressed in the kernel.

> For the single-device case, I'm exploring selective sharding. The
> idea is to measure contention per size class, leave lightly contended
> classes alone, and choose the number of shards for each hot class
> based on how much contention we see. That could improve throughput
> while keeping metadata overhead down and limiting the number of
> partially filled zspages.

Do you mean collect the data statically, or dynamically shard classes
at runtime? I assume the latter and that sounds interesting, and
eliminate the need to batch class->lock critical sections as I have
done in the RFC. However, sharding classes like that will often come
with fragmentation so we need to take that into consideration. Could
be the case that it's not a concern in practice.

> I'm still working on an RFC and would appreciate feedback on whether
> this seems like a reasonable trade-off.

Sergey would provide better feedback for sure, but I think generally
there is a theme of class->lock contention in zsmalloc and I think we
need to find an approach to address it in the kernel. I would honestly
start by looking into the current locking schemes and if they can be
changed or optimized to get similar results without sharding. But it
could very well be the case that sharding is the way to go here.

