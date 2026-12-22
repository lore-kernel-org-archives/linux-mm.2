Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9750A606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 07:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B90IVoiz
Received: by kanga.kvack.org (Postfix)
	id ABA1E6B05B2; Tue, 22 Dec 2026 02:06:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A438C6B05B3; Tue, 22 Dec 2026 02:06:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90B316B05B4; Tue, 22 Dec 2026 02:06:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 65D366B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:06:27 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C38C4140214
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:06:26 +0000 (UTC)
X-FDA: 85570735572.01.4A0E268
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 253AF180010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:06:24 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B90IVoiz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797923185;
	b=Py4hSm8FCTsJO916T9B4m7pD4Znefaw2K1PvC/8uqG0IWa4P9nPtM0imIlL2Y1qR5K4umL
	r1Cui1+JFHbDiZWu1Os1JtVDxCms/+ctM4etHdUw6EYrYfPR35q4p9dWT75degUfFwi4KL
	ZpDZa//7odDjkt0TxXoWCGy2PYxXFrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797923185;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Lz9u0KjGi/z0SsrtsJhpQgBEDtCcVsL+l2UtBEmPm8=;
	b=c9NCW6yE+FN5yTD/3g3AYqDRxPkwgB9n7OfZyVUN6ENUugb+i8gbuBS/fbk2e+F6udVHJr
	mlJdpsMBw+sjv6BMQwdaOVrTTzX0UPBmnq+3YjEVCDkl6sF+uR2e8Q3ezvBrXHQ14paGbU
	zgxmZ5+dHFdMR8E29LfKbpmF8YyFo7A=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B90IVoiz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 82CA5600F2;
	Tue, 22 Dec 2026 07:06:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A238E1F000D9;
	Tue, 22 Dec 2026 07:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797923184;
	bh=+Lz9u0KjGi/z0SsrtsJhpQgBEDtCcVsL+l2UtBEmPm8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=B90IVoizAhq6SBxxAnb3Hb1dYTHq52NKTwbHkCTmJdp9ArLBsBVVJ/8xDBvAet7m9
	 27o5OxfDWM4FCLAnYyUJ8mxl1cxuOpS6TesJZwbSalalQHu7J3oOONVX59r8BxfRJE
	 TpTvTF3BUroKeGp8Ozi/ZQfhuvsNGJyN9XwqKhkkuPpGkPWiqvMKYHjN21Mm+S3Jif
	 100Vhl2uiOAfyBux9vGupYF0fz6vdlw6XwfBZCc7QroVh3O1QJQLwJ2fzflXgpGBU8
	 NMpbHJ5ogaaT213+EQIg+u/JJI1pu+fUI+QIY0j+AZnDXG5XPZRW9jJ3MUedZW8xI3
	 +1XTF2Xmx34iw==
