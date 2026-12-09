Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8167C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUH9PAMt
Received: by kanga.kvack.org (Postfix)
	id 5F2826B05B3; Tue,  8 Dec 2026 21:52:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CA096B05B4; Tue,  8 Dec 2026 21:52:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 506F96B05B5; Tue,  8 Dec 2026 21:52:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2124F6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:52:18 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7ED891202A6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:12 +0000 (UTC)
X-FDA: 85522920504.23.C1D97D7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id D06951A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IUH9PAMt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796784731;
	b=R79Mol8qT9YMStuJ/Y9UwFhQg9ADAshpgp0KgehNlUpC9jepFiyD6xatbO6pvDKHMfCh9s
	SgcFB9/qobQzDMhRg/PqvOUy53WXrx1FzJ9mW8HFGJgnFdvDdb6bMcBEGv9jvxbs8mOPT7
	jtXXoE7nH94Y25vglLqZYXh9iUopX+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796784731;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O06eKJgDZjTVcJzW4bkbapCBsf9wFvD5um78HNOQ0lQ=;
	b=bdgm/ymc4wAGfoGVZrDRkQp9vCyJnL2AECdnRH2s5htm7r7evVMSm9jkVJBX26AN8uwhgz
	jQR8M3sS9IceblY+G+CWJ8+LncD5wHGmy/QXuvymqmy6U0RF+Q69l/hsO2/bRz2ameVWEA
	Qy++KhQ7oD2Dsom2wMpOWVKq4/xzWxU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IUH9PAMt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E8A640DDB;
	Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5311F0092B;
	Wed,  9 Dec 2026 02:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784730;
	bh=O06eKJgDZjTVcJzW4bkbapCBsf9wFvD5um78HNOQ0lQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IUH9PAMtvjcLVwI5WfCffxtICDFrh3NuIRv5Gok47bb65N+Ekp5bYuI6Xi0X7zpmu
	 xOZ6PIgSzXcfKlrKDZuywLmuafKWyEkbO+4VsVi5d8DcaNindqYHIi1yUgplQv7tCC
	 m9JK2+kWCYb1Ks9655LE3//VXRyWIiXOrNnOwr1t/RKl1xdfCpoi9LoqPW8uWjCWiO
	 R46QqGoFdxkimNjALYz4QRj+8+Eozwk2g/9lnk1fySsRZcZHYnVmxzb8cf0HlOPC6f
	 2+V6X55IqT2TyiasM2rYHrwjW97dkXSpVjBVAms4YeZxuWFNYZ8pBU0eI79etjLQBW
	 icEY4QJ0XRsdQ==
Message-ID: <sashiko-outbox-257916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 3/8] crash_core: serialize crash header preparation
 against hotplug
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-4-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-4-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:08 +0000
X-Stat-Signature: ikrckwo7i78i9thbkh4u76w3kqqitumy
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D06951A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796784730-726127
X-HE-Meta: U2FsdGVkX19IyFLTWMct0UM7TP9F5RqnIXXJLApgfLWHKoRj0bqvY8gNRC9G+NccwAOACccQAst5hWR4LxWLruP4OmZ1T9V9sqyNmSZHW6n4e1KbWd7zGxz10nemzEEVVgOz40xAOk+qpl9QPvKhnG++RTASXtuDc2BF0SYYILrtMZQYgFnx22DRWx8LjneLLv5AZGPnFLp+kopzSCV3NcW+E+HUvtGp+Wu46uNlryriL0KoU0WVfPKMbCCN9BrtDySQ23Hf0ejdMt0358mdyg0/FbR1ZUqjDZvHqeCRc6u3x8rOyeLTQVzgHbJVtt6XpRucNlk1spISJut9QeA8cgqd11PaWDk+dNh20EpYgD4rZR+Z841krdTr6PW61eQrg+RTh+ZwAxlLzwpPCm0k3M18KItBvoS372tiY0hPt4OuaRUyF/7f/E1jZmIzTzUhNFwhoswbBmLmq8gEC/7K96L4vzcISwfh+bHb7a+gvOIxDymHzKdrVayrYxS3VjpSVi77e4HBkA+uMC2R/uybExKMjA0ImqgwimxgWm/OBqbqMXI5n0CqpdODrJ6Xq33MCDtsZJZkHkV2uDGGW2QWj+CIcMt/fg/lLYK2t9sV3N+VFJdo9aRxPn5CL50tkdfi/k2tPYVqqtxOl/N5eB3nSYzZL3tn6iMrfWjTHIzFWa/h8+DTku3ixH0caob5R88hc04OmCp4P4HRhLrUMO4FqcLgXcSWPsph8y+bMl8pu4sCZ/lHTxWCxhIX8q5U+sYBEo8Q1/7kKPoZE19LRKevxMpe5HYIF+KzsFF5kUqSHqXGSYdaRngqVGartuURzUb/cMe4d/jhWi6Qgew4MgjHvifV2sVe5LkTA8G+qMHPeivMhciJLkvLUGKolq2cKJ8fs6l909wQSToBNtThAecYnPH2Xl4GzO7Ows4qvluLGpv/avSKe+4uhjFGICnAVKagcNKGk7hteHPiNgjZn7+
 52pxRkl5
 oHGH9MOlVP4T0Y7RAZtOsWDsww9xcBWbetLrp7UyLc9K0JmqXbC4KggYad+vrUl8bbWMQXyTXd3FIVFpJ8cUPHuqBeyEo0akrRdJdy6iPLWNnR61WyRoVYGSWFaur/yBBJazLU6os0tg8VNZ/yh3oU8Ab/HQVORTluesJ7A8LCRn65Ae+CSmfeI49/XA9RB2CAJlvQfpdqMeThSihlMjPlWAGWP7EoJUgDf6pEJ01ZiuEHTm6L2F/amv901BVNgWymeBoheLABO9ZBXIThSA+8ADUYJREmxPeoQAbN4uBxjWnrwphthx0zPCRPeS5DiBcD8+ws7WDBuUMtDZHzDp9vGECO88xh0zgiA2TK8HWa0bKu7Sowq9SDjTeiw3taS7xXXdbBm4XOAGg4YU3S/RI+NE6eX0DPLGJvt8ZAnZhw0ABuWv96sOdfZsd9gYhyxnYpPq0eSdj5Mf47naAK5VDa/6O7H7Ybgcf01OZJl0wqaAuIeQ+ELgCJdYSebcSjGmLoGmIPp9hrpFlEyJopYf++xD7WRnB6zBPB23QaHyyI2gn/wqGeyYvm8y06Zm6+InlntAxAyN+1Hzg8BH3nEYGpYZXsN6OTbOLy56Zwba+U2i+8Rd7XdinlCBO/0hiTSLBMg6hsuyurnopCdN87GhKvXqUYuXPHs4IdY9uZtpISGxGutK5/vyTLAMXzNXJdSuIuiLoBVlU/ricSaldVvQOQn1oSRQzMbvv+lcQSPnl2AfhDzuRrjJgG8dhx9XH9jb9Vhbn8scUtPP74YSoprkeDRam0QxJ9sV06fETjRU469EMRztNWzeZoipeyeB04rstaD16Rc3CmkWiF7NOhoranQR4di968rjAoDt1WS1JhhutMxo3bNp47VTSMf+Qe0ef+LFodLhRRfrBpHV0vNxfQ+q+Sa0ao+BlHQlJazXCSRYtly82Y6tU1tk5DGcPGdcETFaF54UCQ+q+c2sclHr9MyhnI7M4
 ioUJIRFE
 WDxUaLkn2L2QGUpQu8P0dPqQKPsm9pGD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crash_core: __crash_prepare_headers() called without
  device_hotplug_lock
