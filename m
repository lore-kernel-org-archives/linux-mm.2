Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A099606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaQRwaeD
Received: by kanga.kvack.org (Postfix)
	id 8C5BB6B05B9; Mon, 14 Dec 2026 13:55:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8759D6B05BA; Mon, 14 Dec 2026 13:55:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 763596B05BB; Mon, 14 Dec 2026 13:55:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3D55F6B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:55:18 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 11D84404C9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:55:17 +0000 (UTC)
X-FDA: 85543491474.05.49F42CD
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0181340005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:55:14 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DaQRwaeD;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf27.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.48 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797274515;
	b=oM7iZuG8ZwiF3ydng7xn+FUkjC1Ay3w9FXUbZvwyeuBx7/4FmHcS1ntCbWMzDv9lvYU4qR
	L4BX2siiciPeGaoRNsVZl0pET+4yX+ya3g5LL1+cp+GRMR9KLIDniZJK8hORjE/Rnyo3aB
	3cU3OLO0SHoQvdDq3iLFA3JFxQ+q76k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274515;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
	b=uG2YlSN7gpVO1jw4+0yztLAh1fWRzJNymlcwUG0woH+fUkYRhs8TNpJX4hplldtWeP+3R+
	IYCKiIg+taAte2cs8OoIWMlWv+8PYj1pH0pdXKGrHac/t+fwxhEA1Ovqx/bKxSWngAtjmO
	aybsmqYCxA3C2V/d53ZCCdJ/BV/Oi58=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DaQRwaeD;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf27.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.48 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6802941cd99so480234d50.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274514; cv=none;
        d=google.com; s=arc-20260327;
        b=GVgEAbj++sCuvufvRB03KLXAp3/dDTWv2m6EMyXP1++1kZLYyWBt0oRUWbJQQlZfdi
         XyHE/S4TUqAD9b7PirRR7b8bgJ1loGsZ+V02EyahHE96LyzpnknFo8K+PzMI8VkW9p4C
         imBajFPkrulVtJXYYxuLVsPxUgZ3pSOM+/AanMPWY4LRqDxwDdqmTWEsAQPpVJE3VmM+
         MhW/2yysrQ9QR7yoCgwrKM60sHrZ5bsp1aDQPXqfqmXBCA9IY33BGajBE5/a0YsRFGc5
         YXJGULqkLLZfvxcqCbKCOxBXMFi5+3sBtykxzmY79X1aTHyahHsM3vgdF3D+rSSqjwLG
         Kj4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        fh=Im8DTFPxZTVOXg8IRY4Khg3qHx+7Sq1DWF7uDmAJUOo=;
        b=ZgASaBtEsxgglFdRTe0OQk2VoAHS9V6zwTz8AfnB4jftB3qYG1k+w5Es8W1H9s6+u3
         Xi/HslSwb4VYOdH2WnLAIZ2eXyaBwJIjt14WealJLAWZhjQt2wvwCCiDApV/eYx9ZMXL
         Eb4AImGHOj99ZzRY+/RaYdTKqVbH2v0ZRFFtHewEZcS5DY//viKccX0HYcUaVu/Qzdkm
         zjokMLYEhQAL/6Y6UpepI9E5B/1ACtILptPbw9+sIUPQCvXYp+L9vWnV6G7zpYQTjj6C
         u8wqP9GFkJeySRyZuvlT6G0EEUs/FM4iOafBpLuQxzEWwubeBgRO6lVeuQIOK4SL1DFR
         Hv+Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274514; x=1797879314; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        b=DaQRwaeDfJGZf81I56/pVsJ2BYsNQSFxRQFqnRK1yZsHlrt3UZabRKRBEWKQ2/rmum
         cje0XSkLcwQiYQXpFg4KXP1N+1ePqRqiy/XgSrpfNBPVMRwnj1T7XL+RulJwp2+XF01S
         RdmgZJ99uylVF/c3V+BsOhUnxPLhQJQ3YiK5tAZH9D2j+7VAUR4A+3Fk56ssSh8lDYB9
         CegM9MgHcQI1AOHjHG4nmb7BM1hTFBqwXAAkUNeoIOc38ZLHNs+7+y7O51NIsyF3QdsR
         Xlr4hT7aOFuQmQGR/sCW0tq6IuU4YiHKEBUxkhl6hhaHSsIEMGgberlrWcM6F5kYuNas
         WGWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274514; x=1797879314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        b=LHE/xeH0vftmRgv+uZsj2oUFipRXVzinPvBZUF2JJrCUD6gAmkDDMIQn3sq6nUfmIm
         uk+sjPVnhRrLlgSBecGGBCe5X/ynVBTqZUmxm+YsSFcXa72zqL6U17qR43IMbeHa6mzE
         8/UoAjxMk+5Y8G4Wfxj101S4MXptx4tSjyvSStWlOve3EVi+5aO1PDpJN5FppPIQT81D
         Oy7tosYgJ3wCRVJAVJblYuMQMbwKor6AoZy8xJ7FuU4hFJxFkL611UnDlIm7V23g+fkh
         2Pu4wxGDhpkTM7UEprBEGenNnY8VV8wPY49omM4n1P59vaLk5OpLImVGUtLZAVNs3JIx
         sS2g==
