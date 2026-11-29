Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 582AA606A330
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=h8z7DsI/
Received: by kanga.kvack.org (Postfix)
	id 3F2F66B05CB; Sun, 29 Nov 2026 13:31:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37C4D6B05CC; Sun, 29 Nov 2026 13:31:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26B296B05CD; Sun, 29 Nov 2026 13:31:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E63826B05CB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:31:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 054391C423F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:31:23 +0000 (UTC)
X-FDA: 85488999246.20.143AC00
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	by imf26.hostedemail.com (Postfix) with ESMTP id BE03B14000F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:31:20 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="h8z7DsI/";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf26.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977081;
	b=thzXnL4fDIFSvc2NQByn+dVEJrYO3DU9QvLXasnofAj9fJ+/Uf2lW0WgCZJ1eYvknEq/uU
	lfB9sDmEWz5j+4DEFmJjXznldTn0tkxVz7Vndrj/Ufp1OzM3d6o6FMtLL0fUkdUuOTePkF
	q1TTgdUI0sxDhGANtp+WF1f2+t21RSM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977081;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nGcqRNHRVoB1miAQvS/loVxdRBzmrhCEtr5bezjxy2o=;
	b=NBPNHJcLO5k8Dn61qyb58NM2Shas7Wn2HFLKn5SUrIpTvhrnm6Egsu4Q1BNlnpfsfcOGc1
	Xsh1aiS+KXcvM8Zn8MgS2Wuc9ksqdaWLv8OqFyVwiVpCcYI1czaNI3LjI9PCiNwKXbTlh1
	3OIfJ2wvEleX7OaayKkHfCokxPqSfMY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="h8z7DsI/";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf26.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977080; x=1827513080;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nGcqRNHRVoB1miAQvS/loVxdRBzmrhCEtr5bezjxy2o=;
  b=h8z7DsI/FGVm06+8BxGiEl0OOOr/UhZLLds1jig9JTjhlPhlLoWgYEt9
   HT+NaiY2+J6X2SwK4R8BlU8sgAhpHcBHJzvqSRQi7qx8OUNdvwSIrEKgn
   cB7GOX01NdMM3ppWNy1RSnXRCKemkdlfxqt1Ohh8X7psVTHe075XRyzzJ
   WhB98mB41nScQ3n/RKa0iTmHK2QvBvCVmBL7v6V3tN8Cp4bUBj+VW2ppW
   gEwwwPhjzJUyWqVKp5jee7AmMb5QsOagUMiYg+l7tYkpVQqehIjVqTmaZ
   1EsEJJFHy5M4BlAv4Sja6FlPLpb/9+bOpL7IpDkvplbEykHBcKyrZdVuR
   Q==;
