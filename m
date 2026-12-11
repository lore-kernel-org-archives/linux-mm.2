Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D079B606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 04:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEyX5KPf
Received: by kanga.kvack.org (Postfix)
	id BE6506B05B0; Thu, 10 Dec 2026 23:05:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B97006B05B1; Thu, 10 Dec 2026 23:05:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A867C6B05B2; Thu, 10 Dec 2026 23:05:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6A26F6B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:05:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B19C9A099A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:05:35 +0000 (UTC)
X-FDA: 85530363030.08.87B8867
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id F0AFB14000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:05:33 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OEyX5KPf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796961934;
	b=aCUC4Vd3yeGENjpKEAH/Ek1fA5irRF/xKxrjRu/0LbDtJd8+wql70psIC4ylVxa4RwTHbJ
	aS6qhyD8RLA2cxeS7X2bBsdN8wGzPX+cT6GIOK5plccUjmmtXCycdAt8li5Bm+wszmbrfN
	+ne0io0MekAyXw5c1Fg4oUxGzJiQ4CY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796961934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=aKXWSlmM7OT47xFRImtP1qUWwyDyIXzjwgbTxmOPiyg=;
	b=j8eiWUXRZYHzsJWuqWr8/od4hnCFWHmg9zP5jKi9Pam36CxKyPdkJBLCqmEG6/euY7yHa8
	6qhYCqwBjb6Xt6An2A4HeJcO7Aybj3Pv6gcCTNukMmM2/zNRMV4ML/fRU0Yc1WTPWOhn3i
	ojK52Q13BnLNeOfvrG7D3T8R/2Ekbqg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OEyX5KPf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2481260DB3;
	Fri, 11 Dec 2026 04:05:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8CD1F0093B;
	Fri, 11 Dec 2026 04:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961932;
	bh=aKXWSlmM7OT47xFRImtP1qUWwyDyIXzjwgbTxmOPiyg=;
	h=From:To:Subject:Date;
	b=OEyX5KPfipKTcLZsW6DIlGcG4qZ85DyjRmU4TxpGSnKb+/utC77+JZTscD3uUGcMb
	 +IwpZYFBfUZEizs5OnSB+C1q7qSoNvLJAK6oOOGaUUfiw2vgLYvWjVOGZU9EgTB5KT
	 c29QoPPmir2C/5ToB/PVVlg+tOcxTlG0N6gMjmdVFPHXl317McR2BP6X9vJRPCdMFV
	 2a2DeEsPWKgdzd8MznmvmMtcDEXRtbmHtSxdmR7zJPqRBMZ5ES3XQzqwltC6omPheG
	 vqgCuY8x9diFNNQ4uwWRQFg3pVwgc99dM5ybCbDtsOu7FKknQmNcL+wdt8DAiEqwWX
	 mBTtfHG+TBH0w==
From: Pasha Tatashin <tatashin@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	"Andersen, Tycho" <Tycho.Andersen@amd.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>,
	"Heyne, Maximillian" <mheyne@amazon.de>,
	James Gowans <jgowans@amazon.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Praveen Kumar <kpraveen.lkml@gmail.com>,
	Sagi Shahar <sagis@google.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Vipin Sharma <vipinsh@google.com>,
	Vishal Annapurve <vannapurve@google.com>,
	"Woodhouse, David" <dwmw@amazon.co.uk>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Zhu Yanjun <yanjun.zhu@linux.dev>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	Saravanan D <saravanand@crusoe.ai>,
	Pranjal Shrivastava <praan@google.com>,
	Ackerley Tng <ackerleytng@google.com>,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [Hypervisor Live Update] Notes from November 30, 2026
