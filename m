Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 618C3606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=T2sCVnLm
Received: by kanga.kvack.org (Postfix)
	id C02836B05C2; Sun, 29 Nov 2026 13:28:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD9F96B05C3; Sun, 29 Nov 2026 13:28:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B17D56B05C4; Sun, 29 Nov 2026 13:28:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 88DFF6B05C2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:28:28 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 034A11A0510
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:28:27 +0000 (UTC)
X-FDA: 85488991896.07.5F9DF20
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf19.hostedemail.com (Postfix) with ESMTP id B337D1A000D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:28:25 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=T2sCVnLm;
	spf=pass (imf19.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976906;
	b=ny5rpfYJ10wNVQfuNjr86ZzSs0a30YWGMzzUBoxXp1c3e6tvrF/Ge3qwIIzic1u4kJOe1I
	kw016+6+BQ+Or+AAgdlgNatRLrYzxwRkUPl1bAlgUzgm3cskm/VRHWG3d9mviDPaYW55u5
	m96ue9DvPFsb+TJ8WbSFMdU1EcP1owk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XmraEJ96UzFvDZ12Z/gnolckVuX78wIGYEFzJaIeVak=;
	b=J0JNpqielHR6BRr/UqDqQOsD4IUCp3KLt7oeUj+HkOC6x+WcoOhEoh/CiKi0e/PGus/nJa
	aF6kusZ444ONDfI1ofRMB6tly8PR9/krbUMu9jnsywheQgjSwemRt4hBe6XiaShvjvyD2K
	BySuhdPnQcYFuBAeuDjdCFkcB2vNWXQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=T2sCVnLm;
	spf=pass (imf19.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976905; x=1827512905;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XmraEJ96UzFvDZ12Z/gnolckVuX78wIGYEFzJaIeVak=;
  b=T2sCVnLmWI/1HC0AFieRzypGOSxkHi2/Q//VpsKStVFqwCsiRx8hdO1k
   kBClqbjG9VBtA5gXtpiWadCPAHXbAynwdw2oObk8Z1lXIylluJh6g/ajs
   gjHKcrC+wdWmyLF2EdBzkagjkfZt9Mf3xt4egf3SEBC5i0Ak6/Od9jiDG
   y7pHSr0oybhf3/RhvEERVNCVdoHVcOZA1W9QTcItWqt9XqwGNW3w9uWPO
   rk+qHtePiCuKhNmB45YWLMsTrEfvA8TsY/LXwNzK/EE6GRWXQSnVnv+Uo
   c2WIiSPDa2TvL2wc/j/58t2Ga5PIvdjqgS7rXXIoS9CwoHa0JK9JQtODz
   A==;
X-CSE-ConnectionGUID: Uu2TTFVoTpaObeaM9DSlcw==
X-CSE-MsgGUID: DOxXjvSHTkKwskiWJmcSdg==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35472752"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:28:24 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.111:1566]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.100:2525] with esmtp (Farcaster)
 id 9ec7271f-9cdd-4f96-9da4-f2024df9c668; Sun, 29 Nov 2026 18:28:24 +0000 (UTC)
X-Farcaster-Flow-ID: 9ec7271f-9cdd-4f96-9da4-f2024df9c668
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:28:23 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:28:20 +0000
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
Subject: [PATCH v2 11/23] nitro_enclaves: Let the region tracking arrays fall back to vmalloc
Date: Sun, 29 Nov 2026 18:21:40 +0000
Message-ID: <8bd01873bdb62e68e1193a176f58a7c1e8263f75.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B337D1A000D
X-Rspam-User:
X-Stat-Signature: xzw9cbnedd8ejf1317wxz9zgrqbo1ouu
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795976905-747597
X-HE-Meta: U2FsdGVkX1/Am2mMLx7UQCMSQqTpOvPGke90KXyiTradxuzQ7MNQlTnUXKkgI4OJ7fBeIDe8IeMH58IWdANyFF2qo1hErtXwf0ILb/Qo40S4tBNDhGC1GJO9tzXDVaySRKmSIa4PqpofW51s9Bba/5O/pQ95Upat6xEWOVx0Ty5pULnm0uwEzQMdKAjMU090quNpwJq+ayqR6G4Kf0GvM+bzZQIxbgW0geUN9/iYLF75ezmjo2D9Aghhmv3ZupeNPJ0W4FaZ4nVlc8E//LzQcMg7pOOErBDpQ8zbIqJiSRaoNj6v/WvZnQvr+HivkaSquCTuyPjPcNI8kvBOErEJEP8Yqw2A4irM5fX2BwR909S542auL4Nokg2pP0M/mRWTiSyYcdD9CtKfjrppqRvhM5/R1kBTtzyLkc9kJrpAbXk+ZeFFzdwFdfaSGbIg+c77uKGTB1v/1BW6Pzim0GAq4ht88mSOzs6yFHvsPYdJ7ARaya4I0nnn1YXE288y2uhDSOouP9+L5XmeKnJ5RRKhl4ZaA3Q/pEiAq/BUoo+OLa7rqW7HQasXg4Dm2q9D/P3T7q10E2cK/+k8D684YSYIbrw/ubRSyApeF3ElGbURLPrLnSV6jG1Ct9ufTOkRgAsmXrB7htHr9G7VDENQyxlGtQDvUcI9JSlCqjZ49wm6qbKTfEMC00PiAr27cMwIW+P4BShJ/FTvj+Zpubd4y279avMtoJ8yGEm6u43XC20eZQdSGLpAX6gf1NE40Xn6jIcGgVICosTUJcSa5UGC/A9+h60L4hGSrnGnhlJ6zwrKzxfIbvfPqOlgn6smlGaI16t1NbIxOlslPjj4pB2prmtOyfs/PrW5pF3wFaMDumA/tvcvbVpmkBYMH8toLUvdz6ht9551GACaMlKA2WikmKnfSnUy1DCLulU7eHBSKh6Gm0+28FQ6Y4GExegJ3WbwB5vn7Ot+sloNRRroD6rkDiU
 Y/zcMaCm
 A12HU1GCMzG1q2l5m6erfYBhMHHW0Fe2OMR2AS4J9dgTb4BewhfqvDid1gNzpV+9HozoHfnxLUJT/vInqNQaUQ2HRYgt6/UBxfPfq6iBT/4JEdBvrksNHQrhH+Y07xNzTzvjzTa7IpchfxFZmBCI4fxNDSVrIXx4OyujcwkkiES9DCfmamwEInEpZ4RZ2lcHAAZWvhb+eBIx0UDVXb59G0TlI/Fhz+Lb/fFdhg2osd2BCnwdAhY7qYqPVxftZ979bMjllKmU1u1PfeJfEki23wcDyuAo6CPBSeLUKehCs5G1etvnZzmU4NhviF9SWAHWq0BOt2JkN08KquLJCN26X5ITNZxoLXoA9GsvQr1mssJ52hWy4ZdhhzYZHqsz7K4kRuE0OdzAJgBguf/o7BHwiaPFzYlGwQb0WxlOk9aNE0LfsJYf1Qfm1KtQT9bc9GFZsliSrs/oF+pc7YYLnsCg3auMKbCuFIbenF2EEJrYzwOtVfK/osaP4tT4PIFg1lrzdrYbZTaAbgtlLZjXspLcT3mO0HnX/nFcupwXTtGOzJ0bQNp1imZygG8flZ75AJj/sD5pfUy4DIRRpFMmdUXoznKEsUdP3ia1Dh3pqGzIeD+smVl7Zf8o158fPJgrUy7oSQDagQgeqPnaBZlmd6JGvVuxe9HTw3yfE2T/XXoQetM6dKvoKOCX41uvCoqlqCumvGEvimEPe0gBlFpIAty9XzSiAt0sN7tQg/PWJvTVbWippP0mJWReRcr7HYdMv+RyOpBCiQarjLvzEuVRDXfVyKp64O55C6dy5XjHnM2W5h8Ni2UOsmZWyQxqnMtYjbZ2ZBlfPkLpWLTyY8sTFkOKNU4ZsVoR/T00SgzMLwKRIttr4ArfsWUeJaPp1Y6Je90lZ4O01NjvaQyiY0OP15MDKKPRTsuTmcE7MxTdntTL9I5Fr8elPZ7ypCT81hJM5mz8Lc0ae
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

Fixes: 7dc9d4309fdb ("nitro_enclaves: Add logic for setting an enclave memory region")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 5cf51995cf9a3..3d2817455ee25 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -986,15 +986,17 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 
 	max_nr_pages = mem_region.memory_size / NE_MIN_MEM_REGION_SIZE;
 
-	ne_mem_region->pages = kzalloc_objs(*ne_mem_region->pages, max_nr_pages);
+	ne_mem_region->pages = kvzalloc_objs(*ne_mem_region->pages, max_nr_pages,
+					     GFP_KERNEL | __GFP_NOWARN);
 	if (!ne_mem_region->pages) {
 		rc = -ENOMEM;
 
 		goto free_mem_region;
 	}
 
-	phys_contig_mem_regions.regions = kzalloc_objs(*phys_contig_mem_regions.regions,
-						       max_nr_pages);
+	phys_contig_mem_regions.regions = kvzalloc_objs(*phys_contig_mem_regions.regions,
+							max_nr_pages,
+							GFP_KERNEL | __GFP_NOWARN);
 	if (!phys_contig_mem_regions.regions) {
 		rc = -ENOMEM;
 
@@ -1084,7 +1086,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 			dev_err_ratelimited(ne_misc_dev.this_device,
 					    "Error in slot add mem [rc=%d]\n", rc);
 
-			kfree(phys_contig_mem_regions.regions);
+			kvfree(phys_contig_mem_regions.regions);
 
 			/*
 			 * Exit here without put pages as memory regions may
@@ -1097,7 +1099,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		ne_enclave->nr_mem_regions++;
 	}
 
-	kfree(phys_contig_mem_regions.regions);
+	kvfree(phys_contig_mem_regions.regions);
 
 	return 0;
 
@@ -1105,8 +1107,8 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 	for (i = 0; i < ne_mem_region->nr_pages; i++)
 		put_page(ne_mem_region->pages[i]);
 free_mem_region:
-	kfree(phys_contig_mem_regions.regions);
-	kfree(ne_mem_region->pages);
+	kvfree(phys_contig_mem_regions.regions);
+	kvfree(ne_mem_region->pages);
 	kfree(ne_mem_region);
 
 	return rc;
@@ -1496,7 +1498,7 @@ static void ne_enclave_remove_all_mem_region_entries(struct ne_enclave *ne_encla
 		for (i = 0; i < ne_mem_region->nr_pages; i++)
 			put_page(ne_mem_region->pages[i]);
 
-		kfree(ne_mem_region->pages);
+		kvfree(ne_mem_region->pages);
 
 		kfree(ne_mem_region);
 	}
-- 
2.47.1


