Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D366606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=A+6gjr6U
Received: by kanga.kvack.org (Postfix)
	id B336C6B05B3; Sun, 29 Nov 2026 13:23:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE5006B05B4; Sun, 29 Nov 2026 13:23:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A21C36B05B5; Sun, 29 Nov 2026 13:23:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7B7D36B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:23:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7B9A11C4275
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:23:14 +0000 (UTC)
X-FDA: 85488978708.08.9ACDD1C
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf27.hostedemail.com (Postfix) with ESMTP id 24EDD4000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:23:11 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=A+6gjr6U;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf27.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976592;
	b=cpOAGpVatyA2KTXbl/cDgdNQLoIp/+K6PfBujZZrVnyL+rIae0DvIq2c7kD80oaotDDg7g
	Wcz3VV9sIV2LKkbv6Fi2yAPVAFtOioEDzs4uMmxReqDTDvPRlgf0N8pORiwbm7A6KuAqy/
	OAXAZ10DekwnEUfodJjQIlTWaHwJ8pQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zrHTcQlV4AyVqIqroeNGeen426XVcR1UEvzisJZZJLE=;
	b=3IqMcl+wzoXFYZAQAQ7JH2vo5iJX0AA0ZAStPAgRgOKn37dr4xM3DEMsynI6jXdGUc9wl3
	tFWkUzW4vQpkzpr+fF5KO5aUDT50e0PWOpABp/xN4KR+fUYgbF27NwpJl0Z9/xMbcYx76m
	n+s/VXvCI43PWvsSc/QfzhkPK1BQN7w=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=A+6gjr6U;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf27.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976592; x=1827512592;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zrHTcQlV4AyVqIqroeNGeen426XVcR1UEvzisJZZJLE=;
  b=A+6gjr6UgSevPwo5owJ/XidQXuTWDCTP+ni71pXgOjwyB7J2WKkAj0ZO
   ggQTiW4o6LTjrSibVLHvFl4pSERilYHpeqbDs8eqnxCdMQXPkKeMb2HsD
   X0fUxRjmzSzVP6/P80nZU12rHLdDMU/Tk+syUEbZlxM4PFxKJuKiRBeoc
   5F/M7+h7l7934t42kCDY5hA9RA7+sJ2enJJSaZBGsr4U+9cD/RkOc0Ksc
   IX9a/L75WOCZADKMYqfMVz2j1UDUyH5+2iUqlxj/w/K+EcIl/+72Hrvo+
   RvWGAPr0pHnzV1UQQaiEcZkhGFTcDGVDTIt+scRaw+ys5hVuNBaNObCcv
   A==;
