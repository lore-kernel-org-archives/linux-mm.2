Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0993606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVMS4C36
Received: by kanga.kvack.org (Postfix)
	id 82E976B0714; Fri, 11 Dec 2026 08:44:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 806686B0715; Fri, 11 Dec 2026 08:44:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F4896B0716; Fri, 11 Dec 2026 08:44:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 056626B0714
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:44:36 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7EF5B1A09E0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:44:36 +0000 (UTC)
X-FDA: 85531822152.04.2BCD23F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id C67A6120011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:44:34 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fVMS4C36;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996674;
	b=aLOmNv7O4RqdnNbkgjijbAcmOKORW7Qh7v3bP0xBUiCxpYoylzP1lWoT9QGqGD0t2iTLu4
	HAL0qfGi8P4Kb98R5YgMtSwIuWoBEEd42lCqBfPE75vbytgKmFFDKdd+r1Y6L9FILc4aez
	6R4bgqSLVkDPLhD5ZYzsMu1d5Qf9Hgo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996674;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6VERHVTIzfBpBCstFVw9cE97XCaIMV8LtqDwN1drJQM=;
	b=wfbc5fSIEHcLnPv+iKtcSNfI8AHqGmBkYtGGlFEjedr5pl0eBjtV94tkdgqLM73rILS6A5
	L8F9sK5beWni4rpMTUoDh+h23BQbEbTbXfF6/nPlu6RxhHOTich8oLQ35b7Z1w7yXvcdOm
	ggtIn/pam2vBUD0767ZQm67G+G53gCU=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fVMS4C36;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8311C62CB0;
	Fri, 11 Dec 2026 13:44:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5281C1F00A04;
	Fri, 11 Dec 2026 13:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996673;
	bh=6VERHVTIzfBpBCstFVw9cE97XCaIMV8LtqDwN1drJQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fVMS4C364E0opvcKEXzIUubk2UlyJGrNNqLkeAaCkeXittJltaNl2YJDvdg8EOHxk
	 r6XxnZfgVNtvI2jt4bolpI8HO7xIEpzcH1XYemm+4AQj4ucV7y5cbYc11heyBQn3V/
	 OYfjIBU8liY/30YUVui+BDN6gpA9HtqBMmebzRZwgypfoM9KFOsDUM6FkGgYawtfGb
	 mm8RljfL9c7TtKoUbd/fxtEGejfmiQCLzRXkqYqT44P3Ur2uMQb+IlxSNf2+q62QuL
	 0Jw3aXTmBL1r8pvkAWkYmUgi5oABSLl/O92pd8gdrIaLed7UU3mGiVpBIiOs5R5hIT
	 RRsvzw7cynlfA==
Message-ID: <sashiko-outbox-263549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: "Jeevitha Palanisamy" <jeevitha@linux.ibm.com>, "David Laight" <david.laight.linux@gmail.com>, "Samir
 Mulani" <samir@linux.ibm.com>, linux-mm@kvack.org, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>,
 =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Usama Arif" <usama.arif@linux.dev>
In-Reply-To: <20261210134202.1595683-2-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
 <20261210134202.1595683-2-nysal@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:44:31 +0000
