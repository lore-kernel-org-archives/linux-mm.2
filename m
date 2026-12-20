Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91288606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 09:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ouw1Jtdd
Received: by kanga.kvack.org (Postfix)
	id 61D3A6B05B4; Sun, 20 Dec 2026 04:59:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CD5A6B05B5; Sun, 20 Dec 2026 04:59:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E3876B05B6; Sun, 20 Dec 2026 04:59:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DB4816B05B4
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 04:59:40 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 59C0912105D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:59:40 +0000 (UTC)
X-FDA: 85563914520.18.C0F98BC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id C14C1C0004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:59:38 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ouw1Jtdd;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797760779;
	b=5Gnh//Rv3i/Iy3bhatjWdMUkYdbRaStEKDDgaldNsKeefjSV0Jtrv3np7XTnfFeUE84k1l
	UAzBY2zaqoCcRMMYgixJqJLY6T1zERW1frtiYsHJqcKk19Y3mVBt+O7w7PjTdN8s+bh/rD
	3/qYfiQfhY+8RumDjPNygiMfrjCpHbI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797760779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=I5j24viFnSFHtrf1mCPFE7TXYKBUsGQqnHOC/HToDrw=;
	b=xyOyZr4q2PsCvgrlA7ia6XK/GMUwk08OgZ3IztPDxD+A2pOCudJiam0477g5doWTcGhoEU
	hUvlhaROkk29ghDNM1tyh1uIyNto5RuZUcHbOWbNQEUvQitf51kS/EW/udO2UX1lWuUvuo
	FvuB9p0sG4OWQGlrMbGunfvF4eSH/SM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ouw1Jtdd;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CC5B4437C;
	Sun, 20 Dec 2026 09:59:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE361F000D9;
	Sun, 20 Dec 2026 09:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760777;
	bh=I5j24viFnSFHtrf1mCPFE7TXYKBUsGQqnHOC/HToDrw=;
	h=From:To:Cc:Subject:Date;
	b=Ouw1JtddldJJT4V8t7Gr/Z7C8YHlGO4qxzTJkf4RC1K1H7Ii+lSuG4voq+ffzUgKQ
	 C3X6uUvgZ0I/Ns5pjNT3qVyolJtZTSZpbhwQRV9wMqrhuwRUe8c06oVLtij/ja4h+Q
	 uqdPSd3CIefJzyxS3/VV8/bJp1eOeJJoiNXxb0qPOMbwp1ZM6P8ZxOdsq0y1RSQ1lz
	 2n09jwavof6Pxvl1sCLvMYqdYQYxJ8kAk2doybkcAQC4Teq6K/CYJrSLQmA18/0isU
	 dg0ouFGFZQNGmxQffIqG01trd2FgX0fttZpFpAxcZaKgCHee+pANg5FfhRvkP2CBQH
	 gQU2v+I0rLNQg==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] kexec: updates for 7.5-rc1
