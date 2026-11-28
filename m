Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47EDF606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 20:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/7xONMT
Received: by kanga.kvack.org (Postfix)
	id 4680F6B05B3; Sat, 28 Nov 2026 15:15:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43EA06B05B4; Sat, 28 Nov 2026 15:15:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3547D6B05B5; Sat, 28 Nov 2026 15:15:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C9A376B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:15:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D1617A83BE
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:13 +0000 (UTC)
X-FDA: 85485632106.16.14E6865
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1A3CCA0017
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:11 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="h/7xONMT";
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795896912;
	b=oroPJXs7SA/0u6vDIZqF9ud7hAQkACYBBYi9XOt8ieVjP3CyGbu8h8ycrJmDB6WSPRA3b9
	+0upeJ9d+ydmBXz1Q1yide4c2D7u0caGMuZ/6Ik0CNj3eoufhHTVmDza/PItb8YrStPZnT
	0vcGR2SLQ4Kdi4Bsv5W5Kk32TUCSvLY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795896912;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r44yO/b9ku+6k2i+UoioyKqHIt5U0UIXmG80Kzwt60k=;
	b=2ejZ4l2/E15XHnHZo467ta63wJXqhSoE8VWk1/xy7a5dg/t+EfvvGb7dT/LHvr50QE4t0p
	pG9HOzgoG5eU49rHbaFCW0CuS6lInWMKD7Kup5HF4D2bW2u1Cu8uQ408jSCO/ijqoePIXN
	Ox/qtrHVVdl4r7Oa+6sdqaPXZgt8csw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="h/7xONMT";
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6967143B00;
	Sat, 28 Nov 2026 20:15:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C27A1F00893;
	Sat, 28 Nov 2026 20:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795896911;
	bh=r44yO/b9ku+6k2i+UoioyKqHIt5U0UIXmG80Kzwt60k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h/7xONMTr3H6gSvmRJWYXKvQuvQbsO5/s4zkBSXCh2wodK9TAdJzUms9LelTJoXTe
	 n+xntzNnaD/juhGK8T5Tq8mXwPrvDFcwB2KCwNZOpYbckCo7XUyBCLhOvP86JH8K/l
	 6n/23CZi/1Exjx0lclYkRqIN6NTCkPPb1RzFef9B+Zt9WXax4GuuTzggR9ST3E+Ivs
	 f/4vIwl81f788Y5GOxRhx9wWXKaxLgoyv5yHwYOFYOb/cwcpAqyB59LmeUI3ZMMvzt
	 STBWkGDNvnNbL6/50sMaWZv80IJjsxpFO0JN7hgHs86DWHVA7N0yBataZqM7/mkMAv
	 UIF69KI30jFkA==
