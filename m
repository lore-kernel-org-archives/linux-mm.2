Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18A1A606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 20:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BenozmlQ
Received: by kanga.kvack.org (Postfix)
	id 6B11A6B05B4; Sat, 28 Nov 2026 15:15:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 662F76B05B5; Sat, 28 Nov 2026 15:15:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 529926B05B6; Sat, 28 Nov 2026 15:15:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 18E8B6B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:15:17 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 455B81A06B6
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:16 +0000 (UTC)
X-FDA: 85485632232.23.C8AC125
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8A28618000D
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BenozmlQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795896914;
	b=fFiBab8P5tkbDfQ4aIHYrB9OVsmCi7aFuV0EA7S32McQkKKDWOQepDhP3j2s27ACdIx3Kh
	wiZLBq8CZl8uR+mnAKSa76Oblrygdnszm19YXxN7Bc7egPcKDsGNEOGlqkuzz04dkAYMB+
	lyQ4Z2X9sCm9VV66VJrUR/DPL2LnegM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795896914;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=546fTMpOFKHKOWKvXfA3WKOIaJEN0a0HutfnG8Ky3cE=;
	b=Rh+DF8hFYgofT1J/MHCkMf0c5mOwnSlVXz5Y/cXj8s7DK8251QQzuEVxbPZPf/hqXJ//3Z
	uEQY6D03UDKI+Gz/IzN1BA2CtWfDWo78XFMHihT7ABmyGwe5gmn7hDoKho1bZkPz6TBcpL
	oz/LRR6bOv8/VCgImPQO8Jm/rI8rH4k=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BenozmlQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D73EB41657;
	Sat, 28 Nov 2026 20:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C190E1F000C1;
	Sat, 28 Nov 2026 20:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795896913;
	bh=546fTMpOFKHKOWKvXfA3WKOIaJEN0a0HutfnG8Ky3cE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BenozmlQ887DKR1ilYfqtVFLi2fgoVV4KjSDuv58wBiVcf2LaRUyEcZ5oDulYOSCB
	 O7k+wae/36KbNa3tfCp/o9IEBWCBkmZnJrjd8ORR+eUYvOkdX5VM/CEFgpCpwQuQ7+
	 bReE6ABxpy/tNTSOPKjOFbc/XPRd7kTORse5UNC6edJ3lLWVV7TjNjlJx02A/Ya+Qc
	 IPaRt4pV30TWPnPD+F000JMCSq25GGyKsZeZtpYZAmlqZx1uiph+6ErRBv5pEU+Y24
	 D+Bnsd5LT8p6L6LWu3Uv03HCVNM9jv5YzVUEpBXupg0hK38Ph1jsvl6qm3FCbm0CLL
	 ExTjknzhgdVcg==
Message-ID: <sashiko-outbox-239014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/10] x86/mm/pti: Drive kernel_cr3_loaded
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valentin Schneider" <vschneid@redhat.com>, linux-mm@kvack.org, x86@kernel.org
Cc: "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd
 Bergmann" <arnd@arndb.de>, "Frederic Weisbecker" <frederic@kernel.org>, "Paul
 E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ard Biesheuvel" <ardb@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "David S. Miller" <davem@davemloft.net>, "Neeraj
 Upadhyay" <neeraj.upadhyay@kernel.org>, "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh
 Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Mel
 Gorman" <mgorman@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>, "Rik van
 Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>, "Dan Carpenter" <dan.carpenter@linaro.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Clark
 Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>, "Yair
 Podemsky" <ypodemsk@redhat.com>, "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel
 Wagner" <dwagner@suse.de>, "Petr Tesarik" <ptesarik@suse.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Dan Beimborn" <Dan.Beimborn@qube-rt.com>, "Pak
 Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
