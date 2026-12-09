Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CED9606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fpndk8jc
Received: by kanga.kvack.org (Postfix)
	id 6EF026B05B1; Wed,  9 Dec 2026 13:19:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A0466B05B3; Wed,  9 Dec 2026 13:19:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58EE56B05B7; Wed,  9 Dec 2026 13:19:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DE9936B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:19:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F24851C3C7D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:19:30 +0000 (UTC)
X-FDA: 85525257300.11.3281209
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id EE02C40008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:19:28 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fpndk8jc;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796840369;
	b=5hCztil7NP/OZArGQQoSHLRKnxm7pr88qQHGZMU5Tj0smzTuVZUZQTgF624cdA/EeF+OQz
	mXAYycBUmMGvgR4b+XHeFkSbRBPg9aKgCXs09nyKvwYxpL0erjhBSc2oa5DxTpVACUJGJ2
	kRQKGft8Z6aJF/0flXUdiUvpySlVWG0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796840369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aeyDVh0sxCbrlUOvsaAIvb16bZYxEqL1825xmxXycgA=;
	b=hctx9tu3AsZW76yjKJ4SCQ0tDodxMlklfePjV39LgkuthVyrdJ/1CXgKuq/2e9S4iOuzs9
	BGYNs3U5p3Y7CUdO7Ydtguqb8erNEYW99MYq3wGlF6JwWGyCowJUuLYjWN/DEfcdZismgi
	KGmRF2LORIe5G9UR5xahyEx3ey6Wu6M=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fpndk8jc;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 994E56116F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:19:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5282E1F00A10
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840367;
	bh=aeyDVh0sxCbrlUOvsaAIvb16bZYxEqL1825xmxXycgA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fpndk8jcFVfq0oRq0UXvCVzle5c0M+bn+GZfB14No+v0eagOi9wT6ecWNRCvVmWY+
	 TNSQRNseVjJNjvCEYcqLvgwpYLZjHkTah970D1Xp46UiF35c9eWHGKnpzLFMSb+CQw
	 ek1vwsEYvLQv/li6NqwDQKQXwZfk/U7vBp3QB8fMuVIFDpW8qzqeUoNUoSPEPZJqmi
	 iDOr0OTVPO+V/SvSwgNgj5F7BO16fW5cgYu7Ybxm7Gwo8rn9+lzFFWhNhI12iJ80cQ
	 7MrRjRZQKsXfNBTwP9ORDSbuNqdC+fGXSCKIGB+ZnbnoASKJHjoaEiuhsk9aldKb8m
	 8VEhIY33JVVMA==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so147649066b.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:19:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEJaTY/Qk8dG/EUkDG/C1jZ8klAkj9e+vmobyGAJdmhSAdm/w4YAdl8iXaoEAr9E5dQxZBlxxjFnA==@kvack.org
X-Gm-Message-State: AB4q+uGjsmfOGV7a0XAQ7IjftggRgSJtcOlkE/lyCmo6WQWHMyOSAGDK
	ydD88sBsuwLFT+g3kJZDVqIrN890ZTmZ29jS1IumyUaeDWvc7EX6xflx1UCJrAglBZeogdWBWk2
	6EnoQHDAHp6NZj4XBP2K94E3VShBhnXU=
X-Received: by 2002:a17:907:3da3:b0:c31:fb29:a137 with SMTP id
 a640c23a62f3a-c55965f282fmr272460066b.21.1796840366333; Wed, 09 Dec 2026
 10:19:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com> <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com> <axjegZk9ga61L2n3@google.com>
