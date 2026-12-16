Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5F81606A32F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=t3JCl+2a
Received: by kanga.kvack.org (Postfix)
	id 9334D6B00EF; Wed, 16 Dec 2026 05:15:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E48C6B05B1; Wed, 16 Dec 2026 05:15:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FA4F6B05BC; Wed, 16 Dec 2026 05:15:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 56DDF6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:15:14 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D18C5C093F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:15:13 +0000 (UTC)
X-FDA: 85549438506.08.201A6D7
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	by imf25.hostedemail.com (Postfix) with ESMTP id A1590A000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:15:11 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=t3JCl+2a;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416111;
	b=ZQtLp/CgMMWehI2/RLfV3WDEdKolLvV8jEay5AMPuO15yx4rjVjSwsZkrKAxheWf+MUJLE
	TIq7ur6SvWiEyQUasofeb0Ep5JmIF9RXLDKo6ZCeolxac5uuSXmXMtT/BhwiCHi1QArm28
	U7RfnUajvmIEQieDIYojYFcCorRQMxM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n1FE8uj1pRzWsHi6p9mvvsWYsNypNR2CkuuUIgyXVbE=;
	b=tythNaf1+cpImhdz7Jss7hPYFukss0O3ohCpQQsoOizYt2Jd2yjs43J19jcdXV/+ZiFHtq
	HnwoPUrDqwvG3e6nA7PrZOUWn8kgDtCpe/818iWwNvFkZlb4qwizs2AM0FT1fdExfd7l3b
	GSz6pyy4fJOhQNnfk6WHoKAKD7oAMR4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=t3JCl+2a;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416111; x=1828952111;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=n1FE8uj1pRzWsHi6p9mvvsWYsNypNR2CkuuUIgyXVbE=;
  b=t3JCl+2a31YmmFbTwWSV7QSDNEs7RSAhM9lLziCyj/Q8/5nq4j1BKSEa
   qgbbU6OMhK+LNIomYOfkGUMoJ3MXw/zp8YMoG3pbSxXjRTbDDtWW2QKI7
   R28iLUNt8nduiPOIk8fBm35Aq8Yo9fi8HDHDgmS8PfP4SQh0BR0vGVWkC
   bIM3BoKlfGswnxjd52M5WchbWaqnsVMybwC0raMJhOMOGQYjKC+uNqo+s
   rvFuF6jBjPp6BknQKwD+O779b+PxBDi4MR1+OIeq2E/dE27zZTobQBnpg
   iE/HXkt171XmuDMLVkQ8lSej2QDplUxaeBE/EEPjuu0JLQjixS1GspyK2
   g==;
