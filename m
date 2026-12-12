Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 567C7606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=FdBZZzAc
Received: by kanga.kvack.org (Postfix)
	id 796106B05D0; Sat, 12 Dec 2026 06:24:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 748926B05D1; Sat, 12 Dec 2026 06:24:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65C966B05D2; Sat, 12 Dec 2026 06:24:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3C8726B05D0
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:24:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D0594A0CAC
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:24:34 +0000 (UTC)
X-FDA: 85535098068.19.73C1DF4
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	by imf11.hostedemail.com (Postfix) with ESMTP id AB79840009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:24:32 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=FdBZZzAc;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf11.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074673;
	b=TFZ6Eq83RaH2Fk7jfkZJy1wFFWGwwmKmf3ZAHSuhbHtpBMdU2wpf5068JOOVXQ3ej1iDKG
	fOGyzhAl5MYdhlokHkMujgcTMcnhpBPSOfIm1gSHiub479eQh99y9ww0+JS8yaREt1R5qc
	oXyORiNQQ9onBhGycqxlMaA/4tSgeno=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o1FiMVH/yzWmKE4SUFmAA8OfYADn2hmdlCDWQV07m5M=;
	b=y3vBzhPdBLLdo1lGWcZIL307d5Qfm8ALoRWrqclF0NpskrblnqMSis43JdZ1+BshOEzXE8
	k5Pp246SnGH7PqcqXWaSpB4CueGMg8fEUxBE7GC9IoX2WyMujjHAxh7cjNDRzq8oBzboP6
	X4Acv4vq2fyR/Mh+T/57Qf/mWPehvyo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=FdBZZzAc;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf11.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.245.243.92 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074672; x=1828610672;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=o1FiMVH/yzWmKE4SUFmAA8OfYADn2hmdlCDWQV07m5M=;
  b=FdBZZzAc+LFwdC6OosKJvhkDtkgB7JY/+7tfNi2MaAvFtZmP98k3SbJJ
   ETzYsJVRmUqzLmj+Kahmva9sp1cUjQPb0n7otQI8jMZLcpUinSpZWbPDG
   snSuVjcFO6l6fV07vQn2CzQdeGJdbxh6xLu8Vg/54c10DUyZXVxKxdeIF
   UnUTM+VsihtaDqKuFkGdEspbky3zCQHDv9lJHeFFM4JeXWLTwdYkvvTtS
   pUi0hwRVdJ4oDTHZEBzHvZWZzFLa7SOdKq1z5jPodR740Odg6JBgoMcJ5
   MbH6CtI48uSNc5V/u8G38tB4ZWs9o6bVlY+COfwQeAanNzYa41TKaYipn
   Q==;
