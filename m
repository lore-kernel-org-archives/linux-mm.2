Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9361606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlNVzbe6
Received: by kanga.kvack.org (Postfix)
	id CBBC66B05BE; Tue,  1 Dec 2026 08:14:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6C916B05BF; Tue,  1 Dec 2026 08:14:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B83496B05C0; Tue,  1 Dec 2026 08:14:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9B6976B05BE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:14:33 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 86CD0120E89
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:14:31 +0000 (UTC)
X-FDA: 85495458342.28.3A7B584
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 87E0620009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:14:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dlNVzbe6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130869;
	b=lSi5UyUnrjcOYwkX0yP0xoKBcPmeFDjNM0NeCX1nayEaWZf8Tbn5kwcTUNmG3E/3vhzn0q
	0km7Qo6C7NFPtnv80nwyy4JK2GIIrekY1GZeT5cBmghLTnZr5eWirhZbmWkF71GzIw3SCS
	/9lxfkL0QU0T8pAqLPtnLp4CyZDM7ms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=38BfFgAyLUVP+xAiZQa9Qe90D6VwH0OFfNEJcsNDU/8=;
	b=gRWUn95LABfHxw69JQW6p/mmUCghCWhjc/19DREQm95TvSvFOMuSO1KlPOIjnjLQFE7Q1X
	sTVbr35VACOccrMyG2+vm4jkMebf/zD9E19yPSWVilxfKs7yDviQoGh7tfdIynoRSgOyH7
	Na2eIkU3RCNJZZrAv6BOMh+3vscbddg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dlNVzbe6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC1BD45139
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:14:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82A6E1F00933
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130868;
	bh=38BfFgAyLUVP+xAiZQa9Qe90D6VwH0OFfNEJcsNDU/8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dlNVzbe67H/ZmfyvVczBrGERCUl206mG2HJ5RzB1Y+fm53HOjM6aw1Qy/hVpspGmU
	 a6kZLMquQpAJMDrajRiXyZFrFULYOSHeVZzTXIwdMdb1Dl0isSKbijde8XBEwiv1zP
	 mwu0sn8QdupZKcBV1kKzfov+VFOKn7CGxHIDKp6AYOPCfX7oS9uYv8ZvXtagRPi/ko
	 LvexX1wV+JOPis9hR5+1QRlRVXSWFzUPnpBixztK8zzk6CotLeQh7Qx2TpDHV36Fca
	 z1lzbx3jfJkVjYdr1/JP3k638AcZAsgt01q+JYIa+o8LXromchmGsjGIC7OltsMU/B
	 wo6+GzCrxE/4w==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51a14bd405so862404866b.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:14:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHo5ErhvlXS1TG49k8R2ROERRAB5hVKmEdQsYNJ6lmPOh/VIUN60Rvu564uQub3GvgXfCO/TLQlQw==@kvack.org
X-Gm-Message-State: APuU4Z/DQje9Mn+Jqx8jLnn2v7IfEFaxE21DIDHBSY0xESJmw5Ejdd5W
	GlxVm2EFxaSppsNNCJYpkxTl5piHoarJZSsk+PQzVOSto9HnDyv6H30yzSYK5xnbcEkT2CMhMpm
	bOCmvHbwgA2gCwhLh3BRogYmgTGTBk9E=
X-Received: by 2002:a17:907:c07:b0:c50:c04d:cbb3 with SMTP id
 a640c23a62f3a-c516adc890cmr2415728166b.0.1796130867342; Tue, 01 Dec 2026
 05:14:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=OUt4=wqDLiPvYuiTnkpuZYnszkuNQScNR93hHhVPRRGA@mail.gmail.com>
 <CAO9r8zMMGem-LTJQseT5xSSBjfr3UX2gzG_ftpw6+KF8m9v5yw@mail.gmail.com>
 <CAO9r8zOY1E7gCYnJZAfKvyHcbj8e2WVuXMqsaPGPsKR4-9itsg@mail.gmail.com>
 <18e53459a8013078.3137322e32332e3235332e313736.12c7b6.0000sendgmr@google.com>
 <avVVRYkIAQnLC_Yu@google.com> <18e8fb5c1c4d127f.3137322e32332e3235332e313736.289d37.0000sendgmr@google.com>
 <CAO9r8zOtL4t5pwQOE=SAWeg=k2TkhtNXgV6CJJGNTwuTebKpBQ@mail.gmail.com>
 <18e8fc17375582a2.3137322e32332e3235332e313736.2a6db6.0000sendgmr@google.com>
 <av0L2-OtxcWpQ09m@google.com> <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>
 <aw5X4jq174p6GMti@google.com>
