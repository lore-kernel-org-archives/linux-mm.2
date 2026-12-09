Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D404B606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sntNXQri
Received: by kanga.kvack.org (Postfix)
	id 9AECF6B05BD; Wed,  9 Dec 2026 04:54:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 985E26B05BE; Wed,  9 Dec 2026 04:54:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89D5C6B05BF; Wed,  9 Dec 2026 04:54:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1C3316B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:54:30 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A35841A0379
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:29 +0000 (UTC)
X-FDA: 85523984658.12.AC12215
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf08.hostedemail.com (Postfix) with ESMTP id 997AD160017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sntNXQri;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of kunwu.chan@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=kunwu.chan@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796810067;
	b=2mrLUw9Ff3LSSdxmR/7LR5GJp67MnBGuUUYEG9ACNkmbmWnfp5ZMK6xzMfcxvpy0xgav53
	O2YHV4wDfNYBZ5SaHGtP5vDeaLFigRyZm/ZfS5BQwJljYnhOno5QzuFC37Xbfh/5hhn+54
	na99SuWrqDTpi7B/UfVF0pYmTqtCCmw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796810067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
	b=ErHax7n2o8BvKAEe8WkRtMS3ugb7y/upoju3DT1YnU5Zo2xWWDD2rM9IgyX3rd+vN9BXju
	2oCMo3m4so4L9I0d1fTpXpzZQ5m28b2X2ZvQOlOfdEDVIW3SQrcefYo7YwKSCP+oFPRvH7
	FMEg+E81vnj8h56zwbjJ2QSpTfwCjs0=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sntNXQri;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of kunwu.chan@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=kunwu.chan@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so325325f8f.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796810066; cv=none;
        d=google.com; s=arc-20260327;
        b=ZKNlLoYFxD9H92ux/6MROik/4zbug3GdW6xrwpMYX8YKk+VIoyNkZBKZkPK7gwoKQt
         lLwF3sflNbvglIpEbTaZakpqPlELk5ngd9sojGPuTrXnyNFkR1+pKPXe8Zq2EzNtSOyP
         FZXGAQHdTBdeFpr3KHIDFipf+2bGfSUxnA2kJZI0JfEKRDBhzdTVdg5jEcYV22xS87T1
         yA0kwLCmqOr75k0p2yBAFHjGjshlnAEatDYjZ5Pep4so35m3soah5Ae6bgrK2C5SJk2F
         nWPdPp6pF2i9AftJWNNQ0iE1KtNLJDvKQtO7X3OklnUXip3zW2Ju/AdYJkTj5rgBEIUx
         4jhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        fh=/1lqzkJjJyDjeyEE1qf/ktCVfHd4KYY2dqTlB31gzOU=;
        b=scPJMp76av/LFJcWTCzIfwjQE/kkEoM4jLEmdvGTZ23tREZm+CjeYqz+lRzH/5wy7F
         +zK7G8Z4AvefdmVW0JQzLnfkv+8s+7gaASYFfwvHlKR0cWc82D7hAYGg+vtzDRZZyxhI
         DhXciYYfJ+RwIT1FWrgx3jaEStcKDfBUtYEVQgNd7KLmOkv7TRd+NBWDPJpAZKtKG4tt
         Z9L5NA5pNm7yXNp8hLoapP3uMCwuST5uHDAapBZ+3Z/sSacGOa+RFiWMrPFXIWNGwDQ+
         FyO86x9DRhlOx6yvSRN9qCbp4pfuwtDNK4T0R2YRVmYeu4AmUAmKWcnlwLqNMzf/av0q
         ohkg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810066; x=1797414866; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=sntNXQriwAOYrQnTMtR+TjKPzmqZg8HbZKAw+IUBXJJk8jZmwh2b0Rwb8DHNsRaS7R
         wdWhccU/xAjqEXu9qZxTjQPBmlSFU/j4YmECg2IMWCbGhMGTRkp0eZ61GHA9uSTy4pH8
         LuNe10keqnArjvUj2do2D6FZze+4TYwzFTwNFYE4v91ft7PLuaRQLf7Fs40UM84RG/4t
         STra0+7ydx8HOSzzL0Eqn9V/I6HRZTc+8QjR7g8r6kTRRzgxLbAARmLINMm0Kr+TS/Le
         oMTlYY/sL/J1hthPijSm4RDOPFoLBDwCFIve3zYIepOQz+LBk9z4GE7VUasniSt0SClU
         lwGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810066; x=1797414866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=ncPBjJrodhd/tg1q2gJZ0dgC5xwT5mm8EXAnBBkMhh9+wJJ8O3N65/4BufoTqXWivJ
         OlJC8f57ql+0nkKB7QRnLrCFswYVwMJPC/W+gYW8yerpBaTBjEWQyqsZgzBN5L5z7Z8e
         biHBAwQtGb7cCcKQjhaG3Ol1bsgefIKclx3u3623j+3t+MioeM3ZhSb+KzYahp/+Y6Lk
         WQqknbXcWb4KZUqyLNSx0i19AxWjx/eDYWW7l8aKuDwTyAIZifn2uXfHxC86hk6y3ek8
         S8zDpE8Z42/wEhHxjzxPCgPSQLnf8NdojbawOWmYtIvw2JTPal/WYPx0/XK+sPNtdhM5
         dAUA==
