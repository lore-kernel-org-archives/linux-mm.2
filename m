Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23D3D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajOKb5N+
Received: by kanga.kvack.org (Postfix)
	id 3D9F86B05B8; Tue,  8 Dec 2026 01:37:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38B006B05B9; Tue,  8 Dec 2026 01:37:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 278506B05BA; Tue,  8 Dec 2026 01:37:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A49AA6B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:08 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2915040BED
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:08 +0000 (UTC)
X-FDA: 85519858536.02.EF88A2B
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2E7011C000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:06 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ajOKb5N+;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796711826;
	b=DaRTqT7KP+BPJh0lEgvThxxXP5Cj1Y/ZG2IK28eF+JjkW82oHB3/AhthjUVjRJDTzp/LEh
	se/j7NBizM6VQ+JMym688dfF7HOxV3WcjlQCg4exJTH0MhSDznUKO/wBcWtXyEzxJqZvd7
	lej0coiurqDjCtjeMch+AZlJwxllmAM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
	b=HXzgZQX4HSy54Vs7c9yrmyY0rMVsk4cCxSfAgqkCsuzsKnjuMrT+MxbH+txM3jrz8rxWsf
	7/rokCs67ZGStb2Hcd9yu/3FciQQOmr/o9UPkaU/k+3816HErBRF8yU91s7zWUsrHjgVTm
	rwRNLVigX986UcpeoSzfMpMrlgxhq7Q=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ajOKb5N+;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b035644debso5782041fa.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711824; cv=none;
        d=google.com; s=arc-20260327;
        b=W9sXTkIsdhMFN9XWVnhnZ9Bf+niF3GjPh/h1XFGMgEh6b2ATXb4JAbPR1psKc1CE9w
         ENC2Sor+EQUb7ur38HmlTSVDI8ARoSbYhEEFYhxCtnVrOChKF7L4HC6ZAxgIbpTstWtP
         pOlBh2/3HbGHlatHcwNRISxBtJEWfIIyKVvbotIENN2J6SKFAcqmwvpnyXfMFsefckBd
         vWNSzh6Bw37fjrAPfGNKqviM8WeXIfQoGZT3gNt6TpDbYLwltqqLXf2z2UlIFgLvkwMF
         T1C1sG8X78b0DiK1NC880V3M2CnU7n3JwboqvV35GdEDa7p811tpO7gdBb2TF5QB/UVs
         XR6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        fh=1wyXFzdFtuudBH7CI6bsgizxRUAbgChjgquODr4u+SE=;
        b=P25xsF0RhOO+hF6stnlMrsovXwfjRElvbZnIhH6kZ0hR4DSKC76gJP/VMGsQ0F0Qrb
         87rvesGwCRo/O/We7UzKf50lpOhOkAISt/akGLK1aYKKKWKu5zqTLBAF+hxj3UEVque9
         h/UZUQwVGYXgtxF4RpJOUVXN8Gu4RsqlLv4M0ksJ0pZukqJfVuMcgThYATzeVvApxZv+
         xrDSwNlnu0rH6VE0SsVT98bvwzCkRbNuComhPZdbDXbeqqp+dPQxqLYpNJEcm23CrmUb
         eYmRlxesZn5MPO+zaYtKYb8XV0cthCtkdGbyPQ2/j/vtTxqE4AMd8GD6IWXnldKKRF03
         29zA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711824; x=1797316624; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        b=ajOKb5N+7MijWg9saWWn1w1i4sqVmt2XURslu+MICTvioRBdL8oi3JpWn2uM33j3DK
         nbu1TL8QKx913uouS99JjSFBfs1e/D5FgrN0v4hWBla15WLoG5rrYQl3Vs4GeF0+xih2
         kRpGufThH2ZJMLr6oe7ySLzZWQsuy1TOJBsRNX1QDg2DosLloMIGBpUpfzruITwB1NyC
         LsIX58a0+VL6hT777RPN1yDiKErHxAziTyyf1b7MFhZQhkblTs6TCbt2sJw/Yt0H5s3Q
         /ZVbwSPSvou0x29uCZYSHQDBf2bBo/4XozQso//028pPQ86X3eCuAfpIAeI+Vxh8jjeB
         eMeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711824; x=1797316624;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        b=cnWSC4wU9KAk7sN6pgYEylME7QcYYvd7uhxbjSj18KYigpKc/03j1fpO2mXotTAOnZ
         mPhnwF1Oo5WDQ7fIHYz2b9+hBm/fbQSX5hqoVMjuRooyovQC4UM0gZjO+8/9hyw6ckZ3
         8cdgqvjO0EHYwQe/GoA5pXkLDgsgnebMp6COpsydKodV+KbHY676Mxhcw88Nn/8S2NeO
         tBSo1IVECPwDg5Fytc2XLRB5rsfNprq4RglyYbE+hD59oh9dS+i5mAluXn5Oxa+AEznU
         sIoY8yNYvZ1LbACo6L33529F3xNb7dL5T6t4wUxOBtVCRtfAu8JwTpyajzuXBkddA3Ii
         rSyQ==
