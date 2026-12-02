Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA72B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPGfNg7U
Received: by kanga.kvack.org (Postfix)
	id C6CE06B05EB; Wed,  2 Dec 2026 05:21:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C44566B0674; Wed,  2 Dec 2026 05:21:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B812F6B067F; Wed,  2 Dec 2026 05:21:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9CE476B05EB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:21:49 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 39ADB1A0246
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:21:49 +0000 (UTC)
X-FDA: 85498651938.21.C72A62E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4E52C100007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:21:47 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OPGfNg7U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796206907;
	b=EZUyiLTQhJqYYju3BpdFva2ZY7n3SIzuJmrSxAeOF3MrWbnvOn+4R8l5HitAajeyJoRpx2
	ygs1I7KaJ6XHMUnaDmaZkAzA3D1iwRovUbYD7q7mDEMrzRLyoR8ugVrZ0bWDFMZIsv5bqw
	9colZrTZ8WKe4315yIEnzWqeFC3Nk7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AphkYdvHoiNnblcq/+1zaMEasQO8iIR2eysboXM2kBs=;
	b=5BGFGeM9cv4SBEfFjU56KtI28WfP6gkJv3IaDHvtIaeRXzRAZB2hl/sLuuC6HSJs5mr6K3
	ctPGzNJpgvaSSxzHWYRlK515mUR8CcgeKL0CyHHlBwJLh9eyMAK0AoOenFGCTUX5zH1Hes
	VXxCqpCl4I7on6/3OzHPNTConDMPB6g=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OPGfNg7U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71132456D5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:21:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4D11F0089F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206906;
	bh=AphkYdvHoiNnblcq/+1zaMEasQO8iIR2eysboXM2kBs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OPGfNg7UnKyzIesS8iuTyWpvq2D93+xJibHqF8+LJCDZHQPnLhm6jy+dtAgcIl5nU
	 6sassiXGTzi5ZJkdkhiHE7M9xo1NuwS4dfEEIbyKAz57z/VevaqKvt0/MV8aL+u841
	 tJVbiS97V67bPaUkn0SAOxrxnhjNTJPESjPzM5C8w43y+zLa78S1iGRAvzgRePhFA4
	 aeK0ZmK+iuxfsPja9Q+HJfxooGjyWinLSWhZq5kwLDavMuVZY5B8hbME9/4xM5xEfN
	 s1OsScODpegElpM3ToW2Ow/5OZSlfiALHKsr6HuxbOsrHMOAjfFfx3Vn8hrPZkyu3E
	 5SS/IjqFaIUbg==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949657a20d7so1145445285a.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 02:21:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0KdjSF6xfxZwLUGRg1onELjJkEljJsGQ8yEihLasYu1SH5TR4+FF0sw+VKHmuiVi/kYUwcq+7ig==@kvack.org
X-Gm-Message-State: APuU4Z/3IxIGk3kuuXHgpdVhNvPNvyWeP9YKj39ZPMetFPN+pBZ5xzbJ
	h8YvqIBxZs6fj0H+OpqAiWK2Juwz8WMdTPHdu43fJZxgOBVVf8EdjL+A3cbrS3qI4qm+jHbX9gI
	y8wpJP2js1BPI2/UsIFG32tyIgUkD/nM=
X-Received: by 2002:a05:620a:1996:b0:949:4a96:aec7 with SMTP id
 af79cd13be357-949ba95e8ffmr6908062685a.28.1796206905661; Wed, 02 Dec 2026
 02:21:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com> <aw_SotsMY3wHiNcQ@google.com>