In-Reply-To: <axjegZk9ga61L2n3@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
X-Gm-Features: Aa3M54oOMAWbFuWNMpcwYS1O_nAEIFxXWopRMxGZygfr8C2_PZ8q_KytLY5xDxI
Message-ID: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EE02C40008
X-Rspam-User:
X-Stat-Signature: hrb9enxus9poiz9i5mgrabfwwytnsrup
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796840368-390271
X-HE-Meta: U2FsdGVkX18JZsjyr1jT4MumTDOYP6pRJ+VvParseKKMtG+3HGOkTwE92zGkjRkDygeZNBughsVyYjHlJjiLOd4QGK22guVfXLj1qKQA5dvHd9LIm2X8YjcD9sclbI1dOMq3NxE7nfwL4Ps+VWPArqgbVWlCv1875T9YPHolw7NFRn/Je4TRkK8U9AUhoAJdN4DPNEoqKK5MyWHktzqWaKUCW/zwQkpd7yS6V+oZxH4v0wMY3kdBhWNnY/zHFnobUXO4mNKjkkBPD8c6WVgcJxSUAFtFZLFAI2qhVuIOcTVJXp9A4MWkUmM6HXtoyh2uNwNPe4UxrgORY3HL26cPJNekHH1HZXhHRH572hcJek/8WI1jGQCld4WPQm+hkHeXOk86ZzZrtXiw2DNBUWzWxGuxDCvpx+oFyhwxkZTHIkU3UTua2WPB/dVQ/A9mkBt8ULbjOBDAqFURSGkUS/+rMZbcdRzfiWBa28o7+eU0Ak1+O3aPgRBCLkIolVXPuZHrK9DUB80dB4/krXPJ5x8KCjg0tJoiBnUu0DlhuWKa0RzeyDPm+/q3rh7a110m/0ecUFUN4tkAozOOAJZcHKXDCNbrIA2H9Zo/OVjjVxXoyVDnLkkvDrprK2KiSGWggFQSV621xJ9i6KfZ9lELK99wWmrRvvBklHWm3N0HLnksaNpuWqrWpl7w23ID+/FZEdPoEbj2ck/SH+k1Vnhlp45+OCJPbUfJbVt0OT+1BRxAeKVllbk0y+Mb5saIEWtBNZYn35gANBpjfyxraR6mXRR+r9yA9YrHVXhLUz68ZmPyf15iQ3MAnw71LDrNmv+x40hT7Oc4wUZE27mI0z+N3m8Zf2plSr/Hf8ksSbOprSiXyTx0va+/nyivzyVZyMsp3fc3NAAeVROv894jEC0NXlLJX4ZPDKJ3qfL71UBq2bADGILBG6hdRNojKkduuEFmkSKo0iE5hfnXf8EL35MdHbt
 RD3ppJx6
 C/tjMF63oj+yCSzIL/P3ULqU32uZ0xjl9gAx3JId7c8Zutfjb5F8XeIVDSfa06NSEymWXLe2yupvJOMwYPmdGN/EwoQFh2rPQPt0QsWP7O0sJAY6gXRyDqDXmvdA9guksR1ekAFLNIUXWVo2Ga4tHCZmvP7vQYPp5Cm4NsC0o1BdBGmz8CuNnyC2gy/zYtP8ofPo6jLd6OZTwBdNkwLvt2ch7wEvsaN8DOw01YK41hGSu6fXmbJVvPiqQULIbeFx9aMRHlTBG6EckPCTJzyjsvhWFBk8L9cPJ3j5V1nbZq6B7td3JIwXqdGRGpHS21fyEnhpJ1YreVXlXyUUFEambRO+nknhn1hqwYEEeEu0i3+q34iOj1K6w25Y6PYP8cdNFfzRWHEXGHDtjOvzVSANIgmxTV1Ium33lcZRmEa0FTOMwcS+ayziFquh2LH3rVPDcKiXeoGN8Y4a4DqQ3v18JichO0Mlj+ayQR8GaH2rC8k/b7ICpS+gknWLZEI3Bhf6cojcy+g3w9tX1wugOD6TkD8ixkTP5IqVGouOWA2tqlgFpmdY/aXUlCMuqLMDuoUogyaYwiq7RZrorJIoJzJiokNaXCLVv5ppCww+E
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 8:58=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/08 20:30), Yosry Ahmed wrote:
> > On Tue, Dec 8, 2026 at 6:03=E2=80=AFPM Sergey Senozhatsky
> > <senozhatsky@chromium.org> wrote:
> > >
> > > On (26/12/08 22:47), Yosry Ahmed wrote:
> > > > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > > > This is a follow-up to Chris's shrinker removal patch [1] and Bar=
ry's
> > > > > Pixel 6 fragmentation numbers [2].
> > > > >
> > > > > Removing the shrinker avoids mid-swap compaction stalls, but with=
out
> > > > > any automatic compaction we risk regressing memory footprint on s=
ystems
> > > > > that do not run a userspace compaction daemon, and on systems tha=
t do
> > > > > proactive swap-out without hitting memory pressure (no shrinker
> > > > > triggers).
> > > > >
> > > > > Replace shrinker callbacks (now removed) with deferred threshold-=
based
> > > > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > > > configure or disable it).
> > > >
> > > > It's unfortunate that we don't have sysfs knobs for zsmalloc to set=
 this
> > > > tunable there instead of doing it in zram/zswap.
> > >
> > > Yeah I also agree that zswap should have sysfs knobs, just like
> > > zram does :)
> >
> > Zswap already has sysfs knobs. I was talking about zsmalloc. If
> > zsmalloc has a sysfs knob for the compaction threshold then we don't
> > need to have sysfs knobs in zram (and potentially zswap), right?
>
> Sure, I understood what you meant.  I need to think about it.
> Primarily the concern is that maybe a completely different
> sysfs path will require some SElinux, etc. policies changes,
> but I know nothing about that.
>
> I am not opposed to the idea.  We traditionally had everything as
> zram knobs, but maybe we can fork out zsmalloc-specific ones.

My main concerns are duplicating the knobs between zswap and zram, and
if we somehow allow another backend in zswap again (very unlikely), a
zsmalloc-specific knob could be problematic.

What if we start off putting it under zsmalloc's debugfs directory?
Then we can promote it to sysfs once we hash this out. WDYT?

