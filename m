Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6A44606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 03:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpQkzE1r
Received: by kanga.kvack.org (Postfix)
	id B0C926B05B2; Sun, 29 Nov 2026 22:54:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABD596B05B3; Sun, 29 Nov 2026 22:54:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AC0B6B05B4; Sun, 29 Nov 2026 22:54:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6AE196B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:54:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CDF011408FC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:54:21 +0000 (UTC)
X-FDA: 85490417922.14.DBB7504
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	by imf26.hostedemail.com (Postfix) with ESMTP id C1901140003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:54:19 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CpQkzE1r;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796010859;
	b=VdWtmSa/1lDthDQwzFVL4rGnUGFg1L3jFtl/156cb4XB5PR59pGxokX05ZQ5OwRdOl3cU3
	fyrA1r0wclP0rkSCSv/JX8ByRe8/n7ABsFhw2keIs7deJXY07UIywTGp4Yto3bWnlkJ9Jd
	lM5OM5RHMQsKCxZxGg2yrqjfy9TlH/Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796010859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
	b=vos5UImH1uYUR3Ms91odILUDRUm0EUW3q57kZU2ObXIosxxJeBB7c+FTieCqi6WhaJlzMo
	SFADFh8fepkxOiblMvu4EpijVIzynK8lhwuKyyhSI/zh8wlx8ZlkCbDqBn5ZJb597iJTgc
	5xpkdlrEhfmLth+EofEi4AAeyVFHnoU=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CpQkzE1r;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d21051042so645406466b.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:54:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796010858; cv=none;
        d=google.com; s=arc-20260327;
        b=XnsdjX98X3wsratB/CFuww6ODX6mxFmcvVZsSobpY9W9pswTRHu3s79hCIVX9tmt91
         I3aclQJcEN4cf80SxGeqBgIhkk3pcEEhCB9q7A1o50qcQnp2htJRRxwWsMzV6LOgsMqN
         5Yk5heKwcYwiPMgfN9EtWcGKoP71amEf7c5IzapxYu+NbcI0+yG0U/s/AlU1T4LAdnW0
         x/zRc9RMz7weqjzQXA2+yegBs4fVphsPAtNJSkpAPct2W/z4obEDFZL8G/ib+cuN2P2I
         anYI3LVuDJL7oLFiFHflYV4/GUqX4AOWdJ8mr0EsE+YPdkweXdv2+JYk8WIG3v/+RyTo
         8npQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
        fh=H+ZyYUa8kf7ZbkDfdd6orNnQABjZOugRJrbixOaZjZc=;
        b=AIFyIhxtx8h3eI8H64zQi2u2LmHbuAu9SGqL1173hfF0cA1p5E90+F47fte9MJQd2V
         FgbhFb/C2LDyjBS9ceoSgJS8gCKJEv5JA9awOy20SSwPSH3zMxtHUlMnXz1htz7ziejj
         sXmUympiyPKWEAUun1XFeEYkaH89Zx7aFOsE5KNeHcMIJRHgXK9RRm0vl8XZIiCWLhD0
         aicqDNpL3nrVB+ULh4tLebf42raPI3+QnpzrdoYosXTdmljmdnbKmuQayRm3fKfFnxJy
         YPuxKNd4B5k1LQakgoo2F1KOtP7ofSYZW4ebXqZ3k2/s5wzKEh+WoqRnu/V0UrqDzq50
         tA1A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796010858; x=1796615658; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
        b=CpQkzE1rrcGo5CKOLzJvKR0UuDr5kx6udAkb7x+eDF7gXrT1LSOfZoWy1zFKgKpA6w
         vIzcYVa1OdkQ7D+mDG/ht0MqSydlERrjLMtCcmNP8TykM1oWVBeWjU0BGERl2xh6LQO5
         iWBZqnaqemlHNVF8QXM7C9LY1zBPLw6k/F86U+8dM5QP0rbeCUdJs6oDE73hYcCG9xzf
         FRvtfWY94S8RgoRX61HRC0gVwbs0n6vPlT7YdmE3tDCc8JD0qtDhV08yn9b0Ijl2g+Ad
         7PmRF8Zc00pXmYnOc/xVMiqVpeaBYLf6ACpVuIPsMJgs5lR5q6jFv+P2R/znaUkLDA0J
         IOqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010858; x=1796615658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
        b=xW+XNgltE1ObKpcdk1FSp2J16RqbqmybiOtC27I2iJclZ/ojOGZV72DCRzFVuLy86O
         TXasQT0WUxVt8U/VWcgjR7W8IJe52wzfodAgPVzXSC2MLdswcNSZ63DAJrTnIrMLQMMU
         eb0oHB1z0ruNYIQrP6oTDff1VEa8OMwpcNjRExsD0lN+B+wGBcc0xh3/JGOt6l68nLBW
         1rT+NElA86JbyL5wpnY7aIT5dcOpKlgQherdn6uIhJIVoEFw74vhTpfXt9O8PUsyF4GT
         xL4u6I8rduF50hgNE0GTuSpl/jhkTZybBoZX70nsSRUCeenEKm07WEQBDWdpfeK/7Tuc
         5+Mg==
