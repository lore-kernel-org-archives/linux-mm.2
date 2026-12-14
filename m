Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFD8D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RARUFhVj
Received: by kanga.kvack.org (Postfix)
	id 11B9C6B00EF; Mon, 14 Dec 2026 14:10:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F2D66B05B2; Mon, 14 Dec 2026 14:10:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 009B26B05B3; Mon, 14 Dec 2026 14:10:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8D1D66B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:10:10 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0E28B1A0152
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:10:10 +0000 (UTC)
X-FDA: 85543528980.16.4F736FC
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	by imf12.hostedemail.com (Postfix) with ESMTP id 0FA7A4000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:10:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RARUFhVj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.49 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797275408;
	b=dmhu5/aFL7ymW0qeI0ZHCooZpM+A/FHyHskES1RaO2fpv/AoqF5DFc7eenQUtXZoTTDurW
	ijc4Vj0g1qWJPhSBrS/sOhiasEzRM+YF3guqYAhV2Gnz8X2F3fie8CC7cf8zDLg7RAk2vu
	3gEyFHYHa9WWoxKjsQZY/RnuV5kIMaA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797275408;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
	b=h93ycKNY8akEI9VcGUD0Py2918U9pFmfsMWSF5kN7DuHo66yF4cV+3VZ7ilK3SVf2TI4SF
	HH4GhhpBEr2oHinH1PhTYkf2UevJvKyklKmzpaqH/0Gdj/T1Yhzv/m5VHZUHCYhGoKUB2C
	eVKU4midqNQOOraqhdhb62XWZsFDpsk=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RARUFhVj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.49 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-675ee8fe788so630d50.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275407; cv=none;
        d=google.com; s=arc-20260327;
        b=CpwzoCTQi3aDWYnfexIwtsEUDfeNprO7YnN74ujO8USKeQq0BT9gFZNtuz9XIw7DYY
         KhJRgpz4LVBqLSR+XA1cATG3tnHwe62ojTv8cFBeE5pVB2djyhjEinNkOUwbC/OwPuqw
         Y6iCWzPcEPQ7Tew8Fptpup2YVFGGICuTX/QSXW7tMv4QzvxGMRDZ8QL/6sgjt5zMOPBN
         1rc7T+PpAVLWhts6CXOdTIZLMLj7yTyMV+7/Nbge6iVpzXGmd6Hy6I9LK8bcV5sQhaGr
         grzf3p2Edzz14iiZuJUk/1SEPZTrUDiJbaPD5synjqNTWmwNiSirr87RPPPyHgaBqd2B
         /38Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
        fh=B0jwpr+sDOID6uZCP/u9Xhbix0zOT4lkxVCksFo0T8g=;
        b=NDt+IAwvsb3bv6P93472qT5u3QfaJXKGawXC1daO4R0Yn4bhgl6uxWpV9Rt87QaFxg
         6O3xTL+4pyLUu2/9xK6Zr6SGemd9j3/myFOTZTo982T8pCqSW5VDCGP6xcxovGR/1rMN
         iA/3hpjFEat9Ymxz5DrYeGHRQJZcfCUsFGyDVO1BbuA90v3b9yciRbvBoK2dvk45QPnd
         cJVJbUl6RcgtBYKrvr/URk00pFb9+gzDgPfbAQWM1b8Se0YLC3X+1jQj97IZ1twp6ZAt
         aO/bJo3EXYISUMyI+s6BB9/mSsP61VjsBzrid4luDyFj38osgwB4/Ar/oBrf6ibod4xH
         vHLw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275407; x=1797880207; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
        b=RARUFhVjqWyqWkUQLUyx8HZZdDe/qKqbK5gY+/aPN5BKrTzqPfsKdAkGrhqQkWsK61
         arwdgi+99ESYmwU1+x9XGriEs/m4NS2hy/tOWUMSjnfuhF/gqgn9gFTSCukpWJ+gzbKA
         CmpaR3yrtsMifM+dyaTp3gYIHxyQrJhaJ6KmlDih6OYzBTtk13kEjc8ySWWts43jtjZ+
         rFj9HW96W/DsBlhwbdOo+6enpKD7RDasmbFkiVEb1VdC8n5vhyuPOuISqqU5S4eABnyn
         YbIqrGTj2Hq8RWWVb0zIZ0v5iTe6SOR1D66uVOJ1fni+2p5alHJb1hP/t76Jrufns4ib
         tbqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275407; x=1797880207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
        b=NJNE9g/NsXyUlltf36Jcz7D2uysqD740cNyU6/dG00i7hBl/y9BzVLnPsLdX250wsT
         eSIAu7eYuIg0ZXz1SV0++xbptBeYtk955NDYC8B8Nnxu8lhyfTonZmceGmLFgytjwQzR
         FvcIZEJNJmcuJDZFBmF+/1ggd/1VE5zX41c4sA+4FCJQ0fLvk2nvw+FqX97hllLyR4Ey
         H4nz23bfMkDx2LJAbxeVd7wJK1LPKtxNo+sIk764aV5OEFY+PyKCBmzBGDaLQ0iJJlnh
         0vPS3Di63Nc6MVAg/+hwpeqqVAMZUHV0KsdSPOzqTt+4CTdSkepzoZztsvKFulqUkQwi
         3M0g==