Date: Thu, 10 Dec 2026 23:05:18 -0500
Message-ID: <20261211040528.193294-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: F0AFB14000C
X-Stat-Signature: 435m8c7b97nxrebpn94y7yxu3671s5pn
X-Rspam-User:
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796961933-822247
X-HE-Meta: U2FsdGVkX1+aZecltaL03Eb3qUAi3Eex7UU8byTXj0tK01z6LvgGIIFPfc2O/6BS4q/ybKdjLBmiz6g3WnY5EcM/IW5b08oHVr2xoVaX5xFskOSYv9/6pJzj3M3h1v+W7BX/wCfeecNmanlXAMa2lShHwLFi6ZtGGRjZteSRZGZGD5BnD8+yAmarORJEANnaVq+6LvkGMtcszXUPMZMYDBATP2bMugj8ynRl1a0ikkhcbJ6mHZ+adZFHN5CTJKQgIMjRI9wdnGK0n5Eq3rGeUvnmsmte9lD8jSCeqk84ItSfbO1HzJMHhO5vvfRi/sQ/0JKnTLPgHuoLeHA7jpoiRVba6Lkg6TBBBeX/FoGyDLpW1P2wD0NFOgCPZPPObhSJzYVpYNGMc2duXErzEnqStmkOA0e/0HEadoZTLGNkOURnEtGGrDc/ESIHl8jXpb4bfgpenPbb+g0UmYUf/F+RhwXs1UK7/E1vERqf49SC+Te34o1LEfAU0H3BMOG2fZp7iVenVaCpu8Uh3q+7zZsP+UT3SzKV+OlV1aqkIWidnUIAo5PDnIANWTEbwyXlKFtqwjA/4OBEbZRpu7bEmxF5ZHTAirOV23QuJ40cAVeONtg6FYEf5+0gg5zBbtpQYM1+ygpCuOQcHL24c1DaxQTqRmWjGMnZVko7s9hLvY7dEYzk8f77CsfJ/X6SE4m/CIeyIGNoixAV+Or43D5vmJBL/B9w6qiOujx0Af4O4/JA1zpSglyHz+N/QaYo8Xeplu8PVGc57FD2ONNKA/o9bXNo/IN18PavPk415/uZ6cmnh/NEK4GYSLteQBy7h+sUNb9KqJ9Qsk8P9duXlG1KF4Fd1PVAiSmrwgqLcvQPoOV0OLQS4OZxE2b4rBMYwzHgvUp42skzEz3WCLRiWyEFUpyn7IPrSMHbeo3jUIji1pzkpuVzpsdACd4435e4iuwl7ewFdioXwrDeyq7m2cic1CF
 dx6M5xju
 JgTo5i/hda9FVQ0vG2+8jtPZTX066y4bXLCe7g0cRshaN5Bh+MYzcvKbSFAVUddRGZ1kMAMFpOMGTpp/ZA3YkFinSomz/VZWdMFDcTkn8PLtBNJwasXaGdhzIVTzVVkSAg0rK0i7Ksto8kWUGb3LvQbqtUd5KC8VEVMqqYIq2VuKR6/B6go19FhMKXIuYkA+ODIFL6PZwzvA8AHWKM1J/oO+PSxFCIw5fasrBwlnFLS/0v6d8OBk2NLg0gf0pJ08AbKXnubecPus7iNIW8MwFLaapLffPdDMfTeNXCvGwe/yM9U71IbHux9TiBqx31tGMeDnXsKMEctz7QXuxp1i+Im9FV1CL8aXIOJH2pTdv4PndzHWP+eb0mdaJTYQ1DK8cVmUlSr5HjTPWFNK1zcfhUQN9wA2qGVkHzurUKEqCLOYdl8Hsv5OFy0s211xx05cVxPMyTOG07yClNxQ7xyXWf+xqm6O0OdctBR8sokNSJLhfKr7CX0AylA+Hp3k36Vbc6TRmi6flUZCWxaSvxKsPK6Ci0DpZ+TfZyOnpHlzGa8Iw4yUkSr/ZjtCyJYiZ1E3f2WYIbV6wqQcxOvNj/Op+27ZQN7u5QiZhUG6/NT6UqrYNrQbIQJLUZiEsuIOmqkbBhzMeEx4fbNLY7M1aTUwd7P/9JvVQHwVu2vnfwGV/myqJLnoqYZlxnkgpM548+oDgyFeQPW/YUjzdYGZT1kjLdBr9Y+vSFG9pAMT8QVHbTvbQiN5QPXpkb4X9BeAGh+PgzhbdGZIcAZDm6ynzOiP1Uc7tC4flGVJ/fBblFGKC/TL6KXyo46w3D5cx3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everybody,

Here are the notes from our Hypervisor Live Update call held on November 30.
These notes are intended to bring those who could not attend up to speed
and to keep the momentum going between meetings.

----->o-----
Upstream Review Overview (PCIe, tmpfs, IOMMU, VFIO, KHO & LUO)

