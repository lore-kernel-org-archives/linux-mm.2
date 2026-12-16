Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0A34606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=a0o+hQLT
Received: by kanga.kvack.org (Postfix)
	id EC9A56B05C1; Wed, 16 Dec 2026 05:08:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA1B56B05C8; Wed, 16 Dec 2026 05:08:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D90E46B05D2; Wed, 16 Dec 2026 05:08:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7A9F96B05C1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:08:07 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7946FC02BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:08:06 +0000 (UTC)
X-FDA: 85549420572.18.9AD03C0
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3EE36A0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:08:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=a0o+hQLT;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf15.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415684;
	b=qwUGC5WRo+MKvbek+ZfnMoFBiB9x+1dpjHBuGTtWQ0S4YYvYNQ332uZXBOI0jza8Dlm4E0
	Rn1MvAooENCk4MeigAxihSlruP1aJlA3c+TKwuEGdNW0oCX7IrdjFdJfHCgK5ec2WmmSjU
	OO/uvncS6OQQombcMqST3DWQjkgxO3Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pbZnjc0aH7SqSay+uNUOqZC70h/Fhs1yPbwPdK/7hRk=;
	b=fqN5NvL2PfhlvTPgxV6RrnBZLRfKZOX7yeJwEJlwYojkGSzJFyUOAjTzpZNRMXxNogqDHh
	c2KCCEgs08b0xAHGT8v0BlPfrPZkWfqZnT31HChGXlK3a4KFpig2543KIuAtEsH/eMv3G6
	y4J5aQunP0xnEM8vqFttFYW6nniExLU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=a0o+hQLT;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf15.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415684; x=1828951684;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=pbZnjc0aH7SqSay+uNUOqZC70h/Fhs1yPbwPdK/7hRk=;
  b=a0o+hQLT0Eo+wMQNZTKoeai3XqaYEqU8XBsnTJcD9LnZpbk0x+3DuH8I
   5fFLVwEb4s/WQQmsZGmEFimXWF61lKniWWhSbWcSYklxUyNUPB8DOBIRV
   IbWVLFlXxhoPdpJmNpnDL2falzxrAAGY87dTUXzT4xmLzk2c6WEYphF5j
   J+M0PiGLDy6TQVFo0aSalQgC2W1Pl9s2xAlUjusujJYDgyinP9MRFDXnU
   81h4ny7dI0NP8WG1+7EOl+RNXcMID/f8eOK0eaogf004khMiLfLjWYn/F
   /o9FPRBhVzByUQwgY2/gJ9hSbE/sez4hsAE3ENed8ovI8rnoSCWtzKL38
   A==;
