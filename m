Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42B2A606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AKNzU36Y
Received: by kanga.kvack.org (Postfix)
	id 55AD66B05C2; Wed, 16 Dec 2026 05:00:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F3A26B05C3; Wed, 16 Dec 2026 05:00:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 394406B05C4; Wed, 16 Dec 2026 05:00:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 085276B05C2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:00:23 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 055D180953
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:00:21 +0000 (UTC)
X-FDA: 85549401084.18.F47CDC0
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	by imf25.hostedemail.com (Postfix) with ESMTP id 83B8EA001A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:00:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=AKNzU36Y;
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415219;
	b=0uXAKtiEhx8Sjb8UAYjBXYNOtCpSAK+sIGiHuSQZTS+u/VXWvWypRbHba/jhnA/NfkXUBG
	odZozFZRe0ytFDvGzOxPL2K9tsUVn+P7BCs7sE9HqyRCnBJIJ8Ku5uIE+JVF7f80WIcr45
	itRijX8athiIzvoTq0HTlIojaGDOefo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1edOaz693zbPS+HcsKINfuilSDfx+WZWwd6DLwuoDTM=;
	b=1c6W+6kOZOIMiM9t89l1UAncGFEOSpEJN1H8SAecOhr/TUJD0kVvJW/yBgYbQ0RwyuF828
	5rOJRE0dZ7giw1Ocrhg8jYZrY80iH2BbJ/izTmgmVmZiLaQOVykI0bLgFyNxg4S7Sw1mJC
	Q209H5St6Uh9JoZfpz1xDuuLv4Hzz4c=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=AKNzU36Y;
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415219; x=1828951219;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1edOaz693zbPS+HcsKINfuilSDfx+WZWwd6DLwuoDTM=;
  b=AKNzU36YeFB0Yy6e7AloQt3RZG+4K0F/DIB6a6FKRV0jwU7z0KdL0379
   aN1sWNhc0t7xTxEee9D95P7wY7BMhUEwcJRIeVVhfjtLl9fwj/9qtBjTv
   ji9d3SCgIqpeNspZ9HIngyy3xiskR7PaxePuxh1IWi9OCeZkGzBd+Lskn
   qFrXWsDFBo5Cf04SEgwBom1o0AggwwqGrGFh0zcM9o9dHS7RsJ1+TrdLV
   uXno++4a3WTGe7JFvjkdkJcnsLXLWVs/UDpe7cMKp5l9VqvTvfURj+JtU
   V4i1NqU5/H+Ibh4vFZ3As7dh4PfF3mximzsV0Xtkfl36DfUsgELVbAdfA
   A==;