In-Reply-To: <aw_SotsMY3wHiNcQ@google.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 18:21:34 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
X-Gm-Features: Aa3M54pCUs06LZMufkLL8on8pGboJ2Xg-AvXjXg17hzCR0YF9a-K5h00WDyYyvg
Message-ID: <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: f348put4aij7x18e4irnpwq58ynohntf
X-Rspam-User:
X-Rspamd-Queue-Id: 4E52C100007
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796206907-970864
X-HE-Meta: U2FsdGVkX1+XouTfuUrUBVjO7UwxWlb5r/ge7HP79u4tmDHe1wmfJjgiJelwKiOZU7z6wVBuxQL/f+M7MH/0BzwFcxxhycbgkmbd0qR9eHAQVi6AyFxuG214pTaay6/ZRrVY8P10z35Yz9Od/TXuE4auCir/9z52wrSy+J6tv40LFSgzvx85KE1TCFyQYkpJaDc5kQZXAzwBwAuIyWxZxsGV/JqGB5fkVBMCNv8c3II4higDgsxmiI6VK41u0nJJpaeD8PGyrkOPgxQbweUu5213EuiMyutNA6Q+UwmVqR61W5S0VH5doHRBq7vcDTd4IZv3rNBi2IMvVVzpQZdvngi6UuNK5B6fGXVLBZG5/7QTTt/6skkjlcWcKhqJWUSOzUCvh8FYILU9+hcIhZ6I9jZ+VfLD4ghPWoayXUAEQt0rR1PeQaF2MbxT5mJ+FL/3dxCFNGOACvT9bRIeXe4CDB96yEEkEJfxYFiQCUXlN6LkzM7hB1zxVhk7Y6guuqkYkCN6WpqtktTpTithIkjfG+ISgoHVikI2kyzvmbxm2Ino0UpwgSgPZ6aQp/3iwx6/mjEzAWkO1BrMFbbvoPnvxqDhIGUQ8Zt/KYt3alTE5wIQT03txRkmv685T4YIPI9nzxKtpy23t+9St3YSWLuTJt1TcgUviV/6RQs04MvTryBg0E+Mw9nCLyC1JDKAPinNGmVaHboQ/y9D4UAoVz6h0+MNlTjr0iXfodj/oUDVSqlvfnHHuxwk3PTXYKhu2nPcejFfVsBOQsc96TwwjB7Eiev3onguAjcHy1BYvqESV3DyffFdnSPMbAnlSErAcEwj47gJ2TAuRke0g1XaRh9ZPZGtfZBPvXVdFy2O1cDfaxT/S/wNm5RYPcPZY0oQrbDqNQB/QdKo+KQRFB5BUjeJFCGVuMHgbGdu82ziA1NduKTI7i/G2VHukZCLYVMaCe5EXVgultOJOlX1HbDZhFP
 cWf+itv8
 9Eb91ixHecIjQvWHDaYIPTJdNgb84/OppaRnJFCvSKCKR2ug+3AkAV0Mm0DiYPfRIm0x7S35Ze30h9Zc7P2VYWVPSQXbX/jf1BUbJ55XpimqxbIMu6zT/1E8yNnmrKqH4XMk2j8eK2mGW5Zg4/XOP2EhklG4i3VRZX+cP/P4g9qyExelBOI78zDTstXE9fhtvzMe7GpAIJEREPCmSGNw1fk7PJ8TpxG40fF0mCjGLeY8xoty6wPICazy0tULvdNtxMGThumdaApfvMTjCzCagaOs4nIuntlLiwyfs32NGt7JnHkVzcVLeOrgBcD9R25TBWxpfpFq5OwUNmKZPnConcrODB9mjQgWv7qU1fQyZ86OG7RgyDudMDHep8CEre+9/EWJua0Jj2o/d1+3UDjcV2TccHGE265udXhL0H1+brw1XjRSoYaur2GZXAwttzMh2Ur4Ad7BOBlp+nqnPZNhzgm9abTLuTBeITJkY/qdKawzsTWUeRKWTL3ryk5jVWMqAorfpQW/hcsIcL0V7Ey2cQZdWsEj5T1CtwImZqZot//y8/BeBRnhzer6jLMPkQL1X33stU+TVrquJ8Tnen/qdgUq2v6PDs+MPl8jo7Mc0W0jRtp8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:14=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/02 15:04), Barry Song wrote:
> > > zsmalloc registers a shrinker to run automatic pool compaction under
> > > memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> > > ignores sc->nr_to_scan and compacts every size class, taking
> > > write_lock(&pool->lock) and per-class locks (dropping them only when =
a
> > > destination zspage fills or pool->lock is contended).  During active
> > > memory pressure, swap-out allocates concurrently from the same size
> > > classes, so physical pages freed by mid-swap compaction are immediate=
ly
> > > reallocated.  Incoming swap-out refills free slots on its own, while
> > > shrinker compaction contends with page faults and swap-out.
> > >
> > > In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> > > 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> > > QEMU shows that removing the shrinker eliminates mid-swap compaction
> > > churn without increasing active pool memory usage for either zram or
> > > zswap, and cuts zswap page-fault latency under active swap-out:
> > >
> > > ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-ou=
t):
> > >
> > >                                        Before      After
> > >   Pages compacted mid-swap              2,218          0
> > >   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
> > >   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
> > >
> > > ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
> > >
> > >                                        Before      After
> > >   Active swap-out pool size           95.9 MB    95.1 MB
> > >   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
> > >   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
> > >
> > > For zram, userspace can still trigger compaction explicitly via
> > > /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> > > pages_compacted now reflects manual compaction only.  For zswap, the
> > > shrinker only reduced pool size after new swap-outs stopped; as
> > > discussed on the RFC thread, reclaim-time compaction hurts active fau=
lt
> > > latency without reducing active pool size, and any proactive compacti=
on
> > > interface for zswap can be evaluated separately.
> >
> > Hi Chris, Xueyuan and all,
> >
> > Thanks for the patch and the report. Just curious, do we need
> > userspace-triggered proactive compaction
>
> Wouldn't hurt to keep it around, I guess.  But maybe can NOOP it
> in the future (removing zram device attributes is a bit difficult,
> we usually give around 3-5 years of deprecation cooldown period
> before removal.)

Hi Sergey,

Thanks for your reply. Sorry, I might not have expressed my question
clearly. Here is what I meant:

We used to have automatic compaction through the shrinker. Now that
we have removed it, do we still expect compaction to be triggered,
either automatically or manually by writing to the zram sysfs
attribute?

I know the changelog already says:

" Testing on ARM64 QEMU shows that removing the shrinker eliminates
 mid-swap compaction churn without increasing active pool memory
 usage for either zram or zswap."

But what about periods when swap-out is not active? Would compaction
still be beneficial in those cases?

Thanks,
Barry