X-Rspamd-Queue-Id: C67A6120011
X-Stat-Signature: ujswm55tcwjb3usawer737tnj5co5cmk
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796996674-728188
X-HE-Meta: U2FsdGVkX1/k4XYZn8ls8AQaqzAtLT7juHEYZVOoU0wy1xAmMSoM8dQs2uMvYwDFOzp4ylDTyxUG9lSDemtHcUPVyyba1+m3V8B1Y+81t8wVbyO5N6+AqYFn9cArjGkl0/u0S5f2NX+GZJcTz+KCE9yzH8rdgrkH048WQ+qWECalqDwFSSF01l09uZA8mPxoAXYBpzZ4r7FVPzck2pUYJ9MktUIAU1H0h2fUIa19GLJwaiPe1AEwkAZWGo0k++wlw0YWOlTl42e0kMROjtq5fZ5SOpBINwVe0uSmCdk8yXz42yjHPZLRTvVcWCjve3Ncspxa1NedUyP/PmFq6oVhxUZmoEbmfm4UoJyzgaEOS1JZuf6g1kOoTkkaK1mF4GeFk7pLViWBsCGeIbE/KtL9ECXwTB1m4c6Sa4HiAI+JdSMXzxnI75phxu8/qu5NynvO9xCA0zn7XcxxlxGjuTWAZYB8XlZWuXG4EIG96EIF45gpfvIWFxwkc65dnw8hmJ6PHSiJBTPkhblnhY92CL+5nWfW3P/AK7IJVwQ4kL4tzy2jJXVV7pqESLl3nqsnCNGzYVfPSBzVX0+kDcnlxgTZI3BoA3xo9WxIqh8nsXula0+Piih0LvlT9ylgp/jn/KBfxwpmR3+PhxeTFZaqVlGiZ222uBCzHOhCXHSVWu1D8NK3qf05KNzfbMZzLZDiFY6JEru49V1vIjbjwjN67y3feIwtKmZqyiSgT7Zfe8UtjEzVSS7yv/WTSDMyr1+l4eyP/8kBo6Khu8coOYD52ulgsgXzYKdcaTf/2DVPC3o1g34iNvIC2LM9Sepz2DaygXVBp3jrrXRju48ksHgCLbRh4LkE4gUR/snEZbDHhExFdWJ0dEzy5k9vuW7rZeoSXStFYi4CgXjvkGX1To9kw+UwvqMmsOOTAV6qIGydLxKYiHu/X0N2Nbfty9A59QPt3Kt0Z4UDAvjOYtskLrFeJuS
 Hezi7/kc
 gef1wYlghpvLb7Sg93g42JzBZEIiVA8QIFv/Qs7YFissOSmRgiupHL2rwnYXGQyhOx9+czFhi4the0F5nNkCpGcSYZkEGLJq+qkw4QW+monjIgOzMZKrncEI50dIrnykW5O6VL+5G4uWKgqHCMiu5crcz4Fve8wNiv+gkV7w6AcauJygMae/kIIKwbdnq7jdRekP8mUriB2jcbG10g2oI93vZGjOF1x5BGv2ppIVNW/hPtTZoHjwWKcuq8a1ymkpzXIBY5b2PhDANU8ekrABNBE2jaGcLz0BaMSUfnvoZZIXYH9PsVzRpYCgOmf8OhImR6jMvzkYygbv1M6fbg5QzbtgCkrFQo1X9cMiO83lcLXjXL3QXQ+sS3MwBuNXFrTouGYFhQlGAU9tAjj1gY+KsC9Sl3lU7UYkxFqqI+N4DfoCX6vp2BC0YIiO5ASdqB95xMCZt8lc1zxldO4n/cKcvcGSyTLJgbN4F9qphhrN6M97jSISwbAZY+r7Nkd+zN5E4XGw6qBFAaMYOnqol1vyw/0zgC7xFyNva+jQ3LOpaD5lqe31Q42CdErAxAXDpAQeqdTwWY+FHCyTMpsZ1pLLcuyuPQXJMJ3VLi8p7yxV6Ipuh8vVmaHVBAkiRoUH2LOyy8DcNch8o0mdn0m0TAaynV8NgnxxohCyS2IEoWcXeqTJdRRIN5PBKLDX8u+ELbvdrxx7u/KqYOe5YQYqLrcASbOIGQq91Lnr94iixzPtLzMd+AJ9YtgNiqdQE7z6jUMc4R5aH8CmddNJ+XHGe/uhG9ixR6ddg9tqh1y+eGvNyCqiNujW/5X70zH8fH0VDfHATrkPxrC3IFzMHL9J5Ifgx5X5E1GwdOU4bBXNwgphIb4E24gCFv3MH78u3UpLdlI3zDCEi/ptSDU/teuBsw2olaOQlMLDB83vjasIY+Mv2IYsg0yk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] powerpc: unconditional PPC_HAS_LQARX and
  system_has_cmpxchg128() break Microwatt
- [Medium] powerpc: unguarded __mode(PTI) breaks GCC CONFIG_RUST bindgen
  builds
- [Low] powerpc: missing m64-flag and PPC64 guard in
  CC_HAS_PTI_MODE_VAR_ATTR
--

commit 36c9681ba192b5170f85252a732413aa95fdd475
Author: Nysal Jan K.A <nysal@linux.ibm.com>

powerpc: Add support for 128-bit cmpxchg

