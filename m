Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60F77606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=apache.org header.i=@apache.org header.a=rsa-sha256 header.s=mail header.b=3bJFUxgo
Received: by kanga.kvack.org (Postfix)
	id 26CEE6B05BE; Thu, 17 Dec 2026 12:56:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21BC06B05D4; Thu, 17 Dec 2026 12:56:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10C2C6B05D5; Thu, 17 Dec 2026 12:56:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C6B5A6B05BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:56:31 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 48CB11403F9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:56:31 +0000 (UTC)
X-FDA: 85554229782.06.50FBA15
Received: from mxout2-ec2-ie.apache.org (mxout2-ec2-ie.apache.org [54.194.229.19])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4DB05100010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:56:29 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=apache.org header.s=mail header.b=3bJFUxgo;
	dmarc=pass (policy=quarantine) header.from=apache.org;
	spf=pass (imf05.hostedemail.com: domain of mmuzaf@apache.org designates 54.194.229.19 as permitted sender) smtp.mailfrom=mmuzaf@apache.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797530189;
	b=VuRVLE0MAzgZYmxLkrj7BVadvd9zHql11c21E8A2LPOP4+vzJ4EuS6xHsNr5uvGC4OXPmS
	vq1d9M7f8MVl3NASWwIG/uMqy6fbfDbfiKrgP0GyPGIH/8nQ5dgael1ellmV4UncEuxCcR
	dZwOVpq2Ap7N1UQ4ZlBnNHf7sQHqIaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797530189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XV5Rf/w3TuQsGGPe0k7xInwvOCK8P+QoW96scsuGQUc=;
	b=IceSd4dqv6HsL86CGy1ezaPkRD4t1jTA4WlD/Dc+UKJilX41jOjnq5x8Dz+Gx0eyX2O02o
	Gg/4fXZFPSFeBbMDSXm8RpUoV/LwuDeNaTeWrgx4Bkey+FWGeVrI623AFHcQ2Vp2VIOKEY
	zyRRT7cTOnv0cfaC+KyjSeJt1qAVnIA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=apache.org header.s=mail header.b=3bJFUxgo;
	dmarc=pass (policy=quarantine) header.from=apache.org;
	spf=pass (imf05.hostedemail.com: domain of mmuzaf@apache.org designates 54.194.229.19 as permitted sender) smtp.mailfrom=mmuzaf@apache.org
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=apache.org; s=mail;
	t=1797530138; bh=XV5Rf/w3TuQsGGPe0k7xInwvOCK8P+QoW96scsuGQUc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:To:Cc:
	 Content-Type:Content-Transfer-Encoding:From:List-Unsubscribe;
	b=3bJFUxgo5aaMxhSnVQsdfS1FF3ezQ3WpCtJynOsy1+NDvg8eqGJzv+0E69NSwER6u
	 RpXvIJRSsRDT5L7PnyPLHcSBIiX73DzaASL3Ayxao+cnAouTcEDPzXuFjtEOdoulr2
	 s2S7Ob/ZsBbfd/t2OUS4oy3AKqJto7vHYzn2x2e1tahXnYVQiJY/O/WAZz0ZHTyZHK
	 9UVbS6r3GfXtnhNwKbwfMVV00X6aBnu5e3SfoX4G9irNvAfu9P+7t2iOZXsAOYlkNu
	 ntUpUE5gy+L75Gl03/fOcVcvWtupWB+TnHwI4ja4t+jEb4VqIUE1fqguEXx/Qg8Css
	 j/KKGykEDdU8A==