Message-ID: <sashiko-outbox-239013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/10] x86/mm/pti: Introduce kernel_cr3_loaded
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
In-Reply-To: <20261127201221.434876-9-vschneid@redhat.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <20261127201221.434876-9-vschneid@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 20:15:08 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 1A3CCA0017
X-Rspam-User:
X-Stat-Signature: bqwed89todrybomrkt3bex44u8qshdgw
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795896911-374403
X-HE-Meta: U2FsdGVkX19H3hlJ0wRhNsLVsYdnM8t2TxAQNkKoTpesEGqnQqwOkml4EaTQhTt7S/KhqwJL0XaUfdh1tTJqOI6qSQoDpbn6mkwheqdY6MD1U7OPFpJWXgFYGyOWIMMC+TIL0VC3duWO13Xx4m9eDYmZ8nkKEZf9lXPymIdWH4ebsMPfb5tMHAIKjJ/So/bX9SHhm/LCEIXbi9ujpftUAeYu0tIZtGVBSWGzQaSiFhscYQgjXFEckIQP1h+tKTqGaDyOIQiEGP7l5t6Eu6ZDdVpGtnPv+jzfHeu1/D+Vh0XG1AfzucfdcAsamF5cb/PrUqomsTYsLs6Jeobqm37MBjadr37qWsSu5MIRjPvlY0ZuTaHl/h2wUj3BaQbCczz8eQ8bKLn8dUIXxRw+oFpezYJ5r5s11wLq/Cc9+0SDXqYBkK6bfY19esby75R7f7zgxZyKWQkVnacKuHBuLsV0ONkswO9aN47WVlu9xQR4xFEGVHT7fpgXhigzZjDWMrHfc5RVtKLH7Ageg5hCcWJf06trveLfQV8lJ+M+MBGzV5cQvFxXmi5FcMAWjBM7fWavhlqXPQi1RrW4crSVLK/l04i94L8LyD57MOzM2YW5C595TN1nXw/Q11MBBiXP4pnf5t7j84rBXLReCyBwWrrKIaZ3Kmoz7DV/u1kKmF/PaIOM1wzQ7Z+j2IxkrKdKnqHGjx28bY5ReT6v4dDgFwHMKrkZrYQVZQ0mdUW5wUR7l5IHv+9cfNCUde1A/LRuSX1yn7zHxCyDr5XhajU3dX0kqULIqc2K8HjrHP9Ky5oOF3QON58WV81Ks0i9KbQOckK1Yd3HhAjcb/2eFOmuoaYfOp/Fr19zPeKBtaQ0q5Ont9jqYQ49JQpdH7Q05JDvsch6BAM0QGqMESVFbYPypo7ah8dqTbLaH0w2GuH+xkFj7s+cBKBhIpTVewlOaTDRcs0oOuXjTXckZ89tOahNOh6
 BhkpI55r
 ErlUhjM1h6/KnKUDXe1uWwnskPE2E1zYNdOfj5ss8KW4DWpxCI5CCC6PWviMYpzEgS4bdRUU5Zejss5LhhpsncPw4Tfeb7Ya4nT5Uj3Bs/vkPXpQh4FuPux5T2n4QNNmHnf8IEfIlgWjnyL23s0AbyZdwuX/r1kl9oJ+bp2dDP8gPUeiENwfAfrZm5ZDNbYOwYjyr4sbV9j6aFOd6txHgvtgjPEBomnIAMQ+ByoLwcbDdS92S0+opHoTY9AkwikhMR57GU49snEJEp819tSK6zfSlgz6SsuaJVUbf41eDdtkxG3X2xnA/xcoMNRUDXRD1MIAFQxOT/EYHdaYL58i6uMrfA+z1Y5TjIbk6unS3tFoJALqhsiL5BzUsLTfg014Laoyzu0hAYnwwLuXXK8Ij53BxxPvtItmI2MFa2QL+EH16Z/qgSCqlBxgN5d1Hm04eUQqhcLmA0sBUNXz/ATLXRbiMjBSG4tLJ1hHeh1QHsfjHMlD/7O4GUhsOhH0adaFf1DAPbdsXIeCmKZUbCEs7rIMQvC23pNFc6gelMo2yhMwsDbVkaHo7BCaEqlCJovHPULoTPYvD4/S4eEzGru+90xAHw+H0ej8ZKVW98J6KJ51Gc2f4Z9MR/ZuSIYwAeMRhwoZ1oVEQENLRHQl1WjoStTQvINXqTTmBKZ/bFFW/9tK1VOdGFePQbpw5y39kgnl8TJTvuKREMNYyxzh0dfdV6QsABtyMBbqArNvESnTGptf/L0ELniaJh0E8DfOGYS5CSVswzKUr8Po9FnMK7gHWESxWp+QZFv4r2CRJmv1CA9P87CEPEd0ROSjfrK1PS0TV8fQf98CTJeuKY5Bz4tqtoUJfyQuw/fGVnSLHE1b9keUNSTPbV3/Vuyvpapz3Ajt3kSmTNsABgJpx0Qx3ixh5zZlFYqeGI1qr9ZyjUQUF3hg/6jIcOLQDzztBnQ==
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
- [High] x86/mm/pti: 4-byte kernel_cr3_loaded leaks adjacent per-CPU
  data to PTI tables
--

commit b76db130a4c2a9e321887010d2e7a62358550f8a
Author: Valentin Schneider <vschneid@redhat.com>

x86/mm/pti: Introduce kernel_cr3_loaded

This commit adds a page-aligned per-CPU variable, kernel_cr3_loaded, and
maps it into the cpu_entry_area and the user-visible PTI page tables so
later patches can track whether a CPU is using the kernel or user CR3.

