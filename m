Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BA16606A325
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=F7dVFZcT
Received: by kanga.kvack.org (Postfix)
	id 5F2A06B05B0; Wed,  9 Dec 2026 16:37:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A45F6B05B1; Wed,  9 Dec 2026 16:37:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B9D96B05B4; Wed,  9 Dec 2026 16:37:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1641F6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:37:51 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EFD60140538
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:37:49 +0000 (UTC)
X-FDA: 85525757058.22.A02FAB9
Received: from mail-200173.simplelogin.co (mail-200173.simplelogin.co [176.119.200.173])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1A43FA0011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:37:47 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=F7dVFZcT;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf25.hostedemail.com: domain of sl.lmysyibrha2doobyha2dmmrmeazdkojxgyytoxi.bs4pd3fn64lmq@8alias.com designates 176.119.200.173 as permitted sender) smtp.mailfrom=sl.lmysyibrha2doobyha2dmmrmeazdkojxgyytoxi.bs4pd3fn64lmq@8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796852268;
	b=ZEDEIL+DWh6/yLjkz5AFgWe2mn/cBTyoan3vfG6wnwxfkKrEq04lSJw14oYpdmP6u8mNiI
	aNYejxiK76BcEWzbJowLZD0W4EC4aLvW77sno/8zpFNnljw6E+m9h3EbEjdug9zqKKGeoy
	cvWQhaaaP3VnK+NNq54hCR8Q49LeL+I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796852268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=XWiPB9Tm8O2JfnIRrXNcU08og2Xj+xOpfhD5Na2/VkA=;
	b=4l7ELqfGgE+4pwIUE65UTeQxx6/j76LIPpgpsU0os36a4Trn8aKZtKEZXCF25Z80WOzR3F
	ZlzHzZwIrUbv+IK34Om/dlAIv4YAWeKyQzHOw35dWN+K43Uyw3PJa+28AlxbqzWtBztt+r
	mcEPCzHhCb94x1wqBsGPfcJlfLHn1w8=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=F7dVFZcT;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf25.hostedemail.com: domain of sl.lmysyibrha2doobyha2dmmrmeazdkojxgyytoxi.bs4pd3fn64lmq@8alias.com designates 176.119.200.173 as permitted sender) smtp.mailfrom=sl.lmysyibrha2doobyha2dmmrmeazdkojxgyytoxi.bs4pd3fn64lmq@8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852266;
	cv=none; b=KxaMaEupsO7j7Qux0q1orqyUQwt+J1BTbFxSDsNgY2tTQxrR3FrYMX4yk4s5n5LikJt5noj3oaC3duwg/1oe6WqgTkw5SxX2eLp0OUXsk3jB5HOt4ukd5cIP8aAe3xxAZk7Vpk2EwhI9PcqOk7owuDe0WWcIx19dBrxYxI2T+i5jJUTTiK9oAcjt/Yp/tSMHUJl5gug9KFkeSgnA3jm3FDtxuqoh8MsQPz0x+UWuqd5nKOcwAknPBW4OL673AMJCY3KmywwAptW/PaBJw5F6B8V5i71mvFwqLEsOtp3YOnJNGIopnID1vELXOqjcXqpyPz1uymENnXbvhzT59FATDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852266; c=relaxed/simple;
	bh=Ln0I21MBVHz7XnSYP1jpG0OvHu2w5iVGTepbs+CygAU=;
	h=Date:Subject:From:To:Cc; b=V95MrZ+OxvO6aSnpf6ECxzNabwCPN6u2Xf6o2H8VWFJjtiP56Sk/xxDBQjPhs/J/lPKLDN3JYmREoRVvZwCxrW6rsqyPI4HuuoEbkuWoYsgmK17jbwxiRDBeqr49cQQwscwzer84wuIo+69mT+IOxS7sd7FFQS+SqxRDMdb+o9H3JIhTOIXv7Xlij/81kdqaiN9xfa85fVQz2S76pWntep8wIa/ndZ3FM3QIxkdLkUF8nDgqVzVYjYFsSbL9dWChXlnLvn1aoznPju1z3GoG7yjyQADyw+Qwetypsp1vlx/YNlVskQPOtSZUhGDOkvXUQKdtrqQgoMydlErn0AFHQA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XWiPB9Tm8O2JfnIRrXNcU08og2Xj+xOpfhD5Na2/VkA=;
	b=F7dVFZcTLXRJgawmMf19ueilskQlnRmCUbCQMgLNMhfNow58lofPv/US0n3+bEcpQCX/Qk
	i0yhVTvy6gKmiTFU9k21EFobbZPj68xZ6TNsobVDmyieizrStnhZSJZOgF3M0iWcYn3vmk
	rxcq8ZZs1gqGb10+kedRS5Kwgu8P0zM=