* PCIe Core, Save State Refactor, tmpfs & VFIO P2P DMA Selftest (David M):
  - PCI Core Live Update v11: Merged into liveupdate/next
    (lu-pci-preservation), along with four follow-up fixup patches (mostly
    comment fixes plus one small bug fix on the freeze patch) applied by Mike
    Rapoport. All required tags are in place, and no further churn is
    expected ahead of the Linux 7.5 pull request:
    https://lore.kernel.org/all/20261118223704.3286085-1-dmatlack@google.com/
  - PCI Capability Save State Refactor v2: Prerequisite for Vipin Sharma's
    VFIO preservation series. Beyond light review from Pasha Tatashin, it
    still needs reviews from the live update group before David pings Bjorn
    Helgaas for Acks. Pranjal Shrivastava volunteered to review it, and Vipin
    will also prioritize reviewing it:
    https://lore.kernel.org/all/20261106004218.604799-1-dmatlack@google.com/
  - tmpfs File Preservation v5: A smaller revision compared to v4; most
    non-selftest patches already hold Reviewed-by/Acked-by tags from Pasha
    and Pratyush Yadav (only 1-2 patches remaining). Once internal reviews
    finish, David will give VFS maintainer Christian Brauner (who was
    supportive of the v4 approach) 1-2 weeks to reply before pinging him for
    an Ack:
    https://lore.kernel.org/all/20261123233924.3970932-1-dmatlack@google.com/
  - VFIO P2P DMA Selftest RFC: Nice-to-have test infrastructure that does not
    block current work; it will be useful when adding dma-buf preservation
    and peer-to-peer DMA across live update:
    https://lore.kernel.org/all/20261111192411.4133780-1-dmatlack@google.com/

* NVIDIA mlx5_core Non-VFIO Driver Live Update Interest: David Matlack and
  Samiullah Khawaja met before Thanksgiving with an NVIDIA engineer looking
  to propose upstream live update support directly in the mlx5_core kernel
  driver (non-VFIO), with a follow-up meeting planned for late this week or
  next week (Pranjal Shrivastava asked to join). Key points raised:
  - David and Pasha stressed that driver support must remain driven from
    userspace via LUO file preservation (e.g., a dedicated character device
    FD or generic PCI device FD) rather than introducing an opaque
    kernel-driver-only preservation model.
  - Pasha emphasized compatibility with Orphaned VMs as a key requirement.
  - Samiullah noted that because mlx5_core uses the kernel DMA API
    (dma_alloc_*) rather than VFIO, preservation may be trickier.
  - Pranjal asked why mlx5_vfio_pci cannot be used; David noted they are
    still evaluating the use case and will check whether Jason Gunthorpe is
    involved.

* IOMMU Persistence v8 & Landing Strategy (Samiullah Khawaja):
  https://lore.kernel.org/all/20261123044949.3610702-1-skhawaja@google.com/
  - In v8, Samiullah dropped the dependency on Vipin's VFIO series (basing on
    linux-next / targeting the iommu tree) and added an iommufd-only test to
    trigger preservation.
  - Removing the out-of-tree VFIO dependency unblocked Sashiko bot reviews,
    which caught three issues (one known style item and two others that
    Samiullah will fix in v9).
  - Landing strategy (discussed with Will Deacon): finish Reviewed-by tags on
    the core IOMMU subsystem and Intel VT-d patches first (most are already
    done via Baolu Lu, with 1-3 patches left after minor v8 tweaks), then
    ping Jason Gunthorpe on the iommufd plumbing patches. Pranjal noted that
    at LPC Jason deferred iommufd review to Nicolin Chen (who already did an
    initial pass finding only minor/style issues); Pranjal is reviewing v8 at
    highest priority and offered to nudge Nicolin for a second pass. The
    group aligned on targeting Linux 7.6.

* Early Session Freeze v6 & Linux Caretaker Decoupling (Pasha Tatashin):
  https://lore.kernel.org/all/20261118212845.2855249-1-pasha.tatashin@soleen.com/
  - Pasha received review comments from Mike Rapoport on
    LIVEUPDATE_SESSION_FREEZE v6 and will reply shortly.
  - Pasha is working on decoupling Read-Only KHO and Read-Only LUO from CPU
    preservation (a larger separate series expected from the team in roughly
    a month, needed to boot the Linux Caretaker cleanly) and will send an
    updated overall design proposal to the KVM and Live Update communities
    for the Linux Caretaker pivot.