X-CSE-ConnectionGUID: lm6vUzx2SiaopT2UPCJhrA==
X-CSE-MsgGUID: nqsfri/oSomCY0nG/tzedA==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35245790"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:31:19 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.48:18227]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id beb494c7-0e4c-427a-a4b6-24429eea2f24; Sun, 29 Nov 2026 18:31:19 +0000 (UTC)
X-Farcaster-Flow-ID: beb494c7-0e4c-427a-a4b6-24429eea2f24
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:31:19 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:31:15 +0000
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
Subject: [PATCH v2 16/23] nitro_enclaves: Initialise the CPU pool mutex statically
Date: Sun, 29 Nov 2026 18:21:45 +0000
Message-ID: <27d7d3ce0b572bb272937ce6a200cde65f414544.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: BE03B14000F
X-Stat-Signature: 5dw59ju6ixs7w5gxm68p3jjzcb7yk1ur
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795977080-248338
X-HE-Meta: U2FsdGVkX1+u1wo+8hlhxZR0tkMjIogwKYhH0JsvWc4xvWx3XA4ZtFVCeFn3P/kHcls/6KRSu5PomWfVhoxl3Taf/RO2CRTD0VgswLfELIk+S/YIWG2mLPcjfJIqmLesxlKb26sLYlGU75NE8BWg5fcjfzJ4O6mQ9BUBsUr0UkM/0j06+e7mrj/5EwQ8Mk6JHYmtJCIiZkzkGLqYpNksRJTR9eMZFVUsWZmp1bdmA18LC8D5NiO04OGdz0YCZ56H6yc8VrAi6O74BXE8m6/lVSD0VxzWMWaCk3T/8psJjY2MLAyHrjF0NAiVUe8ddGWVJ60kl29fSxi9V6r29VKoqKU8p976rY4njfncy1vbGhhfuIBTHm+xIk+/3ZipHfnU5Aw0z1HabZriHU0cJf34UbwrPUYnlXzIf78S+TnwdZZwzRh+uN0HMfKv24LLndEGNmq1zge13g3l6F1Rxh01oUeMjhbafNncwewxS+yUJs5gv9Qs/G9JL0UghtSf2KbVIdgWf7SANxSgDftRnxz6gjlxh869NMmuyBGJaA5yNY0aQjRjZY4RcH5K2ncqa1F3hJbzfnjT46j62oLJNYe+CPQtnT6fF/HnUsHEOHvAT6fzL4yceZqTq1oMMSO6rDvouqwuQ5qwsx/3/o/pVQmrlC4xm4+/SNTK+mHMdIYBzgUfStZ2exlmJH5lwJxdp1kdgSZXhN/CHStgbx3RX4m/DrHMObwiqqP6t4QOd/ogu9xMYDv1tQjq4zWjSUBPbFFNEmJBFqdjfRmx5o8x7mkQWuy1YC6mvok52dxqDC0c7KdgCRdKaTknJKBAV0qW9F7bZJCUuz3faoXKs5awpKvVoPJH9eJQC7iwkARWkfMbwQlGDstNfgWP3Hglqp/gfX3L+JmMtuznJrrkNz4Ao1irJ+Dq5cvd9KpD/cckWtX5TSgxo3/cft8PfLXbO5872E+3Oul6CgPdGv1LSKvDE8r
 JH+KtFoI
 N/nyptmVvOoV4aj3L1LSVhc3fa5FZwZ4eFANU8UZNMXf0T7jbVbDHmw03c1CgpxyXe8Ig2fMyYYa4g0WYUCEprNJXXwL8lpJErhQGwFEYe7kSSsjBwse0ykWZLsfewJCh3sHZLVjYIkhuVbQkmmyt7ARcyyno/2PGS7z3jHm5Co7m8yY3CRQ+QZb+b/9ek/zX/5zBlclFpW28aVIw+JyxcJaZ6YQjjRAGpEXHl18qkx2cxSO9TFpQXKnDgfHL6LEPCpVpmfmytIg58gl9ouXHhLnzxQELUibtIa6ZjeefEF+Mn2ea4GCqpsOsl7o51pFq2NgtNrO3VIKDVLLgy3njg+HwMxDI5+P/BhWHdcIZm16Kr5Ds14GeqqR8wBG1O8cfDhrPwyENGKswn9EQ1Eh76kDwXuGIWBgq8sgSQZOb2HxhaQrjQ/cj+NCJLY2fVCkd7e0FodHnWnYbpzLRqLIdIsGJQwwU9JXbW5fX0jdDmxrTxRMJ6V9okT5O1DfGlRRR8Wu6Dh0evaRdSsLrC46hOQKRC4wBMq0UKBfhJrgrXFYeShAoSWA14X45yTxqOxRvcT+JFDzFovwPOoZTLp0MaREWmaw19ChYXTtiwr1O3YZOxw76LbyZw8oVWHw9yVFKPcLEAa+jAmMLZxQRivZD24MPgHsendEwGIiBQmL6ZjeVvQmopkY5HAx7N4iisgKHeRYmPtNDcaEot5gPFjCXWcK7Eh7pWhQ6Ds7/sTJUEByTbtFzz5G5FKSsReMK9Yofx8gi/kZaNnE1owbnMxsSq/TGzVHAKcseBGqeC8opt/3felfkaocWPloIqWa5KwBfZxtOkkg6VyburMprMi4MEkJ7BsEyv5hWRY31aUOpzvYBLkIYLa6ZewuTU1wWFR9bEIb+Ea6hU0ZJ/HwtUizFyFl9WyePHk7NEME2mfUOBRQfI9ff2JzN7YM97Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ne_cpus setter can run before ne_init(), when the parameter is given
at boot or to modprobe, and then takes ne_cpu_pool.mutex before
mutex_init() ran on it. Initialise the mutex in its definition instead.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index f4a531e705917..308597166b819 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -125,7 +125,9 @@ struct ne_cpu_pool {
 	int		numa_node;
 };
 
-static struct ne_cpu_pool ne_cpu_pool;
+static struct ne_cpu_pool ne_cpu_pool = {
+	.mutex = __MUTEX_INITIALIZER(ne_cpu_pool.mutex),
+};
 
 /**
  * struct ne_phys_contig_mem_regions - Contiguous physical memory regions.
@@ -1984,8 +1986,6 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static int __init ne_init(void)
 {
-	mutex_init(&ne_cpu_pool.mutex);
-
 	return pci_register_driver(&ne_pci_driver);
 }
 
-- 
2.47.1


