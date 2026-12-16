Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C0C3606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=d6jhyJUP
Received: by kanga.kvack.org (Postfix)
	id 60BAA6B05C8; Wed, 16 Dec 2026 05:02:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 594C16B05C9; Wed, 16 Dec 2026 05:02:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 483D26B05CA; Wed, 16 Dec 2026 05:02:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1C65A6B05C8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:02:43 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A6D0F4098C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:02:42 +0000 (UTC)
X-FDA: 85549406964.24.154FE15
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7605DA0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:02:40 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=d6jhyJUP;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf15.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415360;
	b=BsjuRYhTCUmUIu6j5dT5OWmIB2Cbpzszdisu9iK3apRRCHmPCpg/W8He9SEFPYMzyd86HM
	b0TAueHJuyvmDTDBX2zT8gyxE0aKTWPmZ1PvRyk/I4NdusyPEgKJeUnf6TQWN+fY0W8BDG
	40Ii0KBtzrTagJVAmuAFwEswgi4Kwfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415360;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BJhMxwVj/JYWulXaG9IAHpNkXsr4psZxfeXsPj6DBYE=;
	b=eGIAYs78i0Nlrly5oisiiFDKhEnN6CAWqBMMsNyHFFzyFNxlGmZO91pmPyvO3hPwwqfbQ9
	nPAbxeKUMtTrpr2Vs3bXwIigWrgVr//fV2sj+o+i3pCXGBzHqwC0Gps34usY4Xldal/f9+
	2ZkdX/Q1ML+9APrtDKrLDtx7dVeKiIg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=d6jhyJUP;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf15.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415360; x=1828951360;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BJhMxwVj/JYWulXaG9IAHpNkXsr4psZxfeXsPj6DBYE=;
  b=d6jhyJUPymnUojTz4vOkdfQnOIfojCx2wacgX7atobYRqkt7JgWtojAm
   2tYQ1n4wgMhdnRBP96lmbIGRKoLyUIlN1Gqzmd+Y7gOwkuKugmWFQiUKY
   32fz+qSxsOV8y9nIfkwLQ/9NVNr1zh117Yt1QocwdRStXM9LVsONHo4ck
   paltdlxw8GdU6bS6D/l3J/NQqbKu1BNbqYPmfFRow4qTGo7lno4h6G/jb
   KzM72Ri36ahO0fcEuHGpnb0FRuWCvITlcC84E+uoBLIAZsnzT97pGnhau
   XZSqNha+iODmSGARwVg3PvMiRbrKgRYTubI2JYfFeUkUUm17oO4wYRsAB
   g==;
