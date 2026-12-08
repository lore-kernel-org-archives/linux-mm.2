Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89782606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOwBB2jd
Received: by kanga.kvack.org (Postfix)
	id AA7DA6B00EF; Tue,  8 Dec 2026 15:05:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7E8A6B05B0; Tue,  8 Dec 2026 15:05:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BBBF6B05B1; Tue,  8 Dec 2026 15:05:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 66B676B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:05:06 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A7DEEA01F5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:05:05 +0000 (UTC)
X-FDA: 85521894570.10.533E51D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9CA8B40002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:05:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nOwBB2jd;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796760303;
	b=qFI56DZhURXGvQ651vrc0tt4/reXk43wOfB2scl6udgNLJH5GX8do5vByJ/dE91otSJREp
	C2QmUJ0Lml4/2T77t5S8GC+2TTh/IIUPVPDyUcckQQB9IrmWJXZKU7I03OPZNWNWRYXxsh
	i5RFYSoWF8q+7n8qVV1N3z59DIgZd+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796760303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qOcfcgEVEDHCUDVrQaehrTWFRHOYiWBiybIq8RA1Fow=;
	b=yT1GZ8hzZ+wcSKPBLHbSLr7j5ad9Hv0GBoUJ/qbSzByRi1ragWeQeUd9zP+O89PIitU152
	+qxoVn3cLmYoV7Td87pWFv7kR4Q0NlsHw4eaio6c4S+5O7F84H5HB5CXngksKs2MTZnaEs
	4QSN0T6xmehuUfKtSS9/F42rZeXKVns=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nOwBB2jd;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A76CA452D4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:05:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3EA1F00A04
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760302;
	bh=qOcfcgEVEDHCUDVrQaehrTWFRHOYiWBiybIq8RA1Fow=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nOwBB2jd1jPayOjucml92yD9Fun0as5DSDPCmX089x8tL+dAKa4BgEC5WSUT9d9Jd
	 PtMmjd33Vnf241cagaJQ4fwO3TYTVRbCF+dQeFj4c9TTdoENwJsWDBcDbBsQLzlNbp
	 TmpD+GkbuwpKzaeU2K2OIYxgnrIuQsbXjUVWK+SoirUST1NLEQ/38TKtHbt1brgxR7
	 W48UWCXDt0ALUolL5IAregNSwA47iUTaDM4GnQ1XGupTVuSHpSm9LvFXuWRNcHCIDM
	 9XWugoawNwfC5aFVpVaLY/L93x/UZiOvnAglk2d/xS1yCgq34zc5staRHX4v6VGXkS
	 tR95CZX/PIQwQ==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9495d543b91so17515085a.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 12:05:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHlfk876wrdCwVo8bh4hguRe18EQZ93YpOIbx/TzNo19v3NS1eZ5VKVDze9MsPo4RyhPtF0iMrUag==@kvack.org
X-Gm-Message-State: APuU4Z9JRdduKUz+F7tF+TDWEa4iCWdmFjZDz+g8amH4qqavjhyuGDaV
	Bwuqf4nGarXh/0sNDu2r2Ttrhc+DmsFHjYmUGfWLGgG/DC1SoFZRhzm3KxBGDgeH8aVQ0JivWwJ
	QVo+adqjcEdnXRjIuyFJx8+m7WqxV5rA=
X-Received: by 2002:a05:620a:44c9:b0:947:920d:3408 with SMTP id
 af79cd13be357-94ac2f1715bmr110528285a.46.1796760301617; Tue, 08 Dec 2026
 12:05:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-2-youngjun.park@lge.com> <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
 <axgOwnOPFp1GHCCB@gmail.com>
