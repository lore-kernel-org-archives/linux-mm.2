Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5150A606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=g1MfdfQ8
Received: by kanga.kvack.org (Postfix)
	id 763E46B05C4; Sat, 12 Dec 2026 06:19:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73BEA6B05C5; Sat, 12 Dec 2026 06:19:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62B4E6B05C6; Sat, 12 Dec 2026 06:19:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3DDEC6B05C4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:19:20 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4EBA640C84
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:19:19 +0000 (UTC)
X-FDA: 85535084838.11.BB683FB
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf01.hostedemail.com (Postfix) with ESMTP id 158DE40009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:19:16 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=g1MfdfQ8;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf01.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074357;
	b=OgxdjLW4KhIjJ5EerJdCbaT9T7OF8aOEuuyUx9dNT4uGM1Igu2EFoP8vLXifLhuMHbMg//
	wlQDGtvbSZOJL4MJI1Q+amAwrjXWhIMc/Ze7AgXdAQWinxgZpeOKQZ9L5ZV2XZ7Db/qn+9
	O3WX11PZdV3Kg5cAb56L5pb+vNlkGrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MLiQeMtNGglvuGuskyJF9mShMCi5PpJ7TxJFUncLwQs=;
	b=kk+UQPjzNVFR96v7CxdAmVBaCNcJHL5FkBWdOcldRo+PPVNGqJTy+Gb36tLA+xnogMPc6F
	GBkra4Hfvu9elCzX6qNoxEI3Ykp7eeoxaaaH83cKFaKAezkRxW7bScV0TVe+qYWA41B1Oh
	Cunvb/C+YHV2eL1tuwb16rEu1M4mmvg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=g1MfdfQ8;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf01.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074357; x=1828610357;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MLiQeMtNGglvuGuskyJF9mShMCi5PpJ7TxJFUncLwQs=;
  b=g1MfdfQ8ssEgrBxrpwvQ2TNdbBE0+g98fso/6usb+gsOxBWmaU4TvcAT
   C8P67nn7fOugwsJpIg0NwHl0lOaHY0t166rIZYOo8LiOrWKUt2P6i3p1f
   Yqx+/hFPKZeLVvobZnQpFlE72fSM8c9iasdQuqpQRHkd86hk/tkXbRlRB
   QQTX63HwYsOO5aYO7mM5kTIbprqlPPUFSkCtjoRyDMQ5zxlD2E0aBYS1J
   Z58p6yqin1l5JAqCBo8Og90++rvxDM06+QE0KqmNfYSaSVDoq8bJouUoN
   tp0+/u1WaZiK81e8xXE9y1xWQ8qZnVxbyieJS1/VFNVoZvXzJ3PQfLk44
   g==;
X-CSE-ConnectionGUID: xG0dnMVMTDKPvgB39e1wrA==
X-CSE-MsgGUID: +gG0/7OSTbeB2ZRz4m0v3g==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36465447"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:19:15 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:15166]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.61.172:2525] with esmtp (Farcaster)
 id 0454bf43-27ef-469f-b0a8-aee0a3166105; Sat, 12 Dec 2026 11:19:15 +0000 (UTC)
