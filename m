Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87331606A322
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnciyjpw
Received: by kanga.kvack.org (Postfix)
	id 9FC596B00EF; Sun,  6 Dec 2026 01:54:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AC6C6B05B1; Sun,  6 Dec 2026 01:54:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C1B16B05B2; Sun,  6 Dec 2026 01:54:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6B5966B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:54:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F1884C031E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:54:06 +0000 (UTC)
X-FDA: 85512643692.24.D4AC7D1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 181F5100004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:54:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnciyjpw;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796540045;
	b=y0mwgy7cfJPCBTQV0uMoMNVu9QNGiwPZSdyjsJpatuQBEni7I1rJ1gg4idIObFfTHErlav
	lNTL21vSTtiiRGFRR0VcjdvseTSjQEhU5i0jw0WWjovoyqbYkmICoc+4AosbQWa4DqGbf0
	JWp7iuCb4Y7201CR+v+vwy47wEITIcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796540045;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7uW1nsO+xX4olBWqFEWbpJ6M9U+h/YEE7ToE8rp8vGk=;
	b=PUMXwC2QxnRovApPUts4QXgZIIMRkCE2SYlsYMJ9XKNRDkUuKaf8epN9EfNhnWkuvwVwaT
	ZBIdR1EVM0OUXcld40Jy1b7BN4Qs13c3cFkg6EwLe5O6B3/qxTDLMUhr6GlwEW5Bwdj5cs
	KejxFCOeN4Syoj7iKpjn/oZd9vpotLQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnciyjpw;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB239601D8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:54:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648241F00A10
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796540044;
	bh=7uW1nsO+xX4olBWqFEWbpJ6M9U+h/YEE7ToE8rp8vGk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gnciyjpwdsGigMml4e7CVc6d/JJNDo7yuZgtY161+Sarjwk3i6l7Q8+iDwduMp8eQ
	 T2CjBhCbMOiJR1nlcjKGiQD4KODA39G7pPYtlC1NilhEijTfeIfGuacSWqqRixaAey
	 Ge+G9UPZRkl2oZ/qjHJdv+yhGSHLe+Tctr0pNjoNb/RSKRZ06QAzEjXKOUZATu3g1H
	 pCJc/KlOHg4ylz2yNgCozZ5QRKgMoDciHUUvBMDqX8WwxfIrz49eqgxrxf0vasdUNR
	 trbpsYYF0hiT8zNbJuxccdzXlVfDuSlNbc4DbcR/S9EhwBwbKsyjSCon8CQ1AQPvz8
	 CM6jdX/8BEL9g==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9495d543c42so212498785a.3
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 22:54:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpkn9ICzlDnE18X4qdO7LmsR4vxZh944gS18ZuFgs3v4a2RHjsVT8B9Nda/GzGYvGW0e+YXnWrYg==@kvack.org
X-Gm-Message-State: APuU4Z+nFFxtUxNVUaoMsNrqpcQ54kUo0Ek2ipGNBVxgIWcaYt5jaqqQ
	ACG7qKE7B3Ci49WpoL1dWTgWnATHSQTEMSwdnGGMVI1TJ/m9daGLBM13wIa7/FBor6a3GDhjkso
	RgKTh3TtojKRrUv91dB6fjTQ+BKZy48Y=
X-Received: by 2002:a05:620a:130f:b0:949:7b40:5678 with SMTP id
 af79cd13be357-94a82ae8372mr1050704185a.53.1796540043767; Sat, 05 Dec 2026
 22:54:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124001128.7408D1F000C6@smtp.kernel.org> <20261206052927.2499698-1-senozhatsky@chromium.org>
