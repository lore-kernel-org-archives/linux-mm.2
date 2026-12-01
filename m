Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2C2F606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Cm/s1JrN
Received: by kanga.kvack.org (Postfix)
	id D1DA86B00EF; Tue,  1 Dec 2026 00:17:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCF006B05B1; Tue,  1 Dec 2026 00:17:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE4176B05B2; Tue,  1 Dec 2026 00:17:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3AF326B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:17:16 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AC4A3140D37
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:17:15 +0000 (UTC)
X-FDA: 85494255630.05.5C040C7
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf07.hostedemail.com (Postfix) with ESMTP id C8E9340006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:17:13 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="Cm/s1JrN";
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf07.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796102234;
	b=wD2KIIdGHJq2wBTOWhKKDaBth+YXWxyoV2bItc4GMgW03cTWSBszk4qu507XPLUvV4aN5f
	Bw2d6694EH7diH3bcxJ0g2zMDZgjg1SMUzm3rU6cUiBmbRLUJ+OEbny1LpfR80X1URuBke
	jpZCOAz44GLlT63kWpzJCSdxytw4GPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796102234;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0A6cmVO5BKdTM3YLFhpTJdCv4od1D8+6BjEVpW38hrg=;
	b=2VovQmWcQAwVrej0y942OVJd4kVGpefailgUANl1yQiHLkRRxhJPEz+ZZ8uMfOpF1OE5Vi
	bffwDxDwoLx2rjECMvfpBc0mBHS3wvwMtoU1yaQWJlWNTfawod2ZMXzpT9+KT8pVfHJVa0
	EnGiOws+jwJU8wPzxV9Y2ozzvXwfPKs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="Cm/s1JrN";
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf07.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso4494922a12.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796102232; x=1796707032; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0A6cmVO5BKdTM3YLFhpTJdCv4od1D8+6BjEVpW38hrg=;
        b=Cm/s1JrNXHKQsrJJrC++SvImqe2r9d/YNDhdtcuM63sCh68YuUO6nRm0BiuBq8jC+8
         0pC2K34EHgKFmjqDGygFwFX9UPsMvn2Q0YO+G30T2FtbqoLzyUdEOBDS1t30COkllmvE
         ZHDQA5ZEjQLYXuRY/pE0sQeYI/hZi2PG7Vrp0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102232; x=1796707032;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0A6cmVO5BKdTM3YLFhpTJdCv4od1D8+6BjEVpW38hrg=;
        b=uAZd4/irFINPJgplRgAFZs9ZqJxgWy6yefmtbXazmYs6yehx2fE3RDwXtt33S8Bxit
         qcuxwUJmLa9Sh+gx5F1lQHd4ihhzAlgRHa0Xmx1MkSPcuVRarSsAy43C0rtTXAzX4hbe
         Ch7FZPI8hEdFcUHgFHrwo5XRVCWU61wQGKlfSvockp38et2xAZk/Kdt8BIJzFdO0frQV
         yOckpZImIqd/+Xx/VxXNeKocf42oQfM+dsJqA24awYwkdOlbQIlLAh1s3z6ZtX1RNiRN
         2NsK1W2ekrj+ufVAuoSQI6afGB+zs8Ak6Ely20YG+HWPY8NFcl/YITdGx80juFgejgb0
         wuHA==
X-Forwarded-Encrypted: i=1; AL+hErFwCBNzCKQM5mZ+x/geJZcpkizmcOoikXb1zWkk/I59WjbGUXK+KSehXjwU+Lt6vcDXlUOSIyaysA==@kvack.org
X-Gm-Message-State: APuU4Z+znlseR/VxR53rWeFRzVD7Jn9iLWx1fC7th2Jb7LN3fGP8uh1y
	ZJJV+I77Y7lKcE7XM1hzJ9lATJrKTEMlsLs8HKy0qCKqDGvnnuREsz3geVxT23YLzQ==