Date: Sun, 20 Dec 2026 11:59:30 +0200
Message-ID: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: C14C1C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: r7jkeq6z4zdiy5jt1s6inepcxej3mwcx
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797760778-938666
X-HE-Meta: U2FsdGVkX180OzX3iYdGmje6GlgZDEXbtHUHHjUr4Yap99zd8w9EN3HqD3iyTmevd/UMoJAnMDMngOUvJmwd/PkksUny/VlXSyFrZ+/24fp6F2S2C2+6V+Z+XnB6GZ37cRO6hPw8C0aJhrp2ZY1lOa2odglyCXgaNbd5IscnvbABOT07oW1+daBJ95mhofiexqgArxoMhpnBlpwyTJk58nhizM08jaDwKpk+k4pisoOdIzCS+DWakmTn5XyUlXSbvezTK9Db5FlvZbIKQjHTU3SssQl+qHn7D6aSjlJTFjpMixtv6bfLBZb9g+g5OyM44xSDCRisxJfVoN4KimaE7ZkZSw+DQGoC1oqmpn7d2ESwEUrXiiLrtOEYUZU7UMei1pg/ewti0U7XXcVUzF6yHcFuT6oTey1+3QN52xSmhYOQ1jzD9y8N/yW1K+9MotX0jXGP+xXw5me+ewXmeV0U99FkccCbRZfXkRMXGNef+6hr29jT3q0Hc/RdnO+bzsMshMVE6YYlowCt6pXp5Kd+/XZwo1pRi4JO7839k/evaTQIU+81E60QfV9jyVkHSGrP1FvNb1wn+d3xuF5i+X0NntvES2rvH2zu10jgku+nUTdFA0IbAVFYC/3oDLeN2zVuozJvUKaD3e/JvgjO723Wl/1rmLC6ihrEYfl4Lu0Jg1BiJpSDcxhGfdtqRFoeBv+xTWUKJ76dYfVJOOcuz5dl1T9AKXvaE5H2Usw41dY08hgCylfg7J+BaseeaWW8h0bzpuKNBqSFAWTbC1fHOcEvonh3K3yIJY/oqL6U30I4MpFv/YWl1sv8xz/vKden8OIvkH1d9wrOSxz4QIMM06SLr68vX2gtImIXGlv8Ft0A8tqe7PmBecdbqHcdE2HQGjm6KWH8S8nyJadWj/bnanSHIY8WP1a5p/eLvag7rbjRzvBjXmBJ2Qm7MBctx7cw681bs22j73GjT68Xd7pn8gz
 d3JUitXF
 FbWet7tnIH3wDcqKCAvUI4wS18n+BaLKLEPNFwQ3UkuP3M3pWYvUqnS6HuBEtuFjdZdxmflfWlW/IPycna3XizvnN2DRPy0laIrEKkWwbx3Kv2PE0tdBh86BxKua/FHK1CGp251Vq+CYeDm0KcHyyQovUhlL9JfV08j0KyFAnm0k9BC3K1P5sAFoCVneZeuNs3vbHxF4ZTgCQ9on3PvRdyWDRAEzJtMgslgV4OShuOfrODP0eRTnoqUJVpu1ZMw8LymO6pFzZOfpsuhQsDah+kLXzfF8yUp7puwC3+S3pQ0AuTVYbrBvfz0yL4P7ilau2w8his6c7HAVRH9fFuqsDVm1gXYda1XR8T3sbTqPAQ9n3E2Qw+KZkkSkz2IF1DX7I/rDOB8NH8hOoAnXoqmePMgttXY/UYh0lIckGIeQ0jnxMPGcPvw4cWT1kEbZGzG1QqhbZcj3+/kkzcfunsPNj/aMbSG/85lJhvzWWrQhExK5Fb/5SdocHydRLbJ7arB9WRknGcHbLkWcHQbFBeOJ50ccHkiJhgvDc0rgGxLQQNTfMxk/JRQuRXqO1MA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1

for you to fetch changes up to f37797b0fc77d9813bf935495bd5d9c025f54b9f:

  kexec_core: Clear the unused part of CMA segments (2026-12-03 16:37:54 +0200)

----------------------------------------------------------------
kexec: updates for 7.5-rc1

* The kernel configuration options that let an architecture opt in to kexec and
  crash dump features are copied over several architectures' Kconfig files.
  Declare these options once in kernel/Kconfig.kexec and make the architectures
  select them.

* Systems that already reserve gigabytes with hugetlb_cma= need even more CMA
  for crashkernel=size,cma.
  Let the crash kernel reuse HugeTLB CMA memory and only reserve the
  remainder.

* crashkernel CMA reservations have two problems: an area that fails
  activation is released to the buddy allocator while it is still handed to
  the crash kernel, and several areas with the same name break their sysfs and
  debugfs entries.
  Keep the pages of a failed area reserved and give the areas unique names.

