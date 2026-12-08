Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FEE6606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCNzXvg6
Received: by kanga.kvack.org (Postfix)
	id 0C3EA6B05B1; Tue,  8 Dec 2026 14:50:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09BAC6B05B2; Tue,  8 Dec 2026 14:50:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF3D46B05B3; Tue,  8 Dec 2026 14:50:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C5BE76B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:53 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 45F58A01F1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:50:53 +0000 (UTC)
X-FDA: 85521858786.10.A9DFD82
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4A67140007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:50:51 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gCNzXvg6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of andreyknvl@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=andreyknvl@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796759451;
	b=QYvUyC36PZwqRJ/zGXvFJeyqhKvajzqQllNVfyLMgr+fgcPPVTd21iIh0Rpz1vAgdK5/HB
	eyeBLLQtMA/kS/JB9TjddavrP0mRxMgSf7h8YYxV31LIHH/flTbhs7/LoHgZqTFcCLO85G
	NPk4blulN1DLt7pCB2zJ6m9b3S2a6V0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796759451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
	b=ziW5qP+0A/X2QEdXo3xw8UF8KW/m+231+P+rGPeHpM2jGbIbgXm9g7uiRcbBhFtPx8eAGa
	ZvQ7FQhIdCzM6HTaWgjj7N0IZEbVdncs4O9tDKsT4tOBOInBtjJNLX4uAZ330im7Rktfdh
	p3bsomkpj0r10w54D9VOcGKESx1rI+Q=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gCNzXvg6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of andreyknvl@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=andreyknvl@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so103676e87.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 11:50:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759449; cv=none;
        d=google.com; s=arc-20260327;
        b=Dzgm7A+lKejn3guy+Wt7VWQ8pvH+PonMiGqnt2yJRLVHco5R4DWIV88Vez4XtvNeTP
         Afm5om+UcFqNgrXSCKxsjF/3++syhN/+HDQEFK7nDKroJrwyBL0LWI417OYKiBlsMd5r
         uZSXXQw+0vmp9YOZkVCR3Mloo3uK8q4RKGfXDLl1ryXZUNI600Bex7Qh23kNNu2pG94e
         efUWLxrsZ/vd/uyTwJ+1dUtu6a6ENGGyAhaJn9K+8Gqd9jK8eeUzYjxhKLco//fSE+zJ
         ztyZczrO8F/g60Bvohx6TE76lAZWKXrCSJZS6exEqhgI/ZJ+krIWp9l8EfpKuup1Mkf5
         uqkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
        fh=lBs+oonPiegpteOv3u90hFG4H3PS0nDSw3ttq++sCEM=;
        b=GmG9feVWucVid7Y/29N3evt1yb9+zTvdPgJ47QRhlgCN/MyR9alOwK7oA71IJFHCd8
         rmSXlUj7gl+IgS3SorZXw3QMlaEcYc/a0nTBqnjGiHfrscgcnygahcCdNC7jvDMaZ4Sr
         D8cRS82iSQwqOvEsV4SyOHkLxLy1s/vXp0zo0UhmmCvjkK4m02vD1dikwOU3M24YAC37
         wsTbtMSmYQ7hbayObjHu6hizy65WglCPVZN5TKywF0XeaNBoPu/xhRSHx7rcc0lwE1rr
         dttbYOIZvVGM6U5d/lf6Dz5kApx6UtMegMASWg8Q6v0CQvyfotRMOQZiwtpoDyv+NSeN
         yX0w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759449; x=1797364249; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
        b=gCNzXvg6RWeK49qyPsk3uIwI6uXIAT90rgqPZuLbOK2a6KLQUsuQL9bWXzCcaOLW5C
         LrBTbysXBu3ji+Af9t4stCP7m5bIx8XUg8Umnsl/eKoJjEyCvMbGn2RVDso0BS8Xj4bT
         P1jGrjLJ4sa1C89jYoAj8TXq2bIIj0vjA9v9pR70LVAE3NyIwIh90NzBF9rDTg1MvrQo
         s0sv+TCJZkSfma1BT0LwRuAfxN+gGxhwQGVVFBgjXtG7Y5er3o644bTNFA3HR19iob6F
         Y9eKjpPgk2HpEGYjZO+uHaSzBNb2VH6PCsnUfwArrlPOb3V0/DlVDeue2vGqSagEiOAW
         h7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759449; x=1797364249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
        b=P9rUD/7SHrJshUj//oLFxQrt7OEzDqo0jVfjukvQAon+GWzlaZVvSQ0tdw9aZEToU+
         gp+u1DFNCwkyl325M8/cuuSDvRjqQQ0k+exxI/FuKLm9czyDl7dTu0WLLN+yENKiZh/O
         jqGyyERAr8jf+DyixWPzqlvB7qNhaHL9IzJXVv9VclqJdAoy/MboXBX5NUrosqigJY5Z
         smKtLgxrYqZTXrR5K+vAuX6tgUkrx6p8VM0ucA8AHePJz4FvcRkkgmcmC8nWsMCruNtZ
         NRXER5ImFxwY4NMLFp7mg+Ob0bsG18cfERW3up7W+v+FCmNkf7p4LmZaGWOqmL1NMeNI
         SQQw==
