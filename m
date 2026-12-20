Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A27A606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wxwi5Vvu
Received: by kanga.kvack.org (Postfix)
	id D97996B05B5; Sun, 20 Dec 2026 05:00:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D48666B05B6; Sun, 20 Dec 2026 05:00:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5ED26B05B7; Sun, 20 Dec 2026 05:00:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9C2CD6B05B5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:00:01 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 276CF1A1047
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:00:01 +0000 (UTC)
X-FDA: 85563915402.20.215830D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 852C6100009
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:59:59 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wxwi5Vvu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797760799;
	b=ybVRymjA+hFABY0ZVBDSlPrd9oIakU4Lb4ZKksvr962Kvz/m30tRV/s4rR7WLOpjBYTzku
	OPefPmfCWZVbxTppGUsAPfMTNlhrSnncC7l+MTP+REJCGi7Gw+RT4oZoIWHE+0suUNNlWj
	Z1NCEQNErqrDK6ltiqNUgaEW28ZNvAo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797760799;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fI0tcZKzO2qS6fE9B+iZI3j9jchxM0CEhjwRplMDYpw=;
	b=i0nmO0JqnZqJqpqnc/6nIdkaPU5yWu0xyxn1syFEs9NSMNAiTqonKDCeJmKZzV4FfxFUUs
	eiIzAsYIJeKwYXfdy7C5yNk3kgM6dvxMsw5KnECV3j3JMwgp8NfvIZEg9incxxdIR/nKdq
	PhdAg2insjTmGgk8HlwNn4AWEgrVvwE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wxwi5Vvu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE70043C0E;
	Sun, 20 Dec 2026 09:59:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937B91F000D9;
	Sun, 20 Dec 2026 09:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760798;
	bh=fI0tcZKzO2qS6fE9B+iZI3j9jchxM0CEhjwRplMDYpw=;
	h=From:To:Cc:Subject:Date;
	b=Wxwi5VvukhF9d1zfyjShKoK1WEh/lV0Umk80RSvshbyuuioPLdsRfe0LCdv/utTuz
	 xGydorWknMS87a54KzHDAGspPMICk6zpy0YxPir10bcXWEw4ShCdMGMMy0hA318Gko
	 E7bAEAB4N4qiu4UDbUNLrYi+Ikj6FV/7uHZlkCASg8m07kVcd8iGjkFCu1ehBNd+Nd
	 wmXetqayvp7oRmgcbmbIEz5tQ5qr+jbHDpE2w9PDooJH4t/fQVCdzdR1FCWwZAw+R1
	 X+KC6YvNjBR3pSZtBocYmcQ2uLcS8rW+W9bARbQWQgeKTh7MxEEUX63cE5F2nlKUTk
	 +0nSMV84gu7XQ==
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
Subject: [GIT PULL] liveupdate: updates for 7.5-rc1
Date: Sun, 20 Dec 2026 11:59:52 +0200
Message-ID: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: e9hpxrauitumc1t9c1yytmsxnyrqatd8
X-Rspamd-Queue-Id: 852C6100009
X-HE-Tag: 1797760799-88187
X-HE-Meta: U2FsdGVkX18YLCm1n7/to9x+gJ5D0Hk9pUFNNCxs2AXLp0f4DHitiVDwma1HacKsK3MyIPGEg5QaQafcSbLjdrJ/d3W4DmYwEPJwtLsbh1PtnIrQGDhhHNaq3quC0GJnAiw5D62/aRi9JTwaG8SUfPpUwyWcI0dmCRaRbBXDrGnm2zudmnzSWN7ZaNOA7IIIGYjfZBQZZNiEkB/ZI4xw33wtNFj6ify27FUtEqRv8ZubGRsqRXeVIAdQn5g5NPWdpONSOeXd22CtiG3nCbFzR7/SwwDJZ6yC0IGimqQcpSf48yNk/IlLg5dofnC43CmwBEyE7+vsxdfFDi3Tnpk2T7Nx3H4Bo3BozLQcu6ZLrEaKvXmGBaId3lGWuoeTy+xnSzDjuuCny3W7/udhwVNwmICwdTPVKOM2RXn6E6FWrJRhCh7pdOfhP58Yaq0TyEUAT758+s+3D38Pr/HvPnNOxYlE9OYMajQYTBdn8Bvv4TtLT4PBHlcFfHlC6frlObxkvTRCydfYJOllfVN3u3MzTVKME+72uzkDmmZKZoH6cccCjtPBhpk6kSkZYWh9tjY51zuePodJNwaaxiMeLQ52pZoFwWSwBbwtfCIwx7RACE5BLwozx2J3j1saCYCWsGyYpq2IC8VrW+HQgsHH8kbyjO3uoB99CLUFjhMMBt/zgl+5ZWMU+3EV9UuGyUhag8wwouBgG2UriTt3/q3wQ/Z9ZuowBegG9IUhoG1WLKNH79XT7LFoqhXESRwGnQRxSgKajdOKeDiVk+bXrtv3wAGSlXGi00r+rMnyipQ928Q6mHIEkh1YZu9C5KINHg3vAkiw+WOQvMtPmdJ6xo3wN/5Du3kiBR7hZQxurbhOLlGbxDUA+urO6Ycwc4nq1F81Z833seK+e0uVyO/LXZMJ6pexThVw7bwWH7xBJ4eJLDIJuVrLGrVQGu3sbFXYUGgzz59EtjWVfvsqvDvIe3AmTO1
 2fCPBkqW
 WFK8UDbiAMOtdbez5TxzEEXThOTAb28x6u2fLNKyhY/ZbHGPocOmpF7XVXPhrQAox+QP4QNCCPSnYuTLXJIl3KROW6orKJAo7d4P+ihGn09/+ZgdQJB1887FNARPkUZmtQGXw8PVGDOatr/Vwp90UUYAFjubCEJF4ro8ADxLc4vdBAXpPN3F4xM36lww9bVrbX6E02tLuqfK3yDgoHCz+RDjcMZPtHTdz9ppHRDSj/J3MthIaSiF0x5Bfb2cqcFBfN/eCt6MTEAQCgiAf8M9KwRCO/jznaTxvR+xy5wsf2GCmkEAONbgZXklonIrmsmRaA+zpD+vdfhQqiCpbdm8OsI/unvg/UloqbRh1EGaNW30FcidbDIxWeqGGOTOAja2TCf2bj1Ub6yriQAzumhabeVCTu4C97yyWKOeT0+ezAzAwph7EBBO5HICAmqaDiwEsPCQ1Ho03gGKT/5Lfd6NkFee1qG7N2FQOUhTyLW/2ipkH11FunqqHrsJ7dcbZU9id5ax0Yv0KXqc9xIPdl7CEioyG5opYe8SyJlyRmOFK96ZGK+eFIDU4jkw5D4rBnrwhxIi6o9+hA/Qb0TYz+80r5lCv39Pd7AhzXdaX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1

