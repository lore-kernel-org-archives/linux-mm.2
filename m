Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB613606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBnU3FmP
Received: by kanga.kvack.org (Postfix)
	id C78E16B05B7; Mon,  7 Dec 2026 21:49:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C508B6B05B9; Mon,  7 Dec 2026 21:49:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3F3E6B05C1; Mon,  7 Dec 2026 21:49:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 822A76B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:49:53 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F28471A0A7B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:49:52 +0000 (UTC)
X-FDA: 85519285824.02.D4167CF
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	by imf31.hostedemail.com (Postfix) with ESMTP id 368E420005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:49:51 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VBnU3FmP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698191;
	b=iTB92izGzgZlcppG0wYQiOKGbZgWt5JzG6yvd2wcW7DTqEEsFDKXcQCRWBRdLo+oidvB+d
	duvVegy8/BivJCE/nvx+a65lgzXkRU0+qXai8H4DDkEDFqVX4/YvbcJJGVBiWEs95ncGtq
	AtL6tAXS7cOOW2cE7S1KGts1jo8IQvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698191;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
	b=O9YjSMFMYS+uVai9sSIV2UvyiSeWQyB7JGaGNdrHUoQUmRYcIaQ0VIWLeeNfL/VZEQVr6I
	TKhsJWxganj4+cmdFL2jZxLS2UHEf8N7p3iS1QC89hQonaflH6jhbP3vGyE0CplYadz/u5
	7sZtrwWjkYmqsEcPMS3W2QHEVxTKWiA=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VBnU3FmP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso1294301a91.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698190; x=1797302990; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=VBnU3FmP7TxBXMhdN/W6UIBUqUT0Z3ub3VAyYVlhL0fc7iSsYdlC/+4NR1Flsysc+J
         l5V9JqsYlj0aP2g8ka9QI0zd/doCcGouv24AUHF56XW9aNqtCteZ/gzwvaO8az4CKSMX
         iFDYcouOlFl1fJYG9qYGqY5d8TKV1fIzvJNDCEu2MLjy0NSa+Ogt/m4w0z+7Mgqz0Yb9
         liBeh/mQwxelL9QPU2ic3PNSmIDGUxVLup6YuD45ZuHwkADQie7BhRsxHWdcS6JhxAHe
         dBXJ4ZblUgsdkbChR/zD2FZpX8+GlQrIo4zu8DVcVafZ2tOz3JDMdv1zTJslVA+9HtMZ
         xViQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698190; x=1797302990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=0RMaoB241y1uG2Giz5qI9GWxwfXae4cjxGMTCI4cM8MDQbvPVh8HA56WifuPo3TH3H
         liUyKrbqduiGG0Jl5VNfjv3hmjSs0mOlSWx8Zeb/48/htbr+TFfNV0lzCw386QOXVQXY
         02O2OTuRYYpySqIReYMh3ej7mHp8r5QWIW5YHBuDdlOCBZL8aktOu6QmaWUZI33MstZz
         cLfU6avWTIxBBm7JuvUh6W1FA9+BlmhQAzM19diCPvd6VN7RRZyDh9vukDI79Y0VgM/d
         72pcpXd9Y+VvJag7CdSjNsMGIzz5tJU6SOw/oAlTyrcWJJHIMUR1VFPTcUpjNxvhxVfO
         xj8g==
X-Forwarded-Encrypted: i=1; AL+hErEblH7hOlHd3ZHocSO6Aqi+sG3kvNkMqS3eFVUgVms/1S5o9AxmAANFD6F+jPoDo+9VCcP2KMK9og==@kvack.org
X-Gm-Message-State: AB4q+uE1Vwre3heKVNsRkl7f70koSMMKbxTw0xgvfep0VceO0zObz8fY
	b4+Krf5W23XtNHVEt353s86H9PE1EaLpK1HPEAcebUr1VIH0Fruzm72Q
X-Gm-Gg: AZFdTZer7XxDJ/OI/iH+M/kMBaMTeJE5D+DJXcJvJtYaFHEIdzPj00SltyVpWYT2kSV
	IfqJZpVr+rRA5+T18MbSNPnifpD63EP/HwXH7JcjkTeUxxIF2zM32MIvqJsC1sQEKChnlK0+Dc3
	PPFqe0oEVBo8I6pls34Y/eGYGM8Qc2nlS0gd4Cay353vi9LQnL8m8J99MoNozlJSPspI018l39k
	aSJ8J+aCO7xCkQpjOOA+vDn5x0djZcqtrPViX/51ZVj2ljQnDDUJh+yovXfp6CzSHAkG4dMkFe2
	iM149/pEgK/5ILNXhBEDgsYDf9agpQF20A72E8m2xJxzV4uFcmI+6Nyw4Z0nauTJhIPbGmKCMBZ
	ppHtdeCHIAMcoSWqb8BLRhgBzBxQrwQH8bzwc83KcybghCVOiTvwuO/ExvpUFgeU5mVy4sNi40H
	/0Hrnr714VRxjywD1gQRBAn/W4Lp8XaXmvMCH3cN+Vb872IF/60w+MlVJTjepXu4clvw8AosTGf
	7LTZUN6BrkWP6p9tks9ZbWROhRJ8W+ocIucpTKVuCsavgek0kBkNFA3C2IFbn3VZDvM81fCgO0X
	zx3eIYUGYd4CvQZz01KVyl/pPOZ3RXUgpVmwfUug0GM=
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr10356825a91.61.1796698189546;
        Mon, 07 Dec 2026 18:49:49 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:49:48 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 0/8] kdump: reduce vmcore size and capture time