X-Forwarded-Encrypted: i=1; AL+hErGFa3TyRc0NxDN9EAMUdP34XZ6vwhRpIeADCGT/cyPcxMofhmGhtMLNnOIjuTxHRu/7EKLRwFif8w==@kvack.org
X-Gm-Message-State: APuU4Z/h+L+EiUsO1gFXdHsMtkQxEf5UI/CZpqXSeFWslNNiPrp11Amb
	PsBXk6vr/RmZ8H79ELXszzuivWPwJJTyMAluXM21bK8F9meYuilHgRNx9BTkN1jrnHGc8Sl+tb2
	voS5Rd6VItgFiaQy0MuKJsGVEETCbvC4=
X-Gm-Gg: AZFdTZfVuWo6OncGDoSCPj7HUL7hgTTCSe2voQiOgkJSEULSAZhdhvQKq3BfRLmBhx5
	5oOCRPSyo9oHyBazjCR5V9VuUx6j7/dpoGwJ37jZVWVk9B6ZD5MO2DKeKTfoHCH2tQNfl8jHRzc
	8Ln+YRKw0M71jvzutiLOB7tEdfJ06WxiLBaDUjN8yiNYRzl0Ysrhl4WIt0T5w1+ecSG35qp6lMW
	P0LwOJ01wc/jrKZzUP73Orb9YAE9ft2wwjKuZSy5VT8qCWGRmsB0CHmX1f/4mUGkCOuyWqUD+x8
	raxvjvyOXxsJiNeS7m8JIJBeD1FBHIhB4qmnCV6Fe1uSQWMuT4oj1p5xDJ6G0duolos4F8RbjZV
	yCJGFMM4xnTqU6u1rj24sAHddfAX5piD3SggGxgqdjdYC26LJq9/DgCzNteoztc9l3A+3zw==
X-Received: by 2002:a17:907:e98a:b0:c51:9ab1:d1e8 with SMTP id
 a640c23a62f3a-c519ab1d4ccmr1246381966b.47.1796010858117; Sun, 29 Nov 2026
 19:54:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129143759.96221-1-baohua@kernel.org>
In-Reply-To: <20261129143759.96221-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 11:53:41 +0800
X-Gm-Features: Aa3M54pwG8J59MHNwJyf0ZzVixFghgDMBTfcYL-1qEbRV-hNU5twTCeBjP_W4v0
Message-ID: <CAMgjq7B9LAmAc5j2x-uAvws9StmT9LjiMbNi=sx1_VfZRXzD4g@mail.gmail.com>
Subject: Re: [PATCH 0/3] mm/mglru: fix a few reclaim issues
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, hannes@cmpxchg.org, mhocko@kernel.org, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, 
	yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev, 
	baolin.wang@linux.alibaba.com, mason@kernel.org, david@kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, ridong.chen@linux.dev, 
	yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: C1901140003
