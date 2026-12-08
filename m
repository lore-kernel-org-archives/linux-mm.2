Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E94A8606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKFkeCfU
Received: by kanga.kvack.org (Postfix)
	id 04E546B05B2; Tue,  8 Dec 2026 14:50:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 026446B05B3; Tue,  8 Dec 2026 14:50:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7F256B05B4; Tue,  8 Dec 2026 14:50:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA6D46B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:56 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 42805A762C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:50:56 +0000 (UTC)
X-FDA: 85521858912.11.55617F3
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	by imf19.hostedemail.com (Postfix) with ESMTP id 37A7B1A0017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:50:54 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GKFkeCfU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of andreyknvl@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=andreyknvl@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796759454;
	b=cFIr9k7mn6uOjQpLIfBfXrQccZf7pxHR4ANkaxRjMJ1ZbW4Ffc+amUMRxZbruolOAAXgdP
	mcu4e6uY/DWZctVdk85KhJznorS8HfmQY9/v02Aee8SyXWcLwYoLaruBiRCl30nIii5TRD
	GbdsZU3Ht/Ziv/19Mc0vlVRUCn3SR9I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796759454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
	b=wZxdlMRzhBn+k/UeM3ioIGb9juSEV1pghx3tqHSyZqvtCwZDIqB3iQz/XN91cV7D0P3v2w
	2bdmBqe+2JABPUHa/EkqkPnmfZ4PB0KKx+Ldsa4TLLVUj67BDkfcu3d81mbr3rz02tell/
	ctAZtH3haJ9cwXxDslBViegxa40FQHI=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GKFkeCfU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of andreyknvl@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=andreyknvl@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso118311e87.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 11:50:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759453; cv=none;
        d=google.com; s=arc-20260327;
        b=H08ZXezyaOjQoaOSsJu+MastuKwVO/kwyAvDLKW3C1hXCEzhmzu6ln43INCdKqrSkb
         4llRInHcHsGYnXr8/fEo6FjNWwG9sikKU1Z0N/MzEu73N0+yFY3P7BD7HQJGIEHmrkOd
         /v/tT8RxbGVNqC4QLT/lDxYtr02532BUddzDQ0YNuAksAaAOuHKq/7hMNdl9BwqKW5/Q
         Njw+swtkA4UscSIcEz3YVbZIWrQqveYaKJZF3ATFbWpM5jLk4Kuei5+JraAn6K9gaimY
         1vwBEihg6FjziRKWuRq/sEDFd8j3z0+lN65Zxxy+WmghTGcNjuuXD8f9J2yq9DkRwllL
         ZvmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
        fh=9heh6B0XT1xl10wNrcqWPGCpSnJhAZ9oVIQeLE+Ngjs=;
        b=X1YBgJFk8sXkLqh9sDEEOCgwBnOjxqwOyf70n+hsdAzIYri++W7MjuD80hp7wdj8sx
         DNEHr6ouGZ2t3miu18yUyL8plQFT1iLRuZGkJDXIomR77+hocWVb5ohJWCBqmjj7gYvl
         QANVQaxANGyE7Bgts1lZ/QnJ+NX4cX8wVd2+IMgDgo0VG5yTAhsax+P0XxpWLPVdpmGq
         mTW0nD/jUeC4irY13dSbqKRi4/c3/spoPBEhyEcaM252R1qfnbo4QekBd7rkYZYsMWXC
         QJAqGEO4sS62gAMsDRYIoe1OgCZPQP8BzP80h3gBzyTUWvef8Wk8YHlQnJ+mliAQPYI/
         evng==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759453; x=1797364253; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
        b=GKFkeCfU1HAobfjYQ2WDJTpLuxpwEwaWgfidL16NPMicBkELqS00TuSk5yQk/6BNPf
         OEn4D1+Yo5WvqMbOcluRXQqugOkSrq0Mc+oislRlepf09P6HFyl/jIAG4+Vk+Di7aO/h
         cS9kFfpDogudQRZHEnvcIUX18jYHwt84FZyf9nTIoTuxWyzTTxoOU9Q/X+EATN+s+HpE
         J7N1GM1IR6aDEGy+GV8dN5188dGl9A76R076RYpQ3neymlNQ3QWDtAIgzf08T6T2FWff
         W91YcIRlL+vFmhN5XLp0beAIsdORH9RgIrUsvXNdZw+NUnD6DjcRlf4y/5YUnyxXNyld
         MKPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759453; x=1797364253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
        b=erHSP80vh88NrB6hzP8xI8ahfS+SBSp3kvvB0Ao6zRfIxPSy69uVqlQynBoo4psONl
         kyuZD1mSBBrB9Ef79IJqb2UKvPOHFKJw9YMIHyT0ijpsd9ZA1HvrZr+aQYSN2rxV2WEt
         XyvxcqIpVX/fMILOZIBR5TMZcZM3QSbAa27nNbkXjY9RCb0ROc4k9r1Hs/oDgH+hybJn
         A4CC1kZEiUKtIzGFLCN87TGFqf0jfogxZkBhUAHaYN+dklgJ4dlP231dEKMNft+LIoDf
         JvXhZhDPK1kjFFwVmyCWktQS+iWJdXQ1h4bJ0q81mnspsBaOyDZicBJ+ooEXRkJ4M/9X
         wN/A==
