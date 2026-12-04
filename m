Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AA42606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTdHnCKT
Received: by kanga.kvack.org (Postfix)
	id 3FFD56B00EF; Thu,  3 Dec 2026 23:15:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B0CB6B05B1; Thu,  3 Dec 2026 23:15:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29F4A6B05B2; Thu,  3 Dec 2026 23:15:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B3D1A6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:15:38 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1E45F1C30F3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:15:38 +0000 (UTC)
X-FDA: 85504986756.08.323BE59
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 37C7410000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:15:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FTdHnCKT;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796357736;
	b=xbB+LBZCaZneqH6MVHweCD6dQbdcKyHShYmLqQNvfcmTBKeqKFzNgIUaDwCGbDQFpJQq9A
	hi5O1DBNkEEO0hqJmh345HEcGsz+Gj16oHDKf71YC4cZSpK9PIztccnssfVa+BOXQuSVlb
	rqNM9MEO4oSc4/3GJA9pttuuPH8zfOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LthKFrs5DQOJWphxV8EewzpR3qIXLf2oxa9XMKebgDQ=;
	b=4vx/4Q1T+uV1DXj7KglhSRx+hXO+a6ejrSpImW2ahXIj77kHpePhy1kGPZZqusVvtwMp3h
	C2C5rMtmIHFjtW/j8znLjMSbxkOC2qYavqC8+6mhvatOx9MIwQAGN6eOrgy/HGrmT0Se3w
	nyzUy2SbhD74bkYI4Y3mhLbxS/bMUMk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FTdHnCKT;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 375DC60606
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:15:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E501F00933
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796357734;
	bh=LthKFrs5DQOJWphxV8EewzpR3qIXLf2oxa9XMKebgDQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FTdHnCKToaBh+fV1+Arn6QpnS38r5Yxlubk/MV33F5BGZ6mgv36awP68bc+LDLQrY
	 Ep/fBI3nPXBjDd7fLMl8ePi6MCNDrnru8ZC4n5rFYZPiLbrA13FVwr5HNcL7VlFjI6
	 71Zhk+SAEIFMZxZB43h0zlTkKcJLkbcFx/K6m45bPXdJLzLE6Qt409/lt4WB6PiDyg
	 UBCvXHinDW+LjMVDWV0gwIYf7AeL5KOd3iyeSZ3csx4hGObh76Watd/EkxIC12isGL
	 LuaQOuFe+5SPrx/pVK1DGaAqQbgan6+9Jygh3oA/vFGwa/ke55qg6+aLyzU0k3IWN/
	 r1CSuUp57J78A==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7cf5badbso68747885a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 20:15:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHwSCJyti00ZRFYCVuIH0CgyXZoiiZc6Jwfr919lKzbzqvcXV6VGg4R259iDRf6AHefzYKckP6DAA==@kvack.org
X-Gm-Message-State: APuU4Z8aDp3sH5OgfW+qv6210Atu5mWOKRniSpngAJAeAz6iYQhhIIXb
	bHxeEMCHsY6VjMzep486Ulvbioti8YaaoZ0SRYlij4OYYVI+YYjkoWSkV2WQG9fjwWgbWgtaQGz
	QWfmFZ92GtgeM25L1FPHTKaI2dFUyV08=
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id
 af79cd13be357-94a8277abb8mr123365485a.12.1796357734303; Thu, 03 Dec 2026
 20:15:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123054746.2579253-3-senozhatsky@chromium.org> <20261204035642.582133-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261204035642.582133-1-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 12:15:22 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