X-Stat-Signature: 5k4tp93mk1a5n3kx1wxgswdbs4m3n7iy
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796010859-533181
X-HE-Meta: U2FsdGVkX19y0nee1fSWfbTWgwwH2H2YTnO0yOXGHDfPaihYS7HcXCUvtBbolj9hiQPA1ZDZc7iO0e9NdzMkQAoYBJvNBl0Jm04WigtKYTRjI0Eah0w4ayiaejh/IcnaToVCaW97WG71212KzmOzPxxBmdZH392NyDCQoUV1CP9p7fKlKaWy1ugsTh89zC6IUyqslEc0TZKvuFHyeCIIFavFwVV6RtzPGGisqq9zKwZaV8mqrt/HDCSPIfVwkU8B2/hbhxqzq/Ns4/ZLqr7ILWo3Gom/7mCjLq/9KEdR6h8cRmILNmgCi4XAatBy6GuOkLe57Os5/G9u7LufKmgXEGfEiNFwCplpFZK3XDYzm0bp7WPpVIcGD3nJmbBomJy6ggYIlc0Yh8LxHuUSMYd2lbiv+vxywhmOtd9KNtDwzoyPVsCV/2pFJ87zGG74SSS/q4tWvEn9FVF3Mf2YqNOSwSUSPQsF/EkaEOk9xXyWFazC0wHnFZPpWPcQtDXZuVl5IGcClVgmtF4vw4IZBXGztviz9uFvHHqaVbR+eGAoQ0XXVzbp033R6wbotIic6SlHpdyVfc7wHdebcJ00z2F84WiWbgHHBZzBHG0W0/oSDK2VGebBijjQKf+4zuhrxoBgH2XyHNcv4193ahGs1U6PbGi+zqrbnz2V+PZuYUwS4PL0XzP7bdtrNo27USiv3aGbbUCv364Qu2O3J6T3E0ufj7inMG6HbGbv4rz+42bvj9jMQWt2b5z27FnFhidf4xaHtfcMHroNIKFXcJKoO4qlrqQjEg1ivGsJYk4ATRYOG6mrzw/abmm7mCx1ZMIRrSPdZKigh8q2XrJ8xkgSLlBhPiro0DPaRECLvS8EKfHXLWlbcb8kRalCZau3s5TkPd3T4wF7C1lT2r/O4TLd7OOPQwQZ+QviVPappYlBIakIQv83buSgXA/9cnzN3Du+zQRpDVLCXi5XNuwS9r0BbIR
 m7urCpR7
 HLXHNSJWfa3zDI09zTORBWjxOVs/iyeRWts8A1d14T+tdYuYRnP4AFJkOmSzEiLRXrFwnjSkRsu20+RsIHPGpizcfU2sUEapo/5EHqT9i8ewlxG/8luiLc3648u7Efix2iQctr/hhXIdyPHnGuVRxGzbE5xx/3P76BKbSYptXqC4TWAhVOhgRxnMhoGnC5cLfJz21RP61gGqR7Kdge2oaf+Rbc8rEimarO5PZLcG3Qm7rHSslfhI/WAiX+1OSLENRDzy3beBSIthVCHWBq2SrUS3BqkDSXtPJGneaavikN3Ubt1l+DJU9h3LBURQ+XWNcGrpUzTez0fgMq3+WW+AkqIKrtczXvtqLkxt1Xo1dWxcupF2ObDpwXzoSqjNrK0CBBkRjU5nTOX1iHH8WBpOBZ/jHfP0gOgNcVX5y/2ZVEKBXZaVn99YpKYE69cn8eVOVOMpJH1qZfb8w1iY7dOPbExJb5o0drEk5bewvyLn5fnszC/6XRfOAdjP7i1rxNf6mFDaAvXhaKcaz7nF5Qaf3gzolTawlMITkaScVSAUa4WmkxBnor+O452O+A+wW9xZ1bprAGW0ctpUTrzDcOWlO8KS7YZxVQrzNRqod0Org8Tbdd8pj1RbmQARCmUdRI9pEdG9UkJud12iYsaZFlJWknnCvr5XktzFkOYBU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:38=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel=
.org> wrote:
>
> This series contains three MGLRU fixes originally proposed by Chris
> Mason and passed on to us by David Hildenbrand.
>
> The issues addressed are:
>
> 1. Reparented folios becoming unreclaimable due to generation accounting
>    falling outside the parent's [min_seq, max_seq] range.
> 2. A potential deadlock between reclaim and compaction when isolating
>    folios.
> 3. Missing vmpressure notifications for global reclaim on cgroup v1.
>
> Kairui and I have reviewed the fixes and made minor adjustments where
> necessary.
>
> The series is based on mm-new.
>
> Chris Mason (3):
>   mm/mglru: count all generations as evictable
>   mm/mglru: test PG_lru before taking a folio reference
>   mm/mglru: report root reclaim to memory.pressure_level
>
>  mm/vmscan.c | 24 +++++++++++++++++++++---
>  1 file changed, 21 insertions(+), 3 deletions(-)

Thanks Barry!

These commits are valid bugfixes and in good shape, so:

Acked-by: Kairui Song <kasong@tencent.com>

