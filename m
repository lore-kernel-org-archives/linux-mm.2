Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E4A7606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNALvO1I
Received: by kanga.kvack.org (Postfix)
	id 2C16E6B05B5; Sat, 28 Nov 2026 17:16:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 270236B05B6; Sat, 28 Nov 2026 17:16:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1394C6B05B7; Sat, 28 Nov 2026 17:16:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D4FD56B05B5
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:16:36 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 24846807BB
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:16:35 +0000 (UTC)
X-FDA: 85485937950.26.3A01F2A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 65830C0007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:16:33 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TNALvO1I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795904193;
	b=rLrdKVTlVBK8F+Xk3mBA7w3xTaA6BnjWPcFdPSWXOIGOg7sS9ihYA7G6sddpbVQ/Gq1o5U
	e3ViaLAZ4HDfXCrK7X7C80/6eZH4v/IYvRkadBVBznF4KgVZsmUMb8rGYE5GhNF24TT6nd
	xttyA8XQgAGlGfzB3AwoyZknO7oPY1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795904193;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O/0wP9DDhEnUnMxiMoEYBjVsSd3ACfaRziw2BhJIbVI=;
	b=fwNKhT5QvT66k/fLcjKHwq+dzNuJ/IT3kBQLoqQ6wYRwxciZON/L6Fa+8LyVBOwSv2GY83
	BBIqTtJ/CV3DL/JWfmKf9+4RYlTVJtDrpxNUrILGwFmJUej6w2Oaj0ZtsMO2gfK/2iPyZS
	ZTZ68nBATvrTJlWWuwLa2w10hIndrdU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TNALvO1I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84CD442348;
	Sat, 28 Nov 2026 22:16:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C631F000C1;
	Sat, 28 Nov 2026 22:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904192;
	bh=O/0wP9DDhEnUnMxiMoEYBjVsSd3ACfaRziw2BhJIbVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TNALvO1IBMH+2PvHVhK7/bhQoKxXr5J6fqPzE6VrrO+odqSlyXUCNa4dqDYN2NCLj
	 QltkTyWO7N41jkn21xlMR2v/eU1d4lWaNZer7izRpM7QPpOlkGdE51IarYSxs43DF0
	 I40OtIHY9mvZzXOW6dgwN6R3cWPAQB7394CiS5S/cSFLsfH/Lqx5zlTtQyK4OuO8D3
	 FNmO5VGLt+Hze4IIrU/QktrowwtGx8F1w2EqVDVXr1LiD5AJkTDPlptxa03TNyobNM
	 QskR0Y4HhBxLP+Ihk18+e405cYv+IsuqciaeOUAsVdxiKIoYs0Jp7ZA0aas8YG1Cvc
	 lflMXjC94D9zQ==
Message-ID: <sashiko-outbox-239081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VsOtdG9yIEh1Z28gU2lsdmE=?= <vitorhg20080@gmail.com>
Cc: linux-mm@kvack.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, kees@kernel.org, david@kernel.org
In-Reply-To: <20261127221346.197911-1-vitorhg20080@gmail.com>
References: <20261125233020.1380594-15-vitorhg20080@gmail.com>
 <20261127221346.197911-1-vitorhg20080@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:16:31 +0000
