Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBA76606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=H1DODSd9
Received: by kanga.kvack.org (Postfix)
	id B6C096B05D5; Sat, 12 Dec 2026 06:26:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1DB06B05D7; Sat, 12 Dec 2026 06:26:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5FA56B05D5; Sat, 12 Dec 2026 06:26:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 45F756B05D5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:26:55 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D036DA0CAF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:26:54 +0000 (UTC)
X-FDA: 85535103948.27.5D91A92
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	by imf12.hostedemail.com (Postfix) with ESMTP id 98CCC40009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:26:52 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=H1DODSd9;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf12.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074812;
	b=G6u2/vTrhkSH1f4vBMSXmu0/am8GkCGawys8/VPB4uYTuhtMsKHIxO9RivrXkv4Vc9pRKW
	rGrXpSsGbdzN/i79XZQjZ5Y1xTexAAbmr/PLnGwbywQaSheuxZusPXkRCjVXAMa4C1Yc8Q
	UEvWLz2oN38aYsjRdP1QukUrrfYfuh0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074812;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xsdnqdpL+QFONkiOgpNn5t9v8LRuzMXsseSYojEalmg=;
	b=2+1D0OMagG+ByYHMU4mkvzDDWvbZspY62Sz8X1pBmfYn43Dm2lRGmSL0F1uh3VKF5pK3VY
	suiYcjupYdYous833en4KfQbnKfYWbis8RSw9pPf+4AKUfbUu26VzFwMt7EYaLiVzU+Gui
	Jx3Zppkek/+AaCmEWVzZcgcdPYPJcPg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=H1DODSd9;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf12.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074812; x=1828610812;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xsdnqdpL+QFONkiOgpNn5t9v8LRuzMXsseSYojEalmg=;
  b=H1DODSd9FbiHbb1yQXsMWhSqQtIcKtBA81EepUW+CIzJE9KOLpsf0EaX
   ExMRz9lVxAGQi7zJOYKquC02TKa5nNmU7j2fSDQ1TRGPAkPjIEcgTK/aa
   GTbVaTjWlpjNgpAgpgeWWyU5idyBcxA7i7W4aWosOoh3SkRKQTML7Br7P
   yHs/s79DXDnFNWGexns3EE748DwX2RjjSmaM/iObEKwTxCoMQSmXk/fdR
   xlyfoQ9V2LemrRm2RDDrV0lX9sZ5nvMOXHdIcl5AsvgQqB1sVs2IoBOyu
   959JaCw2GssVoVjeYdnNzvwUcS4rukZ7wUJCLUGdIebWFR6UDk9/ze0Wd
   g==;