Received: from mail.apache.org (mailgw-he-de.apache.org [116.203.246.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mxout2-ec2-ie.apache.org (ASF Mail Server at mxout2-ec2-ie.apache.org) with ESMTPS id 818CC8FFF9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:55:38 +0000 (UTC)
Received: (qmail 1940105 invoked by uid 116); 17 Dec 2026 17:55:38 -0000
Received: from ec2-18-157-209-77.eu-central-1.compute.amazonaws.com (HELO mailrelay2-ec2-de.apache.org) (18.157.209.77)
 by apache.org (qpsmtpd/0.94) with ESMTP; Thu, 17 Dec 2026 17:55:38 +0000
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	by mailrelay2-ec2-de.apache.org (ASF Mail Server at mailrelay2-ec2-de.apache.org) with ESMTPSA id 0CE984038F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:55:38 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b315dd057bso6811067b3.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:55:37 -0800 (PST)
X-Gm-Message-State: AB4q+uHKN8QoshHRQbogroP0ebW0V2MztMI7kq/I0RkmYTx6Pup4bp0c
	LhGiYA0n5ALJl84iT/fbC1/M5+WgaOCDS50dLt55kC5Wu8TC7gy7gCcybp/ygyRHenGfEGuAPeX
	uNL7dTuD/AZ0FrAfpZeDTlucj1138lHs=
X-Received: by 2002:a05:690c:60c6:b0:8b7:ca90:24d9 with SMTP id
 00721157ae682-8b7d89ec8b4mr11608907b3.34.1797530136883; Thu, 17 Dec 2026
 09:55:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101160427.85701-1-maxmuzaf@gmail.com> <179502478384.194898.8139869410612997037.streamfolio@tychen.cc>
 <av3vMMhFbiaop7zA@KASONG-MC4> <20261119082441.196139-1-hi@tychen.cc>
 <20261121205953.30737-1-maxmuzaf@gmail.com> <CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com>
In-Reply-To: <CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com>
From: Maxim Muzafarov <mmuzaf@apache.org>
Date: Thu, 17 Dec 2026 18:55:25 +0100
X-Gmail-Original-Message-ID: <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
X-Gm-Features: Aa3M54pYFnY2LZGKHLDVV3ozvX6jNjG5WHYT54lDUpBOFCpNX_mAWgtN9UopkWw
Message-ID: <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/1] mm/mglru: MADV_RANDOM page cache never ages and
 thrashes the oldest generation
To: Kairui Song <ryncsn@gmail.com>
Cc: linux-mm@kvack.org, Tianyi Chen <hi@tychen.cc>, 
	Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: uadph791ydzdszdbhagm8t3gms946ync
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4DB05100010
X-HE-Tag: 1797530189-690093
X-HE-Meta: U2FsdGVkX1/YqerBirAd8MZuJFwPwLjiHODC46cRN8B+581X1ShLx2mTSax7yNqgTRH51s50X1qJvtkTBUcy91GVT2nohi9g09yK1Ufm4QemrrfjWdPSTXRG7XDTnv3Gr1ql4KPZj2+00nuiay9N/0hw3x2YNcS/DL6WV707kRAYU5SlNEQPfJJhU/l4D4tlCmmUdqjExH/nacWas1996kgA5OGH84aPjlvTD1wTPpmvlAHQREoai6c/N40ssmOCK+TDvY4LATHHrCLj2klC2+E/j3ExEGcJtCaSZUXaaHgX8MYwKpwjxUZiGgcVjhMGSwdNIsR8woHWQidgJ1sDsuSnhhB5IEfl/yF5SQtB7aL5j4/tjz2tsO7PJNb6PkaFINgC5A+CBZ4uPxE6zq81QBitZTU/cK1nDnT1V4W4kq29nSNgKHjyrj6rHmQAkpAqnIwzDDgtOSE11cVNvVij0XSf+CXSBHvm7kyjl+A2y5P4vJAZboLBJk18kFJBNrqzo7v0295/JCJZ3QH1/UZNNVVf4QeDgYZrXK+uBVGU6Wyhlph4fB04LUbYRDQk6bbdxtm6mAKGpPrAgL/PAqPUX89Ue0BXlIlDYdcAqmblS0z62ktbMBRyWQX5LcqHaheXB+UU/RCEOsh1PhqftXttaTJPNNLWwgbJqh4K4a/V0irMKm0tPZBVaBV/sMMxnDMuqT41ihqArIDXcdR+gOMOoC2pq2k9a/rLV72xJUieVEUweQXGk9B5SKwORV2OahOw+ZoEZ8YTrFmHlb+pb77VlmcuQNo+/N8UqtOm6Vt8gP8G2V9WggYlEK6SVB7lh7e1XN8L20XsFq0LfsuePGwsDqefV40wRl6+8WJaL7prTVjh7tVHmyafx+AgB5Lh+0196vX1tIK0884RZj9k2mKTHZu1AEL/W0t0KUc4uYjlikVpvo/e5t05wEfVVtUdprEQ5mkz1M9GHvnR/FAjwDG
 owW6RlH+
 hGbQvCsJFzIXbmXUEtXtIEeL8RV76hDSM8DOVkSF5VntsYEVoLxOceHVVZ0Cso96KlDPFdUfGSI54ATdO2JTWkTLngDZPEuUjlOmdKw1VW5+rOIq4KWvI2hcBls1fsdU/u+kSFPO+OnV8IEdtsdg1tGIaGhuJe8ufX1MV6/7NoXdO39ZkFGQx37n5FVz75OV7+WjGsA/7kc50aYx+F+23CpLPSIHVS83h9QSIkZh5g4bvNC1PMYJ6Ji7putEWokm76bixxfZp+5egSDfWABXN+xdZTW4Pxf1FasOUfu0rwJzS1OrovgOPuSTgoJbjRmoGBWIu8eSxNpriFkcaAjsAptAZ+GzqhCWnBzq5bSzinXqW/Kcp9IHC8nPBOeT/2XEI0X7PpUMEy1BgLqr9mQvx9gRxsHJXuE47tXWfqriXc0hNjR/5YGBDwZHsVTq/n3PApn0NO7+izxdpg6ggFqTdBh+P80L2UbJPBwePicd5XjrugakyJzhaRO7tIcxw0pxmPDUyLyerZaUPya0Kr8d+PA5qTD3CHWQE9MZkkrChTE2sCElV33Djgnn1Kf97Cg/9OYhkGGAxtCTsUXPe/tEKhzSB1wBF+uF/2Ce7TNqxZXR/WhdMN5/IkgMJWY2YD8fuTKSmh/HD61S0V7rJXFKtQO/5sQ+2aGl0X+HV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

Now that MGLRU-FG has been merged into mm-stable, I'd like to continue
investigating the refault distance approach and play with possible
workloads.

As all three promotion thresholds you tested resolve the regression in
my reproducer:

distance < tail
distance < total / 2
distance < total / 4

I'd like to find workloads that can distinguish between them and
better understand the trade-offs. Do you have an experimental RD patch
or branch on top of the latest FG that you could share? The version
you used for these experiments would be sufficient.

I'd also like to look at cases where the refault distance exceeds the
tail size and the workload falls back to MRU-like behaviour.

Thanks,
Maxim Muzafarov


On Fri, 27 Nov 2026 at 03:55, Kairui Song <ryncsn@gmail.com> wrote:
>
> On Sun, Nov 22, 2026 at 5:00=E2=80=AFAM Maxim Muzafarov <maxmuzaf@gmail.c=
om> wrote:
> >
> > Hi Tianyi, Kairui,
> >
> > Sorry for the late reply. There was a lot of new information for me
> > to digest.
> >
> > I've checked the reproducer you provided. It tests a slightly
> > different scenario from the one I mentioned in my first email.
> > However, I managed to adapt it [1] to my case and tested everything
> > with the same setup (x86-64 VM), and I also reproduced your results.
> >
> > The key difference [1] is that I added two new knobs:
> > - SCAN_PASSES (default 1, your value), how many times each scan page
> >   is touched
> > - SCAN_MB (default 96, your value), the cold scan size in MiB
> >
> > This is important because 300 MiB scan forces reclaim to reach the
> > pages during the first pass, which clears their accessed bits and
> > evicts some of them. The second pass then gives the scan pages a
> > second visible access. The reproducer from my first email also reads
> > the cold data twice (--loops=3D2).
> >
> > So the idea is to get the cold data promoted to newer generations
> > and watch whether the workload recovers while the oldest generation
> > is thrashing.
> >
> > With a 300 MiB scan and 2 passes, neither MGLRU nor MGLRU-FG5 can
> > recover. FG5 handles the 96 MiB scans and the 300 MiB single pass
> > scan.
> >
> > The Patch
> > ---------
> >
> > Kairui,
>
> Hi Maxim, thanks for looking into this.
>
> I reproduced your cases on latest FG (7.4.0-rc3, 1 GiB
> memcg, x86-64). Base FG fails 4/5 seeds: early p50 280-344 ms,
> late p50 364-375 ms, .vec 9-19 MiB, scan 288 MiB resident.
>
> Refautl ditance below seems fix the problem just fine as we
> expected.
>
> >
> > On Mon, Nov 02, 2026 at 02:02:33AM +0800, Kairui Song wrote:
> > > This code snip:
> > > + /* Set refault as active. */
> > > + if (distance < total / 2) {
> > > + folio_set_active(folio);
> > [...]
> > > That way, even a random folio will be put to the head directly instea=
d
> > > of keep thrasing on tail. And placing on head or newer gen will
> > > trigger aging.
> >
> > As I understand it, the refault distance series will break this loop
> > on tail. However, will the loop survive when the hot random set
> > is much bigger than half of memory? E.g. when its refault
> > distances exceed total / 2 and refaults land in the oldest
> > generation again? Should we in this case use the aging logic from
> > this patch as a fallback?
>
> Yes, that's expected when the hot random set is much larger than memory:
> `distance >=3D tail` keeps part of it in the oldest generation, and that =
is
> intentional (MRU-like). It's not part of your case, but it is a real futu=
re
> case.
>
> > Anyway I'd be happy to test the refault distance implementation as
> > part of this work when it's ready.
> >
> > I also rebased the patch onto mm-new (25fee5b1762b) [2] and on top
> > of the MGLRU-FG5 branch [3]. The patch applies unchanged to both.
> >
> > Please, let me know if I need to send v2 of the patch to this thread.
>
> Let's wait a bit: the per-generation counter could trigger unnecessary ag=
ing.
> If the active working set is well protected in the newer generations,
> constant eviction of rarely used folios should not trigger aging; otherwi=
se
> it may push the working set out of memory and cause a regression.
>
> > The full results are in the gist [5].
>
> Thanks! I also tested the refault distance design below, and it looks goo=
d:
>
>     distance =3D lru_distance(lruvec, token, LRU_GEN_EVICT_BITS,
>                 lru_gen_bucket_order[type]);
>     tail =3D lru_gen_tail_size(lruvec, type);    /* oldest MIN_NR_GENS */
>
>     if (distance < tail) {
>         /* It would still be resident if it had been kept. */
>         folio_set_active(folio);
>         __folio_set_lru_refs(folio, min(refs, LRU_REFS_PROTECTED));
>     }
>
> I also swept the promotion threshold: tail, total/2, and total/4 all fix
> this case; gating on refs does not (refs are 0 for MADV_RANDOM).
>
> Results (300 MiB / 2 passes, 1 GiB memcg; base/RD 5 seeds, aging patch 2)=
:
>
>                           early p50    late p50    .vec late
> Base FG                   280-344 ms   364-375 ms  9-19 MiB
> FG + RD                   5.1-5.4 ms   2.7-2.9 ms  117.2 MiB
> Your patch                7-51 ms      2.9-4.3 ms  117.2 MiB
>
> And your tests covered the other parts too, so I think FG + RD is the rig=
ht
> approach. I'll keep this case covered and Cc you on update.