X-Forwarded-Encrypted: i=1; AL+hErFacUbL9zplf763pd0jFhDNgnAmR7QpwmSnh9wELzPT2rRIZE3cKPrpKjvEjoRUtVNeU8z0MldP0w==@kvack.org
X-Gm-Message-State: AB4q+uEo/xvmGGeomAAbGy+QVtg5bXOcm1I9ZhVAfLAiNL1HIvLk7d3H
	j3FU4p0ETb3kI5HUgHCQ1NO/vGPmX4Z7VzKnhz9s31bWKTkwqC6S988ZJazi3D199a89jw7vc/p
	k/Yo57tR+tsFmv2kljH0r5eXrhBDz2qo=
X-Gm-Gg: AZFdTZdRCAdWDbH2vJXXj55B6j+yRX0pTktYYKRI/s1pHdb5L0AXv9ju7w26aedix7z
	hvCoPucflMYuhPqec9R8HrJBXvzj+f8Nu/vCsLkrDI5YKdlYGYB26hno2Rlfsvo1y7bdp7/xffn
	9nSAVRbOT9TUVJYQqeD0gjgdPsyFu8RQs9ewORQC2FBRQlwI9pqmWxvEXERm8pajS/qLaeFE3Uy
	DUxqCCllTBV5jv62a+pjbeQZH/LLNX62vhaGM6akV1BYp9dVhz7dsXc9xY9BL2ShrYyjs4rHugZ
	jm+JDnevM25rKcdh75JVToT/ec1+0dvAyGDtqiVS9rwB8024uECP+3NBR8Pm+9u1jHbZZP4g1ju
	yToWwSucnNrmnDdRcs6MHo3XYZ8gFLVVp7h5peDriMepGoBCcfNPAq864