X-CSE-ConnectionGUID: Le+Bb+mBSdymqBvqafNjxw==
X-CSE-MsgGUID: 9QnFn3dlQfSEI3sDQKs/Xg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36262776"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:24:31 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:18169]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id e7ac342f-0f0c-462d-add1-cbd41e6cc838; Sat, 12 Dec 2026 11:24:31 +0000 (UTC)
X-Farcaster-Flow-ID: e7ac342f-0f0c-462d-add1-cbd41e6cc838
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:24:30 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:24:27 +0000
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
Subject: [PATCH v3 17/23] nitro_enclaves: Free the CPU pool when driver registration fails
Date: Sat, 12 Dec 2026 11:14:07 +0000
Message-ID: <aca246456a921d46a5a467f8627b2b998faa5b93.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: k1hxkejtmy6sq5drojec4jmhx5d36fsy
X-Rspamd-Queue-Id: AB79840009
X-HE-Tag: 1797074672-155487
X-HE-Meta: U2FsdGVkX19gP1Ec5mO+fJZAH7Jv7uHsVz0rdymsFuZBVUzmUTI2zDKwpGdR5v8wNuUGHA5PsAiSsAdeiFGHFqazyNTIU7OY++pX/H9b+ldFrMvVoQBBcHgdrs8IzywY/0YEVhlRYBENRbJVjSM4KDQ/h84ZyabT+Tvh1OJupqzcRqSiaf50/HUVo8ENg/XUjmLJHrqesO6PtBszLdp/JpMQn7XbQhRveS1XIiUKKcRm5gXEAH0+5J+afB8ZomXralAVBSDV6qsyY8tAjkxShQ1HB+9qXh04QA1WeCrcdRfDw7nhOzOScy8Q0U6+aheg/QxsL1+yCzLCAQUf7Z07gjj+Rb1thmSsveIev+7BfzXdgh/NZDno7KItbQhvzZ3S4mtYAMFQuA6Rjxd2ka5NFkKE9T8S1rLVRkdXRSOe3xMZe/Y8Dkp140R/36xv3ebZlzsuTZE6enU8BSW9l9lCGIM2+IkbtZw8MX8M9DR3ZMpp7X+MERl3w8Jdi092UtV9wyGf50VAjEtdDhQo6HLvi77o9Z9deytv+Lm1OMXtP6qfatIR3ru6o8+VlKUR6LLQRkchbOqRVZVN7+h+s5d7/vktsMm1JRWVoExgixYQKACOJul5nBmxZLXg+1OniNwe9GdRlHSn7fn0CMKje3sSUH1jAE/ZJYdzaMY865OMRw8ZJL4P53nxljnX17IO7eO4jmj6TDbXlsV+NDwUBJnOLWOYmCKNYBppGA/TD9D69N4HXew02K2UbyTys7Wy6YtUdhmxnA++8tSx8OeNrausuQo7t389FEkjTcU1ChP9vg5FHcDfpasNlUwdV1wiQ1DkIh9AOWD8mcqPn4IO9dDaEjwDMCpxx1H0XXEWxwCAq76352vdgoP873Y/DqCg/yZO6juJLeVi4/fRN+RspErFOQFmxOgqJgy2asJ/XXRauNiPt90za1ByhHnKt7n0WjPoOh+a1k9jzaNKGrtQ4KG
 rzGLKAf7
 Y8M9FeVmvNru+D/zhlsFos3Jh2MTO0pzNjak97wejodPLhgKUwYBM9xc1T9pOxAuaXdUdaL1vjL09opQ1lxQOEinEMLqtM1qCLASX22DzLYE2fVTNE4i540rnpWKHIK/fCcL4Ve3YErCC3NVYkpVoWtIxAX82vKEnEOo+/HDBarT/toCJHA9G2Gt06R8KExVbEoEDrr98ggmPeL5uG9HS/VqbC5Mymtwpu/BxdHUFawI4V1ez+QRChFp3CZR0ZLb4pPiAubxXyZ8IGF0E7tRQtAtGnHfzAC9cX0e5eUFXv8v32Zsui6NQ0AwpSIlCF6qcHxb9ksit18mW7O8eqCp+z/RUcWBx6J+mO6psOKBxR9x17q4R60VpNb8E/ZwU+lKyNvNpg2J6am1UlDH2ZnH39rzlqZjDOJzkUqLed6LL79s/3ykJilN4lMUqJ46jgflHq7+lc66moAEhLo3sAVEsAcweI0pdnpyNy3FJfijRiCXddYH3hn0Bnobx4WDgl3QaXMDKRwiYwlWt2wD2Mb5tUMZYWX3r4duKIj58vYuqtWINx5Ul8tdRTXxiQgPN8AfApsjfNeWPeVoY3PGhl+ypvA3XXor3GMpBg8oUfETGZFbcGJUR3Gce4A73CIbhCPK/Bg3LlKYZbHEW/Sswixt/z9YEKDcFPtW2mvw3KC/rbEvR+BNsiNzz5J1GaMw/+AiMDGzDBckAInY5yvEpLn2bLWNNetC6FwRtpTOTTGC3egQGlfNwBLkBKTzWGrz79/dH5aG3NGGPOTlhmD962IEqfQs5jLHCTqQzozo+Pozg3NyT1tGpq1FQ5YGs8rYkQBYBaXnQnqPoea1CmsemQGy7v6vDwHlmugup9ivcYoiAUw8lx815+3mLfCmOaZrRmJydXAKaMSHxPiLV1Qs8yJ5/fIavApcxu9Ek6xh84r903/0o1+c9XtyyrycpGA==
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
index 79009c5b572b7..46d7e912bd7b8 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -2001,7 +2001,13 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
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