Date: Wed, 09 Dec 2026 21:37:40 +0000
Subject: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847888462
X-SimpleLogin-Want-Signing: yes
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: g6cksywg9yodp179mcm9oitrwkfbjctu
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1A43FA0011
X-HE-Tag: 1796852267-558200
X-HE-Meta: U2FsdGVkX1+vs3pK9I8LJjNUOw/FeTe+6XiMIRIm4CtGPZa6q17caxuOQMWwaVhg/Msf4AxKeg25YXES6B77NaaGsZkR3JEefsUHVrcKugdxdzZEBGUqWKTuzKOWHCm8XKTiOrdOjYa1qiy68qiAlrzbpRsnZMTbqH/+91E8fbZQLqyIpVz3Xn69AJKpb5WHCUAWc5bESKjA8IqmwcvH2I6IwsgH1nr6htzcXt5PhGM3orBv6zeR4Wi2GncEyY81l3QAkIU+oTErjNVgj2cmFqz7l/eViHNaj12t6QkctdQEE2Pg82Q70RDSk0eogcSltzqX5jHUk6N5UQ3UaySQyBYLLpiJkrtwfzcjmJZKoNO1FGRqvVpZ2IpIvJifhq7sjxTzqNhS+AElLpRYJBjMMZR7t+ZvJBOGHDWAfoPauilT7JOR+o/Gr4NHcs9Or/IVomlftc0EGSLnHKHJEsC0R0ETt6But5BEVmtH9Vk+X5M3/hZwfvbcUrYQAn850X3ZgedIUFOig4HqUImk6ZfHPzX49G8mG+7MoHUTn1d+WRukG2HHvUIO6iNpuKFe3FHZ260e++5MlwGrSvEToFGoAsHAmhOL5qQtHXz/+koypQ4UdeBFgEHxHtfNgVLtQO9inSQyw7l+2AyhPKoyD+u4UdURICn+kc1GrFYq3BmfZR8GKdQu/31gm+92JpOU5onLRAr4rQR6A/rD0G4eXV6L8oInHXZYBui6B4EE+jmkwcxu+Lo57UEsp1zcMdTcj/gBrnGhAuQLyJoG+zr72OW0IQBvPk57I3oOKPQGuYeqdgfrrdAKm3zPJfRcPiLJxBzRwoHib6pHf4U1FvfV40Jgm/vx+bh/BMrAuSeXUWzUKLJXtWcLQQG+SmD0Di9k49Se05ppU4bzdPlXUr9CFhS5El7rAwVeqjHdV0Ssc5nKFHtfafdNP3yHcopKBx5m3aprKttzBB5f/OqQmBPlh0D
 XIu1mdLW
 p7jrq2c4E4u3C+bOfymozD6gqRmaG2CUoSHRxp6Klcebvv+mxMw9DqzU1Tizmt+lgNgyQqtOape74hw0AkAMIuH9MZCRTDSxpVYRT5S2fqPshLbfJsijgcV09NWfRGWGQYio7PNXLxcUG+gpOqL/2Hl5+ZWndYTjx7a5W5PrE6Sez6a2oNGFkWEeAfiaLDag2uI0REBUIjaf4qp6fVDa3Gy69/nEF1fxFiofcGs4cDVtKZP+VkjmBYi+oupPb8IVngO6LQ+KqYQ+KfR2NZGc3r+23lM2Ered9BF+xRvmGuaWgldFeunbeDY6fQsHGvb76QMq4MUFDmFDTBIz4FMDq57wFuLfHKUBjWM7O0k+ClBRJxY9FNEx7ZGsKcBmcfCiM+FmxuRbJ4jv/69LfILu2k6GGEWgNQ16jUChe9Tj3YunV5YWyjg31cZbuAnELQkR/mViLNqfN0vGl7af2D4Yh0Ixt75tQlNgjnBq767vcinV/G2xOwNCABmISz7hyI4B1ZDX5MBq0IAjzUrfpsBwfPTuAraDR4AU2tK9ZUdurMwdxVzM68/0CqyIO9/DrxSFEGxLQHUYiSkRpWd8B0y+lx3ovyGnqQqsAYB8yTPOyjYQmC3nfRh71G8+pKQkc3ifSGcI43K/KCdqmWiC7TMD2tXfdwpXzH3FxUHz6mLs3WZZhvwHXAoXZVCcwA9h8qN5ttujcpK8AE+xLErnYpJd3cGSBLafb/wHgri3IFvaLk5yo+Oy3dAOII7uEIOniU99bFy5cLnsASOp6UJvojnw5H5WsCIhWfK5BNFjsN1zn5ynjyNd4UJ0eA9bDEY8VmPDDMo49
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