X-Gm-Gg: AZFdTZe3/n0/z0T4dqFS+DOa2KoQCeJ03LA9FVX35WdLbZ41EiJNCR/0+Nw6Br6tA8F
	yy8xFSVSsdvMzQWgKLX4vkH/1qkkgj73b5VwfBy+bgef+8NJwByip09s9hCVUseDHdj2gBsYQle
	geqyPeWLrRaP0Z3f0EkOAZQczKE5Bk3yjtKLEQ/oX5D3dX3TbTLjmYTZBWKLkimDJHySW2DCHGh
	XwiY4NtZvJVInKcbs6E6T1BL/ZVfGYKZkUs+7TpOfKRzxv1pdn6pKzsoO2l0cAszi2yLRFoW8Dh
	LKZcwFjgPwfTXDQz9V46G8eO6WdGMqZh/MlAzqYXxsTaJKiFV47doFK7K+/0f5wM6+CU7OxRPb/
	9NoMdrHNjPJRLasEYzUaihte2fxSvzBZWwnHr78J6hTQRrRYChdBi5cS0f7CeGqOcZd04g3RoJC
	P7RBCFCRuvtINpr4Xkyca8n86+c7f+vc+5SihIk/xMg9kFg4tGml/VS57zU9XL+C+nJchpYSDju
	RnDVpiyaLubKEWNktyP+MTapzyUVH53WgcDCevqYbrgZ2wD15d9jXpIYszGK3ZqF35ykxMleOve
	Qg9z355jSdt1vqHNeKZJQMwlgTPOuGGYp8ePgIKxbdiITUgya6wf1i7Kh6itEdxeONoQ
X-Received: by 2002:a17:90b:50:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b41c7b6044mr36932397a91.2.1796102232492;
        Mon, 30 Nov 2026 21:17:12 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm58759461a91.7.2026.11.30.21.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:17:11 -0800 (PST)
Date: Tue, 1 Dec 2026 14:17:06 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Chris Wiseman <chriswiseman@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] mm: zsmalloc: make shrinker compaction
 budget-aware
Message-ID: <aw5X4jq174p6GMti@google.com>
References: <CAKEwX=OUt4=wqDLiPvYuiTnkpuZYnszkuNQScNR93hHhVPRRGA@mail.gmail.com>
 <CAO9r8zMMGem-LTJQseT5xSSBjfr3UX2gzG_ftpw6+KF8m9v5yw@mail.gmail.com>
 <CAO9r8zOY1E7gCYnJZAfKvyHcbj8e2WVuXMqsaPGPsKR4-9itsg@mail.gmail.com>
 <18e53459a8013078.3137322e32332e3235332e313736.12c7b6.0000sendgmr@google.com>
 <avVVRYkIAQnLC_Yu@google.com>
 <18e8fb5c1c4d127f.3137322e32332e3235332e313736.289d37.0000sendgmr@google.com>
 <CAO9r8zOtL4t5pwQOE=SAWeg=k2TkhtNXgV6CJJGNTwuTebKpBQ@mail.gmail.com>
 <18e8fc17375582a2.3137322e32332e3235332e313736.2a6db6.0000sendgmr@google.com>
 <av0L2-OtxcWpQ09m@google.com>
 <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>