* VFIO PCI Live Update v6 -> v7 (Vipin Sharma):
  https://lore.kernel.org/all/20261102153656.1431701-1-vipinsh@google.com/
  - Vipin is incorporating David Matlack's review feedback on v6 (including
    per-VFIO-context bit verification, restoring can_finish() to simplify the
    series, and smaller cleanups) and aims to send v7 by the end of this week
    or early next week.
  - For noiommu mode, the only remaining in-flight dependency is David's PCI
    capability save state refactor v2 (no IOMMU dependency), allowing VFIO
    and IOMMU to make progress independently.

* Other Upstream Updates & Logistics:
  - Pratyush Yadav was unable to attend; his kho: housekeeping patches 1-5
    and recent memfd_luo fixes (keep memfd frozen until finish v3 and don't
    use memfd_pin_folios() v4) have been applied. Deep dive on the KHO map
    RFC is deferred to the next call.
  - Chris Down: Pasha plans to invite Chris to the call; highlighted his
    KHO/LUO observability v2 series and recent KHO fixes:
    https://lore.kernel.org/all/cover.1795857773.git.chris@chrisdown.name/
  - Mike Rapoport: His recurring biweekly scheduling conflict has been
    resolved, and he will begin attending starting next meeting (Dec 14).
  - Debugfs sub_fdts removal (7.4-rc5): Merged into mainline, removing
    incoming sub-blob contents from debugfs to avoid unnecessary
    use-after-free risks caused by subsystem-managed lifetimes (sub-trees
    remain accessible via the base KHO tree if needed, and most subsystems
    now use C structs directly):
    https://lore.kernel.org/all/20261129084308.610545-1-rppt@kernel.org/
  - RISC-V KHO v4: Applied to liveupdate-7.5, bringing supported
    architectures to three (x86, arm64, RISC-V) with selftests updated
    accordingly. Going forward, changes should be tested across all three
    architectures:
    https://lore.kernel.org/all/20261118091603.979-1-cp0613@linux.alibaba.com/

----->o-----
Cross-Subsystem Versioning (kho_header_ser v4)

* Optional Features Debate: On v4, Pratyush Yadav and David Matlack are
  continuing a mailing-list debate on whether optional feature bits are
  needed at all. Resolution remains open on the list:
  https://lore.kernel.org/all/20261110050202.529473-1-tarunsahu@google.com/

* Default Policy vs. Collection Structs (memfd_luo_folio_ser, pci_dev_ser):
  Tarun Sahu asked whether homogeneous array/block element structs allocated
  separately from their parent (memfd_luo_folio_ser, pci_dev_ser) should
  carry their own kho_header_ser or rely on feature bits in their parent
  struct (memfd_luo_ser, pci_ser). David noted that per-element headers waste
  space on arrays and an extra intermediate collection header adds
  variable-length complexity when the parent header already carries feature
  bits. Pasha agreed to keep collections simple while avoiding a slide back
  to coarse global versioning. The group aligned on:
  - By default, standalone / pointer-referenced serialized structs carry
    their own kho_header_ser (e.g., arch-specific KVM vCPU structs).
  - Homogeneous element collections (such as kho_block arrays and folio
    arrays) are an explicit exception that share their parent struct's
    feature header, and must include a code comment explaining why the header
    is omitted and which parent struct owns their feature bits.
  - A shared collection header can be revisited later if an FLB collection is
    shared across multiple independent users.

* Error Code for Unsupported Required Features: When incoming state carries a
  required feature bit unknown to the new kernel, Tarun currently returns
  -EOPNOTSUPP, which LUO also returns when live update itself is unsupported.
  -EINVAL was viewed as too generic; Pasha leaned toward keeping -EOPNOTSUPP
  as the clearest fit while checking errno.h for any more specific code.

----->o-----
Oracle Engagement, QEMU Integration & Upstream IRC Channel

* Oracle Collaboration: Daniel Kiper (Oracle) joined to express Oracle's
  interest in joining the KHO/LUO effort and potentially contributing
  engineering resources, asking for a short list of gaps needing owners.

* Highest-Priority Gaps: Pasha highlighted QEMU integration for LUO
  file-based preservation (memfd, VFIO, IOMMU, and eventually KVM/vCPU state)
  as a major gap where Oracle could have strong impact alongside Google's
  Cloud Hypervisor / internal VMM work and community systemd work. Kernel
  patch reviews and upcoming Orphaned VMs / Linux Caretaker work were also
  noted.