for you to fetch changes up to d9ff51319ccb94098dc7a48ba04c1e4213e3922c:

  selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped (2026-12-14 11:54:09 +0200)

----------------------------------------------------------------
liveupdate: updates for 7.5-rc1

KHO:
* Fix KHO bootmem sizing so that it won't count the same reserved memory twice.
* Drop the handover if preserved memory could not be reserved in memblock to
  avoid freeing that memory to the page allocator while its user still expects
  to restore it.
* A preservation split at a NUMA node boundary is only partially restored.
  Take the order of each chunk from the preservation itself.
* Fix accounting of KHO bootmem in CmaTotal and in /proc/zoneinfo.
* Enable KHO on 64-bit RISC-V.
* Document that KHO is an expert feature that can affect workloads even when no
  KHO kexec is performed.
* Small cleanups: build KHO into a single kho.o, rename and move its files,
  and fix printk formats, stub types and kernel-doc.

LUO:
* A retrieved memfd can be modified before its users, like iommufd, take
  their references.
  Keep it frozen until finish.
* memfd preservation relies on memfd_pin_folios() in a fragile way and pays
  for an extra folio array.
  Walk the page cache directly instead.
* Userspace cannot tell an unsupported ioctl from a bad argument because
  unknown ioctl numbers return -EINVAL.
  Return -ENOTTY for them.
* selftest improvements.

LUO-PCI:
* Add PCI core support for preserving devices: drivers tell the core which
  devices are preserved, and the core keeps their upstream bridges, bus
  numbers, ACS and ARI settings and bus mastering intact.

----------------------------------------------------------------
Merge conflicts:

* With the kexec pull request, in MAINTAINERS and arch/riscv/Kconfig.
  The resolution is to keep the lines from liveupdate:

  MAINTAINERS, "KEXEC" entry:
	F:	kernel/irq/kexec.c

  arch/riscv/Kconfig, "config RISCV":
	select ARCH_SUPPORTS_KEXEC_HANDOVER	if 64BIT && MMU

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
Chen Pei (4):
      riscv: Call early_ioremap_setup() before parsing the DTB
      riscv: Add support for KHO
      selftests: kho: Add riscv support
      selftests: liveupdate: Add riscv support

Chris Down (7):
      kho: count bootmem in zoneinfo's cma after a KHO kexec
      kho: count bootmem in CmaTotal
      liveupdate: Return -ENOTTY for unknown ioctl numbers
      kho: don't use is_kho_boot() to check for inherited bootmem
      selftests/liveupdate: Test ENOTTY for unknown ioctl numbers
      kho: leave inherited bootmem alone if the handover fails
      kho: drop the handover if preserved memory can't be reserved

David Matlack (13):
      PCI: liveupdate: Set up FLB handler for the PCI core
      PCI: liveupdate: Track outgoing preserved PCI devices
      PCI: liveupdate: Track incoming preserved PCI devices
      PCI: liveupdate: Document driver binding responsibilities
      PCI: liveupdate: Auto-preserve upstream bridges across Live Update
      PCI: liveupdate: Preserve bus numbers during Live Update
      PCI: Refactor matching logic for pci_dev_acs_ops
      PCI: Save and restore the ACS Control register and Egress Control Vector
      PCI: liveupdate: Adopt ACS controls in incoming preserved devices
      PCI: liveupdate: Adopt ARI Forwarding Enable on preserved bridges
      PCI: liveupdate: Freeze preservation status during shutdown
      PCI: liveupdate: Do not disable bus mastering on preserved devices during kexec
      Documentation: PCI: Add documentation for Live Update

George Guo (1):
      selftests/liveupdate: Preserve VM workspaces with run-vmtests.sh -k

Mike Rapoport (Microsoft) (12):
      kho: reject zero bootmem scale
      kho: walk bootmem areas in address order
      MAINTAINERS: add kernel/Kconfig.kexec to KEXEC
      kho: skip zero-sized lowmem and global bootmem areas
      arch, kexec: declare kexec and crash capabilities in Kconfig.kexec
      kho: fix bootmem sizing
      kho: docs: update description of bootmem regions
      Merge patch series "kho: fix bootmem sizing"
      Merge patch series "memfd_luo: keep memfd frozen until finish"
      Merge branch 'lu-pci-preservation' into liveupdate-7.5
      Merge patch series "kho: handle failures to reserve preserved memory"
      kho: clarify that KHO is an expert feature

Mukesh Pilaniya (1):
      kho: fix restore order for NUMA-split preservations

Nevzat Kutay Aydoğdu (1):
      selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped

Pasha Tatashin (4):
      Merge patch series "riscv: Enable kexec handover and live update"
      MAINTAINERS: add irc channel for live update and kexec
      MAINTAINERS: update Pasha Tatashin's email address
      MAINTAINERS: update mailing list for live update

Pratyush Yadav (Google) (8):
      liveupdate: luo_file: allow keeping private_data from retrieve until finish
      mm/memfd_luo: don't use memfd_pin_folios()
      mm/memfd_luo: keep memfd frozen until finish
      kho: build KHO objects into a single kho.o
      kho: use acronym for KHO .c files
      kho: move kho_{block,radix_tree}.h into include/linux/kho/
      kho: use unsigned long for kho_preserve_pages() and co when KHO=n
      kho: fix kernel-doc return for kho_alloc_preserve()

Sasha Levin (1):
      selftests/liveupdate: include <termios.h> for TCGETS

Srivatsa S. Bhat (Microsoft) (1):
      MAINTAINERS: Add missing files to KEXEC and KHO subsystems

Thorsten Blum (1):
      kho: Remove redundant 0x prefixes