Both patches are stable-only. In these trees the x86 PAGE_MASK is an
unsigned long, so "phys_addr &=3D PAGE_MASK" on a 64-bit physical address
clears bits 32-63. __ioremap_caller() and __early_ioremap() both do
this and map the low 32-bit alias of anything above 4 GiB.

Mainline is not affected since v6.13, where commit efe8419ae78d ("vdso:
Introduce vdso/page.h") and commit d4a65302dd84 ("vdso: Change
PAGE_MASK to signed on all 32-bit architectures") made PAGE_MASK signed
on 32-bit. Neither was marked for stable. They cannot go to 6.6.y and
older, which lack CONFIG_PAGE_SHIFT (added in v6.9). They do apply to
6.12.y, but together with the i915 build fix in commit 8fd236b00fc1
("drm: i915: Change fault type to unsigned long") they change PAGE_MASK
on every 32-bit architecture, the kind of change that caused the arm32
regression d4a65302dd84 itself fixes. So these patches cast at the two
affected sites instead.

Please apply to 6.12.y, 6.6.y, 6.1.y, 5.15.y and 5.10.y; the series
applies unchanged to all five. 6.18.y and later have the upstream
change.

Reproducer for 1/2: i386_defconfig plus CONFIG_HIGHMEM64G=3Dy,
CONFIG_VIRTIO_PCI=3Dy and CONFIG_HW_RANDOM_VIRTIO=3Dy, booted with

  qemu-system-x86_64 -M q35 -accel kvm -cpu host,host-phys-bits-limit=3D44 =
\
    -m 5G -object memory-backend-ram,id=3Dbig,size=3D4G,share=3Don \
    -device ivshmem-plain,memdev=3Dbig -device virtio-rng-pci \
    -nic none -nographic -no-reboot \
    -kernel arch/x86/boot/bzImage -append "console=3DttyS0 panic=3D-1"

The extra options get the virtio BARs above 4 GiB with SeaBIOS 1.16.2,
1.16.3 and 1.17.0. Since 1.16.3 SeaBIOS places 64-bit BARs high when
the guest has RAM above 4 GiB, which on q35 starts at -m 2816M; before
that only when the 32-bit window overflows, which the 4 GiB ivshmem BAR
forces. host-phys-bits-limit=3D44 keeps SeaBIOS 1.16.3 from placing them
beyond the 44 bits a PAE kernel can address.

On 6.12.121 the virtio BAR 4 at 0xe0100000000 gets mapped at physical
0x0-0x3fff (per /proc/vmallocinfo), the device ends up FAILED and the
log shows

  virtio_rng virtio0: probe with driver virtio_rng failed with error -2

With 1/2 applied the mapping is at 0xe0100000000, the device reaches
DRIVER_OK and /dev/hwrng returns data.

Nothing in a QEMU boot early-maps memory above 4 GiB on i386, so 2/2
was tested with a throwaway late_initcall that calls
early_memremap(0x100000123, 16) and prints slow_virt_to_phys() of the
result: 0x123 on 6.12.121, 0x100000123 with 2/2 applied.

Unmodified v7.3 in the same setup (CONFIG_X86_PAE=3Dy in place of
CONFIG_HIGHMEM64G=3Dy, which no longer exists) gets both mappings right.

Built with GCC 16.2, run on QEMU 11.1 with KVM.

To preempt DCO concerns, this really is my public GitHub identity.
Latest merged PR (2026, commit has this email): https://github.com/lxc/incu=
s/pull/4590
Oldest merged PR (2020, commit has my name): https://github.com/ChargeTimeE=
U/Java-OCA-OCPP/pull/120

Radek Marci=C5=88a (2):
  x86/ioremap: Sign-extend PAGE_MASK when aligning the physical address
  mm/early_ioremap: Sign-extend PAGE_MASK when aligning the physical
    address

 arch/x86/mm/ioremap.c | 2 +-
 mm/early_ioremap.c    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--=20
2.56.1




