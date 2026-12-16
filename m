Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 972F8606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=bZeGifLy
Received: by kanga.kvack.org (Postfix)
	id BA8746B05CC; Wed, 16 Dec 2026 05:17:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7FCA6B05CD; Wed, 16 Dec 2026 05:17:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABC8C6B05CE; Wed, 16 Dec 2026 05:17:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 87C606B05CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:17:01 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2094BA0A2D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:17:01 +0000 (UTC)
X-FDA: 85549443042.16.C8FC5A0
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	by imf17.hostedemail.com (Postfix) with ESMTP id E6A3E40002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:16:58 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=bZeGifLy;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf17.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416219;
	b=ohHqCXJ/FZfP3fPsFxF6BxXvZP4uvoqHZEeS1PQIPT8pM4zjbDFPbviBxAcoKjSnkejk3a
	BjYpr33rIZ4KZ/4r5DlMfgUhFwQi23+NUFiXZry0GOhrsjYAWy0TGqZle+t2DJnZhSAVQD
	Fnr5s+HGecLSI/GmNb/54H+A4kkWMsQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4awxIpwUOPqW6Emt20FFpZxIU/gJ7T654s/nauGECQw=;
	b=jjCXXSIzuMVb+xrudNdR2jKHaNnMjAuPOZkjD+y0B8BSw3Tb72/vJfkiwHNyd11Dovw+P0
	PHZlKr0VysFdXsYC74Gp57p3jI1zgJcIw+uG5ug8jKcy4J5Sj2BN0lzGQoBX8xOmrlKHoN
	C0eqJHFLGHlqKfR4QS0lpHe7gEOjF0w=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=bZeGifLy;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf17.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416219; x=1828952219;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4awxIpwUOPqW6Emt20FFpZxIU/gJ7T654s/nauGECQw=;
  b=bZeGifLy3/7PVTp5mriq4fzldA2S7IjS9gP8Zl9Kcji6Q+vjBJKz8ipp
   qyZzXVyGSkyAdGBNNM11LN9GS8Zx0i82wQc2fnFvqLBH0FpvS2zb8P9zR
   vhsSTN7HiYbn8EPFk85F7PkdACc/oiWTwDGU6Rg2HY7PL+x+uBlUorzfB
   L8PTU9/AF9OFJhv/wzgwyOvxOlV3WIi1KaEKyRnY7BgyFP3Uqh3/whgHM
   KK6CYAWuSdupLIec16UVQk+WJBjlHX0WOcBjo35J3xEAK/QFkNxhWsGoA
   86RxAmQlorSQD1BbjF6A23nDUa49HVQr/jQZwFCys8k0A+DDUp86pQjao
   w==;
