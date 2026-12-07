Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B3D3606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAzeg2j9
Received: by kanga.kvack.org (Postfix)
	id DC2056B05B0; Sun,  6 Dec 2026 22:05:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D99036B05B7; Sun,  6 Dec 2026 22:05:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAEBF6B05B8; Sun,  6 Dec 2026 22:05:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F3736B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:05:15 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 375C5140741
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:05:14 +0000 (UTC)
X-FDA: 85515695748.30.AC72D6B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 9953220007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:05:12 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lAzeg2j9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612712;
	b=wFihL7QPMyFk81aJ2qf9XvscuOrwD5iekNPAL/CPyhXgXPmQ9Fm0JncwaCC4b7MgwipSES
	CXcp6SAnmBOnKVERNcRFVbUsM3BaPuq2zV690lrteVrK2GKv1pBKoPWnQsCPW7CPQRAZ5A
	69ebjc5szFDThjTozWsbEtCdW6665gQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612712;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SEKK7UKu7oaa0b32ykhbabGLNo7WUCD6guqelLhToJE=;
	b=AYCxgdNTYfbY5HbFEdRvj/D3NtihFYsB6nLaWxB0bdoL0ICtwNgU2+COvFjCB5EHcsOnOB
	7LkLoAgZ9WHNX+yENgz8VmOFybPj/EQObAfPxKVTQsn4nWnRKEikMYo7EQiGrQZ02X45g2
	MANsUE5uzbUR0CVB0+SANSjpAmgS5Ao=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lAzeg2j9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC81B61B1C;
	Mon,  7 Dec 2026 03:05:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096C51F00936;
	Mon,  7 Dec 2026 03:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612711;
	bh=SEKK7UKu7oaa0b32ykhbabGLNo7WUCD6guqelLhToJE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lAzeg2j9TjsSeGCuUd35SiZV/eYljycVFh1LvMY0CJ406tLQ9uJcWBHH4ziKsHSNk
	 e0LIGeS77kHplR7VUPo7VxOkmES2pXOFNA8xvi9Bk5FouW+lUy1sW5MeQmyt37B1up
	 G1Re1I4GQ/n8EqUFUEpkEHjM6T9LTUyarHDsyUMPIRp7yjusVaB7mFdQiVSQ5zEMX4
	 A7c1tapUDTrB8wz3tQVzxrn/snaSJCHsmhXFhbHOhQo2idTZMIuYAyuH+FK1VrBSHz
	 Qwl77MCbNemqoJOtjG2AEpVdwm1ciYbgDAnKXvg82Ay0npb+Y2GcoulzO9t7EN0DrG
	 RtNciLvCw8ulQ==
Message-ID: <sashiko-outbox-253162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 02/10] riscv: add infrastructure for preemptible
 this_cpu operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gma
 il.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261207023553.4591-3-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
 <20261207023553.4591-3-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:05:05 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9953220007
