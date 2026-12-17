Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A552606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 02:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMzrGZ36
Received: by kanga.kvack.org (Postfix)
	id AB61C6B05B6; Wed, 16 Dec 2026 21:47:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4EBB6B05B7; Wed, 16 Dec 2026 21:47:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93F026B05B8; Wed, 16 Dec 2026 21:47:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6B7E06B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:47:03 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 50820A018A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:47:02 +0000 (UTC)
X-FDA: 85551937884.06.AFFB2CA
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5C9A44000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:47:00 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yMzrGZ36;
	spf=pass (imf04.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797475620;
	b=ua8bAYnRPdnBI1yzZCBlQwt/8aJu3/IEOSS9dJ7+g00wcdqYqwg7/0ni6AHr3IIPIVbNV0
	F2c/J1fMsUkrry5zBAXjhPccj/C6XyQh9jhd3TYHjMhG6yWWRCtH5Vy5ipUYqu8oR+LPXF
	5b6hANON06GZ7LOwvIqMyRUlbNT41m4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797475620;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
	b=I4GI5I3I5nPmkrRKTcEq0ZFSCKmocWLm1iO/Xq38wLgsoIuVng8+Zj/o51woElFb5Cewds
	UsbeHirhM6X/OXWS1njxSAkZLYWQvH7WKs/jgmbpZgpSOO6q5/bmqu9qwwJsiOQFkOtzbS
	iNJoQ4hm1rThX7mQcro8t0wHnZ6MJXw=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yMzrGZ36;
	spf=pass (imf04.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso104135f8f.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:47:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475619; cv=none;
        d=google.com; s=arc-20260327;
        b=DodTa+VVmDiAjBse4PjuYcah2cDdI+D0q4G5qcCtyAZAiMkmiXikvf0TJ9CMGKEEjS
         tRg6lNPPWm/JvjJiog80e+Z8fXeVxWVBt+BRWRwo3xZEMWiBxKyKefjoL/xQRKlgj5rr
         9nwYG45eacKGikd5db9xeQjVD6th7koLrc2xH9xGeNdUEc1tUXIM+lpZZy0wSEwjr/63
         HRilgvRss8nUSwm9rZtq4PesAhfQeWCL8RSA1ZDPiQAnYZdDGPWdmXI99huPLXn9jI3T
         rhJsth8L7fW7GxLbAQBYYMVsQZS4uLl9b5vuVzOokebQQ1l1ctE+CNEjimtbspJV2LLH
         DvEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
        fh=WOvWfITMlrHsOp48LXq63V131j6ieKxLYDzaSd9GigU=;
        b=ceK9s7YzKeeiHqlQYFI59eiSzao76wFa8FjcO1ldEnjDqXGRNgj61SCTgzeO+WUKfD
         ol27Z7H+V5lPiuFmZrODfWGeiqStH/1Ok5yFxGt40g5sJTpPhDZJGPE/FE4dWUTQSVbb
         uXOZgV4hpkXPvhAP5mDevd1OvDKOt4vSXrlapti6sVIgGkdTCvyrfffjOzVCTbXIPncp
         P3EXid44nrrENjvQ+xOyhgjO1l2io8BdkwjmR4WPzXnPxUZIesUTPVtJqF6fKKkxZr2O
         tfBImSu+t3DaAthXdAtJv9Gg6jxrWQAToHRcmWaqUUYf+T5ZNAMd61F6j5ukcjo9hUjb
         9xmA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475619; x=1798080419; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
        b=yMzrGZ36bewhccQhi296W0GbqMkv/D1Y3e83OzFw7SOvQMa/wiGGbmLrKZ2RiuQM8G
         fiH6B5EiPFpmjlP77NAGMx/yC89W4ZO72zsFCfR56bhBIacBvMQeXJxobAlZC50MWZXR
         ndmTj+TRFY65YEIDk4QFP6zIZxkWQZh5OEbwyMlrJ/QkAceQhI4Aaea8wFhZ8IQB9YVi
         zwBwAQQEwqH+bB+XpjBiBalZ/6+aPTzLURM12R0nQadKktqo4+TLlepL2zHqcFdZ0RK5
         c6ZEvlUdIfd0sMvGTK4yulcoJgD1KpoB6FqolB+Gj4GKKQJlpZVNbWfbwcpf2/yTiCEZ
         N5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475619; x=1798080419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
        b=k9Sf5YoQy8iEH31NS4670wMyMgepHkH/uH2Of8LfWndJVV/v8OOOkoyLbreZRk1Y1C
         WYOVYEjfMFdCa7ilA4EKKFp1u+DC/OdTW1SuKEdtbTGMM9Sg3u6vjGzhrpEq9B5ZqOXf
         0pHUNIUk4y0VnMMLBuOam88iIEVLCr4D/J69Y60N01HlMmWhCENVsIzd+UvB9AHdqJvw
         VnEL7MOiQSZkpARFJ9GvnoQLkG88KR9mmZjVj/8YfOpn42B+Uh15HFS3MhtnI29DD1fz
         LzKFKwMsfCkvMz6Ncc9zf2rTKnQECpHa37YxLwTleK2ZUyKM8jApIFlxk4N5Tx37/BaU
         cykQ==
X-Forwarded-Encrypted: i=1; AL+hErHamB17WilRqgmjUr78i0tIUHjjx9w9mbGABfk1/czZ3MZ/dihxIlt33Yfw1p9UFKdLkGTDXW78kA==@kvack.org
X-Gm-Message-State: AB4q+uEebnT8Jrh5rH4vdAEfkr52pnii/zNoJGQnXitFnh+h7XlqCjbo
	SmHtUBWBdqWNE+5PmkjnHhk7qBiBg2+q0kG0cuM85x/N8c98rSj2zfSELIaQDg7sAkkR8Ah62y4
	kccAVVidmmp11KvSb7f2m975bYMPsno4=
X-Gm-Gg: AZFdTZdTItkpO3XWiK/4+8S56CMf2WJKZxv/VXNJ+KNhJ+xe7c+8eySMycw7ZW9U8hP
	obQbtVGtLuyUTVm3/i4lRq/N9g8q0RnT336dHaIIQeVAL2d0fIMeiKeXBDHHfWq4znvJYNaWkqF
	5o3QbO5P1yzaP2lgImTfhe0d7/ZtGLCNilhX/taAyqMJmTgPqUuNOxnb3oCGaVc2uDm/EEHaeNc
	SehexGfwzdNX4/1Gxw2AsqZP0cMu83S2Q67Zbxvy8E1m0KXLCNYu/PuP0nWlf+C2UHiA64tgcIL
	ljqT6YBrchtuwuo90UHDw7edf2peAbgnSHdLGS6lRn11Vx1GuEYzmM+SmLPz7lE0Zi0pS044DVn
	Cq0uW9e5Zy37noILvBVvTKLGh34avGZwXStpAg3jeTcZzXsLrXA9JQZoUe3vsaedlOfouZ0MuM2
	fJj2DbyF8EZ9XLp9+NrKIyzrHl0PMDhf7BGQCHmVpc05z5o+DajejmyuMeJcmxOikWotjKfVCbg
	Yvb
X-Received: by 2002:a05:6000:29cd:b0:4eb:b329:ea73 with SMTP id
 ffacd0b85a97d-4ec1d79d5fbmr495559f8f.19.1797475619046; Wed, 16 Dec 2026
 18:46:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com> <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
In-Reply-To: <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:46:47 +0700
X-Gm-Features: Aa3M54oZejOS1nK_Em8zD-9x70tSLCF_qlOpKBmngnzEtdipTVrT1u6P9z2EhHI
Message-ID: <CAKEwX=M4MoF=P=bbj6spGOgzaw5Y4cNQyfVZihKueFBA6KB_Ww@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mm/swap: don't retry swap table allocation from
 reclaim context
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5C9A44000A
X-Stat-Signature: msqtx6jacjfpghih7bngfe1z1693kigd
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797475620-188692
X-HE-Meta: U2FsdGVkX1/AC1w+MTkwmKc2WdYZVhmMj7Tlw+fX3Y/GJOmvmINiBuYtnY1m+qUBZqc6ceWvLz4RRz6o/MFzZXugO8BEHe0Ut7PTiBX2BfXKdABzqZAENk06/3S3kHvsp18TnWNxpwa2XmzaRCZBLpWONsN+ctDz7ePiiDUjcyqmYKwpCvQxXFS7xig+fEcakOKadqNZYnrhJfrkFg0MkDbEMvbBljiOxSHv6w/AkXsgw9w96TYDFoDFzeCGi147NBLzbEQ6LwfK6ebcErZ/A+w5VDLjlUqM6i6ZXCEKVkioJ+4y6+P/EkkkE2xSaLqKRWan2FZoZQiJayI2i6FrOql5ID9qxyri3toC4IIMxtOd81menY9OacjP0VHbU/NjXuHKLx/3BNJxPdWYUddi3qo0lIbF59UwIdj18n5XhZLEji7jlWRF+yq7vgLSQzljNfh0O5v8wN5iifAImujdgkAaH2KzUrMnB1i+209jBkLiZ6YWTpnqwgnK0LGhJxvFRb7BBK+19HARd6Vx1LbtwuXLXTG9w1z6EPg/WgjYAFutq0bKDSV/t2QI1+N3XmUcG1B3pJDTRXPjUaOyQjVArDNjHWyoudwtq/MqHZiB/fXjIAJzR5dqWsYYSKs+0cx0NpzE4nlKcretr2JfgC5mQxh6PJZ1JMvEMXWa4ZzPiYA1viPg9N5wY9p3a0NWFtaTVTYTfuVqHUkdjsKYy4AzlAsn+6DyGcTJyjU/HdmGio42B/gPlN1reJzGW6KOYZZgVL4cUcCV737tdFMUpiWCx2V74AVGcnQ9SgnVcnyCFyCkQltikWpQTxYD9wQLkDt12XRyQaZfIVChwneZ++pr8oPOqJE9rPM4CdBsPtcLxZjw/QhQNqoz0xqmhL3femnzoqc+eq3K8wyXJ++xJs+4okT5DX54NM4DUU+vMWorK1QyJh+dI3i8i0GIV52x+nIveDJi415FQ/ycEJw++xN
 aZX1kaDj
 F/gRins6p3FDxRCV4opaQkWJZ1w3Z8TJLL5Q4/nJALgykBPkOvRp89LYDRzp+cEeJKa9Akn7ojRKTNeOlrsq4w8AHCXQJTBI5lCsEObSBVBfUTTP8G6ueLzaHiZSlisIEj+Ifn7o6lSGayV55vkOPiAaXGPZfwG99i+lmp+p0Z5E7O477P6WizbRdizIyL8R202OWTSz1voTII2F7rI32Howrnw2Z+yNwqZZH9h3JdPGACtYiKjKZRONvqanz7smmy2o3X/Y34NOIvTob22lRO0B47YQvB+gLq5b4XR2PfArobq6BqGAA5CocMNGIetOp6tWmH4cTejqaIgxKJduZgWnh3Ix/+kat7/0lQQjq3IFGlr6It6CKszv4lnBRGV1qJgS4XwKVzfyrwyXDzwdIQT3hdjgvAcIqe1/4lQUseCY4/iTafpnQ58/W9DxT7uNI7iGwXACP0PiEVM46gB99QoXrCMv0/aPeITgKLdeS7bg3MHflWprn9L7kdvu7DAL00khyPWO5c0Wtggfk3eHFTzb8Skh6NyvrJEmfrTO5aeWNnUH5W/TB2CfI26WwMifpR7DaX8dl4p2dNGryeytEg/UkEGfHnTv2X20heX7lSO/EIJ5AezI+ATCvJ5//f15Q5LBocaQAMRIWMtDPBuT0OlJ7wCTXxxUP4h1zpaaEWGI8JAcMKusWxll8l1bHRn25l5NkYvCAenyKwlxKo/zsGmmRuw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 8:34=E2=80=AFPM Joshua Hahn <joshua.hahnjy@gmail.co=
m> wrote:
>
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> the retry is unlikely to do better than the atomic attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
>
> The retry also doesn't pass __GFP_NOWARN, so failures trigger page
> allocation warnings. Even with warn_alloc()'s limit of one warning every
> 10 seconds, these show up O(100k) times per day across the Meta fleet.
>
> Skip the retry under PF_MEMALLOC and put the cluster back on the
> free list, as the existing failure path does. Callers outside of reclaim
> are left unchanged and keep the fallback.
>
> In the worst case, shrink_folio_list() activates the folio instead of
> reclaiming it, the same as when the retry fails today.
>
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

