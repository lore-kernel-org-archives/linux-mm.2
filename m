Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11A1C606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qG4ngN/u
Received: by kanga.kvack.org (Postfix)
	id 3B4086B05BD; Sat, 12 Dec 2026 06:16:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 364526B05BE; Sat, 12 Dec 2026 06:16:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2542C6B05BF; Sat, 12 Dec 2026 06:16:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E4F056B05BD
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:16:23 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 80F0EA8889
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:16:23 +0000 (UTC)
X-FDA: 85535077446.02.A3074E8
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	by imf12.hostedemail.com (Postfix) with ESMTP id 455744000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:16:21 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="qG4ngN/u";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf12.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074181;
	b=kCfYo0YhlfLdpy4fs8RU52wvUtH0R1cPdc65kmS7pJyhZ7PQ5OXxHh5ZZmA1vlY5KuSA0B
	IvPUm7Alb42k7xdWeKXlNG5BbVC+3AEEPCLg5yMr25AW44xmG1ptcrXqnyD8Wn3j0zozFL
	DqaQlQlSYfMHOcO3AWAeFhljsAB7MZA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074181;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s/f15TlOSe7ye3TxZrNREh6cCcaBH4jfENlzsISvsIA=;
	b=rl8RDmAMM03mT3ZXfDu61Lcdiq8p+0ORkbbIyUOAha2bJfF0bwPx4w5avAJj1FMAE9YUef
	jqfZiDl8bGOAEf+6Ew3bT1orFsXvZHvWrGNqdiAk0QuDrNJpHGgNCQN3QcNSapVToYysa6
	cl4z9KtAJIQqSKq2NPYYSsT2KAuwBfo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="qG4ngN/u";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf12.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074181; x=1828610181;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s/f15TlOSe7ye3TxZrNREh6cCcaBH4jfENlzsISvsIA=;
  b=qG4ngN/ulU50KlQlRkmNxS0ifNBqbOqjtjVdNqzvzMEcFWyptV0AR/QR
   1E4zc+mcRHEsePIibY1hqycQ2CZMNrsr5ZjYSnu/Y9t41Yx0bimEVMeRl
   tZbJYV5mjvqIxgBI/VxDs0cxRcBhmDX95tEuwiERmJvWglxBX4+IpW/yp
   CdF+4gEt0XTjCDF1Wz+t+1THSr4v2pfEJsEtvZBbwOjLJ68U4d2tRIjWS
   4GKXT6Y9nK8dUUvVQ8MEoFg8As4Vg4j9IpUwJfRJul1dkRN0BbuYaNiUU
   kIeK+rPNCwUUn7our7lxM8+0W/UpOW0KQyvf9CKYslbFzUwDDOc8TAgq8
   A==;
X-CSE-ConnectionGUID: u226aeRGQcmdOdWxfBoVlA==
X-CSE-MsgGUID: agySffA1SrO6YInA5XN8ng==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36774800"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:16:20 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:9165]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.243:2525] with esmtp (Farcaster)
 id 56fb06a2-b6be-44e8-b4a4-01206e6ce688; Sat, 12 Dec 2026 11:16:19 +0000 (UTC)