X-Forwarded-Encrypted: i=1; AL+hErGd2nAzRQyidDNRutS+TCf0om+dPhpAmXUkNph9z/zTlr1uWP7i1ATYGDk26tmAFi4yBQx8Cd8l4Q==@kvack.org
X-Gm-Message-State: AB4q+uGPy5rO33c6I41aK6hJGj6W3Q9zoSYlkrSKRU+uRWmYYCB6Emly
	p70XBfsMn63OUBwB06u0kGl0RgbGenkBCcN8ZQxTAwUQapsYvTFIoTeY5eqvs7d1IAUU/4S3php
	9Qb+hhyL8YHV5JdzptKFsdMd5X7E3xnY=
X-Gm-Gg: AZFdTZdZ1rXLNnpK7JTHfSQuwaeladR+jPXdUKWA5A7pHXC+IsQ9EEyKoKkAgY2bXz9
	9YOYaCnqRMp6bzGA9/8IGK5fNSRCOp5UpvvDSimiHfmjTZRtomAAyFFc4UW2exaCROzfV+GmOs4
	JaXdtJZ9G6PrXRzcCjLlf9XexEEyJddttEYIrFl44Qop3xLSkwmjSSFupfFmpW8A7Jo0IbTeYzr
	T5HXNr1aCSxUuP/r5AjLo2kFkkP0g5gErtcElvcW+5ktj7lsjvNTJV8zolQQXf0SGwoA02GD9wW
	HYgAEVU5WPJ04oa+CJJ9CU3AOPQpTXQL0ZoLK4jAr6ZjevFTJQq3t1Ts0cbBwbsyGmiVtxjhNf+
	F21C8wS1347fL1P5XOvqDEB5mqb05ZeJdrQIG2Y07ztcPHcHX0N5V9Ko7I7MXA0IS/FnQ
X-Received: by 2002:a05:6512:3994:b0:5bf:b7d8:dc0c with SMTP id
 2adb3069b0e04-5c3b4b7d0femr86625e87.56.1796759452472; Tue, 08 Dec 2026
 11:50:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com> <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