In-Reply-To: <aw5X4jq174p6GMti@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 05:14:12 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
X-Gm-Features: Aa3M54pambJzj9DwVr1qLkccJSmJ3kV19_8nSOnak31H9I7ccWB11o1Z8brLGq8
Message-ID: <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: zsmalloc: make shrinker compaction budget-aware
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 87E0620009
X-Stat-Signature: sijajanyup17wcne7ab4syx5ryhor8uf
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796130869-80851
X-HE-Meta: U2FsdGVkX19I6ji/C1tDCLIj/Ng2nUgiS2/TdiqKDfJTzTXOrvhbYqQwzPDdtBSIKUF6riAxJcqlwyrlmLiqnGFb/t7gSEV7Yt7W5kH6MwkedcBhL/qOVUbn0NCBvBrWWPD+NzWWq/M9lIpZ6CaQpR575OE/m/pSufAO4DpLEqjzKz94zyLwflklHl2rELN6lro/8CxWHh1kmRgBlWDIXG6yeScrC78BhmDr11Ut5hbQJYytuCV3H1VWJ+SGO+bW5GRo55s74srDkzvcG76UviILZrbO156TwTTmrVYfOE5kYpW8U3BnqCOtcf7PlqLdnWKxmT0z/ojY5C3+PsInySG16PCR06BUfe52xKlBXNrSTnrnCd3bi48nhUuLjRI3/acHDAy5vgNhq75aTnOtdqEwkyHlrwsgNVWmb/HOmYAuo3jZlKtQRAsLmNiQxeXpML9hVCrI5pgHcroe+bZFIcu+3GNsC9nZeOwIJ+huiFCxHmAfHGtp1/quUeyrvsIfiqIaIqsYwBWwST+vXP7PhZarxPRb1IQZm4cFZFCSLACDH8anQdWN+T20PVuKYQ+t63DQdUs3lneVxsVQN18y8UxD2I+s5cgPEvIqhVaPKfUZojsmXHcaobctHtS7BEpIvIwKAdaM0pOWK9wYc/4aXBowmH70+wNBHP3k1LORWEjfpd1YQPZYTVwoooFG7nmz9iWYjU8y7OowrS+DMdAdRPNbCe6nO3tWZ+LCn8t5pvDBIyB9hpHMelOBZPo1gNWQov4riJDmxcpmvm2P6Scn4wtFpChfWzPGnOjQvfhhQWbAlcmE7OGvzwHCfHoAau2dSlYGMg/9maTqHwPn4+6lrMTsfNxu6W5nd9+zzVmwmXdB+WJTbP53CJsdVYC+Wv8BCMQpouEuzYz8E2iNmyzhBq5HDVBzoB5T1uO3iGF9aXHZWHiT940Pzf9Y/IRb6iMO62SmYSAER1xYSZwqwnm
 /9zX0WMs
 LqDcGWw/4KhcKrDVqui8vua2SgXfqDGcxaWslUQF5xxWQf6dc1CJc7t125ujGMnjLBdfH8wNcQFpseRuKb90aB6Emzj8aOESRUOms8FYH6jPKMCCcf7XA/IgFkUyQmYZNTMKo1edhzid+QN2jhj6nzU7S5JH15oQFweNhJ0KV2LlcSIwdUwlqowmaKV31mUMz4bkVTeJ96qvjCpxiG8KCXNN5tIJbyjdkgo5MKYSa+FbNkuGc4yf8ZJitFTqEYJ4Luu8L7OxJeDL+X1uw55fpVubOIpsqv3Eb66tS7sJh+bZ42jBM4MfG/0FMk1JjcXYIcCi4n7suiAoB5Thv+ayCFiH31HlDcL3aKDccwqb1efJPHikLGxK/8Ca2Vsg5dnsCU2bahmnU726A/pUXvgQHEPZgDZiC+OCY5s0q9n+ZvkYIPbC3vwrmWnxxnYdrXYJn2YSzqCJHzvSEHHJyiqs0bJ/uzArJQqkb5XJOqWSZI2uixjxy6+PfVg4xu5QMi5C48LjBTPAlTSc3FZV5r2QPBcp0AvjpCWKLK0CJxjx6IK3SI6ZcCNsHnxRxgcIVQ8YMflgOeyy+XhloR9sFlYqHKj1zW4q70k53GONbGSFjgCR3p6w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:17=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/11/18 03:19), Chris Wiseman wrote:
> > On Wed, Nov 18, 2026 at 11:25 AM Sergey Senozhatsky <senozhatsky@chromi=
um.org> wrote:
> > > On (26/11/18 00:27), Chris Wiseman wrote:
> > > > Nhat / Johannes / Sergey - good with a 2-patch series that just rem=
oves
> > > > the zsmalloc shrinker and adds the unlocked zs_can_compact() pre-ch=
eck
> > > > for manual zram compaction?
> > >
> > > If there is no shrinker now then does unlocked zs_can_compact() matte=
r
> > > that much?  I assume zs_can_compact() is now called only from externa=
l
> > > code, so it's not expected to be executed nearly as often as before, =
or
> > > is there some other reason to make it unlocked?
> >
> > Ha, fair enough - started this whole thread trying to shave 70 us off
> > the shrinker and somehow talked ourselves into deleting the whole thing=
.
> > Definitely not worth adding lockless reads just for the occasional
> > manual zram compact.
> >
> > Happy to drop the pre-check and just send a single patch removing the
> > zsmalloc shrinker once Nhat and Johannes are good with it.
>
> Nhat, Yosry, are you fine with zsmalloc shrinker removal?
> If so, let's land it.

Chris's data shows that the shrinker doesn't help save memory because
zswap tends to fill the freed slots anyway, and it actually hurts page
fault latency. So yes, I am fine with removing it.