X-Forwarded-Encrypted: i=1; AL+hErEWH0GqL6Mhj8Rc/yjisxe+ezbOJAFCTeZvwz+/CGmA0N/+uAD5a7ajnEwOD+Bb010mkk8f8igeJg==@kvack.org
X-Gm-Message-State: AB4q+uHWSqjd1rFz99mGnYNWawCGsOtwDqo5/CSQucdbpQ4act/K+SLX
	7/cGrV/Fqu6VOBaSPUNz+1kk9nmgude17Dh055qF5ufMkR7uJ2bWe+7JhZ9VXh3H3uWLesk4PVM
	ZFKh+/jzpzRlMCyVpAulqou1rZLl+sXs=
X-Gm-Gg: AZFdTZftXuphg1DHbJuxbMkAIc81uOkNw4RuBDatDsaRybyL5aiuHXtB3I5lkXDm37R
	HMzq4qqyg6TRGfJ2Yd/2hgSrIMfV6LaNdvPOqMEKqRuURPKrjktgYy3V5Nm8pUER2ZmpQXUlmvV
	QsidmcS6Eut0QYTDIUt+SYOMW0NEEs8c/qtx9oL9NrmEPTANOuGDxWaHIqVykS5g6HeVyd3Pr0+
	vI4UwNKg5W6CaQvjjCorb4ixhhRAFgfhd1AAMJOaPa5p72NcpGij0iSdUbbKP61b1O7Rvnpp8st
	7BE1aegyroAq68WeyVmUOjozfkaoK+hcD9g6xrkT9chFlStFLy5dKswYLIbhUeUM6oR5zBC1UCj
	xYqrveG8OOaDdrH5qQB1Hxj5vbhgQ6x9hQpRLPHiP8oH3MsLVMuD0JZFMj+q6ozChCj7R
X-Received: by 2002:a05:6512:3988:b0:5c1:4f8a:8f5 with SMTP id
 2adb3069b0e04-5c3b4bbc6b2mr90149e87.25.1796759449218; Tue, 08 Dec 2026
 11:50:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com> <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