In-Reply-To: <20261127201221.434876-10-vschneid@redhat.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <20261127201221.434876-10-vschneid@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 20:15:11 +0000
X-Stat-Signature: qmnab3ow9i9joeubze18rx8h4wruyy5q
X-Rspamd-Queue-Id: 8A28618000D
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795896914-249922
X-HE-Meta: U2FsdGVkX18mlvzxtG6zKp/LZv5J7juG9NtG932SQKZDKa34Y0551USpbn8LOZuO27Foksktk1lllA6FFmr2FpMI6gCKBcokb//Gd7L8Xu8SZCMU6UxQ2Sgx7UfJzLDHpV8GzlFdsFwKnrSXd2XT8QVsML44dDLNhRn5tlxOauIW2Wn+t2h2OjwyIjTW7tTv+RCogJ5WQPL0FG4RIEjrqQ7n6tz9fDmZycn8cjAxF7jIqjdgpZbuO4JI67x0L7R2LEM/TJetRtVztLlY7/5sl+4IEBCbDPo/dVbAibRD35GXihLuPMtESt9vKWuL9v+58gp5zwQ1XLm/HnduKXZ/M/giKyCu0BDkE2SsGqAf0O3RH3emGsVVU31tjQAEiieNo7GVIYk2CA5K5H5TPEioRREsUd9Hy6IHBcZLmwUNjXv7W0CXXbB7xyL3mcbDfWBf4I78oGzJxZ5RcjFepSsmz3deAaEQnDisUO27S36OKavB/XzPfqUizP/m90ey59cHBW7NsvPYAeT6e0nCaL312r+x5IpPs1tmGGSzCb//HVzu7pk3arTTpmhuENZFtXekLHtIXGh9er+JBJWUOStUY13wH/xKlOCPoCYhNSyt8WG+PSf3R359M9TadO4aoEEvUB6Z4zoHpBaadHfFa5SQyDvbanvX5sLS3nqGuCxdiVyB2MtaROkC8lA31SVck5OFBNIsYXwZiFJl7gGaLg2KhDx07dvONouRhQ2k61U7+HvjPPyv/A5sVZZ5F2gaurrfAjPxn2op5B2CwMuXAI//8/i+7q2jW0KrDAU8/V52izWq0LUSliSIk5osmyR7Xnbcqs3BNDTH0L/5JpaQdWZYtqp4dKppMLurNLb142zyHGYGvcEyh1L2GnAomUV3YShXx563znDUDJoVKle9tNMHllknu4oiLESGm857MOWucwWJZdg2yTkKXKRbj89J6AYSZ1dUZucVN6GXOEQAwkn
 Yt+iRtQk
 AYnKZI3bqblNO1Ni7yKi6WF6bA1zDpUUcMQhWMUq3Lb+VCZtEaphw30b1v8fKJQKSGWlCfRlwqYPj+XHXGrDGma30BZU/FSPMzo4x7UIGjDLZk7ebD7beaHgHaIupUdgJhHspXTeUMfkM5Ebiz9WLvGruttP5kRm2fQXfThh0AqxLkN+QOmrlwfP9ufS0xM55q4PTUg0vyUufabN6dcOA2g+4K3v9duuEeU7CbKu8hNmI7riuhRTGA/1sj8+fBE6jolujCyU+TcuVPXgVn8XHgaO8K63vnzeCIW1kqfEsvSK2tsB7sf+yKhdEOD5zWp+nRA8GN+EtFXaDL8h/kFQ7gSUFsUmYUlW185lQWejJJGGAyr5arBxFf8vujQob/70VtCawU2JW+jy9oLYBW9o9LN50akickoObYYxNCcJxUPHq8AJ/j4twtAHkAUWQHFBvY+mn0zjoJOOH82mTiM1whQyY/nGSfl0Y2JQTwE43cE3aNFw0yhH8b/6GyJ5/Xc56rDc7EE1pm101vHMTDkgOtLgzDXj61t3qOdTbyK5qcm0DyMaZG4us+uNH51h9cGH6sW+z60SdQTRpMFlk3Kx8V5RC5zcDYycKEX6WBIOJHIMy1PzTDTrHeIBNvGRGYvIsR9bkQv4MyLRxFMA/q7VmbMsagJdXYBDq8MbhDPh9xPKIo8r7UfjK+PY2Qe4muufM+bPYFgs2854HMiIoVj0uzt4gBHhWatkaNioBGfDTa4aAltOd5qmDEjlCGG09dz/bc+NhRzjYp+OAZgn+XbojrkCoOksMxYckEIa/htmksfXT/9RTnAO1wwq6lHbTDExeKSY30NfYFUifCxdrnMGyHfA84ElzKd7V6wF0p3BiQqC18jpkNdhtLVCWWfcjDAre2Jsp/Y3uQ+fjUfhIBzBRdTwDq/J2InYhF8rKBsV2txLq/SGS5b1+YdXF1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] x86/entry: runtime text poking of housekeeping_overridden
  crashes entry