X-Farcaster-Flow-ID: 56fb06a2-b6be-44e8-b4a4-01206e6ce688
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:16:18 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:16:15 +0000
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
Subject: [PATCH v3 03/23] nitro_enclaves: Request write access to enclave memory regions
Date: Sat, 12 Dec 2026 11:13:53 +0000
Message-ID: <f7cca4463cb1f0bcbdb59e4c9928b262497b8cda.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: hahjcb8x66eheecuaa9imcuo6bf8dmib
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 455744000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797074181-21640
X-HE-Meta: U2FsdGVkX1/Rp4iDv2CkDbplIJ/wF9JSj2jCjvyaJs0EWLo6JtHLBrNI/B0Be2Q4nUw2o++bPwA9raeMPCGjFt9eQZJKeU0Hyx6O1AFVrDC7b/jIBYtH0xlNrkI3NyM/VwF3jcmElzCfG9FdfOQpVJqnRvPT2fMgAU5d5vs1DA/sAq/+FN2zWctrBlPzbn2p2YrO5h1+VOHDraaU8BiaMmIPXzt3h5/aqtpAFmB1YuWomjyuGohJiu0zXy4I+YDHW9HT0P0GQRH/OENsiycMiYxGxzc5lXcEYDgWnl7OixJsPOm/dumAu3UtvdECosFaRJDzO0pRb2LQ7g8Ae9+o4iah/6PhR2uMKSBv/3A7KjcbgRYT/qwskO/xLhrLRQOuzAiBxDg9Uo+9UkVBi9avKNKR+CtjVeEmUSaA1fCZN0rAHgWEJuUCZmu5I6/qajx+G+0FZim2Z4jUReYi8SpeH3PGQZboZx43urEZDDW2CRAHt/rUy7J3W2OEw7gTWYHsAdSTciQnFK2QpYMXuIDv9sUCMT1EQeTShHrczY64xZ2vPxlgdQMuS8i5fvcGm/yzUIyMfBiQ6wnWkPz+T2Z5ZXH6XX/sYPrLVxOGHJO3JSpcKFL4tEttdUT+Sh6OPh5hrNISPXzuz5030JTzq33lG0k/Hh9c/Nzli/ZEWnm09fTXgARLi8wlJ7cw0+t0xIGKYEIf/GaxR8/F5TWoZMxWx6G7dMDOA+1Nl8CV8LUaXa210DkV7tPZO9xJuQsbBAjKB40XpHUKKRic0a5O5fe7IL3lXPHqOiWdqLoA7Bs8J1Z9RV8AffBBxPckjcMYMpyDohqeNlWYtfNx6BqXkjA09r4gbUdW5LU67OsyZoy0YNepiJN21Ab2RVlapRGxswxROFuGk8AcXZsa964yxO7aquo/tJ6WpkMB8Owo6K2KS5S9sCUqjPEEbqyjwhkillWSQ7R3vb2PRBb3CiptAyH
 8VAjJqgz
 kjqtZcakSWxQo2XyoDz8dgvxcQZ4E8dHc1lgffPec024BuIEvzaKBD4TjrnuFUrqWp1r/GTtixrxoiR1vqKtzyAIEA1ECaksKBcN8RIE9WS4NAGLxKOQgF1qIPJj/ceK5WUdQOalXgt4H7TlUUHJhKE5uenvMBkco4/PQ49VRkIO/XoD46AE0vqVz8ATan4oFmAGFDWDG722oLFg58vhGgcPw+J+BOH3JOofJiSohgNEWTYSasai+M29c32RVN6pTN9+lBn9ZLxY5pYIIJ/wytJsLXk3+IShHnBniydbLwpp6R7sZeYvckGlzl0id96P9PJb1furDSd3I7D3RRwR22s1zfCp53SL+n3WGHCuOFdbBkRp+la7QJp0auP0kwklHR+vmdNi4Zo/+p6aHwNvlilp20S2XVXZC0g9h5oqZVQZOcJ/G+LuEm0/poFD4/2D7d0Qblc+zxOn7seE3pKz85aQ8fTGSDy7qRhQsPk6ILIuEo7WW2eqwzfd8MG9aKRV7d6issoyLeMsWsXhqXaUA53KUPOp7npEox4eLiMY2DAOrV3xV+SWCrsNopvr+AkmYUs04Yt7BAnLkEDJKi54Re7UbLAdQshgd2HE4313wx5UsBkwkPuTIy1DGR15KUih11t23+O5hKny9NREeAquG/YLgha6APO6wwbwxmcWJi52D4Db6nlO4PPGIcIkIblexjMoXXba96t9LP55Tsa+REP8utLNf3Ki2gS1kdMZYmUIzJkeC5b7UpVNfrpX0yUs9Kky5OQH9TfSM9Z52m4ZQtoBYAJW/DIqIHyk5QP5hhUVAQGbttU/fF5idyjTXC5l7ohqqJdF+CXA4EcRXFWBsUGT26HLzS+AUvmerldKuruB72ZPuB/PetJusnm7/Vc28XTbH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NE_SET_USER_MEMORY_REGION takes its page references with
get_user_pages_unlocked() and plain FOLL_GET, which only asks for read
access. The Nitro Enclaves device then writes to those pages for as long
as the enclave owns them. So we accept regions that the calling process
cannot write itself, for example a PROT_READ mapping.

Enclave memory has to be writable by the process that owns it, because
the device writes it. Pass FOLL_WRITE as well, so that
get_user_pages_unlocked() faults the pages in for writing and fails with
-EFAULT when the mapping does not allow writes.

User space can see this change: a region without write permission used
to be accepted and now fails with -EFAULT. Callers that map enclave
memory PROT_READ | PROT_WRITE, like
samples/nitro_enclaves/ne_ioctl_sample.c, are not affected.

Fixes: 7dc9d4309fdb ("nitro_enclaves: Add logic for setting an enclave memory region")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index a50dc4f737b55..bb16a35f82fc0 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -961,7 +961,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		}
 
 		gup_rc = get_user_pages_unlocked(mem_region.userspace_addr + memory_size, 1,
-						 ne_mem_region->pages + i, FOLL_GET);
+						 ne_mem_region->pages + i, FOLL_GET | FOLL_WRITE);
 
 		if (gup_rc != 1) {
 			rc = gup_rc < 0 ? gup_rc : -EFAULT;
-- 
2.47.1