In-Reply-To: <axgOwnOPFp1GHCCB@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 04:04:50 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>
X-Gm-Features: Aa3M54r9elTuq-PsAkttmRhomEqCy1tVJQHbhmue8ZaJCZb84_n_x_vmaB-AHiw
Message-ID: <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap priority
To: Youngjun Park <her0gyugyu@gmail.com>
Cc: Youngjun Park <youngjun.park@lge.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 9CA8B40002
X-Rspamd-Server: rspam03
X-Stat-Signature: 5nwngtog3u5brfyu3jr7ix18jjhz6si7
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796760303-755419
X-HE-Meta: U2FsdGVkX19QEeN5U9wZr7W5JEm4mNCvqqOWIi0CGgObtNAxXpZmF6LJLzjB5vcjNrxth3DfyzE43ShNDf6dp7UAJZ9KM5vKYjoUmBToHHMpKuPrEqkM2/a5S2m9PMNtH2PNbtHCw8qjDUcdCRT6nnc9CNIAXmOwBJXHeLKCI8SXslEx4kEgSznPupzoisHbzt6Tjh2p4/mB5a7GCMkvvspc5a9IxGU3uHC0JCnBmRbuYaMSr5r/zb4uQv6AcWjXK79ln2EhWBt7AEci0tOqULNtDIaqxIeTLMCSMoBs84j9p+e48Qv2GwatAQxUhL10V5D67imfym3OwEJk8IzeL7fxj9expYcHJtBo7PORV8UAzI8wvBFkUUCzkn26XoMRDYJFMha6BckghQIkJQAS/fLEXseAu7Tp2nb6aWieMmo2xnP31MGJ3jzBl8FHE9s3k4D/F0goti7Hg5jR9Uq+GpNSjJYh0OQpGNRFC2CutXYzVAisgjg7cLwwfxkGOwQYWGPR631InLuw5Xf1SUDc6oqNTyTiOHecIbFGVxLbt/K4gIbpkDu+kKq8dox3n8bpdFkPmwdFSdVvdWmChxa59dtB1b/eNwOA59NOrXdCxuh7NBTOmtqSFYOPABUEY1AEwh6WpiNHrTzqh0T9nJKgBzdErfAP4obsOouxBbixtFBMNEZ93KWhvrmmSAXHEUdUWySCIb4VI66ebc+ABLQwH55sPdjFGFr5CHk4cwFmnQMj0G/7h2lXX8fFOF6gYOscdP2CV76hYSpaZiWfjPcvKIqmy1bDK7kat7bQkKWgypydOwFdpD1jI7KYYEmaFCQAtuSJqT8ih4aYgSzHG37Ah/zlaKgDHcG3ylVCKSKsbnTN0Bvi9+IjPP7+OvPaYu2Ciu3JcD/Z19f9WPMG0Ce4GZ5gVpAlWTAyMxopnmsiEu0Vda/FodjPAOonqtlIsn+oH5I/gFIVSuTCB6bkjoV
 UKix0t3I
 w2kiKdDDgEq4omCflXWIa9f5bRXlJoKC6q/UhfSyLlTZBNYO5Jb6yl5uBvmTKH4YZN3egk8kr1o0hD1LzDFbRyl1Zg7OQerA96cowqyreGaJUkfJYVVU7KQrXaKsVuwp/EffgS+QYd4bNK/5+RS7k5FmyZT3YG68ogev3xUXMstd3EgiSRCDZZvxcDki40Lb3SX2ax2QFUdcNd3dALv3sE4ki5qo9xcaHHUyNHPJAH5zv9HUtHdjc0+yRhwMXJ639Lwqrp0wcz6SlAe12g/Qo0sVVB8Zwpt5anmmzbbWOJ2DGjUG1Px/l7s846nS7xjM2dfBhwx4FIeFG1Csgn4urSMxk7ZPBL+vQXLBbD38K29ETjB0XSwcNuq85HNCv48r0aWeGVWfMNA7oP6Qn76eEkiPY1aBCacyuz03KQJrTVTvwS44zLIWRrl0bYTGhaxIhspMtBJn5dPNfdcWj1TyBPIv/3qF2JF/68YlcF9XX8iHGNvv5sar7IjhuTIdLzE3ZocOlw8m5AIl722aDCb3u2NX8vbME8MpwM1aVb+kuqazOQ0mYeNqFlD4J2Vcy5vS9z5MX6uz/AbeSltbIDNkGJidrO6spMo2IdRBngRsET99uhuq0qW2zoqdux/+GhoGTWDut
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 10:06=E2=80=AFPM Youngjun Park <her0gyugyu@gmail.com=
> wrote:
>
> On Tue, Dec 08, 2026 at 04:25:48PM +0800, Barry Song wrote:
> > On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wr=
ote:
> [...]
> > > +static inline short swap_tier(struct swap_info_struct *si)
> > > +{
> > > +       return si->prio;
> > > +}
> >
> > I'm having a hard time understanding why a priority is a tier and
> > a tier is a priority. Treating the two as interchangeable seems
> > rather counterintuitive to me.
> >
>
> Hi Barry! Thanks for the review.
>
> Up to v10, a tier was defined through a sysfs interface. Here the
> helper simply says that a tier is the set of swap devices with the
> same priority.
>
> As I have defined it, a tier is one group of swap devices with the
> same service speed. Devices in a tier are used round-robin(possibly chang=
ed when we introduce interface)
> , and ordering exists only between tiers. A swap priority already works
> this way, so each priority is a tier.
>
> If it still feels counterintuitive, could you point me to which part?

My understanding of tiers is something like tier 1, tier 2, tier 3,
etc. Typically, tier 1 is faster, smaller, and more expensive, while
tier 2 is slower, larger, and cheaper.

Also, with tiers, we usually have some notion of promotion and
demotion. For example, if I wanted to enjoy life a bit more, I
might choose to demote myself from a tier 1 city to a tier 2 or
tier 3 city. :-)

I find it rather counterintuitive that tier 100 (priority 100) is
supposed to be faster than tier 50 (priority 50). And why would we
even have such large tier numbers in the first place?

>
> > Would it be possible to drop the tier abstraction entirely from
> > the code for now? We could simply have something like:
> [...]
> > This would make the code more intuitive. We can always introduce
> > a proper tier abstraction later when there is a concrete need for
> > one.
>
> After working on the swap tier concept through v10, I settled on
> defining a tier by the priority itself. I think this also lines up
> with the per-priority allocation queue from Kairui and Lian.
>
> My use case would still work without the tier abstraction. But I have
> been proposing it as a use case of swap tiers all along, and I think
> the current proposal fits it well.
>
> What do you think?

Your use case makes perfect sense to me, and I'm perfectly fine
with using the tier concept in the cover letter and changelogs.

However, if the current implementation doesn't fit the conventional
notion of tiers, I think we'd be better off keeping the code as
simple as possible for now. We can introduce a proper tier
abstraction later when there is a concrete need for one and when
the concept makes sense in both the design and the code.

For now, I find that it just makes the code harder to read and
rather confusing.

Thanks,
Barry

