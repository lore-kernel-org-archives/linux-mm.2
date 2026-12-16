Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0F6F606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jWhySQL9
Received: by kanga.kvack.org (Postfix)
	id 0BD316B05D0; Wed, 16 Dec 2026 05:06:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 095826B05D1; Wed, 16 Dec 2026 05:06:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EED986B05D2; Wed, 16 Dec 2026 05:06:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7598D6B05D0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:06:54 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0998DA8299
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:06:54 +0000 (UTC)
X-FDA: 85549417548.14.F7205AE
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	by imf30.hostedemail.com (Postfix) with ESMTP id C3E1980005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:06:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=jWhySQL9;
	spf=pass (imf30.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 50.112.246.219 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415612;
	b=pSX9Z3iQB562qpUZ5tLpVrIZpr16sKx+VoJlBd7peELx3Xc7pV9FBO190DyCrFPbcbf/Bc
	ye0DAgMq/2viylrQTDd4Ikkls9En7ohxnF2L4rUlzwuazsXu1QUo7lPDr+lZHQGv09l33k
	e0OrjWvdCwphyxI5M/zJEv3L1iEc8YY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415612;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=amFOsCIqaAB1bu1j4qtiBMXLGPMiUbcd6m6QKQb+Ie4=;
	b=jmhODBafknFfHjpbDo91r8fchrWgvuWe/16nqKui/I31mAzSZVccMekLOMERdjAge/QICp
	H+vlU+N/z6M0y4564gwSD7/MkcBPdR70WNIUF4vqIj84RnSgdCJt1JlWHL503KC/8CwNGW
	RDAO1s52IG1/vuoMiAaeWhRbs6mU3dg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=jWhySQL9;
	spf=pass (imf30.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 50.112.246.219 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415611; x=1828951611;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=amFOsCIqaAB1bu1j4qtiBMXLGPMiUbcd6m6QKQb+Ie4=;
  b=jWhySQL9BqqXacFS0Q2Ei4rOHrtj4p7YOO9PzIw6tkJm7esdB6Lfvnwp
   qVdiZHNFerRj9hLLROnjnbKUnoQlEkKPh3n2OJYpzI5bfaRH29V9MUJwH
   cLVczRwSoYjvTlU1/qVOXrdcPhVXgjacks0ziZ2vHJDL16llsDUaZwyDL
   2Y0tFl8SgqE40bgzPz2x0itPZzRi4x+z5NfAQwG9Dxh92bmQKFX78T5Lk
   1acQqkHxSNHhz3/vpnimKRuRMGaL7EfhUktPlptsdxMuq/0dZO90gZzpS
   F55G/f7d63LY5hYOEOy/h5q+OWVYzLOsOBgxgsS+pSlGy2RhSvg0lP9UF
   w==;
X-CSE-ConnectionGUID: 0qQo2H67QpK9nPc3ElQIzA==
X-CSE-MsgGUID: TDhJFstHRPOpfqacJDm73g==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36943781"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:06:50 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:22251]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 8da9e1f1-d25e-4e5f-ae31-01376f41cbf1; Wed, 16 Dec 2026 10:06:50 +0000 (UTC)
X-Farcaster-Flow-ID: 8da9e1f1-d25e-4e5f-ae31-01376f41cbf1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:06:50 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:06:46 +0000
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
Subject: [PATCH v2 19/40] nitro_enclaves: Add the slot pool growth commands
Date: Wed, 16 Dec 2026 09:54:55 +0000
Message-ID: <007e1a3a4930881772cc477f0779f650dfa7ce0a.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: y8nt5jgnnn4gdhhp85yusmzyqx4sen3o
X-Rspam-User:
X-Rspamd-Queue-Id: C3E1980005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797415611-302251
X-HE-Meta: U2FsdGVkX196xRI38P8Dmal91otqTPVvuEENOuz9wm4YoCOwyRbasdzwa8TwGRS08FngEcXiWYqT4ql06L4/mx+CBomidhSQRT0+ASk+c5+UBxUg+l2ZfbMUPSTc8pnir7b9znBWH8UWPyCiSv4hpa3OXJ3V+anyfl/a1QdnUf5BuKqE7T0ENw7OqfJnIS/ihELtdzrq1G9BN7ty2H0bB9wbEj0qpLQlV9uYJoUM2yuKlPkwuRTTzowPfD/iFOnoI1bhikWKhSBgHmvs478SX6BYt2zr0AsYIpORh5LLW8QbtI1xM5JBG3nOMyhxZAXwhKSQX6nV/uXT75PP0sFAz5QkKwW+eDnnEDMSD7DqYifhMdK89kFNm3c2pAWfIegl2lsPC58gUeQtAB5zCnA3lMc1SHk186MYPzViOTMCVjXMfv4/HaOp8AhPIsMv9VCMo0N5vGM/2abY4MHu2uEzyEIB9/gY1WH+0bWzHdQBQFwfMFWvv63OjRpwbJooAnhylyC6W1ptDyHobPNVI/M8ZdAU95p9eA+eHhd0oAosnNQyfw1oC591RMYflr2I6ouEIeADG3/QewoxCEir1qoSpT4EAmRUikrdDDQ1WOY9jnArqMUlgrI6LxlmAhwdpFTkxH93kkZbvmH6uFHMRgQS9ebjoclhxCsngmb7v2RLYvNyv/ghJEG/pYqMCoOJ56lGkfCclm9NcnGz8XNbwIszy23nu83Qnd9j9+VDFM5g8zb5c5SrqMCYqGRZJJEMJJPzhngcnwLZZBfxmW0I+pOU0SU2vRDJ21yP26gll3p9M4XbjWx1ZEp9GNGYOLUFgDv1L6sqgBvVC+gn4pyhPvZ9VRZs7d6DpU4ZChgA9vrJzXujB6ruROtix6EbHrHE6wEMmeTFl7TOvtXORUyEAQzuA8dGDjrdJC+ZAOVrM6ZcyLPVJoEqBJn7o9RJF7wUEwavE56n3WwGD97ynDZX60r
 C+aw/mvI
 BIT18eQ4d5ojKa/Tl8DJ+1urZYGsUPved6bRJAoEEVLVNdtyv2BugfvEM3I4wLWXINBGaV6scxufbPmjuirVTROADx/VW/QKe9N3Bha0uUxNRYwsHxH8QOS9v2XujRznUY3AjsC1m9uUALebZtw1087dew0dtO2swtt/8O5SPQ1HvCYd7NbA8ctSfmrmnDxtJmUK1Z5ZSiDrx0BB2S46eyDSXkYJkj08yDmY+voe3nvlSiUxmXiqf4cEMd3ySigke0DEmEClK+GdCWwI6EmhFjNi5AjDAoWaxtU7KTtY87zv3f6/IsA5hloCFco1RNoD75IXuo6ZZAyScjSFjtnX+l7YHqbbPt/4lVieLyp66hkpeRLrkk8z5aHNJVgbr5aRmxcKnke9A7BlliYCJsgYXkiQx5bPeL+k2ajK9B83E0JAcZN8ZmD7vTWSz8V0uBaRERN8F7r0Paw5EHPI2VZ7wv3F1EeEbBeSLdK73m8Pgv3ke9r8+8H9+DLQ9MXLSUF/hlnEC0hcJxXMcqrkRHaSALNZQFXERVNCYk7sJPBaFX46T0aiOjEDA9Vsi0atj15Osv+4SR66xJAaO+vGBJ/T8y31nvo3GhF+aitWt5KcezXW8rWnLQ7ncaDwkKSaziwMBxnxmDj53S9T97ll7v0rpbr3+AzgrzOv0uKk2D/cR+tWYJbJXVHXb2yDKOMS8jRU13WpD43+M5wOvSAAnT22fF7qqhVLfe6IpQtNS01bIedsnzNCgoMfm59X53s9nSCnFbRqkgHPch4Y1oWGg4D1fNw/Sg/ViEo47ZCVgePMf2uUwaLAV5+AgLemkLXcJ3DS0HkjNrEnQFSn2+b+/qm2v0bN6NRvgedhzN0ND6vEpMLI3qxw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to grow the slot pool at runtime, add
SLOT_POOL_MEM_DONATE and SLOT_POOL_GET_LIMITS.

The slot pool has two halves: the slot descriptors, which
SLOT_POOL_DONATE grows, and the memory the device runs slots out of,
which SLOT_POOL_MEM_DONATE grows. Its reply names the part of the
offered run that the device took. A slot needs room in both halves.
SLOT_POOL_GET_LIMITS reports both counts, along with how many slots one
memory donation adds, so that the parent knows which half to grow next.
Both replies get an arm of the reply union.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.h | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index 2b227b810d6f4..41c7ea2e4b653 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -166,6 +166,10 @@
  * @SLOT_POOL_DONATE:		Donate one page of parent memory to the slot
  *				pool.
  * @SLOT_POOL_SHUTDOWN:		Give the whole slot pool back.
+ * @SLOT_POOL_MEM_DONATE:	Donate a run of parent memory to the memory the
+ *				device runs a slot out of.
+ * @SLOT_POOL_GET_LIMITS:	Report how many slots each half of the pool has
+ *				room for.
  * @SLOT_POOL_BASE_DONATE:	Donate the base run of the slot pool.
  * @MAX_CMD:			A gatekeeper for max possible command type.
  */
@@ -187,6 +191,8 @@ enum ne_pci_dev_cmd_type {
 	SLOT_POOL_DONATE	= 16,
 	SLOT_POOL_SHUTDOWN	= 17,
 	SLOT_POOL_BASE_DONATE	= 25,
+	SLOT_POOL_MEM_DONATE	= 26,
+	SLOT_POOL_GET_LIMITS	= 27,
 	MAX_CMD,
 };
 
@@ -346,6 +352,16 @@ struct slot_pool_shutdown_req {
 	u8	unused;
 };
 
+/**
+ * struct slot_pool_mem_donate_req - SLOT_POOL_MEM_DONATE request.
+ * @paddr:	Physical address of the donated run of memory.
+ * @size:	Size, in bytes, of the donated run.
+ */
+struct slot_pool_mem_donate_req {
+	u64	paddr;
+	u64	size;
+};
+
 /**
  * struct ne_pci_dev_cmd_reply - NE PCI device command reply.
  *
@@ -379,6 +395,21 @@ struct slot_pool_shutdown_req {
  * @info.state:			SLOT_INFO. Slot state.
  * @info.padding1:		SLOT_INFO. Padding for the overall data
  *				structure.
+ * @mem_donate:			Fields SLOT_POOL_MEM_DONATE fills.
+ * @mem_donate.consumed_paddr:	SLOT_POOL_MEM_DONATE. Physical address of the
+ *				run the device took out of the donation.
+ * @mem_donate.consumed_size:	SLOT_POOL_MEM_DONATE. Size, in bytes, of the
+ *				run the device took, zero where it took none.
+ * @limits:			Fields SLOT_POOL_GET_LIMITS fills.
+ * @limits.meta_limit:		SLOT_POOL_GET_LIMITS. Slots the descriptors
+ *				donated so far have room for.
+ * @limits.mem_limit:		SLOT_POOL_GET_LIMITS. Slots the memory donated
+ *				so far has room to run.
+ * @limits.slots_per_donation:	SLOT_POOL_GET_LIMITS. Slots one donation of
+ *				memory adds to the memory the device runs a
+ *				slot out of.
+ * @limits.reserved14:		SLOT_POOL_GET_LIMITS. Bytes the device writes as
+ *				zero.
  */
 struct ne_pci_dev_cmd_reply {
 	s32	rc;
@@ -404,6 +435,16 @@ struct ne_pci_dev_cmd_reply {
 			u16	state;
 			u8	padding1[6];
 		} info;
+		struct {
+			u64	consumed_paddr;
+			u64	consumed_size;
+		} mem_donate;
+		struct {
+			u16	meta_limit;
+			u16	mem_limit;
+			u16	slots_per_donation;
+			u16	reserved14;
+		} limits;
 	};
 };
 
@@ -419,6 +460,15 @@ static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.mem_size) == 40);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.nr_vcpus) == 48);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.flags) == 56);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.state) == 64);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply,
+		       mem_donate.consumed_paddr) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply,
+		       mem_donate.consumed_size) == 16);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, limits.meta_limit) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, limits.mem_limit) == 10);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply,
+		       limits.slots_per_donation) == 12);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, limits.reserved14) == 14);
 
 /**
  * struct ne_pci_dev - Nitro Enclaves (NE) PCI device.
-- 
2.47.1