X-Forwarded-Encrypted: i=1; AL+hErHoI/BM63BYwzcdqc+dIuSBHz8/3p4ngTo1OIT57OXhP1afak6MLI8d+bClpebLvNjSLu2Wn3xDxg==@kvack.org
X-Gm-Message-State: AB4q+uGEdVE5oOPliUwcEt7uMvXaAb6ahoHUSqtB20OGRknAjLBfFsJj
	OYrqh8+HvYoexlrtg1JGAZMVmpNMQWWvGm+ITIQQBcVehquKUTfmR6R41a2gPmT3jm1UvqU8bXy
	e8q6YIdfE3fLq7jvFPFuRue6mVHJBDlU=
X-Gm-Gg: AZFdTZfsQ0ZFK67J0kBmJqBV4z//vDQ/QcN10W2k3rWDO68ZO5IUtnu++biGu0LL8kv
	a8MNXs83IBCyOwC/hjdzQQ3lMowqsvdPJGacMAVSR7ey+vrZxwWNe+R/s1LQY577MrSd8KBrT0B
	/LwM4wE3VP7sVTRRjBSOUEptu1P2vHrbN69FOosppY/sKbTxiXwERvKdA+aj/l1BT3DN0BxSDlM
	8gz3oMy90/ELUcmQjm9qE46gERVjMzH+uybA4iEMcATb+tB/j4+P2F/O4sQxekpu7+mQuxWwtIi
	4BLNNON+qGp91tg5VvfhN2TbFqSUEJZ8plu6AhH9+ZtSPTin5agYnI2zcQC3N3KnDMeNW4dOsEc
	OY+tQ5my5pCsW32FTjWkwEBDyl4l9EmnylkyMmg==
X-Received: by 2002:a2e:b8d3:0:b0:3ac:e4cd:d824 with SMTP id
 38308e7fff4ca-3b0044d34c8mr29123841fa.25.1796711824439; Mon, 07 Dec 2026
 22:37:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com> <axcHf9CgdfA2oxu1@google.com>
In-Reply-To: <axcHf9CgdfA2oxu1@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:36:52 -0800
X-Gm-Features: Aa3M54q4j5W_rL5qkU-rTmPOHB6GixM4aX9Pn1LIThsLbtpztE_vHLAENse4Kro
Message-ID: <CACpmpodQWVfzOLYVOH_MwP0EAG_sn_Ns47J4afm-U0GqmYqCfA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: c9gyppsnuu1f4iau1xnp58i9sqsfk3d9
X-Rspam-User:
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2E7011C000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796711826-222426
X-HE-Meta: U2FsdGVkX1/FaqbxJOb3tf1WQFrlD/plaHDio9QBcOrYCTDigru6wPC/8Fug+My+pOMYM4WLYWlso33A6ObHO3zXrQeNJUyYGMtyhmC8+d3nfVstXy8eu/PvFIdrKFxFC/olk6ZjR1LdOTVvRwauAXlhrQVI6tgcUxmeqJsvDhUdFz4DR4GpmVI9ABE5BMBqKeIDDdK9SVAtLdi/a2Bs8Xl9fLmKfipTm+svmjlUPkkyooxCJam/nXaqybPAcpX3/HU7OiKlum+MmqPpQihBe5j8QaH+3adkhjG8pWulZu/e62p82rZe68u2jevUCOISRXVOfgdkriGTiikx22XPjdeLqMWpAm4+rf8aYLteAKBYAOslL/M6WaPGfq09cvFSgCPaxTwTZ9sZJo13dT+qUyvhcA5Hy7QLNIROUci8F6diomo/GQNyDRfmyyjgSlMeqJ/jucR7c89ofu4zy4z5DD/z9qhM2LcOVXLIxQQyM1ecdWzjcEm42oZcpE0m765UVa69gcy1bd1Jfh9eNkJTFtKFEfkLLOkTQS7bfobEw7FTcaP3K/EL6dXUQq3veVVH3TUQRT52La1K92LysByevIl3r2oBsdiNq2ATpQFg/z66I/FQ+/vHKPCljLOhrV4QX1GBqnMFDXoVFV/YmvYpa/3e/5rKNau57N+uW9xL27B4Re4BxT3+DQqhfzf4nV6+59xEyXtXO4soBYQ4iFYpYsmOAjPYhWTlk+UvnkXX1fP2YqeDTqD015RzTd+qXn22jjVDkdVkGw31eDk/i1SImh9mNd07NrIfC1dZNxxwSOlbHQx6r3f2FQ0rGGGms4H3tnvTwv5tMp2xd3JLzwwRl8yo/zo1WqDMixrJpg8auvco8eYDccr/FxuPebk4qIxVoa4QUsmghFpAk0x16nevbyH3QMMvtNVmoJZAoZ6ZrUVo4TxJmR1KhhbCdsAdrckD6pNiyh8wWIaPssqWtdK
 6o4TMMqw
 D6uLH0CMjIgSc2cnz26dNNJ2y2Xxz2fi7o7ug27ntMLGywUo2CR2V9OVNnjFwzlffOhAe63BV2gEmQrEsm4WKqvCfSoIpVMiKrrtMNUnd6bftYCzZdDe2tuuoMKI/BR6JeBKtowQo3Ci+yiRXR+DuAi/08Q0iRGnCbwjUZW1fzHQg3CnmjY3bGy67207cPfmAouOHJuLc0Qjv9gu/58Ezjy35QhSZuphePX0tJ1VU4HtUGK1W4Fd5B6vO5pVdaewfuKAXgubGB5kKy8OEzlE5WS6VTsWU0uK44hFdx9UoRbHAfw5BfR/1hNQk4V4TKvy0I2am1ROt5eJWoJcpx20WDAsHZIq/lrbAS6CpTz5LjZZHBbqsn0ykor6kdOOKgxjB1PJDPnZxD2/uadBQd5H6+J4riNMOFi50uze3fX6TFk72FTdsN+RfMUTk7pAAQaRfhQnb6GmMLfjWFJ3voo/ye9m1qWdlegqcwGZc+givgvL6Ral0iSdJKh1lGPknTVU8ZTCEBgCQv/9G+dkoRl/c99kidXEWOHxp7JPvyWj12SX5XPrpxSK9KenKEyDRUtgdd0bE+AdsqlwI7HfW7Kf6eItz+lE5CFbq2G3GN6jNgG8wOa2O3nl0jbMsoro1yIbtgtnnQDIyqgCHJeApMYOUSUXb1YmoJRPnbKNK041bB4uhqsHHqJDX0ztvol0/9Kg0VwBy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 11:25=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:11PM -0800, Kanchana P. Sridhar wrote:
> > A new batching implementation of zswap_compress() is provided for
> > compressors that do and do not support batching. This eliminates code
> > duplication and facilitates code maintainability with the introduction
> > of compress batching.
> >
> > The vectorized implementation of calling the earlier zswap_compress()
> > sequentially, one page at a time in zswap_store_pages(), is replaced
> > with this new version of zswap_compress() that accepts multiple pages t=
o
> > compress as a batch.
> >
> > When the crypto_acomp is used to set up the per-CPU acomp_ctx
> > during CPU onlining, the compressor's batch_size is obtained by calling=
:
> >
> >   crypto_acomp_batch_size(acomp_ctx->acomp)
> >
> > This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
> > overhead and to reflect the store batch constraint of max # of pages in
> > a batch. The clamped batch_size is stored in the per-CPU
> > acomp_ctx->comp.compr_batch_size.
> >
> > As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> > per-CPU compression buffers are available for sequential and batching
> > compression algorithms.
> >
> > Regardless of compression batching, we always process large folios in
> > batches of ZSWAP_MAX_BATCH_SIZE.
> >
> > If the compressor does not support batching, each page in the batch is
> > compressed sequentially. For batching compressors, up to
> > acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
> > call to crypto_acomp_compress(). The first phase of zswap_compress()
> > thus only calls crypto_acomp_compress() until all pages in the batch
> > have been compressed. When this finishes, the compressed buffers and
> > compressed lengths for the batch are available in the
> > acomp_ctx->comp.sg_table->sgl scatterlists.
> >
> > A new zswap_update_entries() then iterates through the (up to)
> > ZSWAP_MAX_BATCH_SIZE SG lists in acomp_ctx->comp.sg_table->sgl,
> > allocates zsmalloc memory and copies all compressed buffers to
> > the compressed pool. All existing functionality on zswap
> > writeback_enabled (or not) fallbacks under various error conditions
> > denoted by the crypto_acomp_compress() return value [compression error
> > is also stored in the individual acomp_ctx->comp.sg_table->sgl
> > sg->lengths in the crypto_acomp_compress() fast path], is essentially
> > preserved.
> >
> > A significant zswap architectural change is that the batched
> > zswap_compress() incorporates Herbert's suggestion for SG lists to
> > represent the batch's inputs/outputs to interface with the crypto API
> > [1].
> >
> > The introduction of zswap_update_entries() presents an opportunity to
> > optimize the task of storing a batch of compressed buffers. Subsequent
> > RFC patch series will be submitted to optimize this phase by replacing
> > zsmalloc with the SLUB allocator to improve zswap_store()/zswap_load()
> > latencies.
> >
> > The batching framework introduced in this series improves zswap_store()
> > latency by a lot.
> >
> > Validation was done with mm-unstable as of 11-17-2026 and with this
> > patch series.
>
> I said it before, and will say it again. Please drop this patch. I don't
> think the complexity for this is justifiable. The improvement it adds on
> top of the store batching is not worth it in my opinion.

I don't believe this is a good idea, since data I published in v4 and
v5, and based on the data I will be posting with v6, we do see
significant latency improvements with zswap compress batching, and not
just with store batching. My cover letter in v5/v6 also includes an
analysis of why we see the latency gains.

>
> You're holding the rest of the series hostage by insisting on combining
> them.