- [Medium] x86/entry: NMI in CR3 exit window leaves kernel_cr3_loaded as
  IN_USER
- [Medium] x86/hw_breakpoint: missing within_cpu_entry() check for
  kernel_cr3_loaded
- [Medium] x86/entry: gating CR3 tracking on housekeeping_overridden
  without nohz_full
--

commit 084ab06088ad604a25eb3511c62e665e540e068d
Author: Valentin Schneider <vschneid@redhat.com>

x86/mm/pti: Drive kernel_cr3_loaded

This commit updates the per-CPU kernel_cr3_loaded variable around PTI CR3
switches in the x86 entry and exit paths when CONFIG_TRACK_CR3 is enabled.

> diff --git a/arch/x86/entry/calling.h b/arch/x86/entry/calling.h
> index 77e2d920a6407..e28e41a011394 100644
> --- a/arch/x86/entry/calling.h
> +++ b/arch/x86/entry/calling.h
[ ... ]
> @@ -170,9 +172,74 @@ For 32-bit we have the following conventions - kerne=
l is built with
>  	andq    $(~PTI_USER_PGTABLE_AND_PCID_MASK), \reg
>  .endm
> =20
> +.macro TRACK_CR3_KERNEL_ENTRY
> +#ifdef CONFIG_TRACK_CR3
> +	STATIC_BRANCH_FALSE_LIKELY housekeeping_overridden, .Lend_\@
> +	orl $KERNEL_CR3_IN_KERNEL, PER_CPU_VAR(kernel_cr3_loaded)
> +.Lend_\@:
> +#endif // CONFIG_TRACK_CR3
> +.endm

[Severity: Medium]
Does gating these entry and exit macros on housekeeping_overridden enable
per-transition updates to kernel_cr3_loaded even when NO_HZ_FULL is not
active?

housekeeping_init() and housekeeping_update() enable housekeeping_overridden
whenever any housekeeping flag is set, including HK_FLAG_DOMAIN and
HK_FLAG_MANAGED_IRQ from isolcpus=3D or isolated cpuset partitions.  Since
kernel_cr3_loaded only serves HK_TYPE_KERNEL_NOISE (nohz_full) CPUs, gating
it on a boot-time static key specific to HK_FLAG_KERNEL_NOISE (such as
tick_nohz_full_running) would avoid paying the entry/exit RMW and store cost
on every CPU when only domain or managed_irq isolation is used.

> +
> +.macro TRACK_CR3_KERNEL_EXIT
> +#ifdef CONFIG_TRACK_CR3
> +	STATIC_BRANCH_FALSE_LIKELY housekeeping_overridden, .Lend_\@
> +	movl $KERNEL_CR3_IN_USER, PER_CPU_VAR(kernel_cr3_loaded)
> +.Lend_\@:
> +#endif // CONFIG_TRACK_CR3
> +.endm
> +
> +.macro PARANOID_TRACK_CR3_KERNEL_ENTRY scratch_reg:req save_reg:req
> +#ifdef CONFIG_TRACK_CR3
> +	STATIC_BRANCH_FALSE_LIKELY housekeeping_overridden, .Lend_\@
> +
> +	/*
> +	 * Due to FSGSBASE hilarity, we don't have a viable GS to rely on to
> +	 * do a classic percpu access here.
> +	 * Instead, fetch the percpu address via the CEA.
> +	 */
> +	subq $10, %rsp
> +	sgdt (%rsp)
> +	movq 2(%rsp), \scratch_reg /* GDT address */
> +	addq $10, %rsp
> +
> +	/*
> +	 * We may have just interrupted another entry that has set
> +	 * $KERNEL_CR3_IN_KERNEL, but hasn't written to CR3 yet.
> +	 * Abuse \save_reg to remember that at exit and to leave
> +	 * @kernel_cr3_loaded as it was.
> +	 */
> +	testl $KERNEL_CR3_IN_KERNEL, CPU_ENTRY_AREA_kernel_cr3(\scratch_reg)
> +	jz .Ltrack_\@
> +	bts $X86_CR3_REENTRY_BIT, \save_reg
> +	jmp .Lend_restore_\@
> +.Ltrack_\@:
> +	movl $KERNEL_CR3_IN_KERNEL, CPU_ENTRY_AREA_kernel_cr3(\scratch_reg)
> +.Lend_restore_\@:
> +	/* CEA hackery done; restore @scratch_reg */
> +	mov \save_reg, \scratch_reg
> +	btr $X86_CR3_REENTRY_BIT, \scratch_reg
> +.Lend_\@:
> +#endif // CONFIG_TRACK_CR3
> +.endm
> +
> +.macro PARANOID_TRACK_CR3_KERNEL_EXIT save_reg:req
> +#ifdef CONFIG_TRACK_CR3
> +	STATIC_BRANCH_FALSE_LIKELY housekeeping_overridden, .Lend_\@
> +	/*
> +	 * If we entered with @kernel_cr3_loaded already written to, leave it
> +	 * as is.
> +	 */
> +	btr $X86_CR3_REENTRY_BIT, \save_reg
> +	jc .Lend_\@
> +	movl $KERNEL_CR3_IN_USER, PER_CPU_VAR(kernel_cr3_loaded)
> +.Lend_\@:
> +#endif // CONFIG_TRACK_CR3
> +.endm