X-Forwarded-Encrypted: i=1; AL+hErGXY3UpXdeQyFIuUz4K7nolKfpz9FOtVskcJMjYkAqTpLoODQ4kUijnjXloeOvo0tSSl1eysZzJvA==@kvack.org
X-Gm-Message-State: APuU4Z8mD6LR+n8p6mFpFvnTljRUmRLIss7g+lJjI/MJssRmQTvkGW/5
	iw+nwaMoPKgj8nkb4U8Ce87CV639BIfYPrZJs+bJdAJB3pniZT9F72BoVPzRnhq6ujVVZKt9VPG
	ZC78NK9dCQlp3bXG1i6y5RatzHELzTmo=
X-Gm-Gg: AZFdTZeZGJxOQCtNXwbKFBTKuVk2fLdD0ERId215hFS2pC7CFbkin8odRbznXXWJYuZ
	CfiZZJqqdthN4dX6UhxxzfgLplRnPUGC3xUQzfaqGzsTQ9lRpWaJKs3WwXFE0PMFRMiuUQDpm5T
	aPhvH1Mv/6WhamJwp+81bMGQE2zfIlwCHTzl+Cj9gkArsCI7vzRImjsbG9t+1kY31K6quw0NYUO
	cHT6WetVFTuYUX/juvlt6Ys+aOZqF+g2OhX4SeuJfAmaeUALjfPeuzAcvlCHYTbdZsSrTmgarrN
	RJ72TBe5cbQzCR2azw4COOvaoylw9GFEaTeUgs8fWRcL84ZU61ufQYlDP71NANr97FUJs6ZgA+a
	lPz3VDIeSsG1jhb//dNn/uMWvasddwUgGAHKIHHU4nqtqdrOpykyXVsW7PJ3xPxBzNMP7fxh/Te
	CXDur/ScK7hMlF97Nd5AlOmw36bOnPpjIyY0EyhAKhTX+xpi9jAG0SFgmhNUZhKIoEz9IoIRHeX
	5s=
X-Received: by 2002:a05:600c:4f84:b0:4bb:e287:f4ca with SMTP id
 5b1f17b1804b1-4bc0ed28f5dmr40162625e9.19.1796810064949; Wed, 09 Dec 2026
 01:54:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 9 Dec 2026 17:54:13 +0800
