Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA5B6606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jTeC9PHO
Received: by kanga.kvack.org (Postfix)
	id C12816B05D6; Sun, 29 Nov 2026 13:35:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC32E6B05D7; Sun, 29 Nov 2026 13:35:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8C1A6B05D8; Sun, 29 Nov 2026 13:35:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 700646B05D6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:35:28 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BD76C1C4212
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:27 +0000 (UTC)
X-FDA: 85489009494.25.7B02129
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	by imf14.hostedemail.com (Postfix) with ESMTP id 912DF100006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=jTeC9PHO;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf14.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977325;
	b=mk3SOI2Pjp+yoSNc7Ym54O7Up1ooSuhgXuC2+yUXZMq9eWIoK/zO1V0rF3DaaRVaBqQd71
	IXkr+U6ChgYH/Pz6va2Dq12irLJpRIi9MQGLBPGnVfGj6bpZ6e3va84JaVeRiZb37f5xmR
	HFVHKZ/G0C9QJGJkoNOb92AE8vMxMHk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dpjNhBbOeeMIRA0yJlCg88Aml+TpmebJNWqt85PYkgM=;
	b=qWWGAYcF/B8/1JYpopqH0YY/4S48arQeEMVkAX8y6y5Y+NC1esJSy5LjXcW35gLi8zFWn5
	4KH7EDQQ7FDjA/ec2CfvpVENdIJEmP9QdG3CABEn3EX6lj9fHogo06BDtvqFgqbY5kkHsJ
	WYCxkD/0dDQlfsyr5xtUbB1d/L18x70=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=jTeC9PHO;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf14.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977325; x=1827513325;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dpjNhBbOeeMIRA0yJlCg88Aml+TpmebJNWqt85PYkgM=;
  b=jTeC9PHO2yGKN22eKmSXVLSgnvtqIXWJMAMXquhkB+u4DJsEVmzTmjwJ
   8wJeKUxzyN39ue/Dqk4h9LK01KiMJBWArnafN0x9HInv8zKUG0Nj782xr
   pXVJXv3B89F1Ex8x546W/YkoyeEPUjurYTm2i93UoBx+DW/dYfb9BJm1Y
   9/nkQ4LE0RCmNRU5w9DWWn4OGwFHxHPknxmwTQ4Y+G6CjZY7tfabYMLIg
   xAZcAmOJGN2cfjA3JAqFY4huhmL+Bk1P9UI/7UkMEZI1besz1OOSgFnKa
   6vleJRy9NkbwUSuH5Nkcg9ZgT2+mImTMfAsCYycH/0f/N00QPQcyYzDgh
   Q==;
X-CSE-ConnectionGUID: m8ZhxS0IREK2NkUqrT4GIA==
X-CSE-MsgGUID: NZ1+B8klRxWTADYEVux+pQ==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="34940370"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:35:24 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:21481]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.37.107:2525] with esmtp (Farcaster)
 id 37d03722-cac0-4b5a-baa1-861995f49e2b; Sun, 29 Nov 2026 18:35:24 +0000 (UTC)
