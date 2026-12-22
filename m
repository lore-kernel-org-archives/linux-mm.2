Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DF90606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRshoy77
Received: by kanga.kvack.org (Postfix)
	id 2CEE96B00EF; Tue, 22 Dec 2026 16:06:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A5576B05B4; Tue, 22 Dec 2026 16:06:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BC576B05B5; Tue, 22 Dec 2026 16:06:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EAEF96B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:06:01 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 74B6AA9BF5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:06:01 +0000 (UTC)
X-FDA: 85572851322.12.3C3C25F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id D23BD14000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:05:59 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRshoy77;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797973560;
	b=nNw50jQ+ZzLz0PzQXTU3Bh3G1pNgVwKDrr0nh0u6fIUTvPsT2VY0i61otrYRRtGyzjtfkE
	734u9UC7wI+W8wy0Mq8/LwsT4h8AlF2dScs6h+3DQ9UwrWpqT3u9TUlxPgIX4tY97SffER
	40JFynfBrDH/Mspa/nVgeAyVwCcWKNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797973560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=L8BQrgy2BnZEN3YA++b6rIXqhH6DUjJKx5sJ1f7ZB+E=;
	b=QOddKkufSUMO3BhHIhkPWq+a6HoQla/5VBBvvIgxQXD4CQ7LQNsTYanGOS4Zm9FtIk9SYy
	KS2Pn1GFokQBkHvnUy95QP3Pwp8LyypBOMutw7LApmDV2vY7YRzRRk+kCSwXHskHLAuvaz
	/i3yc8iCfa0u2jaeMnwHRwqaS2knzW8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRshoy77;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 400486020D;
	Tue, 22 Dec 2026 21:05:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A790E1F000DA;
	Tue, 22 Dec 2026 21:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973559;
	bh=L8BQrgy2BnZEN3YA++b6rIXqhH6DUjJKx5sJ1f7ZB+E=;
	h=From:To:Subject:Date;
	b=IRshoy77g1vxLTcRGWTsZIvsQOpCADhoa99tc6FITN+u+7GZbth20Lwb97JMvxf7v
	 S8JumJhMkaRV3rZDcoU6yBAx/F/NvAb+ZyvEIUVHm+rNdyDEeXSK9AIxYkxDxmGCyf
	 1IbOE6YCGjvqcXj07CwDk6Cwx+ieKs2XUChdelKCjOSI/wHHBKcOCPrjOzacxgJtvv
	 fkIabesDg1zVazTzPvrms//heSMi7Cq6COBEgcSCXaZKdCr7GzEqm0NK+GceDwn/YX
	 /c35seIVPzVvMNKXI6DHnDUj25gMh7QfPkED24VCe+6cpVl8FLkcry0U5WU5Zm/7iw
	 htcWlUocGYH/A==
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
	Dongli Zhang <dongli.zhang@oracle.com>,
	Saravanan D <saravanand@crusoe.ai>,
	Pranjal Shrivastava <praan@google.com>,
	Ackerley Tng <ackerleytng@google.com>,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [Hypervisor Live Update] Notes from December 14, 2026
