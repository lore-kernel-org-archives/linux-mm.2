Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CF81606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR8KOH9d
Received: by kanga.kvack.org (Postfix)
	id 257AA6B05BB; Wed, 16 Dec 2026 00:39:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2088A6B05BC; Wed, 16 Dec 2026 00:39:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D06F6B05BD; Wed, 16 Dec 2026 00:39:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D33CB6B05BB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:39:46 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C42191C413D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:45 +0000 (UTC)
X-FDA: 85548744330.05.260AE0A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 356CBA0003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MR8KOH9d;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399584;
	b=EEqxmrD6rGX8v+dlbL53vFbFZv3aYuUZvd3mA6Z3IxSKBqvX1+eJw5KjxyF3gg5Jcgrp+O
	ZtSr3ZaR9xNJ2WwHAbvfRDmbLNlGn93i+04IKlA6e8TQrT9jVjJFIjxkF0OscMJg8mUM17
	6LklOGaBVov+rMQkuGvXRRu5RdLSxLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	b=07VtwHGvplLBdtMUnzSxTFIXvUaj9QXWoSyBJLAAOtd2H+PfgsFVeJHyzunBhJSlOA5kyz
	CiHGvFU1VgUz6sTnS4Cs48jeu0FEjFA1luXXCi0myLBKJ78/youRBABnWxeCpmA+8X4Zf9
	3c9EVrqICzyQc8IEWq4BxcpxKE0Y13I=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MR8KOH9d;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA9D66137F;
	Wed, 16 Dec 2026 05:39:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90741F00936;
	Wed, 16 Dec 2026 05:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399583;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MR8KOH9d3lfRkPEi03UEBNlto0u+Pt+QkfIiRCKaH9djlq89qKW60sm0OH+5FN9WF
	 Xh6rRG5C5laL1ZL0A0hMaopKGG9Xe2trNxS9wWro54/Wy6ZYc5zJwrgMAcVt5ngzip
	 h28gCNpM3AjY4aI/m9Fgpimy4c3kpN9itwf/Alz2sCna7uORbU0Z8s3LWcuvJuQSnq
	 YQgbX3ys+Mvz+tkUhBJ3bF4WBdRlIWRUhCJsOVUNI849S+XGhz1jMUmZWBJprqOj9K
	 Dr+DQnEwXgR5xbbVeqf+wdoSC9opBzE8fFEB39DlhdF67SN1nVPZ7Uw4rcaI/bsP8y
	 rwh6eh9EF/pEQ==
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
Subject: [PATCH v12 05/37] powerpc/pseries: Clear memory after making it shared
Date: Wed, 16 Dec 2026 11:07:35 +0530
Message-ID: <20261216053807.127524-6-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9tqwa7ato5x7u7cgkjpjfd3qcd1x54eq
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 356CBA0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797399584-50154
X-HE-Meta: U2FsdGVkX19b1xVYv4gGzZxYMWaVT+fpVyq8fwRVCxzKhDGx2BBA08IrQ6PYWEL4wOIeKYwTbqyB+sWm9BA+EtehtBr+qvzXuV+HbmgNnlGi1JfMyPPPMn86frd0ZMxG8eKtJagq/64XdEELso6MEpDn2Bly6Ko4s5PhEZcjVh9h+aKuMsWQBSU+hY1+eXGTmr5xJv0ysfckieoDGbp1BBE8taPKwO9qBoQdxiblx2yViRB7BWxdy6kiTcCyUQzPjkz0C9JWP4HDSDgisXWznGC75Y1bflUFhjVZqqYoYScEPVf3KMavZ1LYlUgFXejpkOcw5fGywDiw9Klez5S7/rG8mAvXMqyiUwAvQy4/s/msjI8011ZF6KIF+1jcf89KdlDqO/30zGfoU2RfaGecypbb+jf9OBe8VtJJ56uEtU0Zmq7/DUMIef4qwp4ChFBk2dIrt2sAhn+/ymv/Qg7dY0VFO7zNwMX2ZIq6UzbyQcuNzFD4DXUkyjkFESHrNgAGWiv984FeosINiDcPO8URa8D8Ca0++ScQgjpmRQRBToz9s5xeFbRfCo47wU/IukthqYGuoremgczlb2OgT1xEyOogtT/ujm2TlSSm2xuFY/11A5l/M01Z+MK33pTmp/jxZAKI43xxDQMiWQrqauLZWn9F7+IbVNgHoFqP6bxAgOuO11FVWZLcHANb2HSNqMnG0HRawWTeLdU0WoKLUnHPeiOmVCnjgpedONJs5OgAPdP6FVqE2RbOrFK4XYOk0UxIsCZHaEjCOmh2D/yghLr/B0FQqYBPyM3L5Od1KoLs8Dz9xt5HZnV9pURNCiG+CaElIpOgu0DLPVfUQWOrENLHX3hjeKKA/9JBEOH26HGo2SKjBTaIBSCLeslq1P/6OFz+J7WPaBfZj0WCHBvWne0Ux+JPU97MvoupaKucOOSnmI1kcQ0W/JYoHHn7hoSsGNmmeVc7e5y23FD7WZUuEMB
 nruPLXHm
 Ku9jSMuMNuidz8j27/tN4Nq1Hm5dd2w5U2Yjadejsdovyq98p35I1DIXiNOypJLZ0QAM4YRCwytblYMGPdBbcyjbECcIIdalkQFFZw/KJxVnYpiJ11hI/pxP0FvFxyjh7uUWYbpjUjCgdv8LhwVGFB8nZNp5Q5sUg4Qkjn5HB8sNBKw+sDHgrGa3o9g02gK/QUiEIibzKMIySHQKNLhAeo0Hl0a1n2H29B/YOjLjqigTlUQ1FFgeSsC9mjrRnLIU1FphQxG9l8Gsxu5R6bmY4tsvZvlfCSitc+BXK01n5bugJtQOoVYUGInARNasv/7F34q1ahjvNMZPpCnkrf9a6gfB9ukgr93laRzy1le4/M/RwYEV7GV95VHZZuQCAtGXzGSZaXn9YeW+4cpSdmF0YpBF/2v0/urF8Gu7duY4W4+K/qiLR4LKNxLSLpvy1903kBMG9Cn9Jbz6xYWz8a0OgAAfw5S/CVQex6PzWD/QQKunRwQ7iTEOkBH4Lb7GI1M70gEuYT6bInLej7XuUrndTOfCAWOxhzFUjqEkErDcsuGvjI02v1efeQEt/aORc5y2dpbz9FXf9OCB7uDcOqh9qxDz4rNz4/b6KefBxhi6WLO2jZXDKugtL449/QuxDkkon88E+5EHJvVGECwM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clear the final shared mapping after uv_share_page(). Firmware may scrub