> diff --git a/arch/x86/mm/pti.c b/arch/x86/mm/pti.c
> index 598f553cc8713..69c03acceb1de 100644
> --- a/arch/x86/mm/pti.c
> +++ b/arch/x86/mm/pti.c
> @@ -446,6 +446,22 @@ static void __init pti_clone_p4d(unsigned long addr)
>  	*user_p4d =3D *kernel_p4d;
>  }
> =20
> +static void __init pti_clone_percpu(unsigned long va)
> +{
> +		phys_addr_t pa =3D per_cpu_ptr_to_phys((void *)va);
> +		pte_t *target_pte;
> +
> +		target_pte =3D pti_user_pagetable_walk_pte(va, false);
> +		if (WARN_ON(!target_pte))
> +			return;
> +
> +		*target_pte =3D pfn_pte(pa >> PAGE_SHIFT, PAGE_KERNEL);
> +}
> +
> +#ifdef CONFIG_TRACK_CR3
> +DEFINE_PER_CPU_PAGE_ALIGNED(atomic_t, kernel_cr3_loaded) =3D ATOMIC_INIT=
(KERNEL_CR3_IN_KERNEL);
> +#endif
> +
>  /*
>   * Clone the CPU_ENTRY_AREA and associated data into the user space visi=
ble
>   * page table.
> @@ -456,25 +472,25 @@ static void __init pti_clone_user_shared(void)
> =20
>  	pti_clone_p4d(CPU_ENTRY_AREA_BASE);
> =20
> +	/*
> +	 * This is done for all possible CPUs during boot to ensure that it's
> +	 * propagated to all mms.
> +	 */
>  	for_each_possible_cpu(cpu) {
>  		/*
>  		 * The SYSCALL64 entry code needs one word of scratch space
>  		 * in which to spill a register.  It lives in the sp2 slot
>  		 * of the CPU's TSS.
> -		 *
> -		 * This is done for all possible CPUs during boot to ensure
> -		 * that it's propagated to all mms.
>  		 */
> +		pti_clone_percpu((unsigned long)&per_cpu(cpu_tss_rw, cpu));
> =20
> -		unsigned long va =3D (unsigned long)&per_cpu(cpu_tss_rw, cpu);
> -		phys_addr_t pa =3D per_cpu_ptr_to_phys((void *)va);
> -		pte_t *target_pte;
> -
> -		target_pte =3D pti_user_pagetable_walk_pte(va, false);
> -		if (WARN_ON(!target_pte))
> -			return;
> -
> -		*target_pte =3D pfn_pte(pa >> PAGE_SHIFT, PAGE_KERNEL);
> +#ifdef CONFIG_TRACK_CR3
> +		/*
> +		 * The entry code needs access to the @kernel_cr3_loaded percpu
> +		 * variable before the kernel CR3 is loaded.
> +		 */
> +		pti_clone_percpu((unsigned long)&per_cpu(kernel_cr3_loaded, cpu));
> +#endif

[Severity: High]
Does mapping kernel_cr3_loaded expose the adjacent .data..percpu..hot.* and
.data..percpu..read_mostly variables in the user-visible PTI page tables and
the cpu_entry_area alias?

In arch/x86/mm/Makefile, pti.o is linked after cpu_entry_area.o, and no
object linked after pti.o defines anything in .data..percpu..page_aligned.
That makes kernel_cr3_loaded the last variable in
.data..percpu..page_aligned, after entry_stack_storage.

Unlike a struct type marked __aligned(PAGE_SIZE), applying
DEFINE_PER_CPU_PAGE_ALIGNED() to an atomic_t only aligns its starting offset
while leaving its size at 4 bytes, and PERCPU_INPUT() only aligns the next
section to a cacheline:

include/asm-generic/vmlinux.lds.h:PERCPU_INPUT() {
	...
	*(.data..percpu..page_aligned)					\
	. =3D ALIGN(cacheline);						\
	__per_cpu_hot_start =3D .;					\
	*(SORT_BY_ALIGNMENT(.data..percpu..hot.*))			\
	...
}

As a result, __per_cpu_hot_start (including __stack_chk_guard, current_task,
and cpu_current_top_of_stack) starts at offset 64 of the same 4 KiB page as
kernel_cr3_loaded, and pti_clone_percpu() and cea_map_percpu_pages() map th=
at
entire page into the user page tables.

Wrapping kernel_cr3_loaded in a page-aligned struct (or union with a
PAGE_SIZE char array) would pad its size to a full page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127201221.4348=
76-1-vschneid@redhat.com?part=3D8