- [Low] crash_core: __crash_prepare_headers() lacks locking and free
  documentation
--

commit ed0eac22aec96c9a6eef872304b9b2f3ae097ec2
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: serialize crash header preparation against hotplug

This commit splits crash_prepare_headers() into a locked wrapper taking
device_hotplug_lock and an unlocked __crash_prepare_headers() helper, and
updates the x86 and RISC-V hotplug handlers to call __crash_prepare_headers=
().

Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel=
.org

[ ... ]

> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
> index e6f23933a6df2..bef008a0cb226 100644
> --- a/arch/x86/kernel/crash.c
> +++ b/arch/x86/kernel/crash.c
> @@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *i=
mage, void *arg)
>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>  	 * memory resources.
>  	 */
> -	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, N=
ULL)) {
> +	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz,=
 NULL)) {
>  		pr_err("unable to create new elfcorehdr");
>  		goto out;
>  	}

[Severity: Medium]
Can arch_crash_handle_hotplug_event() reach __crash_prepare_headers() witho=
ut
holding device_hotplug_lock?

On the first CPU hotplug event after a legacy kexec_load() crash kernel load
(image->file_mode =3D=3D 0 and image->elfcorehdr_updated =3D=3D false),
crash_cpuhp_online() and crash_cpuhp_offline() call
arch_crash_handle_hotplug_event().

Not all CPU hotplug callers hold device_hotplug_lock.  For example, loading
processor.ko runs acpi_processor_driver_init() ->
acpi_idle_rescan_dead_smt_siblings() -> arch_cpu_rescan_dead_smt_siblings()=
 ->
cpuhp_smt_enable() without it:

CPU0                                CPU1
acpi_processor_driver_init()        add_memory()
  ...                                 lock_device_hotplug()
  _cpu_up()                           __add_memory()
    crash_cpuhp_online()                register_memory_resource()
      arch_crash_handle_hotplug_event()
        __crash_prepare_headers()  <-- no device_hotplug_lock
          walk_system_ram_res()
                                        add_memory_resource()  (fails)
                                        release_memory_resource()

cpus_write_lock() in _cpu_up() does not prevent this race because
__add_memory() calls register_memory_resource() before mem_hotplug_begin()
(cpus_read_lock()) and release_memory_resource() after mem_hotplug_done(),
relying only on device_hotplug_lock.

As a result, a half-added or rolled-back System RAM resource can be baked i=
nto
the crash kernel elfcorehdr with no later MEM_OFFLINE event to remove it,
causing the kdump kernel to read unbacked physical memory from /proc/vmcore.

[ ... ]

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index faa0f22dbb41d..43c0bb0ddc8f9 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c

[ ... ]

> @@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
>  	return 0;
>  }
> =20
> -int crash_prepare_headers(int need_kernel_map, void **addr, unsigned lon=
g *sz,
> -			  unsigned long *nr_mem_ranges)
> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned l=
ong *sz,
> +			    unsigned long *nr_mem_ranges)
>  {
>  	unsigned int max_nr_ranges;
>  	struct crash_mem *cmem;

[Severity: Low]
Should __crash_prepare_headers() document its locking and ownership contrac=
t?

Now that __crash_prepare_headers() is exposed in include/linux/crash_core.h,
nothing documents that callers must hold device_hotplug_lock and free *addr
with vfree().  Because device_hotplug_lock is static to drivers/base/core.c,
__crash_prepare_headers() cannot enforce the lock with lockdep_assert_held(=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D3

