Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88234606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV7CFmGg
Received: by kanga.kvack.org (Postfix)
	id A02BC6B05B2; Thu,  3 Dec 2026 00:10:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B4716B05B3; Thu,  3 Dec 2026 00:10:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F66F6B05B4; Thu,  3 Dec 2026 00:10:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6BD576B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:10:48 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EF4071405AC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:10:47 +0000 (UTC)
X-FDA: 85501496934.16.F6CA8D2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id F0D5D8000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:10:45 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mV7CFmGg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796274646;
	b=BRDazqMKVdxDUYf8P70yZ7ni1CJqi98OOSDiJ7YGaYftfcPxfaGYzOPi/oV3EG1l++2L+z
	sAS6uvPm9m0HXZgr40DDbOmz9LdxHuKSb6rh7gzQK0mU2d2JQq/0KtWEnNtoq9zcPe2g3g
	OJdpgn2UR4IeKgiQxjXaEoMRw78PZ+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796274646;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mzkwPtkM3ZFQOtrMZoXg9QLuo1gXmgSAhVECe9+JRc4=;
	b=IIpqSmCfBSPn80s7QFUzq/84XRlx/Ob5isnKRH27RE20BdPG8O8/zbk5r1iN47uHNAOv93
	GmzphOp7VdIMknIK5oTcUd8klHonnqQrJobqfvdp9KjjyC/uQS6bB9+3AeGauQjVaFR+a/
	4ouCzKRkkLQqg301fKrzkceNXxpRYY4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mV7CFmGg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 567974576F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:10:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3331F00923
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796274644;
	bh=mzkwPtkM3ZFQOtrMZoXg9QLuo1gXmgSAhVECe9+JRc4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mV7CFmGgQJXyx7Inkhsk7Ik2HyIyvkgLR6IBqjH5/3eFJzY0kNn/bz7T2d9rYueCg
	 BVemsji47T77eKXUfpyaLiIS/qqLegFavEmltsAzNBT4meqqpdZpxxWez+o6YRjJzV
	 allr8ITQEQJ1OIKltgPTCp3i9Lrfp9R2EyTZ2c4Xj6UKZ7LzTzuMVNhwYDJHPoJH0c
	 7vPbzKARcd6e1qGDmDgImZOcZJWJnVBH5/UB80Uj2ZixRIJ6MyFwig1BM2EWgc6ic+
	 qhm1CN6Cvx3PCtvmECYpCtPMV3ddjkEgFDzf3DE+xJdXGrrHryeUZK2+AGe9DOFNxo
	 j36iQhTDnNWPQ==
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921d556c05dso3400546d6.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 21:10:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVAjv2pxLXeatFuyC3FbFKlohYdyuwm4N56zQPwIx7/RqZgX7UxeRFvb7fo4ew9BQKCgKBZXJy0w==@kvack.org
X-Gm-Message-State: APuU4Z+weB/T/g4328dUdR4/FN8G9XRRiDK4tKymoz26w2wP/3gzqXqy
	07ss6m6tAUc1VTz2MJ4qXE59lkAmY+17n6YyLGgkSpeV2nuNov2QychwCP3/WLOX5TywgB0fX31
	DRasN84fG+xgZpu/z7h9ExV7aW4/l1eo=
X-Received: by 2002:a05:6214:29e6:b0:921:a5d8:a793 with SMTP id
 6a1803df08f44-921d4e71a9cmr15767596d6.28.1796274643584; Wed, 02 Dec 2026
 21:10:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com> <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com> <axDknU_Jp0asc1nS@google.com> <axDxrAla_MHEVROJ@google.com>
