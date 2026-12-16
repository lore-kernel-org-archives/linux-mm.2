Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BB3D606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fCQ+qaNl
Received: by kanga.kvack.org (Postfix)
	id 43D306B05CF; Wed, 16 Dec 2026 05:05:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 414416B05D0; Wed, 16 Dec 2026 05:05:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32AE66B05D1; Wed, 16 Dec 2026 05:05:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0BE6A6B05CF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:05:43 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0250E160769
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:05:41 +0000 (UTC)
X-FDA: 85549414524.11.E2B9D88
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf20.hostedemail.com (Postfix) with ESMTP id C59621C000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:05:39 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=fCQ+qaNl;
	spf=pass (imf20.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415540;
	b=yMBuRyEWuS5fx5zMb8+JSxlkW5lgPvq6UNVn4hi3AdejGPKXnrXG7vaPrgQMs9azVEbSRR
	HwQ/CG1IU9zr4yJHmVWO1g8ApgEZtA1tLqPhgiNXQmRhA1dtbzZQpnob/dUrgePzOUKid+
	AcmrgSvBX9lSDzMBIan3SzwVhJQ9F4M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415540;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ypa+r2s4A9SAqXr/vpkmJz3SivRrLwANRgHPApPsHaw=;
	b=dTwY4xxBf+Gp7WGxHkqUX1jzh7z8cqMF6fFmw6eUP3y7rl2NCRXtZdEAwl/2Ev3bD5Biaf
	GLrO1t5mYkZPiNCwmzctoVdg/7Uft6/ISqv84GD4jY4Xpj8RpTeHE74jIktRVjqoKxWcEC
	plHKAHtWUmKTQhb96TgHHKUPt/UAKps=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=fCQ+qaNl;
	spf=pass (imf20.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415539; x=1828951539;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ypa+r2s4A9SAqXr/vpkmJz3SivRrLwANRgHPApPsHaw=;
  b=fCQ+qaNlahMqNxXrGENizDr7Nwlh6dfNi9Fps+6InMgwQsnvjsDuP6/W
   g04fgfJ9jbCmhJg/4okG7dsC+iLmCjJ2mjc/NNZmG0IVLpSZQuWcLP0Jk
   QV6i/ZnOrvqG1uiBb+T/+qDN6Y/vRDTj4KmanrgABI0qVHfS04yZm1yE7
   SDZU3O3TX1xMW7eqzJ7V9VC1fJ8m9mf1ol4Vfvva68F43yP+S/nddAXs2
   WsNhFTrqBznayVPpLQQfuPALGAk+H+J/3OpTi1cHatJOhFVFJLlqgyTyF
   Dldlx1cUKhIKjkoFChThO5KsM68ZsAVUG+p8TDbNgk6BUxlx1B9RcIGdb
   g==;
X-CSE-ConnectionGUID: wwHhWXO1QXSykJ1W3rY6lw==
X-CSE-MsgGUID: YMuk/WgrQwmNXFViM//zEw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36853739"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:05:38 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:22772]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.243:2525] with esmtp (Farcaster)
 id 75d4edad-b133-4f99-b755-3288621d818e; Wed, 16 Dec 2026 10:05:38 +0000 (UTC)
X-Farcaster-Flow-ID: 75d4edad-b133-4f99-b755-3288621d818e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:05:38 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:05:34 +0000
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
Subject: [PATCH v2 17/40] nitro_enclaves: Add the slot pool donation commands
Date: Wed, 16 Dec 2026 09:54:53 +0000
Message-ID: <65e8bbf6ec4ae8e254198b553a3ee4a2b619191f.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C59621C000A
X-Rspam-User:
X-Stat-Signature: q7zh16iyjpf9xypuusdx445ecs9s7iij
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797415539-565321
X-HE-Meta: U2FsdGVkX1+BEDekxWJUnmL3VRpWQPnTYuKkP7kM2HOukITY8Mk9Q91dUDYchCQQ1WQRS/9ZTWofzLxklAIPsI6eGNnL03HyfkIdq25upyxGxA5uoj+BTetbmHqNwHH2GwT/akbs+Klb8SQyPjB4PjySkvj/W7X93CVj7L9vBfVSp1tYJ3eyoVudWrTJpxsvFMPjLQgtTxTadVf06H266kz5j5Mo/w+nU+NKuf+/nPgbpmcCHBUhKSD3KnSwOlt4vvoMerJtVKu6tzCq2sq2E2wH5g1j2cClbGDIYDqUcQseQ1B0ol7aPgBMxSRoA+kwtqYI7RbMZ19Q5NHgday94Mr2K/TyNGZMxahlUWxh+8Zj+aFZ9hTeymjSBz1Zv5mkW29rV9RDXyhdANpqiq5tds8VZtz98pj3w4pK7kVf73HwgmFtdnciLox/uByWz0AQzBoEHh5CuSf2ixLTrIqQ5aaJy3Bee+b8n2p4l1Ttm7d/KK+Y9+CB5gkZ6xmBGuTlK+qHEov8beBomefIuqQIK/TgFr9dShHbbxR8sCVx+34C1RkzPUSmGMzVGgfLKNCethxHUdukfn1SVpyX+rQD9cuDqgasR9NkOc5VxumbrNxc+fmPjA3T5RUhuj9q4rrRi3RFGZbtYVrd64ZzfpeZJePW43i+ZJ+PB3ngvpoWTdYLe4kazFFyaeTcty0AHDneink4xj9hb3hGKm02Z61RMm+vWeXjzSC3MRCE340Sle9X4kqb7St4T2ttE5EG00DBlj+VzQq6iR+WLKSnpZH0+hnfAgv//iVIDZrPNlxJP3PoKQoweOg/2253EeiPp5vao4k4lhrY4cZjVXaMg1eX7FDpSTtfYz1Key3Le/zB7PZmWr6adbnJCWaPsPVe0KNHFhXZ2to0KJNH0LHMGXpQ2Q44qa/L3YfjpaJiD3Ifo2KWZ0TWxnT5kC7MVNBvOwaXtBqXS+lN976H7RRFapX
 6+l5keDi
 Gu1Ut3EvfW6rVE/fTDKnITjdaE9b2w9qYZHBHY3L6hJUNJV/6lDXSFfgQI6BuUyeVme2rgYRkbZPqbLb08DTwb/cfbpscyGqJ/HMr+kEF6WO1K1/iy3rXPMXUqBOtT9Vd/CnqRr4FnPIG1qpMbbGAjQe14y3uZ/MFbKjHbEOoleH/0qEwpDA45vTNCDG6gkSiqkwzu4/PnHCp7N9A/Jy/CnexV49qIDNeXFMtDa/xONGMxcglPIjWo3O9iVIGU9D5KSSrdbiXj+uCy7IGqUDgXH4IrU+0GilLNxpS7l3Me8mMzbn73cqu9NTqsg6H5XyRzmvPoahD+HgR5IFcIKvKpQPCFMey6JxH73xM+sZXqO+aot3SC1LYQSRRoabWaKns4HiVaL/m58KiP1H6wTbA1TFGcvxgOt1m+uMl2tzWCSeqLERg2BUdpN2056YOJYULbvYL9a2MhFtLy5DoQK51XwJzqAFZp+cgj7qf2ib7k+eYDXNOPNq0qhzxqgQG6ztEgSDPYVFWtAQMqhB3Cnc+v9xQnwTdCYTIeomzsgKErVGfVmAg7Mn+J9baYInpzjW2EFfJe7ODWGIgcAaG8RuEnHA7zfOX4o7zQoEd7D0L1fURr3zcF2xl12jLmQa8McM5ya14VCfqPfSINKLGtG9l+E76vTHu2Tx+HYDFOFdngTh1IE6um3Xm4p455PGpdQp2F4kuAA+mQedtuK7H/77jsFGJVpP9ycpdho5XzlRIaFoMjUlQV/4A1rmz1+jEyFz12l35v4pIJSAWnjjWzoTfau++9tD0JPpvw1Rqm7v0vEbFRalfXbiIZEGsc+yl92O8n494PQPsEfCXj77Syp0jFqsUZNJuatYTF/VrXuVlVVZdEcY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nitro Sandboxes introduce the concept of memory donations. In order to
launch more sandboxes, the parent instance needs to donate some of its
memory. A device that supports Nitro Sandboxes keeps its slot pool in
that memory: the descriptors of its slots and the memory the slots run
on. In preparation to donate that memory, add the commands that donate
memory for the slot descriptors and the registers that say how much of
it the device wants.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.h | 60 ++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 1752b78b3c021..27e9aab9e2e73 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -97,6 +97,42 @@
  */
 #define NE_RECV_DATA_SIZE	(240)
 
+/**
+ * DOC: Slot pool registers in the NE PCI device MMIO BAR
+ */
+
+/**
+ * NE_SLOT_POOL_MAX - (2 bytes) Register reporting the highest number of
+ *		      slots the device lets the pool grow to, or zero on a
+ *		      device that needs no donation (Read-Only).
+ */
+#define NE_SLOT_POOL_MAX	(0x01f2)
+
+/**
+ * NE_SLOT_POOL_LIMIT - (2 bytes) Register reporting how many slots the
+ *			pool has room for with the pages donated so far
+ *			(Read-Only).
+ */
+#define NE_SLOT_POOL_LIMIT	(0x01f6)
+
+/**
+ * NE_SLOT_POOL_GRAN_SIZE - (4 bytes) Register reporting the size, in bytes,
+ *			    of one donation to the pool (Read-Only).
+ */
+#define NE_SLOT_POOL_GRAN_SIZE	(0x0200)
+
+/**
+ * NE_SLOT_POOL_GRAN_ALIGN - (4 bytes) Register reporting the alignment a
+ *			     donation to the pool has to meet (Read-Only).
+ */
+#define NE_SLOT_POOL_GRAN_ALIGN	(0x0204)
+
+/**
+ * NE_SLOT_POOL_BASE_SIZE - (4 bytes) Register reporting the size, in bytes,
+ *			    of the base donation (Read-Only).
+ */
+#define NE_SLOT_POOL_BASE_SIZE	(0x0208)
+
 /**
  * DOC: MSI-X interrupt vectors
  */
@@ -127,6 +163,10 @@
  * @SLOT_ADD_BULK_VCPUS:	Add a number of vCPUs, not providing CPU ids.
  * @SLOT_ADD_INFO_PAGE:		Give a slot the info page, a memory region the
  *				device writes.
+ * @SLOT_POOL_DONATE:		Donate one page of parent memory to the slot
+ *				pool.
+ * @SLOT_POOL_SHUTDOWN:		Give the whole slot pool back.
+ * @SLOT_POOL_BASE_DONATE:	Donate the base run of the slot pool.
  * @MAX_CMD:			A gatekeeper for max possible command type.
  */
 enum ne_pci_dev_cmd_type {
@@ -144,6 +184,9 @@ enum ne_pci_dev_cmd_type {
 	SLOT_ADD_BULK_VCPUS	= 11,
 	/* 12 is a command this driver does not implement. */
 	SLOT_ADD_INFO_PAGE	= 13,
+	SLOT_POOL_DONATE	= 16,
+	SLOT_POOL_SHUTDOWN	= 17,
+	SLOT_POOL_BASE_DONATE	= 25,
 	MAX_CMD,
 };
 
@@ -286,6 +329,23 @@ struct slot_add_info_page_req {
 	u64	info_size;
 };
 
+/**
+ * struct slot_pool_donate_req - SLOT_POOL_DONATE and SLOT_POOL_BASE_DONATE
+ *				 request.
+ * @paddr:	Physical address of the donated run of pages.
+ */
+struct slot_pool_donate_req {
+	u64	paddr;
+};
+
+/**
+ * struct slot_pool_shutdown_req - SLOT_POOL_SHUTDOWN request.
+ * @unused:	In order to avoid weird sizeof edge cases.
+ */
+struct slot_pool_shutdown_req {
+	u8	unused;
+};
+
 /**
  * struct ne_pci_dev_cmd_reply - NE PCI device command reply.
  *
-- 
2.47.1


