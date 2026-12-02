Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 413F1606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8i3ffnf
Received: by kanga.kvack.org (Postfix)
	id 530C56B066C; Wed,  2 Dec 2026 04:56:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 507EE6B066D; Wed,  2 Dec 2026 04:56:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4454E6B066E; Wed,  2 Dec 2026 04:56:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 23D266B066C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:56:55 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B041E1A0232
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:54 +0000 (UTC)
X-FDA: 85498589148.28.DC4DF53
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1784AA0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:52 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N8i3ffnf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205413;
	b=Hq8Gu+pKc75oFS3gUoKT7A7rEecxJUQTYsY0aQYQ+Tg9/R4R8JLP/iSDSSzmm/2Dji94MQ
	ysH8FXF/TAGT5FNz+xUzmgSPYGEm/jP1ICjl+GI+Gvc1ay55VsLbhjFUgHZzmy4if/Wwc6
	dyMpl6b2nOgbPDQhYLWWUuKYSTUa1Ak=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	b=kPWAchwFjDyV24r6cBsYZKPzo2m096LWwXstVrkKA1sxarAeMv52iU19CIymdnnwzLN3vq
	bw6o8lF+qmgYPZVI4OEqfEzbUO4HZPBfsVDO9W7GvZZKqOOZqgqClTPZRarttuMHObObTQ
	lXnkMs4T05oBun7Nu3IYicfeV6h4m3Y=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N8i3ffnf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D58D451AC;
	Wed,  2 Dec 2026 09:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81731F00899;
	Wed,  2 Dec 2026 09:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205412;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8i3ffnfZBcsu+nBuYP/6/pxmlzoPeshePFtZBG/vZZ/Iw74JMFw/bCaZU2tFICQu
	 zk9WL16LwqV01qyteVhcNcpISusY9ByKIiWcWckmqDQrXvqoQPn7JH4ugmYqIRllMF
	 /BBEJUvp+Bcx3NF0dULXU7pA1sGiLGZZzYiuktO9fupQYbZFdIWIKKD8opeMQBtOts
	 9HrQ5O31LZH1cqGsQXM1UskN6GZr3tKeKWgXJDpLc28PlvCE7gahLU6l18L3nvwbXs
	 6puZ4izZdmWfsIfRjY1DxvtOVTZo9wQ4gFmE2Tpyrkum678HU+Ml48LgMTOnqqzuwi
	 g/mGx0LxI+K3g==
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
Subject: [PATCH v11 08/23] mm: Document zeroing by set_memory_decrypted() and update the fallback
Date: Wed,  2 Dec 2026 15:24:31 +0530
Message-ID: <20261202095446.2029567-9-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jpnu8qkdnq4wwxopnp7dcdi9osd1zzkz
X-Rspamd-Queue-Id: 1784AA0012
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205412-343890
X-HE-Meta: U2FsdGVkX1875BPOGHjW9txPrd1nkT+E9ZVFUmtrlMcCvgzkW4PSET+Tl94kLBiZNCNXIyt3Qs39foeAxX1j0PGMeeJIeXG1rErLhpq2u5rL3DjNbfTFVCtyjEmNZYQNsIGxRPIs5PUbZ8tnnTHIbQhQqqTYVUoibHfw+PypkjcpKLyC4oUz9zon24zo/JNybAbbRByqdufzGgD3SUvc53Mr/tcMbC8u9UHGj/E7H1W6VMNPAQ6WM5WHUgW+kkbYnjnOBBqCyuL+NJpG03ffN2bR+dgpUVVbATUO7TRfSRDLXcM9Ks6x3Pjo3FEETylfSfaa4pQ1ofjOREqL8arEkryie/90E/JL+OdSDAjMFj1T+Pil+1ItCjTcw6aJ+oDaOSV2Snp4l2tfaWm5KCZg9ThCBa1Fqubt1jG7wQW/zkW8RTmsnNoXTj1sHy/5mrovyrfYp1xMAyUwGSOeHL4xiVkjj4oZhGWsFMQC7zvFezHugH812aXsSrhD5xw/vugIvR0QjJ/voBAaRlwW5s1Dup6gRRmUVPbXIgFBdInBxJYcPWASyaS+dZCk2c58wue65MDUqvA+09nYaX//NfFau/8PKmEBSwYqjCdHxvEQBHNP+MG04SkrC53BIdJcD9eq7eR2M4Dhl5GaFCLunwlgl3lhC6LONHu5Om8+0RaGnjYKkGqFnsnfV0lNHCqt+As15Y0JnzIPiJj/0x9H9+NXmGbomZd7RCQB0sRb9vPNkHwqPLdwflSbvof9JZReQ3aRpY4zRfw8dlnY7lnh9xWXEYef+eqPXMOsWqKhgyYUEN6fKI/sMpS9lOpf9/tHCWSKCrh++NYZGtDX5JpQEl1d1YRgSK4hmKicQvNoca90uPFNgwbwYAxdRIhL8pqqhu53IxYxrjAfuT1Uj0IVOskofrkuUgzMisyi+Eixsob4tITXRG1dXiIUA9qfIbd/am7AI5GQ0qlYGiwIHDd4qGM
 iOvIFYPq
 ahjbMa9AJ0TRTjWZpZYHPbEakCr5Gb9FR2oQCGfTS4VxMqAwWFwe7ZkL1pnQM+4aaf7q4gj6NhZVEr0fv/oLNtcxl3E8GJwTxlge/H2Fw1f2nNOnmksbq9ndE/H8Mkf3/xzzO4bv+rxp+QU6IZ1Jal6giEKa0bdxllzl7gbhgU9WYBRlvWzzTBSHns8GB1G9QGoMDAY1JwjHj7fY9pfTRmOCmg7738/HjK6i4vzBeWA4bI9PyhEtzmwXYA25rqlTiLr+kruNevO3aK4lcuDrxZ/uUrERP3bH/JML1Sn7tGrKH5oWlcJJwU5FsWobahqzagjubk96pUaK7Eqzz4BEOIU3srCRnDG9Lv1FvgLNCcjv9A1fd+FrwNsvAtjKqYTItl/wDA4jthmsTsSYSKsg4Tu+ao230XCb4a8WGHXk9c3y+h89hTQA9hNIuUdtxHXltW6LO/DvQ3WRhWFdiOvAoAusNJv7ZgBvRh5NNhMht1t3jkkyVdrIXVvX7O+0Fs/r74KRd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The architecture implementations now clear memory during successful
private-to-shared transitions. Make the no-encryption generic fallback
clear the supplied range too.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 include/linux/set_memory.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..43ab0d62b87e 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -5,6 +5,10 @@
 #ifndef _LINUX_SET_MEMORY_H_
 #define _LINUX_SET_MEMORY_H_
 
+#include <linux/string.h>
+
+#include <asm/page.h>
+
 /**
  * DOC: Kernel page table permissions
  *
@@ -21,7 +25,8 @@
  *
  * When an architecture does not implement these APIs they succeed without
  * doing anything, so a return value of 0 does not mean that the permissions
- * were actually changed.
+ * were actually changed. set_memory_decrypted() also clears the range,
+ * including when no encryption change is needed.
  *
  * Callers that depend on the permissions being applied must ensure that the
  * architecture supports the required operation for the target addresses. The
@@ -186,6 +191,7 @@ static inline int set_memory_encrypted(unsigned long addr, int numpages)
 
 static inline int set_memory_decrypted(unsigned long addr, int numpages)
 {
+	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
 	return 0;
 }
 #endif /* CONFIG_ARCH_HAS_MEM_ENCRYPT */
-- 
2.43.0


