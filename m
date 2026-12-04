Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F011D606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kUa+csZJ
Received: by kanga.kvack.org (Postfix)
	id E75BC6B00EF; Fri,  4 Dec 2026 17:42:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E25A56B05B1; Fri,  4 Dec 2026 17:42:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D63266B05B9; Fri,  4 Dec 2026 17:42:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9A5446B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:42:05 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2CBAC4030C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:42:05 +0000 (UTC)
X-FDA: 85507775010.15.28C32E7
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf20.hostedemail.com (Postfix) with ESMTP id 58F351C0004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:42:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=kUa+csZJ;
	spf=pass (imf20.hostedemail.com: domain of m.szyprowski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.szyprowski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796424123;
	b=cQuHkXwGJeb72827zT5qUE5ri1ez9qd8vxocE4oLovD5iwZdBYrTWICM1Wf5H/YHxinVjH
	Yvp3LjXfnFIPOg5EAOOjNZZqadzdcFNmtZ3Iaw5xvocroAErww3Rp8/O473us9WXoJ/h/H
	pAgP1gIdXMnqAx7ocqJbbLWJj7O8X+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796424123;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zhsjFXFgnu+JGWEnjLWW/w1Pt3jDW0zIfy3In8c0rug=;
	b=2seYzFo7XGtFwomG1AXllrwPZRSR5/OTeGx9/9VJ72kGC+isdbyFPhUvT/dL/GQFiwdy75
	J2lb4UxI2Gg++deqE5NgEyfSmR1j98Ick1ItHYZY1VF5XnS2xl6rWJU5hxbHEqlyTL5nIz
	xmXXdcLbmXVzuacwcMiYIDE3U2SNg0Q=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=kUa+csZJ;
	spf=pass (imf20.hostedemail.com: domain of m.szyprowski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.szyprowski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204224159euoutp0248b69258999a6b16d5dcaeef565b1940~uLjgfdwIT0946209462euoutp02O
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:41:59 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204224159euoutp0248b69258999a6b16d5dcaeef565b1940~uLjgfdwIT0946209462euoutp02O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796424119;
	bh=zhsjFXFgnu+JGWEnjLWW/w1Pt3jDW0zIfy3In8c0rug=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=kUa+csZJp7CLopAw1yziE7ZvisL1Z1NIqa1cFlHo5gML5aUcpnvKvK+/xTM7c9wih
	 GH+TWe7Dg3A86tCFctEgbRLH6AMOIJ6sgVcvRflpQsNGyFCLcK6E0a+SQF8T4s+Qyp
	 nKDsXbX4KpfGU5nz9aLQfpiGdLes2mLIGvBrYNAU=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204224159eucas1p2f0808bfb9b92a70c0bf5d720358eddba~uLjf8T6301296512965eucas1p2I;
	Fri,  4 Dec 2026 22:41:59 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204224158eusmtip2d5c0f408064fc5eef7d9176dd05f78f6~uLjfUibWe1137911379eusmtip2W;
	Fri,  4 Dec 2026 22:41:58 +0000 (GMT)
Message-ID: <8e314075-b032-4956-9f6a-7338178d6242@samsung.com>
Date: Fri, 4 Dec 2026 23:41:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [REGRESSION] of: reserved_mem: allocate and map the
 reserved_mem array early
To: "Padhi, Beleswar" <b-padhi@ti.com>
Cc: linux-mm@kvack.org, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, rppt@kernel.org, Rob Herring
	<robh@kernel.org>, saravanak@kernel.org,
	oreoluwa.babatunde@oss.qualcomm.com, chenwandun1@gmail.com,
	akpm@linux-foundation.org, regressions@lists.linux.dev, Nishanth Menon
	<nm@ti.com>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <b6c27681-f4c5-491a-82c0-7475e256f881@ti.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261204224159eucas1p2f0808bfb9b92a70c0bf5d720358eddba
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda
X-EPHeader: CA
X-CMS-RootMailID: 20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda
References: <CGME20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda@eucas1p1.samsung.com>
	<b6c27681-f4c5-491a-82c0-7475e256f881@ti.com>
X-Stat-Signature: ee5eqcpxmetiqcyh7sxu4eaiaqykkh7p
X-Rspam-User:
X-Rspamd-Queue-Id: 58F351C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796424122-862901
X-HE-Meta: U2FsdGVkX18wtVWqGW91i7w4MeiuSxFmkdAPLjS+SeONe0ZTHc2Kafd9h+hny4sS2aKc6xN9vRnsbvwdar2HXAOZ0HDPkM6+WWEVWca01g9YN59ZIiMC9ldVuFZ0Y8fGtAtJMzWQGPJVw8g3BvvaBPzf1l26BR5bOlV0uFPuFEDnygck7cbc6VcOeGdrg0Eq/Ic2EtrR3r0XxokkT0XM5fmgTPhsMlmKLgYd0frxlykjHu0aHk3hptO2u+0LfG/2RfA0Z4NoNZ3scCEW37z03+9iK7xxy0Bh/ZsOO56Y8ew1WTD8ESevPv3w7/Aaugp7vl7QeNFObOGyOE0JQs3wgb0rNauvyOBeiJ1f4866xLf1HqNQ7RjENtfPDskYI3YSlpsBXeGC2/fEb91PrUOw4RtQVZyVO0ZyYxNYv7XdjAmuOpmzEIxvZ3n8KfoR0JFNjAPr7sJ7azdN7qlrXxTdzrvHvmi08xSNMp2E6K58CHJhjsHIkizO8TBISvLuLAltROBmboWqR34P0vlAQxJRd2rIz3cfiZGKvNOOD6+o//aPCYm1FPocH++f67USl21rPb7V4QNDju+3iObYZQ+WQ/tUShifLBIy94EsvZWM9b1mtqnIv6kqISwjtN1zubjUWDf4gF+oXklPkXQ4BfzQpR9BmqMrkSsrhSYYYRaRsyl2CTaFw1v6a1XCUEpGDxcR24tiohrFpDBq3c6Oy6lUe+poSKjCeg2rwZFJDc+w/eLm4RQQEws7x9bnoLc7t9MS+Ltdtwf6uiUxJ+Dn+yVqGFT6Qtx909Z8pL/MLjtDcOSo80lQU1mEza1HfdDnijdGq6iK5Kl3Zkddfhnuj28VKeL8BxIWeHF+buOrqvre9ELza02FINFb1CF3+rrRpd0iW3ON2Uyaxx2RRsmWbqmjmXSDB4xhIZNlpQb227T6SqMNULMOXKyeD9bcKiMGyyifs4zSatT5g9gf5ib3H77
 S1Gxa+ya
 1c2GcXgUQ6XowBwO+qrmaMPfAkKFT4ge5Tsez2C/Mn/W0pyopd9aODbQxpPH5JeCww5wiNxS2+64F9L0uMnunG1AdpYXhWLKhuEzWZinfwUK6iDwaPoAYIzd5VPomX2QYNhGBELtWsOWbCdHBYn8DZHKyUTKXR9STtYHZOfogzxdzOVKXb9algK91NjplTh56G6Tqq+z7sr0gf/3Y+cYrkqZoU0qIfh8UsoYjg+rdXBiSoJO87Ffo7Q05ZPgHgxhXUJLNZsDr32roLw7VFXFLKm5HU1cb4Dja0+NnpnrWV6Bu9I2WKqUHWgy+/C3AEOhB5Pyy6X12S2xGWHuwZNB789vD4H8/lj0orcRYcecWYvi9S9auXog4uWkJmv5mY0nU2lCGTXeQJjcJmn8bCzG28AhurytWEADEUgNuKvRI/My/2t8HXbh43dtvXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 20:28, Padhi, Beleswar wrote:
> After commit aa05faf815836 ("of: reserved_mem: allocate and map
> the reserved_mem array early"), the boot has been broken on TI K2G EVM
> boards on keystone_defconfig.
>
> 1. On next-20261103 the board prints nothing after "Starting kernel ..."
> Same can be verified by fetching data from KernelCI dashboard.
>
> 2. With earlycon enabled (the only change on top of next-20261103), the
> log ends here:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-g1fac120bc25f (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 23:21:13 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] earlycon: ns16550a0 MMIO32:0x0000000002530c00 (options '115200n8')
> [    0.000000] printk: legacy bootconsole [ns16550a0] enabled
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
>   <hang>
> ```
>
> 3. Reverting only commit aa05faf81583 on next-20261103 makes the board
> boot fine to userspace again:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-gddae9990d91d (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 12:04:37 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
> [    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
> [    0.000000] Reserved memory: created CMA memory pool at 0x000000081f800000, size 8 MiB
> [    0.000000] OF: reserved mem: initialized node dsp-common-memory@81f800000, compatible id shared-dma-pool
> [    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff (8192 KiB) map reusable dsp-common-memory@81f800000
> [    0.000000] Zone ranges:
> [    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
> [    0.000000]   Normal   empty
> [    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
> [    0.000000] Movable zone start for each node
> [    0.000000] Early memory node ranges
> [    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] Initmem setup node 0 em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] percpu: Embedded 16 pages/cpu s34252 r8192 d23092 u65536
>
> <...>
> ```
>
> 4.The same holds on the latest tag next-20261202: reverting aa05faf81583
> together with the two follow ups that depend on it: e4c9df05d81a ("of:
> reserved_mem: Drop node_fixup, CMA can handle it internally again") and
> c025fbcb8c91 ("of: reserved_mem: mark the early_memremap() array helpers
> __init") also boots fine to userspace:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc5-next-20261202-00003-g15aab7f330d7 (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 20:47:32 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
> [    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
> [    0.000000] Reserved memory: created CMA memory pool at 0x000000081f800000, size 8 MiB
> [    0.000000] OF: reserved mem: initialized node dsp-common-memory@81f800000, compatible id shared-dma-pool
> [    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff (8192 KiB) map reusable dsp-common-memory@81f800000
> [    0.000000] Zone ranges:
> [    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
> [    0.000000]   Normal   empty
> [    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
> [    0.000000] Movable zone start for each node
> [    0.000000] Early memory node ranges
> [    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] Initmem setup node 0 em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] percpu: Embedded 16 pages/cpu s34636 r8192 d22708 u65536
> <...>
>
> ```
>
> Board: TI K2G EVM (has Cortex-A15)
> Defconfig: keystone_defconfig
> Toolchain: Arm GNU Toolchain 12.3.Rel1
>
> Do you possibly have any ideas as to what is breaking in the code? Happy
> to run any experiments or provide more info if you need any.


The key here is the "Switching physical address space to 0x800000000" line. It
turned out that the address space switch on ARM 32bit omits updating the fixup
PMD.

This patch should fix this issue:
https://lore.kernel.org/all/20261204223725.2775648-1-m.szyprowski@samsung.com/

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