Date: Tue,  8 Dec 2026 10:49:24 +0800
Message-ID: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 368E420005
X-Stat-Signature: 1qd9crmexg6i9f6qp6xz11skpeqp7the
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796698191-104221
X-HE-Meta: U2FsdGVkX1+2KhYBPF0eFOWd5iLnWFwOjzUS5y21zh66u2B6qP538UT6UdQgHiNbuKvtrDR4UTwneUMSverEE+P6kcwRT3rjtK461CodnOyhAf6258IPBAXTcdDgnKyRQZQ114AcfyhWSc23xOBsKLx2Muzd8IUwQSUGp9ldiWvun5pa/1K/jG7WQNriCcfB/SyYAvpQ8vJQ1pDidndwMC7E6GOel/EwZPWgyZaf0yYNgXV3VaZ3owkvG8sWHnjReci4dTQk4z8z4ogWUewXIqXee8VwWbhyM3fHWBj00uoJ9ZQqYmJTU8RycXzwZj+zyjLkMRnRAKPnrANqGJL9Ilq/4KzrzPiO06/DaHZseXugZ4Kkc14Yybzdy+5/MVkDvTSVEDC/Y+BqUvFjPTreWtZPPIkNpeJKojO7EWZ53kODlyObPyawR2992h0jDZKKJK0xceHfB96gjaLBeC6U7LGlssgbBZDr+spfjcgJzUSNeJfLdLEV9HcMOFXwi31xP590CTpn+1CYhJ7xI8Pk43db/3YjXPmMFRDvt/WQCPCE1nRUymqFCThbxWKIpDUQ/e8Hv/ECV0cn+tXqyxvQ9gqs9t3Vt+cPCxsDz4ncOE4lHxxsmFWYU/osAYnEnBWifs5z/oUW4vw9ZaeUxasH7uldSb/sY4nymuqhafZ4YX/nME+s+IbTRDQ4+s+UP8VH6JEdf4dhSISu0U2q/obykJjoE4XU1v+JekhX/r5eDIKP+w0PJecXXam7Hr7sCMCDEFNvWeCTX1TBgPev8r/lpa7VBnZZUQO4IUPF0m98ySwtFZZlxU9ox2hUJ7x2zqIaicfcrE5oHuIiIGwIv2vwXOk/choJeA+dLOplPaibRV46EuTWdLUbBj8C3p3amV+If21Va+47KILmrTWcz+sfHwSypSBxm82yD2mxT2qC8AEmxZG4YYFz2Yc3gmA4iJLUweIJ5FiebM44SmLo6Wk
 9smwtgwE
 r/BJSqpghFVU9qYnyVbgQO5I+Pri4qPOHfghoZ9oeozkJi+JZDuOYb/mI3e0ObP3y7kA1il/+MDXMt5Muw128cq/HVgfXb4pm4HT4gq+R24IAh+ON9Vk9W13rc4vnbGY9GSb33my8hUU8b4li7rBa6TnNcgA00Rmyqmdgu6MAklLyWQJ+yrb8r4fuIjRcL40UlNU3GyHy6GTgHy+69Ek3t2TYyfhcSJmJoXJnyYCoXs1GSN/h/eRNWMdwFMQ3kpIS3KaCgajhv/J9BIQ5jn383rwaw32fKCTmpTxYuK7BDmPT5dmxd2Qq9YCp7ZTw5A2hYi55oHUwujiRSoPMcZk8NRgstVXv9AXElYrJ2sbPLAKxLn7FMY4YtzalmSCzgEps6vtHAVxiAL6kARqPELvi4YChxXtpm3FV8XEEZelJUoVkktZ7wSl9GUI/UP5YysJWsWfKeM6PZdKEPCA/7XQQcwnZrm65BPmcQV2s9tWH6pE6hMyDypwjN5zVMGDksPm3Y9WqpBAfvPxW8blRayz1sPIj6f794qaLsHeqjFk9uT7CRrI4kR9gbJO5mjrf5QJXClYms+Qs89Rbetcp3ABpzy1AyPywir2Ureg9H8u6oel04J/ziYewuZ5rd2k3T32HAFT6Gm0O1XSvmGM3RLCFqcBp4WJ3gGXG4vyQWBMLeymVsabeUH6wpJyDyrVmdCOvNzrSyYqZBuabcehKw0vrQ90t8XFbVSR5OPG3W1P+S26In2E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

On SoCs that carve out large firmware-owned reserved memory (GPU,
camera ISP, ...), kdump currently dumps those carveouts as part of
system RAM even though their contents are firmware state that is not
useful for kernel crash analysis.

