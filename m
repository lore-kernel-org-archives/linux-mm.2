Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A57460A260E
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lM2yrBYx
Received: by kanga.kvack.org (Postfix)
	id 247216B05B0; Sun, 29 Nov 2026 06:37:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F6C36B05B1; Sun, 29 Nov 2026 06:37:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E61A6B05B2; Sun, 29 Nov 2026 06:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E09B86B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:37:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6C1EC14060D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:37:16 +0000 (UTC)
X-FDA: 85487955672.18.673F605
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf20.hostedemail.com (Postfix) with ESMTP id 79DF01C0008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:37:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lM2yrBYx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of elver@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=elver@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795952234;
	b=3pxMvzd3TOYdyvkA75iIiR5aAfPGtgemm/Pci1ANO48XBhsg5H7WuPOrUoAmMVQiGK3zxV
	RXvWXS3iB5bLX2bmzXfKNYkS0wXemOSVZg0iuUemSXdjNonspGU9n7yIWXj8AW7IQ0Jih2
	29fGbnSAPsFrrvdvvNTsMVxfOsgJ9qU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795952234;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
	b=MlzLazNrAGlEyoicB9vBJnKDTSEe9NlSODCmrbqaSeajyH/PAFl7fPKyibkBxrO2cgNK3V
	AgL3FGQgCd1OF5eYBc5NYDKn39GfVdLbOHbowOw5HXc+KgSmW+zzci18EwPZTrAs63/ZES
	yD6kCiG+/7AMaRiC9kc4CJ7i722Cdeg=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lM2yrBYx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of elver@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=elver@google.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so3046228c88.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795952233; cv=none;
        d=google.com; s=arc-20260327;
        b=Dk8LFVzJL02D59UdCfJO5AdfMIRatQ6vMdmMHFtoCng4zYUJQxC5PCpdifXq4wzEqK
         WqAK6Alh+WqEFQbvwSds2H5UCgIr9jLGgrFMXb9A7WiV9/YpITMacHyOJ4amgQ3z/h2+
         eyaIVttaqSa48obq9E0CHAR6y5IfDOIwV+HGum2Hs76gjlfs2ulF6SsZA4BFK23t/9oV
         MH9fccySd5yzRv9WmjosJ8/03sbi2QptRc6vx7otRgnjQivvWSHXeFD9ZT26gUBWjrxM
         2yyBirkAgcTmw3RxYgYppjSoR4e0dsIblFutK1MPrTLJ9o7c/BlF2abRvG04Gjs5YGV1
         8zdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        fh=jpKIoNjnZulFXzlAW5DcmHWZvz6T7OMlRwsKneA5nQM=;
        b=X1MaSDqK6RPhnl8PrPTlwTBaKOAe+0DXPkT+1MIJ3oMNVyYSY7A/oFX7I1UOpdqNLZ
         10a0TO8HuKiDXGOrgkyHz55iX26H5VK6Yok7MDUivXtpnido42hf34dMX+slzDhY7ntO
         yTPZTyR0WTnlVUnacNXRODXpNPV58m/Z0F1UHcUH9gn6B5loWwwcwyRuCSkhr1/MZDL3
         3bsk9YK9yI3XdTSGjJXZABFx50fBwvtFiLtPF6AmF4ZxURYf8FL5d3AVHhmNb2Ly5sb/
         YwInO0uiKb0iRxlGnpKjDfVupOo6HdLftZBNFAzFMAJPZqMv7ZZWvzjSMnWOCsdQqmxA
         dQ9Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795952233; x=1796557033; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        b=lM2yrBYxPvFJkK9O/lNltd9amVo+1qarYcMgZI0QkKHR9YGntzCMqNkezIngJspkO7
         9Yqgh03IrHf3TuxymIPXo7RYOGnlCdGWD6T3RJWibKWfqG/ASjttYxxECXmcmEtxe/mQ
         pQ/9p1cUIU66yiB1/CQ5KEzQ6BcSxENy6bV7oHUiWutfdUte0reOV0P9gyqomv4xtPmK
         KTlOM2yRjItlH/GpZx71MznYSyZOWa2K9CJTwvO1AQrFrAZwEnpQI8z+/soVsJWskHEf
         gAlS3PLKHmEP7namNgE5a03n7rJL8HYIwRQlXwfa10fQX7R2Aycl01lyve6oGl3gTINj
         97Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952233; x=1796557033;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        b=KkJO/wCpMTVu0vnEJd+1xihZ1n2wD8eVgh7R1asFpt2eTEUlRWCsmNItLOWgJAdldS
         u/ikBSjPC0YIiP0g6kpD3r47X85Hq3FR7C/vxsRhW6Mkipt5P2otGojNJa+bSgZR89OM
         GdIVvSXfbOiDo/BsthvegHJrJ7ff/eL4/2FgvBAOEDSja7b78sFao64CYHHP8aVeXZOG
         jciYj604EcZfNKp326Z+viKQoiP73ooHZI/ZX1u4EybYgyRQmxJjZlCOpTfaCSPYGcxg
         6Zet+FyVjWkB9wTpNGRfQzSBO94B3mhFovVq2dBmU9JaHiddyFaLo24WaPw3Q7rsd7PK
         NQig==