Message-ID: <sashiko-outbox-283913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: Add support for Syscall User Dispatch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jinjie Ruan" <ruanjinjie@huawei.com>, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, kees@kernel.org, shuah@kernel.org, maz@kernel.org, thomas.weissschuh@linutronix.de, ebiggers@kernel.org, tglx@kernel.org, kmal@cock.li, yeoreum.yun@arm.com, linusw@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261221070607.1793569-2-ruanjinjie@huawei.com>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <20261221070607.1793569-2-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 07:06:23 +0000
X-Rspamd-Queue-Id: 253AF180010
X-Stat-Signature: b1t1z8wmwn7wmrrhynw6rhonmwj3mphn
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797923184-402777
X-HE-Meta: U2FsdGVkX18ADfSCmX6ddc+eBw1Ksd6yakUctbtCCO6M6PAkQG7mKmobM9CJ/q82eaGEsoizDfiQJp2PTYLkqEhx5/8+gc4+nescIOnxFT434koQaykyuwxWIWHw9slu8tgs/LbWuAiVladaOXXltASETyDGSnm7o5Yw85octj4DjZSHAHYAgBCo7PL8BVq4lWCdMULNQ/JtjFM2rC50eBwht7oiE9qOlLgilUJHE6ewTrdcNaE0G+hBrPPAN74qXDnLYToy9gpJCAxXm9udyZo+bkT7TBvmxm0YS6NyJLvEXVHHCxmbpzyVI6Rvf9SK3TGXGbyQO44inANL+bUJ5ZzcsSptLkwDbqHAbB+U80Eoc5j3HDHWCC3JaE39RZ+zWEvPF2VnPWIlomjQCFgqQ+ChhpUfXkekHC6hATAwMlDQqSWX/kPIfZVh+jhrm0HI36bpys64Lx/3O+xEBdUI11g4FiJDV3F4BuOPM9MhulVePvDLJB29OeEnJKs8yKixq4Kgp+KLjT3F4DJgyRgMneJ0/rCZLft7Bcx2sH7uSrUy5c44o+ecWzsd3ZQrXF2E2FsWQiKN/oMhZchSJVIrOi0NfavIbY97INyyD7yjZDuefHx7ln194MG90pAa4XmG7RLK47gB4VklnR4u8Iqy5OrDxd6msH1Fcx8Pz4ZikQ3qquGs+71tFdA63iHSxveBFN+lq0liaNIcgKikoLn7plFNrcu1dDbPg8bt/v4QAg3nkPwlBWkW6O4ErQq6fqqpMoEpWJ/gfZsfDxDaelX5Phqtez+h3NY+7O4IjWCIHVSUZyYwcpNQRrHxcOdG0hWuop05Nos0qJ0vKsy0UnxUD9fVsWPmHcNQnRLVI3uOcbYJzB02BjZ/cu6N8zoPTVY8tvejEyVK64wfNKdr8vl33m4ieL2TKW6qm/9roBA672nzDwsUzqp2W4r4G2PFsgX98732jOrthJUAJqHITnb
 UpIbAUeA
 jhmV7uP4R/cUyizwO41/d8KJBsgcAYH3Fd2AeGphf/9ttYjH4xZyiRhFNQvuahLYZ+WR291fGWlyuSc1xGswvKXxV1TCStZ5H+BqDrmIW4oNlU+9JZ/ASW3l0UvMk2qOMnZhZ1r/ISm61jSmIigyWVSNm5cN9OyJbBhB0pRFxXe4frZHRJ9ddBymSeafjdq44vcwH7nU5QZUWUlNHQ5qOYnDyhqJYrprqWJQw/qBH5Vo4RJfpMkcmUg4ofcDfi4/c21fb97PmbnnFY+aH6RSsWJ2fWFhVh5PodHihPDXu55NGevryl2vfmXPyJCbPbDAcGldUAIcduw2I9sbEwrIXCErnvfNOE3SohuYq23xOJ7YX+7RFiuDyga4vvLI3pvTWFc2J1LxesEJk1n2TfZXaREHTcMY7GAA3cc1uFIGch+lowvVq8P16CfXmBvbQbbm5DXmOBNffo3fDwKqziek9/hxAkuFlb4d/U0RLnINztZetA0QDYhE8rsEOPFBQ6ek21nvvPm7rnbiAPV9pc+Kcw7RnNCbuybBfQgW9Ms36CPt5NFM9q+09f19M/uY2V2iyjtf46CejXGQLlv+57SGY2D2t9817q7SaS0toxhrCA+MTvDG68t1cybDMvcOMvey6687ZA7q8rfb2f8lgY5xHS8BaxPSZ8thuKbgsrM2zo1ao9hnHu0N+pEB8OnK0HpuC+j70VQASJISjoHKn3YhnCWFD7493yhqX9cRPx1VVnR5nNvb72zCmBdrK4Sw1gW3o/IKIxwgWwcRYw9k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: Syscall User Dispatch Kconfig unmet and syscall entry
  unwired
- [Medium] arm64: data race on vdso/sigpage in
  arch_syscall_is_vdso_sigreturn()
- [Medium] arm64: SUD untagged_addr() breaks MTE tag checks on selector
- [Low] arm64: stale or NULL vdso/sigpage in
  arch_syscall_is_vdso_sigreturn()
--

commit 4db315b9301cee5da72b4a1a843299f5b388aa1d
Author: Jinjie Ruan <ruanjinjie@huawei.com>

arm64: Add support for Syscall User Dispatch

This commit selects ARCH_SUPPORTS_SYSCALL_USER_DISPATCH on arm64 and
implements arch_syscall_is_vdso_sigreturn() using a new
VDSO_sigreturn_landing_pad symbol for native tasks and the sigpage range
for compat tasks.

> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index 9b08b2457a555..30129a47f77d0 100644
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

[Severity: High]
Can CONFIG_SYSCALL_USER_DISPATCH ever be enabled on arm64 with this change?

