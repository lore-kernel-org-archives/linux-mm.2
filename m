Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE5A1606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cnm3qJjc
Received: by kanga.kvack.org (Postfix)
	id 1AFBC6B05B9; Fri, 18 Dec 2026 16:47:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 187206B05BC; Fri, 18 Dec 2026 16:47:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09DD06B05BE; Fri, 18 Dec 2026 16:47:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CF4C56B05B9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:47:08 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4FCE5A09DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:08 +0000 (UTC)
X-FDA: 85558439736.15.5E0327E
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by imf11.hostedemail.com (Postfix) with ESMTP id 913284000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:05 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Cnm3qJjc;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797630426;
	b=oKNC8F411MOUgh0w1hWODhjj+iPBO3Ye+jJaNIl9MdLyh1wooGtYgrNz2j49WP+1wWtvDZ
	lhkFUzu2KXmyUTH/TaO4iqX6IM8ymgDW1R5LwfIxp2NXEXUPTSYXaguXa2dmu5I7oAhgev
	WRrodDMouLfq9YY8Mtr+YEl2iZARxiY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797630426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=uYyXNLhg19m8cOLEATy5zt+A7of5KOQxjw29q9UeIY8=;
	b=OfMTVSPXO2jW15fNxf1y4iv8MMrKknKYTpq4BUH0uOlr/55qzTmtH2axfambaLT/LSyc1J
	rfko/BkminqFw7bNNCRHSkQUoOsi3CHBe2cJx7iLOGB8H9IxsMejgtarK8kDOsG1uXh/Rp
	iHNrg8Lbb614WvbOkfNoU6rDj5pyseM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Cnm3qJjc;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630425; x=1829166425;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=uYyXNLhg19m8cOLEATy5zt+A7of5KOQxjw29q9UeIY8=;
  b=Cnm3qJjccbsiTb+mAGa/9cy3vnxQvOJFGpy3m50IZdWYP6IM4fAOFdx5
   zYbScJlwf+oCsFphneW7HZYq04shjZxmIdbXrMMs39anBa1vF9+CIKNo3
   eGiwP7v8edcYTCbf6KNRSsdD0neuU5ImsL5z2yQ/JIq2fVNrTgFBfynGQ
   NCcjfAMPCGGFZFC1nuVNrD2KGJtWLWc0+OyxF2OXSEvJ2Qnxub/x41Azs
   wjwZP9MVyyjgmBvhp17RkpE3GzTYndk8MLXjirAsVctWyDeNc3SzuhFFe
   nRf6+xr+RFEo7CMlhOJ4hMaMKZXATB8No4ekDeBegL4UsRbdIeV2LjnMe
   g==;
X-CSE-ConnectionGUID: dRyb8Pa9S+WvVKJhO5o7fA==
X-CSE-MsgGUID: f0Hv+teJROa35JSJbTYUvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670354"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670354"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:03 -0800
X-CSE-ConnectionGUID: ibQnEVlVTZSVc6pw9ukY7w==
X-CSE-MsgGUID: JXBg2VT4Rhyv773Oo3ToAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029596"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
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
	leonro@nvidia.com,
	logang@deltatee.com,
	jgg@ziepe.ca,
	lukas@wunner.de,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 0/4] Work around 52-bit limitation in CRI media