* kexec_file with CMA allocations may place a segment below its required
  alignment or leave stale data in it, so that the new kernel fails to boot or
  purgatory stops on a digest mismatch.
  Fall back to the regular memory hole search for misaligned blocks and clear
  the unused parts of CMA segments.

* On 32-bit architectures with 64-bit phys_addr_t, shrinking a crash kernel
  region above 4GiB frees unrelated low memory.
  Use phys_addr_t in the generic crash_free_reserved_phys_range().

* Add missing files to the KEXEC and KDUMP entries in MAINTAINERS so that
  get_maintainer.pl reports the right people.

----------------------------------------------------------------
Merge conflicts:

* With the integrity tree, in kernel/Kconfig.kexec, reported by Mark Brown:
  https://lore.kernel.org/all/ayAg5CjfVGTRC7lg@sirena.org.uk
  Keep both additions:

     config HAVE_IMA_KEXEC
     	bool

    +config HAVE_IMA_KEXEC_OF
    +	bool
    +	select HAVE_IMA_KEXEC
    +
    +config ARCH_SUPPORTS_KEXEC
    +	bool
    +
     config KEXEC
     	bool "Enable kexec system call"

----------------------------------------------------------------
Han Gao (2):
      kexec_file: Honor the segment alignment for CMA allocations
      kexec_core: Clear the unused part of CMA segments

Jingyi Sun (1):
      kexec: use phys_addr_t in generic crash_free_reserved_phys_range()

Mike Rapoport (Microsoft) (2):
      MAINTAINERS: add kernel/Kconfig.kexec to KEXEC
      arch, kexec: declare kexec and crash capabilities in Kconfig.kexec

Mikhail Zaslonko (1):
      kdump: Give crashkernel CMA areas unique names

Srivatsa S. Bhat (Microsoft) (1):
      MAINTAINERS: Add missing files to KDUMP subsystem

Usama Arif (2):
      crash: keep crashkernel CMA pages reserved if activation fails
      mm/hugetlb: allow crashkernel to reuse hugetlb CMA memory

 Documentation/ABI/testing/sysfs-kernel-kexec-kdump |  3 ++
 Documentation/admin-guide/kdump/kdump.rst          | 22 ++++++--
 Documentation/admin-guide/kernel-parameters.txt    | 16 +++++-
 MAINTAINERS                                        |  7 +++
 arch/arm/Kconfig                                   | 12 ++---
 arch/arm64/Kconfig                                 | 36 ++++---------
 arch/arm64/mm/init.c                               |  2 +-
 arch/loongarch/Kconfig                             | 20 ++-----
 arch/m68k/Kconfig                                  |  4 +-
 arch/mips/Kconfig                                  | 12 ++---
 arch/parisc/Kconfig                                |  8 +--
 arch/powerpc/Kconfig                               | 30 +++--------
 arch/powerpc/include/asm/kexec.h                   |  2 -
 arch/powerpc/kexec/core.c                          | 12 ++---
 arch/powerpc/mm/mem.c                              |  6 +--
 arch/riscv/Kconfig                                 | 28 +++-------
 arch/riscv/mm/init.c                               |  2 +-
 arch/s390/Kconfig                                  | 28 +++-------
 arch/sh/Kconfig                                    | 16 ++----
 arch/x86/Kconfig                                   | 48 +++++------------
 arch/x86/kernel/setup.c                            |  2 +-
 include/linux/crash_reserve.h                      | 14 ++++-
 include/linux/hugetlb.h                            | 12 +++++
 include/linux/kexec.h                              |  6 +--
 kernel/Kconfig.kexec                               | 42 +++++++++++++++
 kernel/crash_reserve.c                             | 61 ++++++++++++++++------
 kernel/kexec_core.c                                |  6 +--
 kernel/kexec_file.c                                |  7 +++
 mm/hugetlb_cma.c                                   | 50 ++++++++++++++++++
 mm/mm_init.c                                       |  2 +
 30 files changed, 289 insertions(+), 227 deletions(-)