X-CSE-ConnectionGUID: i3rM1y95SY6XwOfmabhO/w==
X-CSE-MsgGUID: rizLch9ORGyBe4jNSqpNMQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36971617"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:00:17 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:5732]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 84a59952-ae9a-44c4-a2ad-548676221ac5; Wed, 16 Dec 2026 10:00:16 +0000 (UTC)
X-Farcaster-Flow-ID: 84a59952-ae9a-44c4-a2ad-548676221ac5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:00:16 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:00:12 +0000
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
Subject: [PATCH v2 08/40] nitro_enclaves: Add NE_ADD_MEMORY_REGION
Date: Wed, 16 Dec 2026 09:54:44 +0000
Message-ID: <8ccef6a5623092198c5137b7d82f401f2180879f.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: tzwon7znn5tkfk1o8aeqt4mugg7upn7e
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 83B8EA001A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797415219-413705
X-HE-Meta: U2FsdGVkX1/DDg5XVWABeq8u6CjIO1n/W9iGoUbj3+jYabQ5Q9RVSqmaEcotRAV6TkAirUPgGUNJX00rBrvPnL5iylU14Ih+WAdKAagsNBLNTrtaA+XXmUMHYcJXBEsJNwjKbhIk0VtfjI0m+6nGOkFj5ckgxZrEi8DJrebjhUZQ14ZVBH29//jU/JJX9/xlVTzvp9tdVTZvGEeUA5q/iZeZ5xN5ySnO9SfZQav0LMBeJVeKxKOB88ivOFqWPeTGdA7uSwYkh1AJMfFjyMB1f9HEyMe+1pkd+aq2McuMzt2Y8uKzra5XWYgo/MJoDryOLghAqlKTHONPhYqw3MqZF9bSjx0ZdHNMQaV/O50Bb9fMfZc6O/e11jfq+Qj/FaK6D9ekdxA3FrZH8N4gB15CIiVixTcMiayJKoXed4Ldb2gYV1bgdTmRO9b56dLBAun5hQkT5wbnPupvq3EDBn23lXiyZNFy6vrWg2bPfNJY0rf8mFNxbrqobsFQZ2FnNVWZS2UuIOC4M4xgTs7KDXqCL/7m0OGhvHZpQWoUV7TViw+nFo/uLapS8VyBlB1RCSRLPzwWRk7W1bBRw9NRjigmFUWf7eouexokrWXnaLysFei+pj4pq4l04zqXtsGTb7OSuA936RJVS/Z7kF89z98rps9fAxmfdL/v8FY/0Kpdrky2+IKemgCogKIwWFmYq0tbT5jA46Nv/VCadJD6tj5qMuxQyU16RlLLKrOWXQ1JnncDd1H0H3lIy9MFvOmWV2hBtKQGdBqtUgF5kCDy4kwKOqsKFKp+6W8xd4mqVnxVgQyb36pEcxRZZNjzFB4QRxxV1i1UKQIAM/9M5FLdEfYP9VXfPMTBTzSMTqEAMkYf2x1QVC2Ji9xdgg8ec8a8+/hd/KLfLyFv/K8kxHrq2gyM8fPESyPXjGft44QZh3P+WFKnDYFNL0+ihgunpy+uZsHpHbN9C7y0totRhKYnPPJ
 az2MNJkl
 5DAA6ez8HnF5fpLJ3tbNZKx51HdE88wPNhgvdLalz1Vkn9f170ryBx0nQ8W4xDVxa8v73dWzZnSeRlIzu+ZbvNS03QyNIATo9hxxWKx9m57FYmR0f0KJEiQneOYhmZeubj5kwL7IKv3sdopny2NbiNSWdGhjAuO8JLVN/Tc6I50jkek3diogYznLztpDnQXEob3Gd5ZMk4xSPrI3kECJEH/8gPhYnrUt7QOGCSvSyVWCCQA7eFrEUNlGVe9Svu+Vwu7WN1QwAXp5YJdbpLxNa/q183XlNroOyTYSmudqsV0f/zyK+zVVnUr0n+JOQWJaqYq1IrxTM1Dj694kfaNC+gDmf72j1E0lmVfA0o43uVni47WBExlCn2Ia3OuJ+hxoEUGrovVlGN0yZq7sjwFQSRtj+6KI6tuWCwgDdK/PT5hNGiH9veBq2jxVB9FlW+zjFl/iCf++0MS9ysISO1qtyZTK3DAQXDHiE4UhtvEVTcXr+YmTseeyx1oOix6j9lllDi0FmhRZ2DxAoNRZCi2tzkxICzbL21LXQSVPtzZKzbfZXHfhXiIY1UdhbXNdRsuY4TiqoKRRoCMmREZLEMrAEBdG5QuFw+Jw0AIRQFADQ0wBDLH7dPXvT4+ZSfGqBzDjvcVqVuCCtEPKq1iEEQAkFK224WEv6jfZPlTIKPyPCi0H9EY1Ri0cwh2cCip5Yr074hZAMy6TcbO3QgL2omRt+T+sy0KRkMEkKMomHly52zfcpzztpbF35+iNeJ/a0NBOIzkS+kFRD0jiQaYd/8Lirl8rEfa91jZ9lHOjyzndbj/Ps9JeLEffSumLiZMEsySzK/5vAILnpiUSB02278eCYiTJ71ZjgU6zXEKL3q3vl+4BJ3jDrfSJ6CcU0Q/4LqL7FE7EhN6o6cEQm7yBbssaVskg4yA+g5e5wnRn/hbYhwtTRjm3Os60VG/fNJznANjZJsB2NCJ/YULELK7JU9s3oXBycKMAX
 x6mMWdtF
 7Tk2nvlcQuI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The new allocation scheme also requires a new memory add ioctl. Introduce
NE_ADD_MEMORY_REGION which uses the fd that NE_ALLOC_MEMORY returns to
back a slot's memory.

Once memory is donated using this mechanism, disable the ability for user
space to write() into it. It is fully considered donated at this point.
A write copies from user space through a bounce buffer and only checks
and copies under the allocation lock, so a slow user buffer does not
hold up the ioctl that donates the allocation.

For now, consider slot memory donation as mandatorily donated. You can
not use a SHARED mapping to back it until we introduce DIRECT mode later.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Copy write() data through a bounce buffer outside the allocation lock

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 372 ++++++++++++++++++++--
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  32 +-
 include/uapi/linux/nitro_enclaves.h       | 104 +++++-
 3 files changed, 454 insertions(+), 54 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index fa4ab67a8d10e..3aa63c09434ed 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -121,6 +121,8 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg);
  */
 static atomic64_t ne_enclave_seq = ATOMIC64_INIT(0);
 