X-Forwarded-Encrypted: i=1; AL+hErEy4xHj2aAI+Bjig0QZYDJKf7asrODmwHH2icA68cXs/2I/2q4ShjNyPDSDIvGulp709MW7o774cA==@kvack.org
X-Gm-Message-State: APuU4Z+R4ZlyjHXygnNZNP+wdz8kOJQ33QwCWOz4DSkBo6nexKr4RMnN
	ctbZHuRpp/wCtJGNfMoMPbeh5cDEsN7mInJk12yYEgNyMIc1CqPXJbYspFoKCVYC3GFqxBiAG+E
	2rUwGMdaw6ybyzLVRn4jQV2+rHAccL/1MXqbD9d1u
X-Gm-Gg: AZFdTZf08wfl7B9Nu+p+Oys1Yn1oZ0MoU53NWSf5DLPVNDaotf5F6vK+LIs3eMapKCp
	zjhHF+QTLOjLG9ogzljZRa3HvkulQGgxBICFtzrO3mu6HrKikOFNuX10hoIBQBEr/hTXD3EIsHq
	5t18JOeFRE45GULcfpCkA4oqD4p3nSYnnnDOx2jisLSA2CSNcTCkoAreHT2VCjYA1hQj7XgCrsB
	xxgllNEGrNflq/dwCFOQtUPVHhNeq8PEDijdD2Xi+8actVtj6jIBmWUvsRUnMMhLA/ls8GWxfUd
	xRAah/IDpiZMIMQWbLffyVYAB9yMAmlKUe4S/v1DMe9VcnnYsjNg+T7ig7u/jDwmUCDxjy7o/jB
	cGCDOIB5LiFoYhVoMfbMW+iCgCvofMgPrusv34URymttbna8zht4fTNXm+Cr15+xU1CVlGPMeju
	4gman1NfkqMmj8
X-Received: by 2002:a05:7022:1585:b0:147:8a40:cdf3 with SMTP id
 a92af1059eb24-1b5568f00a6mr28283405c88.24.1795952232343; Sun, 29 Nov 2026
 03:37:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
In-Reply-To: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
From: Marco Elver <elver@google.com>
Date: Sun, 29 Nov 2026 12:36:35 +0100
X-Gm-Features: Aa3M54p6rfvlAuAiUWARiIsKY4BIW4DatFiNMB1dQvd68AQici1fyEHewWHbKes
Message-ID: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
To: Chris Down <chris@chrisdown.name>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, kernel-team@meta.com, 
	"the arch/x86 maintainers" <x86@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 79DF01C0008
