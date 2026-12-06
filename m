Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A0B0606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBKQ09u2
Received: by kanga.kvack.org (Postfix)
	id 82E6E6B00EF; Sat,  5 Dec 2026 23:59:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DF2C6B05B1; Sat,  5 Dec 2026 23:59:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F4AF6B05B2; Sat,  5 Dec 2026 23:59:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4CE0F6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:59:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4D904C074C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:59:08 +0000 (UTC)
X-FDA: 85512353976.06.F9F155D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 57E96140005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:59:06 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kBKQ09u2;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796533146;
	b=QDi1zD0gRd7xo/MnUqwCuZFcnqPyKxR7/loY9j6ThpGxeoCAoaevPMnz6bQRvf3Hb3u8hx
	jDFYIix7Pf6GQCQ3u40Xqh/TpRzdL+rrWCoa+hYqamYrvrWwgMZ3lP9T+XIjojZa4yPopT
	mddOp/iKEdKSpdxyx+4yqUW43/zEuJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796533146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=weH916IXHdYDhupPKNsQADfS4NMmM7CJV2JyZYJM9fg=;
	b=iGKLmPOoq2IVTkQZo5/FsvOppVNLbNKdsONdG5hyVNJXiij4rcdwnMA/rGVcwRSTzG1tWs
	XOoQSZ/mlQgYu3ei5ZXBpRvXiwuBy+0BuK1SpfbBIbLAPtmouHRKc5zgbRT/+bG7aGgjQ6
	hwFjVhNCdILZheukEbZnH7L9GEGum6g=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kBKQ09u2;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A556243C1C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:59:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6F21F00A11
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533144;
	bh=weH916IXHdYDhupPKNsQADfS4NMmM7CJV2JyZYJM9fg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kBKQ09u2vP940y1cA7FOQv9/r0mTDWiuTHOYe85Sr3/lkmhA8+Lqi1sHRjbCGACBN
	 SMPrIXLlnSIqIER/nO/hAaYqovF/13d4GdGeT6mkcjIZPAzghyWUxcwmqiloMFGSg5
	 W2BIo2hWu1TY3zyKsA1+UvPY7I9yjYR9v/rlehGSFFaPrI9JJhd22X1+V06qjj1DhV
	 vC+K93mH5PoBgNrgSijdUVyXnNgTKkupa/vQ9yEPsKK0+TqTOAbCt2cxp1bHa8P3ip
	 kOqTVnnLS/HzE+VKk8wr8QlDxdalwwd4RWmiPUSf+WR1gFCGXPh2MFfwfJwEGH8AAr
	 xGf44IPIvHuaQ==
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-536c8f958d7so17620001cf.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 20:59:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFTPbOMzoqo0dYwRzZABTNS1qdAb1eNqNAKsZPXx5/HJMyvWEpgyfrFGtJzFmLIrX5ye5Xvr9PXqA==@kvack.org
X-Gm-Message-State: APuU4Z+D45vEhiIsDj0BHrYS/tg3XGGC9A7y8bL5sAtv28MkBS80nj3L
	2VDYk8qCJG+RF0ejH/dtTcAjAbPOkgabZIQLoJYlBZQL04Mus2lV+M2u4kg28HqC6fx+/4lxirg
	CeaKjUdAnuNHEJIZkTr7ZGMD4uvEN0es=
X-Received: by 2002:a05:620a:454c:b0:93e:c12c:fbcd with SMTP id
 af79cd13be357-94a82dfe0e6mr1056545085a.73.1796533143888; Sat, 05 Dec 2026
 20:59:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com> <axTcYGKlBli05jpe@google.com>