+static int ne_add_memory_region_ioctl(struct ne_enclave *ne_enclave,
+				      struct ne_add_memory_region_args *args);
 static int ne_alloc_memory_ioctl(struct ne_enclave *ne_enclave,
 				 struct ne_alloc_memory_args *args);
 static const struct file_operations ne_fops = {
@@ -2204,6 +2206,39 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 		return 0;
 	}
 
+	case NE_EA_IOCTL(NE_ADD_MEMORY_REGION): {
+		struct ne_add_memory_region_args __user *uargs = (void __user *)arg;
+		unsigned int usize = _IOC_SIZE(cmd);
+		struct ne_add_memory_region_args args;
+		int rc;
+
+		if (usize < offsetofend(struct ne_add_memory_region_args, flags))
+			return -EINVAL;
+
+		rc = copy_struct_from_user(&args, sizeof(args), uargs, usize);
+		if (rc)
+			return rc;
+
+		rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+		if (rc)
+			return rc;
+
+		if (ne_enclave->state != NE_STATE_INIT) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "Enclave is not in init state\n");
+
+			mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+			return -NE_ERR_NOT_IN_INIT_STATE;
+		}
+
+		rc = ne_add_memory_region_ioctl(ne_enclave, &args);
+
+		mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+		return rc;
+	}
+
 	case NE_EA_IOCTL(NE_ALLOC_MEMORY): {
 		struct ne_alloc_memory_args __user *uargs = (void __user *)arg;
 		unsigned int usize = _IOC_SIZE(cmd);
@@ -2257,6 +2292,33 @@ static long ne_enclave_ioctl(struct file *file, unsigned int cmd, unsigned long
 	return rc;
 }
 
+/**
+ * ne_enclave_remove_all_contig_regions() - Drop the enclave's references to the
+ *					    allocations it was given.
+ * @ne_enclave :	Private data associated with the current enclave.
+ *
+ * The last reference on an allocation's file frees its runs and gives back its
+ * %RLIMIT_MEMLOCK charge, so an allocation whose descriptor and mappings are
+ * already gone is freed here.
+ *
+ * Context: Process context. This function is called on an enclave that is on
+ *	    no list and has no file left.
+ */
+static void ne_enclave_remove_all_contig_regions(struct ne_enclave *ne_enclave)
+{
+	struct ne_contig_region *ne_contig_region = NULL;
+	struct ne_contig_region *tmp = NULL;
+
+	list_for_each_entry_safe(ne_contig_region, tmp,
+				 &ne_enclave->contig_regions_list, list) {
+		list_del(&ne_contig_region->list);
+
+		fput(ne_contig_region->file);
+
+		kfree(ne_contig_region);
+	}
+}
+
 /**
  * ne_enclave_remove_all_mem_region_entries() - Remove all memory region entries
  *						from the enclave data structure.
@@ -2396,6 +2458,7 @@ static int ne_enclave_free_slot(struct ne_pci_dev *ne_pci_dev,
  */
 static void ne_enclave_free(struct ne_enclave *ne_enclave)
 {
+	ne_enclave_remove_all_contig_regions(ne_enclave);
 	ne_enclave_remove_all_mem_region_entries(ne_enclave);
 	ne_enclave_remove_all_vcpu_id_entries(ne_enclave);
 
@@ -2618,6 +2681,7 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 __user *slot_ui
 	ne_enclave->has_event = false;
 	mutex_init(&ne_enclave->enclave_info_mutex);
 	ne_enclave->max_mem_regions = cmd_reply.mem_regions;
+	INIT_LIST_HEAD(&ne_enclave->contig_regions_list);
 	INIT_LIST_HEAD(&ne_enclave->mem_regions_list);
 	ne_enclave->mm = current->mm;
 	ne_enclave->slot_uid = cmd_reply.slot_uid;
@@ -3191,49 +3255,40 @@ static int ne_contig_mmap_prepare(struct vm_area_desc *desc)
 	return 0;
 }
 
+/**
+ * NE_WRITE_CHUNK_SIZE - The most a write copies from user space at a time.
+ */
+#define NE_WRITE_CHUNK_SIZE	(256 * 1024UL)
+
 /**
  * struct ne_write_ctx - Where the write walk has got to.
- * @iter:	Where the bytes come from.
- * @copied:	Bytes copied so far.
+ * @src:	The next byte to copy, in the kernel copy of the user data.
  */
 struct ne_write_ctx {
-	struct iov_iter	*iter;
-	size_t		copied;
+	const u8	*src;
 };
 
 /*
- * Copy one span of a run out of the iterator. Where the kernel has no highmem a
- * run is contiguous in the direct map, so a span goes in one call. Where it may
- * have some, page_address() is not enough on its own, so every page goes through
- * copy_page_from_iter(), which maps it for the copy.
+ * Copy one span of a run out of the kernel copy of the user data, a page at a
+ * time, since a run may sit in highmem.
  */
 static int ne_write_span(void *arg, struct page *page, u64 off, u64 len)
 {
 	struct ne_write_ctx *ctx = arg;
-	size_t n = 0;
+	u64 n = 0;
 
-	if (!IS_ENABLED(CONFIG_HIGHMEM)) {
-		n = copy_from_iter(page_address(page) + off, len, ctx->iter);
-	} else {
-		while (n < len) {
-			u64 pos = off + n;
-			size_t this;
-
-			this = min_t(size_t, len - n,
-				     PAGE_SIZE - (pos & ~PAGE_MASK));
-			this = copy_page_from_iter(page + (pos >> PAGE_SHIFT),
-						   pos & ~PAGE_MASK, this,
-						   ctx->iter);
-			if (!this)
-				break;
+	while (n < len) {
+		u64 pos = off + n;
+		size_t this = min_t(size_t, len - n, PAGE_SIZE - (pos & ~PAGE_MASK));
 
-			n += this;
-		}
-	}
+		memcpy_to_page(page + (pos >> PAGE_SHIFT), pos & ~PAGE_MASK,
+			       ctx->src, this);
 
-	ctx->copied += n;
+		ctx->src += this;
+		n += this;
+	}
 
-	return n < len ? -EFAULT : 0;
+	return 0;
 }
 
 /**
@@ -3249,15 +3304,27 @@ static int ne_write_span(void *arg, struct page *page, u64 off, u64 len)
  * refusal is -EFBIG, the same as generic_write_check_limits() gives for a write
  * beyond s_maxbytes. There is no RLIMIT_FSIZE in it, so no SIGXFSZ either.
  *
+ * Donating an allocation closes this path, and @lock is what makes the two
+ * orderly. It is taken here and in ne_add_memory_region_ioctl() and nowhere
+ * else; setting a mapping up and faulting one in both read only fields that
+ * never change, so nothing takes it under mmap_write_lock or in a fault.
+ *
+ * The bytes come from user space in chunks of %NE_WRITE_CHUNK_SIZE through a
+ * kernel buffer, and @lock covers only the copy out of that buffer, with the
+ * donation checked again for every chunk. A source that is slow to fault in
+ * therefore does not hold @lock, and ne_add_memory_region_ioctl(), which takes
+ * it under the enclave mutex, waits for one short copy at most.
+ *
  * Return: the number of bytes written, or a negative return value on failure.
  */
 static ssize_t ne_contig_write_iter(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct ne_contig_mem *mem = iocb->ki_filp->private_data;
-	struct ne_write_ctx ctx = { .iter = from };
 	size_t count = iov_iter_count(from);
 	u64 pos = iocb->ki_pos;
-	int rc;
+	size_t done = 0;
+	void *bounce;
+	int rc = 0;
 
 	if (!count)
 		return 0;
@@ -3265,13 +3332,61 @@ static ssize_t ne_contig_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (pos >= mem->size || count > mem->size - pos)
 		return -EFBIG;
 
-	rc = ne_walk_allocs(mem, pos, count, NE_WRITE_SPAN_PAGES, ne_write_span,
-			    &ctx);
+	bounce = kvmalloc(min(count, NE_WRITE_CHUNK_SIZE), GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	while (done < count) {
+		size_t this = min(count - done, NE_WRITE_CHUNK_SIZE);
+		struct ne_write_ctx ctx = { .src = bounce };
+		size_t got, copied;
+
+		got = copy_from_iter(bounce, this, from);
+		if (!got) {
+			rc = -EFAULT;
+
+			break;
+		}
+
+		rc = mutex_lock_killable(&mem->lock);
+		if (!rc) {
+			if (mem->donated)
+				rc = -EPERM;
+			else
+				rc = ne_walk_allocs(mem, pos + done, got,
+						    NE_WRITE_SPAN_PAGES,
+						    ne_write_span, &ctx);
+
+			mutex_unlock(&mem->lock);
+		}
+
+		/*
+		 * The walk can stop part way, on a fatal signal, after copying
+		 * some of the chunk, so count what it copied and hand the rest
+		 * back to the iterator.
+		 */
+		copied = ctx.src - (const u8 *)bounce;
+		done += copied;
+
+		if (rc) {
+			iov_iter_revert(from, got - copied);
+
+			break;
+		}
+
+		if (got < this) {
+			rc = -EFAULT;
+
+			break;
+		}
+	}
+
+	kvfree(bounce);
 
-	if (ctx.copied) {
-		iocb->ki_pos = pos + ctx.copied;
+	if (done) {
+		iocb->ki_pos = pos + done;
 
-		return ctx.copied;
+		return done;
 	}
 
 	return rc;
@@ -3330,6 +3445,8 @@ static int ne_contig_release(struct inode *inode, struct file *file)
 
 	ne_contig_uncharge(mem);
 
+	mutex_destroy(&mem->lock);
+
 	kfree(mem);
 
 	return 0;
@@ -3506,6 +3623,7 @@ static int ne_alloc_memory_ioctl(struct ne_enclave *ne_enclave,
 		return -ENOMEM;
 	}
 
+	mutex_init(&mem->lock);
 	mem->size = args->size;
 	mem->shared = args->flags == NE_MEMORY_SHARED;
 	mem->enclave_id = enclave_id;
@@ -3596,11 +3714,195 @@ static int ne_alloc_memory_ioctl(struct ne_enclave *ne_enclave,
 	ne_contig_free_allocs(mem);
 err_uncharge:
 	ne_contig_uncharge(mem);
+	mutex_destroy(&mem->lock);
 	kfree(mem);
 
 	return rc;
 }
 
+/**
+ * ne_add_memory_region_ioctl() - Give the slot associated with the current
+ *				  enclave a whole allocation.
+ * @ne_enclave:	Private data associated with the current enclave.
+ * @args:	Descriptor for the allocation, and flags.
+ *
+ * Every run the allocation is made of becomes a memory region, except that runs
+ * which turn out to be physically adjacent are merged into one, so a request
+ * that took several runs takes up several of the enclave's regions or fewer.
+ * The runs are 2 MiB aligned and a multiple of 2 MiB long as they come out of
+ * NE_ALLOC_MEMORY, which is what the hypervisor asks of a region, and no
+ * virtual address is involved on this path at all.
+ *
+ * The reference on the file is what keeps the runs and their %RLIMIT_MEMLOCK
+ * charge alive for as long as the enclave has them, whatever user space does
+ * with the descriptor and its mappings afterwards.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex held.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_add_memory_region_ioctl(struct ne_enclave *ne_enclave,
+				      struct ne_add_memory_region_args *args)
+{
+	struct ne_phys_contig_mem_regions phys_contig_mem_regions = {};
+	struct pci_dev *pdev = ne_devs.ne_pci_dev->pdev;
+	struct ne_contig_region *ne_contig_region = NULL;
+	struct ne_contig_region *held = NULL;
+	struct ne_contig_mem *mem = NULL;
+	unsigned long i = 0;
+	int rc = -EINVAL;
+
+	if (ne_enclave->mm != current->mm)
+		return -EIO;
+
+	if (args->flags) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Incorrect flag for memory region\n");
+
+		return -NE_ERR_INVALID_FLAG_VALUE;
+	}
+
+	CLASS(fd, f)(args->fd);
+
+	if (fd_empty(f))
+		return -EBADF;
+
+	if (fd_file(f)->f_op != &ne_contig_fops) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Not an enclave memory allocation\n");
+
+		return -EINVAL;
+	}
+
+	/*
+	 * Every file with these operations came from ne_contig_create_file(),
+	 * which hands the allocation to anon_inode_create_getfile() before there
+	 * is a descriptor to pass in here, so it is there to be read.
+	 */
+	mem = fd_file(f)->private_data;
+
+	if (mem->enclave_id != ne_enclave->id) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Allocation was made for another enclave\n");
+
+		return -EINVAL;
+	}
+
+	/*
+	 * The parent may map a shared allocation and keeps any mapping it has
+	 * for as long as the allocation lives. Memory a region is made of is
+	 * the enclave's alone.
+	 */
+	if (mem->shared) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "The memory region allocation is shared\n");
+
+		return -EINVAL;
+	}
+
+	list_for_each_entry(held, &ne_enclave->contig_regions_list, list) {
+		if (held->file == fd_file(f)) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "The memory region is already used\n");
+
+			return -NE_ERR_MEM_REGION_ALREADY_USED;
+		}
+	}
+
+	ne_contig_region = kzalloc_obj(*ne_contig_region);
+	if (!ne_contig_region)
+		return -ENOMEM;
+
+	/*
+	 * One entry per run is the worst case, since merging only ever reduces
+	 * the count. That is 4 MiB of entries for a 512 GiB allocation the
+	 * allocator had to satisfy in 2 MiB runs, so this uses kvmalloc like
+	 * the run array.
+	 */
+	phys_contig_mem_regions.regions = kvzalloc_objs(*phys_contig_mem_regions.regions,
+							mem->nr_allocs);
+	if (!phys_contig_mem_regions.regions) {
+		rc = -ENOMEM;
+
+		goto free_contig_region;
+	}
+
+	for (i = 0; i < mem->nr_allocs; i++) {
+		struct ne_contig_alloc *alloc = &mem->allocs[i];
+
+		rc = ne_merge_phys_contig_memory_regions(&phys_contig_mem_regions,
+							 page_to_phys(alloc->page),
+							 (u64)alloc->nr_pages << PAGE_SHIFT);
+		if (rc < 0)
+			goto free_regions;
+	}
+
+	if ((ne_enclave->nr_mem_regions + phys_contig_mem_regions.num) >
+	    ne_enclave->max_mem_regions) {
+		dev_err_ratelimited(ne_misc_dev.this_device,
+				    "Reached max memory regions %lld\n",
+				    ne_enclave->max_mem_regions);
+
+		rc = -NE_ERR_MEM_MAX_REGIONS;
+
+		goto free_regions;
+	}
+
+	/*
+	 * From here the allocation is the enclave's. A write takes the same lock
+	 * for every chunk it copies and checks the donation each time, so a
+	 * donation lands between two chunks and the rest of the write is
+	 * refused. Whether the whole image got there is the caller's to check: a
+	 * write cut short reports how far it got.
+	 */
+	scoped_guard(mutex, &mem->lock)
+		mem->donated = true;
+
+	ne_contig_region->file = get_file(fd_file(f));
+
+	list_add(&ne_contig_region->list, &ne_enclave->contig_regions_list);
+
+	for (i = 0; i < phys_contig_mem_regions.num; i++) {
+		struct ne_pci_dev_cmd_reply cmd_reply = {};
+		struct slot_add_mem_req slot_add_mem_req = {};
+
+		slot_add_mem_req.slot_uid = ne_enclave->slot_uid;
+		slot_add_mem_req.paddr = phys_contig_mem_regions.regions[i].start;
+		slot_add_mem_req.size = range_len(&phys_contig_mem_regions.regions[i]);
+
+		rc = ne_do_request(pdev, SLOT_ADD_MEM,
+				   &slot_add_mem_req, sizeof(slot_add_mem_req),
+				   &cmd_reply, sizeof(cmd_reply));
+		if (rc < 0) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "Error in slot add mem [rc=%d]\n", rc);
+
+			kvfree(phys_contig_mem_regions.regions);
+
+			/*
+			 * Exit here without dropping the reference on the file
+			 * as memory regions may already been added.
+			 */
+			return rc;
+		}
+
+		ne_enclave->mem_size += slot_add_mem_req.size;
+		ne_enclave->nr_mem_regions++;
+	}
+
+	kvfree(phys_contig_mem_regions.regions);
+
+	return 0;
+
+free_regions:
+	kvfree(phys_contig_mem_regions.regions);
+free_contig_region:
+	kfree(ne_contig_region);
+
+	return rc;
+}
+
 #if defined(CONFIG_NITRO_ENCLAVES_MISC_DEV_TEST)
 #include "ne_misc_dev_test.c"
 #endif
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index b77b1dc69cf6a..8325550a9cb90 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -42,14 +42,23 @@ struct ne_contig_alloc {
  * @enclave_id:	Id of the enclave the allocation was made for.
  * @user:	The user charged for the pages, held via get_uid().
  * @nr_pinned:	Pages charged to @user->locked_vm.
+ * @lock:	Serialises a write against the donation that ends writing.
+ * @donated:	Whether the allocation has been given to its enclave.
  *
- * The runs hang off the file, and a mapping's page table entries cannot outlive
- * them because a VMA holds vm_file for as long as it exists.
+ * The runs hang off the file, so that closing the last descriptor does not free
+ * memory an enclave is still using: a donated region holds the file with
+ * get_file(). That is also what keeps a mapping's page table entries from
+ * outliving the runs, since a VMA holds vm_file for as long as it exists.
  *
  * The array is built before the file is published and not mutated afterwards, so
  * any holder of a reference can read it without a lock of its own, which is what
  * lets a page fault resolve an offset to a run. @shared and @size are set in the
- * same place and are read the same way.
+ * same place and are read the same way. @donated is the one field that changes
+ * after publication, and @lock covers it.
+ *
+ * @enclave_id is compared, never dereferenced, and the counter it comes from is
+ * 64 bits wide, so an allocation cannot be donated to a later enclave that
+ * happens to have been placed at the address of the one it was made for.
  */
 struct ne_contig_mem {
 	struct ne_contig_alloc	*allocs;
@@ -59,6 +68,20 @@ struct ne_contig_mem {
 	u64			enclave_id;
 	struct user_struct	*user;
 	unsigned long		nr_pinned;
+	/* Serialises a write against the donation that ends writing. */
+	struct mutex		lock;
+	bool			donated;
+};
+
+/**
+ * struct ne_contig_region - Enclave memory given from one allocation.
+ * @list:	Entry in the enclave's list of allocations given to it.
+ * @file:	File holding the runs, held with get_file() so that they outlive the
+ *		descriptor the allocation was handed out on and its mappings.
+ */
+struct ne_contig_region {
+	struct list_head	list;
+	struct file		*file;
 };
 
 /**
@@ -82,6 +105,8 @@ struct ne_mem_region {
  * @enclave_info_mutex :	Mutex for accessing this internal state.
  * @detached:			The NE PCI device the enclave was created on is
  *				gone. Written with ne_devs.lock held for writing.
+ * @contig_regions_list:	List of %NE_ALLOC_MEMORY allocations given to the
+ *				enclave with %NE_ADD_MEMORY_REGION.
  * @enclave_list_entry :	Entry in the list of created enclaves.
  * @eventq:			Wait queue used for out-of-band event notifications
  *				triggered from the PCI device event handler to
@@ -116,6 +141,7 @@ struct ne_mem_region {
 struct ne_enclave {
 	struct mutex		enclave_info_mutex;
 	bool			detached;
+	struct list_head	contig_regions_list;
 	struct list_head	enclave_list_entry;
 	wait_queue_head_t	eventq;
 	bool			has_event;
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 060c9d97e6bdf..7797dabc5c18f 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -225,11 +225,13 @@ struct ne_alloc_memory_args {
 
 /**
  * NE_ALLOC_MEMORY - The command is used to allocate physically contiguous
- *		     memory to give to an enclave, drawn from one host NUMA
- *		     node. The argument is input only; on success the return
- *		     value is a file descriptor for the allocation.
+ *		     memory to give to an enclave with %NE_ADD_MEMORY_REGION,
+ *		     drawn from one host NUMA node. The argument is input only;
+ *		     on success the return value is a file descriptor for the
+ *		     allocation.
  *		     Writing to the descriptor places bytes in the allocation,
- *		     which is how an enclave image gets there.
+ *		     which is how an enclave image gets there, and stops
+ *		     working once the allocation has been donated.
  *		     O_APPEND has no effect. There is no read operation, so
  *		     read() and pread() both fail with EINVAL and a caller that
  *		     wants to check what it wrote keeps its own copy.
@@ -241,12 +243,19 @@ struct ne_alloc_memory_args {
  *		     offset 0 or at any other multiple of 2 MiB, for a multiple
  *		     of 2 MiB, with %MAP_SHARED. A caller maps one to keep an
  *		     address for memory it goes on using after it has handed the
- *		     allocation over. Such a mapping is readable too, which is
- *		     the only way to read allocated memory back. The mapping is
- *		     not inherited across fork(); a child that needs one maps
- *		     the descriptor itself.
- *		     The allocation lives until the last of the descriptor and
- *		     its mappings is gone.
+ *		     allocation over, including once the allocation has been
+ *		     donated and writing to the descriptor has stopped working.
+ *		     Such a mapping is readable too, which is the only way to
+ *		     read allocated memory back. The mapping is not inherited
+ *		     across fork(); a child that needs one maps the descriptor
+ *		     itself.
+ *		     Donating does not take a mapping away, so a parent that
+ *		     mapped a shared allocation can still write to it through
+ *		     that mapping afterwards.
+ *		     The allocation lives until the last of the descriptor, its
+ *		     mappings and the enclave regions donated from it is gone,
+ *		     so a caller can close the descriptor as soon as it has
+ *		     donated.
  *		     The ioctl can be invoked on the enclave fd, before an
  *		     enclave is started and while it is running.
  *
@@ -278,6 +287,8 @@ struct ne_alloc_memory_args {
  * * Error codes from get_unused_fd_flags() and anon_inode_create_getfile().
  *
  * Writing to the descriptor sets errno to:
+ * * EPERM			- The allocation has been donated with
+ *				  %NE_ADD_MEMORY_REGION.
  * * EFBIG			- The write does not fit inside the allocation.
  * * EFAULT			- Part of the buffer is not readable. Any bytes
  *				  copied before that are reported as a short
@@ -298,6 +309,66 @@ struct ne_alloc_memory_args {
  */
 #define NE_ALLOC_MEMORY			_IOW(0xAE, 0x2E, struct ne_alloc_memory_args)
 
+/**
+ * struct ne_add_memory_region_args - Allocation to give to an enclave (in).
+ * @fd:		Descriptor from %NE_ALLOC_MEMORY.
+ * @flags:	Must be zero.
+ */
+struct ne_add_memory_region_args {
+	__s32	fd;
+	__u32	flags;
+};
+
+/**
+ * NE_ADD_MEMORY_REGION - The command is used to give an enclave the whole of an
+ *			  %NE_ALLOC_MEMORY allocation, as one memory region per
+ *			  contiguous run it is made of, or fewer where runs turn
+ *			  out to be physically adjacent. The argument is input
+ *			  only. The allocation has to have been made for this
+ *			  enclave, and can be given away once.
+ *			  Writing to the descriptor stops working here, so an
+ *			  enclave image goes in before this call. The allocation
+ *			  has to be %NE_MEMORY_PRIVATE, since memory the parent
+ *			  can still reach is not memory the enclave has to
+ *			  itself.
+ *			  An enclave's memory is laid out in the order its
+ *			  allocations are given to it, and the offset from
+ *			  %NE_GET_IMAGE_LOAD_INFO is an offset into that layout,
+ *			  so a caller building an enclave out of several
+ *			  allocations picks the order first, writes at the
+ *			  offsets that order implies, and gives them away in it.
+ *			  The ioctl can be invoked on the enclave fd, before an
+ *			  enclave is started.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0					- Logic successfully completed.
+ * * -1					- There was a failure in the ioctl logic.
+ * On failure, errno is set to:
+ * * ENODEV				- The NE PCI device is not available.
+ * * EFAULT				- Argument read failure.
+ * * EBADF				- @fd is not an open file descriptor.
+ * * EINVAL				- The argument is shorter than @flags, or @fd
+ *					  is not a descriptor from %NE_ALLOC_MEMORY, or
+ *					  the allocation was made for another enclave,
+ *					  or the allocation is %NE_MEMORY_SHARED.
+ * * EIO				- Current task mm is not the same as the one
+ *					  that created the enclave.
+ * * E2BIG				- The argument is longer than this kernel knows
+ *					  about and the excess is not all zero.
+ * * ENOMEM				- Memory allocation failure for internal
+ *					  bookkeeping variables.
+ * * NE_ERR_NOT_IN_INIT_STATE		- The enclave is not in init state (init =
+ *					  before being started).
+ * * NE_ERR_INVALID_FLAG_VALUE		- The value of the provided flag is invalid.
+ * * NE_ERR_MEM_REGION_ALREADY_USED	- The allocation was already given to the
+ *					  enclave.
+ * * NE_ERR_MEM_MAX_REGIONS		- The number of memory regions set for the
+ *					  enclave reached maximum.
+ * * Error codes from the NE PCI device request.
+ */
+#define NE_ADD_MEMORY_REGION		_IOW(0xAE, 0x2F, struct ne_add_memory_region_args)
+
 /**
  * NE_START_ENCLAVE - The command is used to trigger enclave start after the
  *		      enclave resources, such as memory and CPU, have been set.
@@ -361,7 +432,8 @@ struct ne_alloc_memory_args {
  */
 #define NE_ERR_UNALIGNED_MEM_REGION_ADDR	(261)
 /**
- * NE_ERR_MEM_REGION_ALREADY_USED - The user space memory region is already used.
+ * NE_ERR_MEM_REGION_ALREADY_USED - The user space memory region, or the
+ *				      %NE_ALLOC_MEMORY allocation, is already used.
  */
 #define NE_ERR_MEM_REGION_ALREADY_USED		(262)
 /**
@@ -494,11 +566,11 @@ struct ne_user_memory_region {
 /**
  * NE_MEMORY_SHARED - An allocation the parent may also map. A mapping is what a
  *		      caller wants for memory it goes on reading or writing
- *		      after it has handed the allocation over. It costs page
- *		      tables for the part of it a caller touches, and it leaves
- *		      the memory reachable from the parent for as long as it
- *		      lives, so an allocation that is only being handed over
- *		      does not ask for one.
+ *		      after it has handed the allocation over, including after
+ *		      it has been donated. It costs page tables for the part of
+ *		      it a caller touches, and it leaves the memory reachable
+ *		      from the parent for as long as it lives, so an allocation
+ *		      that is only being handed over does not ask for one.
  */
 #define NE_MEMORY_SHARED		(0x01)
 
-- 
2.47.1