In-Reply-To: <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
From: Andrey Konovalov <andreyknvl@gmail.com>
Date: Tue, 8 Dec 2026 20:50:35 +0100
X-Gm-Features: Aa3M54r8n2etk-8UDM_eXCVBawweWJ1fyJhVkFxhzsaDtF35NUXt4GZPrhSH5bw
Message-ID: <CA+fCnZfuFwJbn9ZBNewDLH1UiuF_hyGLAuHi8RT7VbhRS=-1Pg@mail.gmail.com>
Subject: Re: [PATCH 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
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
X-Stat-Signature: d689qrymy3byepdhuoipdpi1e6ry8ix4
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4A67140007
X-HE-Tag: 1796759451-947871
X-HE-Meta: U2FsdGVkX198ZHbwcM3dS0szEItp2sm5za7fIW/kx6MC3EG54pbVtpA1FJpr+0zqKAvaQkikcmAZ6E0pVDhtam16f2sA4g/DYELPfqrJlhCRoxspPX0MiXUEPPV4EUy1n8hL7G7lh8bPGC6vsAzjkIob3qvwjogZI4i/77TlVj7e95U0qd/xE+FEAo/vkQk6V11w0GOsUQRPeaScve0w1hNx0dnP1ZyoiI+zPHR7kDWLxibmT+jVEUGMLbBbsrifwKmpP4VzGE72s8Fkl2HvBagHNg6tmADyZT930ewxgShnn0TB6lz3MJbCBnWhQjQxV1rjgrYlMDKt52qP3X5E1ordtv/7s/alLPqGDTc3uGm89MZncSnb6OqVa0913Rv76Tufd8XyNi69R7C6fD2xbil0u5jNT/fQNGvTKlclWqoGlvJAUA2SWu6CU/W/0detPjIB17uUJ8j5Wj0VU+Jj9lT+GS2hkgbZVMZgnW5lhjZZLHvDq6lTUZerj2bkNWFg78yKjlbj2Hda2aF2KpFXzNWP9KVJg5r4sovHpq0z5u5V3KDjlItwNANkNls9mY6kXTz+DkHUsNviXXSz9dhDu5UuxBP1lbxQzCl6lSwqIZnpIUL/iqmzdGGB3jIRuAhx4bokMJLoLo1+yVRO9+VlLgXAG0iUXxF/+8mtz6IYo+MwLB82SU4tGwtAbgqBJu/Tp2+oHjN9d/IiwI8xu8+lA8yKDesK+gr9UG0pDqLO/sz2O3kKA0h7B6PUXQr4c/4zZc47ylS2OPzYVp7RtMmcuAFqVS+I9jIy0t1sWPS6x6mA4+SeN1SQuFjLsJWHqEWeARp3mor4SNk0Ii/d9ydyTqMA1tzGeDWFiTB+UB6MDT+icxZaxPVdjCd75VtQ84RuTohH0i0EX+K33gCGET5NboG8Ort1b/tGSQ44ttLonP2dPvYCIvLZDq0900G6oh0ODI5/Tb21Y7qSbR8IgAV
 rGawRl2P
 ejabTI+BD+KApTLicGQS4i8gVzDuKHG7ylSSbqtbl4rv9awjF8KDBgVX0HKwy6FOOyw0DDHY0yEcEnFzVsgoPa97bYD0zWN6KqpD0Um8/JRDUXfhXFkG++rIV3lc2n+Se9XylCibmxwbaefyI2fDCN/vChO/vP7UBT2d4aHpDd9s13Ydd4aWQqh+mkPO4F+Gx03+8vEaxfani9kChmAygqOMbclRzN88J2NBZdRy0uq6/Aj7xk7tw8iGMDiXexxhr2xFND4E0t9fhT4CBiiLISoaNLt7Bwt4mC0pHoxh6FKKQqyIcxVN9YNO18APa3E6HuNJR3thCzdYbcBFQjO7XJPV27o2c/RR6vetYm5+y1fEwUWyz2OkJj5KNAM/gQK3GNvm3UGGU7B48l5AKYokAKBrhWzmgZEFBMGejNB9X72fT42pEKgFs1DfiB1Bcs8gTzQcaFlJ3peP144AWGj8rfJb5qjdLKAZzU0OWpR5SSRtTDm/t+2USiqdsLD1ARyKAXwNeF1av6w7DVSSXJc7bnYbr8Pvfr8fV0DzFtoHVln+V8j52hF0ciOavJJObdI2igdtZXYfUuUiiYwNBXpjpEHAA1skNUR+qif9PRt+POU0pzxNTeDDT7aB8BuX3GEJ1pfUR237YBDkUzefFzuKheCgrITI4qc8Oti/nwcYllgrI4fH1jrEo+XOdl6W8LBsHZYsydT6MrOzKHt1xNOM6QtfN3TZG38mSuulOEGPUc5BBcF3vofOM6QTv9hPvEn2v69DQOcf4T1ASc4NzRrqRgUIdoSQPvlXI3hmPk2sVcP85WKQ=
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
> Add a dedicated function for tagging up to the next page boundary.
>
> Dedupe flag accesses with a more concise local 'init' variable.
>
> This prepares for a change to __kasan_unpoison_vmalloc, to improve
> both reviewability of that patch and readability of the final code.
>
> Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
> ---
>  mm/kasan/hw_tags.c | 27 +++++++++++++++++----------
>  1 file changed, 17 insertions(+), 10 deletions(-)
>
> diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> index a848eb2f9910..8efe6b1f88a7 100644
> --- a/mm/kasan/hw_tags.c
> +++ b/mm/kasan/hw_tags.c
> @@ -9,6 +9,7 @@
>  #define pr_fmt(fmt) "kasan: " fmt
>
>  #include <kunit/visibility.h>
> +#include <linux/align.h>
>  #include <linux/init.h>
>  #include <linux/kasan.h>
>  #include <linux/kernel.h>
> @@ -316,14 +317,24 @@ static void init_vmalloc_pages(const void *start, u=
nsigned long size)
>         }
>  }
>
> +static void poison_redzone(const void *start, bool init)