X-Stat-Signature: sg8pqhtbdu64t4mbxz8ez7qxdyuq6hgx
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796612712-899045
X-HE-Meta: U2FsdGVkX19JVtPPTPUb9vWKXpVsQQCeOcwsad1bswJeTXGaEhgBmdgxnntCdMExKkMElLUZGp/onQu5RheGvi7h8wJ3UhwNGBDzDrqjMWOkbDFxJRAYQt6AOj6doRkJm34fDF8S3vH3gcAhlgJ0hpmWes0BdeLSDKT61y2ghyN9+N0h4cpwideKtRV78Iplq8XTZb1+hDjG6+KtoQ6W8zWg7qJsIrD8BAq1cr22bLaHZ5oQyKhGRIgXbciH0JwHKuaznBiDgcDllvwiJ4uXiAN4Mp1spQdwgTklJSFvQGcVriXwM+bv27XHeuimorBznt8zaiyQR4tY+pNDTDmv6WqKHJ3qj37FdGOHaCGqu6b+3RiWsDgRKludxSAgTGCipr8F/p7/76nmnr8xZaYOoHV7SCjjLlZAjI5LjTiiGyoxw/abHu+px6+a9PIHdRG4onGdGf4+yBDN1JmUf5oC7duv1c4AgdpNtYkiJNRZKonV0e+52s73kLq6BRfpaZ5UtZs0PNaeEihfma4yYS9OYsVF0dcvWmlhFt2z4FAcL0gZSTxW2Z3ntJFcunac2zLolzH1ckCGznK9BS1fZGglBFD0m2iU9t+ynnsmG6IF8ck/FAuhrWMNCD1WV0RrPJ30eecn88slvD70OhGjE3Wosi3ej1202L/JzLMMX8gwTuC2gK/yxpftuzg4AC54W07HNzeE8C6ouB8Sxj3Yw6tOX7uVCmsmr0TIQWN5Snn2HJP+8E4LjAa12yax8Ip/7wa5VEZmUQfa/23N3bZmcq2p7qUPeM9q6LmjSPWEL9OLLsn07vfZlN8MwnxEk2gg3IQfqwgQsaOVkaZolWGFlH7Dr6DnZcDuJQem/Qu4P7/4dhQPSeyOqDzka5bP6LybizXPeiLYi0MisPFHO7er/b91SmZxpQyzX/qhaTSiiBnuuPXn2qyWk9bRBGozdCo0j3SH1up8XC+NmOtfVl7PlGK
 8edmqfZU
 JnytHTh2ro8+S9rj5Mg38DdfUWnWch8sjtFg3YupIamgiV5sDGIljAPi4DQRmjQw+jE9VICVY5r07Z6VC613Oaqhbub+gWSmNaUQWAQtZ/RXJWGI+YyXgEqRqhgKhkc8TQMLK0muBexvbUAIxNhp3pgkps19bWOSm8VTtemKeTTN6ABr9t51HEEqMC6XCObCU/Ajr/N/hzNr1rsvqjOMC7oUxpRgdSkyRqc9gS80u7snzby/vRX5RUxHR7xKthJXbu0L1IzgZoFCQ8UzH0yPsfInnJpNF0wheW9iRQluAWzqrdYDZDUu15yIJMS7/G7pKXzQQGTW4IGjjmOqMfA+BXwBZowaxsJ8AVgAx+kcezOro4XllCDtE8ZEW48eeH6b1J8W5Di04FXY5QLsmmpz9DVylNScVZ+DiHZHd6AHefkpwKDoouvN+DhegMg/5rV+EIAznA6Jli3LTSMFa6swgsN9Wby2q3kdghe/aQU+hCspFcbhdOtq+awpmC3hXDOVanZim9k2wxpFFW2PCcvYafdy7FyCUsBQ11ja/+RFWkjZ2YSyEJmnlLrZf7nSNF8q5JgP0mJAlCEq2KZnhQcJVVXAvxuEwJVAm8/VaJDDtrQAoS84gfoT4qa87EZDwRHug0PHnoQYAqtYh5rihXmtLxK/Q7/ld6+E4Yt3snfhhoBp/mjEKoam8+YO7Q7V47hkyjhx7mktns9nwOZ0xghcdY/C3B9PugonYucv7jMpuTyUVtwVLZL8UA1ZzRLAEJTPMhebOsJI3YvWkFwkWv3Zxh1uU6x8PnxCHMtvww9f+IDzx1RoedOcUGP/1BNubqWn4C8jHNKWV6keZjurrzICJKUSISgWWoDo67sTlXD1QDz1gdCiaxMYJ4KXveoqv0hjrZZFhl45qL/MfrNqrIQbiW7oXL2bDz++NrPmnQV145iBSXGgSWw0tG0pvYR7BqKy+kfN7DqQSDKLau7h6G1+d6Gf4iHgw
 JJXFSd+u
 Qr84KQ4fdczWrydhXkovHw==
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
- [Medium] riscv: thread_info reordering spills syscall_work into second
  cache line
--

commit 3ffa0e07d317a203c62cf46226a4dea95f6f01cc
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: add infrastructure for preemptible this_cpu operations

This commit adds per-CPU GPR tracking in thread_info and pt_regs along with
exception entry/exit fixup helpers so RISC-V this_cpu operations can remain
preemptible across CPU migrations.

Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker

[ ... ]

> diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/as=
m/thread_info.h
> index 523e95c1eedb8..7889ffe8ecc72 100644
> --- a/arch/riscv/include/asm/thread_info.h
> +++ b/arch/riscv/include/asm/thread_info.h
> @@ -61,14 +61,20 @@ struct thread_info {
>  	 */
>  	long			kernel_sp;	/* Kernel stack pointer */
>  	long			user_sp;	/* User stack pointer */
> -	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
>  #ifdef CONFIG_SMP
> +	/*
> +	 * Keep the offset and frequently written GPR state on the same
> +	 * cache line. Match the state width to pt_regs and assembly accesses.
> +	 */
>  	unsigned long		pcpu_offset;
> +	unsigned long		pcpu_gprs;
>  #endif
>  #ifdef CONFIG_SHADOW_CALL_STACK
> +	/* Keep both pointers on one cache line for shadow-stack checks. */
>  	void			*scs_base;
>  	void			*scs_sp;
>  #endif
> +	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
>  #ifdef CONFIG_64BIT
>  	/*
>  	 * Used in handle_exception() to save a0, a1 and a2 before knowing if we

[Severity: Medium]
Does moving syscall_work below scs_base and scs_sp spill it into the second
cache line on RV64 SMP with CONFIG_SHADOW_CALL_STACK?

Adding pcpu_gprs fills bytes 0..63 through scs_sp and pushes syscall_work to
offset 64.  Because syscall_enter_from_user_mode_work() and
syscall_exit_to_user_mode_work() read it on every syscall, this adds a seco=
nd
cache-line touch and shares that line with task_struct.__state and on_cpu.

Since scs_base is cold (only used on task setup/teardown, idle reset, and
debug checks), keeping syscall_work and scs_sp in bytes 48..63 while moving
scs_base after them would keep syscall_work in cache line 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207023553.4591=
-1-cuiyunhui@bytedance.com?part=3D2

