Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97F59606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hb6eBxPm
Received: by kanga.kvack.org (Postfix)
	id 7554A6B05BC; Wed, 16 Dec 2026 16:58:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72A846B05BD; Wed, 16 Dec 2026 16:58:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61A1E6B05BE; Wed, 16 Dec 2026 16:58:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 30A0F6B05BC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:58:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BBA5EA0111
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:43 +0000 (UTC)
X-FDA: 85551211326.25.29AD809
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf04.hostedemail.com (Postfix) with ESMTP id 1066A4000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:40 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=hb6eBxPm;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458321;
	b=tlV0CQNxApwQFz0ZBMPrQ3GV+C0CUqRAq5pEyb5I64BRo9raLVGCCOmnVwfyeA/HHCl1JU
	q3L/0RPW+MxuC4GYnRSEQ49rTLhT+rKzL0jUEv1j4JXlUmG97USZ1W9pW6l0ef8FH5QxY7
	xuv5t9vJoOT/1cl9VQIgPT6ELcOlzSs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Ovc9TE1RlKvItlI8jxN0Sr2itQEt2Bq61zE2ZTrhdqM=;
	b=G8PLnzkTlRSVtn7gz1y+YQtFsnA5ky1T7zRcOs301jDbtOcZ/hVxFqwLukSG1XO4ifFdTl
	Xba9OVpdy4AqB1jHMjFjIVCpQtBRvvrPEWPy9tFv6qR4lwuEtl+KazIWOUXkxH4vinRvlx
	DNmfMP6La0LwPs5oCJP8f021+3jaaRg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=hb6eBxPm;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458321; x=1828994321;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Ovc9TE1RlKvItlI8jxN0Sr2itQEt2Bq61zE2ZTrhdqM=;
  b=hb6eBxPm00xN47GfTuDBCAMYfiyy2b6un6NJq0zHLg7AubsfxOBXbx5J
   fGQCSVL95PRfjYxC7CB6AFm7Ue/rZK4tWJmEWfbPRKChSitugHy4JBIcF
   NUHzhrYssNRQfZU4hilcV0FR9ah8RMlpqwFJ7crdE5ohdLZttvRDJpJNk
   aIpjY44vEDFNX4J1srVVd4lLlKI8mCFQGfG18NhMX5pnhVh/85ED2+hYW
   +3f1+rZFfgVQ8N/6kimeo2AEnIQPSbE9B+xnP4f60oZ+MSK34UEXr9wMM
   j6lCehWFNTUpzaOOWZtAIg+isW/3nGCz+QLugNunuTbuYW3q3AGhKfqCA
   Q==;