X-CSE-ConnectionGUID: wGEsL63pSn6TyTJnljyFBQ==
X-CSE-MsgGUID: WavQRRRuRXOKP9jASAwepg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36707011"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:26:51 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26638]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 15318712-e2ac-4129-a880-1b81741530db; Sat, 12 Dec 2026 11:26:51 +0000 (UTC)
X-Farcaster-Flow-ID: 15318712-e2ac-4129-a880-1b81741530db
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:50 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:47 +0000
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
Subject: [PATCH v3 21/23] nitro_enclaves: Let 32-bit processes use the ioctl interface
Date: Sat, 12 Dec 2026 11:14:11 +0000
Message-ID: <d20a8e3acce47c1b42067ef3ae0d755a386803bc.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 98CCC40009
X-Stat-Signature: rprqqn551mneuhghxh5ssy9yozq878cp
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074812-729016
X-HE-Meta: U2FsdGVkX1+XI1ta4MzQhL/CJnW06HTYhYxqPN0g969NWjZ/LhQnQjr6KSuO9RLd7dHCpj/bLjBawkPZJXenfeiSjccpGSdaRtTwvWKcT5JE4vhBXaEcIMBWRlvXEgy5yyy/OM8NWMQJZGnnXOaLVJh83HS4jA2dzox5dxJUYVIoJFFv396dgOeRy7jwpGcpwfep11A+FBUPZC0agr6c9CFnrdtcH7ZvkxkvrtqEDFQ1CFGI8Z88UjBWxi6Ti8pDoHns2eBE/gaQEF1ANRpGdm7czNs9kR9X1t2LRJHnbU8ifXNsH3fLV0sCg3cipUuSd+OiFNb9kJpowcwXHtbL4TxigKFDFiIdmf1HscIoO4WmhiC8sC1jUgR/xjUph7Dl8HLNCMUVHr7PN0ZoqHHAsVyqCUl+7sN2Q/Ur6cGQbrioIAo/eK/BM6R4LBoYxhpZ+DiF/82XncgQaQ0fr2fuMwIl1IPTPY4U2peOa7RTz4SuMqMOD3S98av4JwTbUsIvO5S5itumnCiOzrw6LgyJkUtiVTa5P/4daAkLO6WazkA80X16UswtNK6KTbzId14Ah14sZPJqxHvYdAznvt7T8WX2geIzBdixXDoQyfTCDuYwo5z4Mc0yY3i+rWveyBmNtSvSte1uHO216d23q5TnTp7IlyZO9F+xFqY+IPSWjtcc5urDH9DjNpdU1Bs/1XBbdij0fCUjT59gkqtxLEBtzFNmqKsCm7dxIZBVhzI+CIAsilSs9sfC6iEO87u1Qa7OfuEGAKaqCG/nU/fpay0xbV6qK1DNYin+oW2ow1eCaekyAJDW4yd4qvDAqP5ZF9owmfrELpztFw3+xIrLJXuv8dgPQSepMfMzIo1iLpp4pRfxL9w+xjODgYpwfJqd+WgbfodR3sHHooadNM8mqz25hJleC34ma0TXQHDAvD7YhfFkWGt3koRhv5MSumdGtBYQmKs/fmcvfsIqUgFsN8z
 anrTaHaL
 U0YJDU65NYH25+l2TClX9tNaB9YgpMPU6xhTM+zJB4S0C0hVpz6tpWavgvvovLgAOYaPup+t2ughHtXc96ri9VVBmx7I59a7u14l/ipa6Wx/ku7GeZLusDPPsn5Gh3G/OPRs5ZuK9JqS3JlPkIYQ6Wo476+D3eXFe9Sv/hu51CHu+dlZyzt6sT5l169D0E30sHzEXhIR8nCQW+qT4jCBqyyNlrnFgPB4ULxSmO8WKOi5CpfXKBYGJb5kFG5yh8Rc1VtTE9VPXUYeXgQz4twSGOaBPUJmty7w33yQIKEkB3lfohOoFVAYIhICx8WqCEMGcaCSQ76C829xKlAcVseoD72YWGxAEGCqlXaEFvfjWyTLcnSSOf7JbD4vsx2xLAQiGpviq+RuFwjhLUFeVKeHQoZl6rg/C47w5IGxlUEVbY4XCjkNUFr+tJKW4CVrDR+ST4Mr+3HjC8uWRoZVmFnnreiltB4UrAeBeZK0PPQeV7uUYZpJOknV3MmyFHLiMDUEKuf5ByXvWBbIdYrOJk+V4AhouOJ4Nli+nezTe6vPje+zzqoXU1vooH+BBXpaUqDzF15yqpjXSFUIWn9hxGTI2sEvZOtNaHZZLERB8bHIFmpQUt+o+KunXq7EGhGwow8kW9eTNcneDoPfvShXuB0RXbNgl300HW3F1f2xkSX9lyzFCWMxTC5UpQ/Qsa8cRqruqij/P9bOoGWjIzFWnmdXuojkTsI9Ma0d3cwHP0zMQqLf+ozsoQY5nR+aCfEzQ0Ag1BgCbAh3nqgQWP4kj124O4tiZa8KrvRPxil60RVIcydSzX5GX0oysP4kqBUG3DRROThLmCLEP8b5yZ6jDO0JJJKuiPmvM7oJb/VoyrpI5QLI2Huw=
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
index cce72df61955c..36c3c2390bd51 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -68,6 +68,7 @@ static const struct file_operations ne_fops = {
 	.owner		= THIS_MODULE,
 	.llseek		= noop_llseek,
 	.unlocked_ioctl	= ne_ioctl,
+	.compat_ioctl	= compat_ptr_ioctl,
 };
 
 static struct miscdevice ne_misc_dev = {
@@ -1870,6 +1871,7 @@ static const struct file_operations ne_enclave_fops = {
 	.llseek		= noop_llseek,
 	.poll		= ne_enclave_poll,
 	.unlocked_ioctl	= ne_enclave_ioctl,
+	.compat_ioctl	= compat_ptr_ioctl,
 	.release	= ne_enclave_release,
 };
 
-- 
2.47.1