In-Reply-To: <20261206052927.2499698-1-senozhatsky@chromium.org>
From: Barry Song <baohua@kernel.org>
Date: Sun, 6 Dec 2026 14:53:52 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
X-Gm-Features: Aa3M54rHisk4EqNItMHctQh0rJfUUh6DnNj5q3DQlyO72hfTSyjdlX_FGKETB2A
Message-ID: <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 181F5100004
X-Stat-Signature: fpisuk45p6ec3a883qtd5nkb9sk78d9y
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796540044-23320
X-HE-Meta: U2FsdGVkX1+2Riy4HHz08jOSMvX5cPglQnGj/K87xhtaGNT1RD7v1vrBHn/Vx6qsKZjE9IRr9wdDaVZTwup/il10aDcqQUqCZ12aMbGdsYcJGar3xuZJEVD7DoeqKlxkeqT3ly0u9fKiyPFMmmOAxhlailb6pTUjPiEFy5tNcbx34/CqzVCTkwn+7qrxB3sSpczo2xvUxRnRcZBsn7XxrPJQR/hDVUtzsXPNmbzfcWJUAFq5J//FFjZ252UsOjV/6t8EkN7N5MxK57N2Wu0vs1z0qq1RltsQQMJyp7hVD33EO/ofqm8Y+ag5GZdp1UsmIUBEP1mHDW3U344bAuwQDtfkeK3TEaq9ISabSOJ+oIanD5lss302E+xZzLS/8GSLTESZU9/7jRpEviQ0/rOgCFXhoY+prMvCdxVAAzERjYcgOUjR6Gzigmu0RRBMiqNtLhvKv56sUSzKcJRPkUl3qCZGHmCGNV08h9xxc2CI06LHpI6+nnXt954e8YdhDI7r+5yqoSb0HKssztarHI1sYpXqGuE8RadHBx2DeUDIo+HKlNngtZvClZ69RSuyUQ8Xt4RTZnezp2kbhBI/3lGw2UlMJ1KTUyhEZrBbOnA9zVX3ZrYfzj8hg1U86Buldds4QUFK4zDarn/s1kBM6LLLGWbrDIC3onvuIkqLelahLDKTaobLRJjFgyq2YQ/UkY0xutC19Eu/83c08lGlUvf/wjN+558O40g00Kxbi7EnIBGkoqoeU09eyt5mmfXY0wn0UVLwdvvF5Su2taLTFPqtctmOpk2kKugZQoqU9iGDB/+KNYRORv2mWnq/+Vj1iTPSYv0kE9ElOlRqnYWqvEfQvU9XGVR9o2DQm96Uhv0ArpzNUUPC+5y9PXf00gIBGr+Ix+qd8EG/lKZ5GWpjivNyq+hSpwr+Mp9Z6yyVY6nKu/dpgOwbLLPex0/LenhhrH9//X8O/iRRBODiaDiFEC3
 wrPKsmAd
 4sv12pQoVty2lcLDFyYnYKvbKZGHqqwftLaCt1ByftoOn0OwLTlqp2KF9oM/7c5+SToBb7x2FcGnPe8IA3gekSYELztqEKdEbIIqriSkaksKmNW3/wLyvFVu321JelOtI5SecB5+PYejwvGUXnMXZo8R96oVX0zDgz3hiD/BdQi/vwKgqJtO3BQ5/XhkvOiWPYXyBJU2JBPVIRFO0eMhjfzig12Jj+gIAtXcNyP5jYW+AI8IQY2NvDsBK82W9Ind6vU0RiK3dj45osY0vJDwMfwyu1g31iMJz7bjsLVJTrLs1QskNz0LM4IbZPfhF1H/M04CmrvlQYqZKqe2rzv8Bfff0Dg4bwP1TIPKxGTNaGulKdqy80zm51q1FmN5OCMDSOCV964rLsy6byAiOt+y6VRTiMA7JaDUj/T6subkYdnHCaIRdLT0EP1PCBehpC6GS2/beoxXSeadOodC1ko7DnqAiXDg7xBsIw798xBIDd9MrYWsRlE8ncgjWnJn1nQDRVJp26sSAqjUQLVEBVcbMRKyMJF0SYPOJQbjqaqKRg633fLqGg/TUXTKTIjJ7f64IYqyMl8hNXxBptS74RwlC91OqZSGZRrdAOql9rd9cWf6K0O4iPJirk8v3pvuVxdcsSyFR/hKf/yj6QS3hK5QhHjeFLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 1:29=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> When several processes free swapped out memory at the same time, e.g.  on