Date: Tue, 22 Dec 2026 16:05:50 -0500
Message-ID: <20261222210554.2712385-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D23BD14000F
X-Stat-Signature: 81aiz7by1paubwg36xmmxw8ofsfiaq3n
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797973559-710141
X-HE-Meta: U2FsdGVkX1912t39BU9HDywjMJqU4LSozMcRTWeK/SSD1lhNipVGrViOXAU+liiIPcTB85wfiMvMzWoXwNBsS0ABQVoHJEiTxejy/HM5L2dgJsmudxu9hI9/nJk7uxfv9Kew+HkmuxIGh1FLa8Mrawukg8VxZn48eBV3DGEdhHezfgpvl7ln0LWML+bFWeMq2h2odp3jW6mJ8xz9yx8O1c0FJ161TITvZiUyXAH7B80my9FZPlds8yFOlgc/3E159/kk/Ggo7MmigcDtNGUBSi7Mrb5pljqyGIt0XI9tQUxLvE34b+Kzel299SZC1BSJXlFmVJwQquDBEbjlDeSgsBbC4VcQ15o0JOEIm8mAsTLD7o3WuOqlkdDuI+N2b0BhIjxar9MVbXvWpP2q8DVurugtbnmvjG+fRRzoAtUxuwlOUHtFxfGa/OmYUK+KVgIEgXEdZ+PRw4hNcCYT+bAiyWXSHhtlyHYrd59jEfRYSL9yZth5ERotXmTxUVZrgDOgSj7ohVaUyBpBA0u2PM9dSev1XTp73X5TMNjpdBpKUOKPrTVQleV+CZ2bfjR8Nrrxuax2C9x/8pmZhHUUIL9qO+wquTG3RKHpkWvqvNhFvgluCigjpiDXhDG/Im5Z4lxLSTk8vcxVURPSjFWqAEp4GsXuQTwzApohxaRcMt6Ra2ny3gbtST/iHOWhmeOfoewDlXlAs7u+ecb4v22wBYSmaZNrkS9IW9W/e0YkIWWfMftA/lbuJiQzd8Z+OIQcVo7il+DvwHfdjsDIdG91JRd35ijElxUFvkoC+t2LSTESvhfqC57LD66UJDK8gKz+43g/Wjmdifmdz7PlBvtMxdNMa9TDbz5znh8ud/AqiVKmHuh06aWSFfQHblCOp9GxuR9lTmxV/+OYfXlh8SB/UN9sT4Ng5HDt6paI7LQxowiBOofZtZwCyeLxOdygKSKfyiof//g9TXt2M7eT2vlBUPY
 HUGGIfpq
 aXR3/i61YGcGBtB9o3cNvtm2ss9T0yObyqUOi+xDilhAFM2pE1EXufqWa8yiVWeKQpfGGIBjedvaD4QlGckzzKylkH1qqMmOmtqgamKW76sRkstLyjJDtNwweXvpc5+Qb3j7SSonAFENDr9i6Gg4NEIoE1DVQ2o79G1BLR0q6qzpjPiZAbKOd1YubcsbPDP/ujdeolihAAlZOKK+dnPOPsx7yAM8S6aab/dlcp2VMk6pSi47heRdshdrbra28WtjRvhKIIifbS+gOEKMqoyLF7dnRv8EqeN3BepwJCMlxdrDthKqQunYoxirL1VzQnirgQ/rHzb8ZyCiBXzuh4oA8stnzLFbSUE7bfA2kbPhgS8Thk3Wafn2QSqDQMLcGeOCEWnSuJ7oMrmjHZhLE5DPke+sYZDIEOSIHTG50H+G9I/adfFXxR+TwzTdRHz77RjKg8SKhJTnSKZ1RAv5Br5CDESo/PjRcI/tfOLGm4cN/a9SMZTAXy4j5bxbB7bI70YcVXMZam8nsNmsShDQMLox3uLUj4ZZWzqagyxeA+p9pWxhL0Y7BrHOGs159V/tc4A16OVpzLjXmEAMJtv4ETJjDZ+eE25klM7bEYMKIKEIW5aPAUY+GjKTRIAndQREks++Ehj+pOU5MlL24VY06RXA0grNzzCJ9xX4K1Khs6BByAnBD3Gbe6R2hGRN+DJSAw4/DjfpgwYafkIlM1EjvQuiI2tAVOMX4UnP2YGOXK/YTqdOTs0ChJEwbc4Ejc7g3Z4up2piukOitCHSCA0YnzPWpex2NPVqow3zpq5Bb7EJw+9cME87k4vj9MW6W32blLYxlqfIRQ6Fi2Z0oSo+xVj02Qr/EqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everybody,

Here are the notes from our Hypervisor Live Update call held on December 14.
These notes are intended to bring those who could not attend up to speed
and to keep the momentum going between meetings.

----->o-----
Announcements & Schedule