X-Gm-Features: Aa3M54rb9FVMMsRVXsj8j97YyF5ymiioTUbeljYDweKkXe9Etd7kYow1DlDI3pk
Message-ID: <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Jens Axboe <axboe@kernel.dk>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 37C7410000A
X-Stat-Signature: dpg1ysn195459eoany4remuw5sggj6jb
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796357736-150686
X-HE-Meta: U2FsdGVkX1/388RkrreMltGn0o0lXjRosk2gwQybRq/n2R28bZfOjzZqQHFPBCi6FcN99vWt9MHy2afM50KY4nx0BHVJMhDxsEVn8lkxd/J0pGYC+Z3B5wC2zuBr/Wxvg8YizuRJc0rS1+GLH4Hdt0KOt+WpnXPPV2LuEifcIRbkUZR1srRYaeNOwtHZaRJmzIE8pa3j3wVDubQ0y1tTVZO8Ow2g+JafYnFrijgGH5pyGM+lJDO5tDV97pTd8Qf6kcjl8xGtK1caModw3fWh1eIBfCoapEvmx5o+3hY3JG+JG+Jw26ArjsRHQXrXEOGZNuMVpgDqNo0/SVZfoPowM/DUOBFZGHrdLvErzURrMzryW9dTF9UC4OjyJr1HqFN+vzOnl41UBmMg9x6uciPGZFFY8aYCOM/ujEBiNbk01UbBj4mM/FlEIwATvoBawX+KnT8f08zIN+zucC1+KYKDIFj4iXBCFl/UgWqEpljOVZw5oP5So+gC/SOqBLhxRw8AbC/OB392XrfYsQx14sfNnXQZF0cm0V0EjotFCznAJO/146zJNos+njvreNZxF7pdk9gI6jxtBUFeTct0sSFc94i8iGx9DwRS89JWVajfFgaYnTtmgfY3yG3BgXxte/o9Hf8M2TNwr97zgAbAbTngcP6CmUByE+BVcWW4bgXf1odxYTz9Jwotwj2xxRGV6k7NeTAXp34cQjZqsEwvF2MeayuEEoNBJ3s7bG6YWbhusVRtLFMsLgdTC+QmMDXp1QfwpJjlPdFJjRGOAVSUfjk9L7vm4WPkbTXLSKppHUqj9VKEO2csdDo2caIjz4njaoHX/WWV6DrxJPr10Eetc1NI4pDXwO4tjBnFhkxcF37tO3z8PoY/Pn/izgRxFgNuTVpSFkVOmI6eUFYPMO7rMHdTKjF1hGc9VgZZBRJr5uP0pAbpomQuc15MLcwE+XJn3wXXH0RQ/EKRXtgNkziYdNg
 4AX6XBq3
 K9SD+XQq5+MwPIo4DHUXHgE/gvvFnHeDGbmRqkjPoqYKVcTXgM3SuW+5FinOC9EcGst52iOu7PMWejJ+YySL9BU6qwDlP40NyprAwbAJLix2VhCMXIxNBD1Ki9yBamqpzCAjw3MNOdHYx+G+mB0Mn/vYy5z2seEcpEMzPz6dSCni+hkxfPSi+vWPopjJI5Na+vw697gMSLeRL34P4q/S7tyEPy1QnXzDBTOjlMToxNkGfHFvyc4G1rgfs9BKJLw2/3FL09q3jmMQ1FeOu7F7p+fpIvPrKe3Oi+bEfBCpEruQyoHds1iaZ8lGjhgqZ87SQWWWQjZh7W1ew+FpFWo/D8l1yTYqCgPMHbamoQenT7Ku5EXLifESOklp4nYIzD/sLn5ZGwsFY92mIY8rp2FqZ44qYwq2AtY9a2SPfc4plgprnE3IP/9WWx2cZqrDVlpvXNREpsJTYgSp+ZmhNiBj7SR79s7Rw6azPRFOFEl5KQpNftckwE8uA1dQzzTjRDQgUIYsoye0DFLmIMtxsE7yr+3aYoQxRUoAFlsTwIk36dTylBRU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 11:56=E2=80=AFAM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
> [..]
> > +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > +                       s64 amount)
> > +{
> > +     struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> > +
> > +     local64_add(amount, &stats->stat[item]);
> > +     put_cpu_ptr(zram->pcpu_stats);
> > +}
>
> On x86 local64_add() is an add without the LOCK prefix, but on arm64,
> which has no asm/local.h, it is a full atomic64_add(), and this patch
> makes munmap() slower there.

Right. On x86, an RMW operation can be performed in a single
instruction, which is atomic with respect to the local CPU.
A LOCK prefix is needed to guarantee atomicity across CPUs
for ordinary RMW instructions.

On arm64, we have to rely on atomic instructions or disable
preemption for CPU-local RMW operations.

In your case, get_cpu_ptr() already disables preemption, so I
think it's safe to switch to non-atomic operations on both x86
and arm64, assuming there are no concurrent accesses from
interrupt contexts.

Hi Sergey,
Could we squash Hongfeng's change into your original patch?

Thanks,
Barry