memory with nonzero values during conversion, so clearing before sharing
would not guarantee a zeroed result. Also clear the range when memory
encryption is inactive.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/powerpc/platforms/pseries/svm.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/svm.c b/arch/powerpc/platforms/pseries/svm.c
index 7a403dbd35ee..0970f1fb76d7 100644
--- a/arch/powerpc/platforms/pseries/svm.c
+++ b/arch/powerpc/platforms/pseries/svm.c
@@ -9,6 +9,7 @@
 #include <linux/mm.h>
 #include <linux/memblock.h>
 #include <linux/mem_encrypt.h>
+#include <linux/string.h>
 #include <linux/cc_platform.h>
 #include <asm/machdep.h>
 #include <asm/svm.h>
@@ -53,13 +54,17 @@ int set_memory_encrypted(unsigned long addr, int numpages)
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	if (!cc_platform_has(CC_ATTR_MEM_ENCRYPT))
-		return 0;
-
 	if (!PAGE_ALIGNED(addr))
 		return -EINVAL;
 
-	uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
+		uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	/*
+	 * Firmware may scrub pages with nonzero values during
+	 * private-to-shared conversion. Clear the final shared mapping
+	 * after the transition so that callers receive zeroed memory.
+	 */
+	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
 
 	return 0;
 }
-- 
2.43.0