In-Reply-To: <axTcYGKlBli05jpe@google.com>
From: Barry Song <baohua@kernel.org>
Date: Sun, 6 Dec 2026 12:58:53 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
X-Gm-Features: Aa3M54pUfpbO6qUiU_eXv1IuJ8h-gqyPS3dXurklMvBa-5xX9jtKL2wul-sSL9E
Message-ID: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Jens Axboe <axboe@kernel.dk>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: zq8gbotjuzhizc87hnagmpjczzn1qqmq
X-Rspam-User:
X-Rspamd-Queue-Id: 57E96140005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796533146-244960
X-HE-Meta: U2FsdGVkX19WQLMYek7Yw99Y2FHVEJXN3qO3ceMyMa7OKJ7T2ZY3+o5mkDcrFGRUsdzXmyqUb90Ce5egNT2cO6r0rcdbqbcz8ilpMizkxNZkYEAa66yi5YrkvF7H+7ZJpMQ3X+oyc2Ul7WmPxOjpDZaTC5RKwwlJbwvZhWWa6/mfHICxAlfsqfmX06bAtCnKVhrsPhuVMYoNinrUaTnX/uIi/LX0TLjMthi0tdX5v3mPS+RbbfClk5Z2igEUnFMRrph94BgNJz9ljmOOkMsjL+0YcIHXWbKtdpN30WobcTUCSUYgNZJqhD3HbKnNDc5AFvWJ/Jp6RaqVVpCjlcqF7qyyyVmKXRpcrsP3HcyajcpAFAkTstuttS90jbNFpTu7RsCS5LzTSrW9Qj4cq3Jhgx7u/0aFW3P5kHlWH4GSqM+Y0Jlute3iSizQC6LDXaSrf7sk1FvEyBUqQuIxW4r7z+sqyrdXxuBoqpcWRXt/r+SaTVP5UhxPJJwYo27E0smC1Hi8x9A0fa9T860ssRHUTKrWw4/xYWTvnkh/OQGWns4x10fEQSV5uhL7roNTGLG3icwJlChc/1qRo8pt5W/90OGrAHOwD6sr50+TBtFsHWBZ8WQFGfNgBDRvTn8RSKJk1ediaw5jgXCTyzsp5e4tUptNrUOn/XFP2DXy5twXMlKuZUjtxtu6X7kJ5BrVI8xnGIYXchA/UgWsyQjwToMMjv8dcJvfovD7GtogmEXE6aiQcnXkRS92j9RwTZLZ0+g6c99P9QKQn1HFd8EbHbUVOPyTJuipLH6PCw6YSMXhQiusSXAjXF0jcdLRZgd10mV1aOzYPOcl2OSvY3hazLZ2upscEkMDXZq2EIld6/3+gHRe5YlEeZYmBFS3SrxTwk/CmQ2iMTxaTGY538nG8EqHBBkTzZlEwmBi12B5wywqwuz/ZdHY/PmPfAwhOY3QJj3ih4jnvF9Ua6Mx6dRr2ZY
 zXUMm6Kn
 eNPC14zxm/U/BBNJwe5rPEuRadSUaWi3Kj/x6HKkSW8Dt4+Y9G6YqHOqKg0Zunfq6p0HhuKiNkcbGKO5pWDVU0cJzg++zfitksSivRSB5lgUPXuSqsKHNBAskdm+iE7+rKDQn6zhiXXwd0j3UeonNs/w7oblicfqJQo4Lub+rufNoaXVrmq215VBXCSt7VOxIecrB+2j8fDgy504wJKeo2dRX/4LTyKCKsNC5kFgvkHbq5wiaJnnDtn5h+M8C8xQ7WVay5XdU1WttdpEsQ4l7d5VAkGB2f2/LVUYcqp70N5dfNf91UO8d+xWyqeS8UuqsYdQwkFOUYtgPFFpOjhylSZOifdXPqwpOSMGkMS1F/AUERB0T2eFN5GTxYnbZBt2Rv0hUo5EhBhg//oC0NZ8T0tzaeR0F3AtbR60ZeZX9Zo8GpiLTDpq5HbGpGJc8nooxbefov+snddnP5epGntJPfDaHH6ZgFujhcFvlHk8sriFekXK1YuTJvOjqUylJq47S4OLO3Oc2b1cMZFltsKA1+dUSE4zuyQcL7Zwg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 11:55=E2=80=AFAM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/04 11:56), Hongfeng Chen wrote:
> [..]
> > @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum z=
ram_pcpu_stat item,
> >  {
> >       struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> >
> > -     local64_add(amount, &stats->stat[item]);
> > +     WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
> >       put_cpu_ptr(zram->pcpu_stats);
> >  }
> >
> > @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum z=
ram_pcpu_stat item,
> >  {
> >       struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> >
> > -     local64_sub(amount, &stats->stat[item]);
> > +     WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
> >       put_cpu_ptr(zram->pcpu_stats);
>
> How about __local64_add() / __local64_sub()?

Makes sense to me, thanks!

> Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?

I don't think so if there are cross-CPU reads. get_cpu_ptr()
only disables preemption on the local CPU and doesn't prevent
other CPUs from concurrently reading the counter. A remote
CPU could still observe a torn 64-bit value on a 32-bit
architecture.

Indeed, we do have cross-CPU reads:

static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
{
        struct zram_pcpu_stats *stats;
        s64 sum =3D 0;
        int cpu;

        for_each_possible_cpu(cpu) {
                stats =3D per_cpu_ptr(zram->pcpu_stats, cpu);
                sum +=3D local64_read(&stats->stat[item]);
        }

        return sum < 0 ? 0 : sum;
}

Thanks,
Barry

