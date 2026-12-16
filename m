Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40264606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpkxW/me
Received: by kanga.kvack.org (Postfix)
	id 5B56E6B05C1; Wed, 16 Dec 2026 00:40:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 566896B05C2; Wed, 16 Dec 2026 00:40:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 454B96B05C3; Wed, 16 Dec 2026 00:40:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 26CF26B05C1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:40:45 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C45D41C413D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:44 +0000 (UTC)
X-FDA: 85548746808.08.C3124AF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 355598000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EpkxW/me";
	spf=pass (imf30.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399643;
	b=1xaO6sF6RnmoEwJcKM89pT+NURHXdM9kLvI3z73TWaijklHURDE5xQxIiHvHPBt4JthRGJ
	bBAT8TYOkqpeSL9RpEXJRlZ30s4iDNnGVw5HRxBn4kz0QpUjsqlgdDTfHqMKhlhMuZ3c60
	3CVNSMVPsSnXE/+lpDb6pHT2ChnpKYQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399643;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VHsLTIeZexubb5I2YUP9sK2kOfuoccyfSpY1SAnjt/A=;
	b=rLlhqDAwRacDc4i0jyJ2eiMy/AST543zpJH9W6atJntQSiXawQLBX2sKooQnIQB9hZfjYi
	3LWFkzZPYUZqC6COpDmLFk9ftlICh6A7KRxsaYrngvjWUAqNjO2pV3hH0qd27pHN3U0aOt
	dPEMzWmX9P6H2804ApK5G2R992R7MP8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EpkxW/me";
	spf=pass (imf30.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD56860F7C;
	Wed, 16 Dec 2026 05:40:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B92E1F01562;
	Wed, 16 Dec 2026 05:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399642;
	bh=VHsLTIeZexubb5I2YUP9sK2kOfuoccyfSpY1SAnjt/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EpkxW/meMcNXtc+yygs59z8//kvv3395zBjLM/Ikglb+ppOWtsFRhIY//IOZLhYws
	 lwgYZ/vB8029udZ7lhq8DRNmza98eNUGhkUJjlTAZQElZcNITTY7a4+FcXsT/BqWJV
	 H4rLDHIW12hk35NmH9YzBbxwmje3h+l/671CqfTaIyM3bxK50LbVXQn0YFTNULVhLK
	 +l3/kuv0rrF+K+I6w7iHF2kRTDxXwLg14OAaoU1QNgDA83sZZFFkgwVbdmDCEc9UHZ
	 UD0Uzr3cOyIMa69lij5XXrrI/CNUZY8jawHdP3++EXB5wkT3myUFkixo78y+mQjm/8
	 RIP9xOIETxEJw==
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
Subject: [PATCH v12 09/37] x86/mm: Clear memory after successful decryption transitions
Date: Wed, 16 Dec 2026 11:07:39 +0530
Message-ID: <20261216053807.127524-10-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 355598000E
X-Rspam-User:
X-Stat-Signature: skxgwxfkbows1tmg9kskk1wuko9wbhgk
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797399643-156217
X-HE-Meta: U2FsdGVkX18H8CCK2Zb+yEZ/t1Z5ZjGCQPGy6QSsYZueZB5+LghPHYqqZIM7ZB3H+OsDJAMBGex+o93Vju8tlAUxZ0442m6gdj0S0OzfhDgb7yVLdVdGwS/xnYKFcwojfLyMJ64aT4DcGkl9Mq6zQ71/H3Imng08spBb5sRd1TlcI0sLXJNj6HWRDQowybG6dhT9ne5SPDVtMeBnGxuRg7u0LnOWEt4pFiATQXlUfqe97sSIb//FKpX5koWcEnf8kvyeZP8ZKiMrjSkrNaKi4KT1yNsUmmNKHC23conhM/0unKG3AWu9L/uqAmdHYMFNYDDRydg2kd6TbD3tMabm9ti/xCrZO4O29Pvv5JF9vZvJolPOW8C+nxM43QIYCNjYnsE9FcfCOynnr1Txgfj41Xw/0x0le9P9+gYqa8GAOrgaaizbf+fEsxVn60t4LshQAbBKuGa/XpthQRYU0YxOhFyHvTdJj/UHW9zWpZHQ3LvhiOKvEDDoa7BCQNzApeNgSmPx9EnM4cQ34544h2dwzZxPefV225PUsdLukqSWgaJCPkQB631QKFJYANEDYzIrla5hpTmSk8xlZp/RgyfnmwZSyq5kDcEV9F5mKIOCbDV5+9No+df9wS9iR8iI9q2ZPvRUyW3qeSur5kzVWUwkgRjMFG5Mh/a60aHM7nVCW8mHJHSaY5jnD3DnQO2WLEwxBih8MSaRQqUCKAqicUdgu6IbscT/wpwvq3oS9eqZFjUzj6nVHElap2eKeQRxE7yUoOHWxew0Qf0OfaYtD2ZP1hR6o6c/+D/KjCGT8hkHSeR9dAMrD0Zuk8u8ReKrzyPK5fT9zG31kr7khfZSb3Fbq+1kRHLdQHDiJO8zH4vxSj+pjCY8DHYmWQ3D61gun+DEbUYrgVa7Y1TTWWgtU9JyVBIXnvHO3G0tpUjSteOCjx2Npan2zpa92ZmW6sMb1HnF/LADjROn09oTDyZcr7l
 79PcCmjs
 VbhAjeUfBjOVdtwJydEIyLTZEmbyQov+4K4N/d8ekWyp5ANUfUOhqdpBCLbHwHkIm05ILEzuj6DRGgX3ZteLjewuT4r2pDwTL0ZwZsqE8CXcbHrPzgiyNQPGXujpqqPf+aGdcCVoUW+ZWyii5TVf7eCXZuM5xK6XQCrBk8jbEBrTHEUpIbEWIPIawZV98kDglEnLqtk/WSpNoTke+frIqNGC9UqB8p9Dfqi96l0dU1ctTKeb0pacAiU0/SrTJ+MqpbJSA+BIql8LPCnWChoLZt3fd5UNLnJ8TZBDZRJFnXzM+CvHYgqkF60qJNyagI6Mfk06nu1/0wx4+ZsmKRQ3NaB2IeXdB8bN4f6T3pbJIkWM0FxmsIMRaEqAWepCGcq2MRb1Ji4PRkP986BpMZWcDj0wehc9BtoPVW4QwRG+uEdnBxhW61Pj9PqJg3wcnJcxfhcPn1Ta54zd/Lhc+e4s9T8Vj5G8DB2WCftDgdopy4d7Uw5XA/Zgzy1qBf98cDmYWH/yXTSBd08lu/2SR2VdG/33szQFrzrDawI9wmmfgD5w4TlhoGDPXDnzooQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clear the final mapping after __set_memory_enc_dec() succeeds.
Conversion may change the contents, so zeroing must follow the
successful transition. This applies to the common x86 wrapper, including
when no encryption change is needed.

Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Andy Lutomirski <luto@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/mm/pat/set_memory.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index 2aea3c72dd75..17379586093e 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	return __set_memory_enc_dec(addr, numpages, false);
+	int ret = __set_memory_enc_dec(addr, numpages, false);
+
+	/*
+	 * Firmware may scrub pages with nonzero values during private-to-shared
+	 * conversion. Clear the final shared mapping after the transition so
+	 * that callers receive zeroed memory.
+	 */
+	if (!ret)
+		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(set_memory_decrypted);
 
-- 
2.43.0


