Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A29E4606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8Z66m0C
Received: by kanga.kvack.org (Postfix)
	id 93EA26B0717; Thu, 10 Dec 2026 01:46:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C86C6B0719; Thu, 10 Dec 2026 01:46:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 790756B071A; Thu, 10 Dec 2026 01:46:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B856A6B0717
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:46:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 381171C3F5E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:46:48 +0000 (UTC)
X-FDA: 85527140496.15.542A1B9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 815D640009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:46:46 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R8Z66m0C;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796885206;
	b=Uz+9DMbWNtOnmUhAtBNS+g5l4ts/j8MJR5h0jbmYCX9gj4pbPR7N1FwhfFL85TvqiH0F3d
	RPO76pmnCCPX5+vof3p52EDIVrVkekejD9JSsAv0T52Euq8M3P0DpV4bt7s1yGB51oNs0Y
	xPPLfOIojkPA+lXhWZFHOTmmzzMbqkM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796885206;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=otArc1APzvv7y6CvbbvA/lf3LSeWgbpxhl8Grzg/bD4=;
	b=vASC1oNguDlnTXMgbEFe1ZU5NVl7B99eTUdEMQq4XFd/Ol1Qa4LxJV2V1G4Shp/oWlKmMB
	MwMDaWVyeoV+GD19p1p2Iym0VPIap6XljI2LSgm+OoG/FS7Dhz33+vJ1on76yd7PBXUhV5
	gmcGL6ucKsVq3KLyJtq1/D5jRKbDdNc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R8Z66m0C;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2EAC4395D;
	Thu, 10 Dec 2026 06:46:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ACA21F00A06;
	Thu, 10 Dec 2026 06:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885205;
	bh=otArc1APzvv7y6CvbbvA/lf3LSeWgbpxhl8Grzg/bD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R8Z66m0COBNhi0nDgoCtDA+N97Vo7GNhKUJq2xgdxiRJcw8M1mUYDKQsdlO7oflZR
	 apLPXsCNwNVUPvksyob1WCwU5dHhrFWzAtpl6bGGj0OGIveJjEvvGYVQRZz9ebZOZa
	 lajNW7LBiR1RzaI3cyTJn339YT/Fqz4u8nzTOTvL5S2OaZktUtkBG2h63i3Ts96BxM
	 j51xdiHGGsVSUCZabQcXQQT4xnedVwZqgYNwgMNcT2WfTzQIBXKQvLXZhV3Dmw+tDq
	 3QVWC4gS6zbvpIRcp0Jkb3gXsbB+aTCTsZcd6MzS1Ckj8RduGFSFcnqecDuIuVttjx
	 hPev6YIUFbieQ==
Message-ID: <sashiko-outbox-260339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, "Chris
 Wiseman" <chriswiseman@google.com>, linux-mm@kvack.org
In-Reply-To: <20261209064551.1637354-6-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
 <20261209064551.1637354-6-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:46:44 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 815D640009
X-Stat-Signature: cyyq6feau738hfyzdyhf1iwg5pembyzb
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796885206-556116
X-HE-Meta: U2FsdGVkX18yihgg/+4yHurr2NMoIXT/E0LNh9dsWuDCUmWQMdphOhNTf8HUdOVuX3FIW+nEJKvdiSM6PnFdQ0t25VcqwD8uyzfUCIVElvu1D4ale3Oh6NgwLqLjep7EXMcblEFXxT1PTYNk0FJZ2iNS+WioZjP3gDKeYkfxNFywHxTvoC40LPT6LgnaUezbRQf17DbJeWkNgEnyVo1Bk3VLHiKh2w0+6AHnDpTyRZSJJNgWthOi322juoyHdZlBWANe9chzvAbYjFQeiXqBq/XCOUqEKBPxoxKNuTdrnpswtocCXB6g0y1Gq/nSl5sYloHgn7tUjAr1Ki3PM/sR4eTXBacu/7fUUgGZWUdg4LJ3lwXycZz+DE2p7z769NmIvTmErZOUcs6wQTGJosGqqD/MIVithJKwuIrPcxEQnMTsazWFuw3EdqwtCCEkg5LUiBRdpDv/mxUJhVbwsynHh6XYZ9xnMC25uuHo2Qs/ZEQu/ZMGZMnXe/ifbBI17pPXICpSEdUU3GYygElWGL8bvblnLc7AblzVijoYc2wAUlr6m9wBEGG8+Ss8KhwhslHiGs0mkE7+bK6mhLEvdkwsn7Z5oFhPUyWEEVe+IFHZzXh6BxJ6Imk+eDMvsi2fUurAx/HcUycOc5gRcdfbRI7bs6CYfzU5rUmM54yPNzU/E+v62LjS+pFAHlQ+FjfdHrRiXcjBatqC80VczOAXtnct0dzeqL1kXR6x6/z3bfkjV5Dw32+DjfPQAphgIESNANYAdt3/+CmDdI5k+sk3D8lQlgG/L22vwig3YQObZmNIQjiRTJo7FnCsU3ITnwyLKGImlFAEPNmVdL2jMtSURRSgHIYZJ8cpFscJSP4tT8RGrInmw5DkvYii/96KeDl0umiRWpX8wD2wKM37LniqIZ+PKVCuaxceMfBg8GXMbNM7yo//ZBx/kngLsgqZFoaxyF4kQ2AVj/4yDoL9GHMSYet
 tY3c7JCV
 EV1G3ruMGoLYC1OJSZ8mZqA76PHMdMF35urnwB3ReVZppqbrXGACsg9m4yUqDJRLXa5WgTEQnaQky3Kl8Jp78/iCyalpdFBIu3FzOAvqN3T/EPVaFyc8TJ5ThXVhCCjEVOU4FzpijcigHqKpJeKe5TJadJMnJiQm5xHKWO3c2MduU8ls2r8TEWjF/QVSxzHBX9lBs7dqPoNooIevsJRYw7SoB6QJNVbo/9dQ79Hx/DYFCaVT7ZyzOFqW/jOTEXpFIS6ILn+OTIH09DTM22jHZwaxe4wR15FGOt1cxoXH4mbFBo829t3h4reISNkmndyhGgVdBrUSK74XxSsq3DGOz+6+Qik69H7IWp8k3Y/qc1qRu/NaitrxGzdqDHJ+DGo/KOHsrKROLVYn5wQmX8hSxLW5ox4ZwZCLqLepFB3PD81Ld/cFMA1jghqisu+wXpsIHA5iDZIQTk6ZdJBdx5hljl5rZmHVISisEKwqt0Q8cM0/mYctj9ttdnkMOqY08C/hKTJd4L/ELFGt7Fx6/JUxU4GRDPzYhpuVfZ8L9c8AS/rQcAvzxSJN96Iqnv7WroyLMSWtCpEm388bf+4yM0z2xmjduzSBCf1Ky/jwSjEXrsMP/luc5pSK73Rnu+fzCfVElZYBetwc72lZGywXjm+f9nD713OvwtvJRAu+iJEjcpP44KZUvseVR068GMmfJtA4eY/8ZLBKqk48Z9r3WLdlGEfsb/1wfp6kZnou/kXrok5K0eZhVkSaQZYr5SMrvukk1SutR/kXnnH3ZNwhYWYGRHWKl/t8pMoBgx5ejyw5IBis7aZHWjnN6fs9MCh06yx1OJjCD0tHVPKOakF7obIq4TQWsX8U48jed3Vev
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zsmalloc: TOCTOU in maybe_schedule_compact() arms stale
  compact_work