[Severity: Medium]
Can placing a hardware data watchpoint on per_cpu(kernel_cr3_loaded, cpu)
cause infinite #DB recursion on the #DB IST stack?

Unlike PARANOID_TRACK_CR3_KERNEL_ENTRY, which writes through the
CPU_ENTRY_AREA alias, TRACK_CR3_KERNEL_ENTRY, TRACK_CR3_KERNEL_EXIT, and
PARANOID_TRACK_CR3_KERNEL_EXIT write directly to
PER_CPU_VAR(kernel_cr3_loaded).  Because within_cpu_entry() in
arch/x86/kernel/hw_breakpoint.c does not reject breakpoints on
per_cpu(kernel_cr3_loaded, cpu), exc_debug_kernel() restores DR7 before
returning to paranoid_exit -> PARANOID_RESTORE_CR3 ->
PARANOID_TRACK_CR3_KERNEL_EXIT while still on DB_stack, where writing
kernel_cr3_loaded immediately re-triggers #DB (and in entry_SYSCALL_64,
TRACK_CR3_KERNEL_ENTRY fires #DB while %rsp holds %cr3).

> +
>  .macro SWITCH_TO_KERNEL_CR3 scratch_reg:req
>  	ALTERNATIVE "jmp .Lend_\@", "", X86_FEATURE_PTI
>  	mov	%cr3, \scratch_reg
> +	TRACK_CR3_KERNEL_ENTRY
>  	ADJUST_KERNEL_CR3 \scratch_reg
>  	mov	\scratch_reg, %cr3
>  .Lend_\@:
> @@ -182,6 +249,7 @@ For 32-bit we have the following conventions - kernel=
 is built with
>  	PER_CPU_VAR(cpu_tlbstate + TLB_STATE_user_pcid_flush_mask)
> =20
>  .macro SWITCH_TO_USER_CR3 scratch_reg:req scratch_reg2:req
> +	TRACK_CR3_KERNEL_EXIT
>  	mov	%cr3, \scratch_reg
> =20
>  	ALTERNATIVE "jmp .Lwrcr3_\@", "", X86_FEATURE_PCID
> @@ -239,6 +307,7 @@ For 32-bit we have the following conventions - kernel=
 is built with
>  	bt	$PTI_USER_PGTABLE_BIT, \scratch_reg
>  	jnc	.Ldone_\@
> =20
> +	PARANOID_TRACK_CR3_KERNEL_ENTRY \scratch_reg \save_reg
>  	ADJUST_KERNEL_CR3 \scratch_reg
>  	movq	\scratch_reg, %cr3
> =20
> @@ -257,6 +326,8 @@ For 32-bit we have the following conventions - kernel=
 is built with
>  	bt	$PTI_USER_PGTABLE_BIT, \save_reg
>  	jnc	.Lend_\@
> =20
> +	PARANOID_TRACK_CR3_KERNEL_EXIT \save_reg
> +
>  	ALTERNATIVE "jmp .Lwrcr3_\@", "", X86_FEATURE_PCID