X-Received: by 2002:a05:690e:12cf:b0:67e:5ab0:9900 with SMTP id
 956f58d0204a3-6805e8964c2mr7648203d50.5.1797275407084; Mon, 14 Dec 2026
 11:10:07 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 19:10:06 +0000
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
References: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:10:06 +0000
X-Gm-Features: Aa3M54qO0AtXD3A_HhAsE5wkWbJ1k9RVaW6rufFIMOdzVdJ73iVJFrim6RGFjuo
Message-ID: <CAPAsAGw_FLK9mqSi51eont3dYU6tXD7c4aqMeT=e_nWfXCZg1g@mail.gmail.com>
Subject: Re: [PATCH] mm/page_alloc: simplify should_skip_kasan_unpoison()
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, David Hildenbrand <david@kernel.org>, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: oxt3cid9769gwju8th9cdg4q9jqem5rn
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0FA7A4000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797275407-898567
X-HE-Meta: U2FsdGVkX1/QZZV166bMVipAtHm/wxPcIyUGMRQRyRk9Doi4gjmm7An09kmTWCW1Bcvwuz7IdklXMN5UFJ1a+GjSd4m8ABCpKm8L8/9fKC1OFpljqQTQZyC9OrTpSNXVSL6BvOhcgeCAJ4Ln5QBdBydzW3VQ5xEoAxP9naSTLSR6u5/wFlfQ7WI6jAGwrlA8dtCkH/ySKYTLZ0GPIqP47rOPo+u81WAMVhPzcZOKekhMR7ZWxc1z7GpGVCKJgdvdJP8EztcYiFYgjySV0htnhMkKukReGzVs4JVT5lZ2enoiERbYC0oQr+qeX4uyfThOeJOnnb/ZasOQUuikH+T/Ij0OeIUH2+My/d/TdH5c420Sw8m8fktDhlAodxGkz9W4WiQnl63vWF+oZPb63TcIeFCtDJEozBb4GpjJBzbswhC8Z3QyxXAWiC7ORKwbw/kvkqvOQItrZcNTGBpVFXhysCS2F/VOeDj+/Kcyl/xk+636erYkgw8pyjCbBU1aM2ss59R+vKdvfb8s2ZbvZctFqPXpCiCXQ4p+SkOsciLtiOPXvvRWHR2otPGV5yB39g0NILvu8dCOqR7l+hDW97/RufM+OIFpLbNhAZYKMYkJUcniNSzGdBY0RQJIcnA6cFwzDsh3D/354fz4bczjRKaIE+zh17RStaoe5G9gDtNcY8D6oog0S9fvPaGm0kb1Y4M2kwu/mY3nPLsPTDuEJfmgFRLIYaRseuA+AW/LB8LMyo1oPHI8k8RIpvZq/EhOGhJ87LUfL0d+Rb50sjhd+7qbwWl9++6RQP/sj1QnbUeyVWDwA5Su4HtCEFOqQagnkBMYtsBlGxf8v+QqSkUasvWDB2E2RzI+MIj6B65BwQ3gBpBq7pJe87yPf8uNjyk3Z/vJGkLArISOd0CuJsl0tFSjFgJXzlmc1wzZZvDfbCMccJi4yNaHWPf4tFHp9G6SeeWPLCRXGe+9wTMlgYTdTl0
 AQeJ2hRn
 mLqzvuHrYnrxOXWzIHd6nMbJul7XGKCYeJ+rVvnjzMPp7bGaO9bIA2a8p7CA/r9IovV2N5bHUZVBVYY6jP1lycxn82reRpp3Ylt309ePbQ5zdMeMHmG+kiFMCDR1u1E+8igol/ee+frUVXHCrwpDS/SBdczg39d4LVM6U5oDVYS2dL/6xuQKHoH2GkWdtFwLwPPTo7A8XmBcQaqk2wYRqfKu5pIEXsTPNhAIPr1ZM/mjtdi/ST/J39maeSldhuAr+9HWsdt+toJicKUvjx+ZhUiOEjtP7Ei0oZfaUsq5BBb3Uc/OTnZWsvG9m+bsJDUkNH78Fs0t4+iKxDzcNU47IkiQERDFj4Wk3itSm/MoUD+7vrDGqF9Xq+a4++OH4LwacS4dqMncThDR4/qIL3nMXNpCn/MxyIju4nW5XNyW+AboRXn7qTtGQHsDtEuj1hPRVZiwkj6umYYg6oq/AdhkukWM052YGEfCyPIBZl/WOBIcUAGuW14WYMXr1zntcq2UOjO5ZLj25IHvkODz2b1YntGtKSMnyXvOeTYH+u2SaJKr1cWRlvev796ZpXu/TUd6557+pqHyzYHcvvTyEJs6Rs1qpb7emT+1fBnnyNiuKKtqd5E/lwtpO80WNM66M6eZK9k4wUpTNQaxxlVFXXAJFw4bRs+oAF7jq2c+JYtyUmXJ3vsOdqEYMOen1NWnsjTkcZVtbLeKoHV+kdptNhMfUulfhhxmI3bd4oaxcSpPPa/49qKdA9qA/xgEwg1pFYIVXz0rv4Lf1pIA2klzQPgfq/N5Eb2rSX1soHhbX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Pierre-Cl=C3=A9ment Tosi" <ptosi@google.com> writes:

> Commit 53ae233c30a6 ("kasan, page_alloc: allow skipping unpoisoning for
> HW_TAGS") introduced should_skip_kasan_unpoison() to guard a
> void-returning kasan_unpoison_pages() using !kasan_hw_tags_enabled() and
> init_tags (__GFP_ZEROTAGS), so it had to explicitly return false for
> CONFIG_KASAN_GENERIC and CONFIG_KASAN_SW_TAGS first.
>
> Since then:
>
> - commit 6d05141a3930 ("mm: kasan: Skip page unpoisoning only if
>   __GFP_SKIP_KASAN_UNPOISON") removed the init_tags check,
> - commit 44383cef54c0 ("kasan: allow sampling page_alloc allocations for
>   HW_TAGS") made kasan_unpoison_pages() return false when KASAN is off,
> - commit 0a54864f8dfb ("kasan: remove PG_skip_kasan_poison flag") folded
>   the sole call site in post_alloc_hook() into:
>
>       if (!should_skip_kasan_unpoison(gfp_flags) &&
>           kasan_unpoison_pages(page, order, init))
>
> Furthermore, __GFP_SKIP_KASAN is already 0 when !IS_ENABLED(HW_TAGS).
>
> Therefore, remove redundant guards from should_skip_kasan_unpoison():
>
> - IS_ENABLED(CONFIG_KASAN_GENERIC) || IS_ENABLED(CONFIG_KASAN_SW_TAGS)
>   is covered by "flags & __GFP_SKIP_KASAN" folding to 0,
> - !kasan_hw_tags_enabled() is covered by kasan_unpoison_pages()
>   returning false when !CONFIG_KASAN or !kasan_enabled().
>
> This removes one redundant static branch in post_alloc_hook() under
> HW_TAGS and keeps the assumption that __GFP_SKIP_KASAN is HW_TAGS-only
> centralized in its macro definition.

I believe the intention for that static brach was to avoid additional if-br=
anch
on allocation path when KASAN_HW_TAGS=3Dy but disabled via command line.

However we can move check for GFP flag into kasan_unpoison_pages()
under "if(kasan_enabled())".
This would leave only one static branch and no additional if-branches
on kasan disabled path.

>
> Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
> ---
> (Based on mm-unstable @ commit 6e0881316159)
> ---
>  mm/page_alloc.c | 13 -------------
>  1 file changed, 13 deletions(-)
>
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6..0bed264f4da4 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -1793,19 +1793,6 @@ static inline bool check_new_pages(struct page *pa=
ge, unsigned int order)
>
>  static inline bool should_skip_kasan_unpoison(gfp_t flags)
>  {
> -	/* Don't skip if a software KASAN mode is enabled. */
> -	if (IS_ENABLED(CONFIG_KASAN_GENERIC) ||
> -	    IS_ENABLED(CONFIG_KASAN_SW_TAGS))
> -		return false;
> -
> -	/* Skip, if hardware tag-based KASAN is not enabled. */
> -	if (!kasan_hw_tags_enabled())
> -		return true;
> -
> -	/*
> -	 * With hardware tag-based KASAN enabled, skip if this has been
> -	 * requested via __GFP_SKIP_KASAN.
> -	 */
>  	return flags & __GFP_SKIP_KASAN;

The better way to simplify this would be consolidating all
kasan-specific stuff from
post_alloc_hook() in kasan_unpoison_pages().