X-Gm-Features: Aa3M54qO1tKO1WJzFHv7by6ePqUpZ5NebZ5VdDwPv2Eq-i5FXFt6OXbBAsJo6eU
Message-ID: <CAN_Opa9EU4tOSqZQU-d5RmCfgb1TgytvEXoVMNu9v2GHpW40tg@mail.gmail.com>
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>, David Rientjes <rientjes@google.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Fan Ni <nifan.cxl@gmail.com>, 
	Frank van der Linden <fvdl@google.com>, Gregory Price <gourry@gourry.net>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Raghavendra K T <rkodsara@amd.com>, 
	Bharata B Rao <bharata@amd.com>, Wei Xu <weixugc@google.com>, 
	Xuezheng Chu <xuezhengchu@huawei.com>, Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Zi Yan <ziy@nvidia.com>, 
	Lian Wang <lianux.mm@gmail.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 997AD160017
X-Rspamd-Server: rspam03
X-Stat-Signature: wbi3fsuaserb5wfp9b1wz8izu3opoyoh
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796810067-745729
X-HE-Meta: U2FsdGVkX18UOFcuAuxJoJfRGVKEJQgmeDedhvA6ZmCrF3MzOx3gPYMRknuynFpV9MbQ4wbzek1MOdryYVMIYdxS/I9csnxKjRs8qjyqUCBE8kuHFQnFjiHGmhd2pPIiwCnfuLjWAZnBGHeEAWGsVxa2zOLRL6wF4RInO/sBrgj1wPgB70ga5aBw9CfxfqKhmwumiGs5k10jONU9glLgYJGF5MtjPZBPFBRgSe3dr/jrVCsthca/Ds4a5q0zLuj4Qtw3lzXgU9rIy05EjxtBddYL6QtgA4nZUpRiLvy4qKx8AQ/nI3lVQ6Jk8ZJUCdIpEgjyod/l3rmkT1fGyDuijTyE4wmvXAZptQ+QOA/720eGGUSYj3W4aGHIgiiewqQo+ERhlevXco3J1oaLxvxpQm1MpR1rihArlp+cC+rIx+gU7jNV72YG5FJ88zog9z+wcxY8EcgLrwM48K1lp+C2cS/6cOzhEBTGKeREUQopRZccUdImJtFnCjd2SFytletlIOshw9RwaWuALGyis4foCEkMmScP4t2k6OI6Rkd5eAwbZsMVdfMmER9nIOjY7FtLtHixQvUSTn76lSmP/6khX8qqNx+POygq17tdMCVwKECVfZLIqVaNlBQjWztzUNfvZw83OywdDvVaoeVLK+Blmxg3yQjpTJOc/JbdZUO9LJUXhRLmxV3JLj1BsRYn80Ttq/n4aDLNlYW02KTAVEPfjzSnfMSNIiNFZNm5nqe71Es+6XRTo9SGMB2ubX5ytTbeX1GKwpefG1ROk5pO8+Qk1eA7FylXCpf18oD95wdhz9VNuq71BJYfUHRilgqHE+ACRR2B/6FuNFpJFT0M/BHpVc4Um0KsG/4533BjH4zaZHrZQ+vc/VsPIYMNVL6BssOKZNFf3UjnisrC2sGH5K2Hy2HIYSMoKi/yEowLH2Ke8DMEvVYrD41HGU6MXC/63EagIon0D020sypH3M69+Xz
 J08i0sDm
 uYhdH2/0Y2AkWqK4h3hQ1+QbMyFO93cgESW71P+iGKYMX4B+irr/ypqLqdVvKANzvN9QOS4+KXIdkyRJGPJVhmgxbIULcuwNluHT0+q2WbdlfpVWoWH3/3XkRVSXnNz9zbXAgnXtcMs7ybrQRpkwpwGVzCjvB/rnVT9+bqTqLzZyyzm8PSsXHDlS0Bh+VPA+sAZvjq4WbuBgDQct0RFsKFccsAgrHi6FmsaPIFk4QA6MbC8Sd22E9r8f/MaAHu+r0eGaB0kVy1m1RIv9HRlEyRbS2PLt0B03nTXWeLPPqRm22IMyhEW97JDlZd8YQyiiVWZqs/J/d8Js1PGpZPdyHUfluJoo59Hv36khuXZBWaH9CL9g5vz8uJ8NYdx3GTf7D1GHtDsQDfBav0DhNUsmS96sZVxkTv9EkP+j0Q6747GzAtSbnBLhHPEbTy7OoFnClojthq/w4qsz7WK1lrnTVGXu5qDeU0cae/uxRHPYsHy63pwLOxwBLVIZBipn9N6zMfqhWAO21UKlZnPjy8VDatubhy3aV71KLQTJI72ThRqnBYrGiYabpmKL+GIzGb+hW/2+1BfANvbj0w/2SsjT7nDALscb3FBUGGX5L3mCCYO5h+04k+SxGkr6g4y7n4pYq1tfG5tPiYS4tEdHFmHlqXmG5N5St6uj4+ofpUUoOqTAttGIsk+9zumv/j4H0wIzQv3JPR6mvCzuhc6jZyU2E9R9lXXzuS/j46KlOg/ImHMNgsnP74Y4o5MFKJd62kbAruDjU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 2:28=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> Hi Ravi,