[Severity: Medium]
Can an NMI or paranoid exception arriving during the CR3 exit window run
its entire C handler with kernel_cr3_loaded set to KERNEL_CR3_IN_USER?

  SWITCH_TO_USER_CR3 (or PARANOID_RESTORE_CR3)
    TRACK_CR3_KERNEL_EXIT
      kernel_cr3_loaded =3D KERNEL_CR3_IN_USER
    <NMI before mov %cr3>
      paranoid_entry
        SAVE_AND_SWITCH_TO_KERNEL_CR3
          movq %cr3, \scratch_reg
          bt $PTI_USER_PGTABLE_BIT, \scratch_reg
          jnc .Ldone  <-- taken (%cr3 still has kernel CR3)
      exc_nmi()  <-- runs in kernel with kernel_cr3_loaded =3D=3D IN_USER

In both SWITCH_TO_USER_CR3 and PARANOID_RESTORE_CR3, kernel_cr3_loaded is
cleared to KERNEL_CR3_IN_USER before the PCID flush check and before the
final write to %cr3.  If an NMI or IST exception fires in that window,
%cr3 still has PTI_USER_PGTABLE_BIT clear, so SAVE_AND_SWITCH_TO_KERNEL_CR3
jumps to .Ldone without running PARANOID_TRACK_CR3_KERNEL_ENTRY.  Throughout
the handler, remote CPUs checking kernel_cr3_loaded will see the CPU as in
userspace and skip text-poke serialization IPIs while it executes kernel
code without a subsequent serializing CR3 write on paranoid_exit.

> diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
> index 156025ef81b75..90640c9e7f811 100644
> --- a/kernel/sched/isolation.c
> +++ b/kernel/sched/isolation.c
> @@ -19,7 +19,14 @@ enum hk_flags {
>  	HK_FLAG_KERNEL_NOISE	=3D BIT(HK_TYPE_KERNEL_NOISE),
>  };
> =20
> -DEFINE_STATIC_KEY_FALSE(housekeeping_overridden);
> +/*
> + * This key is accessed in early entry code to drive the CPU isolation I=
PI
> + * quiescing mechanism. This happens before a serializing instruction ha=
s been
> + * executed in the entry path. This is acceptable as a stale value will =
only be
> + * observed during transient CPU isolation states, and the updated value=
 will be
> + * acted upon at the next kernel exit.
> + */
> +DEFINE_STATIC_KEY_FALSE_ENTRY(housekeeping_overridden);
>  EXPORT_SYMBOL_GPL(housekeeping_overridden);

[Severity: High]
Can enabling housekeeping_overridden at runtime via housekeeping_update()
crash a CPU executing early entry/exit assembly when text poking places an
INT3 on the static branch?

When a system boots without nohz_full=3D or isolcpus=3D and an isolated cpu=
set
partition is later created at runtime, housekeeping_update() calls
static_branch_enable(&housekeeping_overridden):

kernel/sched/isolation.c:housekeeping_update() {
    ...
	if (!housekeeping.flags)
		static_branch_enable(&housekeeping_overridden);
    ...
}

On x86 SMP, static_branch_enable() patches each
STATIC_BRANCH_FALSE_LIKELY housekeeping_overridden site using an INT3
breakpoint and broadcasts a sync IPI.  Unlike #DB or #NMI, X86_TRAP_BP
(asm_exc_int3) uses DEFAULT_STACK and error_entry; if a CPU hits the INT3 at
CPL 0 inside SWITCH_TO_KERNEL_CR3 (where entry_SYSCALL_64 and
entry_SYSCALL_compat have just executed mov %cr3, %rsp and user page tables
are still loaded), SWITCH_TO_USER_CR3, or SAVE_AND_SWITCH_TO_KERNEL_CR3, the
CPU takes #BP with user CR3, user GSBASE, or %rsp holding %cr3, immediately
double-faulting.  In addition, if PARANOID_TRACK_CR3_KERNEL_ENTRY runs after
its jump is patched (setting X86_CR3_REENTRY_BIT in save_reg because
kernel_cr3_loaded was initialized to 1 at boot) while
PARANOID_TRACK_CR3_KERNEL_EXIT still takes its unpatched jump to .Lend,
btr $X86_CR3_REENTRY_BIT, \save_reg is skipped and PARANOID_RESTORE_CR3
writes reserved bit 60 into %cr3, raising #GP(0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127201221.4348=
76-1-vschneid@redhat.com?part=3D9

