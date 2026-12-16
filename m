Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DCD4606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhXOLNyE
Received: by kanga.kvack.org (Postfix)
	id 5A9EF6B05B2; Wed, 16 Dec 2026 05:29:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55A8C6B05B5; Wed, 16 Dec 2026 05:29:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4494D6B05BB; Wed, 16 Dec 2026 05:29:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C8A436B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:29:31 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 62503120968
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:29:31 +0000 (UTC)
X-FDA: 85549474542.04.364C907
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf30.hostedemail.com (Postfix) with ESMTP id 77C8980002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:29:29 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DhXOLNyE;
	spf=pass (imf30.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416969;
	b=Qgl4DBmd5wdQJbtkSThvOy1pEv0UIAkXrU8wa1i1tG1yQMy7dsUbLs5HngT3e6UPWId6gF
	LSs/wRQcqz4VyKMay8KOoUeIekO0aSc0WVPIDX4tzXeBtfOy8Rw7eb0urs6ATVU8ZFMhVX
	s+fY/W2gpf1oNSxnM4ZjWohWpJLbA5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
	b=KS/ksve3tlqJBK4oBWiFqhy7pC5tz1Nn3gWAUrQHof0KzlwaSJrg0inWMu/ozHBbo/meOK
	I/UE7ikGe9eiwGSjLeP0R3bRQZiqqa45mDCUqU5okN9R3DXNkZVvL1WSo/LjruTOhLGELR
	1AdoFXDu/cf7WQ6U1ZNUelO3EMwVPow=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DhXOLNyE;
	spf=pass (imf30.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so12103415e9.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416968; x=1798021768; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
        b=DhXOLNyEext5ALCQa40CxVN9vJTbgphUP20T7F86DStX2T3NJ2JR5yJBOFsA/h0i/d
         Nsmy8ot3EiuklDIRoktaHSQ+NtAlUKBcsoaS3R1xd3DJTl5TtWJr3WwHt2GgfnRxCMCC
         gprVES98iVwRx618X8htJXuTGZq0VdPY7mvfMh/qgpmu93bih3YJ47Krjj/cXK1/jmsV
         4e2PXBB95blvRJnn/6bCIjKut34zs2gylCgN8BxMpQpOYlEDglD53haALWfh6xfKKVn3
         ZLlz1jUNMlntYd0PC3X07TZdQM2/VAMI5Bh5W6m15CCrfsesDViwP0zk0CsQCNUl6mPB
         SSVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416968; x=1798021768;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
        b=Hpury4I9SSmS+06iAsD6YVCndBj+2VkkeFT/E9yocKiQV6Oxn5GvVgWdnY4kuFWrT5
         vKUC+udzyTkxNrkuL7zN5hWDgZwVd5DvHc6etLnxlue9Nh9XLBtGWrYmPR6yeqmk5O1y
         neCYnOaJrw7a5LNyD3bGhP+XsdT3Ef/LlJej6/DvgDqcaLDjfLkhbqe0Qb27Q2M8/H9W
         ZQcaDRRXyFQg/Tq9fZJjf6kl/frsy9G936ovz2UoQlTlbZEwynN/vNMGCe22k2OKYbmg
         K8ie2wd4d2zMrC52fR46L7bt0RVCRjVByFhiN6QNgDLNIu9kk1B6yIObAMNX3a15qUWf
         3E5w==
X-Forwarded-Encrypted: i=1; AL+hErG4/YSy6qXU4vWpjfk4SVkpwo1rdcAm69cO+rnM7y/t9e/tYaQTl904mE7wdZV8rs7Vw5St/0QW9A==@kvack.org
X-Gm-Message-State: AB4q+uFtbbqNBAvNhebx+1REiP95Kd0+EAVelp73mgU9vkvxzjjtIDEL
	RUVOTsMEGvU+Jg6KXzO+Nj8ycB77Wwyl6IaK+I9lXCLf8xPRTG2iy9Qd
X-Gm-Gg: AZFdTZcTW3Q8joaqT2/iT6LP74xwd41q84C1bqcYGKHvrgJlgjvy0iIrC3oTX18fYRo
	BioMLYpUyAozs76ZX/gE0CJMH5/Zh1RexbAzkl1tJsRc40FM0oPl3ePuOELYcXzTY3Zjwm3ZKqH
	jtlQuKNSWmYOjMK08PrfE1pb1Cdb/9xBRH97meXwwMJq7hFk/vnVqV8opLAD+xf2tZvvzTmilRy
	WBTTYJJxKc7VV8vsW3oxSFhEOnUTB6Qjf5elYBMVBkURiSkj8Kvm347GXZIXyNeBpdmw11Kx8Vg
	wfggUSmUSP1ZD8elI0Ox8p505qmpA5cgNuKz8J2Z2NRQzFN83noUUUa0BdhFrfMC7CBT/cDMRf0
	RJwEG2Z5RRnZGiKeLI/HUNvuAzj+ACoGR5Pcy5cW823N0SpssQzprSWlod/jEyjV9jCt4Vcx53N
	PcEWRaGquUNjzGcVvQwSZHfSX8A7f40/AMSrtVE6HmebLxpApnD1Oki24efIIE6X57uP8dMKNQf
	OgOYgcdiOsgr/D2Q7BC82P4EKjwL3flFfRgM+YOeR+NhksNkjxqBUrRRemZB65MoL7chALmGJDU
	rbLoya0dSUOhCV0Dq1EKJulqnUpY6ZLAyLGy18IE/ZGRi6qebX+N+sTpwqgMD/NSIdvd8VJkVsK
	KGoadAA30M4ad17T27YKuZntxz1N5XdQ/
X-Received: by 2002:a05:600c:6384:b0:4bd:910d:f003 with SMTP id 5b1f17b1804b1-4bd936bdf7cmr33930145e9.5.1797416967815;
        Wed, 16 Dec 2026 02:29:27 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm144981775e9.11.2026.12.16.02.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:29:27 -0800 (PST)
Date: Wed, 16 Dec 2026 10:29:26 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
 linux-mm@kvack.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261216102926.7ba25896@pumpkin>
In-Reply-To: <20261210134202.1595683-2-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 77C8980002
X-Rspam-User:
X-Stat-Signature: bx7tdar54sfdzp8x15zn6yyabczai3tp
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797416969-782714
X-HE-Meta: U2FsdGVkX1/J3ezLJwjiJImzyaOLuDZjCpQ2l6Yc9DUwEznNeviA+Cfcw8ggkiN07lvkODAHx8KH3TbQ/m8d6Bp3p5gGZvAUcASNlSQoIhzhmTTauiewmgvXiy+KC2sbTgJ/OWeGyUmEZxIy240113fFrKnr81yTHxxQFbSq2TRWEimyx5M+bUvOfoDXpF/AwOXJpHbwW16Q8j6uiULZmJBAxfo1t/rbmzDjm4L/zKbS6Fp2St/95cRHe3TmUDmfsuF/Gt4QISnBHdUDc/1vw/Ixhpg3BrgBAyXyi3ZaDRwNxDDzbT9QdKF9F0xrzp+e2RBbQ+rD1vz6wWoOdVotnBJeR9QS5gCk2/A/FvYwk+cxYm9VhVJzCRL3lT9ooGu9iKevzc2r3x1PVWwwI9rlLiUi1J3+j1MBzkLUADqlFnoqRmTA47xOVYE12wYEwpndtvRc3fULOdcPIhu5S0+sxVknlaZoeQCc4iruUmJx59l6U1Q8IrQn0NmV/l1X67E/BhtP38vDt6Z6/b3whsllBF7cIHMgUHhWRbgFT5ybIj7krOnHm6BxyWV6nxAwNZpCKx5WveDKOByngnp4wGoiFSE6j4amajdpytGnVoVbE6Sf3UnsUrtfAxczhmxSGTo8bgCM7WznUi933fWu2gPZTJsEiltfBJ7I4B/2UiDNRI7vLDWjnOmekQ5gTAZ052JmSzVQMbq4RY4vwjYa2OI+EKJjNbHQx8sVEvrLMY4u/s+48oUoGK32JE4+ZNRSIxG9Zasc9M+bhtga1ogiqo/i8p80cqX0lZ3MbDPb+szUb7kwMXXw63TSreNeQGs2dUZPQxiBD7ziY5K8NNsmdk4Mb9zU+Uj4OqxkrGdeLffeKSXNRCbl2RPMDUGUM17b0DEkrh9L8mWMfOPmVlpcFvPyFsSghV0XmWsyhIztlo2qSAHCUl6DZzlmtW6TeHYo3AzHaGm9NHZJNunUymzkTqG
 pcdVT99O
 0AHQs5EVfIiCVjBDpOKxCQuPHXbbDAgLyArlLbeSNy752aKhkW/YnDa0Z0xkAmXs4KfKylPSc+sg3nI0gDGwWVWcuskpvrCulDuDxI8e5c/v5aKdgAuNltJLFCGHOaPxf3kkXJFkMF+/JGKhr/kx7gmUrir3a35alLPolQ2Kma4Up3rgfjboLT8Qd1ram6gh5+0AspoL0ErAGwNwOf9SSo2CEz+UkWbd+9oxX04MfY99zdkCfigh2E5VF9ze4pbIPslrK74EdLbk2ge4k85jK/hLx/7py/39S/QNel5OtY/SrwomBhUX32CD5QRFRPF5QaqTC9UsfVCF2r9sBmOUR6CBBey3zFbZq2zLbN69c1QrieL0iH3+IajBHjBIqnvp63DDO2G+XTiHQEwLW38UuaXaBfRIGBidRw2LVunSQ/H/6A9LZgmgN2rw3i06QgorWKcQHFdbFMj+tKTBrXlQBEAciDIBtsW+LSVreY/ocGVsbN9NlaLkS5dVm2Am8r0spA1fYO16sb8GOEREPjbtjsyNNpmTYqbH8hNIwoyCd7Vj5Pn0cCsQBl8pAIYrnEBO0jyHC0jRKbe3I5w3pgxF28U2btjbhl7+sbT/ZcelNBTlJVD5/M/dZgggv8VFXZGx3rb1wwtud3UW8aMYeWYqIrCoR3h31tvP55jKOJrBgv6IW1rE63RXDkl90UU7hiN6L1rFK+hy/SP5PgPLxaDUmzAI6FBoThUTxw48FLMiRbyLjMIGZTFQ/7OVkyMsVUWvqnMgs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 19:11:47 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> instructions.
> 
> This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
> __update_freelist_fast() path and provides kmalloc_nolock() required by
> BPF task-local storage and arena allocations.
> 
> Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> page as required by quadword load/store instructions.
> 
> The lqarx and stqcx. instructions require a consecutive even/odd
> register pair, with the most significant 64 bits in the even register
> and the least significant 64 bits in the odd register. Leverage GCC's
> PTI mode variable attribute to allow the compiler to allocate suitable
> register pairs. On little-endian, the halves are swapped to match the
> memory layout.
> 
> Link: https://github.com/linuxppc/issues/issues/463
> Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
> Link: https://github.com/llvm/llvm-project/issues/246292
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> ---
>  arch/powerpc/Kconfig                   | 11 ++++
>  arch/powerpc/include/asm/cmpxchg.h     | 78 ++++++++++++++++++++++++++
>  arch/powerpc/platforms/Kconfig.cputype |  4 ++
>  3 files changed, 93 insertions(+)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..fc6350c733d2 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -15,6 +15,12 @@ config CC_HAS_PCREL
>  	# do pcrel yet.
>  	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=power10 -mpcrel)
>  
> +config CC_HAS_PTI_MODE_VAR_ATTR
> +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __attribute__((__mode__(PTI))); }' | $(CC) $(CLANG_FLAGS) -x c - -c -o /dev/null)
> +	# gcc: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895 - first fixed in
> +	# 17.0.0, backported in 16.2.0, 15.4.0, and 14.5.0
> +	# clang: not supported - https://github.com/llvm/llvm-project/issues/246292
> +
>  config 32BIT
>  	bool
>  	default y if PPC32
> @@ -214,6 +220,7 @@ config PPC
>  	select GENERIC_PCI_IOMAP		if PCI
>  	select GENERIC_SMP_IDLE_THREAD
>  	select HAS_IOPORT			if PCI
> +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_ARCH_AUDITSYSCALL
>  	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
>  	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> @@ -234,6 +241,7 @@ config PPC
>  	select HAVE_ARCH_SECCOMP_FILTER
>  	select HAVE_ARCH_TRACEHOOK
>  	select HAVE_ASM_MODVERSIONS
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_CONTEXT_TRACKING_USER
>  	select HAVE_C_RECORDMCOUNT
>  	select HAVE_DEBUG_KMEMLEAK
> @@ -341,6 +349,9 @@ config PPC_BARRIER_NOSPEC
>  config PPC_HAS_LBARX_LHARX
>  	bool
>  
> +config PPC_HAS_LQARX
> +	bool
> +
>  config EARLY_PRINTK
>  	bool
>  	default y
> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
> index dbb50c06f0bf..f57478ccdfff 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -6,6 +6,7 @@
>  #include <linux/compiler.h>
>  #include <asm/synch.h>
>  #include <linux/bug.h>
> +#include <linux/types.h>
>  
>  #ifdef __BIG_ENDIAN
>  #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_BYTE)
> @@ -617,6 +618,83 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
>  }
>  #endif
>  
> +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> +
> +union __u128_halves {
> +	u128 full;
> +	struct {
> +		u64 low, high;
> +	};
> +};
> +
> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\
> +	/*							\
> +	 * lqarx/stqcx. require a consecutive even/odd register \
> +	 * pair for the operand, where the most and least	\
> +	 * significant 64-bits are in the even and odd		\
> +	 * registers respectively (Big-endian register layout). \
> +	 * PTI mode attribute gets us a register pair that	\
> +	 * meets these conditions. The field names in the below	\
> +	 * union refer to the register pair view, not memory	\
> +	 * order.						\
> +	 */							\
> +	union {							\
> +		u128 full __mode(PTI);				\
> +		struct {					\
> +			u64 high, low;				\
> +		};						\
> +	} tmp, ret;						\
> +								\
> +	__asm__ __volatile__ (					\
> +	entry_mb						\
> +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> +"       xor     %[tmp],%[ret],%L[old]\n"			\
> +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> +"       bne-    2f\n"						\
> +"       mr      %L[tmp],%[new]\n"				\
> +"       mr      %[tmp],%L[new]\n"				\
> +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:\n"								\
> +	: [ret] "=&r" (ret.full),                               \
> +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \

What is the "+m" (*p) expected to achieve?
If it did what you thought it meant is would need to be "=m"
otherwise the compiler might discard a write to *p before statement.
However I've seen gcc spill the value of a parameter to stack
for an "m" input parameter. If it did that for an output parameter
it would copy the uninitialised stack back over *p.
(I failed to get it to spill an output parameter.)

In any case the "memory" clobber ensures everything is fine
and is unlikely to generate extra register spills.

David

> +	: [ptr] "r" (p),					\
> +	  [old] "r" (old),					\
> +	  [new] "r" (new)					\
> +	: "cc", "memory");					\
> +								\
> +	union __u128_halves retval = {				\
> +		.low  = ret.low,				\
> +		.high = ret.high				\
> +	};							\
> +	return retval.full;					\
> +}
> +
> +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> +__CMPXCHG128(_local, ,)
> +
> +#undef __CMPXCHG128
> +
> +#define system_has_cmpxchg128() 1
> +
> +#define arch_cmpxchg128(ptr, o, n)				\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128((ptr), (o), (n));			\
> +})
> +
> +#define arch_cmpxchg128_local(ptr, o, n)			\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128_local((ptr), (o), (n));			\
> +})
> +#endif
> +
>  static __always_inline unsigned long
>  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
>  	  unsigned int size)
> diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> index f0adbf7ecb7f..f9b5e22dba36 100644
> --- a/arch/powerpc/platforms/Kconfig.cputype
> +++ b/arch/powerpc/platforms/Kconfig.cputype
> @@ -129,6 +129,7 @@ config POWERPC64_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
>  
>  config POWERPC_CPU
>  	bool "Generic 32 bits powerpc"
> @@ -163,12 +164,14 @@ config POWER8_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER9_CPU
>  	bool "POWER9"
>  	depends on PPC_BOOK3S_64
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER10_CPU
>  	bool "POWER10"
> @@ -176,6 +179,7 @@ config POWER10_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAVE_PREFIXED_SUPPORT
>  	select PPC_HAVE_PCREL_SUPPORT
> +	select PPC_HAS_LQARX
>  
>  config E5500_CPU
>  	bool "Freescale e5500"


