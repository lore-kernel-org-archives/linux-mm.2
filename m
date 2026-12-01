Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 891C3606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ittfaGz2
Received: by kanga.kvack.org (Postfix)
	id 9DB6C6B05B1; Tue,  1 Dec 2026 07:24:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98C206B05B2; Tue,  1 Dec 2026 07:24:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87AAD6B05B3; Tue,  1 Dec 2026 07:24:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2B4B96B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:24:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id ABB50120860
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:24:11 +0000 (UTC)
X-FDA: 85495331502.26.E917D94
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id F32D216000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:24:09 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ittfaGz2;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796127850;
	b=njCDDP/U/MilZoaXL49F8M+zAHktjbyyGCvVE3Jtyxo29o1C6tx2+hLySjF1S4pFEVdkzB
	CW9iUXkkJ3J1rI+owCf/wo+q9ijN3Gtzkin4w2vgO0hHAZRFchXspsssVmudh6KjE2kong
	qb3EVcGUwBgffKAt3vuC9at+EWn+UQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796127850;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6UYp7KduNOqn4JTZ3F+hxV4qwCtSZwQ0gsBe7x8c4bk=;
	b=IP3WqXswskGXjEZDLFKxHtvDEvWfLeprA5Z+ufz0I49UDIz8upt4nLX/+7DS0vUzNaxTe2
	qMQLUukaXvQ4uYiNh7h6YhoLIHQ0a2ZCRS0HesDCg1n9dDuoYhqkQzjl+5moFL/2eKMC0b
	+P9Od4wMmAhFdTsyHgei252mbL+052w=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ittfaGz2;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 340A442393;
	Tue,  1 Dec 2026 12:24:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5313E1F00893;
	Tue,  1 Dec 2026 12:24:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127848;
	bh=6UYp7KduNOqn4JTZ3F+hxV4qwCtSZwQ0gsBe7x8c4bk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ittfaGz2kE2thNMcwokBtanMnHPQg/1pN7XqpZOZ+8SVmUf2BrUlOCEzK4wuvd7n8
	 BieyMkTNK/eVxMiKrwCexIj6/JgBXxm9D6ZtmaxKSnHzCNcnSzlFmcLjaJd2K22ymJ
	 iXj04UMh8HR5RMmm7WPeAzo2DnHtZLwF0UlBmAccVTjOmSUa8S1bO33zikLONL/1kE
	 Hj6pTuBQ/zARx2WrFO5z6zJhiTxCoRpZulnIpGoCyRG4lJW8kp6jOcNexG25M94A2F
	 E0iS4CAwMlGNfrSArYY4g0kSDDNUnUK7F5NeU8TDJvFzSU9arRGijs9TDqgGLhgCq0
	 XWUY4Syvgq+Kg==
Message-ID: <sashiko-outbox-243254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VsOtdG9yIEh1Z28gU2lsdmE=?= <vitorhg20080@gmail.com>
Cc: linux-mm@kvack.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, kees@kernel.org, david@kernel.org
In-Reply-To: <20261130122328.280061-1-vitorhg20080@gmail.com>
References: <20261127221346.197911-1-vitorhg20080@gmail.com>
 <20261130122328.280061-1-vitorhg20080@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 12:24:07 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: F32D216000D