X-Rspam-User:
X-Stat-Signature: mgzj1xrnu8bhjaoyg1ikwm8mrk7q91ye
X-Rspamd-Queue-Id: 65830C0007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795904193-610840
X-HE-Meta: U2FsdGVkX1/T77uGzK5lxp14fO0u8L0tGAhAEKN+CjM/T70TL7Besm8P8Epbjobcd8NS1E3FlLGi4WwK/vKITxRo+vHjMwzLQ6pNfvOndJFwrqUZrwi4960u6R2zm/UJem21Afb2/Dffar8L3nCk5NtdQGjWmgw2xYbxg3IdXA1HAcAXFkJODOtXkZBdqJDHpZdTXwqREL+zoCYHQxHdA+R92z5vv73jgo0DAPbgN0gMtJpenq/8IzC+udJZZp151Igqcl9C2VWotQOoHBRM2Z6tnQF5UMSQ6zfsBMUYnWH1Ax5z4fIK6DeOsrJstfLiNdjB38PTkA+75RXpHUSPCR8x7Ua/4vvZG6osfohBBrHo09Klu+TtqPgTCSAwx5YEbiWkvnaRq2XMy0LEMbIyR8BrChEdH7t+Kon2EyzjKr2ApzP7crRGcc9gTt61vIcfGv3I3Uj3YzeySAmjxZxOdomyUkTquUrCa4yrZr64lxZjPRuaw/I3tRRenbT7sMhnA4Gkyjkgrf6ZkDE9SgOw/u7ZN83b6iABZObqu/NaukUaSglUDWOMpA18H8FjgfajwtUcvYwZJld5V1GOQ4bcKnC6uFcAtC8gKlca/ovP5ubIQlFknA/tZvmhjsfven9SDQN2ALvzEX194UVj1rkrBua4iX1knMfY2dKF6rba2Qf7Zi1UXvArNk87CFyGd0rXmPCOMRInDYwbbi34+fqN1X1uus5722iSC64FQ9I2MH91Nf00pdXTfZGwUOJZeStEz8rSRAZIbP3CKJ2GWxPTVYup0wZ8x2rEkux5pxlyo5PqxJLQp0vEogwzf0SXLaQEar8SIyJGDs3hvIMp/0y1AlDJgyt4+4zV2Nv8xcPk4y+PJO5AOrn9ProR/ztH5I4yXIw+CcC74nO0Rz9YkaNOR8CR7kLLKktESAPLZCGhkbqKHRRobM+Q5/CqoAz5gneMbDFX2wOwluwZpNM4U3F
 1xKReaqx
 X5nbM4JTLtBjOLQy7n5bYocei070PXPzRJkCMtnZl8jc5pJ7Et0fXV/3skOBuhMfZ3SnxUl+B8O8M5ueYxyR8936R7DmpVpeNOzZlOCT/eWSkmxhx2iAZzNV+yuvXsdvKc1Z8sr+QgTtEwXkOkgc/V0RG6au2yJYA8G1mlKUQ6cSGvK5Q6d5t0xK6bJ5p2P3vxLrwLrrwUsmhf72XbxrkFtYSgnEt5BxOvpyxh79v8lcSdAZA+NIJhOZWT3aPViADQLW+7HLuneIm+HNwpHCQRXMT2VO4wqPTKjII+rdBUvzgoeTI3Yf8yC42sDUWLvoLK49NWXYYAIkopSifddYxDuFDuqwFPAqF3gOcYvttzfUf41SBy5iJ0ElMgMtbciiJnEET6sudjnNUOYqONhvuhu0qjrbJ8oFgNbNSq98KJ3If2X9MvVxx0utbdD6F8m4aJFq54Xogov7wwChkGCnyYHnmd3v8E7rp2moKPgDWWiFeptoxmYN2mGY4Y61UmjPkmopkq+MwsHxdpMFkshUvGKp2drgXM3effYlBNfEdZkZ88dU8WukfDSPOhEVsyXjez/YKxZKd56YYPJ/az3CDF+Np01/modWH6RABGYxUFl0jAoS6Qrd5OmLbe/Frd1ZXGnaHMjmSXyOg9Q18J8sGmlam7iteaNlBf6dNQgi3JHDR7ejewC18QN5Ij0xiVKO4v/e8KEe/UNBlYU130lPns0JsNOS6aIz0Ppoy/bdwuWe3aGOLKbJBHwCic1czsZaOYP8fKnkiB7yAHFzizjGI8+EjcuH7rQdX8IgstNyZgABgh/hmu5IezlF5ttwayxBx4NT0t+ffctVL9SbOjF1tKVX70BSUW1E72gAaCBxaGFoj09j9BYpaJn14Omn7yIbqQG2JDogrm/qHCukDk82lxMh8cg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] riscv: unconditional compile-time ESP32-P4 MMIO access in
  esp32p4_sync_text()
- [High] riscv: missing ESP32-P4 PSRAM cache sync in
  flush_icache_range()
- [Medium] riscv: CONFIG_MMU guard mismatch for esp32p4_sync_text() in
  patch.c
--

commit e405e543af82d7fb854ccf2765af90d8953d2261
Author: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>

riscv: Synchronize instructions written to ESP32-P4 PSRAM

This commit adds ESP32-P4 PSRAM L1D/L2 writeback and L1I invalidation
helpers for patched kernel text, executable loading, signal trampolines,
NOMMU mappings, and the riscv_flush_icache() syscall.

Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-ref=
erence/system/mm_sync.html

> diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm=
/cacheflush.h
> index c2b0a2928f067..a5c20d7d1c9d8 100644
> --- a/arch/riscv/include/asm/cacheflush.h
> +++ b/arch/riscv/include/asm/cacheflush.h
> @@ -85,6 +85,12 @@ static inline void flush_icache_range(unsigned long st=
art, unsigned long end)
>  	flush_icache_all();
>  }
> =20
> +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> +
> +#define flush_icache_user_range_checked esp32p4_sync_user_text
> +#endif
> +

[Severity: High]
Does leaving flush_icache_range() as a fence.i-only operation miss kernel
paths that write executable text to PSRAM without going through
__patch_insn_write() or flush_icache_user_range_checked()?

For example, loadable kernel modules copy and relocate text directly in
memory and rely on flush_module_icache() -> flush_icache_range(), and kgdb
single-step breakpoints write opcodes via copy_to_kernel_nofault() followed
by flush_icache_range().  On ESP32-P4, those paths will not write back
L1D/L2 or invalidate L1I, leaving stale instructions in the instruction
cache.  Conversely, __runtime_fixup_32() calls patch_insn_write() twice on
adjacent 4-byte instructions before calling flush_icache_range(), so
hooking __patch_insn_write() runs the five-command MMIO cache sync sequence
twice on the same 128-byte cache line for every 32-bit runtime constant.

> diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
> index 2b5adf01c5502..7ef5565765e63 100644
> --- a/arch/riscv/kernel/patch.c
> +++ b/arch/riscv/kernel/patch.c
[ ... ]
> @@ -173,9 +180,136 @@ static int __patch_insn_set(void *addr, u8 c, size_=
t len)
>  }
>  NOKPROBE_SYMBOL(__patch_insn_set);
> =20
> +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> +#define ESP32P4_CACHE_BASE		0x3ff10000
> +#define ESP32P4_CACHE_SYNC_CTRL		0x98
> +#define ESP32P4_CACHE_SYNC_MAP		0x9c
> +#define ESP32P4_CACHE_SYNC_ADDR		0xa0
> +#define ESP32P4_CACHE_SYNC_SIZE		0xa4
> +
> +#define ESP32P4_CACHE_INVALIDATE	BIT(0)
> +#define ESP32P4_CACHE_WRITEBACK		BIT(2)
> +#define ESP32P4_CACHE_SYNC_DONE		BIT(4)
> +#define ESP32P4_CACHE_SYNC_MAX_POLLS	1000000
> +
> +#define ESP32P4_CACHE_L1_I0		BIT(0)
> +#define ESP32P4_CACHE_L1_D		BIT(4)
> +#define ESP32P4_CACHE_L2		BIT(5)
> +
> +#define ESP32P4_PSRAM_START		0x48000000UL
> +#define ESP32P4_PSRAM_END		0x4c000000UL
> +#define ESP32P4_CACHE_MAX_LINE		128
[ ... ]
> +static int esp32p4_sync_text(void *addr, size_t len, bool fatal)
> +{
> +	unsigned long start =3D (unsigned long)addr;
> +	unsigned long first, end, flags;
> +
> +	if (start < ESP32P4_PSRAM_START || start >=3D ESP32P4_PSRAM_END ||
> +	    !len || len > ESP32P4_PSRAM_END - start)
> +		return 0;
> +
> +	first =3D ALIGN_DOWN(start, ESP32P4_CACHE_MAX_LINE);
> +	end =3D ALIGN(start + len, ESP32P4_CACHE_MAX_LINE);
> +
> +	/* Allow interrupts between chunks if they were enabled on entry. */
> +	while (first < end) {
> +		u32 size =3D min_t(u32, end - first, SZ_32K);
> +		int ret;
> +
> +		local_irq_save(flags);
> +		ret =3D esp32p4_cache_writeback(first, size);
> +		if (!ret)
> +			ret =3D esp32p4_cache_sync(ESP32P4_CACHE_L1_I0, first, size,
> +						 ESP32P4_CACHE_INVALIDATE, 1);
> +		if (ret) {
> +			if (fatal)
> +				panic("ESP32-P4 text cache sync failed: %d\n", ret);
> +			local_irq_restore(flags);
> +			return ret;
> +		}

[Severity: High]
Will a kernel built with CONFIG_RISCV_ESP32P4_CLIC=3Dy poke hardcoded MMIO
address 0x3ff10000 when booted on any other RISC-V machine whose memory
overlaps 0x48000000..0x4c000000?

esp32p4_sync_text() only checks whether the target address falls within
ESP32P4_PSRAM_START..ESP32P4_PSRAM_END before accessing
ESP32P4_CACHE_BASE, without verifying at runtime that the running platform
is an ESP32-P4.  On any other platform or QEMU machine with RAM in that
range, boot-time text patching will fault on 0x3ff10000 or time out and
panic().  SYSCALL_DEFINE3(riscv_flush_icache) in
arch/riscv/kernel/sys_riscv.c also changes its behavior at compile time
under CONFIG_RISCV_ESP32P4_CLIC rather than gating on the running platform,
and flush_icache_user_range_checked() adds SoC-specific hooks across
generic fs/ and mm/ code instead of using standard architectural cacheflush
callbacks.

[ ... ]

> @@ -208,10 +342,14 @@ int patch_text_set_nosync(void *addr, u8 c, size_t =
len)
>  	int ret;
> =20
>  	ret =3D patch_insn_set(addr, c, len);
> -	if (!ret)
> -		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> +	if (ret)
> +		return ret;
> =20
> -	return ret;
> +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> +	esp32p4_sync_text(addr, len, true);
> +#endif
> +	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> +	return 0;
>  }
>  NOKPROBE_SYMBOL(patch_text_set_nosync);

[Severity: Medium]
Does this fail to build if CONFIG_RISCV_ESP32P4_CLIC is enabled alongside
CONFIG_MMU=3Dy?

esp32p4_sync_text() and esp32p4_sync_user_text() are defined inside the
#else (!CONFIG_MMU) branch of #ifdef CONFIG_MMU in
arch/riscv/kernel/patch.c, whereas patch_text_set_nosync(),
arch/riscv/include/asm/cacheflush.h, and arch/riscv/kernel/sys_riscv.c
reference them outside #ifndef CONFIG_MMU.  In addition,
CONFIG_RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127221346.1979=
11-1-vitorhg20080@gmail.com?part=3D1

