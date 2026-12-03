Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8106E606A33C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSwj6XQ0
Received: by kanga.kvack.org (Postfix)
	id A187C6B00EF; Thu,  3 Dec 2026 15:58:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C9206B05B1; Thu,  3 Dec 2026 15:58:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DE0C6B05B2; Thu,  3 Dec 2026 15:58:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 593F46B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:58:51 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 50B0DA0136
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:58:50 +0000 (UTC)
X-FDA: 85503886020.05.D0C1F6D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id B521E40008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:58:48 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WSwj6XQ0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796331528;
	b=AUx1P5hHMCbKwY45a7K6icvVTZPYjwf0xXnKqi7ApFdPs6PZsw2ykSk74Ps/Qz7jRLCLR6
	59S5rJexy4rH7a8iSjkG4Axf5PcnNsvkAY5Pp1CNgjFVUZPF9OXoZ8EoPh6zvPPjyBNYky
	xV777cFArTVicY4iNo8tLOsj9b53fec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796331528;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/xuEoBH14W2C9wTYfgjGb4aDFMSX7+EXwq1EvOXDbD8=;
	b=C/riosIigX8usHH1ifa6LFM+t4QazmVscD1TsoLxPJEEtLBBchyNIzASNSuIs3nbmYiknp
	HDJF8key9ragaZVZ2ki5uc1v+CuNL3x3EW9DgLkhbQ7i+p+kNdkvSF3TQtYJ1sdq84BGOw
	zb8m7oK6Ga2PbMSLD4INzaNHhI+h9Jw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WSwj6XQ0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 369DD61D04;
	Thu,  3 Dec 2026 20:58:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827A11F000CE;
	Thu,  3 Dec 2026 20:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331527;
	bh=/xuEoBH14W2C9wTYfgjGb4aDFMSX7+EXwq1EvOXDbD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WSwj6XQ0axyIy8uq5krU0AzsHaQXVJML9X+1dUC7FcHjCoKfRiz60qpGlvOst91Sg
	 GQGFP27o3WSdjLCnam9/MgtM/rUhE/nQXnr19yRJn0JBwDcpkDHm81M+1ZWIgft/Nd
	 TZJ6cC8IcRwXlBGPVRT15JviAWcda5iuAaMn7wa7X3BphLv0KRM9V5+wN3sAmQtw0m
	 2VLHtK3yt593rPRDJe/35r5TW1wAausR/Fp3bUGXVRuclJzBiy+IjIoTaJ+2T8Lmxg
	 kX/vDWRznujyz+LBVZP+t5wFjA8o4yZHFRWD+GveRuqq7yszDP80rAm9ujiiyAghJ6
	 jkDsKfrS13j7Q==
Message-ID: <sashiko-outbox-248657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VsOtdG9yIEh1Z28gU2lsdmE=?= <vitorhg20080@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, kees@kernel.org, david@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org
In-Reply-To: <20261202205804.435026-1-vitorhg20080@gmail.com>
References: <20261130122328.280061-1-vitorhg20080@gmail.com>
 <20261202205804.435026-1-vitorhg20080@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:58:47 +0000
X-Rspamd-Queue-Id: B521E40008
X-Stat-Signature: qijj17cpqzdwakrzr3jx48kn974umzo8
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam02
X-HE-Tag: 1796331528-76550
X-HE-Meta: U2FsdGVkX18bJsm9niYBF/CvIZapqG7PBhTY2bHKH5JsktwchHkxwCj0J8n0ysqefHJZkphODgR37Z0UbGJkFJrwRiC1roxIeazGlt39GmmQjweAmGS+c29J0ew+3uFJWbMuzcyNI+sGR4X/+XjO6btGrujG9us9oOcfM92qVFKeeEPOr7/395TyXaUppRy0EYuvcGp/6PUkLMJkWvuWMveAblOIMaDkFl721kNOO+IgB/D4ONXF+QV9NmdPXh797IH8Sb329+EQ90BpkTVHnPaGLg+SKUpb5lUsP9EEq1I3lheEL0YR0fE1wTucGG+CIKP4MfPvV1uunJBkLkOvS5AGU71Vm1uP8Fi6XZ9M5DJXC1Z82FEZtcFsEVkQJN2ZIlJ8ig+yaomfzIo2E5AHTXXKBMfHphYyouyQI5/gAAQqwCcVaUsoAVmSzaQMb3w908a8/uEaIqMKASVRFPzmO4gGbK+wgJ1vYa4Kja//FzqZaGWGh51tFV0pK9+rUSwWRa+ITbkxp19Z6oFOqksbmBECxrcA2krV+UBnv5exjAtbJJCbYd7WDUpI7FyVplluagtHXMSqVGCSm1bknmHTJYVjDkhFNgHB9oScv1hOkfR96BJTmTnJupFsq3dK3bQ6MntAmWruNhRcWn0B9C3dCi99gMwZwGDIFZuG6/66pkvf0s9tEYguomNZ5jr6zHny+LK4yu7AmkrS45wL5X47ClIzLRvjEVbU9a+UrG4nMAKgIlcysnVLhceVrDjWOc2AEq2dWlMwJeXFJ8kfhHMv9wNZYpLhboIRyooRAuIaPEswafSkWTEJJa2cvV1a4DoQBYFCxjpG4LqTvrALJ6+Gd6YGxkaLUpStW5lHjFe/n3GzQRCAdMXImZvixwMvI/puaw/NdD0SAVFvaAUC9J3yzcGAOIptGBcwCPpY+SP6x7zALvNTuXjomuqRPQveBHyHEVLccDmLom7eDNdLHr6
 g2yE0KOE
 dq9vSjUSXcPm7oirjh+o1FRdCbE4AcJXFFb7DjTMWe3cV14xfc8qFa3uvbS+aYaz2rZavPPYHID1/rmm5jHLS16H1bk9hm7IGdcBSEYlUQ683FuEXMpHt9wIbawDfm7R+f3toRmeoSeabZg4Y+rqMDt7peP4qhQM58aY/MrMxMBQYBxynlt0x8jcfLUnDsOJu9913O97lOIqsS2Xwh74pFFpzQf47Wb/UdoHx33taC/pI9+4IX3AdalomTKTK4Z3f5lf9bpBKTI86ojXvDNV3/eM3vpopSioyk5kVicL+2P52D+ZYqJ+FFtBPq3x0BxjgRJcTpYTaU9xTHtksq9lLqZiD1VBTwHA8a2XUsXGjOc2xNhKpKRGUnWHYQrxoi/pOtYQLC2L88nbVik0uix4KtGVL+RDO4W5EmG2xhy8PySzE26P+27xUrrCAu+iN/CrRpDP5FzaCl1kuatmQuWkd5lkPIP0xnXxVaPYlWIjA/QFqOPtwO9L4d6kEvlU/wRd2Vd4wjEJavogHeycXXHDh/tGM2Mixyhldeh8dv7DbK3TShjyklhZiEm86FuTAmUtLLa1fPLnkoN9ebCW0WGDZYVi1W1Pwhfv+OP+A8UqoGizQJPDCu0kRKGrKCLtA00HRR7wTui/68k/qelHpDHgqmHcHYV2+HC77lzwZobARXcAvxTiLbaOyp4Eunig7yWy1W1JdPe12d0hpuGLyAbDTDE/YT06eggWTVZnNZcdzqBPjn1E1EiTBr+RS+ASI8Ro4QhBWSs4vUOoBcKw7rKIq/F6Io9f0Wo/IrtoDcFrGP2NNPSBpvBCzEsJtbxdsC9woV9a9ZjXBaGUV76d6E3mixgfGs5ZrM5u3fM0vvMW7nDpvoKTmLlyLDJH4Pa1Ob+60knj9IO3DfSbXtE0=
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
- [Medium] riscv: global icache flush in patch_insn_write() breaks
  stop_machine()
