Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91671606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 11:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMBVJEEy
Received: by kanga.kvack.org (Postfix)
	id 55A786B00EF; Sat, 26 Dec 2026 06:51:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50B576B05B0; Sat, 26 Dec 2026 06:51:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 423536B05B2; Sat, 26 Dec 2026 06:51:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 118AA6B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 06:51:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0C07440219
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:51:17 +0000 (UTC)
X-FDA: 85585968594.10.E59CEF4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 269BF1C0009
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:51:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NMBVJEEy;
	spf=pass (imf20.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798285875;
	b=qzOLwTzI6vEy10KRciEfU6AI3kpF66FZu4xDrNhG4OPLFmxW49CJ7M7MjYKYIMSjVcTamx
	sNuPBeoVHJCGcOqteF5mmoG+qGYuzociBwX6+00JT2cb1X/CJ9h7rXgNTl3j/DVLQP964A
	6u+yXKCqsFuKxlIhTjvU4ssET0VBwUk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798285875;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VE1rqTB2gEvzvJB519xKqO2nJGTyfBY7ED8XSXXrFbA=;
	b=QDMSpV7EYPzvlTM5o1Dct+c6MYhzNElsxEO3G8u8r7UcGA4Um7HU1yBqT3nPlAbtc25s7m
	W5GPnHQJZGZVYfQgbe6Gl76Y59zGZgbC+0Kmm5ShyX5Xem5wdt+wcfjmHt+tjX7JvgeN3e
	TnWFJ6nVV26HMWU+u1l/uV2E6Qjih8g=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NMBVJEEy;
	spf=pass (imf20.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 22D1D43E84
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:51:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E371F000DB
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285874;
	bh=VE1rqTB2gEvzvJB519xKqO2nJGTyfBY7ED8XSXXrFbA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NMBVJEEyX5XWhPtbQUc5YyaFVymL+70FzBucKCzByhbQlMNHfqrdN26RqBrguR5l5
	 JzpPBvx8UFJ5EkVhtrroeD+CxiboWEbmDIEicfAVmdOx4aGzsRnpZszzDRGaQU0VoP
	 qfQDaP9NSH19o/+UZxuG+cMvl2RGwOJgOWKW/Lsdi64ksyyac00lFCxbtMFF7Nhtmz
	 N5in0AzCYIt6bFeiXTWhQnWAGDJRI60hE3HLYv8cC9LyrklSaxk9105IA4rN98iwrC
	 n7/hUhkfxrkV3/lzV8570QSfJ4OM19Tnzt/k6F3D1aP7sHl6vjtQgCIUxeA6YRO1Py
	 6mKf2q/5ww0HA==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952a565e2b2so285034885a.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 03:51:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmQOFIhoPJV8f6EiVnHLvTKlJzDcsNNOCmLNCoXhJuA/R+JazA18xUCbCgtNPWHZYpb3QnpQk3EA==@kvack.org
X-Gm-Message-State: AB4q+uE4gj1YxiFXuQ+X4C2cUqdYynqxThYSTe2OIXErb+F+54uGudcH
	7HQptynlx3TcOXMGTSk0vMiIt4vcDKmUrM7YYvxNo/s9Gq/moM6qf6VK225VQdUMihAPtq5bwRX
	ANoe3NRF7K/P+sec+HsibqdAEpq3v2ZE=
X-Received: by 2002:a05:620a:44c7:b0:952:bf5f:e38a with SMTP id
 af79cd13be357-9562d1841eamr2405138985a.28.1798285873375; Sat, 26 Dec 2026
 03:51:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224063133.2723749-1-vernon2gm@gmail.com> <sashiko-outbox-287951@kernel.org>
 <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com> <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
In-Reply-To: <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Sat, 26 Dec 2026 19:51:01 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>
X-Gm-Features: Aa3M54o9ALNjmkaG53_i6wJlB3dIy9W7SQFtNt3RBtpX8TAK6At-SE513E41Kxg
Message-ID: <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
To: Vernon Yang <vernon2gm@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org, 
	kasong@tencent.com, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, 
	suleiman@google.com, oleksandr@natalenko.name, linux-mm@kvack.org, 
	Vernon Yang <yanglincheng@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 269BF1C0009
X-Rspamd-Server: rspam03
X-Stat-Signature: xqotbc7mdp543g57bq8wgcz7agiyztt1
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798285874-641981
X-HE-Meta: U2FsdGVkX1/YDBExPirRWVBvqYfNqvnhpo7mOD4CDkLvTgN9hdQQ4uBg0wASE2/EWwGhwMKykbfaVNevY1Eiu9vlWKLqEhTt50R56d1fwAGcRyTvDdi2x+SKYoNnB86yq1IsxhcF5wR9DlGeM/m0i7RIRxqgiiLffzplwTofs2Ulboqc0uWE0bQLvOR9LdXe0wVhwFTq/2MFp0YYs0koiTsS3d7sdtXxTAVvKUJgo9WnA/QhrvoIwa6htVxAC3O27fgnL5Oj6Sq1osu/lQ3SPzgPN9FiRz00XI+g/taIfTWBFgJl97is9GUmJVpywf9TGg/KJHqUIftVJW+2z3tbOjNrj/n0xHvDGeriwKdvEAgfaBWlLKVrLtEycinctsKbQQQ0y0Hijz4HxXyq7KyNdHlw8mM94/84Df8p6X1GBzhg/L0Byf5wwHdGX8KxHz/vSdI3msxHDZYvDO1bXG8t0haOqNOvrBZH6feBkE5OVTmkgCBaI3xjcXFys8lVLXaJ6rtyX9gnFCAH5UhkFf3VVwsqHCJfg3Tt0Tp4abDMwye08Am5XgBKS3z4MGxYVmnMZ3eSrljo3A4eN14eOEbFegnYEdasEl6nO0js02BUzWJGe3ERaGwUscwf7Spa5KDlLzRaBBHwYupUaa/2porhew7+HJzQmWtH7DGdZlASEjSctqMy4FSQjzwKWHWaXAQy1uZ9cfu0t9gLZiK/jezQp6JJd83MiN5ZeJx6ONpeX4oF4i/BczurMF5IMdc+zvZaWZxAyGj2IdDPtmUP861K5n7ZS1f9SnSUp/4giyRg7TkcqFxtB0HJjgJZNKMQcq7XZJJ9TABQNJD3vyIKI0G+bC0Ot5UfGDcuntYda8CrWBjWst5D2X/FBc+Nx0PGVwPDizo+IbnsFe7cf13cL3+xO1Ps1inHFVufk2d8lO1ffvmT2VGntu/uNrJ7XNds8q3fHycjVV5PmNNOgnh/B0N
 s1mL2EVw
 xDvoLlev5DUmTnM4p3owM5VJQJXs6c3Pv03Dc8MSoIcRsTgZfcL9oHD4zvQNSUAIXWcLb6PoPNdmRfpt+Nvck5zDkFnUU/8iTFWeAfYWonmiU4pzQ8x66X3Oz6py6j3XNqcm2GsgaSZBGZf9Z8suKThF/OVFKQYlHWRrZ7GKkCeC1Vao/KbSCFAyGtiHptmM1vgt2OirxclRxcryBxaDvcRdRUey8YP8ptPne2KFsF9lbinWmdOYcrs98k4rwNAbRI3p/VP0SfRKNGiwcmxTwXYO8BLK8WRRv7C7LSst5TBxXuMEsWgnCe74i1xd7r6lpv4bq9wUWhH13N5x7FkpXa4K1JZvmpo9GuI1O7WvtIQb6GasfvgRBpAvcxNNFRkLP5zgg2op4pSNwr0YCOkoH5k1+8ttKpiLzS5lX6eRm0OCDOKdsg/kv9Fc7ZaXZstURzUZUuOR8ejW+u+Ye7b9HxW/Y133tpcJkrqw2vI1VEjGZfbUgm87JORx308Gvofc8QPcsL153iky0mf38mpOTNo2azOBFbCEhl7B6YUiZ6rAs2hHIHqKw7UNWNO1vRxUFlRPaEJtyxxCEXvU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 7:27=E2=80=AFPM Vernon Yang <vernon2gm@gmail.com> w=
rote:
[...]
>
> If we also want to fix the pre-existing pollution the folio's memcg (on
> a cross-memcg VMA such as a shared file mapping) in v6.1~v7.5, we can
> simply send the following fix, so that it will also be easy to backport
> this fix patch to v6.1~v7.5, and then just remove it in the cross-memcg
> aging series. Do we want this?
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f3..6a89fa7975ea 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4693,9 +4693,11 @@ bool lru_gen_look_around(struct page_vma_mapped_wa=
lk *pvmw, unsigned int nr)
>         lazy_mmu_mode_disable();
>
>         /* feedback from rmap walkers to page table walkers */
> -       if (mm_state && suitable_to_scan(i, young))
> +       if (mm_state && mm_match_cgroup(vma->vm_mm, memcg) &&
> +           suitable_to_scan(i, young)) {
>                 update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.ma=
x_seq),
>                                     pvmw->pmd);
> +       }

I don't think this fixes the problem. We need an exact match
(`task_memcg =3D=3D memcg`), rather than a descendant check
(`mem_cgroup_is_descendant(task_memcg, memcg)`).