X-Stat-Signature: 4g4b1r1z9dnd51rik3qq7qcdctzfu9pt
X-Rspam-User:
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795952234-32700
X-HE-Meta: U2FsdGVkX1/hJgy0NKBfTILTWpM779xYV5N+Nt/E7RzP2PxaOXRhRjpG0tAWtoSb1GxMGvs0l16NiJp9I51dio2BLovSESOrI+r2IdN/tbsOo+d+4nZas+g1ghh/1w0mhM+YldUUkWqYgEwMrAViIzI0jXblE2fsVGeGD2RwvxQSwqM7Z50gORPsSy+YbvG+R/YLwPl1BpasZ3qRBkZIswuzbnEFNs9k0TAUj9W9OHFoISoSI/neNSL9A26weg87Xj7nb68Qp2Cun+TQXkYKhzaIks795fW/w1wCaZX9PjlZDL5oEaTTRqHsgZyg56egofRPnC7RFVlesQJzpOQWddisELVAh4ZFXR3vT1fgVxvWhoty033B9b6uJVPRxKcgjTy5/exTM0cTK8wJ1OuugjWyoM4X3MGAAmNzSjH9zgAcAKCGkTOsUyp0XAMwRIPKvrsfebSRQ3gJXNsYg20E0cb2ye4RRukpg+RviXA0c0Gun3+mrnccHVZfgEpWkiiL+0mmCFr9uc6Ne92+19EGNku/YJRSpPnqMGXBB6GN2/vj/9bMRCrWOnNQ29WjR9Q2rwwYbgoK9eMAkeMWCrTZo1LaTJupGjcfIz3Cona0krIh+nKN3kbqF39nsxwtUGGJew3ekMCSVuDIbZx7CrC5rPAB1e8VHEFedZnjOUvo2oNuvPqTj/BtQnBj0ejSZWm/ME1xvS6LrrJpHBXMjb4/jXUoHWgq/VVtBgRAknCk8Ou8Ib23wgAqqrhlvpmSZlXpOkN4fyf9Mm+Be7MWw/5bX+DfO9oaLmiUbT+MffgwLpc1wRKLoS19heG8k2m/0JRlXy73Tg0zdxGTBQqbLmDDyT5pyrF1QbxtNyJ1XbWeKFKQgj2fpgIQqjqegFBR6JENhqlgpOB+pNfFM1fQmHhuKdik7G8EjHblXIL9GgxrJ4P2V18jCfhIwtoxU1LhA07an+jw0QklTgd5dyfw46l
 CNG2B96V
 QdrLGZb0aY26RSwmRqWZfnqe1RLBNoYay9W5VCPlU7u95zMmN3xx2rOXek5j5ykjIZDUwrWR5Xo671YaIWf6MeIGNJANBV7pvJurf8Tpzqmk7bZSTYzg0Vx/t8WYuAQEyIEihO2Ys2/tT7f7XhiF7v+HoEO+mPvbzEuht72tviUCmahZfKuxR99o9aVcr1vCeY/QKy66AvAdNgvPJrfyGTAVHAytkPNs5JQ1+V40MAJBXSaIpKWi3UsRo13nBOWVgF/tUg49AT8pVbmRxXzMJdbkQs3oGgRsyLfoLu7E71Dfg5u9v87LhjH9/HORWz99F/oIwun9DUFi8dAQmrHLCCKJz9PqZ2qrhnBblZNkg05cvhDhpfVDG0TEnVqqDI9gKubfn1sxOg93FYl7xOjiZlJdevKYc9/nYhESmIKXBjf35iQ6knE8uJ0gDI9b1Tl1E5O4eqwKU92U/kcAwjrGp0d8BNXl9x3Sf0GXIhIsVkjOMfXg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 at 19:22, Chris Down <chris@chrisdown.name> wrote:
>
> KFENCE can gate allocations by toggling a static key for each sample, or
> by leaving the key enabled and checking an allocation gate. Static keys
> mode saves a load and compare per allocation, but sends IPIs to all CPUs
> each time it toggles the key, which is twice per sample interval.
>
> On x86 the saving is too small to be worth that. In an 8 CPU x86 VM, a
> kmem_cache_alloc()/kmem_cache_free() pair takes 8.0ns in static keys
> mode, which is the same as with KFENCE off. With the dynamic branch it
> takes 8.4ns. A kmalloc()/kfree() pair takes 13.3ns in all three.
>
> So static keys mode saves about half a nanosecond per allocation at
> best. At a million allocations a second on a CPU, that accounts for
> 0.05% of it. Toggling the key, on the other hand, takes milliseconds on
> machines with hundreds of CPUs and can hurt tail latencies, which is why
> commit 4f612ed3f748 ("kfence: default to dynamic branch instead of
> static keys mode") made the dynamic branch the default.
>
> Given this, let's stop offering CONFIG_KFENCE_STATIC_KEYS on x86. x86
> configs that have it set will get the dynamic branch from now on. Other
> architectures keep the option for now, because we don't have numbers for
> them yet.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Can you remind me what concrete problem you encountered that prompted all this?

> ---
> v1 at https://lore.kernel.org/r/auA7FdubFEDVPB7v@chrisdown.name
>
> v2: Drop the boot parameter and stop offering CONFIG_KFENCE_STATIC_KEYS
>     on x86 instead (Marco)
>
>  Documentation/dev-tools/kfence.rst | 3 ++-
>  lib/Kconfig.kfence                 | 1 +
>  2 files changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/Documentation/dev-tools/kfence.rst b/Documentation/dev-tools/kfence.rst
> index b03d1201ddae..88acca8a00e6 100644
> --- a/Documentation/dev-tools/kfence.rst
> +++ b/Documentation/dev-tools/kfence.rst
> @@ -264,7 +264,8 @@ through the main allocator's fast-path by relying on static branches via the
>  static keys infrastructure. The static branch is toggled to redirect the
>  allocation to KFENCE. Depending on sample interval, target workloads, and
>  system architecture, this may perform better than the simple dynamic branch.
> -Careful benchmarking is recommended.
> +Careful benchmarking is recommended. This option is not available on x86, where
> +it saves too little to be worth the IPIs that toggling the static branch sends.
>
>  KFENCE objects each reside on a dedicated page, at either the left or right
>  page boundaries selected at random. The pages to the left and right of the
> diff --git a/lib/Kconfig.kfence b/lib/Kconfig.kfence
> index 6fbbebec683a..0b11010934b6 100644
> --- a/lib/Kconfig.kfence
> +++ b/lib/Kconfig.kfence
> @@ -60,6 +60,7 @@ config KFENCE_DEFERRABLE
>  config KFENCE_STATIC_KEYS
>         bool "Use static keys to set up allocations" if EXPERT
>         depends on JUMP_LABEL
> +       depends on !X86 # Saves too little to be worth the IPI broadcasts

One thing of note: this option is already "if EXPERT", which implies
DEBUG_KERNEL, so who are we trying to save from making a stupid
choice? If an "expert" sysadmin decides this is what they want, why
stop them?
For production kernels, the general notion of selecting EXPERT or
DEBUG_KERNEL has always been a little odd, so that begs the question:
why not leave it just EXPERT-selectable?
What are we gaining by restricting X86 if it's already constrained with !EXPERT?

As I mentioned in the other thread, I favor ensuring this is not
selectable on X86, but maybe it's already sufficiently constrained?

The main problem is that x86 systems that are used for testing are now
artificially constrained from covering these codepaths, to the
detriment of other architectures where this option is still valid.

Having pondered this a bit longer, I'm quite split on what to do. One
option is to leave as-is, but does knowing it's constrained by EXPERT
cover the case you were worried about?

