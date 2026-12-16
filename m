Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69AF5606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nI/s08rC
Received: by kanga.kvack.org (Postfix)
	id 3C5916B05CC; Wed, 16 Dec 2026 05:04:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3762D6B05CD; Wed, 16 Dec 2026 05:04:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 264E16B05CE; Wed, 16 Dec 2026 05:04:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C5486B05CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:04:33 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 331EC80F6F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:04:33 +0000 (UTC)
X-FDA: 85549411626.18.55FACE0
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id D66A81A0019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:04:30 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="nI/s08rC";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf19.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415471;
	b=XFslme561EPVCyMOmmK4bV3gjkOzxYcBeB6h9otZNlBisVjMDfo4C+lsPqf08yNAYM7lr0
	XHacU3LI137hi0HcjADNi5U0WciTOTPQbdGPhwGHRxqMk+Cq0hqw7KBEDFKMCNoSBDeJW0
	MYKtJ45zdUFFwkzjnoqyR5DYpdd4fhE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NxlZ3d0PBPnk05nrYhRlkiXhE+5MZd2ltaw+yg5jqDs=;
	b=jGBdwAEBgYOeRIlKV9VZerjFsJnc+Lb+FRE159XT9YuN61QC3mSMEE39aUd4jGu9pprv1g
	DuMKUNS1MVTN+fBVO+5VVixWYAgGQN6G+/q/N46ZxtaNRu+SYMP2usfWOt5PINJv7tfidy
	VaLwA0u9oMVU1ccBeX7w6VayPvuOhZE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="nI/s08rC";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf19.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415471; x=1828951471;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NxlZ3d0PBPnk05nrYhRlkiXhE+5MZd2ltaw+yg5jqDs=;
  b=nI/s08rCPoH0pFcVPR7uXHAWoMQe1tK3pnBFu3ZYXK5ZiNqSo5qfPmqA
   u09d6jO3xkTVeE5FoO45RTJIgWgwCYdDwFE66VdItc4EYDHPxgHIokDOK
   /qdSuYXMIwAtD+AZ8775JBV60A7eKW0PA9rrlunq+SzWHyjlj0JtmiNfr
   D9WQLv3Mvfe5lSigtewegWxrVKyaSQny3qiPUZSYABSGncFbMuQ2VTIb0
   BEW62fAEiSP0gE8DAEDpGAVY818cvrOyRNR+zzTNcU+WyRZMRLm2JuhB1
   Vm5dx1juag84JrA1S5UwDPJbVJlllsWtaBfWzZVvma/G1RahagtBD6uAh
   w==;
X-CSE-ConnectionGUID: CJ9fSw4iRkWBIKiqoUInCg==
X-CSE-MsgGUID: L/2pvvorRk+bWtqNeq+Yjg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36853579"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:04:27 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:30791]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 40825a97-5239-4846-8197-7dceb9cd18b1; Wed, 16 Dec 2026 10:04:27 +0000 (UTC)
X-Farcaster-Flow-ID: 40825a97-5239-4846-8197-7dceb9cd18b1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:04:26 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:04:22 +0000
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
Subject: [PATCH v2 15/40] nitro_enclaves: Document the info page in the memory pool
Date: Wed, 16 Dec 2026 09:54:51 +0000
Message-ID: <03acda925a777632b56af184e7fe197847a5ffd4.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: w7kfqe3eq3ieeafqfx7dd5hakn7g9rnr
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D66A81A0019
X-HE-Tag: 1797415470-585400
X-HE-Meta: U2FsdGVkX18mBd0AMWVAbz6wa/NcaIzYkZ5R+SanQUWJmXbMNdcvd7iIq1Xiaq2FaWG7qS39fSJrp07WckyjSGyqKp9c40c8gs19+xuYwDzl3tkiFTlTl+VW491+eKsjd87FsNzFUOMYkJYXkDKv00Kee+9u2LrSEqK5CphIwlnjWK4MLRyWW33XyOY9R7sNMFjznJSYP37sqz494LWcMHazp0hGoOLRJHP92+69wedGEJTQaBX8XKZ7Zngl521k9mt9vFwmxKahyEFaWIQDFFislv8gC9mOKpeP1auAsmspzMNHuibv5+1O9fQ4hCpwf8owtqcEyKghRVbsTT4th0Wu8d5T4hhy94QwT3K8rUaD7EgP9SuT2wRmZIGM0kGmBmMod4yyHCvF1jIibWgQ0hTAH15U8zP6SOjbk03XqfaZZxBzTyPRItZpxrifDSp2ivd7OAxzfvD4bFzmn5Wei8HSqsuzld2DkeylO4XNgDN5Aego0xdj5GxeCoX7d6cD+fyZA1I6vj+B1uhrt8pI3JGnN8t1RbfIPiQy+yThXbCky3k6CpbhBlJNv6xVq1i0iKkfRjRt+nagZXqkfaabtdWUvx+ULi6+o/Ay4Ms2uutHdejjBkdSYPyw8dVzOq2J4HJ+AA0msey/+ajYD8qSo9h90N23EFJX0b0LE8Kzn5QIr/E/YBoBnbIAJCpDYTB70esAS+hOXqiEFXSddMun0d6CT+0zuyx65+O5/rZMIT1RaQr1NIVuUR9hfW2VV+YC3pNj0jNQ/CokkNSglQHfQ7JJE8mh/otlawaGdu+UvdIWZn7P5fNhlT+eL5/KTku25EJE66r8WH/rvUfISo31fSTEuUKIqE1zFoK7DSrft4mrBwfyVrCo7laEebYY75se4N02AlJL5RhF30HUT4eAwc4GF6KS3GkLnhLql+xs96XCk4Bn0rMUNvxt1NBh4VGJ+cH0SmkyOnEIiZ16JO8
 nZr1B8gF
 oi6AP/rldGteQaRBRn8ObdS2M5+J+7H4Zna90oQOnnxhxdX37t5l20mEbc9k1SixbXsti1N9qAIrPtvQjnxWKgEM+kY7+8sjII0XxPm7yP7K3BxJaGvlebVI6Vezq7qRjPzk3rb6IQqzMyaJmR60cPveYeOHZx74liyI0CWOY0YJpxyUWHlixNqvAwSzq4hdnS2jImLB2fqn1hIHMrhdcUPpW0u/WMw6Y5VT2EyKO0Tdxlw5l6AiOYTLhSzL+3+QZ4M+tJtxejF2hsEwI+tzJZGmNZMSe2JLckeppmMrPSRaNGbBLPNP41g1NLpnIRuCdJqhGKN72mFENoizp9g1uHDcw66JMOzUd2D+Tw4DzpwNO2VNrTcLV5WrGz4mJaGYMFowDX56O7ga+uSBxH8I83NmtTVY64vUO9+7JWLwwmc5icOyKjGky3PGfKPRmJcyrRZlU21whetAkCeiHCrBYFDcwt8Lp8c/MHTeLUY4v8c87NipgewQOfrDtV5PvpxkjOX45Et12Jhi9Yp197GhPUAeFyOCQLTbX5JNPoufpx+n2KY67haSmpzXk2S/d5YJcM3vdAIR6gwAXTyCKwd/0PfNA6j18OkoNe+g2RSSGKaNowkhnzFSJSTnjBPEiaoz+jhxmRhgUFuCTqm62+Hm2ninsuHYJYArzQPyGD/D6gXLiarJEXFwVHSZwVJAGF0BfBZT9B57wcxMGig2gNzuFfIUCdArn0Ya72bvfqUSa90V+H43Tr5d088M2Fm8KhGvS2CqcsZwADxnB5Ef2WvljfqmP3UfX6SbK8BzMpHB9yagpPQBBwDR43QlqJcNXBdwL8edWNbDlwwFTJBqCnSkj9LT5eH4zQV24/MM0FWv4l6DiCEY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An info page takes one contiguous allocation from the same CMA
