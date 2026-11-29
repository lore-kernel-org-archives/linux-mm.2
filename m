Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEB58606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rdpDs+s9
Received: by kanga.kvack.org (Postfix)
	id 0DB576B05BD; Sun, 29 Nov 2026 13:26:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B2E96B05BF; Sun, 29 Nov 2026 13:26:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F12446B05BD; Sun, 29 Nov 2026 13:26:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CA7056B05BD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:26:42 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5B0DD160895
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:26:42 +0000 (UTC)
X-FDA: 85488987444.24.FF33A5C
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2DB09C0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:26:39 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rdpDs+s9;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf22.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976800;
	b=ERRP5zH+Gm4Uyg/WHKFI/J/GOEqdtDa/Su3xkZMYznZ0DZC79jaXPNl6mW9dkJfXt5IWtu
	GQ9YGwZGIHkvYkhMwFsD3D+owym7tlbWUjQHfcAp2aMjYGaWq6GeZm4jqqPyugGb57zYJU
	b8FbysT3vNs545h5jpjFQV9GrXtlK1c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7o+or8w+7dGdRlf2BK3Xkfbb0vwtYl/vdJSVwVE8snw=;
	b=Ep4EdgxkatLM49zsiQ/6axrCrDVop6LuqK867mU264jjoGd0tfyTMsuZXkGWLQtUDX8FVR
	JMh0MIYVSygKoYBEXQJcnbjn0lHdIRSxGLJooEIxsFISV3S6PRnBdrXfV53Z6P9JO9/AlM
	l7U/FWklNOdF9D50SO2vxEJaPF24gzg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=rdpDs+s9;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf22.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976800; x=1827512800;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7o+or8w+7dGdRlf2BK3Xkfbb0vwtYl/vdJSVwVE8snw=;
  b=rdpDs+s9GYM1uFb3VXKuKLnFxQM8kxjxxfdyqFbgAc1Hj70/PJDOoJNG
   Br/EHe8EQDRODVK2Wa+dpzP7aej73jXTrh1Fbhg4R6vE7e3byX5ZvII65
   zfGvZkxBSbyUTeevXjCVGrXj6UBejVMBFQXLFbDmFdZUC7wT2cgKG8HBE
   96stAmfrQqhZKbwPAcqmYcEpfESNTpxMw6VfInJFbmxurU4LqOaUhzfJn
   5NKUFaPqTDU5qnpPo+ldKW8QCamuGbPJlprGbZZ1QpbuAFABOB04Q7a2p
   8QhQDRQ5/9VJ3eQcuTW66UztnQvHCd9fKJHBrbrI1RBctRAwCxg0xGPMw
   w==;
X-CSE-ConnectionGUID: HkD/Hy77QgeDZ50MsnsWpw==
X-CSE-MsgGUID: g3DVQ4A1SW2DZGlMWKVtaw==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35472699"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:26:39 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:17042]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.230:2525] with esmtp (Farcaster)
 id 5ddf7b3e-c9fb-42a2-8c77-8015bf86282e; Sun, 29 Nov 2026 18:26:38 +0000 (UTC)
