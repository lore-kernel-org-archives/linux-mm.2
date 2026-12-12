Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9ECF4606A689
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=VgEXlk3Y
Received: by kanga.kvack.org (Postfix)
	id CA7D06B05CA; Sat, 12 Dec 2026 06:28:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7EC26B05D8; Sat, 12 Dec 2026 06:28:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B94996B05D9; Sat, 12 Dec 2026 06:28:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8CE9D6B05CA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:28:05 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0CA6740C97
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:28:05 +0000 (UTC)
X-FDA: 85535106930.12.4EC23F6
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	by imf26.hostedemail.com (Postfix) with ESMTP id D0EB8140006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:28:02 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=VgEXlk3Y;
	spf=pass (imf26.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074883;
	b=rbKBsqY/no+iAq5XQXGh9pgw6dMs1vuTXq83Tf+8Ic7jKzHthkChIqwJZ6Gj26f1myx1g5
	4mV2SyWXuSou15ywzl0EeyRJAG164yXR8Yw9GOC/6NVyQv3SSj1mBo2+26UelFdoe9Yhsp
	v+6FmgxvEqWuA0ewHGpHZzKwIgsJo80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QQFIv/ZoL2E7JJBBOCSYM74lUfaPh81BkWxnvE2mlYg=;
	b=1KZdTP2/1uXqgORY1RJzWLprJ6aIVyt/G9Miy0I+JVyspREKROVKQ8RYEhcTlhmwJ3yyhF
	de+mvG0+s/D1imHA/o//taY2I/xllHwRo9S6aorkgbbg9Nl06qule0iTMrOETT7NY1n6eV
	n8Mm2MrduFJ2byMrIX9PxpzBL3EFZbA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=VgEXlk3Y;
	spf=pass (imf26.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074882; x=1828610882;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QQFIv/ZoL2E7JJBBOCSYM74lUfaPh81BkWxnvE2mlYg=;
  b=VgEXlk3YdJRQ/gKQvNdI0+tJXw1FSUrFQd3QnShqLw4s6jH4Lh6j3oKK
   hZtbyoeQyM2k9BzrVQwil0a2VxxVO5F1PSR7BHDutDMGjTvS7qkAh8OEk
   DKL++BEPj4cDU6EIjTNkYquB1CwelJkAguUdrf+VNDwQAKV8snsLKUJKD
   HHGxCRJE4f1iypJPlk2vJEvp935bE9v1BhhhwUZS4CBzFLyd+Du9FwgOW
   oSR1/8vk7sI1Cw2BXEinGJ/c3oukG/ZoPM91Qh7fpFNglAHtjUZPyDkys
   iNwCnnq6WI4RXqjgp828N6DQvf9dp0wwVjtGrUnwOC3+SzbZr+r/D74ch
   w==;
X-CSE-ConnectionGUID: na2G7iBmTnmt6U/bqjJ2MA==
X-CSE-MsgGUID: rz5qYE/HQSWKiCCfHvDV5A==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36655159"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:28:01 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:21479]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 5194c375-c2c3-4732-b908-67209dd69632; Sat, 12 Dec 2026 11:28:01 +0000 (UTC)
X-Farcaster-Flow-ID: 5194c375-c2c3-4732-b908-67209dd69632
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:28:00 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:27:57 +0000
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
Subject: [PATCH v3 23/23] nitro_enclaves: Time the wait for the device to turn off by the clock
Date: Sat, 12 Dec 2026 11:14:13 +0000
Message-ID: <048b048e427f7c3885abe34ba0503ea6af7587a5.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Queue-Id: D0EB8140006
X-Rspamd-Server: rspam03
X-Stat-Signature: sh5ubaopiptskm4kahgoazt1a84jce1g
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074882-733781
X-HE-Meta: U2FsdGVkX19NeesgN9poDSnttuMqAFRa31NrfWvXj8wzFSBofcbAB/drDw22LAGabSlESeEFgcaXu6CTvDVrTrnWCzAlp0NBFa1oT9mjPiqDwWbIShZcm6F3OcOY1j0OpwbL3bRpvQBhvA/8m2jLJxa5ZLZ32500WVQNp04hG5/uRrNF9kE0GBIZoD/2z5M1Wbm3oVwuU8hM4/8jBMiOc0DZhIV3N4jhrZlS0QR1cT6gwrMDWqR7ot18H5nMLTjrhdTNE1jHyh357P3gF15++fcANx1rIasLR23/tC5TmhrVgHNuvZc8ls0Nkp/Gg+VoXEaeAJ/JQAQ2mFpoL4Vy4uvZZurF9bAJsFECW3+ZICywJ9XZDSQP3inKb0NqVKYHsvhq2ZDt8Pc/fPYIRkjLl6MZHjzTdi4GIIWfFScCaZ7/N6Ch4EViGAm1cpWIigd0nFuitTDil1WC5dqHWQoVYzV0P48z0IzIuH6dom7C2nDreHiiBa1p/wkO8+NYBpkWIbenxiXtiluz8EgDt1jpA0cM17fLpzAf7fdPG6/K4feoPZq2DohNwdqKCQPw+a9BqzGPVn7rpQIO/tc67c2oz6TUrqzvvRWvDqkZvr+SgDn78tOW+XFT+fC23lsSvmLJUJreJnI47a7Btqh7K8WiKmH4oJ9DWE87LCprzyP4VWszexVBaxEoDCfS18q+iN92mDaL63egWg7Fv/HnQjIj7B6u6nYNUC8Zx9XxWyygWzbEnnAV6bYE/B8kuLT0mvI55Ymu6WtKutwEdmWK47LQvPdM8yQp19pT22PfTmt0WIogR9dpq50AWBEHwi1JljQI+UGUwIYv0YIOY9Sl83P2ZOICiSrktBiuiZhGhm1zJOYoGNUqd/Erpp7q9XM8m6N9KbJQ9Xie6lrpCfK7sMWugUlqM7mHdEH4GMFhqCQEPvqzBYG2aUEotYKotfJCwTe4NZHe26VLbQnd3yadSSR
 mGXRWYAc
 7Oyx20iOXYmdGWuI74CDF0n1Hsur4OdYULHBY4HM05p//XtqT3jgyaYUlXZZzxgGhBcEkSbP7L9SgtUiKjs3ZilfrN9WV52kO47OY5ZtMhoBoOnTHGeOZ0AxHIuCFdzmZ1KSp7qw/Z94Xn3QqNI3I7DvgAvskICOCJYYRo4YQXcJiPAIkjwwJxMl5l45NSUmd2GYQD6pH/3PzVLYhHUPO4TkixNd9eqD2AKJIkLwiNXADLue3ffLjNxbK3g5DqH9oo2L7Lel8yQaWwuNu2YJCCIKWR3j91sEJPCc3+4Mv5KlkdY4rcUevae58ELeD3HDGWO7R8Qv4zCUAN45TSeocWHie/DF4V8+bNMgcka/lowNRDLDXvC3prX09U4ef+e6keL2OSAJBFsKmTEAF/vXhSfGjDa8SXX8agbT6IV7P5ld6nbSxDk0+oKGoI1d70TpNmTT+r+gszcSVGrJ+XDf+L/7fXI/ECzajfc/847p4B6SlNMSf89JxXkCeL5QJ+5xRnhzHlIO3JLqGNRUH8vC0MBH1Yfr1Oa/rWBnc09KzmHq60BNEW1Jq5UC19DT8WNsBnHrVyI5pfH6I4JTpSsoPbn/4mZvzGYlOz1F/XK+d3Lc2sPdNu57M4j5rEYAQKteLFu8mRtXkZo2OuTwuNORXrIZzQwYztF07vA37hz4K85v0zBRYef/HOyWobrXOcMiD4J9wRg09ON3avDCw/u4nplANIbtpeKfWo6Qqled59GrqcRMKv+/HPpspGC4HrESEpemGn4iaUdd7Xlg9zlGb2JziEQVycOgMiFuoc7TTsO/VIJmGE1GVWbi5isg6+VEm7ieyo77tlito8z/klKtaDZ94S3Ey1hBmPnpcQS08Wx0PnXGzwqwg8YvZzmL850qrt4Gmt6EhgCx38/DbJTVbHtsFM4TPCuhnLH7MwNT8Qke/9kwhFLxstb/R3MJW5D6Ii9RjP2aMuwpMCon/TOj8Wv6b+BwA
 f3xbTXIv
 LJ2pno690aVY9k2/PjXxgA==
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
index 6cb0b11e217ba..2ccc1bb1bf40e 100644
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