X-Farcaster-Flow-ID: 37d03722-cac0-4b5a-baa1-861995f49e2b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:35:23 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:35:20 +0000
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
Subject: [PATCH v2 23/23] nitro_enclaves: Time the wait for the device to turn off by the clock
Date: Sun, 29 Nov 2026 18:21:52 +0000
Message-ID: <33be2afe4194ec3006c927fe46e4eaac7348a07e.1795965039.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: 5a6ajxkukhh6yqf66hgcz4jp5u1q9ak4
X-Rspamd-Queue-Id: 912DF100006
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795977325-91271
X-HE-Meta: U2FsdGVkX1/RmsvDKHvngRSGJhCvj3XNVkU3wtR5TxXPRo95OeuZ1iE4aAZzgMkc0Gl8YNuEhv1grbBd4tB3aYKym4THJZy1Y5036nWYrsfUUUXBL0ee0b1qfmrt+u2j7PJAxcNDOA2iDcZKjkLs+wm7hvOsoZrUhu9h0rD/PqgSETtizvKy9IGzwz3Og1rcr3BPIusy0brqGrgcsLIXZCLrvZoC9aCCCAEbqJQB4vEdaMhuAR15M02XWsPNFYgW2mvhrq/IzVjGSJ+pFKxQeR83nE/nptiMFv5KHICiCbnFORtaCBrhlEEswSbHJ3NDe/sz8kt4uEZ1ihPxAL9Vqv9zpBanFIKfsfZ4FdklsWOc/O0hVhbuVdzHqtGNY2LNHI4bObvuXbuKA7qhB5P0mztlHH622AMUozYzLndtx1b7KCYX3ZIKaWyyPHjgtVbBEYekiJliIAIxn9cBlVOpA6jpxKCUjDAin54jL5Zusw/husxKZB4g/r2pI8zmmCsV6cKrzB0sucMXbYuHn7cdJrlgjz+uIaU6F1jICvJUgetDxbEnbOC8m94aGqeUsOdBDX0E34FQPj+6cORpCoS0DwmOtC34voAOtYIlDK8KBED0NkLD6yFlQrtXAoIIqn5aI5RhO7nRR+J7vwE4vwfq/8SHzhCHhjYZ59Ch51beSLFPQe7Svfczf4OrezKfStkydRTh3pNGqt6KYn3esRDXPGwmCMhhPU4hjuzNiPNGXbJVhTcER/0PDRLuaiCMJl0FkYutr6J91qtP1uHEf4CStc7PgLD5SSyFMQ8UEJJcXhiR2ihl/FB8g/GsKqhl5inKTg45gBFQdCDyGsWBwwOThqnNkokGWAPqQAKKajiDx77GYUAZv1F4gnuQ+SRXusPilzrvDi4m4oayqEnH1cyflVfZAbCDv8TGmZar9Ndfc1wYkICJR6dqCPs6ZWBapnBkkVGuhF3g5NBcMJjQion
 q8dPzIYT
 40flo2hy5XKftiTRhjL7gRbMEfUpHiSVH3bqyQIuuKqjzwaXy89UJ6azLH0p0WDDD3WsMXoTe4hmRIxOcqOOtU0td2eV2otVEoC20/7Wis1xhP61EUPfiQp4M7HC9M5hnVVdGRkvWZCmeXYcfsEMTFO3cafk3/2Ym8EXSt+imCEEgpSfbmW4f4fcsyio7CxDamOrKkSe+W9DbtHqeYIyILxgxWKqok4sEP3EuIWNeYFHeEl4B4+4GigeVeH1DhsnxQW+RPAd8ZPPinMEF5kUAM9nbZSuhjng2wIqdHkMIeHaY/vNFWj5m373oVT7e1PoerPHFo/VMTxHmbjFnJPwf1CH10ykfSSJQVj8s3WXNiZY9oTza1GPtl7QOpMHiovW/fQHYRuZLtlo3cipxyBnZyR1wdX4IToQWwbZMW7jflFJ9euQznZkl0CAaIOjqeL4Wrw6AxbZAAhTnorbPfp4DHnn+H8rOc7nl7aXGxYoWxa9DHluc5hTAQ9zou0DF38B142AU55o4XzWH8GkAzAQgv0j6VETF37ARU01XSyOwLO1deHoU1+Ft361PytiOASX1qx61kX+5xTi2bm6k7UUACDmE4y1VE+/6hWNJb3Qk1aeo6ZBbEfgJgcTm/g3idgD2FJ2BL0+rojg7kcZ/W7zhPtxl4f9ekNLwDNqoYZHwMxWSUUgFSAZ6Zg+4mPzWR58wtx5i1kEa1TMqvgd+nRfiegU/ifthqqY4Ooa9xG+qEewTjtlFPwVYA4FnU/7YVHp0G58Z5K/FRSJ8PMnsw/4xN6y6a+Ob2RmcFWSe2A1DtQWUoWRq0o14unAo0LdEGseu9fUSQOjiiCprxKr7hBGzE6Yvq+LVeQgANpq5TcDpt6cSuc+ie3z6w7eyNR1lBYoXJ9UZZ39dYkLonmbvCTQWxtOSHvoV09qJnubiF0z6QYPP4Ayy4aTGUnPregHVqs4VdZoCYydRtSA5Tg3Kw2Xl4NCAWVE8
 H/JUS39R
 hMImdpI4p5ytn30Bzb5g9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unbind, shutdown and the next probe give the nitro_enclaves device
NE_DEFAULT_TIMEOUT_MSECS, 120 s, to turn off. The device turns off only
once it has stopped every enclave and scrubbed its memory, which can
take as long as a single ENCLAVE_STOP. ne_pci_dev_disable() also counts
the wait in 10 ms steps of msleep_interruptible(). At HZ=100 each step
sleeps two jiffies, so the wait takes 240 s, and with a signal pending
it does not sleep at all.

Allow the device NE_FREE_TIMEOUT_MSECS, 10 minutes, as for ENCLAVE_STOP,
and poll the register with readx_poll_timeout(), which keeps a ktime
deadline.

Kiro, an AI coding assistant, found this while timing an unbind on
hardware.

Fixes: 89308c11ae3b ("nitro_enclaves: Init PCI device driver")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index cd8e934e968c3..edc72d4f623e5 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -9,6 +9,7 @@
 
 #include <linux/delay.h>
 #include <linux/device.h>
+#include <linux/iopoll.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -550,8 +551,7 @@ static void ne_pci_dev_disable(struct pci_dev *pdev)
 {
 	u8 dev_disable_reply = 0;
 	struct ne_pci_dev *ne_pci_dev = pci_get_drvdata(pdev);
-	const unsigned int sleep_time = 10; /* 10 ms */
-	unsigned int sleep_time_count = 0;
+	int rc;
 
 	iowrite8(NE_ENABLE_OFF, ne_pci_dev->iomem_base + NE_ENABLE);
 
@@ -560,17 +560,12 @@ static void ne_pci_dev_disable(struct pci_dev *pdev)
 	 * state is not immediately set to disabled and going through a
 	 * transitory state of disabling.
 	 */
-	while (sleep_time_count < NE_DEFAULT_TIMEOUT_MSECS) {
-		dev_disable_reply = ioread8(ne_pci_dev->iomem_base + NE_ENABLE);
-		if (dev_disable_reply == NE_ENABLE_OFF)
-			return;
-
-		msleep_interruptible(sleep_time);
-		sleep_time_count += sleep_time;
-	}
-
-	dev_disable_reply = ioread8(ne_pci_dev->iomem_base + NE_ENABLE);
-	if (dev_disable_reply != NE_ENABLE_OFF)
+	rc = readx_poll_timeout(ioread8, ne_pci_dev->iomem_base + NE_ENABLE,
+				dev_disable_reply,
+				dev_disable_reply == NE_ENABLE_OFF,
+				10 * USEC_PER_MSEC,
+				NE_FREE_TIMEOUT_MSECS * USEC_PER_MSEC);
+	if (rc < 0)
 		dev_err(&pdev->dev, "Error in pci dev disable cmd\n");
 }
 
-- 
2.47.1


