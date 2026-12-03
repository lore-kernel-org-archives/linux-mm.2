Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63C6F606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2WJ7Y3u
Received: by kanga.kvack.org (Postfix)
	id 853916B00EF; Wed,  2 Dec 2026 22:24:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 804926B05B1; Wed,  2 Dec 2026 22:24:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71B046B05B3; Wed,  2 Dec 2026 22:24:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4A2D66B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:24:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DB37980544
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:24:36 +0000 (UTC)
X-FDA: 85501229352.09.8ADF23C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id D5E164000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:24:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l2WJ7Y3u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796268275;
	b=ZeY9brzYjf2jGb5lr5DktYCbeuOhw0pt9fR5JjUo7dRrJn9XFG7G8CqdVqyp7pBMzkcYeX
	8pAcrZxJwshw3oGKgVkm9mplNVCBrcPh1w9BmCmwuYSpS/MrAj0X2O4ofb0yJ0d02jeT7p
	p+KDFit+B9lTq3JpfEImiXmz/lyeGgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796268275;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nd+h1eGDTnS23xjnCwJeqcyhC5cErlcSq8X5hjfOLeA=;
	b=tXzyfZ3ZyMBU8aCtlD1th0YHFwtKO+xASB8AbMYW0O9hfwAVpcB9VV/AdzVAtMQ1bOd2hY
	Y2y9V/mkT6PegACneGivyHtN3gXZHBRZcmLxRwIBiT61QpuSGLya6EcMPTCTLw1DSIsnSo
	tnNVhHUV8Mhd4bwbF6Ad6PlF9v8lyuQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l2WJ7Y3u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 52A15454B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:24:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC141F0089F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796268273;
	bh=nd+h1eGDTnS23xjnCwJeqcyhC5cErlcSq8X5hjfOLeA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=l2WJ7Y3u9SjvoJ9ONATxkdgD2kpmJrbE7dkGFCN2qmfIV3Zh6k+G8Ok6hjCHOEa7W
	 bdljVrV3n50R2EHKqvkQgfhuW4jLEfbPcrnmfgmjpf/5EpoiN7BSkZJr+qkTjjd+uQ
	 UsBmQ7XaTmOiC+WeFyc+SJy1r9UklFvnfsoyJd+Pxo2Wl1IZbAVnmnukAazBUXivep
	 yaL9I2+o1JVM/PLAco/B732EYowf72ePKk4CiWni5Fu8r3z758Santuie+zEGmZ/0F
	 vyZkjfbG0R8a2+Xc+h/2npYANDtihlkL5MIJm6f5YA7ypW3LUe5eBjnV+QiyNBED+X
	 tpLVuAU6n0QCA==
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-91ebf4cd218so121109526d6.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 19:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJtQt0WdPoQvozgftcUvy0IOmO8JpKb8NeHjA+dD03+Gh7wgR4sM/zGNzDubQAzvWPcDxqet8sxg==@kvack.org
X-Gm-Message-State: APuU4Z8KMzKdy3fsk9nzz5W6H50CLCoJv8WKoEZMeOQVXMyiRmcjbcxZ
	dNG5lzZzGoZCOfK1GvzMlgLu1qEkdR4OHSvBzoAt7ESjMmGQzgxI8Yz/divJBDM6G0WgTruq00M
	YgrTa95PQYQOkikRh70mtuBBxxGo2C9k=
X-Received: by 2002:a05:6214:242f:b0:921:ccc4:54e with SMTP id
 6a1803df08f44-921ccc405e1mr52800806d6.21.1796268272481; Wed, 02 Dec 2026
 19:24:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