X-CSE-ConnectionGUID: TzvHDrDmSA6WAB710I+NnA==
X-CSE-MsgGUID: aLm9VJcnSOyUGUK5CY4MVQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37193022"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:02:39 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:28425]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 203dc1c3-09e9-4a66-846f-b33412461373; Wed, 16 Dec 2026 10:02:39 +0000 (UTC)
X-Farcaster-Flow-ID: 203dc1c3-09e9-4a66-846f-b33412461373
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:02:38 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:02:35 +0000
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
Subject: [PATCH v2 12/40] nitro_enclaves: Name the device's error codes in the UAPI header
Date: Wed, 16 Dec 2026 09:54:48 +0000
Message-ID: <758bdd141d134bf1554981997d6fbd4ee70d25e2.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: obqgksagj18k5gpjxznycdaf3fg1t3z3
X-Rspamd-Queue-Id: 7605DA0017
X-HE-Tag: 1797415360-435687
X-HE-Meta: U2FsdGVkX19NrCBZLud6VARAc36x/PKhPV1GSpQPo7yCKctncJ2F43O7/PnF1ewWSCThlrbuaVpBHCtNYWQ5PxieDcJfWghkQe1+wBxk9EqR2ZgcFNSK4e+9/7eWBXyF81JDoI5zYEfQoZUi/TVcoEzvORFGWhXMXo1c/eAOAahuu1wildICTuLO1iBvT4/iHPA+zf9WuFCW523WMlyR7MwrQ0vzQlG8/3owRWqBJEMX0GIywVVsiD9y8/TuQItUrRJv9/RXb3w4xiFgozFdEil4NsqUYZ924jeuITkKnoK8jrdJBwT3GgLdvfP/+2BztSnJLnTdfgeo0oXl56ocikI/LzwATzd9CUn/lU1bxuwruXctHcywJo8WymPpPuFUQaiKX1fVNHAJALc+WW81aVGAq8AvkK3EsS6FmI/YnqFzeVeySteHGjHzblHH4Dj3HGaaFNL0libRc2maqHnvjs1DMrvAK0Sx/DVNrST52jxUwNjQpir5FiLaYKpvoW7F5V6CVpBUk82lyu8aaVB7MrE1bg72nxhCXOfZ+6LAq9IYPTyJctH7Hfi5AUGsCPj2AE8n4Wg/J232N1qKJOWt6sHcm17q9rW1xlTLINUCVMDbnqfhSximhq8p9eI8NQCX3mu05MU0qOjW7Egy35JdKEN3rq0GeulQ5UBzcoF8LQeonUmtjTu2eDTxiGx2xzK+fit8qHPwHeyILVDxX/2X95Qwikzj1wz0X3IioRkjDVewAwF7EOLLLh2G3smB0Rd6p6O76Q0DOIUhODtX7du8JmFfwbkWF7+scvvYh7WATPnhyFhhAYzy0kdMUCKlnqkTvvM3SpHAmCmEc3pHsanOjrIQ4my5kG42FHrjigR5DUai5MZg2prod5xSkTaZNti6EkxX7Uf9dwdYHKz+bUtRCUBFfc9IcAvZ9+AUtNT+wukKTgirP48kDa/JgKR9sef10E+xC2nNfgau660BvPM
 xiCYAaJf
 2ykMyFvQXDDOfdlZd2gUYyzymzURqLzV/TFlXLi9Ff2Vk0n73AFYuuOgXXrwEwNkfcIl3wP+fS3HEAci+1PtD6eaMUVeJhM8HFODxl9LuP7zIla7Wo8ifuFpYm1t1l/w21IuT1VmRaryCcfDOh2BBK88f6GyxNn3yLaEKmL3USdHytEbsI9vp2n8S21e4hXn9OabR4XqgCv+JCpJFc+VEDWcYVFLjsMJ2d6o+leocYPjlPjhcKmGKX7BVwiNtWc2xMM5D45vnwlwpGoBWT4AGVgOl1n9CfGPr+VDqVbz9btxAMteGdtcZb/XCuncGOqI78qMpfoW9U+TQMMOBMb46Lopikb5gMR+sh976G7ZpJ/k47yWy/ssk0hMmHuHSbwvIKv1XAGfXAdjhrg2aym+N+gPfyd1BM8ysdFyuTn8cGAoBCSItyay/ApkLEh7qwIbdC25GZgzLBFeK3Gf3QqEP7MOrXJnQaljlWvu4gQyNRzj2gVWfjKSNS8NLN0u4vcdZIiAlwSu3WEeTAM3F3qkF3vzxfBJ3gErtETWZ1CCr4CcCIh1tq4A4+Xsoc93Z2FBmRLCehx0vwrhAq/fa3+8G3EzwJtZhlxA9qtaEAsn52WZTKK6PCRRIOxgK/VY5GgNazd8CSvafrl2ur8bD/06KRdrJt4IlcTluS4HthNa9kTQBf6w1IlJ9ES4Yjf+Lk9Q8rjNMFM3bZqinnnJsEsy5yhYrpa9rgDdpHuTrlAl2IMoLvO2g7DJIC8f6JFI5YA4Rm60zFFEhhJqE9AJnf6twDgMKA5bhWzP+zljqZe9mZqLMH7iPYvc/Ymntl6cHwohpVCDAy6fCZ4sa2HHfc46xLJAs89yp95KuBte0tkk8apQQnZjQmqMdMy8Y0UqVQKn5mwyF5zCO3fWf5NrRgFXbKLohxyPK99Nq8KWzauNESmmbRLc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nitro_enclaves device refuses a command with an errno or with an
NE_ERR_ code, which ne_do_request() passes on to user space as it is.
The codes of its own that the device returns start at 276, after the
driver's, and we want the device to be able to add more of them later.