X-CSE-ConnectionGUID: DOOQeiFGQqCVtS0lwKL5rA==
X-CSE-MsgGUID: ASWpDROLRrm3wvOesBYlvg==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35393288"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:23:08 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.111:13354]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id 68fd1d9e-4dd0-40b0-b919-23981bc7cdf6; Sun, 29 Nov 2026 18:23:08 +0000 (UTC)
X-Farcaster-Flow-ID: 68fd1d9e-4dd0-40b0-b919-23981bc7cdf6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:23:08 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:23:04 +0000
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
Subject: [PATCH v2 02/23] nitro_enclaves: Release the reference on a rejected region page
Date: Sun, 29 Nov 2026 18:21:31 +0000
Message-ID: <493c6558a8562dc43118d5924ce1526546319a06.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 24EDD4000A
X-Stat-Signature: b41xssbyw86448bnknsyjn1oiukwn44x
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795976591-194887
X-HE-Meta: U2FsdGVkX18njrkwT/63+oZB+do90YuIisfSHTymjA9GUSBuY5s67wRin4ay7avNU6Nil3pkEAYuJ6UXqnOQM7l1mu1kDR91NcsTnfT5uSH/5t5Nrb8JdcegdW3zzHvAALWeESMleJR1mjOENbynmIBBHS7oqcdDdrr6pqYs50aEFuTce5ymyuydKlkuBUvSIj9wzTtyE9HEJRmwIJ2DMMCFNCTxBNGyat1I/uvp5rh38+qLI5RnwUiLL+oW1eUCoVOzwnXysm+8ggNipr2arZeE2zLtVYYo0WU1c47+5Snq4zc9oqKlVA4j85diKfmy8emwh6HSVZV2UvD0KI3G1fwNnDJOxcA2zj4zrKl1s8eChl0jiRgVS70aXr4S2C4nkJdwO3hoSkOV+pp/IetY1J4f+mdi30CN0X3XjHHmo/vJae5A7fNcTpDAfjgqN01lgFDgZBRpZ9D2WuHCm1qg4U9er6dWrvF/cIlaVCC+hQvTucqYYT7+tNs73c+Ud/IlPz28xlEnVNqH++a1Tk6E5Ph0p2YgIw+cGIBzsN8FpawMpgLIj3WzL77jLx3/zd1j/vGe03Hj9ld9J9MB7yLcnfrJY+WsKors9zPgzoiJFeuirq2FvMQuNpI/+QjNTdF9LduBdRXoR9B9NToQJkGCQaM1TdiV3VSKEx93dhFHMHJkMSqA3/Vq+u4uADjLCorQkDmAokt/ihCgj935EOGU1h0cYYg9EiWwmeEoCMlKdLKa2/1IgFfIC+7/lPduLNkJmlZDnQAY7lPZ7WLeQTZj+oItK9qubGXZBkPelTbYTZnsgv4cXR16n+mHWMz+yxuXtMoD/MIZYBrzOTH3kOMeV8rzpiPmFybpkGhBsU9Vu1YUGS1TR9CpIYxf86gflm/WX3uc9sD5fgroObG78Sy0K8NpbufP86N9weZoqFZnuvRKUnCnUmegUsJL3g63Kq6720AsPOIPyPWl70aFUzj
 TFsscAVU
 EoS/L2DHbFaGTS0galtN5lvR0Z9scu3C7t+Jra8/8iy0GEj+TGoJzuBLJqkNnBkX0s63obtHULYxe+w42np/5XnY/v6A4gqJtlSbJi3GR/BlkxUwM9QkkwTDiOgxKMWN+LfyHCdHMHC6V4hiOb6RWftBlPnBSHVu7FXYt3td6/Be0mVvl8QFVWobZofNqDiStTC+/+tvyvMpMlsodldfK9XbMIboYz0q/8zUwGtM+Mya4+Ig8evg7EFKvjQJSGC0Ow6IQhQfbiT/fUQy8I4jnf2xHTzcy5chGbrwk22XAAw9MeLcOv0mQA0N3jefzhmxNxZaV15+8/oFYzgYVwU315S8FXAIvk4oU2APD6LCVPPY/drdbbxpDc74U/7FL/KlD1thAqAT16NO/H3n0f36VvKFnCywdb1yIsi6fgIKEu9EX6j0v2Cz4sAXhQPI8VJWr399Jrm09d9nq/K8jbAUunZX8EujeBw/n7ANQXfMaLM3lEg/3VkWI+YIB6OZ93cCkUzjtxTEVF//xhOVY29mEVYOEmwWGPXZgg2nx7jxswVQYfRHsT7Ksoo6iP4Xp286c54ZgtvAgdedfZ2m9wpNhwVaGWX/PjeWVTvZWW+7WX8/B+bnVDzcAVXAMhOrUXvkbRH8Mh7v5TwLBd6G5tXXqaz3792BNlNxis2AsQLlQoXCQfSlT2sVsHXo5tPuIsRYdVWXUlZXyO5eYjUHHc8DxvW+NK1BDN37rlUCy/hu93SwVSaoDAeCBvTeeAsV5uybcGSA/VlqMNJa9/4MQtt74TIdU4WFGEhqf1GzIVBT6UQ2krHS4RAipjQDnFlfvAY5yMgzaj0jiat/BpDRCwEqN/7axjklP3IE4hCMED1hMxvq7SQ4WCVvfVzIi6/d2uP5z6WXd8n9XHpeUoRzEHj/62rcwjqK10sgLtpRzHQgvwg5eijAQXyoQjAroM+g6DzIaZ1wjpVR3dih0cxA=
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