--

commit 1ae24c8e510defc8fad5a55c9c5e8db58020214d
Author: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>

riscv: Synchronize instructions written to ESP32-P4 PSRAM

This commit adds L1D/L2 writeback and L1I invalidation routines for
ESP32-P4 PSRAM and wires them into kernel text patching, executable
loading, NOMMU mappings, remote VM writes, and riscv_flush_icache().

Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-ref=
erence/system/mm_sync.html

> diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm=
/cacheflush.h
> index c2b0a2928f067..10cf0a105fe17 100644
> --- a/arch/riscv/include/asm/cacheflush.h
> +++ b/arch/riscv/include/asm/cacheflush.h
> @@ -75,15 +75,30 @@ void flush_icache_mm(struct mm_struct *mm, bool local=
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
> +int copy_to_user_page_checked(struct vm_area_struct *vma, struct page *p=
age,
> +			      unsigned long addr, void *dst,
> +			      const void *src, int len);
> +
> +#define flush_icache_user_range_checked esp32p4_sync_user_text
> +#define copy_to_user_page_checked copy_to_user_page_checked
> +#else
> +#define riscv_esp32p4_cache_enabled false

[Severity: High]
Is a Kconfig definition for RISCV_ESP32P4_CLIC missing from this patch?
Because RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the
tree, CONFIG_RISCV_ESP32P4_CLIC is never set, riscv_esp32p4_cache_enabled
is always false, and all of the ESP32-P4 cache synchronization code in
setup.c, sys_riscv.c, and cacheflush.c is compiled out.

> diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
> index 2b5adf01c5502..a10b91a445c94 100644
> --- a/arch/riscv/kernel/patch.c
> +++ b/arch/riscv/kernel/patch.c

[ ... ]

> @@ -237,13 +238,24 @@ int patch_insn_write(void *addr, const void *insn, =
size_t len)
> =20
>  	return 0;
>  }
> +NOKPROBE_SYMBOL(patch_insn_copy);
> +
> +int patch_insn_write(void *addr, const void *insn, size_t len)
> +{
> +	int ret =3D patch_insn_copy(addr, insn, len);
> +
> +	if (!ret && riscv_esp32p4_cache_enabled)
> +		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> +
> +	return ret;
> +}
>  NOKPROBE_SYMBOL(patch_insn_write);

[Severity: Medium]
Can calling flush_icache_range() from patch_insn_write() deadlock inside
patch_text_cb() when SMP is enabled with two online harts?

flush_icache_range() calls esp32p4_sync_text() followed by
flush_icache_all(), which sends a synchronous remote fence.i IPI when
num_online_cpus() >=3D 2.  However, patch_text() runs patch_text_cb() on
all online CPUs via stop_machine_cpuslocked() with local interrupts
disabled:

CPU0                                  CPU1
patch_text_cb()                       patch_text_cb()
  atomic_inc_return(&cpu_count)         while (cpu_count <=3D num_online_cp=
us())
  patch_insn_write()                      cpu_relax(); /* IRQs disabled */
    flush_icache_range()
      flush_icache_all()
        on_each_cpu(ipi_remote_fence_i, ..., 1)
          <-- waits forever for CPU1 to handle IPI

Could patch_insn_write() call esp32p4_sync_text() directly without
flush_icache_all() so stop_machine() callers do not broadcast IPIs?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202205804.4350=
26-1-vitorhg20080@gmail.com?part=3D1