X-Stat-Signature: decj81qdirwo9z97fgh35b8zuyb4jsgk
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796127849-34930
X-HE-Meta: U2FsdGVkX1+qfmr4R/bKEMmWNzQvjNKU7+Ld7AXSPfzTmlkemt1/sfr8wsyoivoP6hhgdPgCFL/I6y0uIFNryB6Flg2zHNt8w8h4Jzao7WK3+GCRAuyNRo7nI/3CjJtb02e2OAOpBxk34JBrEWZT3RnRxi45IW5gQmGIgeTpFX227XU4k5xOGGLhU14WDHdkN6clgXTEu4MIX1P1Q/Y1aAEwmkDZUeX2iqpMLC/P3gdjokzjBhwGCTQN3UJBzyxIhIehtX5FI5bIY+/NGjxQVwrPmItJvZzc4zIa6XGChdTjZZiKNyPWwsfNOSi3Fcy2tu+XJKLASxyOUti5cJGPP4aRsKt82oRCfv4ACz+5ctLOUvbCoVPtdL1dFuweNYAra0byuNeKO1D6enBTzGe+u5KSibDOn8betqAbU/GkDoR5LyPjZvDGgtxSUMcuzhTr1/W+K61llIOL/PS23cRn2kDKRZvvOMaUC7S+nPYvL+489CemeZhMDU4bMkHzamofkjFkS9mdI8vnXM8jiIHgKOki5sz37EvEhKH9aLO2aG/37YXvnFMAdX13Fv711kOAYdmcnyQHN7Z8snTi27qXYTb9Q71vde5IKnHZZ933fHrVDEfi2rdS0846q9q5x4xRjV0vUCNVUajfqLHwona+CPzGxY75560sIf6d3oggDyRKlopWsqWY6Cm853EkTfYCm9WbMbTDYv+hgazxKN+hq60pnb725FTSySAjbLT1BbgCrkgWRMEy3456raiSAsj/eP/TKrUgTF2CLcyHHwZ38HqSrHFobaaJUsl++MnGM6HuoXU+bPF6luQjYxgCaafAV0rscH+IBDUugTu7zX2CciWvMp7ZvcurbTMaxghzwSL5KlahjPJbZAvNou7+MdQiacpedz/ap3Y3u8FHgqVYZj7Adp3OOvx3FwBa1r+uhKA8/TJUYfUHb+2YN+o6hSnWg8NqHS+PFEHDrjedLYE
 0YiHn6rn
 48dlC+axDx7saLN/4N4VzJfc8SD5p4fGOSAgwMs9t8MHzJ6dpS6NpKffsMD3X2RxN0iK+ISQuQISwQtNyDNlhwNmQCCIWIksOzXQq+uJIXxZ7BWfZhlP/Ka0BbnAggZPPGz7p7y7NY8xSNX6fcTkc0YnFVuOyFAGN9Yg9wUSqdOLMQ93/vXnrIslEgg11hqKY7Z2tToktRXWd2t+RbcE0vQTF0oSedIX6TPk8VW8HsKcZ3MVElFOyjCojCuOwIckOqSj8lcnzUc9I6qyBIaJblpY9nkDF00v8yoCJYIOq1qT0eEdpWR3QxXtoqqSpuA+B2VgncRzD/r7i0OHKMIs+DROTY48ZDaE0Ls8l1dLG2CfAkrVo2ytpaUt2p2i+GREX5o6iBSSMTLV9xwBoSB4tP2Ml1PVlQtfnP2nVvifvk3HQZXt9he5uYcmeevtpewLiEHuPFqvJiT+qW8thUYp3IiDfuEy0B1xS6RmioyYQZ/3issMxxoc7WtG1CTDLZR1kNX9SxhPatK7zLCzne03+rgjYI2/4G3GY3WxOGGj252crI0e6Nz3F2hmjQVAoPz++/UF6+fKFRpFUuKJxhSzlXdse3ZytG2bKWU/Uhd7KwtI4Qhzxquj6tebkOoHHv6Xf7qtYqlB6nFvHUmNz0BLacrTXka8JDUkGttY9HkBUp5WfNzNXygYgaSUwrBAN+pE0xWDHkmFUK/9wmJJpwJIp6D53IXaSKYfxEoc9FXzw+5vyrrPziHBf8QpBaiWX02q0LxreBP6QUOwwE8ifNk+JO8blUkIb+mHuUERIOg9/hKl/B+cGHPJPU7jPfebDwl2wR/7FaVIGH4eqFyjajeANBqFBIysGN/ZPmkasRJw+7q+49c5f9tQY/c90nNjQXOHFHEBqW05vFAUmOWcpwvsYCAPTwg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] riscv: undefined CONFIG_RISCV_ESP32P4_CLIC leaves ESP32-P4
  cache sync dead code
