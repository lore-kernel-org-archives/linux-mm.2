Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F5C5606A335
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u7KK9onc
Received: by kanga.kvack.org (Postfix)
	id E43BC6B05B2; Mon, 21 Dec 2026 05:51:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF3EB6B05B3; Mon, 21 Dec 2026 05:51:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE2956B05B8; Mon, 21 Dec 2026 05:51:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A549D6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:51:48 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 24AE181466
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:51:48 +0000 (UTC)
X-FDA: 85567674696.11.A75EA6D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1227B180010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:51:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=u7KK9onc;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797850306;
	b=RyCvIccJfY0P5ogIXMyZgW8+82EOj3CDZKLccmEwOkThWzOq25AGf52Ywn1HQRbdqEGNYf
	HUirBdqS9Z4lZMg2PSpFP/90SlZZyqpf6/rzT6i4I2fAomq+1zh4EVcYM2RZkgNO7gNukJ
	kDxKSgMrPeQT0EkCTdtOT6CgLN6dc2s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797850306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6qrVFer3vdS+PX2lHh4yvbgGAIB8nbZXRK7/78nZLk0=;
	b=IcQVBlJAxJ6wlyRQXYCEyikpL5Mmf9iVDr7+R/ubVyt0c15GwiuQW5ToU6Ka+negfUPkHO
	iZV6WTATI+hsOhUsGMUbaGGk7EKGdWyDyvFkEzPQ7Goa0s4UcpW2nD1pM4/aZnlIniWGzd
	J9MjAM/pRM5gozZJxs6vl6dPTCGIh6I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=u7KK9onc;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 379931576;
	Mon, 21 Dec 2026 02:51:42 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C81883F85F;
	Mon, 21 Dec 2026 02:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797850304; bh=NA9HvGq9+fyLlu+YVr3xUTGBg5gNl60eFl0+i8xE8z8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=u7KK9oncFQDD4FK7wVuvz9bYyS9Hdm8kpsxnlbvadK7LzzbNj0zQTfwjLD6/7rldA
	 ZeSf4EMfE71HloWjWceDWLbaXN4tpRopmCwt3rN7zsJvrIFdtXq4Ms3gvUn7EgKWpF
	 3ttEJYx3wPLGSt1FZuh1cHH0BOZDeSjjmtfF+r1k=
Date: Mon, 21 Dec 2026 10:51:40 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	kees@kernel.org, shuah@kernel.org, maz@kernel.org,
	thomas.weissschuh@linutronix.de, ebiggers@kernel.org,
	tglx@kernel.org, kmal@cock.li, yeoreum.yun@arm.com,
	linusw@kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aykEvEICbfwhYOU0@e129823.arm.com>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <20261221070607.1793569-2-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221070607.1793569-2-ruanjinjie@huawei.com>