X-CSE-ConnectionGUID: y1Mqk02lT1K5jZlbp2RYyg==
X-CSE-MsgGUID: WfgLsVMETn2GrAdFtEYpFg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36650670"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:16:57 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:1289]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id da530b2c-a9e4-45d2-a478-72d5a20bb8c6; Wed, 16 Dec 2026 10:16:57 +0000 (UTC)
X-Farcaster-Flow-ID: da530b2c-a9e4-45d2-a478-72d5a20bb8c6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:16:57 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:16:53 +0000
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
Subject: [PATCH v2 36/40] nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE
Date: Wed, 16 Dec 2026 09:55:12 +0000
Message-ID: <6e70535dd2702efca6d12f9c36bb206b5922eb21.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: fmpok1upaafa9fwktpznhjononc7kekn
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E6A3E40002
X-HE-Tag: 1797416218-438060
X-HE-Meta: U2FsdGVkX1+6KIGddhUSFxONXZ/J6tcHN0fG3FmV3seaU7/CcL8GFti00fUWj6t0DG0qxnLnjj30ZOTsBW+3jLkK79/HcQhbZAAvvpqQYMyCwYpa+OlMi9P3ddB02ikIG+ueRVRtL0FdYJ6DiDtTc8lU6gu5Oyd8AMEy30o+G9VQ9uEv9ONcEKqxt6CJHPtJQpA01pqab9/Qy0uxf4z4bFOao0c0IJ1lyb5f8KIUvRmjgyt/uslfIXyhZrMHSCxPVkTb94vbC9oh/tIGK2XsuH1+SsLlkiejKztC5Q544e6TYzolBJ5j0pMCqOghBRcxHjO8APRQxi+OchuimD4Q3Xc5TCSSV3CE3uaiXrn566Z1Vtdin+yl6xPjI3mMspNmhRzvI39d9Vzcs37XZ5vXeEv3XU4B4M4crdwz2j/sLODBdVOA4Rfg5/cAMf7xj8u4gkamHQYnG71Kh8UhzQtDnqIYFRn6H6oRPAW2csVA3Bjvg/wBi7q++FBvDFVV9v8bsDWDs8c8fYT/1mGCALbrEQbs27I5V8AjAR+D1H9vJJX3q0X2HB8DJYjWnOQyNu63axQjbWEEx41Wn1T6OyXCU3GFPFo4+nNEc8jD32jg9W7TEh/WbDwcWmCFl5KTZqrCfOZhqsQJkAqLTZEm47ot4ga0ez67QBWt5yCO0DyTy0gRfRevdnL2mvMLiA7vjN5/Rzm6SAMCLXox252NIDET4hCS+bAWFFXx/y/6yPfPgYjedm4wWBv6RimM6005hjOqaGPGgbrAo4AyMymeRCBydsBB/dJIGVHtbsG11E+Fua4jenAWfxQSSBt0rl3uxiy7gdqdihC0LsIQIhR4hTMBhbviY+J+F9iunJEZwwJf/H43QBqlqud/VNsIhZhMbC25+FfzMeDbf0k/yvPdZgQXLrpgELfVxnXcxE1bCn58o7IbrY9vfxeDTw1JKWRcQcXSr9VBbjsSm4GxVgq/yiQ
 3wqOdm4d
 pMRA/yi4oEqMKlhPiO00eLQnbaaS+b+PmaRTL5xIXCri92HUIXu+VAZAzoV7m3tNWry9K6/woXhBfXYuaPwIAvLPKz+czOB3To3yFVtfM/5m+9l2c0oNJ6opovu+FPjCnmbmlwbyA9G0V04Um/RZwfklnSEVk3axxwFEZg81LZocboR4hNPXNWo5PSp7tM3nUp5VRZEOax3z/CksPiuAhjIbTCZDAv41z0AP5xG58EWFzEIwtUVbioh6AGTwlrRxrWDCRNX6YJMOrnetUv/AMcFNYozNXZdPnUHsacsw6bOJkQxqDeZU9rq6qD7sqYeQea6T62VP8Se5cT3g+JMiww99irEg0Kkdutf2ou4DDVuzMxPhi8jmx4Xh0y7VSn7wEUXOAuY2uHHuVvM+S5an4Pu3w0h5Di44K5bo6pj3zKLPLn+zZmKx9jtq/sh/4SDTa1w94pRpFMAmG389OdeFgClLok66/MbjRmft8QRS0kc9fUPvsiBaZJoOzbfbgx6q85KnJcNjbT6kEeyZNXZKb2q7K1XLTSKRIFVIAv+t9H+69bra9gv0zRwjQTUcAYTjziL4MhWDEIaC704EtJs16AUHRMI7/0sZ7OtQXXnml1p3MgHrCIaTx/d5tRuTmOjEtLX8AfiJ3JzwqiU8Rxbi32hQvQot8aB6FCpgRy1fuJ6d+hVJm89OXY5KuUDGzrX9vN2SgKS0sq0YSN7YhjWptUNVLCNiArvC/IC6KqmqrY2Q0qqSLyTwG/FPiAgdK/xl9KYzI4F6NQDZvpb+EjMXLX7knCo4qSN97GvTPkmh11XOKxIQA5Bn/sNwBfsD0z2inK5MtunJpAriMTcSW2UpVgpM2OYImDwSkrTzzqcAEhSAjuR0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Users want to add devices to a Nitro Sandbox while it runs. The
hypervisor supports that for a slot it sets up for it when it allocates
the slot.