X-CSE-ConnectionGUID: pesgKBxhRdycP6xcYsOsgQ==
X-CSE-MsgGUID: IXnfT+2uQp2QTTEIgYpEoQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36967690"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:15:10 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:8557]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 0b19c899-2733-4e92-8fbc-63e41730abd8; Wed, 16 Dec 2026 10:15:10 +0000 (UTC)
X-Farcaster-Flow-ID: 0b19c899-2733-4e92-8fbc-63e41730abd8
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:15:09 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:15:06 +0000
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
Subject: [PATCH v2 33/40] nitro_enclaves: Assert the layout of the ioctl argument structs
Date: Wed, 16 Dec 2026 09:55:09 +0000
Message-ID: <7a2b5c61b04a01b5c4a744b636cb05579c0e5fcb.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: gh9b89599bpi1mry3hoscmrz9pjwztpt
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A1590A000E
X-HE-Tag: 1797416111-779006
X-HE-Meta: U2FsdGVkX18QElUswgak5i3dlkASKIAhT7e2m+BMsR0afVUC14pO3gInawb9EPDCUVF16xdOfgGoO5Ml8uvtaYhtFsnoe/8lSOqiyksd+FhGcEw+JJk5ajSNtAEBREuHfkYEwcEcJw4SEyxzRb2CklristRXAW2S/ZkOGIYQE0bQaX3GkCfsqlsyDOHUm6pkG/nZnFySV3IrVbLJv6pF0BT6ngcZceZstY23RkV0b4tNyf0A3Ko+ZyjI1RtKE5PhQAsvkfcmLuaHdaeZY7f1aEwMN/Naf5Rltx02+v1+mF5XagTqChcZVfKLP20OLLgDeSDPzfE2lNOwZSRdWWW+v2XXz29xjEFtQj0l0x4T+Pz9O2dqV0guc9EkZ6RGiVYlCuDGmebdx2tPS/ZQu+lDjq1lcnLrusMnhLd9WLs7wlif+AW8UH2t01/kyr7GqJhOF2leIWHMJoaunxaa/XiWiNCsIg35/AEgqU0yLFqZnfPEdSX1/Cr8F60EJbCbuNy9huA2FGCX+80lVfWhua5qJEp30fkFhnPEWXqZ0Z6AYFAeKSORdIap9MpFkKnHtX6f+MWzIhKazijOtH2SlNZ/f5qbmzbmqa6ZIuX7NYYZSNhZqb4HMIZkUXuQyjv8Gntwe6rsur4qHuGKnCtL8ea+zCIqUF8ACXuQqlUzzS244n6tkzHuYVg3tuMmF3SMe6wiOw2EBXo2jJQ15FkJUVQ5+uy2qe0HZEPtMTmCC/Hv6IMtXVYAbd+F+/X8Z18XiNN9eQXSQM6TMvAcXCgTMOKQ0zMD2cG6o4K6FZg2CO45pmdX3SHrJG69Pc8Nl52+oLNrEogWTvJTDuyP6St3FW/RogLLFyLGCJDjZ91F0fbyEO9frrKfXVUa/O+YOp0L7Xl4auRTINlaC2cimPS45Qxo11uRDe958f6AcULFQKgiZUnzauelZW+Hre7Cxfbjn90HtnNvkCVLLxwax5U1aQG
 tUO1vAu6
 SFu7MXoZoaaDvBgHOjvhb86j0AphSkLBXtWcesscthwWq4kk6YRQyTj1aEVJp/Q73jkLwsC4uZibamIXfx48/FkFgjnTPpfmadvEmvELaIfC0NTSfTbVeyCMNwuIoVmRbSq2XqARikj4llV5SQy7HDuGie75xl6OvyntBLZfsWJCsC+sPaUZbnC4AXnhsmkIhrx6kkoN8zidf+KyV3SvH573h7z2gA3j4qbrsZH8CWT+v9OcERhU3V7R+9AZBVyiWJ7YA7o9qE8a+4whAzuNSWj/97yp2zBO0aXVMX+3h6xYDZp6SObMUeHoqeMPDKzjeOJcm8qwlXWx9r8UBSMxTUyGETNT9NvX/Qy1ChTwLZgZe4HLtx4QoeyAUYoxhOfhI5UFiJsdgZi32lPT5scXSfhk5L0KkgkY6LERFEyNIRSWSDEVUQaMTfC+VgZaLQSS9uGADGfVAdnLFaIUqDh63pWgbvi0c1/oGzK7hS/C2xFKUosc0FRGXke7vDtLi5WDzzFdC3yVxj7uA8ZlbHRw/6srmBdLBQQcZOZdk0Ksb4hG6BV2QNl9nqFGSMp7WDtzX+tupQ3tA2n/PbhdHIQgW5eHEmsR6FQ//j/3Sbqo7OhPr0Sl/ER62oCWzZMZe+NQJaY/BU4e8wWShn2cWVm9jNQlCHPTyLGJxuu8Hmg2Lo5h9v+7MdPnWYYf4YzLAd0R2GpZ5nAV0TVvpTxyEy49W/A6TrqpFQrKow5RZPxQ3dj592pvUAS0nhtsQ2yCvAxGp/8CKGMjlxgP5/BQfn535PusH0EWjsxus+vMOFhC3A+lFtChgEUAYbetzov9+YdWVhbYy5XlwD4O7Htmp053qhuI6RsSkMM/JZPvkuh30OtcgREQ0Y79L7lJaWTWJUfejBkl6U2jUWS42Bg6VPG+OX2elDvLqpXtk/OBQSctZLSJHte0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The structs the ioctls carry are the interface user space compiles
against, and a member that changes width or place breaks every caller
built before the change. Two members of the same width swapped for each
other leave sizeof alone, so a size check does not see it.

Assert the size of every struct in the uapi header along with the offset
of every one of its members. A transposition now stops the build at the
line that encodes the old layout.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 74 +++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 03286cc49551e..e62c696afac55 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -82,6 +82,80 @@
  */
 static_assert(NE_NUMA_ANY == NUMA_NO_NODE);
 