In-Reply-To: <axDxrAla_MHEVROJ@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 13:10:32 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>
X-Gm-Features: Aa3M54qQNR176DDnOxrXd-fUwom12ibDSqkVTzztA6cEp0XlXrHKbHcgDttEfLQ
Message-ID: <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Nanzhe Zhao <nzzhao@126.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 8np7ec8gj14ckqzzsu51mk51qsyqbcdu
X-Rspamd-Queue-Id: F0D5D8000E
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796274645-588161
X-HE-Meta: U2FsdGVkX182m3LeytojbnvL3QKQb44YSZEYsCeGWHoPfVb7Q1jty2npIzQBpCLAWr8nzPimka9zlqcixpmm8D1oJau+t4BayIAUwEGc9WUgFMEiO+9bDrAaXhiVZ4Ni3ihBw4zV0MJCfPyooEVEYWc8C5dmq3Lf2DKULj+i1qH7VtewrxOG+UmEovhDAhH+Y7yHcIwpDBl0karxbmLytFJ5YQy1YV0QJZjVMQecS3lx42irZ3wVSx02x2lPyHh/nrgDBZJhE69NxZttg/Dm+TlSmyOxOG7h4GiWzjhZoZ7R3YUe+RmtwjE3Bz9x2+z1DNCS3soEwR8RdUzxJ6evpzr2I7xsAsYtvEm2v3pgQTYaGhUwXfZQmq29hGOPP7vGOHgrHLMI/3y9g8HlRh3BTQArGd6TRoSJThOudLpXR0A3aaf1sy0YE/RnNpa+K9prpcyjz+rjuMAHD1cdeaflo2bMxs1JfOqGp+Kv45qPCrA4fwtci0V9sr3izm3jXHOgXGAGWbFQTzLzmFJ9t7KA/8sOj8m/kfGyKZJPksl9LrGL0jpers/Y3rEZKjZV803io+0dS1zFEhSeeA+mPjdNplw5DVS/bK7DgDQT7ONhwpN0hG6WY7xzGNSgDkYNbhBQ8aLEqads0Tx9MAR0kVBnzqAje6w9FGSp8wKWYQ2DsLkk00YFb8pVZfSdb3C6W8RlQp2UEwuQaNJN7PYvngxZ4cKElrUJmdnvhixYTKIr4abZRNnDOtjgqe7lOYXp9iAv/RfBNsu2B0qTZaEVXoLioMmTWe7Zb4UMi4rVckEvITJqLGheRHBc7tD+S3KbLkOQlFzokGFDWhaUOvWH3giJxFFv5aDtb5YQS3i6iJ1D5rzLWi9+Wnj8WsdoPpOYKWRpEWD7EQDFoetY0wpZZr0cnkZVgjCFw4TxXjndW4VCr/7bwy2fa9JrwhhbtRUBNB6l0i/+lqsG+ft+xL5Jig4
 cqk5pL9u
 xzBgttDaYRC54A36wfJbdSW1jm74mGpqtCR8J4ZcFNf+eges/h7jUoq/zpaaWgkIYHL5PCI1JH8zfMWiqShe75MEkNjVdH1+QOIBVo8f9TwUgvyn4pIRbBqWhh8Cqc0op3rx56t16p4nZWx7cVzBY72MQ86XYNUsnuFnf5E0tDgFPxVI3HUQX3gSGkDfQoMgU2EXh9TLzPAyWkKuzpmtBeqcAiUWwTZmPFXlU0+qAcaE8YtOxwxLii2qY/BYs7gzw1B7hFyCospv75AvdM3GcsF/Dq22PdkaaMlEHbliwfddoUH6evvirEoyobmLFd8c5jrAtxO8g2qN8LW9ua4BOXUsgTboaR5G0SaTu7oUF28ZgOK1oiOastjY3foGEnVZNnFi8gUZ5uDIza6I4U9DRxjtjxPyZ3n0cjTn3HZL2JQIbCYbasmJZ3nAS/VGkEsBq+IwSlKffURPTzUTwLLRes0f0vj1Nmgkuij6olAVnGdnyWQQke4XBGKtcfNY8ZRGRb5rkgh97DrH0OlGXvY1D3EBaKFeyKUj1372OqNKaNPyynSd4MthrO7c5M4jxmRSNaRDgmmj1mJF8RHish4AIzOPyotgPTuz4UvbfvW99Kb51P8w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 12:52=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/03 13:24), Sergey Senozhatsky wrote:
> [..]

>
>  static void __init zs_stat_init(void)
> @@ -1461,6 +1471,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle=
 *handle)
>         struct size_class *class;
>         int fullness;
>         struct zspage *zspage_to_free =3D NULL;
> +       bool kick_compact =3D false;
>
>         if (!zs_handle_is_allocated(handle))
>                 return;
> @@ -1481,6 +1492,10 @@ void zs_free(struct zs_pool *pool, struct zs_handl=
e *handle)
>                 } else {
>                         kick_deferred_free(pool);
>                 }
> +       } else if (READ_ONCE(pool->compact_threshold) &&
> +                  !delayed_work_pending(&pool->compact_work) &&
> +                  zs_class_can_compact(class)) {
> +               kick_compact =3D true;
>         }
>
>         spin_unlock(&class->lock);
> @@ -1488,6 +1503,8 @@ void zs_free(struct zs_pool *pool, struct zs_handle=
 *handle)
>         if (zspage_to_free) {
>                 __free_zspage_lockless(zspage_to_free);
>                 atomic_long_sub(class->pages_per_zspage, &pool->pages_all=
ocated);
> +       } else if (kick_compact) {
> +               kick_deferred_compact(pool);
>         }
>  }

Hi Sergey,

Thanks very much for the quick patch! I'm always amazed by how
quickly you come up with patches :-)

For both zram and zsmalloc deferred compaction, the kick is currently
in the free path (zs_free() or slot_free()). I wonder whether we
also need to kick compaction from the allocation path.

For example, if userspace triggers proactive swap-out but no swap-in
has occurred yet, would we miss the opportunity to kick compaction?

I think compaction after proactive swap-out (e.g., when an app moves
to the background) could be quite beneficial. It could also help
reduce future memory pressure by freeing physical pages earlier,
rather than deferring all automatic compaction until memory pressure
arises, as we currently do in mainline.

Thanks,
Barry