reservation as enclave memory, so an admin reserving the pool needs to
leave room for it. Document its size, that it is registered before it is
mapped and is read-only to user space from then on, and that it keeps
its allocation alive like a memory region does. Also say that a larger
NE_ALLOC_MEMORY request comes back in several runs where it has to.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 Documentation/virt/ne_overview.rst | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 4c4b7febaff0a..3cfc50f788433 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -150,10 +150,11 @@ node enables to name the node a reservation lands on. cma= needs neither, so
 on a host with one online node the driver's own select is the whole
 requirement.
 
-NE_ALLOC_MEMORY on the enclave file descriptor allocates 2 MiB aligned,
-physically contiguous memory from one host NUMA node's CMA area. A request
-that area cannot serve fails with -ENOMEM, so the reservation bounds what the
-enclaves on a node can take between them.
+NE_ALLOC_MEMORY on the enclave file descriptor allocates 2 MiB aligned memory
+from one host NUMA node's CMA area, in one physically contiguous run where it
+can and several where it cannot. A request that area cannot serve fails with
+-ENOMEM, so the reservation bounds what the enclaves on a node can take
+between them.
 It returns a file descriptor for the allocation. For an enclave whose cores
 all sit on one node the ioctl refuses any other node, so name the same node
 here and in NE_ADD_ANY_VCPU. An enclave built out of a pool that spans nodes
@@ -195,9 +196,22 @@ a caller reaches and not for all of it. It keeps the memory reachable from the
 parent for as long as it lives, so an allocation that is only being handed to
 an enclave stays private.
 
+An enclave can also have an info page: an allocation the NE PCI device writes,
+provided to the device by NE_SET_INFO_PAGE. It does not become the enclave's
+memory. Only the device writes it, so from NE_SET_INFO_PAGE on it is read-only
+to user space: write() on the descriptor fails and a mapping has no write
+access. The call fails while a mapping made before it exists, so a caller
+maps the page after it. It is asked for as NE_MEMORY_SHARED, since a mapping is
+the only way for the parent to read back what the device wrote. The device is
+given one address and one length for it, so it has to be one contiguous run,
+and 2 MiB is the only size that cannot come back split. Ask for 2 MiB per
+enclave that will have one, on the node its cores sit on, or on every node it
+may draw from where the pool spans nodes.
+
 NE_SET_USER_MEMORY_REGION is unchanged and still takes the address of a
 hugetlbfs region.
 
-The allocation lives until the last of its descriptor, its mappings and the
-regions given from it is gone, so neither closing the descriptor nor
-unmapping takes memory away from a running enclave.
+An allocation lives until the last of the things holding it is gone: its
+descriptor, its mappings, the regions given from it and the enclave it is the
+info page of. So neither closing the descriptor nor unmapping takes memory away
+from a running enclave.
-- 
2.47.1