X-Farcaster-Flow-ID: 5ddf7b3e-c9fb-42a2-8c77-8015bf86282e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:26:38 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:26:35 +0000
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
Subject: [PATCH v2 08/23] nitro_enclaves: Set up the device state before requesting its interrupts
Date: Sun, 29 Nov 2026 18:21:37 +0000
Message-ID: <6996fdeee2f5acda5c1a07f1d97cc83af9b6f0a3.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: 2DB09C0009
X-Stat-Signature: 9chwwfejcjwh9obppsboqfaz3yqr1q56
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795976799-556228
X-HE-Meta: U2FsdGVkX1/mK7vewbNLimNm+rJOcmleP52XlUJcYBXCN1TwU9les+2UVy6zAg87BLc+Gg9XhtRu+cTdwFs1hyOkyoBEOOGapkIRjNAx4kbYzRaSb+Cn9CY8VaqJSF1DKopu/uPAvPR91wQkgHoO6esmvBnuJ0g6Q7sb7JzZY+EyWqvPgbcKqqb4czJNrBYtrxlLm4J/uuy7sHHy4Qzpl8yPvTpYKtzuzFICBoMO9rCDb1Oy5346PjUVzcI1QBQJdVWalEI+D1z7OsQgnYFjZFaV2mFw91IODgYUCj7GWjaYRPWBt8ECReu88RvyMAKCQAu3n+7egQpv6e7zyI0RfCuwH2iafkyltRdReyfeMei+wNwOK+iUobz/FCV91GQVgBugh3t4UjkVo7mYCHW0XGTw3ueMeDJAoVAZkppxB5tx/qnt0G4Zmb8kBS4sfA6Nz18jnSxadpB1a5O4sAdchjFifwzYVogVVWTXL8PMhyOdSQiFudyYpLwOYPq6UNKGbetQ0h6wWz/R8BiLsk9Q8cQizURqi2Zq1mGV2uhFEx4Zm8DaEv58Too3P5PRNQRyqE7xRoUJV0lSaF1f+a8TzYYOMIVD6phZNROihQJM6tHkTMElmZsIq/dHMFKuBdRbjKc4b24aETQ+kGYTSgiGUtb7DNIQ1gl7Xq8uN0ekIgeP/iIyy8FgpG6cgmS6q9WApYGZAuj1zq2GlLkQumOFhSq014a/+IwV1x6uKFIk/IgsHz+sGbPfBQPRTCBGjjFhhhn4+iwgZjUNjycQxmUebysp1kYodNdU1svnMXDcM3V2WVIpYYQc0mK1DCbK2eG0H2jaLnvCPwLPit+Ok9PbI+PLj/jXUSFhyUr2qC98btyLCcLMa5IFMp7HVXgrlNrebkXkEZ+Sdpv7cAZos8SadbzQT3bZ6gzl07RsUVztqbpudf2kwAt1XzOMm/oynBhQDMuUX0slc2b/IdDVPXv
 v4k6uzFx
 tSsHEf/RNBpjffOPueUO0HwQWi2yNEEMIvQLfHQ6aLF6gf2ZayaQDFbqLAPnCMicHy9MFkrxjyCUypJEPVfB6yTs+BcbLoF9d1XGnaubt7I3ZHLPgzZcHMLiQTj8l7D5nWdbaqMw3o4uafnRXZHEJXrdfYcRsAC9obF4/ai2RHmMsKv2wZa7uMGKuW2Pox7/5ZZX0JAiqthBgcsr+1QS6pVpSM+GLFKyA51zN+WDXC/0cuaCgbn29C4UqO1Q+yEKhCqAQUUYjGdqfd8P66Ggx77kQpVuHjMQdK1v++P6TPGeYSp2tK7qUxJnYbqBY18w6Ox+YriesXs8K1qbsVl8sSdO1WnSVNxJDzF2tK1NjxNMQPQCuHKLbCTFvIUw4UECtryNRhLAvHeYDW26JiSeMruMFTfQYtAwLvgR9yhhiZ6Ca5QLhIFRd+j2r420bArui3TQpniRT8ObKyY+d5tivxySXtmzETStyRKlCxqkn9e0REDrjVUsXqneZIy+zelLMgkGfedL+bcxOfLpS2YByvA6E25Z/arvnHQGULH7pBjFnyo1gNTMlYHpwcfgWYN4bQFfqNnxJ92ynXgmt4JdtfG0ZNZ2YgPCb27lfCNwNdkAej3NJWQQKU2A+hkm2HJptBnb/FxYjWArYu5k4nZWHMyXGiMciZNYEvrzRuYfKHmdKSxPsMkx9NsINwicljApzzVywHshqeEX00e0eiA/o7m6OpSqW6XiE0JzT/Qg9yeJQwnKfCxLjHHqpU6MrMKwPUYlaRV0NRK8bIPEtW47aXJgoQBSroR/ecg4kgzug0SkdEO+fLcTVXvS0WDecQzEqXwjd7BwirDQ+/ICucz+deqiRgvcQ836Ng6M7VGl1W6jVLEwkTis4FXK3QPU3NP+lx1KjaHZkgVKBaqbQP7YnrwRNdbYja9Q6s5hRTLx7nduD91ePSYPbfykjnUVkWJhOJ/km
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
index 70fda4d29891f..d2c430d10758f 100644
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