* Follow-Up Thread: Daniel will start an offline email thread with Pasha
  Tatashin, David Matlack, Pratyush Yadav, and Mike Rapoport to build a
  prioritized short list of missing kernel and QEMU items.

* Upstream IRC Channel: In response to Daniel's question, Pasha agreed to
  create a dedicated upstream IRC channel and add it to MAINTAINERS.
  (Post-call update: Pasha posted a MAINTAINERS patch adding #liveupdate at
  irc://irc.oftc.net/liveupdate:
  https://lore.kernel.org/all/20261130195743.2953832-1-pasha.tatashin@soleen.com/)

----->o-----
Crusoe / Cloud Hypervisor Q&A (HugeTLB, VFIO/IOMMUFD UAPI & AMD-Vi)

* hugetlbfs vs. memfd / guest_memfd: Saravanan D (Crusoe) asked whether
  HugeTLB guest RAM preservation targets memfd or guest_memfd, noting Crusoe
  backs guest RAM directly with hugetlbfs. Pasha explained that upstream is
  prioritizing HugeTLB preservation via memfd first (Pratyush's ongoing
  groundwork). hugetlbfs itself is not currently scheduled, though extending
  memfd HugeTLB preservation to hugetlbfs should be straightforward once
  memfd support lands, and upstream contributions are welcome.

* VFIO / iommufd UAPI Consistency Across kexec: Having implemented VFIO
  device migration (STOP_COPY) in Cloud Hypervisor, Saravanan asked whether
  VFIO/iommufd UAPIs stay consistent across kernel versions for post-kexec
  replay. David Matlack and Samiullah Khawaja confirmed the UAPI is largely
  unchanged (mapping BARs, re-enabling interrupts, remapping guest memory /
  programming the new HWPT), with one extra iommufd step before LUO finish:
  replacing the preserved old HWPT with the newly created HWPT.

* AMD-Vi Preservation: Samiullah confirmed AMD engineers have an active
  AMD-Vi preservation RFC, and Pranjal Shrivastava shared the link in chat:
  https://lore.kernel.org/all/20261005064018.1558-1-Ankit.Soni@amd.com/

----->o-----
Guest Memory (guest_memfd), KVM vCPU & TDX Preservation RFC

* Local Implementation Ready for Rebase: Tarun Sahu reported that local
  end-to-end guest_memfd + KVM vCPU + TDX preservation is ready, awaiting
  stabilization of KHO map and kho_header_ser before rebasing and posting the
  RFC.

* Scope & Patch Ordering (TDX vs. Non-TDX): To keep the initial end-to-end
  flow RFC manageable for KVM maintainers, Tarun is scoping it to x86 + TDX
  only (deferring ARM CCA and AMD SEV-SNP), with smaller upstreamable series
  to be extracted afterward. On Tarun and Sagi Shahar's question of whether
  TDX patches should precede or follow non-TDX vCPU preservation (since
  preserving the TDX module retains firmware state, making TDX effectively a
  subset of non-TDX preservation), Pasha advised not to block the combined
  RFC on patch ordering—either order is fine to illustrate the flow, and
  ordering can be settled when extracting smaller series for merging.

----->o-----
Linux Caretaker Memory Mapping (lc-dmabuf Proposal)

* Unified dma-buf Exporter Interface: Pasha Tatashin and Samiullah Khawaja
  presented a proposal to use a dma-buf exporter API as the sole memory
  mapping interface inside the Linux Caretaker (LC) when resuming orphaned
  VMs (covering guest memory memfd, VFIO/PCI BARs, and other preserved
  memory). Because the LC has no struct folios for preserved host memory—only
  serialized PFN ranges in subsystem-internal formats—each backing provider
  can expose an LC dma-buf exporter that parses its preserved state and maps
  those PFNs.

* PCI BARs & mmap: Pranjal Shrivastava noted that the upstream VFIO dma-buf
  exporter does not currently support mmap (though a separate series may add
  it). Samiullah clarified that the LC exporter would provide mmap over
  preserved BAR PFNs for CPU MMU mappings in the LC, while the normal host
  kernel continues using existing VFIO BAR info getters (distinct from
  iommufd P2P DMA mappings).

* Confidential I/O: David Matlack noted that confidential BARs cannot be CPU
  mmap'd and will eventually require mapping an FD (dma-buf or guest_memfd
  backed by BAR PFNs, recalling an earlier RFC mentioned by Pranjal) directly
  into KVM; that upstream mechanism is not yet settled.

