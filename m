Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC88D606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=RMeYMxpW
Received: by kanga.kvack.org (Postfix)
	id 9A6D16B05BB; Sat, 12 Dec 2026 06:15:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 956926B05BC; Sat, 12 Dec 2026 06:15:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 846A36B05BD; Sat, 12 Dec 2026 06:15:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 59B7F6B05BB
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:15:51 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DD160A8A70
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:15:50 +0000 (UTC)
X-FDA: 85535076060.30.8F2B140
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf06.hostedemail.com (Postfix) with ESMTP id ABFB9180005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:15:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=RMeYMxpW;
	spf=pass (imf06.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074149;
	b=7jhhJA4f0bdZk9Kj+/VZG1nMgMNG72fwyRbaGhI/MtBNN2q4Jwil2aMWxm/0U83RrcNYIs
	PruF++4qmSLoFFMrWRVDO+NU+9ZXK2IW2pJvZva3l3XptPFqqMV+eNYwVxTLSBEwMpZ9cV
	kn7KtN5rv86DUn9dyP1ff9OMzao6W0w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074149;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zrHTcQlV4AyVqIqroeNGeen426XVcR1UEvzisJZZJLE=;
	b=4RFwrHxKfHsXoFrhVL0/wJe5zmLnTB7ZiXQ7d/bS2xMi0Pulaha2HocA8JMPnPmpx8zj1q
	RMXDQa0+jR126aEE/ane4vT9vEBHWdcP6FFACqqBEpkJmFFzMhzuRsLrHPIp61CtkwjGZi
	RIRVSezUG6DmiBzqvszjKRVPu/I7vso=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=RMeYMxpW;
	spf=pass (imf06.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074148; x=1828610148;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zrHTcQlV4AyVqIqroeNGeen426XVcR1UEvzisJZZJLE=;
  b=RMeYMxpWXd5srStESrnKphf6N9BR0xgzeKQeAbZBbxRi7DkVkR24f3AU
   uo0hJs+eUsBCbdhAHvlmx8zxoHvFjUN+m92mBOQHu7hdkHFNUHGl+6WQG
   fCrzhnmIVkELTIIqTV0W10fQsPxcL1ejh6UyERZSFPREiKLC7t4GnB6E3
   swXn5J+Z1VbvpxCxDZ9Kaav3iSRh76hYZVBM+Nz5aV1HKHcBJkQutit4Q
   qwXDydygdbEdRmeyK94LCOeIdsk2mJm+/6P2OC9+fRoEY/QyNrN3LAh8X
   77QQzEM6yrL9NLClbWB+SI1ED87flWoY4qNPc0YCcUfjpsFuUO0L3Zvzt
   g==;
X-CSE-ConnectionGUID: oiDtGKTDRwuyn418kZiKpQ==
X-CSE-MsgGUID: 26xPqXpIRoKIDDSLEGJbWA==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36465272"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:15:45 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:7409]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 0ac5b668-b387-4daa-8868-de5b98881245; Sat, 12 Dec 2026 11:15:44 +0000 (UTC)
X-Farcaster-Flow-ID: 0ac5b668-b387-4daa-8868-de5b98881245
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:15:44 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:15:40 +0000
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
Subject: [PATCH v3 02/23] nitro_enclaves: Release the reference on a rejected region page
Date: Sat, 12 Dec 2026 11:13:52 +0000
Message-ID: <28be81a124a52530688278ff9da4f546a75861e6.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: ia7yux9aj9ghwkiuadkt7rfr4j5zdagx
X-Rspam-User:
X-Rspamd-Queue-Id: ABFB9180005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074148-902090
X-HE-Meta: U2FsdGVkX19XLeBTOLRoh4MojAF7r8MoSqGAsJXnlkBzn2dODQ3dYaBXcf47lkkrwGIktLW9lWFI+cgJrDT3W6QTpLlhGkfC521K7VbapyeFP6TRVRSmZG3CXLQYAUTHdfmfVlywORN+dOCTGjteUgW1msj3CCCWAQYkmQ0buAFDtoTZ1nfZBTEWxolHeDBgF1XCti/Js4eGfexEB6WIkUZlajCJ0peYhfitgkRZ3b0SQFERDieE+vZ/+SLADzFlTlJn910h6KYepMnqWkf+tdz6haCWnP0/ijUE7dSFwE8KlAfR1Iys8MMU+cRItK9szzZwse38kRUxFH/nap6QcALxVqAV3EqsmH67lsfdeXrr03v4SyZ3XMIYtOm0U+BRyB+ziTCzPbFjTsPenua1vSILrFkN2t7BOXlTdASp6gWiy1AiiJHXKCCTRRLov7VF1C0n0+fMehZZKpE/9nm1jXk1ADDpsOMhg2y5wA8HoIIU1DGDQFwhxBFCj3/8ySQ0hYHxeovWPzVygqW+iEcDVHIX44H7WreWJn5y0EEEFUIw+DqAFZfWDdRu6JKP5/uPLCMp8f4Fei7snaPhVRETVO5UK4RhPGXGcVFivYWILcNeRzFCcSpg3Vezzs9uOlQKFzfWgu3xqb4Qh5UPieaRjdf8eZnreXzUt4wXXEUnLJkYyKMJW6Ei0NmNPedimv10yuPj2dOgwh+I8wIODU9XaGzCFR6ju5MkOtqJ2o6PLzTNSVmRo9VQr8Jjkqx7D2i2dv0HC/3tYWUFSmovfhmdRxAtgKrlEm9W2p5a3P1j1NmXsBddIr/hnJHJDVW44FNduHPS7YEE8YkrB2Uv9746kXamn17077n6vaEC8k3Nyjzf0n7T0GlPTH3hf1WPiiRb6TDRAjgbl2ZisHc1hKaHyD+ql/1/JQ80eoXuzOrQYZONd3LWDJtJxLAur7LkyrXTPgGPCDnYm4k2ob6AxGP
 10hyDbsD
 0yY18S8awHR2BtnJh1yXEbHERt+p5YMnRbqs3XkdjS4Gv6RJd6zRcy3pO8VM4U/BcrV9vuINrbaTy7vfwonl1ZQWS4IF1ljgvvhzYRW2yRxMgCfbRt6+d6ZCVq3zqWG3m6dJRG7PA2Oc9WsrTJ03Iwto9oAKxjdWDldItr8GriUPKRStm18ZkH4K+lrZIa8FnDIZPeUKlnsTiBDmEFxJU9atka2bYHSfSz5brYfVUBlX1POXfzBoiFCLA1IwMCfCHzoje08T5z81YXsPn2njFqBaPlhL92Avq9RGacYdqvY51QSlE5NxFC1leNFEhwu4NurxVnbUMyHBjdyJ8kfs4k/fvdPjmYpvTRuVPgesnCPQ8/dYBRRZp2V7Wc3XNzPPhCY8vAwhKFblqLpzewbaCnEFDMluYJq8rXGZlRbtJlffIAe642aSQ0wJKrhVI0fwCATZKwKF4GC43n6ss/0u8SGUvCSyDeVNWffay2NnHt9EZsib6JUxPh5l+8hJueR/8sjCwuoGo+yTfyMZsDobKIMx8sh9rZ/plZMXf88RBQjWW7/GSuyuPKzd4sUG1tIf1fPBrtwOOszgPRpRivExc9yf3EuedZ9Ocsivk57EGWdwa6PJNGSlMULIZG3axAQM74LAkUiYiNbY4sVZPQMiBGNst55qTGh71ARqDdFJj8D0L3JT9m1ErZd9sgnbZmkvWxoQzEJRt8ZQGi/dj4UxatmNL55Q8Zw74H1hx9BRi5TJkArgdfRx1AxfNBpztIEP+1Y/IsGpjiiyuqobgwjX+IgO8Tjnl1Jd0Sr2D84yschAn1VHHq1n4WabVQLTA2UMA6YPKtKwH9cPXli0n2NPMxD/SqpGYsgKcQbYSvXWoudt71d3NIKBE0FIY0SAS9ek1DWWo66lTOAt00PwME/+iYxkvZRBadTEzvL8/vGmMq9HNyVvnpmpwQnFIL1iExLtACluDAcNPwSER6mk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A process that passes ordinary anonymous memory to
NE_SET_USER_MEMORY_REGION can leak one page reference each time the driver
rejects it with NE_ERR_MEM_NOT_HUGE_PAGE. Any process with permission to open
/dev/nitro_enclaves and create an enclave can repeat that, which may lead
to situations where the system runs out of memory.

The ioctl takes a reference on one page at a time and only counts it in
ne_mem_region->nr_pages once that page has passed both of the checks
that follow, ne_sanity_check_user_mem_region_page() and
ne_merge_phys_contig_memory_regions(). The put_pages unwind walks
[0, nr_pages), so it misses the page whose check just failed.

Count the reference as soon as get_user_pages_unlocked() reports it, so
that the unwind covers it.

Fixes: 7dc9d4309fdb ("nitro_enclaves: Add logic for setting an enclave memory region")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 0d7bdad924b73..a50dc4f737b55 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -963,8 +963,8 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		gup_rc = get_user_pages_unlocked(mem_region.userspace_addr + memory_size, 1,
 						 ne_mem_region->pages + i, FOLL_GET);
 
-		if (gup_rc < 0) {
-			rc = gup_rc;
+		if (gup_rc != 1) {
+			rc = gup_rc < 0 ? gup_rc : -EFAULT;
 
 			dev_err_ratelimited(ne_misc_dev.this_device,
 					    "Error in get user pages [rc=%d]\n", rc);
@@ -972,6 +972,12 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 			goto put_pages;
 		}
 
+		/*
+		 * Count the reference before the checks below, so that the
+		 * put_pages unwind releases this page as well.
+		 */
+		ne_mem_region->nr_pages++;
+
 		rc = ne_sanity_check_user_mem_region_page(ne_enclave, ne_mem_region->pages[i]);
 		if (rc < 0)
 			goto put_pages;
@@ -983,8 +989,6 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 			goto put_pages;
 
 		memory_size += page_size(ne_mem_region->pages[i]);
-
-		ne_mem_region->nr_pages++;
 	} while (memory_size < mem_region.memory_size);
 
 	if ((ne_enclave->nr_mem_regions + phys_contig_mem_regions.num) >
-- 
2.47.1