Name the device's codes in the header, so that a caller can tell for
example a refused flag from an invalid slot, and document three ranges:
the driver's original codes from 256, the device's codes from 276 to
511, and codes only the driver returns from 1024. That way new codes on
either side never collide. 511 stays below the kernel-internal error
codes, and 1024 well below MAX_ERRNO, so user space reads every code as
an error.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 include/uapi/linux/nitro_enclaves.h | 142 ++++++++++++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 53425c7cf4a26..cbec4525bdb01 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -566,6 +566,148 @@ struct ne_add_memory_region_args {
  */
 #define NE_ERR_INVALID_ENCLAVE_CID		(275)
 
+/**
+ * DOC: NE error code ranges
+ *
+ * The NE_ERR_ codes come from three ranges:
+ *
+ * * 256 to 275 - The driver's original codes. The NE PCI device also
+ *   returns NE_ERR_MEM_MAX_REGIONS, with the same meaning.
+ * * 276 to 511 - Codes the NE PCI device returns. The driver passes them on
+ *   to the caller unchanged, and the device adds new codes upward from the
+ *   last one defined here. The range ends below the kernel-internal error
+ *   codes, which start at 512.
+ * * 1024 and above - Codes only the driver returns, added upward from 1024.
+ */
+
+/**
+ * NE_ERR_INVALID_FLAGS - The command's reserved flags field was not zero.
+ */
+#define NE_ERR_INVALID_FLAGS			(276)
+/**
+ * NE_ERR_INVALID_ALIGNMENT - An address or a size the command carries is
+ *			      misaligned or too small.
+ */
+#define NE_ERR_INVALID_ALIGNMENT		(277)
+/**
+ * NE_ERR_INVALID_SIZE - A size or count the command carries is zero, too large
+ *			 or too short.
+ */
+#define NE_ERR_INVALID_SIZE			(278)
+/**
+ * NE_ERR_INVALID_SLOT - The slot the command names does not exist.
+ */
+#define NE_ERR_INVALID_SLOT			(279)
+/**
+ * NE_ERR_INVALID_DEVICE - The command names a device, an address or a memory
+ *			   range the device does not accept.
+ */
+#define NE_ERR_INVALID_DEVICE			(280)
+/**
+ * NE_ERR_TOO_MANY_DEVICES - The enclave already has as many devices as it may.
+ */
+#define NE_ERR_TOO_MANY_DEVICES			(281)
+/**
+ * NE_ERR_TOO_MANY_VQS - The device already has as many queues as it may.
+ */
+#define NE_ERR_TOO_MANY_VQS			(282)
+/**
+ * NE_ERR_NO_RESOURCES - The device could not put together something of its own
+ *			 that the command needs.
+ */
+#define NE_ERR_NO_RESOURCES			(283)
+/**
+ * NE_ERR_ALREADY_EXISTS - The slot already has what the command gives it.
+ */
+#define NE_ERR_ALREADY_EXISTS			(284)
+/**
+ * NE_ERR_MISSING_INFO_PAGE - The slot has no info page, or the one it has is too
+ *			      small for what the command writes there.
+ */
+#define NE_ERR_MISSING_INFO_PAGE		(285)
+/**
+ * NE_ERR_INVALID_FLAG - A flag bit the device does not know, or does not allow
+ *			 here, was set.
+ */
+#define NE_ERR_INVALID_FLAG			(286)
+/**
+ * NE_ERR_RESERVED_FLAG - A reserved flag bit was set.
+ */
+#define NE_ERR_RESERVED_FLAG			(287)
+/**
+ * NE_ERR_MISSING_PCIE - A flag that depends on the PCIe flag was set without it.
+ */
+#define NE_ERR_MISSING_PCIE			(288)
+/**
+ * NE_ERR_INCOMPATIBLE_FLAGS - The flags asked for cannot be had together.
+ */
+#define NE_ERR_INCOMPATIBLE_FLAGS		(289)
+/**
+ * NE_ERR_EIF_FLAG_MISMATCH - The image's matched flags are not the ones the
+ *			      enclave was started with.
+ */
+#define NE_ERR_EIF_FLAG_MISMATCH		(290)
+/**
+ * NE_ERR_DEVICE_DISALLOWED - The device type asked for is not allowed.
+ */
+#define NE_ERR_DEVICE_DISALLOWED		(291)
+/**
+ * NE_ERR_HOTPLUG_DISABLED - The enclave does not take devices once it is
+ *			     running.
+ */
+#define NE_ERR_HOTPLUG_DISABLED			(292)
+/**
+ * NE_ERR_BAD_EIF - The enclave image is missing, or did not pass validation when
+ *		    the enclave was started.
+ */
+#define NE_ERR_BAD_EIF				(293)
+/**
+ * NE_ERR_MISSING_PCIE_VIRTIO - A flag that depends on the virtio-PCIe flag was
+ *				set without it.
+ */
+#define NE_ERR_MISSING_PCIE_VIRTIO		(294)
+/**
+ * NE_ERR_BAD_PAYLOAD_VERSION - The request's payload version is one the device
+ *				does not take.
+ */
+#define NE_ERR_BAD_PAYLOAD_VERSION		(295)
+/**
+ * NE_ERR_INFO_VECTORS_EXHAUSTED - No notification vector is left.
+ */
+#define NE_ERR_INFO_VECTORS_EXHAUSTED		(296)
+/**
+ * NE_ERR_TOO_MANY_ENCLAVES - The instance already has as many enclaves as its
+ *			      quota allows. A terminal answer: neither
+ *			      resending the command nor donating more memory
+ *			      changes it.
+ */
+#define NE_ERR_TOO_MANY_ENCLAVES		(297)
+/**
+ * NE_ERR_NO_MEM_SLOTS_ON_NODE - The memory budget of one NUMA node is used up,
+ *				 which -ENOSPC does not distinguish from the
+ *				 budget as a whole.
+ */
+#define NE_ERR_NO_MEM_SLOTS_ON_NODE		(298)
+/**
+ * NE_ERR_NUMA_SPAN - The enclave's CPUs and memory span more than one host NUMA
+ *		      node, and the enclave was not set up to span nodes.
+ */
+#define NE_ERR_NUMA_SPAN			(299)
+/**
+ * NE_ERR_NUMA_ALIGNMENT - The memory of a guest NUMA node other than the last
+ *			   is not a multiple of the guest's memory section size.
+ */
+#define NE_ERR_NUMA_ALIGNMENT			(300)
+/**
+ * NE_ERR_LOW_RAM_TOO_SMALL - The lowest contiguous run of enclave memory is too
+ *			      small for the boot layout the enclave needs.
+ */
+#define NE_ERR_LOW_RAM_TOO_SMALL		(301)
+/**
+ * NE_ERR_ZERO_REGION - The enclave's memory layout has a region of size zero.
+ */
+#define NE_ERR_ZERO_REGION			(302)
+
 /**
  * DOC: Image load info flags
  */
-- 
2.47.1


