Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDBF8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh1WAt55
Received: by kanga.kvack.org (Postfix)
	id 044716B05ED; Wed, 16 Dec 2026 00:47:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01BFF6B05EE; Wed, 16 Dec 2026 00:47:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4E8D6B05EF; Wed, 16 Dec 2026 00:47:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BEFCD6B05ED
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:47:02 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A4B5F8059E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:47:01 +0000 (UTC)
X-FDA: 85548762642.01.4D7B0BA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 00CD71C0013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kh1WAt55;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797400020;
	b=p1Krz1dACw3+MOF+OLvUm0WsSu0Q/tegjGVzyVG5P5hPU0ylvpJgJ4BnIdJGqOzEXz2KiK
	QAAbCsZh8fv1ef4uE8zFMzBNuAPwLkC9tywMRusLDqU0omgZG2+YIAbqiUhd2FqxYUdv5t
	u24er4hMGvm4VccSt6tMztfpKpRmAmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797400020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=srbiEm3xXpozI8KvXMccKgyMxmK7iWwt8PKQ7CvYxL8=;
	b=xHFXhsjk3eLzRhzhtOXc528lGDlMEy+DPBBVUCHnqR4GTabdU/M+HwqXVUll+lWAmfabP6
	c18O5oNIUidmzjBYmk0IveqAoaSA4IoOCFQ+ndcIkUpKP2nmbWEmiRVz1JGpeqiqHP+ID2
	B5P1ZcmyVDpHnW/nUKtTYqEaFmKKSmA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kh1WAt55;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42867445BF;
	Wed, 16 Dec 2026 05:46:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AC131F01562;
	Wed, 16 Dec 2026 05:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400019;
	bh=srbiEm3xXpozI8KvXMccKgyMxmK7iWwt8PKQ7CvYxL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kh1WAt551kzQ/7QW9VvsYuxp6vIaMEgVzgctSi385x6KAd4GHAQisJTbk8QhXeQGR
	 t3u+7uv1nxbYUJ1LDv/QuwjBCiSZdPY3MRLIqpAUKWFRDyNIX9U8mX6KZC6VIYsoPO
	 UTXOPvk/++T0nQvVU9EgcS0MKH9yMU9w/ckEFpsbVnCSWylDCGPgfqKilQwoqiG0hr
	 q2tJRVZjO38nJbE+iPR/Kt9Y3vknhQTvTAQtbrnRDJ70M2kVqMpQwBQfoddjGEVb2c
	 5FM9shsPvUTPPV2331xGFuA7Y3XkRSJggFjpv5NI8ieDF8kUxMlllT5vSyDJhRlDan
	 nOBifIXFALIXg==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 35/37] dma-buf: system_heap: Limit scatterlist entries to the buffer size