Xiaotao Zeng (1):
      liveupdate: drop redundant lower-bound check in luo_session_ioctl

 Documentation/PCI/index.rst                        |    1 +
 Documentation/PCI/liveupdate.rst                   |   35 +
 Documentation/admin-guide/kernel-parameters.txt    |   16 +-
 Documentation/admin-guide/mm/kho.rst               |   15 +-
 Documentation/core-api/kho/index.rst               |   37 +-
 Documentation/core-api/liveupdate.rst              |    5 +
 MAINTAINERS                                        |   43 +-
 arch/arm/Kconfig                                   |   12 +-
 arch/arm64/Kconfig                                 |   36 +-
 arch/loongarch/Kconfig                             |   20 +-
 arch/m68k/Kconfig                                  |    4 +-
 arch/mips/Kconfig                                  |   12 +-
 arch/parisc/Kconfig                                |    8 +-
 arch/powerpc/Kconfig                               |   30 +-
 arch/riscv/Kconfig                                 |   29 +-
 arch/riscv/kernel/setup.c                          |    2 +-
 arch/s390/Kconfig                                  |   28 +-
 arch/sh/Kconfig                                    |   16 +-
 arch/x86/Kconfig                                   |   48 +-
 drivers/pci/Kconfig                                |   14 +
 drivers/pci/Makefile                               |    1 +
 drivers/pci/liveupdate.c                           | 1017 ++++++++++++++++++++
 drivers/pci/liveupdate.h                           |   72 ++
 drivers/pci/pci-driver.c                           |    9 +-
 drivers/pci/pci.c                                  |  173 +++-
 drivers/pci/pci.h                                  |    5 +
 drivers/pci/probe.c                                |   16 +-
 drivers/pci/quirks.c                               |   58 +-
 include/linux/kexec_handover.h                     |    6 +-
 include/linux/kho/abi/pci.h                        |   96 ++
 include/linux/{kho_block.h => kho/block.h}         |    0
 .../linux/{kho_radix_tree.h => kho/radix_tree.h}   |    0
 include/linux/liveupdate.h                         |   11 +-
 include/linux/pci.h                                |    7 +
 include/linux/pci_liveupdate.h                     |   72 ++
 kernel/Kconfig.kexec                               |   42 +
 kernel/liveupdate/Kconfig                          |   15 +
 kernel/liveupdate/Makefile                         |   12 +-
 kernel/liveupdate/kho_block.c                      |    2 +-
 kernel/liveupdate/{kexec_handover.c => kho_core.c} |  353 ++++---
 .../{kexec_handover_debugfs.c => kho_debugfs.c}    |    4 +-
 .../{kexec_handover_internal.h => kho_internal.h}  |    6 +-
 kernel/liveupdate/luo_core.c                       |    4 +-
 kernel/liveupdate/luo_file.c                       |   11 +-
 kernel/liveupdate/luo_internal.h                   |    2 +-
 kernel/liveupdate/luo_session.c                    |    8 +-
 mm/memblock.c                                      |   11 +
 mm/memfd_luo.c                                     |  405 +++++---
 tools/testing/selftests/kho/riscv.conf             |    9 +
 tools/testing/selftests/kho/vmtest.sh              |    3 +-
 tools/testing/selftests/liveupdate/config.riscv64  |    3 +
 tools/testing/selftests/liveupdate/liveupdate.c    |   40 +
 tools/testing/selftests/liveupdate/run-vmtests.sh  |   18 +-
 tools/testing/selftests/liveupdate/vmtest.sh       |   10 +-
 54 files changed, 2372 insertions(+), 540 deletions(-)
 create mode 100644 Documentation/PCI/liveupdate.rst
 create mode 100644 drivers/pci/liveupdate.c
 create mode 100644 drivers/pci/liveupdate.h
 create mode 100644 include/linux/kho/abi/pci.h
 rename include/linux/{kho_block.h => kho/block.h} (100%)
 rename include/linux/{kho_radix_tree.h => kho/radix_tree.h} (100%)
 create mode 100644 include/linux/pci_liveupdate.h
 rename kernel/liveupdate/{kexec_handover.c => kho_core.c} (88%)
 rename kernel/liveupdate/{kexec_handover_debugfs.c => kho_debugfs.c} (97%)
 rename kernel/liveupdate/{kexec_handover_internal.h => kho_internal.h} (91%)
 create mode 100644 tools/testing/selftests/kho/riscv.conf
 create mode 100644 tools/testing/selftests/liveupdate/config.riscv64