X-Farcaster-Flow-ID: 0454bf43-27ef-469f-b0a8-aee0a3166105
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:19:15 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:19:11 +0000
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
Subject: [PATCH v3 08/23] nitro_enclaves: Set up the device state before requesting its interrupts
Date: Sat, 12 Dec 2026 11:13:58 +0000
Message-ID: <a71f61bb8d40e987a0938fb42219a477993cebb8.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: 158DE40009
X-Stat-Signature: kn41fx7kgqsphpndf6eiroasdn5b7wu9
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797074356-761172
X-HE-Meta: U2FsdGVkX1/sPPza1pjf5dtVKE1IEP00Ryam+gJ2BC38ruOacwsUGvLbMbvXkjltiQaRhiXTTRaP2VFcZYCeGJ4ZUUGCgiXa/nc/m623e1Jk7dYihmq7RERymcJQvbdrM62Dlb8BZa/8zdFk3+Gv5+VLFZ73rTlO55TimWKx93E8N4A4PtDfjF+EDvnUBIQ/RePasSLcF4LCSeQN43A5LfXFuSf46UI6TF2Uy/rdhDpHdbSQ6tHlI4pV4mm7bvywu1YPePY905ObVSznADn6P4Xido+KvXppgZnn4+DgjmzfTeBm9izFJ2UuCJGtzwIlv48YVmlM4DDAyumtmUvaUYuAJLxKFDgjbzFFkJns6fjAkFZs3uM0a/h9eN/4XoOC1UQFcg3gf2Zcs5G5f67jOveAs91oEwA1BK4ID3Mi56pajc9U3/yY7AIenZitHHUHepfNGau9Gwei0r/aeQjvlLSS3eMwrHEGT0aXnjMV+OwxNLPBeivs28UAIYvqKBR/l0tT7x/It7dvfKTgAPuS81jGkITh9DIHMJ5AOvHA1TnfyT82DwtV6VBvgEszhBeW2CHgiyGDRDltLRiYNYKHNrOoFu3v4ZzqrJ+8wZ9nSDe9Y6uyTGgzunnkXK6n9RWfOhHp+Pk4yB/KQW2pcsFw6sYqgirSEfioWtbLWJ8q/YwWbOOfBiN0/JxvmRTZeR8VEFWjHqXt1l9hk7FvyzGE5W8g+9IN9d2K82iKhtoD86QQZ56vOYPTy/9Tr+uPTg55CxATNerdQEo6e3EbPIU/ORfkuRmrkq27S0u/P3PTlGWPLSIq0u4L3xC505rO2WKHqJZvQYUYNH92uG6+yNsfo0GGeosrnhPXqFQWQEqImaSVNNg0SoK18vLYWfID7lu3fYtvn1asBe9Uun3iMIWxbA9mSwgKC0Nc099YfpmhGZHBOElcGsXqE24/nucZ6FLrd/AgL0lEU1Gtf8SnZyA
 XHqHX9nI
 ldgVGk5r/Tbaj+cLf/CwtoPpsYBJvN3g3G7vcogf6IONMkJv1q2TGoseoeC9UZYpCCgXVxUpyGioPz8NiYoq39eeX1NhvJ5rvCbAePQdzLOcb6AwtEMkR9ifF/V2FFDPSsrQmxa/IGKqQMKXyWAp2QbzQ8KqA0ed652qq1JWrDqrMVpMrMp/6u7Jw/sfkn5Q7JNaWXAoniqvUZefCGAxTeXqhMLIB2xnhzziaI9PujX/PiTwv9T+GWTADdI1EliFxxuot2pTbw9qR4NweHBEirOnCjbxgPrfLx/5a0OcwJ0pNdMJkQtUl3m8gVdkUbsmKZ6v6bPXYTm9Py+fMrzhnUbWjeERAAca+H+FdLX0a1GItkFmwVbAWqGrmWrVoE4B9KL9OeHk5fIceQP7gQbe0If8KnwkACQU7HEsrI+j4zsHfn+VtSfaIIH80CETka9xMsDappy0qXDMX7iOsMBgpY14Pb8Zwl1wOEX/EqeqdzqTGpvsXNERFIxPdSGZHPCujhJ0uzP6ij8CRY8BLaOWUOdig4eB4OmpKFBQR1krNvx03TSrCztcuVcyiVzm5SZDO6kaAix3T7+iwvAs/Uq8V/8A9FtYUo8X4DIJM0sW4Nkmy4d5esrWf0EUKNkVSXTZRgXGMkzF4Te45G0li5+aNdXuP+GGtTfXNvEFsTDdpp1ygo/0/977XSelhsRs07cViFfeOHsMbuY/8SfzG8O4cCAGXWF8fL/Om+xnWbWYRd5EnmiGCbutK0NlorDDUnagnQjHVvlZ+XWHbUciajOjN2B72tZNlxewbbg45Z/GHjtfr2oqDffnUmN42iKPabfNIva8jm8eFCAbAvgQiRALNn0d9t4X9CIWSW4MUjI0aPCYvXIqAFthNc1sdTncwrcUpVDzlMVtsBdPH5bS9NSaPKxM+6aZoYWnBrB2+QPoWpFHyovK3jlYEfGwxqM5uWd8wbM8cIMz4rYdGlmY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A nitro_enclaves device left enabled by a previous kernel, for example
before a kdump capture kernel binds it, may raise an interrupt as soon
as the driver requests its MSI-X vectors. ne_pci_probe() requests them
before it initialises the reply wait queue, the enclave list and the
mutexes the handlers use, so such an interrupt oopses the kernel while
it binds the device.

Initialise those fields ahead of ne_setup_msix(). ne_devs.ne_pci_dev
stays beside misc_register(), because setting it publishes the device to
the ioctl paths.

Fixes: ad2b6980d0d3 ("nitro_enclaves: Handle PCI device command requests")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Add the Fixes: tag and Cc: stable (Sashiko)

 drivers/virt/nitro_enclaves/ne_pci_dev.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index af70c9140dfe6..b1ae8a4fdd83c 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -620,6 +620,13 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	pci_set_drvdata(pdev, ne_pci_dev);
 
+	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
+	init_waitqueue_head(&ne_pci_dev->cmd_reply_wait_q);
+	INIT_LIST_HEAD(&ne_pci_dev->enclaves_list);
+	mutex_init(&ne_pci_dev->enclaves_list_mutex);
+	mutex_init(&ne_pci_dev->pci_dev_mutex);
+	ne_pci_dev->pdev = pdev;
+
 	rc = ne_setup_msix(pdev);
 	if (rc < 0) {
 		dev_err(&pdev->dev, "Error in pci dev msix setup [rc=%d]\n", rc);
@@ -636,13 +643,6 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto teardown_msix;
 	}
 
-	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
-	init_waitqueue_head(&ne_pci_dev->cmd_reply_wait_q);
-	INIT_LIST_HEAD(&ne_pci_dev->enclaves_list);
-	mutex_init(&ne_pci_dev->enclaves_list_mutex);
-	mutex_init(&ne_pci_dev->pci_dev_mutex);
-	ne_pci_dev->pdev = pdev;
-
 	ne_devs.ne_pci_dev = ne_pci_dev;
 
 	rc = misc_register(ne_devs.ne_misc_dev);
-- 
2.47.1