Date: Fri, 18 Dec 2026 21:47:01 +0000
Message-ID: <20261218214701.316110-6-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tdknmzsmf8xstb3weeifwfmdwbdtshea
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 913284000C
X-HE-Tag: 1797630425-406894
X-HE-Meta: U2FsdGVkX1/8Fs54zy5xwQhv5Aom8Yp+OYKjLtG9lidwzm42F00HvtmtYNuDYUB9oseiRYSc3/wZl8eZaArtrhFv94n9kdN/qIBSYgQsDDNKS1FfL2pcch7ffIUlL8xNt3HHR2/tsDJv1QoZlXfkrhcN1DZGpIqZztYdyTfh5gsX4+IQ2RrY5fej0rrOlE1DKiCqp3lxHifkxdfOKCKS3A9dc3EO8dsXDjw2BmEkVO8SZwWiSz2uVt285jdRxb0ZrAXHFnjDddtk1RBZFGQhS/yCfENPcCoGgVg9SuErrU7sskakxIDhSHd4MjD36zLYxPdfbpELa591ahuNSbPMJQ3tIazEnNFF+XYNuwBsaS6nVTa9MW2DJzlcMEPuoIGBT8a8sn/s6KL6llHi3VAuzTOkuwK6IvmiYTL6tb3Rh99G/5jfftcNDk+l0CuuhCtLbm2Njsm7tWDJxNYhY5g/N1+m5j4hTOtnRiIReuk38q1Vzfj2xmf3PyazlmSsR0Yh8NH/EEaL8Q3XFhdOxCQK5cmF2ZB5As1nnZnozldi+UwTBySuTLXQStr4qzHsSXzlvgBBAnHZ2KfPDnILg59sFmm6QJSSvVi/t/MGH3XQCEL8YQ+24r3qd8e87oAxTkSX0rif+gEKya8zzXS0lyZMvb5190qiFz6S+Spgw5KbXMwY7H/8PggFAPwabK4Vg8pfGcDnvMLVm0BhkjgMsAWadHkOk/JWKMKqMl1Zm/S9oiRK7UT+ChClBZ54agZIYBoXXVTDDwhgFGUl9H6HMoDx0MxoQZc3pFjiE+ex3/5Bt9CTYQJ2ZgK6ihS9H/gHO9r3ua9brc41lszI24bXXl2yM3/TvzVKtaDQR7V/P9/bTxr1psCNvT2kU9i/ZK0B7Y59MZAaawO436OeiHd+uZJALQPDsi+TXSWCpCVHwYjlgLOdN0io2t9ENhoZ5hutVj56zxWQPcyxd2NilM1NQtC
 w5PXDqAg
 QcFbp/j+GXknz5DHttHuAh/0xthocdKbWMB8BMH/ra6IXrl9YqwdYSNMhDBqMJIyOk0BzFXVunuGK1XRWdzo5HOcbWBWZK3pD7pVdhJeaxSfttnoZqXuzHcpVNoPwvr/+zMf/Ksm5dMWX5OE7Admc33yZeJHDzI5HUPPVVduQLRnY6sBhqMAaxR5dYoU4X6S2/RlGI3xTKxSveJ5JOpC8Jy7jA+YhwfUdZhkY2GC5+NKp3uApelqFfmHXbZcUKtQd2fhKyC/wdoAhTXXNPs8rS15W5F+Rigc1793Pwy5m1wyuzuSaU6UKgsc2daUz5lLN1DBM2X8IyS9vQQDMGAUFeBJZ1TkdJs/m/n2QfyjTOc21SuUTjdu4UCACyg+4AQbATL1y8eZ0qJjcQHIYjN6pSBvUZ72V5PM8VCWpYk5FmsDeJFiTjWdUgzjSnFv5V6LbgsQ1ptp6gNPOxLW7SoPv4iCbcVfyGHdb3aKy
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
v9: One more sashiko feedback addressed around protecting the xe_tt->sg
    list...
    Reworked the patch in the iommu driver to do the check a little
    earlier during initial mapping.

Stuart Summers (4):
  drm/xe: Only set up media interrupts on the primary GT when media
    exists
  drm/xe: Clear xe_tt->sg when unmapping a dma-buf in
    xe_bo_move_dmabuf()
  drm/xe: Work around media 52-bit limitation on CRI
  PCI/P2PDMA: Reject bus addresses beyond the client DMA mask

 drivers/gpu/drm/xe/xe_bo.c                    |  38 +++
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
 drivers/pci/p2pdma.c                          |  11 +-
 include/linux/pci-p2pdma.h                    |   2 +
 16 files changed, 544 insertions(+), 38 deletions(-)

-- 
2.43.0


