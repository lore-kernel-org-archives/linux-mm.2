Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42844606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YqUawckg
Received: by kanga.kvack.org (Postfix)
	id 454386B05B4; Thu,  3 Dec 2026 14:53:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42C586B05BB; Thu,  3 Dec 2026 14:53:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31AD46B05BC; Thu,  3 Dec 2026 14:53:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 143FC6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:53:38 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B1CE5160122
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:53:36 +0000 (UTC)
X-FDA: 85503721632.03.0D16EB0
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id B525D20008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:53:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YqUawckg;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.172 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796327614;
	b=42XGMTnqapyUstkLnB9i/L3G0M1oCE/Uf/n2BinOayqVSSNdKZ/nP6YqZa42SJ//+EnvPW
	oUL1DfPd9vz9hLKxKPdYwByucuVkPXdCUOozp3ZBiaH/0GN4FnnrmbFIuz5+SSgjF3ewTC
	RUWyLSeGuT7Du8kTWxBDsN0aHHLGXpg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eWKlLYuLepwoD8FRRxsUl6snXprWMqgLDD/genGQ+Bg=;
	b=XeFuh8ZuFOSnSpWdWUh2tOKqY6u/jU/rq0x6f1YdG8pJ+jhDk/Tqxg3WdECAwxC1+sQZEn
	UO8qN4uOrt+Q0PaIHor8HYoFuY30AWYayOn+8Rn+Nx1ghTpjuDGq6gnq4FlLqokzPYntjD
	DQtMPZBHyGASDBcBf5HZgO/Itl1XEc0=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YqUawckg;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.172 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so1230681fa.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 11:53:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796327613; cv=none;
        d=google.com; s=arc-20260327;
        b=B8ntPwXHlNbZOKbfzBnmAl9NKHfQX5zNTKQQNF30aC6eg25fZAF/dpMZQhZQOIdlJG
         ht4ArQmsuiVd4PVS4eY3V44u7wRPEc8GpFrdVPm727j5E238G3p70mfxsoa02LFHZKWN
         OhstbVkFahPXWTDtCyY5MWk6go4HJATwKlsKR0hxuABv4yr8X8HN/U+npa/joxGdptxD
         r8UfTKfVevh9IEOqIqhHgM7lOdRNN8M3tRqP8fK2OCqhRznY8Nkrp6cmeehN7p9GtjM8
         nuVa0E8ByFJsgkb26BLeuGncsDXDz4S7W20edzWLvEIC77skfSVlgLEhJnYKAfIQ6t2F
         uUvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eWKlLYuLepwoD8FRRxsUl6snXprWMqgLDD/genGQ+Bg=;
        fh=Rp9JcotQSQ25Ta4zWC5agGG2N529wpVPBIawTzH/tWs=;
        b=GoRm1efKZTyjfOSXvzyZY332MJTsCvDDWGp24UnogEBgqoJv+zmpl0Dy2NL7c0g/fL
         h/jgG6gywFWrplQ1XqlFqAX8ZeAHHmZsd/ooHoXZ0uowgYE1MGBU3ox+DjpwyMTQEKS4
         68Zy5kYHG52hlrCJ354mQEalciiVq0Pv21q6ccydUK9/aS9ZvSDtZ180A7ZuEY4coC5Y
         4lO7Y8Mqy60rXGCkJB+C5yRwp5Gpb6A7XV0UOohLGPqPHIEunYhehxlaVwsUMOKE9SGB
         aUYB2R7C9nlrqlCCYilwyVu05ubIgVnOMdIKoDhSwQdG+fl7tbFOiL20fXJcdDTU1+0N
         avCA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327613; x=1796932413; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eWKlLYuLepwoD8FRRxsUl6snXprWMqgLDD/genGQ+Bg=;
        b=YqUawckgVMKHYcT40URlMdkA1WyQIhwZDPRUMmIGyuGaajLzaWwbNuFrjCUU+y80zO
         wPrsoprvacSoNX1n+/6Q6zmDmR0LGZi92XmzVIoId2MQxNTP/bK7f07mr2LYwaHxcxt5
         rw/2/VxrQtdhLvy/g+fvUDqMNbrJ/hAgGzo8gXR8YUb0TD9FmPnatxgT8cLsWa809t4K
         ySLUwzp2ubsgwk94mc2+YPfV71Av3bO8/zjgKORVC6H2yRUe1uYcA33tyFapkP7n7PFp
         HQs4dxO9igVYuURqKOcNaBwXRkxKZsu21PE/8nAW0sliSMADE3CDLTG6nDZ8fhTFNMDe
         jqIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327613; x=1796932413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eWKlLYuLepwoD8FRRxsUl6snXprWMqgLDD/genGQ+Bg=;
        b=s3SQofUGle186hJcHlg2azlY9NMHvq4CRLaveoSBnoUWXjbhvBuNvzAkd0JI0rM6oW
         TNsXeGihT98GCOw+fN53p3dTdCK/HIHEZKohKUl8rNfine3XCQ2c1M1L+iB0/6DMAlr4
         YT/4rkmCmCaODYzYSp2CRrKiYOv0Gb2SAGUDFaherGikdLrpslxSLm90ON74PCXH1f2K
         ZVzptX3zT188ukCsXhOI6pWzmKkNGD/h4xbJ9yVGGU0BjyygpCym3y0yUcNKWdlAhxIn
         /1mg+15TXld5FTtl6GZWhhuaEre4dYNmmrjyRp3QVvEFv/NxoritauxZ+hohmVtCaJJE
         d1CQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ9N4SzWK64Ko8OEyF9tRtlxfWspZRZzYlShnfaObiGJ+fR3LNo2PkYkj3bJq58jyXu+GXcFj5Ew==@kvack.org