X-CSE-ConnectionGUID: yQZX/JjVS4yM1+jj6bOEVQ==
X-CSE-MsgGUID: e+FBu+7iTaOo2v8vbhKQnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569626"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569626"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: ckpXyFnRSaaj29NzZQ0Oig==
X-CSE-MsgGUID: i+0kXT1IQIihQ37Rzd8/jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17236942"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 0/3] Work around 52-bit limitation in CRI media
Date: Wed, 16 Dec 2026 21:58:37 +0000
Message-ID: <20261216215837.89235-5-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1066A4000A
X-Stat-Signature: j5fdbf5hp9mbkdq3pd1qgx96je4du5ku
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797458320-446433
X-HE-Meta: U2FsdGVkX1/jWL1BOMZnASI67n/B+GsKp8+Oi4/m9pTuTLd0L4xSIrNpeKHsCEj3HYWnwmhRLNgzFJtvkBOm3Gi7FfdeE7b8n47zvD3OWUCgeq+/yENAD05zV6n6NoX3b7nplIxQjeJDfkJeeH8sA/sLlS4Ejj+bHixdMvapgZPnrMe3Pv4Xfq0VIwbiQ2e9TVrZ53hSWqDiknJbJCY2CU47RcqDAzM3zTnvCFyqz/yOPgUyXK4Z9pBrDRiTFhQBBg8JE0oVh+BXdW9wGhBAZL+WfOO0nFRtw5/0rz6uNgqsk97wh/1JVjh97SI/qPSIZUnh68wId0rePBFdDuGdu+iwaWHIzgqmFPXv3K/Bo/RBoI5IhKI53OzqJRucvLs4HfRXCotHZS1HpsQMyAlO5o5RdrF0aozGC8moDI+o+i8qzcOZnE7Fp8o/185dk8j50X1tup/LcrdayaoVxnhiyuvqgojo3CcwPYqJGcOXf8PIWO+ChJldwiXCjbEUCPCl3H3N3+0nis08Dbvhc1ns7HHZr6gM/ey6nvYNpWCSnENOlLbtWpH2n6wGWhX9xBbuPsbu881Xo3Yij/+OUWxmkPL3xRGUCbNrSFq2xiVsyjIsCB5MR/kMN9RWq6/gHp9UTV3mV912jOlyzwdJEOVI3kYID52kOnD5UBBeQI6Ylvw6AF86Yr7HIHTPFoqpED8DEEJCPc2FhDov2gXwz6tvsurFOMl+8oRtvzrbaE+0/88ZZLmQFj2qf28Dn0f7eBVgaCt1COv2wBrUGnA5hnU8ARZrawL7rdhQIiW1dwGxEApoOGWhQxK8JwTF60rN/fasbjzJGGygE/mjQ8ovRtgdD9BDoPml0drAMsZYHnGgorgwfuQWNzQN9m0F/3MxceQk0LbEFjCScyrFCJs56kVLFzpBtPtfIe+dIorT/Tjk3cds/PqW79jb1wzwYpbetjB9otkaXGIudg138uzBIBx
 K4jAoTEO
 4uhccvbdP4ow6DnXqXzBCVz5iA0y+3caSpb5ng/A9X0oFwJgeqSzQ139pHnTYM71pzow2VlA6zT/4uZhB2R3AFTLYshg733C8GU8SOA998YJpKCTW7VxBNfUv6vS73U7kdwyHS/ww5YOv+Jnn/EyQyBpRUvlEi5U5+ZNmWiuFhiwXEWPXhdGW2rN4c4GUuKxc+fZWkIy3JC+0G/vRZ42HhjCRVRAWf/8o4YAv4nnGUWVWDsuRWWqgFlWiga/jDiPpM4kwpibBWI43eIaWkPNpTc26DmV9OjeBY3cd3oLEF2eo69Uh4ZFwcSCbC/BxpJL492ePy9xvrZ5TYUxdM6wMykSrbV0A1zmS1dRpZsHw9eJOpjnAU39P5HqF9LmvlNpMxyggrZKhZ1EipUZz76K83jVqBG43npn/e/LeOFjD5kE8B4VEMCKsy4rHAA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Casting a bit of a wide net on the review here since this workaround
is now touching a few things in the IOMMU subsystem. More details
on the overall series below. Let me know if there are any questions
or concerns here.

Previous revision is here: https://patchwork.freedesktop.org/series/181705/

Individual commits have the detail of the workaround. Essentially
we are now disabling media by default on CRI devices to give a more
consistent user experience given that media can only be used in
specific configurations. To enable, there is certain criteria
that must be met, but essentially this means host addresses above
46 bits must be translated down to within 46 bits before being
sent into the media IP. Compute GT address width is kept at 52 bits
where possible. If the KMD cannot guarantee this, media is disabled.

Where the IOMMU comes in to play here, we are relying on the IOMMU
to translate down to 46 bits for us and determining this with
use_dma_iommu(). Sashiko correctly called out that we can
hit a p2p case where a device with higher than 46 bits can be
added to the same PCI switch and the p2pdma sg list imported
in a device driver can forward an address that is essentially
invalid for the peer device.

I'm doing two things to solve this here - the first is in the
xe driver, in our sg buffer object allocation, I'm walking the
list and ensuring everything requested fits. This will at least
allow the device to work here. Then in a separate patch I'm adding
similar functionality to the p2pdma driver itself to prevent
forwarding these addresses (top patch in the series). This is
where I'm hoping to get feedback.

I'm hoping we can merge these first two patches early if there is
concern about the approach in p2pdma and I'll follow up with the
core subsystem separately. This also will allow us to more easily
add these changes to the various backport kernels supported for
CRI.