>
> On Tue,  8 Dec 2026 21:49:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail=
.com> wrote:
>
> [...]
> > - SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
> >   3 [5]. The user-report series [7] has now landed in mm-unstable.
> >   Your guidance would help us plan: should the hardware sampler
> >   work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
> >   continue in parallel?
>
> Thank you for giving me a chance to clarify this, Ravi.
>
> For people who might not familiar with the ongoing roadmap, let me briefl=
y
> summarize the roadmap plan and the status first.  We plan to extend DAMON=
 for
> primitives other than page table Accessed-bits, such as AMD IBS, with thr=
ee
> milestones.
>
> The first two milestones are for developing an infrastructure that we can
> commonly use for non Accessed-bit features based extension.  In addition =
to the
> infrastructure, it will also provide an example of non-accessed bit based
> extension.  I'm working on the implementation of the first two milestones=
.  The
> community is providing feedback and reviews of the patches.
>
> We already completed the milestone 1, and I'm currently working on the
> milestone 2 implementation.  User-report series that Ravi has mentioned a=
bove
> is a part of milestone 2.  I'd call it milestone 1.5.  As also Ravi menti=
oned,
> it is already in mm.git, so I consider milestone 1.5 is nearly done.  I'm
> doing the remaining milestone 2 implementation.  Once it is done (ETA:
> LSFMMBPF'27), we can start milestone 3.
>
> Milestone 3 is for continued and parallel work for the extensions.  We pu=
t it
> after the milestone 2 because we believe the milestone 2 will deliver a c=
ommon
> infrastructure for the extensions, with an example of its usage.
>
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.  Nonethel=
ess
> I'd suggest to develope non-RFC versions after milestone 2, on top of the
> infrastructure that will be delivered by the milestone 2.
>
> Of course plans and schedules can always be adapted as needed.
>
> Please feel free to ask questions and add comments.
>

Thanks, Ravi, SJ, and everyone working on this.

Lian and I are moving the perf AUX kernel-consumer API forward.
I'm reworking the buffer ownership design based on the review
feedback and preparing the next version.
The DAMON ARM SPE backend is one consumer of that API.

Thanks,
Kunwu

> >
> > Thanks,
> > Ravi
> >
> > [1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan=
.Cameron@huawei.com/
> > [2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-=
v4-0-b03452e137f3@gmail.com/
> > [3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-k=
unwu.chan@gmail.com/
> > [4] https://github.com/ravis-opensrc/CXL-CHMU
> > [5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
> > [6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@li=
nux.dev/
> > [7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/
>
>
> Thanks,
> SJ