Let's name this function as poison_vmalloc_redzone (or
poison_page_redzone?) to align the name with the other
poison_*_redzone() functions we have.


> +{
> +       size_t size;
> +
> +       start =3D PTR_ALIGN(start, KASAN_GRANULE_SIZE);
> +       size =3D (size_t)(PTR_ALIGN(start, PAGE_SIZE) - start);
> +
> +       kasan_poison(start, size, KASAN_TAG_INVALID, init);
> +}
> +
>  void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
>                                 kasan_vmalloc_flags_t flags)
>  {
> +       bool init =3D flags & KASAN_VMALLOC_INIT;
>         u8 tag;
> -       unsigned long redzone_start, redzone_size;
>
>         if (!kasan_vmalloc_enabled()) {
> -               if (flags & KASAN_VMALLOC_INIT)
> +               if (init)
>                         init_vmalloc_pages(start, size);
>                 return (void *)start;
>         }
> @@ -348,7 +359,7 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
>          * For non-VM_ALLOC allocations, page_alloc memory is tagged as u=
sual.
>          */
>         if (!(flags & KASAN_VMALLOC_VM_ALLOC)) {
> -               WARN_ON(flags & KASAN_VMALLOC_INIT);
> +               WARN_ON(init);
>                 return (void *)start;
>         }
>
> @@ -357,7 +368,7 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
>          * The kernel doesn't tolerate having the PC register tagged.
>          */
>         if (!(flags & KASAN_VMALLOC_PROT_NORMAL)) {
> -               WARN_ON(flags & KASAN_VMALLOC_INIT);
> +               WARN_ON(init);
>                 return (void *)start;
>         }
>
> @@ -365,18 +376,14 @@ void *__kasan_unpoison_vmalloc(const void *start, u=
nsigned long size,
>         start =3D set_tag(start, tag);
>
>         /* Unpoison and initialize memory up to size. */
> -       kasan_unpoison(start, size, flags & KASAN_VMALLOC_INIT);
> +       kasan_unpoison(start, size, init);
>
>         /*
>          * Explicitly poison and initialize the in-page vmalloc() redzone=
.
>          * Unlike software KASAN modes, hardware tag-based KASAN doesn't
>          * unpoison memory when populating shadow for vmalloc() space.
>          */
> -       redzone_start =3D round_up((unsigned long)start + size,
> -                                KASAN_GRANULE_SIZE);
> -       redzone_size =3D round_up(redzone_start, PAGE_SIZE) - redzone_sta=
rt;
> -       kasan_poison((void *)redzone_start, redzone_size, KASAN_TAG_INVAL=
ID,
> -                    flags & KASAN_VMALLOC_INIT);
> +       poison_redzone(start + size, init);
>
>         /*
>          * Set per-page tag flags to allow accessing physical memory for =
the
>
> --
> 2.56.1.839.g22a8290db9-goog
>