* Terminology Clarification ("Read-Only"): Responding to Pranjal's question
  about "read-only mmap", Samiullah and Pasha clarified that the underlying
  memory remains writable—only the KHO preserved metadata tree is read-only
  (the LC cannot preserve or unpreserve additional memory). Pasha proposed
  calling this lc-dmabuf (or similar) to avoid confusion.

* RFC Status: Answering Ackerley Tng in chat, Pasha confirmed there is no RFC
  yet; this proposal will be included in the upcoming Linux Caretaker design
  email.

----->o-----
Agenda Rotation for Next Meeting

* Deferred Topics First: Because Pratyush Yadav was absent and the Upstream
  Review Overview, Oracle/Crusoe discussions, KVM/TDX RFC check-in, and
  lc-dmabuf Linux Caretaker discussion filled the hour, KHO & Boot Memory
  (including the KHO map RFC), PowerPC/LoongArch/RISC-V KHO Support, and
  Resource Accounting & Session Handover remain at the start of the next
  call, followed by a new QEMU & Userspace VMM Integration item.

----->o-----
Action Items & Next Steps

Pasha:
* Reply to Mike Rapoport's review comments on LIVEUPDATE_SESSION_FREEZE v6.
* Send the updated Linux Caretaker overall design proposal (including the
  lc-dmabuf memory mapping approach) to the KVM and Live Update communities,
  and continue decoupling Read-Only KHO / Read-Only LUO from CPU
  preservation.
* Set up the dedicated #liveupdate upstream IRC channel and add it to
  MAINTAINERS (patch posted post-call).
* Reach out to invite Chris Down to the biweekly call.

David M:
* Collect group reviews on PCI capability save state refactor v2, then follow
  up with Bjorn Helgaas for Acks.
* Finish remaining 1-2 reviews on tmpfs preservation v5 and give Christian
  Brauner 1-2 weeks before pinging him for an Ack.
* Follow up with NVIDIA on the mlx5_core non-VFIO live update use case (add
  Pranjal Shrivastava to the next meeting and check whether Jason Gunthorpe
  is involved).

Samiullah:
* Address the issues flagged by Sashiko (and any remaining Baolu Lu feedback)
  on IOMMU persistence v8 and post v9.
* Continue coordinating landing strategy with Will Deacon, Baolu Lu, Nicolin
  Chen, and Jason Gunthorpe targeting Linux 7.6.

Pranjal:
* Review David Matlack's PCI capability save state refactor v2 series.
* Complete a high-priority review pass on Samiullah's IOMMU persistence v8
  and nudge Nicolin Chen for a second iommufd pass if needed.

Vipin:
* Address David Matlack's v6 feedback (per-context bit verification,
  restoring can_finish(), cleanups) and post VFIO PCI Live Update v7 by late
  this week or early next week.
* Prioritize reviewing David Matlack's PCI capability save state refactor v2
  series.

Tarun:
* Update kho_header_ser v5 with documented parent-header sharing for
  homogeneous collection structs (retaining per-struct headers by default),
  continue resolving the optional-features question with Pratyush Yadav and
  David Matlack, and finalize the errno choice (-EOPNOTSUPP vs. alternative).
* Rebase and post the combined x86 + TDX guest_memfd / KVM vCPU preservation
  RFC once KHO map and kho_header_ser stabilize.

Daniel:
* Start an email thread with Pasha Tatashin, David Matlack, Pratyush Yadav,
  and Mike Rapoport to build a prioritized short list of missing kernel and
  QEMU live update items.

The Group:
* Test new KHO/LUO changes across all three supported architectures (x86,
  arm64, RISC-V).
* Review tmpfs v5, PCI capability save state refactor v2, and IOMMU
  persistence v8.

----->o-----

Next meeting will be on Monday, December 14 at 8am PST (UTC-8), everybody is
welcome!

Join Here: https://meet.google.com/rjn-dmzu-hgq

Please let me know if you'd like to propose additional topics for
discussion, thank you!

Note: We have a new mailing list specifically for live update kernel
development topics at liveupdate@lists.linux.dev. To subscribe, send an email
to liveupdate+subscribe@lists.linux.dev.

Best regards,
Pasha