In-Reply-To: <axDcRh5HUDWJQXfe@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 11:24:20 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
X-Gm-Features: Aa3M54p8jQFgd8KdCHUH5WrjRZCagcdM-K-I55opUhhtGuytAc_kjbu8GBDl-Ys
Message-ID: <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Nanzhe Zhao <nzzhao@126.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: D5E164000D
X-Rspamd-Server: rspam12
X-Stat-Signature: obzu4u47qi8fojio7f57wt6te3ysrkao
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796268274-907596
X-HE-Meta: U2FsdGVkX19Q2jCZbez8Gn9qXEKSIEESU7QBxL1TL2KwYdnDIPDKltR3Y/LUKfj0aTgQWe06fpW2tkIv/AWefcRTe2LbQdEWRDzDJELZGLj//RvjMQxOyDcad3qhIr4B2Whwfil4xJoaDCoEmAwSuWxztwdq7wn9Wj5sH4MvMHwCcjwjtqmJNVHDj9dBno5f/X3y34XHg0FiwVeBeTqTr9DyqNUNsCjeGsZ2560kC/u2KkD0SM5VsfA/FCXumb2g6S595MhqKzMroY+mJVhP4EzxmFDCMR+buHpk/8GOM63/ymffOeTtICfHDA5Lw1/+5OeP/dZJQeq3ozoTAFc2x9zz7PZD1BpnK91DCyQ+YXeEjTOLLaibzadyN9dTE4PM6QDvuRzmrXZO40zuEEepcc4Cjo19ZKH7o6Hm8350k0jzVPNQybUg8vzzir/pM5XbS90DPmhPkDlbr5Ypbe+hIRF7MQaaBsU3xJAQNeErfp3KknVc8bGy0otlaxfQ/qVz0MK8JC3wSoSsDJBNNfDqtaEqIzIR+bQfqr5Hu0WukbTMU8Uc8OEdXYqFzebBLNjF5mxABTRroLP+U4a5jj8ttMw8NGA4w/aLtEFlF/Efiov/0a/KDh6OHyLb9RRm0DYGd7Rw9pZ7Vjv1oou03zUJS3lMPWeT8C1YXGrEKbq1XkDG/y1kQejFM4/uZrTJqWpVB58Hw31vbkMVuN1OsTvDXTHUTzqg2CP1K0LEk1RLdHOaX2361gx6wDFx9vEreb1qgz3eSbtv/2aAgqV0VJD6ANwzUomqbj/cMenXyOul8hvRTTBlHHHvnGwGnmXgtWdk5TY2e2eekBtqvczdJGVLwUPZdAjKRZDcKv8AM4/NP1wodLWmkNNQoAw5uOuHCK9XWmJR4SzcdN6UaTCRdGfejyJ85dXcMDMOdVgnXfFnQAcPVjgAbl12ef0K59RxTmkPqYPpgBJixZZTuKCrk6x
 ga1JOVTR
 0XNzdybLvaQyuI+YTJUbl6RbFtH0I9JLzuZlv80oQV/aqQUcRVt82tP6XbpeidcMCyb9+n3S5/S++27MsM/GOQo3XShb3XPiMHhc14qXzkNiELAhrfHgdn2+JP13c2XRM9QwpzOQuBQa3opTD/srf6A5tvRxuvaSx06Nfy4iTLa5daBmsYF1lCD0lczt8ek1hyrDU/GYk7xsjUn/m901PIBoAhKgbsOzAjDGZ7auiaOS79zu3wwc5EbHCDGICs0bI0Cazz3QSj48gqlMSZ9wyi1mgeum1OVlmWMefKLvIJK1p40SCPry84uefn30Bozvm+mZwwn9lrnVQ2mS+VyuExB2CNLMWx3BTdfFA7PTuvmGLUK/PAypgyxUkclMSGacQxoYfD7Nbrr2jvZ+BoucGFTotILTvF3oaYeWyR79FFobasAbI6IUg7gHKrA5qkXVIGfqnUbLupWCT8YAIjd0ge/g5ltNfbgUg+29PUXfOg3IJnwLL3G4TMvCSLCgUW4e38zL5PQF0S9rycPlH4cV9Nxci1nW75IFze+5UY1cWX0rZpgSWhEoqz2TFMdcgMk3ll3LX//sEveCWhndy+BkdVymk5D2iea72QhDeHHt6AaWDHlI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 11:08=E2=80=AFAM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> Hi Barry,
>
> On (26/12/02 18:21), Barry Song wrote:
> > > > Hi Chris, Xueyuan and all,
> > > >
> > > > Thanks for the patch and the report. Just curious, do we need
> > > > userspace-triggered proactive compaction
> > >
> > > Wouldn't hurt to keep it around, I guess.  But maybe can NOOP it
> > > in the future (removing zram device attributes is a bit difficult,
> > > we usually give around 3-5 years of deprecation cooldown period
> > > before removal.)
> >
> > Hi Sergey,
> >
> > Thanks for your reply. Sorry, I might not have expressed my question
> > clearly. Here is what I meant:
>
> Oh, my bad!
>
> > We used to have automatic compaction through the shrinker. Now that
> > we have removed it, do we still expect compaction to be triggered,
> > either automatically or manually by writing to the zram sysfs
> > attribute?
> >
> > I know the changelog already says:
> >
> > " Testing on ARM64 QEMU shows that removing the shrinker eliminates
> >  mid-swap compaction churn without increasing active pool memory
> >  usage for either zram or zswap."
> >
> > But what about periods when swap-out is not active? Would compaction
> > still be beneficial in those cases?
>
> I suppose compaction will be beneficial after a huge app swap-in, e.g.
> bringing back a web browser with (usual) million tabs.  Or after a huge
> app kill/termination, if the app had swap presence.  Both of these
> release memory from zsmalloc and create fragmentation, so we might
> benefit from doing a de-fragmentation.

Right. I had Nanzhe(Cc-ed) test this patch on Pixel 6 phones by repeatedly
launching apps in a loop. We observed some negative results with
this patch in the absence of proactive compaction.

Nanzhe collected the time series of (mem_used_total - compr_data_size).
Without the patch, the median was 32 MB. With the patch, it increased
to 182 MB, peaking at 622 MB.

The median memory overhead due to fragmentation increased from
2.5% without the patch to 16.87% with the patch.

So it seems that while mid-swap compaction is undesirable from a
performance perspective, it does help reduce the memory footprint
on phones.

I agree that once we remove mid-swap compaction, we should trigger
compaction from userspace, either after killing some apps or after
proactive swap-out.

Thanks,
Barry

