Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B1D6606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rDi+T1Wa
Received: by kanga.kvack.org (Postfix)
	id 3A6866B05CD; Sun, 29 Nov 2026 13:32:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3579E6B05CE; Sun, 29 Nov 2026 13:32:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 246BE6B05CF; Sun, 29 Nov 2026 13:32:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EF5796B05CD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:31:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 95BD714087D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:31:58 +0000 (UTC)
X-FDA: 85489000716.09.ECA8D88
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf02.hostedemail.com (Postfix) with ESMTP id 727758000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:31:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rDi+T1Wa;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf02.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977116;
	b=dC6iq6Jr7552gHmpw/glHGUM19SgiY84p8tXfiZ28cR/dMrCSdXwkUr1GyejjWkD/Dh+b+
	8kjm4QzF1MhTgMr3yXclGWlEXii6wjh745pioDywLkbIA7VyV3ByNqw396O20dXeMgEnYT
	oKUpRFWwR/+bI30dfdcoLYVwH1Y2Zo4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m/OF5VeTGfxR5uGLT/SEZdBtCRLLSOeOqkz/1Lww750=;
	b=49Nz/2fJBJ/z6M6qWUVNJOR7w6pbiBwidLsnvC2agiqEiR1DwVc1cuWdFKdJ6jXb0ob1Uf
	E1OVDIF+R03PiYviQRjhe2/wYVdzYCXnTaKyh28Ki1XkfBtDAitsrmsLVBPncvM4ZaIPHW
	33iJvO2G0+vDJjN962OSPab/jMmdAeI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rDi+T1Wa;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf02.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977116; x=1827513116;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=m/OF5VeTGfxR5uGLT/SEZdBtCRLLSOeOqkz/1Lww750=;
  b=rDi+T1Wa21myU0LkGDiVe3UdOMQN4rXAMxxRmAjj1mZHuN5IN5lnpWr/
   GAqWprVIjj9SN8bBuStUV/ik144wrPWhyW0E3J0PcEv139vObyZXpP73/
   qyryMWKgPtlrJhveaJHL1pCQH2BBiKLWVUYrwLaXk5t5N085WqDmYk2mu
   0AIeFSJ1NqXeLt2j0HG4ACfQOHsHmvkqAyh9K2so9ZcW3zC/4eU3xrVRs
   doe5RB1lmxP6GjpnB+OO2Ha10j3du5mfjOYbmg3O3yFJHnYJox67uE5K8
   vtPvUAZ0aEGYrtkC9g3NsT9aLRarGCsK2gAJngfe/Bwn7HbQ/xc1yaTc3
   w==;
X-CSE-ConnectionGUID: olUIIgHDSmC+vuIC+jMmew==
X-CSE-MsgGUID: FRSqUxmlT/O0gDJkkrObig==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35472896"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:31:54 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.178:2446]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.59.220:2525] with esmtp (Farcaster)
 id e95769bb-c67e-4f27-93ac-762b3b2fd176; Sun, 29 Nov 2026 18:31:54 +0000 (UTC)