X-Stat-Signature: 5kbxedsdr4zpthzzzgwnz5kefnc1xwcb
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1227B180010
X-HE-Tag: 1797850305-221216
X-HE-Meta: U2FsdGVkX18J4AXMR6oQgXFbPO3FRCecQVkrYxN3VUV1sjupXmb1rU5q8/05UkpWETjEVtJmpgheS9s0j/rzrJVFrXtx6Qc9Yzs9G3RJIN6+3ASG4L2m2edwdOfsRCe8wur3nRgmGzvt3odrgyCJp16P9WfGFZJkRd9zhwtiiyaUTf8ReQxCxj6i6vPmEXmSEd81Tltb9L6CP5OcW4wkiioPE+Lx9Zm/B4TraeJu4qTbHXH3sdP/hslTcz31umtLUaXrbzX7HKmgs7iBcIfEy5At1NBFgqDAfDW2tBCgennqwUu+TGaT1n2mF4qyN4NYlsaBE5ZeH0iYZxCoWoZTO1PEGXBLvzFgYuUJu67yXwwuODxz3hUYxqY9Wdnamak42uQpbeG/+chkH1kQbpg4hHOcUimggafujobYEIN6m90TPKAoUs7g3/ejqcjiUVIHU4ug9tFiUcHZW7rg8fbJwpr6YxlTe4RDKCL5JUIttBKDpWR2mr6nmsTwc2vZr7agGcJuNDUsPDQYzDDb4ZZv8r+/bmtC6XfH2hBexCJOSVP5aHVOC8BOSWIO7cjMq0ryblXoEb17ItXVLSHkiYdD/cZnPe/5czlzgio9U6OHO6ff6R/UWHwv4XX6MhwUXhwp7ll1egwMpNxwT/4c4S6hJme6uLmYJxP9VjKk3OZ6fH1uykCl96oQbwlW4q8zhvnw1gLNEQjGLvWN/efxCIEfwPEWhEeHx9FMHEBYskcEQD7FCtNLr4I28i5OiU6hSfnIeVJAdceLmqegxhpR0RKHn/1FB12mGJC2/IEtx7G0hBcqRg+MZiuSWu4JPyihmGlnOLpgv8819W1oC9463Ttc6bZQC3xJ9ykNKXZJ2WMtwGnAS25d+jQ+i/umz2MPfYVaTKpHVW0LiAlNmPmEG0CbRbHzkJu4glZjo97J5CCnEjfHAwvoLTd/4lW2N2XKcltFIC9euBIdeUuFKxWX2Ko
 fsaAJYsm
 i5GFBVmZhkt4scMVaCv+EBMpxFLnZBI158mFFRQg5Op1JBzEDH0dRwQO/BHyA/HgUKIv4bvj0THkTgwdCDsYhuWkDJAjKQNdVW7dLLN+CuNuIlytaYG7hPwUyv1dbDwKWoCMUTcCEu/FKyIiBl/1E1TRnwzuMhmQQW1ih34/tNV6eNCU++Lj+g55EVoOMGPHHkPcyXxUetmBH2pWLcgDdU/rIE6mQ3XD4mzfvLvR1SnvorvNU19BzShGVu24DhSwIuwGTVCOFaNM276DL+/l4Cf9oI9qe/JAPXQ1jOkRIzcYyHPOD6qHUfaVxQ/nCYLamvq1adyaQABUGESDUqXMB2KIHR5LCf4gnPDCdfT4nkI0Nv+7Go9nlu56cjNucg1x6FqlDUA15v5s1kbrTwpvt+9e3Lj62ETyK2HLHNvwY4QB/JqkZdveSkSRsGFC4QDW+mgn/EUqUWclHiS9QLoo5w1yksrZOLYGLur+M73UVPreh5mh+hP+3bVZ/i+GRMhd0rAH7zoAU4lewHtiFE/ck2846L9Zc/u6o0gDCUJZoEePjjMb4gU5bvpXmoaHxQR6zdIox
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM.

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Mon, Dec 21, 2026 at 03:06:06PM +0800, Jinjie Ruan wrote:
> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> userspace-specified address range to a signal handler. Returning from
> a signal while SUD is active executes a syscall from the signal
> trampoline, which SUD must not intercept: with a locked selector this
> recurses infinitely into the signal handler. arm64 therefore needs an
> implementation of arch_syscall_is_vdso_sigreturn() that excludes these
> sigreturn syscalls from dispatch.
> 
> For native 64-bit tasks, match the current PC against the 'svc #0'
> instruction in the vDSO sigreturn trampoline and expose its address
> through the VDSO_sigreturn_landing_pad symbol. For COMPAT tasks, match
> any PC in the dedicated sigpage range, since compat signal handlers
> return through that page rather than the vDSO.
> 
> Select ARCH_SUPPORTS_SYSCALL_USER_DISPATCH to enable SUD on arm64.
> 
> Suggested-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> Suggested-by: Kevin Brodsky <kevin.brodsky@arm.com>
> Suggested-by: kemal <kmal@cock.li>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> ---
>  arch/arm64/Kconfig                 |  1 +
>  arch/arm64/include/asm/elf.h       |  1 +
>  arch/arm64/kernel/vdso.c           | 16 ++++++++++++++++
>  arch/arm64/kernel/vdso/sigreturn.S |  1 +
>  arch/arm64/kernel/vdso/vdso.lds.S  |  1 +
>  5 files changed, 20 insertions(+)
> 
> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index 860d8ae035de..9d8c699ba34f 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -87,6 +87,7 @@ config ARM64
>  	select ARCH_SUPPORTS_SCHED_SMT
>  	select ARCH_SUPPORTS_SCHED_CLUSTER
>  	select ARCH_SUPPORTS_SCHED_MC
> +	select ARCH_SUPPORTS_SYSCALL_USER_DISPATCH
>  	select ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
>  	select ARCH_WANT_COMPAT_IPC_PARSE_VERSION if COMPAT
>  	select ARCH_WANT_DEFAULT_BPF_JIT
> diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
> index 5a0bd3d38b1a..a9a9a32f584b 100644
> --- a/arch/arm64/include/asm/elf.h
> +++ b/arch/arm64/include/asm/elf.h
> @@ -281,6 +281,7 @@ static inline int arch_check_elf(void *ehdr, bool has_interp,
>  	return 0;
>  }
>  
> +extern bool arch_syscall_is_vdso_sigreturn(struct pt_regs *regs);
>  #endif /* !__ASSEMBLER__ */
>  
>  #endif
> diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
> index 50596dab23f9..315f86fc902e 100644
> --- a/arch/arm64/kernel/vdso.c
> +++ b/arch/arm64/kernel/vdso.c
> @@ -342,3 +342,19 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
>  
>  	return ret;
>  }
> +
> +bool arch_syscall_is_vdso_sigreturn(struct pt_regs *regs)
> +{
> +	unsigned long landing_pad;
> +
> +#ifdef CONFIG_COMPAT
> +	if (is_compat_task()) {
> +		unsigned long sigpage = (unsigned long)current->mm->context.sigpage;
> +
> +		return regs->pc >= sigpage && regs->pc < (sigpage + PAGE_SIZE);
> +	}
> +#endif
> +	landing_pad = (unsigned long)VDSO_SYMBOL(current->mm->context.vdso, sigreturn_landing_pad);
> +
> +	return regs->pc == landing_pad;
> +}
> diff --git a/arch/arm64/kernel/vdso/sigreturn.S b/arch/arm64/kernel/vdso/sigreturn.S
> index 0e18729abc3b..8d2d413ff45e 100644
> --- a/arch/arm64/kernel/vdso/sigreturn.S
> +++ b/arch/arm64/kernel/vdso/sigreturn.S
> @@ -73,6 +73,7 @@ SYM_CODE_START(__kernel_rt_sigreturn)
>  	mov	x8, #__NR_rt_sigreturn
>  //	PLEASE DO NOT MODIFY
>  	svc	#0
> +	SYM_INNER_LABEL(__sigreturn_landing_pad, SYM_L_GLOBAL)
>  //	PLEASE DO NOT MODIFY
>  //	.cfi_endproc
>  SYM_CODE_END(__kernel_rt_sigreturn)
> diff --git a/arch/arm64/kernel/vdso/vdso.lds.S b/arch/arm64/kernel/vdso/vdso.lds.S
> index 6334ca0a7673..9b10c07fbf13 100644
> --- a/arch/arm64/kernel/vdso/vdso.lds.S
> +++ b/arch/arm64/kernel/vdso/vdso.lds.S
> @@ -111,3 +111,4 @@ VERSION
>   * Make the sigreturn code visible to the kernel.
>   */
>  VDSO_sigtramp		= __kernel_rt_sigreturn;
> +VDSO_sigreturn_landing_pad	= __sigreturn_landing_pad;
> -- 
> 2.34.1
> 

-- 
Sincerely,
Yeoreum Yun

