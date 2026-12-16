Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80303606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=E48f8ut/
Received: by kanga.kvack.org (Postfix)
	id 89FEE6B05BF; Wed, 16 Dec 2026 05:19:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 877B16B05C1; Wed, 16 Dec 2026 05:19:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78E2E6B05C4; Wed, 16 Dec 2026 05:19:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 11B356B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:19:25 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 95F5D40983
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:19:24 +0000 (UTC)
X-FDA: 85549449048.04.551855B
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6535340002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:19:22 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="E48f8ut/";
	spf=pass (imf17.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416362;
	b=oZrhHhYfj0dQoy+gMCxfZdX6p7+L2fFhQz1hGL9R/NGiPzHNXrzSYW+MMeZ1DA5g6UJP89
	vTDgjMVJaTkXO9+UFBT8QxDOJ0ViRdZrvsrtuLsRMcoF3lpb4iJNUiXvppWG7dYKHBGE/W
	MpIKc7HAZVaTDRUHm0zCkI2ElOaCJD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r3+S1ai27SYNmAdo0Xz47lffi23Qv6W3amTvwcw5q50=;
	b=jFV/HQXVUNByPGuexf4Ygfiyo5/o72Tx0fXzyoLIBU+l1yrqG23RlabyfHTDcRdkXC+DGQ
	D8xvqYRgnCgxgdWEURg+EZOEwaw7kU8S/9glleKbtISXgYlMhHdRKFi4s77+ifZ+YPsRtc
	AfWob9BxmjIbIVSx84QNX/1yUeNBMnc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="E48f8ut/";
	spf=pass (imf17.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416362; x=1828952362;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=r3+S1ai27SYNmAdo0Xz47lffi23Qv6W3amTvwcw5q50=;
  b=E48f8ut/+d6bnySrCD2BXiTpmXTxAB8sHavefq+U6anrIE7Z+ygIlocO
   9cGXM6pACE+MpSmG2ft1Mx5rl8AXd1y3GmQbTgyFbMCKAl3MKMqsgF8KT
   H/MM8khjBGtwFavgketP88tnFoJrPHro5EuzMa0SZtfT52qcWffaeql6f
   CmOwHJILV3mVrD5Rd9Z3BbswCqPXhfCvlkH9gyGm0OxSYyjAIXBvwlevX
   V5A3l/fP0ZNOMu6e4pGYaI51/chiskXhK4qYjAQRKZY8O3X2loTeIdVVQ
   VgN0T3DhKOOhRiILLdMyYRgvDPdPBRiG8HAgqN2onWUC0xz4GJMuNgmu/
   g==;
X-CSE-ConnectionGUID: r6yrmYU6Qt+LW7jBN4gyfA==
X-CSE-MsgGUID: FFnlHQEpSie8S3yK6LyxNw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37046623"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:19:21 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:22189]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 73d48794-e125-4d22-8a6c-fc229ce5d11e; Wed, 16 Dec 2026 10:19:20 +0000 (UTC)
X-Farcaster-Flow-ID: 73d48794-e125-4d22-8a6c-fc229ce5d11e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:19:20 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:19:16 +0000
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
Subject: [PATCH v2 40/40] nitro_enclaves: Document the driver side of Nitro Sandboxes
Date: Wed, 16 Dec 2026 09:55:16 +0000
Message-ID: <09c0e5e4316f4bcf20687a8a4293169a01c12b61.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6535340002
X-Rspam-User:
X-Stat-Signature: kooq54ur97drs9ymwn6qasz6qgx19a1m
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797416362-910050
X-HE-Meta: U2FsdGVkX19yWmfyGolpAPxKB+qr5poNtKUWFqJ8gnIjQIMNwq8o8SSsdN8x0qOZcD1umPKpAelac5SWvXg0X6+g3+WDL5+n08qtjaHcvTQBiY/my334ewdRDf50/tcigTJ+7Bh5cI9jlPejX52pU8zlI/MrQy/gps+ARMyji6EWQuFCi1cGBXyrmMuJW/DQFtApzCDop+DoE0ifT3QeXBMBumgWFNE7g+ylYRDhiJzswShelQ3AkXn5H8moqUuNpMhdpa00oKXcyFD+g6Q9idqdAhY7K/1buZjF1OKbAEMAt51fwqkL4cczKuAuvoG67mAhQDSXC4mZ6Ntncm1/+hPFOJRk7OMpjRnjuZXnOQEISdJUmK83E+2QcXanEzu8GvZNZEXea1L4Rsg/DErzU/zHU1Z5fQA2nz1hqSCWWmf7XkA8+TSlVwZK/C5yJ59VW18kyGcPzWGRMzxoKQs8NiX1LC1WRr81vRQl3WsmGEMk1LHXMO9WX7kOMdfrFZZrh8SPcPU4ugzi+Io7Uyn5t46tBL+ytrY+3dikPWcsFdylTnw/iradOi7k9JSQwI57mZ2Y0nnsOIOqWSp6K41eoDgGQtQ+aSpt/SS1bK/wGHQ66Q68qzdzMuc36xNl4wmcQUBDrhND8lQo2gCL/sIFXifllKzqMBulqXs4yNcUSZ9vN2qawTeH+CrnreZDKXsvjfxSbfPB+4d7gN6A3iDTBSZ5+KM8ySEGlKXJEFFArqXw4NL6IxWNr2mqwiFw0NPIkEj5QZCWzQRVpSYvq+iuZ0Sz6SFqdboddalX5hIMsBWkUsJ0eNiIxMylj+QrPwH8WLQB+4mwLThDBZezOitrxRrkzUUp+udAF8QGWuAltIl+tB/SYn9Eqwg0MDvEP1ea984ird4LtawWGM4JZdxkY/VHELk6STwMu2B+GMHgPMY21V9WjSKCiKFbWPUbMF8OkmiRIlE/XcmkY/Soav8
 xouFFnKv
 gO+s0ooDHtnMRHDIQ72DSYiRwdp4cWzWaW3+3a63wXkBOwoYgzbIKECj1Th1PBv7WqIMbUydN4K3nyZdZ6oSbz4CmRHLHYPbpyvOBW2x7d2M023rQgJEPYVMKngV5oF63gMaXFaeYrNnURvHDh4fOie+SOMyAYX/98cgVjYQGytWKRjzuilCDHRRbXs+mG6hP5Rb240THJhJRyF/1NA53KDqh/VCtrxgR4QTICPJ/nZiFdXHGH5WT4bUtq5RlKWyN7odm9O9tQSziSgfSS6BcUjgusRQ6RHKVbS1dIhs9NSgV/WxB7yI+9l7I086izt//iFOiWfry2XPFbSsYtvruXRIdaJ38iYO2sUj27746Wm09VS5fIjAUDT1QzEG1FQWPIJr/NVLNFxSVKXpXWmYTH1oJkGqlpdvinW2jT1PlTfgTP1O8OTaUE79Q8dCNnl457Hq9WHuIFZxotdZA4+ajRjgCZV3iVKbkkiWnqdmfINnms195MG9hP0GjrjqlH8XEO2qb8CjI1NSdrH1b9pcD63KRBR7Uz+lf8zzfWaxbBXQOAT1KBHKooDtCkZW9jdGS9rZ1uMvIsMuTnZb64fHKNnD1JXxteeFPVsvc7jOJBbHs4auV6J4Ds/9eE9yrSQqr/ZOzTkesGqjycD7ZtF43Ytb2515A2YNP+tsrzOEiQ+E1SNVcSVqdllP9zBCPZrW1uEM7J9Sn8CnZDxluMHsvuvHAAoHAIUec4lyzJhH7jbzvG2eEP3ztNIrUXlrGP4U94+QZG9ia5pLxLikHz5YAs9fqSh+S+Ailr9UwHS9BL9RDtfqst9EUBETM05wznZDEB90cPe6vMO5kubVG+YfUb8hJYcFDvCYQKVC4bUBp8NONsJ9+Ow3W1/rwCTBlv5BlVKg7n9dhL2q6LQInNZfpkk5GtoSCKcnG/iyEFwJTGZrOf0L6+R/UgkV74V/a/X7nAmwAVzGwmLSMWtc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Users of Nitro Sandboxes and authors of their parent tooling need one
place that explains how the calls that Nitro Sandboxes add fit together.

Document the driver functionality that Nitro Sandboxes add in
ne_overview.rst: what NE_GET_CAPS reports, the launch flags
NE_CREATE_VM2 takes, direct mode, why a slot needs its info page first,
what NE_ADD_DEVICE names and returns, and the two directions an event
travels. Link the public AWS documentation of Nitro Sandboxes for the
user side.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 Documentation/virt/ne_overview.rst | 82 ++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 3aa33d3f06cf2..ee9a2f8c1bc1d 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -270,3 +270,85 @@ The device holds every donated page until it is told to let go, so the driver
 takes the whole pool back when a probe fails after donating, when it is unbound
 and when the machine shuts down, and the pages reach the allocator only after
 that has returned. Pages the device will not give back stay with it.
+
+Nitro Sandboxes
+---------------
+
+Nitro Sandboxes [9] build on top of Nitro Enclaves technology. They provide
+a sandbox VM with parent backed virtio devices on a PCIe bus, so it can have
+block devices, network interfaces and a console like any other virtio guest,
+and the parent provides them from an ordinary user space process. The driver
+functionality that Nitro Sandboxes add is described here.
+
+NE_GET_CAPS reports what this kernel implements: NE_CAP_DEVICES covers
+NE_SET_INFO_PAGE, NE_ADD_DEVICE, NE_SET_NOTIFY_EVENTFD, NE_SET_VRING_CALL and
+NE_UPDATE_DEVICE_CONFIG. The argument carries its own length in struct_size and
+the kernel writes back how many bytes it filled, so a caller built against a
+header this kernel predates can tell a field this kernel never wrote from one it
+wrote a zero into.
+
+NE_CREATE_VM2 takes a word of launch flags, and NE_CREATE_VM is the same call
+with a zero one. NE_ENCLAVE_PCIE_MODE asks for a slot with a PCIe bus, and the
+other launch flags shape that bus or the slot. The flags in
+NE_ENCLAVE_FLAG_MATCHED_MASK are the ones the hypervisor enumerates, and two
+fields answer for them. ne_caps.supported_matched_flags reports which of them
+this kernel passes on, and is the same on every host.
+ne_caps.hypervisor_matched_flags reports which of them the host behind the
+device says it implements. A caller requires a flag in supported_matched_flags
+always, and in hypervisor_matched_flags as well when that field is non-zero.
+A zero hypervisor_matched_flags means that the host gave no answer, because it
+reports no flag or because there is no device to ask, and NE_CREATE_VM2 is then
+the only test. On a device that takes no launch flags at all, it fails with
+EOPNOTSUPP. For the flags in NE_ENCLAVE_FLAG_UNMATCHED_MASK the answer comes
+from allocating a slot with them. Bits outside the matched mask read zero in
+both fields whatever the hypervisor does with them, so a caller masks its
+request before comparing.
+
+Nitro Sandboxes introduce a mode called direct mode, selected with
+NE_ENCLAVE_DIRECT_MODE, in which the parent keeps access to most of the memory
+it donates to the sandbox. Direct mode disables attestation, but lets guest
+kernels that do not place their virtqueues in device-provided memory run in a
+sandbox. A slot in direct mode takes NE_MEMORY_SHARED allocations as memory
+regions.
+
+A slot needs its info page before it can be given a device. The device reports
+how the sandbox reaches each of its virtqueues by writing the info page, and
+NE_ADD_DEVICE reads those entries back out of it, so NE_SET_INFO_PAGE comes
+first; see `Memory pool`_.
+
+NE_ADD_DEVICE names the device with a type whose top 16 bits are the class, of
+which NE_DEVICE_TYPE_VIRTIO is the only one, and whose low 16 bits carry the
+virtio device id the sandbox sees. It carries the feature bits the parent offers
+for the device and the opening bytes of the device's configuration space, and
+names the NE_ALLOC_MEMORY allocations the device works out of. Each of those has
+to be NE_MEMORY_SHARED, because the parent drives its end of the queues through
+a mapping of one, and each is named with the id the sandbox knows that region
+by. The driver puts that id in the top 8 bits of the size it reports for every
+run of the allocation, which is how a device made of several regions tells them
+apart; the parent and the sandbox agree on the numbering and the driver does not
+read it. A device that works out of the sandbox's own memory regions says so
+with NE_DEVICE_NO_SHM_REGIONS and names no region. An allocation is a device's
+memory, an enclave's memory or an info page, never two of those, and the driver
+holds it until the enclave is gone, so closing the descriptor does not take the
+runs away from the device. The call returns the id the device was given and, for
+each of its virtqueues, the interrupt vector, the notify index and the doorbell
+offset. It takes a device on a running sandbox when the slot was allocated with
+NE_ENCLAVE_PCIE_HOTPLUG_MODE.
+
+Notifications travel both ways. Towards the parent, the device signals through
+an interrupt multiplexer built into the nitro_enclaves device: it raises one of
+a pool of MSI-X vectors, and records in a bitmap page per vector, which the
+driver donates, which notifications were raised. NE_SET_NOTIFY_EVENTFD binds an
+eventfd to one of them, which is the kick of one of the sandbox's virtqueues or
+the change of a device's entry in the info page. Towards the sandbox,
+NE_SET_VRING_CALL binds an eventfd whose signal rings a virtqueue doorbell, so
+the sandbox learns that the queue has data waiting for it. Either takes
+NE_EVENTFD_UNBIND in place of a descriptor to release the binding, and binding
+one the caller already holds replaces the eventfd on it.
+
+NE_UPDATE_DEVICE_CONFIG writes the configuration space of a device a sandbox
+already has, naming it by the id NE_ADD_DEVICE returned.
+ne_caps.max_config_update_size bounds how many bytes one call moves, not how far
+into that space they reach.
+
+[9] https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandboxes.html
-- 
2.47.1