ACPI systems already filter reserved memory out of the vmcore through
their existing path: firmware reports those carveouts as unusable in
the EFI memory map, they get MEMBLOCK_NOMAP set in memblock.memory
(is_usable_memory(), efi-init.c), and the ELF header builder has
always skipped nomap regions; only DT-based systems currently fail
to filter these regions, which is what this series addresses.

This series introduces a MEMBLOCK_NODUMP flag (suggested by Rob) in
memblock to filter reserved memory on DT-based architectures. A new
flag is needed because MEMBLOCK_NOMAP can only express regions without
a linear mapping, while MEMBLOCK_NODUMP can filter regions that are
linearly mapped. Reserved regions are marked MEMBLOCK_NODUMP by default
so kdump omits them; reusable CMA regions are different because their
pages are handed back to the buddy allocator and may carry crash-relevant
data.

Since the reserved memory regions are filtered out, the vmcore is
smaller in size and faster to produce.

The series is based on linux-next and is organized as follows:

Patches 1-3: Preparation and bugfixes: switch riscv crash_mem to
             memblock, fold the duplicated per-arch memblock walks
             into the weak defaults, and serialize crash header
             preparation against memory hotplug.
Patches 4-7: NODUMP infrastructure: switch crash_core to
             for_each_mem_region(), introduce the MEMBLOCK_NODUMP
             flag, add a dumpable flag to struct reserved_mem, and
             mark /reserved-memory entries with MEMBLOCK_NODUMP.
Patch 8:     Skip MEMBLOCK_NODUMP regions when building the vmcore
             ELF header.

v10 -> v11:
1. Patch 7: reworked per Sashiko review feedback [1], the marking now
   runs from an early_initcall instead of unflatten_device_tree(), so
   the boot-time memblock walkers (KASAN, pKVM on arm64, iomem resource
   registration) no longer observe the NODUMP splits, The Reviewed-by
   and Acked-by from earlier versions are dropped accordingly.

2. Patches 2, 3: minor fixes per review feedback (commit message
   wording, header file ordering).

3. Rebase on the latest linux-next and collect Reviewed-by tag.

[1] https://sashiko.dev/#/message/sashiko-outbox-238578@kernel.org


v9 --> v10:
1. Rebased on the latest linux-next, which includes the
   reserved-memory rework.
2. Patch 7: fix two issues found by Sashiko [2], by skipping
   the NODUMP marking entirely when early reservation fail
   and clamping the marked range to page boundaries.
   The changes only tighten the conditions for marking NODUMP
   and the overall logic is unchanged, so the Acked-by and
   Reviewed-by tags are kept -- Marek, Rob, please let me know
   if you disagree and I will drop them.
3. The remaining x86-specific race in patch 3 found by Sashiko [3]
   (Xen balloon inserting a System RAM resource outside
   device_hotplug_lock) is pre-existing, and fixing it depends on
   resolving other pre-existing issues first, so it will be sent
   separately.

[2] https://sashiko.dev/#/message/sashiko-outbox-181183@kernel.org
[3] https://sashiko.dev/#/message/sashiko-outbox-181179@kernel.org

v8: https://lore.kernel.org/lkml/20261016061549.4181390-1-chenwandun1@gmail.com/
v7: https://lore.kernel.org/lkml/20260922084256.1515554-1-chenwandun1@gmail.com/
v6: https://lore.kernel.org/lkml/20260902073116.802752-1-chenwandun1@gmail.com/
v5: https://lore.kernel.org/lkml/20260806093519.2907771-1-chenwandun1@gmail.com/
v4: https://lore.kernel.org/lkml/20260630074715.4126796-1-chenwandun1@gmail.com/

Wandun Chen (8):
  riscv: build crash_mem ranges from memblock instead of resource tree
  crash_core: fold duplicated memblock arch hooks into the weak default
  crash_core: serialize crash header preparation against hotplug
  crash_core: replace for_each_mem_range() with for_each_mem_region()
  memblock: introduce MEMBLOCK_NODUMP flag
  of: reserved_mem: add dumpable flag to opt-in vmcore
  of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
  crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF
    header

 arch/arm64/kernel/machine_kexec_file.c     | 29 ------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 -----------
 arch/riscv/Kconfig                         |  2 +-
 arch/riscv/kernel/crash.c                  |  2 +-
 arch/riscv/kernel/machine_kexec_file.c     | 33 --------------
 arch/x86/kernel/crash.c                    |  2 +-
 drivers/of/of_reserved_mem.c               | 29 ++++++++++++
 include/linux/crash_core.h                 |  2 +
 include/linux/memblock.h                   |  9 ++++
 include/linux/of_reserved_mem.h            |  1 +
 kernel/crash_core.c                        | 53 +++++++++++++++++++++-
 kernel/dma/contiguous.c                    |  1 +
 mm/memblock.c                              | 16 +++++++
 13 files changed, 112 insertions(+), 94 deletions(-)

-- 
2.43.0