--

commit 5a57a0653e88f61a2cd98dd66deb6b0c68baacb8
Author: Sergey Senozhatsky <senozhatsky@chromium.org>

zsmalloc: back off deferred compaction on no-op runs

This commit adds exponential backoff to zsmalloc's deferred compaction
delay (from 5s up to 80s) when compaction is below threshold or frees no
pages, resetting the backoff on progress, an empty pool, or a threshold
change.

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index 301dfd04a2505..df096ed41d16a 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> +	WRITE_ONCE(pool->compact_defer_shift, next_shift);
> +	/* Re-arm work queued by concurrent zs_free() with new delay */
> +	if (READ_ONCE(pool->compact_threshold) &&
> +	    cancel_delayed_work(&pool->compact_work))
> +		queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
> +				   ZS_COMPACT_DELAY << next_shift);
>  }
> =20
>  static void maybe_schedule_compact(struct zs_pool *pool,
>  				   struct size_class *class)
>  {
> +	unsigned long delay;
> +
>  	if (!READ_ONCE(pool->compact_threshold))
>  		return;
>  	if (delayed_work_pending(&pool->compact_work))
> @@ -2189,8 +2213,8 @@ static void maybe_schedule_compact(struct zs_pool *=
pool,
>  	if (!zs_class_can_compact(class))
>  		return;
> =20
> -	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
> -			   ZS_COMPACT_DELAY);
> +	delay =3D ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
> +	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
>  }

[ ... ]

> @@ -2216,7 +2240,9 @@ void zs_set_compact_threshold(struct zs_pool *pool,=
 unsigned int threshold)
>  		return;
> =20
>  	WRITE_ONCE(pool->compact_threshold, threshold);
> -	cancel_delayed_work_sync(&pool->compact_work);
> +	disable_delayed_work_sync(&pool->compact_work);
> +	WRITE_ONCE(pool->compact_defer_shift, 0);
> +	enable_delayed_work(&pool->compact_work);
>  }

[Severity: Low]
Can a preempted maybe_schedule_compact() arm pool->compact_work with a
stale threshold or backoff delay?

zs_free() calls maybe_schedule_compact() after dropping class->lock in
preemptible context (for example from zram_write_page()), without
synchronizing against zs_set_compact_threshold() or async_compact_pool().

CPU0                                    CPU1
maybe_schedule_compact()
  READ_ONCE(pool->compact_threshold)
  delay =3D ... << 4  /* 80s */
  <preempted>
                                        zs_set_compact_threshold(pool, 0)
                                          WRITE_ONCE(compact_threshold, 0)
                                          disable_delayed_work_sync(...)
                                          WRITE_ONCE(compact_defer_shift, 0)
                                          enable_delayed_work(...)
  queue_delayed_work(..., 80s)  <-- arms stale work after disable

Because zs_set_compact_threshold() calls enable_delayed_work() even when
threshold is 0, the resumed queue_delayed_work() leaves pool->compact_work
armed for up to 80s after the call returns.  async_compact_pool() will
still bail out on its threshold check, so the effect is a stray wakeup.

The same race happens when compact_defer_shift is reset to 0 by a non-zero
threshold update or by async_compact_pool() after cancel_delayed_work().
The stale 80s timer then causes later maybe_schedule_compact() calls to
exit at delayed_work_pending(), stalling compaction instead of using 5s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209064551.1637=
354-1-senozhatsky@chromium.org?part=3D5