+/*
+ * User space and the driver have to lay the ioctl interface structs out the
+ * same way. A size assert does not catch two members of the same width swapped
+ * for each other, so assert the offsets as well.
+ */
+static_assert(sizeof(struct ne_vq_info) == 8);
+static_assert(offsetof(struct ne_vq_info, msix_vector) == 0);
+static_assert(offsetof(struct ne_vq_info, notify_index) == 2);
+static_assert(offsetof(struct ne_vq_info, msix_entry) == 4);
+static_assert(offsetof(struct ne_vq_info, doorbell_offset) == 6);
+
+static_assert(sizeof(struct ne_shm_region) == 8);
+static_assert(offsetof(struct ne_shm_region, fd) == 0);
+static_assert(offsetof(struct ne_shm_region, shm_id) == 4);
+static_assert(offsetof(struct ne_shm_region, reserved) == 5);
+
+static_assert(sizeof(struct ne_add_device_args) == 688);
+static_assert(offsetof(struct ne_add_device_args, flags) == 0);
+static_assert(offsetof(struct ne_add_device_args, device_type) == 4);
+static_assert(offsetof(struct ne_add_device_args, num_vqs) == 8);
+static_assert(offsetof(struct ne_add_device_args, config_size) == 12);
+static_assert(offsetof(struct ne_add_device_args, num_shm_regions) == 16);
+static_assert(offsetof(struct ne_add_device_args, padding) == 20);
+static_assert(offsetof(struct ne_add_device_args, device_features) == 24);
+static_assert(offsetof(struct ne_add_device_args, device_config) == 88);
+static_assert(offsetof(struct ne_add_device_args, shm_regions_ptr) == 152);
+static_assert(offsetof(struct ne_add_device_args, device_uid) == 160);
+static_assert(offsetof(struct ne_add_device_args, vq_info) == 168);
+static_assert(offsetof(struct ne_add_device_args, info_notify_index) == 680);
+static_assert(offsetof(struct ne_add_device_args, padding2) == 684);
+
+static_assert(sizeof(struct ne_notify_eventfd) == 8);
+static_assert(offsetof(struct ne_notify_eventfd, fd) == 0);
+static_assert(offsetof(struct ne_notify_eventfd, notify_index) == 4);
+
+static_assert(sizeof(struct ne_vring_call) == 8);
+static_assert(offsetof(struct ne_vring_call, fd) == 0);
+static_assert(offsetof(struct ne_vring_call, doorbell_offset) == 4);
+static_assert(offsetof(struct ne_vring_call, reserved) == 6);
+
+static_assert(sizeof(struct ne_create_vm_args) == 16);
+static_assert(offsetof(struct ne_create_vm_args, flags) == 0);
+static_assert(offsetof(struct ne_create_vm_args, slot_uid) == 8);
+
+static_assert(sizeof(struct ne_add_any_vcpu_args) == 8);
+static_assert(offsetof(struct ne_add_any_vcpu_args, numa_node) == 0);
+static_assert(offsetof(struct ne_add_any_vcpu_args, vcpu_id) == 4);
+
+static_assert(sizeof(struct ne_alloc_memory_args) == 16);
+static_assert(offsetof(struct ne_alloc_memory_args, size) == 0);
+static_assert(offsetof(struct ne_alloc_memory_args, nid) == 8);
+static_assert(offsetof(struct ne_alloc_memory_args, flags) == 12);
+
+static_assert(sizeof(struct ne_add_memory_region_args) == 8);
+static_assert(offsetof(struct ne_add_memory_region_args, fd) == 0);
+static_assert(offsetof(struct ne_add_memory_region_args, flags) == 4);
+
+static_assert(sizeof(struct ne_set_info_page_args) == 8);
+static_assert(offsetof(struct ne_set_info_page_args, fd) == 0);
+static_assert(offsetof(struct ne_set_info_page_args, flags) == 4);
+
+static_assert(sizeof(struct ne_image_load_info) == 16);
+static_assert(offsetof(struct ne_image_load_info, flags) == 0);
+static_assert(offsetof(struct ne_image_load_info, memory_offset) == 8);
+
+static_assert(sizeof(struct ne_user_memory_region) == 24);
+static_assert(offsetof(struct ne_user_memory_region, flags) == 0);
+static_assert(offsetof(struct ne_user_memory_region, memory_size) == 8);
+static_assert(offsetof(struct ne_user_memory_region, userspace_addr) == 16);
+
+static_assert(sizeof(struct ne_enclave_start_info) == 16);
+static_assert(offsetof(struct ne_enclave_start_info, flags) == 0);
+static_assert(offsetof(struct ne_enclave_start_info, enclave_cid) == 8);
+
 /**
  * NE_EIF_LOAD_OFFSET - The offset where to copy the Enclave Image Format (EIF)
  *			image in enclave memory.
-- 
2.47.1