X-Gm-Message-State: APuU4Z8h2KF/fJ5ZWXbiyAv7b8D5eDobbuOxhqlvYHlp0kQ1SaTiuAI9
	mSVguKQ8htyy1mzhP03QeiY4GMzgkJA+hsUcJFqJkQXR6ygSge43o7XmTY59L2GVkFPro9R6L41
	5NZVD+Pl0P5pb+eQRwoVwE9FCb916+gY=
X-Gm-Gg: AZFdTZcd6BFQ/+OTFpX+ImIEjHJKvQyXSL9erifgx9FJ/kUHq7uLMGqvLoGjDV4P6Et
	cSO/2VI+ug/wsv8ifaBLzjINmQ0pdUpFXsX4o7PmC0aDLKlq7daj6tiQ+beRLXItkzA8SENzlZg
	5uptpcIa9+J50eTkZ8Q4rqFx6mxXSqiH8PSdGoAVpUKTfmdUGX15nY6HF/OkVpE+XwmPtgm24co
	h5rIzJPPw+s4a15CFnr/A2nurzDo3dgGrYu0ETS871nctKw3BmsDf06MmCieKwAFZmTlQXvVYWS
	5OPTzRPx/t+RilaCge6n59ruLMZXgU1kxIrQyK0aJT6xI5E3VpcabgeDbO1KSMVzcVTdAF8mqfD
	5JOH/5t1U0iDWTvE/33kpWCdury5ayrkwBsXLH1Lf9K/7TiJ0JARlrqYWpcGRJwZ7X5WYaM5EqZ
	AHVdFuBgzyyDKONAO6gxVyXdZ4cKru2Z7DUgvA3NGUDM/nRTRZ/qkJ
X-Received: by 2002:a05:651c:1474:b0:3a6:58f7:da9a with SMTP id
 38308e7fff4ca-3ae7fabd3d6mr141522591fa.27.1796327612677; Thu, 03 Dec 2026
 11:53:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203180253.2129141-1-usama.arif@linux.dev>
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 12:53:20 -0700
X-Gm-Features: Aa3M54q0eII9Oe7ChXo8hRJ40ZR-d3qjITzJsUgdQ7SemzK5jgLiNxN1NqCWlLM
Message-ID: <CAKEwX=M8CGYhSJckVNbiU+wNhALpb87Nf7JCftjTHSa_xzckuQ@mail.gmail.com>
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, david@kernel.org, 
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com, 
	baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, 
	shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B525D20008
