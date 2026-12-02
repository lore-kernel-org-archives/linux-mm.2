Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C6A4606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9F3OJvM
Received: by kanga.kvack.org (Postfix)
	id EDFEE6B05D5; Tue,  1 Dec 2026 21:34:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8FBE6B0606; Tue,  1 Dec 2026 21:34:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D86EA6B0607; Tue,  1 Dec 2026 21:34:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B58F36B0606
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:34:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4D912A0183
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:49 +0000 (UTC)
X-FDA: 85497475098.15.08B75EC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id AFC028000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:47 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I9F3OJvM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178887;
	b=CIevTKwIeI0bmIzjfJwSKwypJ3rll9ANaJ5eal05g3rv1JA87sfN5o8eo0uIqKs/GvfLoX
	qH9627JrBtDLKg2oCPTKFnCQxnNtxpHUyNqXQmk+6ROEX+o4Ka5NIt+gpVIrUx7mbKS5jt
	e2DZer2uiRNdW+AasiL2P/Ej4qLXCCQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178887;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M6i31+9eIxubVw6cHTj6q1NCn0XV154+FDubmTH7wcs=;
	b=Di+hw3Jd0d2X5H0XDIqvRFho/oJBUDFLRbG7QmnM2SIpWcXZwWsIBgdN1FovuupnY+f/pO
	gypzUpNaAw0H0tntiqe8v/Tx5PGZtGIXQyXp8McqzDYm7l1wfMpwo6V1wftTtudoWvw+DZ
	NLH+GUr5NvyCc2ouKb0VaS5kDRTQomg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I9F3OJvM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8DF8361365;
	Wed,  2 Dec 2026 02:34:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1DB01F00896;
	Wed,  2 Dec 2026 02:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178886;
	bh=M6i31+9eIxubVw6cHTj6q1NCn0XV154+FDubmTH7wcs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9F3OJvMoIqJiM9ZWVIIgdvRx74TGw++sDOtJkeNPe0e0uWzdF9w0V6bfe+xzahzf
	 IdeHhxfk/PMphzUPoFqwCf0bSfTEkKuPv45Bb3TfOfpWc2SW+nEikc2elqhUJWtqOp
	 YEtfMjYW3YHi2hWndyxLksdWcJLHm9nOMLfizilPuTtlwNR7UZ9SkSnU2TUybl2JOX
	 cvq8lvqUxlPYkytm9aZxMEvOz2qFAiN2ERpnyw6t+nHCaIb+OwmxXjzbUBSH4dIAg/
	 yUjErjHU1b+vAvnhfdj2WvkyL/mln5SW37k1tgOIaZMvpnUvFmNfOnODM6sAnNHXtX
	 ynKZB6CkTHm5w==
Message-ID: <sashiko-outbox-244662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 02/43] vmlinux.lds: Align page-aligned sections
 to PAGE_SIZE_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Arnd Bergmann" <arnd@arndb.de>, "Dennis
 Zhou" <dennis@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Christoph Lameter" <cl@gentwo.org>, linux-mm@kvack.org
In-Reply-To: <20261201015240.1017259-3-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-3-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:34:45 +0000
X-Stat-Signature: 19h1mse1d65ni4tenhdjfhzfxjrtfbnn
X-Rspamd-Queue-Id: AFC028000F
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796178887-277898
X-HE-Meta: U2FsdGVkX1/PQMHhLYhAHT/2z8J8lQ8J3RyWWYEwO5FNAprkw2+61VWblA1ewWTig1UL9gmY7q6T++Mv+/3H28IFf5Uq9c5srGu/Nqe567RgDm+NjfTMly/5EaS+k4Li+N50B4z0sD3GPgSvegWM5cPw5mzX4OzI2AXw3HmbcJ22T1rhYPd/VaEAffb0JYs5jlBXCODRRFX78NsRXp4G7nHaXqxndDZg3cn69MSrGaFXHERKa5izs6Dmc95E6mF1gW/58yrKZUZDRw/5PlbBQ0KbpA29oWp4KUxAYzRcYyUTvJG8st/NYMFV/eDrrawLrAb4Qt9PMaGbPlIhTkvQ6JE9jGrt6aYjSgMgxxCyaTKYvLo8t81ZVi5HRAAaTXJgHct3l/YclabZSj3XJ5TimWeL+5/dBPhJ1R3PEZqPweI73T0iCT1HLQHT2q3j5oJAnydSkV0aVn6cKzNJqo0dniuEiKRE4bWdsRAlYdex5psdBTt4abb+Ow8RSwSrP/DJ8TyGIBaiZW4k8VaRPh3AShQOdrWhxkHIdrPwBgG2ObTWb3OZj+HUCRXMyYDUE/ljySHyTrpcXvEX0kC3jgjcSdb/HUWTpasbYIWk3giAkmVVK9/LakEmtx0TNoPpO7bjolmF5j1FU25FbxsscdL2BjHdPEU4TKBB7qe+wAWHTuWIWjiZRYPl5nUdZLpRAYyWxdNPsJjorACvTgXaDRIk2rtHUnyM3m3DZBZ1uPQXhaW4wITytTKFIOcwhf0h1KYt2qhjwDhXEcaCe5t7oOJ361HYOG56TLeujrd4Q81k9boZ50JdHmkUwSlK/+F4YTTb2nOyPpZ/kjV99eNnC16Sp8VgkafAGGd6ipSvG2rhrvbwLlbSAZJci8NjBEQ5nEUCACNsik1HWPiWLVAzl3q7sZN7o6C9GeckslUdA2qhgK1mER9Fh0EU9eWxYFxzJLiX0F0QfQydExG+KXzxNbW
 0nlrSdPU
 VRbWMv3zRRZfezxV/A3hBfJv3aRYTYUs+irNFL+Y5xbBfwe1EsweN1EyYlZCi0+UioIllgJiKMiSvQB4nU41Be4gqzExX3zAVGVa4tAhPMrquaFYesNthh0YBgKs8BEnKd0GsEPnH/JRa02Tbh6q/J6x2oApwCzkNY8DfM9EdbNU1Za8h1zvpr4zJeY6Wlu3rDRfAzrjKEtZtsNf1sgEhU94t4VSOT/Y7fj0fuNNctKe7TCrpgcNGoCzbw+bQKUeva4RtNiXdSRGltc1b3mTkPnnZtKz5lOy/ANVQjqrRmWHy5l+94x5O0o2mwEjo526NVCSd91uhntj/KPsLfsRMqz+y2fIbTzX/lz/YYTatkevRat9YoKXqxLhYRnscz86buy7HIB1Szw0rOUNAqhfHptLVZ3kxC6uX5ORhWFikpp1jShJpq5VcJ6IR/dxW7+TtdjAQFfI75Zo8y6jx9PcVr6qvt6eDh1HbymBMXaKgpsk5B0hhwqxQ9UNqq8eUfqVRjpGa8VLd4G25L/aiJTd1hTYqfuheiPj7yrcRzyEFeArwSEVewDy/aSkTxuO8phHFBsLrVmsDXoPaY0RxB655hERQb1fCin76jF9wB7jWjMEYxlN3HsgXKa0JL7tMngKOatLZVxFJkjLyzviUPFS3WP/lRJiAJC239OGngG8yxtIpGdIsjWk8ybk8vyCsmZK0ysBa6vL9j3Roj94DDcQEjgtlsUozv7C4HWeODO4nzWVQNL19fj1hhGmJwkSVMyOYTtXPH6X4hcuA2uy8eJYARgP/tgYutbN0EAlFeUDeeHmFk+16gGGIlSnQfgffODX7TXLemoCphWtcW09h+TGQMRcvVdASckmnmdmSQ6ibOjEDYNDN1IKJdTlKHlqzeZOtK2YPvJ3I7oq2sU7WiC+vkt/uHKl3u/D2hKPj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vmlinux.lds: undefined PAGE_SIZE_MAX breaks MIPS, LoongArch,
  and Hexagon link
