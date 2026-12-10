Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3F97606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSMuZQda
Received: by kanga.kvack.org (Postfix)
	id BBB0B6B07AF; Thu, 10 Dec 2026 11:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B92A26B07BA; Thu, 10 Dec 2026 11:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA9066B07DD; Thu, 10 Dec 2026 11:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7509D6B07AF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:06:04 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F4015C0675
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:06:03 +0000 (UTC)
X-FDA: 85528549806.26.EC6E95A
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0E04820007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:06:01 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FSMuZQda;
	spf=pass (imf13.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796918762;
	b=y4Sh/VYtyaHJSTe26xkWEvZfNs6D7Nlo885kB50CnDTOoplwxy8R603G5oOx55BOGGiek1
	0v/0qo+ADqa3UkcPZBwDcRoaOQ5ciA/xTIqEJCW8K0s4dwPBHfzwN9PiYOr+g8hdzayjtN
	5eKOzEzKKb5K1OHp6Rad4IOY8KQaT+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796918762;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=axjljXwaNCWSkAgY8QPmROjzxdMbAdSlG7KydbJiBig=;
	b=fas9IrwRj0IYseNzPYmdQ6WoYaj/zqZdlI9U7Zl30Fk9Z6xbVyhnbrLgdnXnQB23R+Ll3c
	96ey9+WRrSTOZ74dCo0NYcDgMRg1nPez/LHF3Li2Us6XIh5GtfhtW9u2f97A2Ij8UJkOL5
	J6vuAV82XhTZRpyma7R+QIhipAarjtc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FSMuZQda;
	spf=pass (imf13.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so752439f8f.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918760; x=1797523560; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=axjljXwaNCWSkAgY8QPmROjzxdMbAdSlG7KydbJiBig=;
        b=FSMuZQdaypFWzW0cuVjfHvo5WEtzKBg9Pe54GY/S3FxswM8qM3uACCuqyjypNJt55W
         5HFn7Y6XBwaYtBCjgc3EsmD+Pl25+W8zYV5PFNPNcq720ImhyxYARpMvQTQTX/Bje/rK
         4XsOciP1qaloI9x9AbpHBTR0WAP30SEgKIZQgoRaqRriPYxfy70ZyLGXbORkrYj/e7pZ
         uzW7ObrJItXqtk0hBAaKByG1mXBq+ycOqxEynk+tdOmi8Kj4EevMB3aZo7LpHBEIwOdY
         y1jYDKQY8mNK88BJqRrHLwohm2xc2DS4RxOWmU6g9tXtLBTkQPevi0mZd96n+JVlJ2l3
         fdKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918760; x=1797523560;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axjljXwaNCWSkAgY8QPmROjzxdMbAdSlG7KydbJiBig=;
        b=ia0hICxPi4m7GJxdyDdRQRKuApVGmIHHLAEQS/n3lpq6oxsSxvg/zMG+J3nqGKFxpE
         GuuZy8t0PpFeDihjpJ9UakH4pjReky/nYREwXb5Fj+CR2H8cFS97EyBnq3zMoa5jtaiE
         TWAMQ8mBWBiz1TBoWnG9/QnBtBk2KQ6s8BwN0m2oYw/SbYDTJp2E6waAdqdpbLrP/M9c
         ucv8kHsT+Pt1u7mRzHPIhUcgsn7eHzkmu0z697RIGm0GYx12Upj07RLQ6cHafvtVrVY1
         H7l7kY6/9DhS5fLX3ce0zyytHFqeIPf9CAphkaovj31PfaXGOWqnPOhlZ1QaEvrAUxxG
         fcPw==
X-Forwarded-Encrypted: i=1; AL+hErFW0zQMuxnjlfQCs1D56z6oJJ5ftg4/IAEwIJH73MoRpvX1q7UQSEUDWAcE8uQmxbXRPYXI2n0xwA==@kvack.org
X-Gm-Message-State: AB4q+uF4MHGWffWE008M0LIbF6VkfoXQbcV8/guK5E4CaTl1TpBz9em5
	qY6wqcVXFPis+uHKXUvaK04R7NUCEak8LxJZEe2k6ThvJz5lfyhHKcTE
X-Gm-Gg: AZFdTZfH53oR4O4yWXe7VjMCRNl0Aj57HdifZoMnE6h4I9oUtXNAuYhZPCmgNVJNuaZ
	5NCaP1Vx7DFlCgQ0HMPMSpQjU6+ZEdMsUG06pmTScaTBLDJ94eyOUrt5AOnWC13k+WCR0XoIav4
	CSbqunmif5IrRD2WExDFVG04kkvLV5ozP2UoWAPno8XQKoqO7Bowa3iVAPs/JngvCmy+ZgbsFez
	9ptF+AZKLEBxFLCyOqx/jmQ2Egq7AnC9H5Sm3Uj3VGGinjRDv8x/8pPDUkMascOUIoCb0bBFTOb
	ziXK5IxLXqni444vL2bBdej1WVJm2I2mVuNTh6XvH6oMfB/yIqoR5yRRoCp63bifN5YEcyicqf3
	Ng7exTHvEsZHKqYTdoS6zwGQMxI49Xq/eSu/ysnPSpZFyoLxflGIq5PZVwv1rPMxFkDkGRrIP/1
	U1vJtv0Srqm0UumI6Us3CKQhsRjAUFfxBX8e2fR1GfYbyidGfE0mG1B0zyYPwX003UjGUGIsfTl
	WijjaqFtlAMcq8j/qDS88NvdTsI/UDioGVYycqEc8ki6Wd2S8yuIqOU9LcwXETc7MgY2KQvoRqt
	Dul7yuTFMx2sVi7cFWYibiBP7IxOnuFM2nDoelku4mz7cIBtIvNzui478Y+v1VoTqQ==
X-Received: by 2002:a05:6000:2906:b0:49d:7e8c:e8a2 with SMTP id ffacd0b85a97d-4e048983f12mr10518623f8f.33.1796918760312;
        Thu, 10 Dec 2026 08:06:00 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm14257149f8f.40.2026.12.10.08.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:05:59 -0800 (PST)
Date: Thu, 10 Dec 2026 16:05:57 +0000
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
Message-ID: <20261210160557.3ffb5001@pumpkin>
In-Reply-To: <20261210134202.1595683-2-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1tcuxas5se7rsbx97k7nr7a6moabnd6w
X-Rspam-User:
X-Rspamd-Queue-Id: 0E04820007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796918761-68252
X-HE-Meta: U2FsdGVkX1+j9ZNF12nm1A66KhD/X/cWI/mkxa1UA7N5/NhCMls8Cqkj3+qj59BI6ZGPs+lV2cDiWIYuMD0CBn2G4wZyj99hWoPr+dxU48LGt2utwYQYCBIzMbomo44t7xXG2RNnhY3c2bcPAdAoA87tMmRqA+b6qyF/a0sAPsLykKC1dSYexyQk/r8YcYHQE0m7UJF5LJU3/EOUcEDTGQZGJ98m7KMTw5fQhp7sXl7c2q2Mm3plXDeYG2t9s8j7homKQwBnSNz3aB/3nGJLkpcmJENG5gEewZh3R3xqnTmUbwIf0Tge/9iOEqE5VdFmuL0AckxJ2LVc+lOS9vpoAMKlyGxJdo+36RW8ICFDei0/114S+nr8wTn/q6Z4mKBlhc7iHVUJIauYJhkgyaQIC/Umg6JeOmmXFHEVwPyMOKd5JMP6M8OLf6eHf4vTbm6p+oAvkFFXDF7K3LYhAEbNc+9xc6zkMcJjIwOUgf2RTX16gqmUn8cwcsZS5Qe+IGGnR9Y7iuLEJoM0cbYoxFu3l7f/HDR2erhEe99HV+iC1giJqXA/LHs7zXKQynABr3PZ84ot9OQYuHUGiW96uTjRwqcIflAZS2NAy2Hh/gozqlLq3x3v9yZ2YkFQ1kTpF5CKCfIWclByZ3IAO3ooIq8fxpP7m+1AHYm8smGXiEN24753yGEN+1EwR5Xvx775NVION86u+FF05QY49lmMbWIedaKI53jCxGicNzPT75BuRaMLO1r9aGdNWPGdLLTORWYLgZFnIoS+x+hAcZP8d3oxpwNbE9L/4G/eYegXH3zaTMepdtE97GzrQ7Ubg4/XJ6mzMd7zr0zzCP8+8GPp0h/o6KlSVCl1VH4IXSJssgK6Lgx+a+EKayHUw7DUVLcSHrFlonzGnislAyW+bw3kg5xfQi3rSQzlXanjzdfXfmXkl1pihhQIsRq304MCWp7ZyPzM5Lrv6LEbQvPD659QCO1
 P/maiSa1
 F+ttnNEqRZAEO5EwUNVXyQWziiBkVR9rKKUUrnJbR6CNyoFIV/l2NiXH7sTXPcOfDo0rDQVb+SQpyrcVVE8bE6K8dT2tmm+pl2tJHnn8kxGmg2LQk0N2nYNCX1zygtUJigxjG1h6hVWct8pMt9K7anWPVSbNg0pw3zMEP+tO3chk5E51QE9FknE8XK2DaigDTc3y4mCaSOpcyAM+qm8MVRaFwJHpE9Iez9lQRhzJtZBjOiHqAgRopDD31hMzg2tRwH/gKjYtcd/nE1fi2LV8P6UlVJA7OVgMxH1P7DVdv+arB2iTqE7bCmJIGiv6Nfs4e8YQjWTagwatcrhE/qIhmoVeGp/H1KJWn9+nmo3JnfMQ99H/Y6ZxsG736KPCeH5bNerXZYvurB8CmNRr0AYUEoKT+g3d3XA0F40T1ixU8heSDJh6zDUWbbU2lbcNyFr50k2Hdw09NBt/4+X1BdYkLcM1HqgcV3gedNHwvhCaoe1VK+RXwtll/nrgEEviDAWHla4yf5k71E78znoGnSPSZHbKTv6ZNttR61BKYMn+ZXNe7wX9Pn7sNCAlp1WBGtAPfYWKcSnSUC6nM7fuT9yj4ayrVhlDIaq8L4thHu3rGhttvqUeskaTxq2Ajcv0S31u4oCeoDsVvZ8pLUt714Dv56t3JVMIRscH3Hc1iCdsEem1+DgOJX+ZPhp8iEHL3x01xuMbNaza3mfDOUgT/XOv1sxSA5L9J93wgszd+xB5d4dbiF57DOL//Nz50/zsacLzZW9JE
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
> +	 * meets these conditions.

That isn't really right. Maybe:
	 * lqarx/stqcx require an even/odd register pair with
	 * the least significant 64 bits in the odd register
	 * (on both BE and LE).
	 * So the hardware does the swap for you.
	 * Gcc's PTI mode allocates an even/odd pair but, on LE,
	 * with the low 64bits in the odd register.
	 * This is backwards (from the hardware point of view).
	 * Resolve by defining a union (that only ever exists
	 * as a pair of registers) that has the u64 fields swapped.

>    The field names in the below	\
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

I think you'll get better code if the above are done in C.
(The compiler should be able to pick the correct registers earlier.)
So in the 'PTI' union definition add (say):
	new_pti = {.high = new >> 64, .low = new }

Then 'tmp' doesn't need to be 'pti', not even adjacent registers.
Indeed reducing register pressure by using two cmp and two bne
instead of tmp may be overall faster.
I'm pretty sure you want the bne to be predicted not-taken.

> +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:\n"								\
> +	: [ret] "=&r" (ret.full),                               \
> +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \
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

Just:
	return (u128)ret.high << 64 | ret.low;
should work and may well generate better code.
(It is certainly smaller in the source file.)
I've had a feeling that 'hi << 64 | lo' can stay as two registers
rather than being converted to a 'register pair'.
In this case that might completely remove the register swap.

David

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