In arch/Kconfig, SYSCALL_USER_DISPATCH depends on GENERIC_ENTRY as well as
ARCH_SUPPORTS_SYSCALL_USER_DISPATCH, while arm64 only selects
GENERIC_IRQ_ENTRY.  kernel/entry/syscall_user_dispatch.c is therefore never
built and prctl(PR_SET_SYSCALL_USER_DISPATCH) always returns -EINVAL.

Even with the Kconfig dependency met, arm64's syscall path in
el0_svc_common() and syscall_trace_enter()/syscall_trace_exit() does not
use generic syscall entry and never calls syscall_user_dispatch() or
syscall_user_dispatch_clear_on_dispatch().

[Severity: Medium]
Does enabling SUD on arm64 break MTE tag checking on the selector pointer?

syscall_user_dispatch() reads the selector with untagged_addr():

kernel/entry/syscall_user_dispatch.c:syscall_user_dispatch() {
	...
	if (likely(sd->selector)) {
		if (unlikely(get_user(state, untagged_addr(sd->selector)))) {
			force_exit_sig(SIGSEGV);
			return true;
		}
	...
}

On arm64, untagged_addr() zeroes the MTE logical tag in bits 59:56 before
ldtrb runs, whereas access_ok() only untags for the range check and
__get_user_error() preserves the tag.

Under MTE synchronous or asymmetric mode, a non-zero-tagged PROT_MTE
selector therefore hits a tag check fault in get_user() and kills the
thread via SIGSEGV.  Conversely, a mismatched non-zero tag pointing to a
tag-0 PROT_MTE granule silently bypasses tag checking.

[ ... ]

> diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
> index 50596dab23f99..315f86fc902e2 100644
> --- a/arch/arm64/kernel/vdso.c
> +++ b/arch/arm64/kernel/vdso.c
> @@ -342,3 +342,19 @@ int arch_setup_additional_pages(struct linux_binprm =
*bprm, int uses_interp)
> =20
>  	return ret;
>  }
> +
> +bool arch_syscall_is_vdso_sigreturn(struct pt_regs *regs)
> +{
> +	unsigned long landing_pad;
> +
> +#ifdef CONFIG_COMPAT
> +	if (is_compat_task()) {
> +		unsigned long sigpage =3D (unsigned long)current->mm->context.sigpage;
> +
> +		return regs->pc >=3D sigpage && regs->pc < (sigpage + PAGE_SIZE);
> +	}
> +#endif
> +	landing_pad =3D (unsigned long)VDSO_SYMBOL(current->mm->context.vdso, s=
igreturn_landing_pad);
> +
> +	return regs->pc =3D=3D landing_pad;
> +}

[Severity: Medium]
Is there a data race on current->mm->context.sigpage and
current->mm->context.vdso when another thread calls mremap()?

vdso_mremap() and aarch32_sigpage_mremap() update those fields with plain
stores under mmap_write_lock(mm), while arch_syscall_is_vdso_sigreturn()
reads them locklessly without READ_ONCE().

In the compat path, sigpage is compared twice, so the compiler can reload
it between the two comparisons when a sibling thread moves [sigpage] from
A to a higher address B (with A <=3D regs->pc < B + PAGE_SIZE):

CPU0                                CPU1
arch_syscall_is_vdso_sigreturn()
  load sigpage (=3D A)
  regs->pc >=3D A  (true)
                                    mremap([sigpage])
                                      aarch32_sigpage_mremap()
                                        mm->context.sigpage =3D B
  reload sigpage (=3D B)
  regs->pc < B + PAGE_SIZE (true)   <-- false match, bypasses SUD

Pairing WRITE_ONCE() in vdso_mremap() and aarch32_sigpage_mremap() with
READ_ONCE() here (and using regs->pc - sigpage < PAGE_SIZE) would avoid
both the data race and the reload tearing.

[Severity: Low]
What happens here if userspace unmaps [vdso] or [sigpage]?

Neither aarch64_vdso_map nor aarch32_vdso_maps[AA32_MAP_SIGPAGE] has a
.close callback, so with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dn (the default),
munmap() leaves stale addresses in mm->context.vdso and sigpage.  New code
mapped at that reclaimed address is then falsely exempted from SUD.

If .close hooks clear those pointers to NULL on unmap, this function also
needs NULL checks so sigpage =3D=3D 0 does not match [0, PAGE_SIZE) and
vdso =3D=3D NULL does not match vdso_offset_sigreturn_landing_pad in page 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221070607.1793=
569-1-ruanjinjie@huawei.com?part=3D1

