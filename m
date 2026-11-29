Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36241606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AwoitDoP
Received: by kanga.kvack.org (Postfix)
	id 5A6D26B05BA; Sun, 29 Nov 2026 13:34:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 531546B05D3; Sun, 29 Nov 2026 13:34:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41FFA6B05D4; Sun, 29 Nov 2026 13:34:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1D84F6B05BA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:34:18 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B72E21A07E1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:34:17 +0000 (UTC)
X-FDA: 85489006554.17.05B7611
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf23.hostedemail.com (Postfix) with ESMTP id 72BB8140007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:34:15 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=AwoitDoP;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977255;
	b=ttxt4j2gzj2EqLUGVaHNS4uZekh7XijDIFlIKVjppALxsIN1gOuchDPx1iByzpWimH3nBs
	ePbLgARjIf0GyVmNWE1LS8ECYZehkztQr3YRuSObNErOJ3AIbfahDSdCYGtHLvNd/Vf8tw
	YyQGPw3VQdUNcEXDPeWxdurwppJFxec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977255;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7voYFqYcyPAT5mrYDLH0WMxsc9qWraCzww32JJ7nVlo=;
	b=Lfm7kE4FQYd/vkWYIdrZ8T1h5zKn19k3NnJ5H3yjrtfrUgCjvzO1Ao6EoY+9/PTXkkp33f
	4hm1vkbHgLgfanHvJ5LO35+evsXv+3dwV7gYuMe9vxoBgjIrGKwEiLuhPvbC0vUxk1T20l
	8zm+7n63sRfxz+Rg+YHEIcFndbp5xnU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=AwoitDoP;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977255; x=1827513255;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7voYFqYcyPAT5mrYDLH0WMxsc9qWraCzww32JJ7nVlo=;
  b=AwoitDoPB+/G1RYILebFmtojgZNM/iWOhd2bjHCWoSgwIqjyd/YzJBFm
   NWZ+HsGFs3bIAobw7lBlIkdBLlTwaegfGYHcKeDeyfzjYwLJPymlUFvZo
   ERQQq6W1TVipD1vYBbHHzNGgallgwMD1UjxiYQcy1Ipr8osEaoPWUrXe2
   K9ip1k9eWC9sZjdwoFNCRBF4xIQM6b7e3mhtt58umam49xG/3Q2yDYG+q
   L9XlnQCpnPxh1qY5Y5Hv0jUzKKNZ90DCmUGvVX12zroTIE5eLfxZD8baG
   aheFfZK0so4nykv33iMsra20DzeXtPHbwBWK6HPJIbA30WcReKfPeyEKb
   A==;