- [Medium] riscv: missing ESP32-P4 PSRAM cache sync in
  flush_icache_user_page()
--

commit a93787bea05c89af4cecca5e149bea63b6550ca3
Author: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>

riscv: Synchronize instructions written to ESP32-P4 PSRAM

This commit adds ESP32-P4 L1D/L2 writeback and L1I invalidation routines
for PSRAM instruction ranges, hooking them into kernel text patching,
executable loading, NOMMU mmap/brk, signal trampolines, and
riscv_flush_icache().

Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-ref=
erence/system/mm_sync.html

> diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm=
/cacheflush.h
> index c2b0a2928f067..b87b06292606d 100644
> --- a/arch/riscv/include/asm/cacheflush.h
> +++ b/arch/riscv/include/asm/cacheflush.h
> @@ -75,15 +75,26 @@ void flush_icache_mm(struct mm_struct *mm, bool local=
);
> =20
>  #endif /* CONFIG_SMP */
> =20
> +#define flush_icache_range flush_icache_range
> +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> +extern bool riscv_esp32p4_cache_enabled;
> +
> +void flush_icache_range(unsigned long start, unsigned long end);
> +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> +
> +#define flush_icache_user_range_checked esp32p4_sync_user_text
> +#else
> +#define riscv_esp32p4_cache_enabled false

[Severity: High]
Is a Kconfig definition for RISCV_ESP32P4_CLIC missing from this patch
(or a prerequisite series)?

RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the tree, so the
#ifdef CONFIG_RISCV_ESP32P4_CLIC guards here and in setup.c, sys_riscv.c,
and arch/riscv/mm/cacheflush.c always evaluate to false, compiling out
all of the ESP32-P4 cache synchronization code.

[ ... ]

> diff --git a/arch/riscv/mm/cacheflush.c b/arch/riscv/mm/cacheflush.c
> index f8ead7cb7c7d6..b8cebf1882105 100644
> --- a/arch/riscv/mm/cacheflush.c
> +++ b/arch/riscv/mm/cacheflush.c
> @@ -4,10 +4,147 @@

[ ... ]

> +void flush_icache_range(unsigned long start, unsigned long end)
> +{
> +	esp32p4_sync_text(start, end, true);
> +	flush_icache_all();
> +}
> +EXPORT_SYMBOL(flush_icache_range);
> +NOKPROBE_SYMBOL(flush_icache_range);
> +
> +int esp32p4_sync_user_text(unsigned long start, unsigned long end)
> +{
> +	int ret =3D esp32p4_sync_text(start, end, false);
> +
> +	if (!ret)
> +		flush_icache_all();
> +
> +	return ret;
> +}
> +NOKPROBE_SYMBOL(esp32p4_sync_user_text);
> +#endif

[Severity: Medium]
Should flush_icache_user_page() in arch/riscv/include/asm/cacheflush.h
also synchronize the PSRAM range on ESP32-P4?

arch/riscv/include/asm/cacheflush.h:
#define flush_icache_user_page(vma, pg, addr, len)	\
do {							\
	if (vma->vm_flags & VM_EXEC)			\
		flush_icache_mm(vma->vm_mm, 0);		\
} while (0)

When __access_remote_vm() in mm/nommu.c writes to an executable user VMA
(for example via PTRACE_POKETEXT or /proc/pid/mem), copy_to_user_page()
calls flush_icache_user_page(vma, page, vaddr, len).  Because
flush_icache_user_page() only calls flush_icache_mm(), L1D/L2 writeback
and L1I invalidation are skipped and instruction fetch can still observe
stale bytes from PSRAM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130122328.2800=
61-1-vitorhg20080@gmail.com?part=3D1