--

commit 74c3a1f3d7340ae45eb0339d1beede03535034d4
Author: Ryan Roberts <ryan.roberts@arm.com>

vmlinux.lds: Align page-aligned sections to PAGE_SIZE_MAX

This commit updates page-aligned linker script sections in vmlinux.lds.h,
__page_aligned_data, __page_aligned_bss, and per-CPU page-aligned variable
definitions to align to PAGE_SIZE_MAX instead of PAGE_SIZE.

> diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmli=
nux.lds.h
> index 3eb732942d699..2a86599cb6207 100644
> --- a/include/asm-generic/vmlinux.lds.h
> +++ b/include/asm-generic/vmlinux.lds.h
[ ... ]
> @@ -397,10 +397,10 @@
>   * Data section helpers
>   */
>  #define NOSAVE_DATA							\
> -	. =3D ALIGN(PAGE_SIZE);						\
> +	. =3D ALIGN(PAGE_SIZE_MAX);					\
>  	__nosave_begin =3D .;						\
>  	*(.data..nosave)						\
> -	. =3D ALIGN(PAGE_SIZE);						\
> +	. =3D ALIGN(PAGE_SIZE_MAX);					\
>  	__nosave_end =3D .;
> =20
>  #define CACHE_HOT_DATA(align)						\
> @@ -603,7 +603,7 @@
>  		*(.text.unknown .text.unknown.*)			\
>  		TEXT_SPLIT						\
>  		TEXT_UNLIKELY						\
> -		. =3D ALIGN(PAGE_SIZE);					\
> +		. =3D ALIGN(PAGE_SIZE_MAX);				\
>  		TEXT_HOT						\
>  		*(TEXT_MAIN .text.fixup)				\
>  		NOINSTR_TEXT						\

[Severity: High]
Does using PAGE_SIZE_MAX in vmlinux.lds.h break linking vmlinux on
architectures whose linker scripts define PAGE_SIZE without including
asm/page.h or asm-generic/pgtable-geometry.h?

For example, arch/mips/kernel/vmlinux.lds.S,
arch/loongarch/kernel/vmlinux.lds.S, and arch/hexagon/kernel/vmlinux.lds.S
do not include asm/page.h when preprocessed with __ASSEMBLY__ and instead
define only PAGE_SIZE from _PAGE_SIZE in asm/asm-offsets.h:

arch/mips/kernel/vmlinux.lds.S:
    #include <asm/asm-offsets.h>
    #include <asm/thread_info.h>

    #define PAGE_SIZE _PAGE_SIZE

When those linker scripts expand macros such as TEXT_TEXT, NOSAVE_DATA,
PERCPU_SECTION, RW_DATA, or BSS_SECTION, PAGE_SIZE_MAX is left unexpanded
in ALIGN(PAGE_SIZE_MAX), causing the vmlinux link to fail.

Should vmlinux.lds.h include <asm-generic/pgtable-geometry.h> (or fall
back to defining PAGE_SIZE_MAX as PAGE_SIZE when undefined)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201015240.1017=
259-1-ericcurtin17@gmail.com?part=3D2