X-CSE-ConnectionGUID: LnqDcJLIQXeSstl0vjATDA==
X-CSE-MsgGUID: np1dH5+IQ6aSVOD0Z3/88Q==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37121037"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:08:03 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:27790]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 1b2cd374-1fd0-4153-ac22-8c796945adbf; Wed, 16 Dec 2026 10:08:02 +0000 (UTC)
X-Farcaster-Flow-ID: 1b2cd374-1fd0-4153-ac22-8c796945adbf
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:08:02 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:07:58 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 21/40] nitro_enclaves: Document the slot pool
Date: Wed, 16 Dec 2026 09:54:57 +0000
Message-ID: <e633666e915d6f55a86e2be6ceef96a1f8464d99.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 878ahtyoup8h1eaj8wny1kdy5uogrw7p
X-Rspamd-Queue-Id: 3EE36A0007
X-HE-Tag: 1797415684-739268
X-HE-Meta: U2FsdGVkX18fdLURWjmyjk3b43SSJ/YVOhOdIoePwuz9BlCGdI4zdlGOLIC/kVliI9iuWaiflwjDpZox9HC+U50o0WIkHNsOjmSgzcRQ4QQ6tAonNLZdiFgDhyxp1v/gTCYtH6mIA2zt5gNV8fIaUwkL/tU7+Lh9GC2nxrory83wz20fqlWHu4M8oTVkaWCslbIIisN+q8m4WQjknln0gseQTkACXhtLV0l6Y7DpxWrLdioXfrxoMSvHJUBX2LarTV9lWfpHfRRos2/xBhTHErtCvTcT3MkdUc2HADlz8qFUX7pY/MZuTFI0cp5a2tIAnna25ANm8F6Uw2j8LsxgS+Z42AuIAkTKomrmgNA8cTUqfB6iS4RjN2TswlHusKd0CuiBKNZ5d4tkr9Haswa8uwdvyhUwEbom8v/vTc/te82rjJfohczOD3fRuF9wTU55BcuTb6kP3g5kT9xLjMn+6IWz4UabO/C7e6Ezpz/570urcbcywwgXbnz6HeRsOrT3dODUA77hbgB+Af3CIsDcd7683QHbzfWxkslL4PgpAIOeW12ikRDK5bIJlHNKj74XLWmGnywfv0/DH95xJk1zr9qNU01GLKRyfdV/mbmTfuTNjuFdBKypfp5QX/jzi8POhWMJ4QAdnQXLCAtNrpefXPIvkfcbvF3PjK9QHjpcpAWvZI4gFhAYncYg/jhcafDCoJMrB3nobxjcHU3jwW7DK/xUueU9fa0u773IQokMrPcnhY6WJVU+NoqRkL/JTLjlDsCa5dnpX7fTMUvJmotH72ybrGkevxYrntA3EK6YqbvR4uXmGlo+oNm53KDkSSS0yQqfiP4dljXxgh8zTaOhqnSjtzjdPjHVwVgxTiFg6jPNBF1uOvVioZhVhjq3hXW6fKNBDoRoabg1HmosL7WN/LIkIQ59T3Shj6l+8bn9Idr2kXikMTCM1dSyt7E7Jh7Lg5huv7jau+w+wpp4wen
 Kw+TCiVh
 94Yim86yWGZAG/n0PrLPfBn6qJXBLiRakrnJUv7qI6tAVI7sQlnsc+BIHau8SXsdAzYNUGt7yXFcjVAVpZwBmurTRsv4BKKXlTV0C1KegwfsgSTMUP5WlRPMQe//Recfuo5KtesRx75SObdwwOJsYQLuSab87smHsEo7+8BEBvFEQVlVH7QGdSRykjUnh2ACNlO1NsbuV5ZAbV7baCqijR9V/qeRoH89jnnklJeESN6+O8wlCHqg0QJ3H1c3+6QTsREHLp2YuDWh8FOSAs94DRsqFb38U0MzBuUPgSYw9vDL/OjjhnUmqSPke02kNL5VQa+2kZJi4hhuRUHK0HFm/+XsOabrxfBjiuXfOiCOMLWXJDwPQfITKcRKzGtcf93hlAmDdChMJ8BVHl6hpO4InI1226equX0PaizAZp6sab+q9AKmY+w7G4q0PnXfzpeJRB/QF+Y5ijMtdWugODV0kpi0u2HuTw+bK1IHjwnHeg30P7ihN24Erq5Av7MBP5fAjJzryZZSREnn4bK6C28+OD+2SdY/TyBm9SNzO2em/OWpRKY3VCq/ZcHJj61U5pwqGy08KK46fmSgQ3/5/PSx9eyCi6KzO7B30MWJHpaQR14meCR7PECoMOPf2JPtoCSkhEt0YvG3txItixiIHZ5ZUkeumW+TQzqFX7zD1XIKR/I9OdiGgZ57qKivS2prXp17wmB+1xu49KPYI/7Tg6tOsrbl8lNLrwI3sqUNEpG6/zp7pANnxoe861/uSnxGCSC4uky8uaRDSHyXcbTphkGiMYoabUgvbLO9Q4bp5iwGFPFLVft3pIzCfSnWwuXHGwxnJrPwgOlGTAZsyxHqesmYDN8iZQanpXRqvl9jyKrN8h1VIPLOO4VSY5Vv3YlKwXXscbhYMudBt5TPz39Gscw7g/oHgJ2avKTdUQuz6GcOK/66pv7qZwLBZoE53Tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin sizing a CMA reservation for Nitro Sandboxes needs to allow for
the memory the driver donates to the slot pool as well as for the
enclaves' own allocations. Document both halves of the pool: which
device asks for them, what probe donates, how they grow, where the
memory comes from and when it goes back.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 Documentation/virt/ne_overview.rst | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 3cfc50f788433..16d6b4a2771c7 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -215,3 +215,34 @@ An allocation lives until the last of the things holding it is gone: its
 descriptor, its mappings, the regions given from it and the enclave it is the
 info page of. So neither closing the descriptor nor unmapping takes memory away
 from a running enclave.
+
+Slot pool
+---------
+
+The device keeps a record for every enclave slot it hands out. On a device that
+holds those records in parent memory the driver donates the memory for them
+before the device can allocate a slot at all, and that device draws the memory
+an enclave runs on from parent memory too. It counts both donations in slots: a
+record pool that holds so many records, and a memory pool that backs so many
+enclaves. Neither number on its own says how many enclaves can exist, because
+each one needs a record and the memory behind it, so the answer is whichever
+pool carries fewer. Such a device reports the highest number of slots it will
+grow to, the size and alignment of one donation to the record pool, the size of
+the base donation that pool hangs off, and how many slots one donation to the
+memory pool is worth. A device that holds the records itself reports no slots
+and takes no donation.
+
+The driver reads those numbers when it probes and donates the base run the
+device asked for and one run of the granularity it reported, which is the
+record pool an enclave needs to be created at all. Both runs are asked of the
+node the probe runs on first, through the allocator an enclave allocation uses,
+so a per-node CMA reservation there covers the pool as well as the enclaves. A
+run that node cannot serve comes from any node that has memory, because a run
+in the pool is read by the device alone. Probing carries on when a donation
+fails, with a warning naming the error. The memory pool starts at the number of
+slots the device backs without a donation.
+
+The device holds every donated page until it is told to let go, so the driver
+takes the whole pool back when a probe fails after donating, when it is unbound
+and when the machine shuts down, and the pages reach the allocator only after
+that has returned. Pages the device will not give back stay with it.
-- 
2.47.1


