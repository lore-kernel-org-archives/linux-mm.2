Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E260A606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJaqlA7z
Received: by kanga.kvack.org (Postfix)
	id 0AC756B05C3; Wed, 16 Dec 2026 00:41:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05CC56B05C4; Wed, 16 Dec 2026 00:40:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8F7F6B05C5; Wed, 16 Dec 2026 00:40:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C836B6B05C3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:40:59 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 54C7B80915
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:59 +0000 (UTC)
X-FDA: 85548747438.20.BE3A097
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id B2FA720011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DJaqlA7z;
	spf=pass (imf03.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399657;
	b=vdASIN9QfGazYyIqnE/mKHe7aA39ZDctPycT+3L8mQf08SDa2/9ddp0FtlksH6M+GMaZS/
	+L8aIAQjEL23EPAGzMpxksgFPRpt/C0kG3VCqOaEsS9tg5GBh1eP2UEzZdssqZenQ1+kWI
	IsWV4MqiAt0XDV1bBpBTlPX/CvTA/B4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399657;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	b=Z+oC6EWfzW5vERB7iFhSzCmmzZOdGifDeLa7fUdg1o66nK1mkY8qi7kXPDP5kLiXyzLTMb
	a2ouqCvAYnpHyXsP8+l7O14FCHJiPh4ogv+bsjzyexQI3+zoo9dc557qiLJmvRKD2oBPbJ
	vzHba9XI3JvZRxiiABSPRJoOT9PNaIg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DJaqlA7z;
	spf=pass (imf03.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12D7E41595;
	Wed, 16 Dec 2026 05:40:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB2F1F00936;
	Wed, 16 Dec 2026 05:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399657;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DJaqlA7ztMyDaAThxQg3uNei9r4KnwwRZlh4GCoJQr16X0nFfHJGYVMHKlZ5uxSDc
	 nHalTNXoUS4dBc+Z0qURTMJFgv2tdsFUealjn3LGmStp/h1fXnXCh0tYaIwgKHQ70U
	 mwXy02kixe2B6/O7THTK4jQBxFTzkuFlxPLGqEYsDtVRtvHcmaJ1xXN/hFRBz+N7l1
	 SmmbV165MGhEtaHrgyCcIq8e7k7OoplqURjgVPX5g4LhbRttcx0WKn8B+jPIPIU9Od
	 62E6bE46Rs3jv69uQEdf8YmOHZYyleYsn9zrhnGIdF3rFFdCA1IaVTYTzVEZpxjI3w
	 IrGiv9XP8Poxw==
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
Subject: [PATCH v12 10/37] mm: Document zeroing by set_memory_decrypted() and update the fallback
Date: Wed, 16 Dec 2026 11:07:40 +0530
Message-ID: <20261216053807.127524-11-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: p9pctiddxjkisdr9kztb87bznz5aidm9
X-Rspam-User:
X-Rspamd-Queue-Id: B2FA720011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399657-12943
X-HE-Meta: U2FsdGVkX19QoC0+yzT9Nk1YnthwJnAheQhyvFxUEpqW+26LcFZ3WPOFlj8QC2VwqQzHmd0PW35eYY2tEV+PJw2qq/E1q23Bdqb5kQYJ0xAMse3LMVBr07JSfGcSqR5snMa2DnNaO41Ox7t3YW7MPjW9RXZcdSwVFlktqLCEM6sX9RHwCyDFboFNxxKQGSjR45/CWY/Ckn6/amiUurGM2E1V+Siefzr5Dhxx9xqGn6hHnoHYgaxsL4NLOtu0SA+Y1jV6yB2+siKvjUY8miFOhc02pFv4Pob1ZO2U6pxU9oX9LYYppYUc3lYPFPT7UGuQdvEC13O/A1AE1S1d+vS2S/JqOVw63o3ovHRecgzlgGpOws8v5+RSgtT/LS24elmeBdtKS75tKUVAZ9RpfE3Lnbs0zfBrmRtHpvYkcSZ58Q7zMtNYIyotJiD6v4eYoGhcY14gIGbA8Bd8QDIrJj2tq3njGsly/9i+ZSYesAnSG1dG0lCF9XePmR4TlnALKCfO7bCZejtJu747YCcvuoRy/G55y9NJU+xtAtkYOAYqjZmXYC89kGTriNRECM6RPREU/+JwiMmuIulCc8A1s7ifwpdSbEkfpcb7MK07MS/xA6nBKhJMYdTlR1LaTZUnX3/pZ6dSTYj9rexA+6S8/JM7v8Ll4l1Ca/we7yPqTKWZzUBguh/X2b7Ttly7xGG+n1sgNbcucwsmEacPhUkqSJp3lpNGs8WTnOlvSUejoxx0Lx3yn43tpxndUgBYNqUpIuRmC1fZzGil0ARV9YO1qqR92X8jX2FMHW3Jk5Wqr8ywbzCFrQ5HC6TuCSFYt1apx/RPUJQbJwX7ma4yUc1vTnwCuJZppL9uqjSttlsl3A0NcmuYr75dv2som4peAH+BSjx/iSVMn6pSqPwb4Y2OgCvaIfFmPFmXHIS5UD02p5d9P1TJvlX7BEuOTI8+8RoMZudgaIlM95JDLR/fBnGWls8
 TTJcfLnB
 LBsE5LMCqxFVxRpZz5wCr0/BIrjPZX4FR1hO26+ZTDVtT4lzxmllvEp2Ia8hxWB6rPdCsVuxfXBLqDvv3sxiQWYd1vNa7XOE2O5h/Pigsu63Wom/fIZMvgc7BSa0R+qnkepyFuryiNyCWMIU3D3+0H/7RNUJTjeKVVV2RWdfFQhp+duSt4RyKo9/SIPhFOFoo+Cei8iicktnd6CogKvjgr2S5J3xt3yPXEgVphHrv46wsDvimowe5bVflSe7tdwp1NVibgBw0jyrvPfedNbF15l9sA3w1RBfNrWlRYtQp/1siWJmZT6QYeckxZbcrQc07Eqr+ILMamWlugIop4yybW0t/sZblShX63ityEmE287ku5jKwal/su4/KDKVYAH65xANYIXGTQ9KV0dUb34fYvyR+S012cR7Df820BVHfMHXyluZdHjn/R3vx7iqBE3aocdnPvbHdMKmEJ5cY90VHDxx7P1XIEVAHW1dA2/C3M22FzAhsUoSCoIhvRrBCEsauUqGt19a4UiqSdmx+ZCVZmiSIMZbZYNpmikYobFLt6vjxqRku8C7o/Oaj9/mNuhq5Wb/3bTJAOVJwV9heMIrf3ABxTu9mCo+nGlrwrkNKPwk6Rpt0nFI/VrHbgY5/avoozEgt/l2FXehKMvUQe7uWG7GsxxT65/NjPR0ordSzw2sI58k=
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