This commit adds arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
little-endian PowerPC using lqarx and stqcx. with GCC's PTI mode attribute,
enabling HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE.

Link: https://github.com/linuxppc/issues/issues/463
Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D106895
Link: https://github.com/llvm/llvm-project/issues/246292

> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd6556069..fc6350c733d22 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -15,6 +15,12 @@ config CC_HAS_PCREL
>  	# do pcrel yet.
>  	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=3Dpower10 -mpcrel)
> =20
> +config CC_HAS_PTI_MODE_VAR_ATTR
> +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __attr=
ibute__((__mode__(PTI))); }' | $(CC) $(CLANG_FLAGS) -x c - -c -o /dev/null)
> +	# gcc: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D106895 - first fi=
xed in
> +	# 17.0.0, backported in 16.2.0, 15.4.0, and 14.5.0
> +	# clang: not supported - https://github.com/llvm/llvm-project/issues/24=
6292

[Severity: Low]
Should CC_HAS_PTI_MODE_VAR_ATTR pass $(m64-flag) and depend on PPC64?

Kconfig probes do not inherit -m64 from KBUILD_CPPFLAGS.  With a bi-arch
toolchain that defaults to 32-bit mode (such as powerpc-linux-gnu-gcc in
CC_ARCHES), this compiles unsigned __int128 in 32-bit mode, fails, and
silently disables HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE.

Without a PPC64 guard, 32-bit builds using a 64-bit-default toolchain can
also set CC_HAS_PTI_MODE_VAR_ATTR=3Dy, and passing -Werror would harden the
attribute probe.

[ ... ]

> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/as=
m/cmpxchg.h
> index dbb50c06f0bf4..f57478ccdfffe 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h

[ ... ]

> +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE

[ ... ]

> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\

[ ... ]

> +	union {							\
> +		u128 full __mode(PTI);				\
> +		struct {					\
> +			u64 high, low;				\
> +		};						\
> +	} tmp, ret;						\

[Severity: Medium]
Does this unguarded __mode(PTI) break CONFIG_RUST=3Dy builds with GCC?

HAVE_RUST is selected for PPC64 && CPU_LITTLE_ENDIAN, and rust/Makefile
runs bindgen (libclang) over headers that transitively include
asm/atomic.h and asm/cmpxchg.h even when the kernel is built with GCC.

Because libclang rejects the PTI machine mode with a hard error, bindgen
will fail whenever CC_HAS_PTI_MODE_VAR_ATTR is enabled by a PTI-capable
GCC.  Guarding this path with !defined(__clang__) or !defined(__BINDGEN__)
would avoid the build failure.

[ ... ]

> diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platfo=
rms/Kconfig.cputype
> index f0adbf7ecb7f5..f9b5e22dba36b 100644
> --- a/arch/powerpc/platforms/Kconfig.cputype
> +++ b/arch/powerpc/platforms/Kconfig.cputype
> @@ -129,6 +129,7 @@ config POWERPC64_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN

[ ... ]

> @@ -163,12 +164,14 @@ config POWER8_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
> =20
>  config POWER9_CPU
>  	bool "POWER9"
>  	depends on PPC_BOOK3S_64
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX

[Severity: High]
Will unconditionally selecting PPC_HAS_LQARX on POWER9_CPU and
POWERPC64_CPU crash Microwatt systems during boot?

microwatt_defconfig enables POWER9_CPU, CPU_LITTLE_ENDIAN, and
PPC_MICROWATT, while Microwatt lacks the quadword-load-store feature
(omitted from arch/powerpc/boot/dts/microwatt.dts) and does not implement
lqarx or stqcx. instructions.

With system_has_cmpxchg128() hardcoded to 1, kmem_cache_open() sets
__CMPXCHG_DOUBLE and SLUB executes lqarx via arch_cmpxchg128() during
boot, triggering an unrecoverable kernel-mode Program Check exception
because emulate_instruction() rejects kernel-mode traps.

Checking a runtime CPU_FTR bit populated from quadword-load-store in
dt_cpu_ftrs.c and POWER8+ cpu_specs in system_has_cmpxchg128(), or
excluding PPC_MICROWATT from PPC_HAS_LQARX, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210134202.1595=
683-1-nysal@linux.ibm.com?part=3D1