In-Reply-To: <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
From: Andrey Konovalov <andreyknvl@gmail.com>
Date: Tue, 8 Dec 2026 20:50:38 +0100
X-Gm-Features: Aa3M54qi2lPFHz-B9aTdHROKvrwhHeaouDUU4ksdmYuJxDutk7A1h7H-wFGinyM
Message-ID: <CA+fCnZenGVUkpvcn6PigumRk=aAG3CnZTRZnFHuFj2bXsOn8Cg@mail.gmail.com>
Subject: Re: [PATCH 4/4] kasan: unpoison vmalloc with page-granularity
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>
Cc: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qwffpf3w8e8qa8bcm8yda9x7enun8utr
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 37A7B1A0017
X-HE-Tag: 1796759454-971185
X-HE-Meta: U2FsdGVkX1+zt+86tUjG1FyBjg/0GCAo6zGrkNM2aQRrXP43ery8KFUk/pGO77Vj2mid4ianDAmNN89h0GKgyBPim6vnHYBpOWYek5457Iz0tADGMUBkc5visH5TqKINc1aUTCn0M8JSM50aiJhwraLvqPwxErJaX5ca4zGD3vxJu7fb3Fb2djxAvYazJS8Gdi+cbjpHTVvqVHKPRKFa0s308NCRmRt20gUHCuQL0Pe628vTA3VxxIrbh5aGODogyJ4kM88nRhzhyv3aBmJIXORApIa7MwUSaKglLNerB6npDQc5oK326hYWTQrkWs5zqQ7sPcDuIVejFC5I4HTlozY0N8p8QOYa5s+oSxgsTYP3t/QSHlDybJbUcPYtDS2OIUFKdU8uzbBA8FONR5uYFY5eJ2oveUupx+FmGs8sm7omGo75PXOo2NmoqqTvTDGEpRxA3ogud6q3b09xW6TAju7+w4Htc7zSYlAowH9n0kc6VL4+XDfNqJAdw5CrL0/irOGLjyGp48yUmaKO1rxWF66FIl2Am3aPlK6RIcERCpFhNGn0li4NkspRjm8YF/yvNQoRZd2fzfrZYP+MeMGVyk3r1yXSpHYAKLlffjWK+VvM/rjt+QuC5PcDIoqCOw4DAdknob6olITqD9hmi3kJx26olqSJ9gVO6duZdcdKPMWGUUQbHMaNq01K/XIGPf93Rh10wh0oKJ7gxvB+zriOsyWb5/+x2aZiumUB4/jjX3fer1MSlS6t+MM8jaDluTeO/KNHNshGunhJgmngw/8uKnNA3e43mqASycjHUvSPw2NN4JT86m0BmDSTSaIfrRiACFImgllJ/3PVQ9Qt3xq3NqshUd4ytkrEz9eBsalgj+HRjnJbnqwSIss10WEATOXV/4pVcR38qGStHTkHhn3xAtdFp+rkA1u1lCAzxgk6e4w60GZemh8KJnGdzbYZaSCjBap6svv3tprFE5pTTdc
 6bcNnf0s
 FKY9C1ygg736D4VoOIMwH4VWEVFN5pXj+o8z8w8h/2wh89MgVJXgxAQWqLz/dVkOe5rQtbgcJaVU86at6YRIzpC1psFwHFvkEBonEeImmHxXtDpEpzzqV1sEpDOCaGGQPkHmrO5qMSFaVCG7o3xfP/DFvyPsUo6iqVbUsIeOgvGmOBMJNWy/TiALnLDv1lP/aQWMOal5vjRo+31L0MLa5mc1ma4clqctnhVC3Xw7azFnzNMQwqoR+l7GBcMEdLJOOSgZIHESLRxoaYCPKLSmQzw3+IojZPdGrNf2gjQfBS1TK1AxrREm+SZ4QnrqV48xxv+8yRD6Gvv9HoGHMByoYTB4fJIQVZKXz5/ioTDNGQqa+9BTgJG5s/DWMW8hRAaVOg9fLGfsH6FY80mlN6wZ/bE/c+sMI/Z9sdmNBo6kPV9XQ4I1GHqDt0GiSSCDRt1nq1/GoUWv7d4TyTQG4EPmRT2XNT5JvwEeI+t8/Nu45eiFEvvcsLDkkpNlFkoe6QkIq2Cca/bR/GRPQuhpcyirTJj1bs3Z/6CP3154e6sSHezmGkVFinNMk8ByrnHWg5bA9MybvQMovj67HaUaOSpGcuty+V/hulsYfXfK9r8/VXqiv4Fz8arttiXYcbs6cNfXZBuZDNPxfwf9jC1MFt/rcx8ItOPCHkP4zJIIGUAQT9k0W7TKeXY7IT84f6D6UpS6KfZGtsFentnwzlQPb5msMaNii1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 5:00=E2=80=AFPM Pierre-Cl=C3=A9ment Tosi <ptosi@goog=
le.com> wrote:
>
> Use kasan_unpoison_pages() on the leading whole page(s) of ranges that
> are page-aligned, which is very common with vmalloc() allocations.
>
> Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
> ---
>  mm/kasan/hw_tags.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> index 8efe6b1f88a7..c25268b76569 100644
> --- a/mm/kasan/hw_tags.c
> +++ b/mm/kasan/hw_tags.c
> @@ -331,6 +331,7 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
>                                 kasan_vmalloc_flags_t flags)
>  {
>         bool init =3D flags & KASAN_VMALLOC_INIT;
> +       const void *pos;
>         u8 tag;
>
>         if (!kasan_vmalloc_enabled()) {
> @@ -374,16 +375,26 @@ void *__kasan_unpoison_vmalloc(const void *start, u=
nsigned long size,
>
>         tag =3D (flags & KASAN_VMALLOC_KEEP_TAG) ? get_tag(start) : kasan=
_random_tag();
>         start =3D set_tag(start, tag);
> +       pos =3D start;
>
>         /* Unpoison and initialize memory up to size. */
> -       kasan_unpoison(start, size, init);
> +       if (PAGE_ALIGNED(pos)) {

Do any callers pass unaligned start? If not, shall we WARN_ON() on
unaligned start and then always do kasan_unpoison_pages() for the head
part?

If unaligned start is possible, we can still use the optimization for
the middle page-aligned part, right?



> +               unsigned long nr_pages;
> +
> +               size =3D round_up(size, KASAN_GRANULE_SIZE);
> +               nr_pages =3D size >> PAGE_SHIFT;
> +               kasan_unpoison_pages(pos, nr_pages, init);
> +               pos +=3D nr_pages << PAGE_SHIFT;
> +               size &=3D ~PAGE_MASK;
> +       }
> +       kasan_unpoison(pos, size, init);
>
>         /*
>          * Explicitly poison and initialize the in-page vmalloc() redzone=
.
>          * Unlike software KASAN modes, hardware tag-based KASAN doesn't
>          * unpoison memory when populating shadow for vmalloc() space.
>          */
> -       poison_redzone(start + size, init);
> +       poison_redzone(pos + size, init);
>
>         /*
>          * Set per-page tag flags to allow accessing physical memory for =
the
>
> --
> 2.56.1.839.g22a8290db9-goog
>

