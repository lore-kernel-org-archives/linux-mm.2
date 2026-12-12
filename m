Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7CE9606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=C2r2+233
Received: by kanga.kvack.org (Postfix)
	id 08AE26B05C6; Sat, 12 Dec 2026 06:21:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 063926B05C7; Sat, 12 Dec 2026 06:21:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBBE06B05C8; Sat, 12 Dec 2026 06:21:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C4B3A6B05C6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:21:07 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D32B41C3E48
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:21:06 +0000 (UTC)
X-FDA: 85535089332.02.15D2A57
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	by imf10.hostedemail.com (Postfix) with ESMTP id A241DC000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:21:04 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=C2r2+233;
	spf=pass (imf10.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074464;
	b=dVtwWBTZapaOHYf5AVwaiTQw2Vl/qw64zun1Ph9l9qaPOeA5QS44/3djgbzciaRmanoGOS
	Wb9nc8DMFFgXZXdlVUnMRA3TWwMfxwKwjLXAa++OjxCx2cAy45/RXI31N9Vg22iedKpRnj
	XfafztlXaf79GAcfoS0JTmRrSKmoDCY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074464;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o09kp951dSge5sSv0dAxMsZqtfHlwmAY4UklaWLW7Vc=;
	b=VHD7iRjXNJn4Bu/vYmjrIgg3WLq+KfgHkF9xuxiYHKfk9S9vquV57R4BLwWv76Uf2vDE06
	GH3hgdr9vMxCar93va4HS+Q0kWrZRpX3WgDoc2BOvIEfFVYkcVFl7UGw4kr7kAaCBOAfva
	QEq4fm8IqOb8HR/0JGcEgBojve1sULw=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=C2r2+233;
	spf=pass (imf10.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074464; x=1828610464;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=o09kp951dSge5sSv0dAxMsZqtfHlwmAY4UklaWLW7Vc=;
  b=C2r2+233ASnefn+oVFM3/0+qkUWFmwDpCPclRqMLPZHhfoeQIfHSEReO
   gqsY0d/W8TiU6ZPePaTqFK84uaqb3er42+3nVNh+ah+7zOVyjkJuHWU4R
   qr97lhhFUjHCgjmETOrTlrYiiTDg6rBbXYljlwviEeRBhLQ70OkLv/ely
   uzwu3lYAPmcH4N4b0ENTyRA04T3K7BSAf6pHGms5oZMcH03dxmfm9yNkR
   xxcohnNreYLndoO2pfwyKpZ0tDEICtJQFtlAa875DS+o2+1euULYvHuX2
   7CG9fb0tZkeKJ1OSYoHcSsBv+mfCaokT4HJCk+bzuBk/83s4tFPSO71EP
   Q==;
X-CSE-ConnectionGUID: HObwWNcOQZi0evNpwQZEOQ==
X-CSE-MsgGUID: 8wnHg2XoSte0OfyCwZc6nw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36262610"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:21:01 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:4531]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id e3a10a8c-31cb-4a33-a6c4-e21f7a6635d6; Sat, 12 Dec 2026 11:21:00 +0000 (UTC)
X-Farcaster-Flow-ID: e3a10a8c-31cb-4a33-a6c4-e21f7a6635d6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:21:01 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:20:56 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 11/23] nitro_enclaves: Let the region tracking arrays fall back to vmalloc
Date: Sat, 12 Dec 2026 11:14:01 +0000
Message-ID: <86b14972b8a0b70a47d3c899d9d01aa41a4ecd8f.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A241DC000C
X-Stat-Signature: x5xcpgwxfdurgqyk5r4h3db6ee66z4gh
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074464-379364
X-HE-Meta: U2FsdGVkX1+FTZPndq2VpZjlk6TwxUuQM5By+3iLiju+edIHXl63S3r62iwXeukzRB3Xqe0JimGJo9LDo3Hw/RRENXxJoCgF+dW710pgen1qDbzoGsM0a/1H5U+6KKd+3Em2dPAEqGdzovwOma5k4vrrTW3kxNrzlleinxN4RNL+citTvA7nqr/29Dow276uWe4PD6mO/MHBXqR2koDEG/svF9m+wu+tkpT347Qk4noxIR7r+VG5Q3+5dmBMEBNRkWJbc9ZWDgzlNZ5k4aMG1jTXHHvISF6RMZDNvboo7Biqt3Zz/jaiaOthTocqwNvLhImoDbwQXjCktMrw9l8yF28TRa9QBle6sbOhJvyZpcWu4GJZYvz9pU4IYsbF3gTF4TpgyXqg0XKM+Fh7LETjjjlJGDVqr1+43ipn8XbEE46SgItIS7LnuAwVavaCQEEvRWrhIF87HRh1u0bPHiW4N8Ns38122CrY4qg1uNpZ7rD4tkJFPmRDvnmLqjZlTfMoQ7FqrEyXn1PDWB13VQtgVS/6q5+Qbx2pOJ9uh2GNBhcbsZmwz59LGpOskXfkSVS7PdEDyK2hEls1a2Nii32mIPyv/AS4yovC2Y3ri+qJd4sZ4662tiJixa+wURr6IW2ak+jyRh5ERJCFr1AJjzoWDOerbIkydGVrQdN+I4/9hq1sbIB91Q875DGzLDq8mgklK/ZoRnpEkrDWu2blyN4xkGS9cnosAzTh28mr5D6u4NtZuvj+1hx4CVXozFvdhlPqbGTAczd8FZJMKrmwWnb+FnqzwSZZkGJ9v/AmJGScPRyJ0/gc6uvUwh1yCSUn60wvFGj9WjNmXlWiU8ghVXQIfDjvcDxoXL9z7Gj/W+8DK7qwN9nZdp8MP+3O/DliYs9surj8anEEkpxa4DVze1sllBJ0byFlCgf7+MnGp+U3kRtnjvR53gmEWgFX1M7/oINHdkgr2XmGxW3IPNdHucW
 NR5pRr/s
 PvZ0HAMkzjfrU9iWdZcNxxeQRdrI896Otk0WLPdYH+7J9CNxAieuw/+Lj3g3tff8MX9PL5YBwv0zzCkoAFzCyt0EbAK+rIXzdZ4/GvIlu8xsGfXSc9TLwkOdiCX/QRHM8Xh5jqvpQccmEfmXlUd0To6M58GX6I/S1rhZ16X7gdR3OGdfBpQdgulxdznCkHstk+QDDo8JZlBnM4Dn9xM0jSCboyfajtmcFLbci3o5TrCfeKoY59Vl43VDNfjgo+0tBt0juwj7YUuzhdDXVI7xRCgh2A7U+iyzQNVoYL3cN8kHwM7o3tNn3f5JKrlwn1LmPjmMq0HTkFo4xqLCjgpFFpOoJwewueNWIS7nglqEP9I4MuTaTBCdMuuREhX6cCaSSgOlgW5X1mJK5WUJYKCbtQiFQTMtuxbm/Dkw2Q2gMfvOE0+MOMM5GLgdm7JSB51XpBCFNNV9E71tf8MJ8YPIKwLQYuDw83oWE8aRtGNYpp3JnLvsorykEUuwMmpjj+vAQSJZMLNf4AgSMWe+jgLSKFQg6WJ/lIcCE01IoDmNCyHc47z8VANjpCd/BAewsRapxPiNE4wnzN4Di7PZoQ7V8JdIG8FDwTGko5zyno7eVUOtzpkNFd7aRr7fCSYPV9Ce2iNjv5VYGZcllOt74VM3czwArI3/VPyAd0Umb26gNyEmNuwNR5X8V71KeWnflnW3LjjkvxljpLL+Zec60kdq2sPdDIxvulBGc4fsd1RwRmAb99N71agI2YFh+sn/ehqMHHLgGPFsaGb1k4+njvhCo7AEwmDkbu4A7SIWM/WfHHyMoAxiZxNYmY3JUK0BIXCsx94U0ZEYabvyNDL1vkgFvirQkTTZvzQpRnF9kDCM4FUZrAsJPpAExxZ0IYdj91Y5ckn75le5VZ/S0/q+5Um66dAuulB6AUWTqJdtMhg3+JaQl0LWHV8KDVn35TFHhhlGqh/upBNs2Bd7uP44=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NE_SET_USER_MEMORY_REGION allocates two tracking arrays that grow with
the region, and for a large region kzalloc_objs() fails with a WARN.
Neither needs physically contiguous memory, so allocate both with
kvzalloc_objs(), with __GFP_NOWARN since a region can push even
kvmalloc() past its limit.

kzalloc_objs() also capped both arrays at KMALLOC_MAX_SIZE. Without that
cap, the region size alone decides how much the kernel allocates before
it pins the first page. So charge both arrays to the caller's memory
cgroup, and size the array of physical regions by the number of regions
the slot can still take. The check against that number moves into the
loop that fills the array, so the array cannot overflow.

Fixes: 7dc9d4309fdb ("nitro_enclaves: Add logic for setting an enclave memory region")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v2 -> v3:

  - Charge both arrays to the caller's memory cgroup
  - Size the region array by the regions the slot can still take

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 47 ++++++++++++++---------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index e170c0a523e6e..9582ebdd1e351 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -978,6 +978,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 	long gup_rc = 0;
 	unsigned long i = 0;
 	unsigned long max_nr_pages = 0;
+	unsigned long max_nr_regions = 0;
 	unsigned long memory_size = 0;
 	struct ne_mem_region *ne_mem_region = NULL;
 	struct pci_dev *pdev = ne_devs.ne_pci_dev->pdev;
@@ -994,15 +995,25 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 
 	max_nr_pages = mem_region.memory_size / NE_MIN_MEM_REGION_SIZE;
 
-	ne_mem_region->pages = kzalloc_objs(*ne_mem_region->pages, max_nr_pages);
+	/*
+	 * The slot takes at most max_mem_regions regions, so one entry more
+	 * than it can still take is enough to see that the region does not fit.
+	 */
+	max_nr_regions = max_nr_pages;
+	if (ne_enclave->max_mem_regions - ne_enclave->nr_mem_regions < max_nr_pages)
+		max_nr_regions = ne_enclave->max_mem_regions - ne_enclave->nr_mem_regions + 1;
+
+	ne_mem_region->pages = kvzalloc_objs(*ne_mem_region->pages, max_nr_pages,
+					     GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
 	if (!ne_mem_region->pages) {
 		rc = -ENOMEM;
 
 		goto free_mem_region;
 	}
 
-	phys_contig_mem_regions.regions = kzalloc_objs(*phys_contig_mem_regions.regions,
-						       max_nr_pages);
+	phys_contig_mem_regions.regions = kvzalloc_objs(*phys_contig_mem_regions.regions,
+							max_nr_regions,
+							GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
 	if (!phys_contig_mem_regions.regions) {
 		rc = -ENOMEM;
 
@@ -1049,19 +1060,19 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		if (rc < 0)
 			goto put_pages;
 
-		memory_size += page_size(ne_mem_region->pages[i]);
-	} while (memory_size < mem_region.memory_size);
+		if ((ne_enclave->nr_mem_regions + phys_contig_mem_regions.num) >
+		    ne_enclave->max_mem_regions) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "Reached max memory regions %lld\n",
+					    ne_enclave->max_mem_regions);
 
-	if ((ne_enclave->nr_mem_regions + phys_contig_mem_regions.num) >
-	    ne_enclave->max_mem_regions) {
-		dev_err_ratelimited(ne_misc_dev.this_device,
-				    "Reached max memory regions %lld\n",
-				    ne_enclave->max_mem_regions);
+			rc = -NE_ERR_MEM_MAX_REGIONS;
 
-		rc = -NE_ERR_MEM_MAX_REGIONS;
+			goto put_pages;
+		}
 
-		goto put_pages;
-	}
+		memory_size += page_size(ne_mem_region->pages[i]);
+	} while (memory_size < mem_region.memory_size);
 
 	for (i = 0; i < phys_contig_mem_regions.num; i++) {
 		u64 phys_region_addr = phys_contig_mem_regions.regions[i].start;
@@ -1092,7 +1103,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 			dev_err_ratelimited(ne_misc_dev.this_device,
 					    "Error in slot add mem [rc=%d]\n", rc);
 
-			kfree(phys_contig_mem_regions.regions);
+			kvfree(phys_contig_mem_regions.regions);
 
 			/*
 			 * Exit here without put pages as memory regions may
@@ -1105,7 +1116,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		ne_enclave->nr_mem_regions++;
 	}
 
-	kfree(phys_contig_mem_regions.regions);
+	kvfree(phys_contig_mem_regions.regions);
 
 	return 0;
 
@@ -1113,8 +1124,8 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 	for (i = 0; i < ne_mem_region->nr_pages; i++)
 		put_page(ne_mem_region->pages[i]);
 free_mem_region:
-	kfree(phys_contig_mem_regions.regions);
-	kfree(ne_mem_region->pages);
+	kvfree(phys_contig_mem_regions.regions);
+	kvfree(ne_mem_region->pages);
 	kfree(ne_mem_region);
 
 	return rc;
@@ -1504,7 +1515,7 @@ static void ne_enclave_remove_all_mem_region_entries(struct ne_enclave *ne_encla
 		for (i = 0; i < ne_mem_region->nr_pages; i++)
 			put_page(ne_mem_region->pages[i]);
 
-		kfree(ne_mem_region->pages);
+		kvfree(ne_mem_region->pages);
 
 		kfree(ne_mem_region);
 	}
-- 
2.47.1