* LSF/MM/BPF 2027: Call for Proposals is open for April 27-29, 2027 in
  Porto, Portugal (invitation request deadline is January 27, 2027). KHO,
  MM, and live update topic proposals can be submitted via the CFP thread:
  https://lore.kernel.org/all/20261119-lsfmm-2027-cfp-b7edcf7eee48@brauner/

* Dedicated Mailing List & IRC: The new liveupdate@lists.linux.dev mailing
  list is active (moving live update discussions off kexec@lists.infradead.org
  onto a dedicated list), alongside the #liveupdate IRC channel
  (irc://irc.oftc.net/liveupdate) requested at the previous call.

* Holiday Break: We are skipping the December 28 call for the holidays. The
  next meeting will be on Monday, January 11, 2027 at 8am PST (UTC-8).

----->o-----
Upstream Review Overview (PCIe, tmpfs, IOMMU, KHO & LUO)

* PCIe Core Selftests, tmpfs & Save State Refactor (David M):
  - PCI Live Update Selftests (00/18 -> v2): Most discussion over the prior
    two weeks centered on patch 1/18, which exports
    liveupdate_register_file_handler() and
    liveupdate_unregister_file_handler() for modules. Christoph Hellwig
    argued the export is unsafe. Although the selftest driver itself could
    be built in, iommufd and vfio-pci need the same exports. Pasha advised
    keeping the patch in v2: KHO already exports preservation functions, and
    if an attacker can load a malicious kernel module, the running kernel
    (and thus kexec and live update) is already compromised and cannot
    safely act as a bootloader for the next kernel:
    https://lore.kernel.org/all/20261202003955.3607156-1-dmatlack@google.com/
    (Post-call update: David posted v2 on December 14:
    https://lore.kernel.org/all/20261214182938.3188494-1-dmatlack@google.com/)
  - tmpfs File Preservation (v5 -> v6): Quiet since the previous call until
    Pasha's December 13 review pass, which left only minor feedback:
    tightening the naming of the new global helper functions so they clearly
    reflect retrieve-only scope (rather than sounding like LUO can track or
    claim arbitrary files anywhere) and folding tracking into that path with
    a small tweak to the LUO arguments. David will prepare v6:
    https://lore.kernel.org/all/20261123233924.3970932-1-dmatlack@google.com/
  - PCI Capability Save State Refactor (v2 -> v3): Received thorough reviews
    from Lukas Wunner on the PCI core side; David is preparing v3 for early
    this week:
    https://lore.kernel.org/all/20261106004218.604799-1-dmatlack@google.com/
    (Post-call update: David posted v3 00/20 on December 15:
    https://lore.kernel.org/all/20261215215406.985352-1-dmatlack@google.com/)

* VFIO SR-IOV Preservation & Cross-Session Dependencies:
  - Responding to Dongli Zhang's question on whether future SR-IOV
    preservation belongs in PCI or VFIO, David Matlack and Vipin Sharma
    confirmed changes are needed in both (as well as LUO):
    * PCI core: Preserving a VF is currently rejected. Supporting it
      requires dependency tracking to ensure a VF is only preserved while
      its PF is also preserved, plus preserving the SR-IOV capability on the
      PF (today SR-IOV is reinitialized during post-kexec enumeration).
    * VFIO: Needs SR-IOV PF/VF enablement and preservation support
      (including VF token handling), planned after noiommu mode lands.
    * LUO cross-session lifetime: Samiullah Khawaja noted a PF and VF may be
      preserved in different LUO sessions, risking the PF session closing
      and unpreserving the PF while the VF stays preserved. Rather than
      checking strictly at global kexec freeze, the group aligned on
      checking at VF freeze time that the PF is already frozen. Pasha noted
      that because early session freeze has both uncommitted (still closable
      and unpreservable) and one-way committed modes, the PF must be both
      frozen and committed.

* IOMMU Persistence v9 -> v10, ATS, Hitless Switch & Target Release
  (Samiullah Khawaja):
  https://lore.kernel.org/all/20261214011648.1324877-1-skhawaja@google.com/
  - v9 & Orthogonal Fixes: Samiullah posted v9 addressing prior reviews.
    While preparing v9, he identified three separate orthogonal fixes and
    cleanups to send outside the main series: a LUO race between module
    registration and file handler registration (found by Sashiko), an i_size
    race in memfd_pin_folios(), and an Intel VT-d cleanup. Initial Sashiko
    reviews on v9 flagged documentation context, minor performance
    improvements, and corner cases, which Samiullah plans to fold into v10
    next week. (Post-call update: Samiullah posted the memfd_pin_folios()
    fix and VT-d cleanup on December 14, and a separate LUO FLB file-count
    serialization patch on December 16.)
  - ATS Support: Answering Saravanan D, Samiullah confirmed ATS support was
    intentionally excluded from this series to keep scope bounded; he has a
    local implementation and will send it separately later.
  - Hitless Page Table Switch vs. Adopting Old Page Tables: Testing
    PCI/VFIO/IOMMU preservation in QEMU cpr-luo for a PF device, Dongli
    Zhang asked whether—if kexec downtime were only 0-2 seconds—adopting the
    preserved DMA page tables directly would outperform switching to newly
    created ones. Samiullah and Pasha explained that the preserved IOMMU
    mappings and DMA page tables remain active serving DMA across kexec and
    during VMM bring-up until finish. Adopting them would require adopting
    extensive prior-kernel software state, whereas userspace already
    rebuilds its mappings, page pins, and HWPTs during VMM bring-up either
    way. The hitless switch only updates hardware context entries (or stream
    table entries) to point to the new page table—independent of VM memory
    size (1 GB vs. 300 GB)—keeping switch downtime near zero (expected under
    1 ms), even without the Caretaker.
  - Target Kernel Release & iommufd Review: After initially mentioning 7.5
    (possibly slipping to 7.6), Pasha and Mike Rapoport noted Linux 7.4 is
    at -rc7 (with the 7.5 merge window over Christmas) and the Linux 7.6
    cycle starts in early January. Maintainers will want a series of this
    size soaking in linux-next early in the cycle, so the group targeted
    January / Linux 7.6. Two major patches still lack Reviewed-by tags (with
    only minor comments left). Although Will Deacon advised finishing
    subsystem and driver tags before checking with Jason Gunthorpe on the
    iommufd plumbing patches, Pasha encouraged Samiullah to ping Jason now
    rather than waiting. (Post-call update: Mike sent the liveupdate-v7.5-rc1
    pull request on December 20, including PCI Core Live Update and RISC-V
    KHO:
    https://lore.kernel.org/all/20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt/)

* OrphanVM / Linux Caretaker RFC v2 (Pasha Tatashin):
  https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/
  - Posted the updated RFC v2 design using a Linux kernel as the Caretaker
    to host orphaned VMs while the main host kernel reboots. Internal
    discussion with Sean Christopherson was positive on the overall approach
    (noting it is clearly needed without expected conceptual pushback), with
    advice to engage x86 maintainers early on CPU preservation where the
    most scrutiny is expected.

* KHO/LUO Observability, extmem, Bootmem Sizing & Distro Defaults (Mike
  Rapoport, Pasha Tatashin):
  - Tarun Sahu, Chris Down, and Pratyush Yadav were unable to attend, so
    Tarun's items (kho_header_ser, CMA OOM RFC, memfd_luo OOM-killer
    avoidance) were skipped for the call.
  - KHO/LUO Observability (sysfs): Mike and Pasha aligned that sysfs is
    reasonable for LUO (since it is tied to stable UAPI), while KHO should
    avoid sysfs for now except possibly a minimal global enabled/disabled
    indicator. Pasha will review Chris's next revision more closely:
    https://lore.kernel.org/all/cover.1795857773.git.chris@chrisdown.name/
    (Post-call update: Chris posted v3 0/8 on December 20:
    https://lore.kernel.org/all/cover.1797802756.git.chris@chrisdown.name/)
  - NUMA-Aware Boot Memory Carving (extmem): The command-line carve-out RFC
    is currently stalled after pushback from both MM (David Hildenbrand) and
    x86 (Dave Hansen) maintainers; waiting on a new approach:
    https://lore.kernel.org/all/20261202001946.1226273-1-suseendranb@google.com/
  - KHO Runtime Disable & Distro Defaults: Mike noted Avi Kivity's
    runtime-disable v4 series will not fly. The root cause was Ubuntu not
    merely compiling KHO in, but enabling KHO by default in 26.04 builds
    (later disabled in 26.10, which will flow back to 26.04 via its kernel
    update). That thread prompted Mike's patch clarifying that KHO is an
    expert feature (applied for 7.5):
    https://lore.kernel.org/all/20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com/
    https://lore.kernel.org/all/20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org/
  - Bootmem Flexibility & hugetlb_cma: To minimize bootmem overhead, Pasha
    suggested starting with a small pre-reserved region and growing it
    dynamically (similar in spirit to deferred struct page initialization,
    using the KHO tree on subsequent boots); Mike noted the core tradeoff is
    guaranteeing contiguous memory while still keeping it usable as normal
    memory, and said Pratyush or Chris may explore that direction. On
    hugetlb_cma (Chris Down's RFC v2), both Meta and Google hit KHO
    interactions with hugetlb_cma; Mike felt the current patches are not
    there yet, though the direction is right and making them coexist cleanly
    will remove several issues.
  - Other Upstream Patches:
    * Long Wei's memfd_luo post-preserve sealing v2: Pasha reiterated seals
      should simply be disallowed while preserved, noting Pratyush's ongoing
      memfd freeze work should align with this (deferred until Pratyush
      returns):
      https://lore.kernel.org/all/20261130023247.2728481-1-longwei27@huawei.com/
      (Post-call update: Long Wei posted v3-v5 rejecting F_ADD_SEALS while
      preserved.)
    * Lorenzo Stoakes's MAINTAINERS cleanup v2 removed inactive KHO reviewer
      Alexander Graf:
      https://lore.kernel.org/all/20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org/
    * Han Gao's RISC-V kexec_file CMA fixes were noted as general kexec work
      outside live update scope.
    * Sasha Levin's <termios.h> selftest fix and Nevzat Kutay Aydogdu's
      KSFT_SKIP fix (applied by Pasha on December 13) were briefly noted.

----->o-----
AWS Collaboration: CPU Preservation, Spin-Wait RFC & Parallel Hotplug

* Introduction & Proposal (Damian Dinoiu, AWS): Damian (AWS, Germany) joined
  after reviewing OrphanVM RFC v2 and offered to contribute to parallel CPU
  hotplug (including scheduler domain rebuild optimizations applicable to
  normal kexec and CPU preservation) and to help fast-track CPU
  preservation.

* Spin-Wait Workload RFC: Damian plans to post an RFC this week implementing
  a minimal spin-wait workload on top of a subset of Pasha's RFC v1 CPU
  preservation patches. The goal is to avoid the firmware round-trip on ARM
  and provide a small, useful workload for CPU preservation (potentially
  usable with plain kexec without LUO) without waiting on the full
  Caretaker.

* Internal Progress & Performance: Pasha shared that Google's internal CPU
  preservation implementation is significantly further along than RFC v1 and
  working in testing, preserving ~500 physical CPUs in under 50 ms on x86
  (Intel/AMD) and ARM (also bypassing firmware on ARM). Because standard CPU
  hotplug APIs are fixed, parallelization is done inside LUO's CPU
  preservation path while relaxing certain hotplug assumptions.

* Upstreaming Scope & Collaboration: Pasha estimated the baseline CPU
  preservation series at roughly ~4,000 lines of code (before
  parallelization and hotplug optimizations, which will be a separate,
  longer effort). Echoing Sean Christopherson's advice to line up reviewers,
  Pasha welcomed cross-company review and collaboration across x86 and ARM,
  and offered to connect Damian with the Google engineer leading CPU
  preservation upstreaming.

----->o-----
Oracle Follow-Up & Linux Caretaker Management-Gap PF Handling

* Oracle Follow-Up (Daniel Kiper, David M): Daniel Kiper (Oracle) noted that
  Oracle internally decided to pick up an item from David Matlack's earlier
  proposal (correcting himself after saying "PCI core") and asked David to
  check his message on #liveupdate IRC to continue with details.

* Mellanox PF Drivers During the Management Gap (Saravanan D, Pasha,
  David M): Saravanan D (Crusoe) asked how VFs stay functional during the
  Caretaker management gap when no host PF driver is running—specifically
  citing Mellanox NICs, which have limited on-chip SRAM and issue
  steady-state requests to the PF driver to allocate host memory and offload
  state (e.g., when creating RDMA objects inside a VM). Pasha explained that
  the Caretaker runs without PCI/VFIO subsystems or host drivers; VFs keep
  operating via preserved DMA mappings and PCI BAR mappings exposed to an
  enlightened VMM via the lc-dmabuf exporter in RFC v2. If a PF driver must
  actively participate during steady state, that PF itself must be assigned
  to a VM as well—noting this may not be trivial depending on driver and
  firmware, though it is an approach previously worked out with NVIDIA.
  (Post-call update: Saravanan followed up on the OrphanVM RFC v2 thread on
  December 14 to continue the discussion on-list.)

----->o-----
Agenda Rotation for Next Meeting

* Deferred Topics First: Because Pratyush Yadav, Tarun Sahu, and Chris Down
  were unable to attend and the Upstream Review Overview plus open-floor
  discussions (AWS CPU preservation collaboration, Oracle IRC follow-up, and
  Caretaker management-gap PF handling) filled the session (ending ~10
  minutes early), the rotating workstreams retain their order starting with
  KHO & Boot Memory (including the KHO map RFC), PowerPC/LoongArch/RISC-V
  KHO Support, Resource Accounting & Session Handover, and QEMU & Userspace
  VMM Integration on the January 11 call.

----->o-----
Action Items & Next Steps

David M:
* Prepare and send PCI Live Update selftests v2, keeping patch 1/18
  exporting LUO file handler registration symbols (posted post-call on
  December 14).
* Address Pasha's feedback on tmpfs file preservation v5 (tighten global
  helper naming for retrieve-only scope and fold in tracking/argument
  tweaks) and prepare v6.
* Address Lukas Wunner's reviews on PCI capability save state refactor v2
  and send v3 (posted post-call on December 15).
* Check Daniel Kiper's message on #liveupdate IRC and share details on the
  work item Oracle picked up.

Samiullah:
* Send the three orthogonal fixes/cleanups separately from IOMMU v10 (LUO
  module vs. file handler registration race, memfd_pin_folios() i_size race,
  and Intel VT-d cleanup; memfd_pin_folios() and VT-d patches posted
  post-call on December 14, and FLB file-count serialization posted
  December 16).
* Address Sashiko's v9 findings (documentation context, performance, corner
  cases) and send IOMMU persistence v10 next week, targeting Linux 7.6
  (soaking in linux-next in January).
* Ping Jason Gunthorpe now regarding review and landing strategy for the
  iommufd plumbing patches rather than waiting for all subsystem/driver
  tags.

Pasha:
* Connect Damian Dinoiu (AWS) with the Google engineer working on
  upstreaming CPU preservation and parallelization.
* Review the next revision (v3) of Chris Down's KHO/LUO observability series
  closely once posted (v3 posted December 20).

Damian:
* Post the RFC for the minimal spin-wait workload built on a subset of
  Pasha's RFC v1 CPU preservation patches.

The Group:
* Consider submitting live update, KHO, and MM topic proposals for
  LSF/MM/BPF 2027 before the January 27, 2027 deadline.
* Cc liveupdate@lists.linux.dev on new live update submissions.

----->o-----

Next meeting will be on Monday, January 11 at 8am PST (UTC-8), everybody is
welcome!

Join Here: https://meet.google.com/rjn-dmzu-hgq

Please let me know if you'd like to propose additional topics for
discussion, thank you!

Best regards,
Pasha