X-Stat-Signature: yr4c664kwiy194z4ps4eycsdzeywgjdp
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796327614-173892
X-HE-Meta: U2FsdGVkX1/FnOr56Pu4aeBJX53SIbq4ZN0/Z4+nu9cJK5vcFj6rfwulOlekyMi2uiHzlm5u9+ED3RCHrhw3sv/+sD6YiYb0+GX9qIj/qD4HvGzjeLijWaw1LKGAC7cqlvTUwyLreK+6EopYE6hCsyx6FLipvAiosJ3ztV9x3EOs4kxMdOnrPxOtsqaPrh9qePx9BAN8AfYR46zUy91NK07bJX3HcNHK7qp6KdWAE4hXjCnZBI669VODVf4n8ExMHq8fB6F3BttoJU0Tay3ooS6CKFpOLuyRvxSav5JVCZWDPGq4mq3Kuq3d5QVPxK/2F2laKqQ8rSLnzJPv8/o4dOzQv34tSTvQIRt+5hkhzxVSgUh3Pa1ND3dt8yjRcqH0ef1w8Se2XhKMekqjAq9ooAMCrbedZ0KZ3dCX2k2QqnH+bfVJrEnAdmWAzKKjZo4ZMMe4kUK+cnCXLA15Nr9Xi8KsM57s2OH3GIcym0bIBVrTyi497aOlF+7r3owyXMOo39aygYon2kB0dpz92R6ELjLpHfDD5jKP8+rjRcG2l4PTCuVxj10r0LmKUW92+np4j4QSUk9UFFqyfa5L3CzBv2IOt/7QCfmg2uQKYfAYOQ59XjJ9xbPB7DkP8glb0fR+GS2KcwS418BlikRw9MFjhLoJxpUuJRmVL52nlTreKOGeR2URVtMgqbB9yJhAZ23j7hoItDNA7uMf31IY36CwiKR2isziDOKpl2+kjsUwGtr2Gs5Ol95MmKgxF8bIKfWvCU2szzrT9+hyakwLorl2nYjBrmx2nGujZIbWvln4Xb/aPrKC8VImZe1P16bwffENamMSK9XAXHrdGWpYQcNC2OrWMHAtwRxbY4uo0IlKdjuWWnQQ4dhOii/Hhn1ho1OdJiSx3dXxpnWGyYoeXqIwrpennuenFCvUUzbmuJENdgHQWBFUwmnp0d1Mbv1Ft8oPd9DWwAZoB2YGELlx39d
 Us9Tn9/U
 YW4M8BX7RZ8b1Cy/GSSesBz39iECtj5z8UM+311YEceXi0ZRw/CGE42akdrbFvOdQIzKDA2t8jeXViunEQgfJKQEQRySg+thU7RgQM3NmJLznDY6qIrcohH3w5hef6fLpxGJOlUvw+y0x5Kgq6KZqk/4oE0YwapjZTQwc5Mp9RddVYrWmyq++1gWdJV/vr/7MKrA4h3MmHQLbPzLaubFZhi2SS/U599Kns/dcSs4yFTOFgLL3/pg527rLffpgItFK6zMMK56DnQKlKtkVvMWyurhQIT4LObEI6sZXjdhs/inEFCv5o93Te2+QGgb8hU2fuvGUmZoyybYNqC0UhbwqFgRZjn3NkkCI0GVmdGh1eYaByd4pu4yE7VvwMkJ4UWJoUxnjCpKmz0GXECtTYHuwCKIFMmCfR5YUbtUMS9VPZCE0dCzF37EQJH45CxTct2104odIhJTrjCFo7jf4fYULBZmZYd80bpAjcq01a5PFjKQ/30PovhJSCg5zvoBaCTwXFJx3r6oOZ0RAP/ie45c8zMqp4rY5mucDkfJRqvwDA5zfPtl0pTWRT3v1lL2AWtGtFAl8CTwC4Wt1zcupRiHzMjKyoEPSr/OmzsGGG3dzGxGkBOEIw0C5DqUFLh8HfjMkSAcB1wUDkgg98Nw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 11:03=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
>
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
>
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.
>
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pag=
es
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3D3, faulting in 10% of it left 36 MiB in the swap cache bef=
ore
> this change and none after. The memcg grew 24 MiB less and the faults too=
k
> 12% less time.
>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

