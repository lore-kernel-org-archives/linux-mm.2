Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 354F0606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eDEfpDFW
Received: by kanga.kvack.org (Postfix)
	id A7AEB6B05BA; Sat, 12 Dec 2026 06:24:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2C176B05CD; Sat, 12 Dec 2026 06:24:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9439C6B05CE; Sat, 12 Dec 2026 06:24:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6B4F36B05BA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:24:00 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DC4C6160C20
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:23:59 +0000 (UTC)
X-FDA: 85535096598.29.B4864DA
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf27.hostedemail.com (Postfix) with ESMTP id A74D240009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:23:57 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=eDEfpDFW;
	spf=pass (imf27.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074638;
	b=LYEWiRmI24xy0n26oCGEKrmlqQUQ4pIROApJhQEMPtssByj23Wc1Bvrwu0m3YnZfODvVK9
	Mr+qavnHaI7e8IFcRcqLcUy5yhPtuIjbPRQBKgE4JmvpE1G2DvgsFFCrJ7kV90hg+pQU/q
	VwMWwXS5KAPAOOQU5JveSG0nw+Eo+V0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9CxKXKZc5u+OKvjp2H3URXuHGabiidMAd+FmtaEhNzQ=;
	b=4U6X8MpaxT7Csa22Y6s7vWHA2MAVC4WMrs+XkO6YK9J2vbk9xHsM2bLXTwxAMJok47xs/u
	Vu2Nw+178b3DS5wM1SkO1EB9+FVPllyVatXphmOV0X1MdzC+k7XtHGPxvzPynh2FbnlvZh
	poR9I7J6Oht6XfUe86ONicQ8tNH9EtE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=eDEfpDFW;
	spf=pass (imf27.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074637; x=1828610637;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9CxKXKZc5u+OKvjp2H3URXuHGabiidMAd+FmtaEhNzQ=;
  b=eDEfpDFWzzM9zRofvU2b6KQlTroqL1wRW75A9OrvYL/y62Tu7Zg8wqU3
   fTf/N887oLGEeRxWTGTgnjbOoGjR95gDgW8ataKRYzQcKpw5EO3L+srEV
   jG3It2LGd0KIdnBuqlS+dLN9Ws9B4Ibciq/Qw04NhawBmz1ZSU3rVRUDY
   9puqJa4bknJoiughd2SS8wfHJrVW9jNOK/FcOgkvf/+sup28M9Filo9x3
   TzCLqlawDoT8G0O+KWtI32K3ZjvlsvkiGwf0dcdBoTqXURxnd4OrAMCpE
   YUi5rOhDhXONQ4/4KmjaKHcgqXoHjzNckjIYSFGQaFhqMhtOmOIg3l2Sk
   g==;
X-CSE-ConnectionGUID: BkmnHjPfRyCn424PGbK6wQ==
X-CSE-MsgGUID: zYX2OLZ0TjiSJ4GbsGYmDg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36726424"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:23:56 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3392]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.165:2525] with esmtp (Farcaster)
 id e11b49e6-4a34-4241-bd7f-78f9169d694e; Sat, 12 Dec 2026 11:23:56 +0000 (UTC)
X-Farcaster-Flow-ID: e11b49e6-4a34-4241-bd7f-78f9169d694e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:55 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:52 +0000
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
Subject: [PATCH v3 16/23] nitro_enclaves: Initialise the CPU pool mutex statically
Date: Sat, 12 Dec 2026 11:14:06 +0000
Message-ID: <35fc61201bd3511cbb41e8d5ab0fe721d259b42c.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A74D240009
X-Rspam-User:
X-Stat-Signature: 4ahdjnbfzutyh76krg3ecjnwd6f5smpx
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074637-112465
X-HE-Meta: U2FsdGVkX19o+Hm0oaoIMz+AtbRn5o7QPt2x4BKO2t6W7lec3z8HRJo9b/hjxb0BzOqjKgg55Rb+DcudnBBc4SvtA4CaWoDaNzpaUkwe7l4ma8dvJdoPlxSsa/d8ouptPz6gthl+QJAzo9csiUCzLnegZpM37tjgkq8zqAJJvdnq2BLi4yGtdyDCwTu2eJYotHzyDyI14KIVDoPj8m65P9WDr7LwYgojeyolEXu2Qli/d6Wbf2Oi7K0YvFfrtFE/VvHwLaYAV3TFS0NypT3670CWaMEJyydfooIseNINzvVscwOeCVAoOfpGMqWHwTqQkixEjNUMInQ1/13FTvO5yt9c4/TI50hXIK3cvf/xiQ5EmPSIgRnRyLWpDFT5SQftr2/zXQYycWCpB6kypM0Lkvz7ph0nxtiZqHa1KerXNZIEv/UNyRg0Jqswv8jdwM+A29Q2/50rIniElWO7vrlU/oUoiVftkxTa+WcFu6PRMUbn4f4gSw0p55SibxawTwswjxI80UlEjV1Kukm3Rk6JfPKQCeoCqOPwW5rEiDW72SqB2T4p6kHOQlF2U1dhSViGFtR4qNj9ybqXW8HNHMou/WdETaUvfR18iHtX+reT6jZ7K6bMOb1XkGgmHI9QZSQeyWA/O5V9iMjDh+e0aNLGJFVF+FaSKCB1zdZvVKCk5xIWwZ1QpIXptCQwapmcRVpEOTsW0UhnHrKftQ5w2ldHdQUBGnlhz0r9vF4Rnlm6qtYshHxff+7dODpYuNnAcOw44+5HPNn9eqj3mxGEp7jWghN9Dzb2Cw2RrY9ntGo3UUikrsNEvpq9V1t2tIhkhh6WUhGiVBLDzQdTK459KYpYp2JTl6jxTaptCjxZT9FgIcZG381vTQcXxfVNS6jSYmq+HOBKLmLTmPit1iNLc2fJQHFzp4pSqAoW0nhboy6+FxqNWRXyyENMzOqfs0kCglkHm6cxG+9EQfhEnkRU60m
 g/EWBwdp
 jpiIQUAt21M01NC3it06juT4byVIuDs49EMSc0hIJr9iiiWiI8Y/mFrDuPcKWh+XdHNOgXN7t8R3/Cp5MCu0AFTOWv59SrvEwGM8HqOhmttl3augaKFQFVa6fOuqwxc+y+jXc0sSk7EWOoXrNZKqif2OamP3/fpoyQlRgXKyI+QqlEkq8XJx8SSH5g5/bEVA7D/qrZodkerKczMTw4Cg4OJjDeSqLqLPHD60WmLggrac3ZBMKYdUT/5vIJBLvp8U3mxTZUvymG6Hru7kEkKI//rdzTWjGEYqMw1jtsl2G6q0ZTBAKbxy4i6mS8XGoIbdgpnC9iLRvY+Vvz/C1ZHAPnsC7yzEupCF/g8WsuTFYpJF5N02EwihbVcxiA2tUbCHu6L6zfzHBonqmVNeKQQwqYNgxRw6IB4muqqS1Vofp1ASKD+CiPuO8SIXsRWH6NoUPjupYHZ59lamEt686+pcjSocjI2cfDY2l+9IC+e+r/B/0IHfrOqdwI5RfmT50iiyslZseMvFXjYiYDkmuye4Ked42NlVMvc+YT7u758uAW4D7dCFyOEuReCkGaFMFSwzWfmCQslRjvLPim0n9y+kIcRyJ7BtTJTqTy1nsbrtaX5MzCpZAX1pJjXuDY8kdRokxH8m1bV4BfT4yaTmgM7dn6CMuueo52SjdM8Gs+gIq4DZM9qQT080VrZ06VFt+q9quCUA2/iXYnu73d5UqPISAbKv+3Sg80RlSVqUXWKQt+T3Dn+MNMpYq+yIhvIhkjgEsZ4jmuZxBsdIAfXxBXa6mfs/3velx5xW3i7/sD3g2wfSmSkU3j1WdlSHs+LqEYndCTnACIu0W/gUuterBn9JUGLKw6bI8gY+MdGT46uy26eb5h/LI153LdOtFCvAUYlwFFlJFYQXc4pka1fLipdeeE+7h1bZdYmKdqc48uofalosza+MBJmNTqeW3og==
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
index 6a5348eca9c60..79009c5b572b7 100644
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
@@ -1999,8 +2001,6 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static int __init ne_init(void)
 {
-	mutex_init(&ne_cpu_pool.mutex);
-
 	return pci_register_driver(&ne_pci_driver);
 }
 
-- 
2.47.1