X-CSE-ConnectionGUID: HdnyDbRFQxKPk4K0Zv07OQ==
X-CSE-MsgGUID: cRtore7fQE69Cg5iVLBeCg==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35371486"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:34:14 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.111:12537]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id cdd7b329-de1c-4df8-8d2b-745b75b2ffaf; Sun, 29 Nov 2026 18:34:14 +0000 (UTC)
X-Farcaster-Flow-ID: cdd7b329-de1c-4df8-8d2b-745b75b2ffaf
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:34:13 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:34:10 +0000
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
Subject: [PATCH v2 21/23] nitro_enclaves: Let 32-bit processes use the ioctl interface
Date: Sun, 29 Nov 2026 18:21:50 +0000
Message-ID: <f93bd7c1cbd53c25f063a2632b51475319e6fac1.1795965039.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 72BB8140007
X-Stat-Signature: n3fiww3rbupn8uc7156xqd66koke5h9a
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795977255-87361
X-HE-Meta: U2FsdGVkX1+vIdGEBgVfdNECgooZTVPTgDA9IELMhgvldLBG/2y0CU3bqM0BYcTPg6rR6yWFbueaNNBH2O41ZqM1O7WwM4CAGXbHmNhYOsqYg1VYeem2euqcaDABELBGZSY2sUND1kEagmVm+Ugib0OgyuaG8HIexRxMdbAYIBw/epAH5Bp3KVIxr/YwYwQkf+smO+onKAVS1cYLBOX/DyeMXuidfUEHZyvuworcH6j7AEkeDy/z1TTJFOU2GDCgjG2Y1pVYKzf7F8Z4/C/nxl0G0BbEofEV+VFXugQQoprWXQC4YzMDYDiN3FmKaZfClddR25FoGRZW88gQDd/DiloaQpgMlhL9viyfkWnedFbr1MAegw3k9d7Ks1ox26BFMbl+Zk9Jz56h5RezWRUFt0TyUGbBYrWFyZBNGZc2LYt9Y8NYuw7ISYG9IAD5hIDRDeqnlBXquJ7cNeHqz2K+g1DeGuqeM9HAvCVEGQ9gTz94wv1XQgs+ecxUuNlNhkC9I8BQ1e/MtjFX/RiAMo04NkkUHbHnREN0IW/ArkAoqAmpfBxu6fbl2r1W2lHB0CAmd3KQOaEBoafNhH9zXzzuH7RNeW/zMRomndUxElVqZcBp7/lnT4iBWvUl3iGW2xrg8YMmzEzLxeLl533QIlIN0q0kiVzdzBeO6cF2udaYL+W40OvY5yHAuVq1ml+ULHTCnT1PHKjtATAyZvtMmuDYcIpLP6s5UZnASgNIzKRTulNw+qdbC++uCS/mTexRrKwGblKxYgbgrBl3H011LnO42R9x8vPCKdTMSShSs2CBzQzr7ih5tMYOiCpC3xBBjtGBJF4wISqOiMbgIneOjvvnh6EstwZUZTr1famH1HZ9fcwrs6Mba4dTLGRXBsmBbOOpHmNwnMzatKwS3L3+OZKZgSHT837inQb7WZ1TXkdr4pn1fiSRmcRCGGTBcdMOdr4BBQV9uP+Q3qyBJ44I6E7
 gm8ClqNu
 8Ujb38/3ltAWocFVSQG+0js2OzTq5fZvhHxzysdV3gTBv1xkHGUpJ6va6SHuxbFFRUORVKQ9m+GW9lh0Ou5HsXSV/BpszooRJEr/u6aqfy+TdC8qJjaT0OB0PL8ui4Bx9WkvIRocNX/595m4a2gbbusFC1Ew0WuDQhLf2NdTMqhC9LRbmmcHeQWpwktUl2qycXf0Y3E58LDCjzL1y221Afl3n3sWohhLtZ7AEjtbiH5gjz/bBwhqTws4L9M0mu/Cd11pNgAehmnWmsKATGZPGchcIeK/eR4WzK8NXA/b8/nCjvUGBXhYsaS1MecvHrzLMqHZp7PPgZeFsBIj6dMBdke2haff8V8S6zwptQU24lvZ3qpsLHr0Z83V41GilTMK5Z6OiAEKOCOz/7bR3Y0Cqk2kUH9KmxE3A2imcCjUIzG6pf3qJXGSlipuqKyHQ5WvHxjW5FGfguZJW3zS5gSwqPPVdwxJG9Rs5FeQJoOGvoU0JYDdyk485YsfXMx60i7QZHkB3XQcI1xfRyjBPrv5Gx47OVU9mjrq47FF6uESplfQW+0UA105WO1hjjhPloxae0gLOHymL1MEZ05NwBmJuWV0l1Q2O46icchQPgAkJ/6oPwym/NQV/l15ZwJ63OCJoY0Dk6OkEZ5g5VKbyI0D270i4PMXzp2dqB5Xe02l/YExovV+KB9GwwLE7XwoUVFFZTYkN5WwVui9e7zI9omBpUc+eavz9vKVldyswxMnAxEoySghKbsFyPOKuTpBWc9rugflzhJdh6Ek5CHhSfoTpQdAJ3CKSuXevJrisE1g1cOF+b2SYQq5fFIO6HtxgXTNESYs4G7ZSvsKxRKmat/sb4PMvvcbK8JttIXKgMt1N1JmxGcFcA+ytegyKCU2VeK3SeLW+s+3j/kyGY1qfL+UWFuIwd3vcSXXH85rmpaWG+TyfvFi6XTNR/b9ynQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 32-bit process on a 64-bit kernel gets -ENOTTY for every NE ioctl,
because neither the misc device nor an enclave fd sets .compat_ioctl.
The ioctl arguments don't require translation, so just add the default
compat_ioctl pointer to them and hence enable 32bit user space to drive
the device as well.

Fixes: 38907e124088 ("nitro_enclaves: Add logic for creating an enclave VM")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 7fc6b0bb5dbc6..51ecea0fcf9b5 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -68,6 +68,7 @@ static const struct file_operations ne_fops = {
 	.owner		= THIS_MODULE,
 	.llseek		= noop_llseek,
 	.unlocked_ioctl	= ne_ioctl,
+	.compat_ioctl	= compat_ptr_ioctl,
 };
 
 static struct miscdevice ne_misc_dev = {
@@ -1855,6 +1856,7 @@ static const struct file_operations ne_enclave_fops = {
 	.llseek		= noop_llseek,
 	.poll		= ne_enclave_poll,
 	.unlocked_ioctl	= ne_enclave_ioctl,
+	.compat_ioctl	= compat_ptr_ioctl,
 	.release	= ne_enclave_release,
 };
 
-- 
2.47.1


