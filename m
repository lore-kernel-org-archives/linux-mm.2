Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C870A606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UHhPxBwy
Received: by kanga.kvack.org (Postfix)
	id E5EE06B05B4; Wed, 16 Dec 2026 04:55:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0F7E6B05B5; Wed, 16 Dec 2026 04:55:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D25986B05B6; Wed, 16 Dec 2026 04:55:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 623896B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:55:35 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F11B78097B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:55:34 +0000 (UTC)
X-FDA: 85549388988.28.03DCE0B
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	by imf18.hostedemail.com (Postfix) with ESMTP id BE5641C0009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:55:32 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=UHhPxBwy;
	spf=pass (imf18.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 34.218.115.239 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797414933;
	b=D7xr5aitiPK48gzk3G+nmaLbqK9uDPnob9lmWUfOVWr/jgIiI2xa+Wp3sL3y3od60EQbbu
	Yamrfk3EA/hLPwU/JOprc/1wOZU+tJS43tD08PQXxjlnVYSqjR20IrfL90i+yTaR3x3EM0
	PjEQLejAyLI0YMGi+wgyRSjWIEYgYZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797414933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=c7QocI3XKCp3fN5AtAozsxMTvbQKTiWKP5Zp8UHGfEY=;
	b=Rv6bydLfotVr9B0X96T6Wx5+2g+6iaqrXPeM8V4o+0x0VkYpIR05/AfvToIpvCxkD78xPZ
	2y58z+5zypVsydBXhfu3zOPEDO7EtD8Mj4esVMBKK1LcWGzswgpjjMOeRnKpIOXPg6omyP
	ZdjTOSUjQ/rqhYky0pRzHbkfh691MGY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=UHhPxBwy;
	spf=pass (imf18.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 34.218.115.239 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797414932; x=1828950932;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=c7QocI3XKCp3fN5AtAozsxMTvbQKTiWKP5Zp8UHGfEY=;
  b=UHhPxBwyw/lm8nOq5GOLlaFU6Sj91dHEaorFPpUSGnpBPXpsvsA8gteC
   YlvviaLxmAYcHeyDoMrqr7W+2EZ6RTocCRZkdr/RVLBFcLfBEQHHjTUtO
   Ll+CpJUWNuey9pC+1jTmt4Qqj93P4R1Dn2fmNV1hB2r7/3Fz0qBhiY5l5
   8UNifM6zB0IsoX7s3zl7Je+0nCvqRVvSF21YUa61lexRA9HKGGM1BVUnI
   BB6F8wOLkyPGzGIbZ736oWL0/Q+rS01G1LIO6vd/KZLphKnCnGtRRuNpc
   LyDlx2Wxipnnb7KsVO6SV7wyP1PH/kgpuShtNXU70I/SMTuksyP7yS40o
   A==;
X-CSE-ConnectionGUID: tpTI2r//SBaT3gfHYxq2zg==
X-CSE-MsgGUID: Uh/e016HTjSdVhxn93IzDw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36949746"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:55:29 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:22612]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id 3aef8c6a-9114-4bdf-b73e-ad1e7f0e39f1; Wed, 16 Dec 2026 09:55:28 +0000 (UTC)
X-Farcaster-Flow-ID: 3aef8c6a-9114-4bdf-b73e-ad1e7f0e39f1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:55:28 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:55:24 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 00/40] nitro_enclaves: Add support for Nitro Sandboxes
Date: Wed, 16 Dec 2026 09:54:36 +0000
Message-ID: <cover.1797062402.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE5641C0009
X-Stat-Signature: ctpft3yjgq37id8fxo9z1j9cwboaccbw
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797414932-729412
X-HE-Meta: U2FsdGVkX18d4PNCmBhgP4TckY2AKXOS6CDHTeuMLed+FYVnTPmlBvuB30HdxPxHJMNtqosGClbVvtSJtYxIkPRumsfyQc1Tq93JAtlExTO/ny4kYoofO1l81X3v4nK9JKg9bMhCyoOnCQJmM9+y+BvRAuVWqDKduJPWQ3lIuMNjK88x4akUM8P4/YdfPM84XJn8Ibktus/+7ECcwFAzcVUpMEh2eUIEpMtyLdnOCN/tEdFkWsad1P/do8shXJBCqjQVywgP87sR1PfB6+gglre+SeM0Psp9jz4S06PHcKCWIaWyuRsU/VZo7ANcGF8fgkQhuXZFj4Ac0lWbm5kw6Pz44M1OrZvkKGeXqhPVctrqNQCVbNbLge4VL21H82wPlvaPQyFYNXsgQANfUUzjKcFiQbm3z8zn4v2CRq0fIobZMkwWUwHbA0Y83VKT97tFJB/QzVvKbWuL9KL3vY92TPl3HPqZzvi5PpOf592jv1y7Qkvulr5chO6JuAbz5mYQQ+yPE8xvTpJd690Pepkbo0jT8vp/NwplngFsYfrYAsEyjWmz19bXcMoG5zq1vTqZt3c9QhEG1Yre93dLHZfj8b9S/ji+hZTEVTosY2RbtpF+gFdSKtvqBtyq1CwUAJbIVaHfMUNc76KgITFabfyGZsDQm7ECtqacA/qiPj0GmD08grRJZ397mA48hPoWn/tVIp4Yuf2aGv8PFzuI4gzwkolwvztlGTLcqrPI8rh42IEZJBhI+VZYzYlj0EpXs2FUHJfy4qer7h923UQr0r4xZLNZqPzMom/LXiTxhW1E3IJc2s4hIKg/6Iw3k+DE30Do0lWKx4cEeY00SXfvc8Vmuta4gBrVEsPMym7ilbDm81bjjnYfh6wyJre3jdacaRhS5SWAOOJ9Jm9Y5ONwTv3YhWj/Q3QiaNECMJeZKaV9BIbre6NoUSGGuyMFlpH9MeShCdlAJ74hR4XSoXJcEjS
 ZX47BMfe
 UlcbTMsxpgL0WVTP2xqLX8iYD1ZUglvuRljV6O/yalxM3qaxzbXQxc6Nw+URswGQ5t9hRLwbBPoiwfBED3A0cpl3vdCvrjYEMSXF029OSXyd8Pu12CPHqjdQRsB5uoZqQdAcHnStSx+TF075pbSbdhMhB0/HK0e9WUz82IpXkCoUzIG9PUm1y57E8mRUqThucJH9Ma1l7C3IQdMlFX/ufSjbb4NOVrcUsD7S1iIvaXvEi/vOZz7qnHvwzg9C3Kh8MzP2gZ13ggefKNuM6F+Yq4P4E6i1c+qji1acrBGY3G1oFkZCvAuCExNzjkbHGagDPQ671x+tTq8f46j2jrC+qPwTqBrv/rqLLTd8UMuTkAWwafsSlqp1XJHWfgdIB313JlSMhlBtZ1IiTwYfcFbdixAukp50TXRQHDKTAJuOIhsPQ0MhtXkNdOOP7jdW1nYUrxqMJfyDcobFtDxmEOyHXeobKwe4d+LIm04+RbikI6E3O9jMzwFMXJQn445107pHTnmCbb8cg9sD3f+RJFQLWI9GNl9l8YwbTXvvEzjYW5ldjun7NNcxHIeB41bEiuhAufvIa37dB6f1T1A+Vx0HOWsYK72vblArBiU1eGuW2tAgmqB3U4FV0gvfOZgDp3QXIz3ymHhcXhB5R26ySLJyKN9bIJvrSJFedslf4hGORfcfx060YYbz+N0bCoGpM8serqF5xbpYpiJ1+JBOyNyFaIljMh5QeX7sbJTihhn1dCLqQEY36jzDW7UTgx2maLeS8jYikIjwD/dHQrm4WOO5jSl0YLRRpOBgKW/FsNszDG5SH/CHJvftzNNBdHWtFMbXE7+HdMrGVWLdmY0aX4f9xvKn2cNh5WvRaaN1kb1y0i1+oLyU2fgUXQymlgVWcmzTfsfTslmd6kTzB1BwwOIgp37nPt94wdu87IP9r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nitro Sandboxes [1] are a new EC2 feature that build on top of the
technical foundations of Nitro Enclaves - an EC2 feature that allows
you to spawn a virtio-vsock-only VM sibling constructed out of resources
donated by the VM you execute in.

Nitro Sandboxes build on that concept and the same hypervisor interface,
but add the ability to implement virtio devices in the parent, run vCPUs
oversubscribed, add device hotplug support and allow to spawn a sandbox
without attestation, but shared memory. They also boot a full EC2-like VM
that runs with a UEFI stack and executes the EIF-wrapped kernel as UEFI
executable.

In combination, Nitro Sandboxes provide a way to create a confidential
compute VM for almost all workloads, but without the biggest gaps that
other confidential compute offerings have: The parent has no timing
control and the parent also has no control over the base device model,
such as timers, PCIe, UART, etc. All base devices are implemented in
Nitro.

This series adds parent-side support for Nitro Sandboxes to the
nitro_enclaves driver.

This supports adds a few non-obvious technical foundations:

guest_memfd like CMA allocator - With Nitro Enclaves, memory came from
hugetlbfs and user space maintained visibility into it. That led to a
few problems. With this new enablement, we add a guest_memfd like
allocator that seeds from CMA, allows the parent to seed the EIF before
hand-over and then loses any mechanism to access donated memory. Thanks
to CMA, it also provides much larger contiguous chunks than 2M huge pages.

Virtio notifications - To implement virtio in the parent, we need to
handle notifications in both directions. Parent to sandbox goes through
a BAR write; sandbox to parent through multiplexed IRQs. We provide
eventfd support in both directions, which also enables vhost support.

NUMA - With Nitro Sandboxes, NUMA became a first class citizen and all
APIs now support NUMA targeting.

Memory Donations - Every sandbox requires hypervisor memory. To allow
for a larger scale of sandboxes you can run, we add a way to donate
memory from the parent to the hypervisor. The user visible effect of
that is that there is a slot limit sysfs file which you can increase.
On write, we allocate physically contiguous CMA memory and donate it.

This series depends on v3 of "nitro_enclaves: Fix enclave release, command
retries and the CPU pool", which I posted earlier at
https://lore.kernel.org/r/cover.1797062400.git.graf@amazon.com

I used Kiro, an AI coding assistant running Claude Opus and GPT models,
to draft the initial code and patch descritptions.

I validated all new functionality on x86_64 and arm64 as well as ensured
that Nitro Enclaves are still fully functional after this patch series.

[1] https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html

Alex

Changes in v2:

  - Rebase onto v7.4-rc6
  - Allow NE_ALLOC_MEMORY on a running enclave
  - Say "flags" instead of "flag word" in the uapi header
  - Rebase onto the reworked CPU pool fixes (Sashiko)
  - Say the slot pool granule size in the donation patch
  - Charge NE_ALLOC_MEMORY to the user instead of to the mm
  - Copy from user space before taking a lock the event worker waits for
  - Show slot_pool only on a device with a slot pool, and make limit root
    only
  - Refuse NE_SET_INFO_PAGE, NE_ADD_DEVICE and NE_UPDATE_DEVICE_CONFIG on a
    slot without NE_ENCLAVE_PCIE_MODE

v1: https://lore.kernel.org/r/cover.1794300002.git.graf@amazon.com

Alexander Graf (40):
  nitro_enclaves: Allow the CPU pool to span NUMA nodes
  nitro_enclaves: Add NE_ADD_ANY_VCPU
  nitro_enclaves: Expose CPU pool state under sysfs
  nitro_enclaves: Document multi-NUMA CPU pools
  dma-contiguous: add dma_get_numa_cma_area() accessor
  nitro_enclaves: Add NE_ALLOC_MEMORY ioctl
  nitro_enclaves: Add NE_MEMORY_SHARED
  nitro_enclaves: Add NE_ADD_MEMORY_REGION
  nitro_enclaves: Document the memory pool
  nitro_enclaves: Add NE_CREATE_VM2 with a launch flag word
  nitro_enclaves: Add NE_ENCLAVE_PCIE_MODE launch flag
  nitro_enclaves: Name the device's error codes in the UAPI header
  nitro_enclaves: Log a reached device limit at info level
  nitro_enclaves: Add NE_SET_INFO_PAGE
  nitro_enclaves: Document the info page in the memory pool
  nitro_enclaves: Turn the command reply into a per-command union
  nitro_enclaves: Add the slot pool donation commands
  nitro_enclaves: Donate memory for the slot pool
  nitro_enclaves: Add the slot pool growth commands
  nitro_enclaves: Add a helper to grow the slot pool
  nitro_enclaves: Document the slot pool
  nitro_enclaves: Expose slot pool state under sysfs
  nitro_enclaves: Add the device add command
  nitro_enclaves: Add NE_ADD_DEVICE
  nitro_enclaves: Read the interrupt multiplexer geometry at probe
  nitro_enclaves: Donate a bitmap page per multiplexed vector
  nitro_enclaves: Dispatch multiplexed interrupts to per-queue bindings
  nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD
  nitro_enclaves: Report the device's info notification
  nitro_enclaves: Count multiplexed interrupts under debugfs
  nitro_enclaves: Map the doorbell window at probe
  nitro_enclaves: Add NE_SET_VRING_CALL
  nitro_enclaves: Assert the layout of the ioctl argument structs
  nitro_enclaves: Pass on the Nitro Sandbox launch flags
  nitro_enclaves: Add NE_ENCLAVE_DIRECT_MODE
  nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE
  nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE
  nitro_enclaves: Add NE_GET_CAPS
  nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG
  nitro_enclaves: Document the driver side of Nitro Sandboxes

 .../sysfs-devices-virtual-misc-nitro_enclaves |  235 +
 Documentation/virt/ne_overview.rst            |  256 +-
 MAINTAINERS                                   |    1 +
 drivers/virt/nitro_enclaves/Kconfig           |    3 +
 drivers/virt/nitro_enclaves/ne_misc_dev.c     | 5071 +++++++++++++++--
 drivers/virt/nitro_enclaves/ne_misc_dev.h     |  206 +-
 .../virt/nitro_enclaves/ne_misc_dev_test.c    |   22 +
 drivers/virt/nitro_enclaves/ne_pci_dev.c      | 1600 +++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h      |  599 +-
 include/linux/dma-map-ops.h                   |    7 +
 include/linux/sched/user.h                    |    2 +-
 include/uapi/linux/nitro_enclaves.h           | 1184 +++-
 kernel/dma/contiguous.c                       |   36 +
 samples/nitro_enclaves/ne_ioctl_sample.c      |   10 +-
 14 files changed, 8546 insertions(+), 686 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: 258b8c18168db49aacbda5156e33978b539666ab
prerequisite-patch-id: 542b3d78fda912095b75a49becd1b93109befdbc
prerequisite-patch-id: d7dba80cf6cdbf80d26679dffff1d65cfb3792ac
prerequisite-patch-id: 318368e966c1925652b7976948f435d42b87c72f
prerequisite-patch-id: eb35b5d713e7f50f6d1d02310c9afe10b1628fc6
prerequisite-patch-id: 39a95bffd55d3e0bd5a182da5693a56feb3458de
prerequisite-patch-id: 3e5dd7616829c0abbb67e96bb0a85e70d2ffa595
prerequisite-patch-id: 759b5920f842d70e675770608d9088639c10559e
prerequisite-patch-id: 99c6606e7b7703701a4eb6f3143d5594e148ec62
prerequisite-patch-id: 9ddb5b971ed5bc15b8d3299b2d8a1be6a02e8263
prerequisite-patch-id: e9cc48b0a3df828a115fbca1614cb9e0db1739ea
prerequisite-patch-id: cd88e7e7f3fc9f53d05c980425b3a4495bf2a4be
prerequisite-patch-id: a0c3a56907acac2297c800209faa2849a8df0e48
prerequisite-patch-id: 5b5b5f137ac6385c24e6fe7e4a3a0aafe2194e19
prerequisite-patch-id: ddda591788e29d6e811920b733ff00e7064bb806
prerequisite-patch-id: b94dfc8bb1039740d88a30535445bb7b3dd1fe74
prerequisite-patch-id: 35f5f0582930d62f9976cfc2dbb093e98d99b632
prerequisite-patch-id: 883f545a287b207705785ae2b7043dc17c6b83ab
prerequisite-patch-id: 9085d4b799e82556e746b9804f2cb6330edc6953
prerequisite-patch-id: ea86014bb784ac8a8e69a1ccc60cbbcbdb412f13
prerequisite-patch-id: 63dff43da52934a6e6f5e65c3e235a7114b6b4dc
prerequisite-patch-id: 6474ee2f62b79962a32f166348518d172cfcb938
prerequisite-patch-id: f53ee22764b5f13708cacd3e48a59a82d71a270c
-- 
2.47.1


