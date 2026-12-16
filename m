Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27451606D6AF
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=U5u4CyYq
Received: by kanga.kvack.org (Postfix)
	id 4F1816B05BE; Wed, 16 Dec 2026 05:13:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C17B6B05CB; Wed, 16 Dec 2026 05:13:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D7A16B05CC; Wed, 16 Dec 2026 05:13:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 15E6E6B05BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:13:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9DBABC0F25
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:13:27 +0000 (UTC)
X-FDA: 85549434054.03.A92FB54
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf05.hostedemail.com (Postfix) with ESMTP id 67B1C100004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:13:25 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=U5u4CyYq;
	spf=pass (imf05.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416005;
	b=ZTiUYOiwecTqLiQrG/53BB3KlCjuzSYDidfqMpTlJ9tH24xZu4JkB19Wl2U3ejpKqUitMX
	XPIZIqkQQr25rvo682bLH2W1e9PdMNMt+ufDXXPyCOp2BAJP/VNkhhcxx+xiMCplDUB1S1
	AmqabEYJTzaCmW6GpDB0hUyxWFs+Lwo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OXuSCC96OCANFFt4r3weX53bfnwU6BekYTmknSCve3A=;
	b=lPQHVr77TMUL1CpByR8LLJGxj4SgGCPYHJHGt71hyZveHBz3pVVWXvvLYt7oHFDnHtFwej
	a8Iio82YPApBymCnH/rIzV6iAE04wsX1N0QiAMiX8voc3rZ7gAfPpwikCQY+518TvX1/KM
	K+/tF5Tf/SoLzLSzSzcNvKT6cQs7Eyo=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=U5u4CyYq;
	spf=pass (imf05.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416005; x=1828952005;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=OXuSCC96OCANFFt4r3weX53bfnwU6BekYTmknSCve3A=;
  b=U5u4CyYq5grlmzYHrbCf8Sh49hkTF3ro7ZVCFFXLYg/fJhotDg5/bnCb
   5DbT9c00zpu9SZG35Fmoo3SxPHRtNa4Nd810SGmpEJ8m1lFf6IT+C/mxv
   YC144bx2nxrBOkj5rvhnsR1LjdPNumT/UFPEt/PxxHvTKDfUp2MHXjdD3
   dHY4T2/+xrzoP4zo8SyT+Ag9cBZUAY9weTAt5tpvFPgvuHwWplQ0WDyUp
   Bj4KGkZvO0ELIPgNY0mVdE7GpbdGv1zH8US9KuNCUw/gNQ7hPrV8v8l5H
   xq2gmEV12PFHaLp3lG2WQqvrK+Yj61OaiUUQ4+MVa0YLXhFLXjaVsESQ3
   A==;
X-CSE-ConnectionGUID: dtY535NhRfGMNQd+1uE9ww==
X-CSE-MsgGUID: EAjb1EDHTw+MzoZ/D2D1YA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37094199"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:13:24 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:19522]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id b89fa2ad-dfbf-4f09-ae5e-a53d0d1581b7; Wed, 16 Dec 2026 10:13:24 +0000 (UTC)
X-Farcaster-Flow-ID: b89fa2ad-dfbf-4f09-ae5e-a53d0d1581b7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:13:23 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:13:20 +0000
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
Subject: [PATCH v2 30/40] nitro_enclaves: Count multiplexed interrupts under debugfs
Date: Wed, 16 Dec 2026 09:55:06 +0000
Message-ID: <e48e3916984557d4456d01622d9fa30f6da99910.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Queue-Id: 67B1C100004
X-Rspamd-Server: rspam03
X-Stat-Signature: xpdmopghnmbih3e6muc79g78nujnkxko
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797416005-672708
X-HE-Meta: U2FsdGVkX18Qs8n+vglcAV44MqHsDAn6xOv8MjM22mSyvke65lUzN/tXci6C+qaHjdcVoWshQfcduHXNTYjTOqsl41Rf9W7OeWjbItMNsUO2H7TyYtxaMAb9Vy5J9IzxKO9S34RS4OUKvMTAk+PurkBmftsJezkoKNhqc4O9W91qshliKeLqrki1YiKorUIsNx6bqSD/yjT4/O7RbnNuVwHYlZtbEWYmmeDjezMRVNEgGx1QDZbSOOyXKLKZZjGNWZaJJMR/Za8ilQYkmclgCWlUWhKPvSdzFmLs2F5FU/8zA4uw1xxGIfgtpiunEVgEqnTjCI3J6HSj9mWvVnEDzww663EsardZUZoKjMtPBlKVuPoX9lDOalTh2T+asiDZf7+K9x8k6svcYoY0HjYCuMQQvr+CPi8BZUaDivq51K9u5UXVBscRR3wiMlvPykFzXt2GWpnMCwMCwHtOPX8xiQSPCssyczDUCAwUYJu75w35cmPUWk9/AnxsWFAR3eBB9bH1o6ir6w4/fWpWNr+jS+v49cVF4SsqfWXQJvr3NKKjUa7O0tDFMA3pmefRTpNY7Gy3c2eB2A2AISRlTqi36QtY2RQiE1F4cpxm2BccvLm5xuAu0Yj9K6aHCpolDWcttfIBbFB5u0/Y0kAW6tE5VT/THjA4jOYI5qzgTV8/hLEXJQfOFFXypiZc5ue+IctXRLTEOCCaxTmXSMo1DnN9S2r34B795WFo4F4BGxc6v7qWFtI9bscvzcsIjD+ABcFZJWAhQnCh3+6GSpF5ynxbHvIjLSz0Tt//axsJzbHPQ4Cq359aF+doLkKTvDMQeioyGBHwQvZobq7qZjEsd0t65Q7ZoG9vrg1fd6uPTio0Amfl6AT97jTOQKxyXt8phiXy3FJXzpjlG+rP3fHaXk62WUqQnT13t+XZ2Jevpg4Uf9hUbP8xM1x4OtEvLOS61bnZXL2RleuPRphatB05R/m
 K1dI8sp7
 0ql2scHEI1LFWNLoPm5y4PHsbnA7/1E1Ws8xwGInMdFfAFHQuDyYLk5YIrGkOtcQ1PC7m3wZgoSkqQ0JjKnur7+WdXUO8J2pW5US9RWDxuRXRNDsTRRDS3ZBgu5Tbbo7BN9x5BzctF0zBTAszQ1xDJKX1M0+eRlB5vYvgjAcBKkxZAHVyqpsCsNZrBe8rVsh5BJaorRQzABkodIlpk+/tV6qAtk2jRvXIbVT3BoaIyDtB6TevLzKUl035js1P2JTmYbFNSQJ96IIHV2KuUGcdG7FkyztLU1Vac6clgD4NazhtAynKkGSc/fgiU7veLfmxjB3bex7PmU4BGzsntRsLtok/FkNZD7ieulV7gUMn/0WIMCPwQpXGT67E9gAC2xx+FTdWM5PYkwk13PvQik1ZyiNUl6kjiDeMDwvCB3ukXroLbZvvStyt0IaznMFfzEIkNTtwMQN+rj8aUAnsCYtJFGvGfh6bMc6wzjznHLaCTRiOfg/X56Kj17eRpZgfDyNF1cxWqURIUTAeKn3w1WU2snJKYRr5Qi+AWu7ICFIoadOS3F2sebwu9+ImF6yPZvkrotXPkOR+KBMvzSjxUbSlHeOmCi+EL9CDxYvCKyn9866AC9bq7GDkYgb000YyfR8aM5rHO6C+bT83k2QV2pXWaRE5TOiJ94/Hiink2CFSfSQm8qYTHZKfHDTy/gzWR4aVbhkY2m/Kxiwg0ONRD4bEi8nPcrfZvUxgUJRDCl5pI1Dtu4IMFjGDeicnbkZVm0jcx2s3jQMf8HIbJNhTp7FPDxMMKO4GM63tqsD9EjGci4PSLfL9/Z1rsAmZDEJKhhLg79YlOhFhz4xb6oNniRAHa0+a+rPsW89x4GomrH5bUTtVpk8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To debug event delivery of Nitro Sandboxes, count what the multiplexer
handler and a bind do, and report it under debugfs:

  /sys/kernel/debug/nitro_enclaves/mux_vectors
  /sys/kernel/debug/nitro_enclaves/notifications

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c |  9 ++-
 drivers/virt/nitro_enclaves/ne_pci_dev.c  | 84 +++++++++++++++++++++++
 drivers/virt/nitro_enclaves/ne_pci_dev.h  | 19 +++++
 3 files changed, 110 insertions(+), 2 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 4259dcf154f08..daee939c75e7c 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -2211,10 +2211,15 @@ static int ne_set_notify_eventfd(struct ne_enclave *ne_enclave,
 	 * a bit with an atomic read-modify-write on the same word, so exactly
 	 * one of the two consumes it. The bitmap words are the width the device
 	 * writes them in, which is the width the bit numbering of the handler
-	 * is in as well.
+	 * is in as well. Count the bit as delivered here, so that a bit this path
+	 * takes is counted where it is taken the way one the handler takes is.
 	 */
-	if (test_and_clear_bit(bit, (unsigned long *)ne_pci_dev->mux[vec_rel].bitmap))
+	if (test_and_clear_bit(bit, (unsigned long *)ne_pci_dev->mux[vec_rel].bitmap)) {
+		atomic64_inc(&ne_pci_dev->mux[vec_rel].nr_delivered);
+		atomic64_inc(&binding->nr_signals);
+
 		eventfd_signal(binding->ctx);
+	}
 
 	mutex_unlock(&ne_enclave->enclave_info_mutex);
 
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index e67ec15946f58..096be948cba08 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitops.h>
 #include <linux/cma.h>
+#include <linux/debugfs.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -23,6 +24,7 @@
 #include <linux/nitro_enclaves.h>
 #include <linux/nodemask.h>
 #include <linux/pci.h>
+#include <linux/seq_file.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
 #include <linux/sysfs.h>
@@ -658,6 +660,9 @@ static bool ne_mux_scan(struct ne_mux_vec *mux_vec)
 			if (!binding)
 				continue;
 
+			atomic64_inc(&mux_vec->nr_delivered);
+			atomic64_inc(&binding->nr_signals);
+
 			eventfd_signal(binding->ctx);
 		}
 	}
@@ -679,6 +684,8 @@ static irqreturn_t ne_mux_handler(int irq, void *data)
 	struct ne_mux_vec *mux_vec = data;
 	u32 pass = 0;
 
+	atomic64_inc(&mux_vec->nr_interrupts);
+
 	/*
 	 * xa_load() drops its own RCU read-side before it returns, so take one
 	 * here to keep a binding alive for as long as it is dereferenced.
@@ -707,6 +714,66 @@ static irqreturn_t ne_mux_handler(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * The multiplexer's debugfs files, under /sys/kernel/debug/nitro_enclaves/.
+ *
+ *   mux_vectors		one row per pooled MSI-X vector
+ *   notifications		one row per bound enclave notification
+ *
+ * A row is rendered without serialising against the handler or against a bind,
+ * so it holds a snapshot of each counter and not one of the pool.
+ */
+
+static int ne_mux_vectors_show(struct seq_file *s, void *unused)
+{
+	struct ne_pci_dev *ne_pci_dev = s->private;
+	u32 i = 0;
+
+	seq_puts(s, "vector msix interrupts delivered max_bit\n");
+
+	for (i = 0; i < ne_pci_dev->mux_nr_vecs; i++) {
+		struct ne_mux_vec *mux_vec = &ne_pci_dev->mux[i];
+
+		seq_printf(s, "%6u %4u %10lld %9lld %7u\n",
+			   i, ne_pci_dev->mux_vec_base + i,
+			   atomic64_read(&mux_vec->nr_interrupts),
+			   atomic64_read(&mux_vec->nr_delivered),
+			   READ_ONCE(mux_vec->max_bit));
+	}
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(ne_mux_vectors);
+
+static int ne_notifications_show(struct seq_file *s, void *unused)
+{
+	struct ne_pci_dev *ne_pci_dev = s->private;
+	struct ne_mux_binding *binding = NULL;
+	unsigned long notify_index = 0;
+
+	seq_puts(s, "index vector bit signals\n");
+
+	/*
+	 * A replaced or erased binding is freed after a grace period by
+	 * ne_mux_binding_free_rcu(), so hold the RCU read side across the walk
+	 * the way ne_mux_handler() does. seq_printf() renders into the
+	 * seq_file buffer and does not sleep.
+	 */
+	rcu_read_lock();
+
+	xa_for_each(&ne_pci_dev->notify_xa, notify_index, binding)
+		seq_printf(s, "%5lu %6lu %3lu %7lld\n",
+			   notify_index,
+			   notify_index % ne_pci_dev->mux_nr_vecs,
+			   notify_index / ne_pci_dev->mux_nr_vecs,
+			   atomic64_read(&binding->nr_signals));
+
+	rcu_read_unlock();
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(ne_notifications);
+
 /**
  * ne_mux_teardown() - Take the interrupt multiplexer bitmaps back from the
  *		       device.
@@ -721,6 +788,16 @@ static void ne_mux_teardown(struct pci_dev *pdev)
 	unsigned long notify_index = 0;
 	u32 i = 0;
 
+	/*
+	 * The walk in ne_notifications_show() is kept safe by the RCU read
+	 * side against the deferred free, and not against the loop below,
+	 * which frees the surviving bindings outright. Take the files away
+	 * first: debugfs_remove_recursive() waits for a reader that is already
+	 * in one.
+	 */
+	debugfs_remove_recursive(ne_pci_dev->debugfs_dir);
+	ne_pci_dev->debugfs_dir = NULL;
+
 	if (!ne_pci_dev->mux)
 		return;
 
@@ -873,6 +950,13 @@ static int ne_mux_setup(struct pci_dev *pdev)
 		ne_pci_dev->mux[i].irq_requested = true;
 	}
 
+	ne_pci_dev->debugfs_dir = debugfs_create_dir("nitro_enclaves", NULL);
+
+	debugfs_create_file("mux_vectors", 0400, ne_pci_dev->debugfs_dir,
+			    ne_pci_dev, &ne_mux_vectors_fops);
+	debugfs_create_file("notifications", 0400, ne_pci_dev->debugfs_dir,
+			    ne_pci_dev, &ne_notifications_fops);
+
 	return 0;
 
 teardown_mux:
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 75e57051843f8..3731772b51e6d 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -671,6 +671,11 @@ struct ne_slot_pool_run {
  *				bound to, bounding the scan of @bitmap. It only
  *				rises, so a scan reads the words of bindings that
  *				are gone as well.
+ * @nr_interrupts:		Interrupts this vector's handler has taken.
+ * @nr_delivered:		Bits it has taken out of @bitmap and delivered
+ *				to an eventfd. An interrupt can deliver several
+ *				bits, and one that finds no bit it can deliver
+ *				delivers none.
  * @ne_pci_dev:			NE PCI device this vector belongs to.
  * @vec_rel:			Index of this vector within the pool.
  * @irq_requested:		Whether the interrupt handler of this vector is
@@ -681,6 +686,8 @@ struct ne_slot_pool_run {
 struct ne_mux_vec {
 	u64			*bitmap;
 	u32			max_bit;
+	atomic64_t		nr_interrupts;
+	atomic64_t		nr_delivered;
 	struct ne_pci_dev	*ne_pci_dev;
 	u32			vec_rel;
 	bool			irq_requested;
@@ -693,10 +700,13 @@ struct ne_mux_vec {
  * @rcu:			Head used to free the binding after a grace
  *				period, so that an interrupt handler which
  *				already loaded it can still dereference it.
+ * @nr_signals:			Times @ctx has been signalled for this
+ *				notification.
  */
 struct ne_mux_binding {
 	struct eventfd_ctx	*ctx;
 	struct rcu_head		rcu;
+	atomic64_t		nr_signals;
 };
 
 /**
@@ -708,6 +718,14 @@ struct ne_mux_binding {
  *				the device after that.
  * @cmd_reply_wait_q:		Wait queue for handling command reply from the
  *				PCI device.
+ * @debugfs_dir:		Directory holding the multiplexer's debugfs
+ *				files. NULL until the multiplexer pool is set up
+ *				and once it is torn down. debugfs_create_dir()
+ *				answers with an error pointer rather than NULL
+ *				where debugfs is not built in or the directory
+ *				could not be made, and the calls that take it
+ *				turn such a pointer down themselves, so it is
+ *				kept as it came.
  * @enclaves_list:		List of the enclaves managed by the PCI device.
  * @enclaves_list_mutex:	Mutex for accessing the list of enclaves.
  * @event_wq:			Work queue for handling out-of-band events
@@ -749,6 +767,7 @@ struct ne_pci_dev {
 	atomic_t		cmd_reply_avail;
 	bool			failed;
 	wait_queue_head_t	cmd_reply_wait_q;
+	struct dentry		*debugfs_dir;
 	struct list_head	enclaves_list;
 	struct mutex		enclaves_list_mutex;
 	struct workqueue_struct	*event_wq;
-- 
2.47.1