X-Forwarded-Encrypted: i=1; AL+hErH+mV4NQ+EerrZ9PPMtlUCnKdUSrDuitO9v8JA9lt9a4o6CxLmZGn1BFtOECVyOMrUEAwoc2J7/5w==@kvack.org
X-Gm-Message-State: AB4q+uGTLrDqG2oM/f39VOiHXU4aHJUgqpyvNh4Zj/7IWZQPGpp6p3qH
	1F8/qnaKmm6Qspqt4wg4hBHs5UeFeQwRAS+X3VMoe9c8A0VKa3DTZVPBL3AaDMHHoZGjFtg8NGy
	kgymmhXTyT9xQh2cawpmLEGExN67u0sI=
X-Gm-Gg: AZFdTZeXRN4z2WoY840Ia9xTIgpSkpXVe79Y2G8YDnhoCO/81/O0UenV3IkAGBMIOd2
	Id0rxFPZYwJFJL6YYzUZyHI2+OwkQFDYC4/RUhoOd7uVKkN2beRhXVuOJRxXER+3dol8iA76HMq
	K87cVJn9VzUr2WP/Hshw5NoBI6Y7rZ96dj5PTKau7NPBm6Vpj6Gsl26p/vTctmsXShOh3LSioJM
	hNdZJt9OYbG7cJIqKg0byxfJMi2cnMWcOvCTUIubmuRVM8UElt743ZIeI5O7LwnBixxL1qtIpvc
	iHL/UDyE0B+ktWU1Wlmj8PLFFxRqkalgB7iFSVvUe44apuP0DmhDrKMKyFSrV+BSEfxDoEerpP9
	EKn9Pu/v7m2+uNj1VddBXB5aYtBqLiS09WaslGLn8lSinUfZLZwaOV/xI
X-Received: by 2002:a05:690e:bc2:b0:67c:3a93:624b with SMTP id
 956f58d0204a3-6805e7bc981mr7554942d50.4.1797274513922; Mon, 14 Dec 2026
 10:55:13 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:55:12 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
References: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:55:12 -0800
X-Gm-Features: Aa3M54pmFixezHJG7HUdDdN0rhLAlmi5OM8FhQhm-2IM7_AtncwLdcp07qiiuW0
Message-ID: <CAPAsAGx09qnjDOddqL16S3tvsShonC1NuOpej88B8uZRSML-mA@mail.gmail.com>
Subject: Re: [PATCH] kasan: fix resampling of mempool page unpoisoning
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Marco Elver <elver@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 0181340005
X-Rspamd-Server: rspam03
X-Stat-Signature: 8j16dz6bmdtd5nm5eubxgc63bxtxodnf
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797274514-16138
X-HE-Meta: U2FsdGVkX1/gTr0Q3c7kxE1/BhpmsgzOVQ01hMxDD2JWdfuX1WWp18ou6EyIqntElVXTKxYb8QNbVIiSk/jzhrztC+ixS9Xidrx+W0H0exF7TlLYP55p0DHhyYODhwOeUal04cb1s/NenPk2n5gzFUsfLbOjgBmrai+Kt7sXYUUz36VsQUrplDyzB/i9TnnoO51fIC+9RjTgt/hFQGX8jkym+HZgloRQV+ZWYWwqTmLG90IbK0LYUAW4ZX3l/7KAYTMUsqGdzC7fm4N3322cYEMgTzda7Tkz7ckIucGV2LMa8+nOdRGTRnllSymnasF0ABHu5/OI4IjNP3v3BqYqOqmPXyZswT9YkTe/OAF6tJmvVBzDWdS688+HNUI5Ge1salfPc1ggLfTOCqtYekv5heNhvPZ18VyC8UBq89VbRkFJNv9z6f15mppMuKkyDWGtNl5nu1NONjaKm3fnZb++rViLCQS9j5F4K5BLLIjklVuy0KekCQwBez0e+srilv/YdJr1qrSwe9DFkfyjJb01tqjef0ljygCUbv5JlCr3S5N5GVwtdp2y7ra9nt8C7ayLAFSvGLbnSIISgkeiqynRxjFxEnvrvMI7QQfVqRSDkOKmB4gGVd/sMwITFFr18Sd8ZLJ2GauHgPnDTSgCh7JESa1YUx/sbEiDhJnCUdp8ml/W8mFCc5LBP3nRlMzEtDLg90Dt/6t7LJthu4dPkHKEaMoIOiFIbKSdaAAGPcigGfPivqaGHwoxqt7poJt0HWqz/9atwNVviHWSh9Y+JUTJZr/IU/0XPndHPvOuFuVCSmK2+oULIIKt/nMIpiks3zg4jIf5f4eTJA8yIdV/bcZMamA813t94yDssKKo9dksj+wrH9L9LP5xmPYx6Wbbmq2B55I7qvnPbYTWFI55/KeaCQhIas6u15Niuqa4Wrkb9RmO3wwUsec5OTS1b0EGxyZdTmiuZJNvm5k/mLTNOtC
 DazDQm/a
 f3pvhyOlYfYFPSYgbZuASZICGN9QZqIejfClseHoOioiK/YnwAs+LxGfI58+vmucmXz7XCl/to29PIa7sPuQX9oQCul5+VQtXl1cQnDZ+O+Ut9CQwTOXUE61CSW0rV/FEYYBZK1/T9SG4cvDxKn1jucNJvcvKirx3wEcTRJZhNGCrPNEVqEKpgycBF0yEbH2k33ryh5QVsvgVRYUPqCAYTvZQmolCHM/nV5QgIm/+6dqbKqv4z3zoqaaqbF9I9pBPvnD1cLCBBo4yScTC8yJ4jE8yEZECN4zYXADN8Glr5eAHZRrPCGh8hpbM/z8YVDxCwzJatBio5VJE940Ze5NJjIOCbpa28FNu3BqCDmDuOBvtvHyZ1QcrGEn8t7C7UnVqdq9qWtPVDU9Wcuqks0VP9FZTCi343IQOQdOnMb1FwV3W4Eq4VbosrlFHxr9p1ylgGUkP3haF7HhxSr+HlEx1844SdqKcemZOOWmQ3j8w9n06nYytHYtcfqH7Dujj2DdvJhL0CFQdQAxm2SyvKBb6yuP/r4MzhZxel0884pOTbuMneSjSYEgd7X0AF5pr/hf10vukoVJXbn+0oFN9rZi3tESARmsrL2CG/YJEkaKbcX8MSxVBt6UDOkV4OECmV7H+2TuJ/XU9C3beXRCAD1i7DSFAspcoqegZ40ld34vZWTp1+gwoKXrfdzEz4gXmY0GOLXDVNqtqu/uvIAvxqSW/inNwhMJe6KOPzr6NCAuO2yk8t9d93VX8pRls6Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Pierre-Cl=C3=A9ment Tosi" <ptosi@google.com> writes:

> With CONFIG_KASAN_HW_TAGS and kasan.page_alloc.sample > 1, alloc_pages()
> tags sampled allocations with a random tag while skipped allocations
> are marked with KASAN_TAG_KERNEL.
>
> When a page-backed mempool caches an allocation in add_element(),
> __kasan_mempool_poison_pages() already skips unsampled pages. However,
> a later remove_element() ends up rolling kasan_sample_page_alloc() a
> second time, from executing __kasan_unpoison_pages() through
> __kasan_mempool_unpoison_pages().
>
> When remove_element() rolls a "no-sample" on an element previously
> sampled by alloc_pages(), it skips unpoisoning and the region stays
> tagged with KASAN_PAGE_FREE while page_address(page) is tagged with
> the random tag. Any subsequent access to the allocation (or returning it
> to the mempool) triggers tag mismatches and false-positives such as
>
>     "BUG: KASAN: double-free [...] Pointer tag: [fd], memory tag: [fe]"
>
> during mempool_free(), under
>
>     kasan.mode=3Dsync
>     kasan.page_alloc.sample=3D2
>     kasan.page_alloc.sample.order=3D2
>
> Note that in this illustration, mempool then drops the element (as it
> should for genuine double-frees) which leaks its pages, permanently
> shrinking the pool's reserve.
>
> Therefore, skip unsampled allocs in __kasan_mempool_unpoison_pages() and
> remove the double-sampling, as likely originally intended.
>

I wonder whether "sample once and keep the result" is what we want for
page pools.

The alternative is to treat a page leaving the pool like a fresh allocation
and sample it again. From the mempool user's point of view there is no
difference between a page that was just allocated and a page taken from
the pool. So it seems right to handle both the same way:
honour __GFP_SKIP_KASAN, sample, and then either unpoison and tag the
page or reset its page tags.

It could also make the code simpler. The stale tag is there because
__kasan_mempool_unpoison_pages() does only part of what post_alloc_hook()
does: it samples, but doesn't reset the page tags when the sampling says
no.

We could let kasan_unpoison_pages() do the whole job. It would take the
gfp flags, check __GFP_SKIP_KASAN, sample, and reset the page tags when
it doesn't unpoison. Then post_alloc_hook() and mempool's
remove_element() can use the same function (kasan_unpoison_pages()) , and
kasan_mempool_unpoison_pages() is not needed anymore. For that,
remove_element() needs its gfp argument back. It was removed as unused
in 8cded8668e1f.

OTOH, your patch is small and likely will be easier to backport.
Also mempool_alloc() takes elements from the pool only when the regular
allocation fails, so in practice the difference is small.

Probably it would be better to implement my proposal as patches on top
of this one,
so:

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>