I tested this on a Xeon based CRI that was seeing the original
issue and confirmed this is no longer present with the workaround
and the appropriate changes in the IFWI.

The series overall was codeveloped with claude opus 5.5.

v2: Addressed the review feedback from Rodrigo and Sashiko.
    I decided to go with an upleveled macro for the architecture
    physical limit.
    Using the GMD ID instead of the media_gt structure to
    determine media presence now.
    Moved a few of the logs from xe_info to xe_dbg. I had
    them mistakenly as info for debugging, but no need to
    spam here.
    I didn't remove the module parameter for now. I know
    there is still some ongoing discussion there. I'd like
    to conclude on that before making any changes.
    Retested all the basic cases here on a 52-bit system
    that was previously hitting the issue and it isn't
    reproducible.
v3: Address more review feedback from Rodrigo and Sashiko.
    For the max physical address, I'm using iomem_resource.end
    and checking for the encryption bits now as recommended
    by Sashiko. This should ensure we are covered here over
    the previous macro.
    Handle the invalid parameter flag from the gfsp response
    message.
    Still keeping the module parameter while that discussion
    concludes on the first series revision...
v4: More sashiko feedback addressed.
    Dropped the modparam patch after some internal discussion.
    This required moving the configfs for the gt_types_allowed
    around a bit to support the CRI defaults.
v5: Address more sashiko review feedback:
    - Send ATS disable on teardown to re-enable media so it
      doesn't get stuck behind an SBR.
    - Reorder some of the error logging so it shows up consistently
      on VF and PF.
    - Send media disable on every resume now just to simplify the
      code without the need for extra documentation on the expected
      FW/HW behavior.
v6: More sashiko feedback... The most interesting change here is
    a move to use the use_dma_iommu() function over the previous
    "device uses the IOMMU" check. The main reason I was avoiding
    this previously is because of a worry about using an inline
    function from the iommu driver, even though it is available
    from the header. I don't think the corner cases Sashiko was
    bringing up were really valid for CRI, but just to avoid
    those cases in the potential future we do need them, going
    with this approach for now.
v7: Use the correct WA number and split the change for MEDIA_VER == 0
    from the engine fuse check into it's own patch.
    Also now send the media ATS disable system controller message
    on teardown for a best effort to re-enable media for the next
    driver load.
v8: Cover case where a device on the same PCI switch has a higher
    address width than 46 bits.

Stuart Summers (3):
  drm/xe: Only set up media interrupts on the primary GT when media
    exists
  drm/xe: Work around media 52-bit limitation on CRI
  PCI/P2PDMA: Reject bus addresses beyond the client DMA mask

 block/blk-mq-dma.c                            |  16 +-
 drivers/dma-buf/dma-buf-mapping.c             |   9 +-
 drivers/gpu/drm/xe/xe_bo.c                    |  36 +++
 drivers/gpu/drm/xe/xe_configfs.c              |  59 +++-
 drivers/gpu/drm/xe/xe_configfs.h              |   4 +-
 drivers/gpu/drm/xe/xe_device.c                |  26 ++
 drivers/gpu/drm/xe/xe_device.h                |   1 +
 drivers/gpu/drm/xe/xe_device_types.h          |   2 +
 drivers/gpu/drm/xe/xe_device_wa_oob.rules     |   1 +
 drivers/gpu/drm/xe/xe_irq.c                   |  26 +-
 drivers/gpu/drm/xe/xe_pci.c                   | 100 ++++++-
 drivers/gpu/drm/xe/xe_pm.c                    |  17 +-
 drivers/gpu/drm/xe/xe_sysctrl.c               | 251 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sysctrl.h               |   3 +
 drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  35 +++
 drivers/gpu/drm/xe/xe_sysctrl_types.h         |   6 +
 drivers/iommu/dma-iommu.c                     |  16 +-
 include/linux/pci-p2pdma.h                    |  19 +-
 kernel/dma/direct.c                           |   6 +-
 mm/hmm.c                                      |   6 +-
 20 files changed, 588 insertions(+), 51 deletions(-)

-- 
2.43.0


