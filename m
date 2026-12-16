Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E4A5606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rEk8m2Zy
Received: by kanga.kvack.org (Postfix)
	id EDA176B05BD; Wed, 16 Dec 2026 05:15:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB1EB6B05C8; Wed, 16 Dec 2026 05:15:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC8AA6B05CC; Wed, 16 Dec 2026 05:15:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A76306B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:15:50 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 813B41A0E9C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:15:49 +0000 (UTC)
X-FDA: 85549440018.01.4037D7B
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1266240014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:15:46 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rEk8m2Zy;
	spf=pass (imf17.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416147;
	b=tyHy7Wb+/XRg6uV74y9MYzeIi6OhVpey3JVstSmKrYeyakxg8Ckox3rZzW3whAr6+uB6h2
	2ZodTIoepbrZew1xChE7GXOnfqRrWBgNsYkVRDYXf3odOZq8PBH6WCaRbKl4oB/4oEOFhd
	tza96GFBubM+ezstgDBKcsfOtCfVzVA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=79TjJuNXSQVotq41ed3oYfHi1MYWbKe6f41J2iffid4=;
	b=wwjYHqWlnuOvh081a44iVrvxamphgmhvCTXfA+onGEsYeoIGpSeRo2ny4X0RTQuf5LA1yf
	kqYBQMKXen/Lse6QD6k2c4dLa2afxTNuIkH6VZe24KD5RT1KbgSTSxGMNcZUNoYm6f1cOx
	nABjwcMc2U7Wj7RiGWNSOcsOSJST+YU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rEk8m2Zy;
	spf=pass (imf17.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416147; x=1828952147;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=79TjJuNXSQVotq41ed3oYfHi1MYWbKe6f41J2iffid4=;
  b=rEk8m2ZyVyHm5e3PCa7OM4Iw5Sl91wdN7S3EXrUDs90OiWGj5isE1bsn
   IKh1VfF1fgsugt+xJWMITgoyZw6Wk7cW6y/74Qev/coVcjN2vl4QUzpAI
   vbu+/Rn/qsB0skam3NlxuEeYn2WSYe7CIbWTX52aH9x2FHjsUvqu9+T9D
   74I6sUIfG26OKLwr8Ji0/5Cluy66WHVWtrxJV2wV1WSsHBiX5ydPc66I/
   WsB9UzZ1k+F+dWG5NByD4JEwNd2gs4FEDMLm9mOngehKeTOZNX5QvyJAY
   f+MYrwUMoS2fM3JTZTLU9NZyOAV+MhKKSc0txsZTFoYTsKZGo1nMr0Yhl
   w==;
X-CSE-ConnectionGUID: N4YyIG14SryM4Nw25Bxatg==
X-CSE-MsgGUID: hfUgQjmrTV2N+5mtQvET8w==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37165223"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:15:45 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:30820]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 948ab749-273e-470a-8dfb-9f864ae9f103; Wed, 16 Dec 2026 10:15:45 +0000 (UTC)
X-Farcaster-Flow-ID: 948ab749-273e-470a-8dfb-9f864ae9f103
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:15:45 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:15:41 +0000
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
Subject: [PATCH v2 34/40] nitro_enclaves: Pass on the Nitro Sandbox launch flags
Date: Wed, 16 Dec 2026 09:55:10 +0000
Message-ID: <fbbbf4a661bd778b84c5c07062a6af9b5f1d55bd.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: h1kyg739sgpka9n7zqxs1uir1n85b8wt
X-Rspam-User:
X-Rspamd-Queue-Id: 1266240014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797416146-435866
X-HE-Meta: U2FsdGVkX18h35CT8kBuqU/MvoxWGFe1pCQ247ep8D0O6Y5x/aK6CFt18vBbAGjp/1x1v3wun5JKjwxAvCVxWHQXL+rMNS2kheFc8TTu6sqOk56BnCzjAziNrHnt9He4DOuITqyXjcAzb4SGps4FBNhp2WSjmYREUf0EPXDmuhbWfCTRyBspIcrk3JgqsbeARmfy/dOT4PPxrveIm7lCOZnvVBPDove/hQAVmse6Htm99GrXxxTIE54i+mCOr46Lr9JUCDYnoT9sv4du8EBFZ7JOCpzUMq1U+Elza5EwoNinjLAcorTltBaZ+UjedzcyBm6TTg6ia446QGaeGoIxCv73iT+5JLZAXawg3+1OpgLH7ZEb9Va+zo9knFl9m3b3bSUiL0aTlCEppMRZ7hjEs0+CU3niifrjdNKCNnm3F3MYLvBezXtkm4UxU78FuqrthY2MJyK6SiflWHhcj+0t70yMtA6Q/94DpKMmwLtCMNMlJ25Ofd50/BD3WmlLm8TxRNtfvPDgukEzABKL2Wg5foxOZZ2sp3+Lurh341hF+xDv1sfDTr1MOMDn+Q/7kmmrIBBygsmWVufMcbt+nK4ZoUWdOZuCwwEFcOLk7URmJmtHC97WjMmq9bCl+4hCvg/eIEzfLnB7dqH8Sf8x6hAyDk8Qyh8C8Qc5nu9ry1WdJR1tH7AdebAryRZWppkAx1TM4h2xZ5PQhZzHel8whncinDFHZEMnSKuuNt4YLxnYyU7L6NNTd7hkCu7Q0j7U86V/6zZwdF/NiwEcjVFZjL5OeOxsNM4jRsNvRI4DF+O6TlBywXI/j/rieZojU5XFKbGTR/uevPCJADZ+ZgUGFvqt7usaTlHnDBoWa4s1Zfc2oWvcdd3EAPbkrEH4zQGHgn/6MRU9Nb14tx5uFKMYb+vVzKS9iYkeFIqczuDZJ+g34eWEy+xz7sZKPanINzxNow43fp63XO7S4BxMG3qOGDJ
 RvwAK9GD
 ip/HGVIusEOLJoOa+Tf3Vy+T7ONZXJb9cjQh1r4vmmzywunG0mg/+l+/cQ06Jh5KXgpko8An4gTJDl7BvV57Yw9rPP5IqOnToWgqLxyBe0Lm954thKEiTighiZDX4j2RhOjtQUhKEQOC/vPB01bidTk41BiNSb1yux5vF9o5mfbE+fD1O831eaQ4+4y2ovlgSJcw5CHze1Okfmg3nspF6LcUArvelXN1tKiUciCfQ3Yc8NH8vjFmCq431y8tvUTMFsL9iglpBpnTi7SlyntiMiI8zcKJvdPPX2ETt2wi16sASyBqdYaR01Itw2/q+TEGD9WD4swFyXacC2kLoo85Jo+tVnMFTRZW6Zd9lCWY4/GKkaVDOtzmkrJ/HjdRXrtpK9cp9SaodW2eGKb1g3uK3BH2CgV9RvC3g3sHmjPg4bcNsv3GbAp/M8lb88YW7FKGPpVcJrOAvT3q52PypxGUgZOocvPU5a+AzCuSiJb4A4zePBtgZmD15PGyFIWkwyD8+lciiTwFff2D2jVIeMZbzNs4kl7Aa4yvfJu2eTmyqZcWYA74FIJJ38WXs84hWN428M+ViD88QQRLFZvJm7OWKJlLGgYiCfF95RjFPD1hExocEEM6NRy/0AdPKmbFeAn4iOF9Tck/brsWZjiuQZt8TzQxI0lGCymIYta7Oah23z0IZaa690kndTEf3tVcMxbivSq6O/NNP0MaB9W3DNlzBqI8U8FcrGWRHrxIhi8eTE7DKD/sPEvTBsVmd2+AZwpPTI5Gb0quzqVNnnw2X0ttjLHyQMS9X/3HpEdKP3lUiQNHZqrEZDBmf7+IAASpN8kpc8Ryv0k9JcVSSppWmjDTZFcXQ9DJUIJidSjjai7YKSfvK8ZU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nitro Sandboxes support multiple flags to enable or disable particular
bits of functionality. These bits are typically in sync with the EIF file
and need to get set already on slot creation, not only when we start the
sandbox.

Add definitions for the first batch of launch flags and make sure user
space can only set known flags:

NE_ENCLAVE_PCIE_VSOCK_MODE - Parent may add one single vsock device
NE_ENCLAVE_PCIE_VIRTIO_MODE - Parent may add (almost) any virtio device
NE_ENCLAVE_PCIE_NUMA_MODE - Slot may span multiple NUMA nodes

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c |  2 +-
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  8 +++++
 include/uapi/linux/nitro_enclaves.h       | 38 +++++++++++++++++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index e62c696afac55..1b06d8a6097dc 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -3550,7 +3550,7 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
 	int rc = -EINVAL;
 	struct slot_alloc_req slot_alloc_req = {};
 
-	if (flags & ~(u64)NE_ENCLAVE_PCIE_MODE) {
+	if (flags & ~(u64)NE_ENCLAVE_FLAG_VALID_MASK) {
 		dev_err_ratelimited(ne_misc_dev.this_device,
 				    "Unknown launch flag bit set 0x%llx\n", flags);
 
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index 6137aa9ea74e5..bdcda83791f97 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -19,6 +19,14 @@
 
 #include "ne_pci_dev.h"
 
+/*
+ * NE_ENCLAVE_FLAG_VALID_MASK - Every launch flag this kernel passes on.
+ */
+#define NE_ENCLAVE_FLAG_VALID_MASK	(NE_ENCLAVE_PCIE_MODE | \
+					 NE_ENCLAVE_PCIE_VSOCK_MODE | \
+					 NE_ENCLAVE_PCIE_VIRTIO_MODE | \
+					 NE_ENCLAVE_PCIE_NUMA_MODE)
+
 struct cma;
 
 /**
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 0c7123e8be231..b5545365b4289 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -58,6 +58,44 @@
  */
 #define NE_ENCLAVE_PCIE_MODE		(1u << 6)
 
+/**
+ * NE_ENCLAVE_PCIE_VSOCK_MODE - Allocate a slot whose PCIe bus holds one
+ *				virtio-vsock device, attached before the enclave
+ *				starts. Requires NE_ENCLAVE_PCIE_MODE and
+ *				excludes NE_ENCLAVE_PCIE_VIRTIO_MODE.
+ */
+#define NE_ENCLAVE_PCIE_VSOCK_MODE	(1u << 7)
+
+/**
+ * NE_ENCLAVE_PCIE_VIRTIO_MODE - Allocate a slot whose PCIe bus takes any
+ *				 virtio device type %NE_ADD_DEVICE offers it.
+ *				 Requires NE_ENCLAVE_PCIE_MODE and excludes
+ *				 NE_ENCLAVE_PCIE_VSOCK_MODE.
+ */
+#define NE_ENCLAVE_PCIE_VIRTIO_MODE	(1u << 9)
+
+/**
+ * NE_ENCLAVE_PCIE_NUMA_MODE - Allocate a slot whose memory and vCPUs may come
+ *			       from more than one host NUMA node. Without it the
+ *			       hypervisor refuses a slot that would straddle a
+ *			       node boundary. Requires NE_ENCLAVE_PCIE_MODE.
+ */
+#define NE_ENCLAVE_PCIE_NUMA_MODE	(1u << 13)
+
+/**
+ * NE_ENCLAVE_FLAG_UNMATCHED_MASK - The launch flags the hypervisor does not
+ *				    enumerate. It answers for them when a slot is
+ *				    allocated with them and not before.
+ */
+#define NE_ENCLAVE_FLAG_UNMATCHED_MASK	(0x003fu)
+
+/**
+ * NE_ENCLAVE_FLAG_MATCHED_MASK - The launch flags the hypervisor enumerates.
+ *				  It answers for them before a slot is
+ *				  allocated with them.
+ */
+#define NE_ENCLAVE_FLAG_MATCHED_MASK	(0xffc0u)
+
 /**
  * struct ne_create_vm_args - NE_CREATE_VM2 argument (in / out).
  * @flags:	Launch flags (in). Flags select properties of the
-- 
2.47.1