Add NE_ENCLAVE_PCIE_HOTPLUG_MODE, which asks for such a slot, and let
NE_ADD_DEVICE take a device in the running state for a slot that carries
the flag.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Drop the claim that a started enclave refuses NE_ALLOC_MEMORY

 drivers/virt/nitro_enclaves/ne_misc_dev.c |  9 ++++++++-
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  1 +
 include/uapi/linux/nitro_enclaves.h       | 21 ++++++++++++++++++---
 3 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index efd8cfa375f7a..c54a3aa1fd3be 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -3106,7 +3106,14 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 			return rc;
 		}
 
-		if (ne_enclave->state != NE_STATE_INIT) {
+		/*
+		 * A slot allocated to take a device once its enclave runs
+		 * takes one in the running state as well. An enclave that has
+		 * stopped takes nothing either way.
+		 */
+		if (ne_enclave->state != NE_STATE_INIT &&
+		    !(ne_enclave->state == NE_STATE_RUNNING &&
+		      (ne_enclave->launch_flags & NE_ENCLAVE_PCIE_HOTPLUG_MODE))) {
 			dev_err_ratelimited(ne_misc_dev.this_device,
 					    "Enclave is not in init state\n");
 
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index 23e5908a9e8a7..c8ec658553642 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -26,6 +26,7 @@
 					 NE_ENCLAVE_PCIE_MODE | \
 					 NE_ENCLAVE_PCIE_VSOCK_MODE | \
 					 NE_ENCLAVE_PCIE_VIRTIO_MODE | \
+					 NE_ENCLAVE_PCIE_HOTPLUG_MODE | \
 					 NE_ENCLAVE_PCIE_NUMA_MODE)
 
 struct cma;
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index aed07a828e3e3..bb4c53450eb03 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -85,6 +85,17 @@
  */
 #define NE_ENCLAVE_PCIE_VIRTIO_MODE	(1u << 9)
 
+/**
+ * NE_ENCLAVE_PCIE_HOTPLUG_MODE - Allocate a slot whose PCIe bus can take
+ *				  a device once the enclave is running. The
+ *				  hypervisor decides it at SLOT_ALLOC time, and
+ *				  %NE_ADD_DEVICE takes a device in the running
+ *				  state for a slot that carries it. Requires
+ *				  NE_ENCLAVE_PCIE_MODE and excludes
+ *				  NE_ENCLAVE_PCIE_VSOCK_MODE.
+ */
+#define NE_ENCLAVE_PCIE_HOTPLUG_MODE	(1u << 8)
+
 /**
  * NE_ENCLAVE_PCIE_NUMA_MODE - Allocate a slot whose memory and vCPUs may come
  *			       from more than one host NUMA node. Without it the
@@ -702,7 +713,8 @@ struct ne_add_device_args {
  *		   An argument that ends at @vq_info is taken and gets no
  *		   @info_notify_index back.
  *		   The ioctl can be invoked on the enclave fd, before an
- *		   enclave is started.
+ *		   enclave is started, and while it is running if the slot
+ *		   was allocated with %NE_ENCLAVE_PCIE_HOTPLUG_MODE.
  *
  * Context: Process context.
  * Return:
@@ -741,8 +753,11 @@ struct ne_add_device_args {
  * * EPROTO				- The device replied for a different number of
  *					  virtqueues than it was asked for, or placed
  *					  their entries outside the info page.
- * * NE_ERR_NOT_IN_INIT_STATE		- The enclave is not in init state (init =
- *					  before being started).
+ * * NE_ERR_NOT_IN_INIT_STATE		- The enclave left its init state (init =
+ *					  before being started) and the slot was
+ *					  not allocated with
+ *					  %NE_ENCLAVE_PCIE_HOTPLUG_MODE, or the
+ *					  enclave has stopped.
  * * NE_ERR_INVALID_FLAG_VALUE		- The value of the provided flag is invalid.
  * * NE_ERR_MEM_REGION_ALREADY_USED	- An allocation was already given to the
  *					  enclave, or is its info page, or is the
-- 
2.47.1