X-Farcaster-Flow-ID: e95769bb-c67e-4f27-93ac-762b3b2fd176
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:31:54 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:31:50 +0000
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
Subject: [PATCH v2 17/23] nitro_enclaves: Free the CPU pool when driver registration fails
Date: Sun, 29 Nov 2026 18:21:46 +0000
Message-ID: <ce662dc6bc6f4733055113edf65f11f48e2316c9.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: 727758000A
X-Stat-Signature: zbr9unaenfskraqz3ep75xd9rzqfs73z
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795977116-192850
X-HE-Meta: U2FsdGVkX1/Vn4dXGO5IinismKiKp8LjTiMnp9nJsf1Iv6N5IaoQNxQvaoMi7AMZA61r4hTWhgf0O0NBRf1G0KHDaNECJ/aNMAWPvQsjVq2lBKY+10xCeBBZjL9Qqu/YpPKp5JzxcswYaIMqpzrfPNKHqIGDsA8Py/zIEz6p/wOS4B6aKUQUyYfMxdpYpstgnE+3F1Y7Xjp8vr0352WJOr6XatnyZKLOFbLmt5jhKhU36dt1zzbgvnxxbv6PPghBJmwR3HXeGRzkgK8bWzU6mqvfDag1PSF626+lr94Vyiu5QGml2XTcjA2ZJWCj4oBV5t+S54rU2ihZQJ6GCheqfAZnnY/zpiDOQS3FDx+HGOq2Z8ti6Rhe32WQDXV/jIFzHRpaYtZHIYk9jqbncDqZbX/Eg8dyPpVUfrNVXV+GMclU5wsAANBsdu5wTB9+xK2QGyIngc+s7Pz3AfHFjxaWG5wXh39EnEZTcAAXo911FgRZqIBw/nSYVj83MW4BJ5Y9fw2VFQzLJ4txDupI6R/MhM5Y+tZ7saVshBjtJqftpHSIl7pVbbItT1eN1fgXwIqWWXgQz5CTcpnKgViwQgzSsE9zZW8/i91CQpCpTNZqNs/tHF8m/Ked7VbLq4+8QFA5xPyw0gFNp5XcviGkdojq46zKcQRE9Z+bJHxTgbp84gY0gy3iJ8vD45jKe+RM7XAI6DMfeTVYSZ4YeS7PnHhpXfPNnNSFBpgNq104U6m00Dakn4kT4u3g/1X4IX1psFZSfoBO0NsgeV8v1O3pdjOvtO+9dSUybutp85BKff3CTGmZau/yaxHGZc8FcpvpizrnvzHdsFUuB/a3FLTiQo1zq454T5HFxO8rODYxoce9tNO63w9qSwbWKF7Bl7sYRg0wovvwQ0VdKrocm36bJ5B+pIgvp2O7mXzDxtsjlRovlLgTM32XWKfW5NkGqxzA/nEgvtO9T2g6JdBeOh01B0u
 3vmdOwu+
 uEI4NrL6wmX230R2HVv6woAf9qAboY21HBR5liE54vkiTlrYIBIx3Em/MBT8GQIloL0oAytAfop9Y8xYthPCRFFs+WLYKW6rww/mIAouSxCdZ9pNtzSj1Tr1M3mU9C5YfcXq8x/96KmFo5PFrlaHVTJa5PCMNRkbxM/N8SnEWNLDb7o/CK1SFbYNSP6aMzdPlKDc0i/ffZBHER3z3WsU9egpuwvQMv1IHdjigbKCfmg2uHrWWXSyEWaD9UoI8xUCHzahojSiJpj57byMQvwvYaqdSjyLy7twu2j3puFEvFGUwiG57afyfuJVdWx9WwiIrakn4Fzjy71nOReRo2KHJllqE9qXUeP766c4PJWPRmxQl85dK6O+WR9M+o+E6/MUNiq3qlhTkEoJaOGsOby2YWOO2IaxrRnfJxS/TOYIjOirOsDAN0bi0HgcZoxeMm3/7p2rp7bjIFMrWi7UIVDxa1nkNy8OBSJL67jw85A5mSlp27DgrtdMG6AW7MmoGr/tBrvkZk+pNz9GaAIzlxe5QiHItrS9GTbRn6PaKz3MMkW+0ftX/Kv6M2m/z4PE5yTAsbD9cIw4U5xB0sZ3ai2npe3kf97Xd5CqQO4zqUxHId7uXV0W4zNc8kxoWKnvxFOu67U3pDS9zPz9CgTRdSs+68tbCFPKk1rDNG4F9QltVNW/WpX22HV33hEqcFwikzYnYSONbU5KlWqrba3g0fAEK9gXOQ2o7EEZ+M5BBumU/4F+R2WtETsbiXrz965/qgAyas9jFINh0ZENvL7iJEfPiLcJxonnf62vD5TMiFCXBW/O+wb14OvMhnxKj6EVNzY3he8YMNFkmZU63zh6ZzQExoUHQ1WBh9muCeDBWrhU33/RXA1eYy/lZr26BS/fAVUMDomViBvJdR2mmh76CjSLJL9HYPx6b9wEyulQaeygrKkJM1tA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the module loads with a ne_cpus= parameter, the setter builds the
CPU pool and offlines its CPUs before ne_init() runs. A
pci_register_driver() failure then unloads the module with the pool
still allocated and its CPUs offline, and only onlining them by hand
brings them back.

Tear down the pool when the driver cannot register.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 308597166b819..f5d723cebb348 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -1986,7 +1986,13 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static int __init ne_init(void)
 {
-	return pci_register_driver(&ne_pci_driver);
+	int rc;
+
+	rc = pci_register_driver(&ne_pci_driver);
+	if (rc < 0)
+		ne_teardown_cpu_pool();
+
+	return rc;
 }
 
 static void __exit ne_exit(void)
-- 
2.47.1