> munmap() or exit, all CPUs update pages_stored, compr_data_size,
> same_pages, huge_pages, huge_pages_since and notify_free stats, so the
> cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
> s64 + u64_stats_sync updated with preemption disabled.
>
> munmap() test:
>                   before     after
>   4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
>   8 x 128 MiB     14.82 ms   10.09 ms   (-32%)
>
> Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chrom=
ium.org
> Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaom=
i.com [1]
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---

The patch looks good to me:

Reviewed-by: Barry Song <baohua@kernel.org>

One thing, though: the original patch was part of a series, but
only one patch has been updated this time. I suspect this might
have confused Sashiko, as it reports "Failed To Apply".

Also, I'm not sure how Andrew will update the changelog, as he
usually says things about the entire series.

>  drivers/block/zram/zram_drv.c | 116 ++++++++++++++++++++++++++--------
>  drivers/block/zram/zram_drv.h |  27 ++++++--
>  2 files changed, 110 insertions(+), 33 deletions(-)
>

[...]

> @@ -1962,20 +2004,20 @@ static ssize_t mm_stat_show(struct device *dev, s=
truct device_attribute *attr,
>                 zs_pool_stats(zram->mem_pool, &pool_stats);
>         }
>
> -       orig_size =3D atomic64_read(&zram->stats.pages_stored);
> +       orig_size =3D zram_stat_read(zram, ZRAM_STAT_PAGES_STORED);
>         max_used =3D atomic_long_read(&zram->stats.max_used_pages);
>
>         ret =3D sysfs_emit(buf,
>                         "%8llu %8llu %8llu %8lu %8ld %8llu %8lu %8llu %8l=
lu\n",
>                         orig_size << PAGE_SHIFT,
> -                       (u64)atomic64_read(&zram->stats.compr_data_size),
> +                       zram_stat_read(zram, ZRAM_STAT_COMPR_DATA_SIZE),
>                         mem_used << PAGE_SHIFT,
>                         zram->limit_pages << PAGE_SHIFT,
>                         max_used << PAGE_SHIFT,
> -                       (u64)atomic64_read(&zram->stats.same_pages),
> +                       zram_stat_read(zram, ZRAM_STAT_SAME_PAGES),
>                         atomic_long_read(&pool_stats.pages_compacted),
> -                       (u64)atomic64_read(&zram->stats.huge_pages),
> -                       (u64)atomic64_read(&zram->stats.huge_pages_since)=
);
> +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES),
> +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES_SINCE))=
;
>

I'm wondering if batching multiple counter updates and reads would
help further, along the lines of what Hongfeng originally proposed
(with the code adapted to Sergey's new implementation, of course):

+     stats =3D get_cpu_ptr(zram->pcpu_stats);
+     u64_stats_update_begin(&stats->syncp);
+     WRITE_ONCE(stats->pages_stored, stats->pages_stored + pages);
+     WRITE_ONCE(stats->compr_data_size, stats->compr_data_size + bytes);
+     WRITE_ONCE(stats->same_pages, stats->same_pages + same);
+     WRITE_ONCE(stats->huge_pages, stats->huge_pages + huge);
+     u64_stats_update_end(&stats->syncp);
+     put_cpu_ptr(zram->pcpu_stats);

and

+static void zram_pcpu_sum(struct zram *zram, struct zram_stats_sum *sum)
+{
+ ...
+
+ stats =3D per_cpu_ptr(zram->pcpu_stats, cpu);
+ do {
+     start =3D u64_stats_fetch_begin(&stats->syncp);
+     pages =3D READ_ONCE(stats->pages_stored);
+     bytes =3D READ_ONCE(stats->compr_data_size);
+     same =3D READ_ONCE(stats->same_pages);
+     huge =3D READ_ONCE(stats->huge_pages);
+     notify =3D READ_ONCE(stats->notify_free);
+ } while (u64_stats_fetch_retry(&stats->syncp, start));
+
+ ...
+ }
+}

Hongfeng, do you have any performance data on this? If batching does
help, I guess we could address it in a follow-up patch. If the numbers
show no meaningful improvement, there's probably no need to add
extra complexity.

Thanks,
Barry