X-Stat-Signature: fgsf5b3yf6depbbn9zpbh9p6aoi9xy1o
X-Rspam-User:
X-Rspamd-Queue-Id: C8E9340006
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796102233-273936
X-HE-Meta: U2FsdGVkX1+mCTjyZ25XvEowRx85LxoqIBzn4d28LLa2DLXHxxQ7NBOS4GBl/RCDx510RI+7wWjDt12FgU+Q6fwNnJUOI8jUol7MYl5a0qRGtvdDUqrhoPfFb9tWn63D7Mxhw1+4n27mrqG50qZnw6xTndRV/gBYC0jt90rjT3bqLUpgUr6r02wWyDw87WhWIXKhDIA5RW7kELu+/AJP5nAQjzIu53LL37aZ2iATaYKSOAgrTaXSbcWAjQ3UjQHdr1qvygZd+1ecZESzh4UDNVanYT9bTRSAYsz6cSBEcSs2WmaRk0BPbJa31oIv2Kvy6N02q/MMSJT2j+VEiUSrnHaZ53qS0a78rxNlxBV+QwSZgVAG9JeP7+9wQC8ei4lU3FV46sJpCV88YA758pI3DjyiVnl07MbBusxR1w+fabx7pI6WQo82PoVbrwHHMtJZbGNiyQuv42BjeFby7gaemBl2L5zBhlFs9sQWVfIYFJrbdwI0VjiFEJk9fJAv1sjmqcQqZGTNll7JndnOsj/vtPSrGcrLo+EwXOf/3E8O5/DcNRllFbtCNOg1FIxOd+BP71Lz+PT3R7rfBvxuw4FT6FApVOoqsrV0F3xiQfzr0k6tGqM2rVhGT2dnV0KBCs+WipnHeuuM0ezl5YD6Hc71TdHns+4wwTY4WsRI9FySvb787cmw/KtIKaX4B+8oOhWOV8+dufRwJkjARvxmfZiF3GksRelgEqrvsP5V3RFa9NTBAlJxBOTb2dFwkvFYHAlz9QpwSLkdkdJJkp01dYSz3UTVFl/SKWCaH/FSPuf+yrvSjvYku3/cIhXEPRqQzVvAN/vOSzSVOOnS5pZOhbH4WsCfH3IHCE5WR5nDvuBvAgiTLJuZAdNGgnQ7GB7MYNdsuLYcM9SzBPQcByJbqNIMyHUWSq4DKU1V8nhD83fwgv7FPM0QJgbTjzGFtMrAmXCpVFa66UBZyCIM0+DfpKO
 SQ0iwvc4
 qTCwxpABiwfEinNvtWqA7DX8LIx5OGroqP6N+fWh9pb8u1TEOFAAOi3ufuLSCwrVRjGj8uqdavOQTk00OmVqoXNjiNIWPcjTD/t6tHO/wh5YdXNIt2Q6VwdvYH2qkyNmm5k5tUJlUnR6C03bItxbI4/dBk0o+WXYWEy+ZlyAmErSzAQ7n7gwFUMZEqkjM2DnAtgr8WHZuvDHDoy8EkGaF0BEDXtXx0o0IY/ppX0/2ToGVLLGZaYt45s+oUW0hHtzeE37no0KSIcJ/5jJXwRxXAG58Cg42QvsHDtudX8Ym2PjwgKEnNuqMK0Q6L4gG8+lqkTLHBB6NoUgdWCB4tJqjtDcW4FJVc3H8Aly/Dt9cs48SSPOSCuN4BAvVG/Cn1mM673CqkkYnnjQGZR/kZk62BYn1W8Yg1pINygNvhb6yWeZtXL6vAx6nF00P75C7FGZKnA8YEorFvur0RKE6mo50F0O/0XW5nLMmxF+f8PmKEzyctxXVkOBOd4IShh/+Bwf41nlLYqsH8lEZ9l3mLSTydo1Q1lhtim+lrt3FSTUnvBrxWmsXUXDTzH4T3kYMJy9Y513UO09ViwkO9dhUjwID2U4sVrJDTIsiNYjUHe3S6FMsiBcE634FcnXmwq/5HF6OVPpDe2vpPURD5zYL/tuxNJ9pGkl2ccXfYsEPbMqWKHUfMBpDeQY2aNvWDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/11/18 03:19), Chris Wiseman wrote:
> On Wed, Nov 18, 2026 at 11:25 AM Sergey Senozhatsky <senozhatsky@chromium.org> wrote:
> > On (26/11/18 00:27), Chris Wiseman wrote:
> > > Nhat / Johannes / Sergey - good with a 2-patch series that just removes
> > > the zsmalloc shrinker and adds the unlocked zs_can_compact() pre-check
> > > for manual zram compaction?
> >
> > If there is no shrinker now then does unlocked zs_can_compact() matter
> > that much?  I assume zs_can_compact() is now called only from external
> > code, so it's not expected to be executed nearly as often as before, or
> > is there some other reason to make it unlocked?
> 
> Ha, fair enough - started this whole thread trying to shave 70 us off
> the shrinker and somehow talked ourselves into deleting the whole thing.
> Definitely not worth adding lockless reads just for the occasional
> manual zram compact.
> 
> Happy to drop the pre-check and just send a single patch removing the
> zsmalloc shrinker once Nhat and Johannes are good with it.

Nhat, Yosry, are you fine with zsmalloc shrinker removal?
If so, let's land it.