Date: Wed, 16 Dec 2026 11:08:05 +0530
Message-ID: <20261216053807.127524-36-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bxumuq5tumuaoyspygymyf7sefk47tmq
X-Rspam-User:
X-Rspamd-Queue-Id: 00CD71C0013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797400019-103897
X-HE-Meta: U2FsdGVkX186HQQ/Hxqoi5TE1IQ7AGiCpFwPNLtZnxTlad9G6dzRSvfDbAaBvxsYz9j6x7XkT2Q8JG5/2EEGSlV9MN+0KVavgPJ9OmR13u+ewMMHhsw46h39aU7+jlQu8g5AmgHiAsN4zGdHtQaAGYWf89c8orqdjVCRMdZpjx8+vXIWCW43Dn8YVF7x9R5wjOJzj1N4Hvd+nyTRx9ZcNbbWwG8VRbhCFL7rYIc2vyxy6J/eNOvPRmSJOJwEcR63PdG9vtcx8u/LtQfFWLdsfhfse1Qmow2ot8axA1lGec+XTM1685FUDYcxvVa6ArY682YUKQP5c6Z0LlBZXkPmO4Oa7uErBtzA19iOeFNLTKojKtc/V3XRqExR5+gG4cNodz5IX+N6Dqt64/lQrRQFqd35kGKoiSUzUXUdhf9DXhheg8WQSdwDwL63gYroMrld+UQcrVs1efw+hj46YcrDwRXsyvNsMk3+/K5I7TQYmvRWRhxp2te/qjHxDMbZQaeiQ6jCb/uyU+ioYxrMOVlYvIV22n95weWZRn8tondgM1tY+M25fF1NoKsolzSMl9l6KDUzvqPPS2NL3yCt5OdDXDC580PGJtd+Kr1fKXO/SzpXcILJy0HGc5rAjotXFvQXfPDBSGtKVLmwZA/1MUQSTtpF6LY5efPiczKZcEDK6gxLo8FIT5hjwdkwdq/rXkE0aCKm5KyTlA6UFyuz0AdCZ/VqGIFKT7Vl0JJ8JMhSNpi/EowMIr/3JeRXwt6BJhyxyXD0LUw6QmC6nMcZFmQKihkR09dliNyR5yVfBGIMvKGUWBIhTQZOWo3UNI8genKIaKmauh7NerVzaVKCB1U/DEGwrelMqnOJfOxEl4TMdc5Ya0cypsJ8tLpaN3yLaRD8GGTN1tpJ/PKubVeOuypZw5uYiAYX5ErXlqnNPAw2oUM160f9y5tRHGGNHJU/PrK4+jM/AwZD9WqvreoX7xd
 Frr0Y+Xp
 6OxHqpwC+3Si5qCwzh5eIVUigv2IQcqZdZAdMd7dKYvZ/bDf73bGhUOqOsTo4KD7DLAWprci8nycsDHtUZluPaQTM3CaYLNGOnWakUUJX+Bsbgae7VIWwm/iumjGPRwUWF0o5fwRgRtF/DlYDz6U8vtojk2xoffddYqmMy8+J1mKnpA43RgDcpUaIg97pctP7JV33B3TUq7eJmLlgpyKTPWN90T6BeLtLfbcJ0J2cRWPNIZV8HoRZV+LKXeNG1oD/JyQI9rSkdX6vdGjRTr88e6K4YqKU9WNoIvmtJvhbFhHg0FDvKA0V5i0vgziZkOuS/rcGhLHb1qY5Tk4JrQ3txDUpuAdltxgdxjcLveUviycB5EQmEvTziyCi6XYfVoOydMW7Hn57RKBydCDSbkK2GFmjwYY5X9Ftk2U/y+92cyvbhs+ms2CRaVgV0DdIF6g3BKYAbl7RQsnOYSMXeEOJcchVy50bY5FMc3wJ63ba0pZvfpS8O5fozBuvkpu+VLe852aBa7VubRR3LMB3TsxNhTHWAER+1xZ8z9qVrUzO5Pl5ansu0wwsSD8ZilUI6mBuWPglkprIXVSyK0Nc+UcpS0mGkxFf4zl95c4T/SymAXHRIRRpWLT3JpKhkvRFQQ3Xq5LB6O+e+W6rGBU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shared allocations may be rounded up to the architecture sharing
granule, making the final allocation larger than the remaining buffer
length.

Describing the full allocation in the scatterlist would include padding
beyond the dma-buf size. Scatterlist helpers such as sg_page_count() use
sg->length without checking the buffer length. Consumers that allocate
arrays based on the buffer length but fill them by walking the
scatterlist could therefore overflow those arrays.

Track the remaining buffer length when constructing the scatterlist and
limit each entry to that length. The heap retains ownership of the whole
backing allocation and releases it normally.

This prepares the heap for allocations rounded to the sharing granule.

Cc: Sumit Semwal <sumit.semwal@linaro.org>
Cc: "T.J. Mercier" <tjmercier@google.com>
Cc: "Christian König" <christian.koenig@amd.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/dma-buf/heaps/system_heap.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..b5b8cdf65f23 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -406,6 +406,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 	struct system_heap_buffer *buffer;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 	unsigned long size_remaining = len;
+	unsigned long sg_remaining = len;
 	unsigned int max_order = orders[0];
 	struct system_heap_priv *priv = dma_heap_get_drvdata(heap);
 	bool cc_shared = priv->cc_shared;
@@ -454,7 +455,11 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 
 	sg = table->sgl;
 	list_for_each_entry_safe(page, tmp_page, &pages, lru) {
-		sg_set_page(sg, page, page_size(page), 0);
+		unsigned long sg_len;
+
+		sg_len = min_t(unsigned long, page_size(page), sg_remaining);
+		sg_set_page(sg, page, sg_len, 0);
+		sg_remaining -= sg_len;
 		sg = sg_next(sg);
 		list_del(&page->lru);
 	}
-- 
2.43.0


