Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E71E606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrePUrCB
Received: by kanga.kvack.org (Postfix)
	id 392756B05C6; Wed, 16 Dec 2026 00:41:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 343AF6B05C7; Wed, 16 Dec 2026 00:41:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2331C6B05C8; Wed, 16 Dec 2026 00:41:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E76A86B05C6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:41:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 44F9E80915
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:13 +0000 (UTC)
X-FDA: 85548748026.15.4180322
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id ACBB120004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:11 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DrePUrCB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399671;
	b=aNOBgAKa0YiuKXghv5OuvGVa20LMIlY9k+aymY7H7G8ZABGcKUtNpk8Q3F90YHA1Gs5bTu
	FE0m9tok+1gqVStN9U+9wbgpKzQPbEJ7Vnw/96Ei/NGMkiFjONU5lCf2Bi9nQPdOd6QjHe
	ASM/KK5j4TtgWmLxgn2mreaBcCXgfhw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FOH0nSaRDAdxity6r24+wPQsbL7ss9aM3Rz3RhcpKp0=;
	b=inVOA30lBc0SCXqKrYAx7qNWsD17lX0y9Fzk7roNrayf6Imt2XS7xVTliKwdjXlrnJVs4h
	uBCmiud1s3SbxzdArkX46WHj50LKNdFF7UqkUv50taz5U+4ZFIz3ZRz7jH0TowEvjfTuV0
	zeydXnrisj6gEudPpwLmhHQK4xcuYHU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DrePUrCB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46A6661CFA;
	Wed, 16 Dec 2026 05:41:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9CB1F01570;
	Wed, 16 Dec 2026 05:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399671;
	bh=FOH0nSaRDAdxity6r24+wPQsbL7ss9aM3Rz3RhcpKp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DrePUrCBAyEOAUWu/Y3sHhQmUiZzrrA1V2hs0CES2UAUpUBvr9cIt1G+Z+kGiGSvo
	 cz2DXYtcqoA5RqmoWgv825xjVmaq5q3ji9xemrGiiLyUwFuSU9KpWk2P7X4pCAd1Qe
	 BsKFrH09eSXllTi4clpNUzM55jc0I2h5scCMNb5HvEzsseAHXo0vNn0k3OR3LMYnWw
	 morC028SyZDXISO40um/eteecwIkBpQzZElyHO4oCDGrNuLi7WRaIeAnhlnFcAWRK5
	 NLthrfpHzSgX/4AHcOpnXMmMwsHWF+gPk8ZbADndC6uAiK2SBJgWz+A0ZQS8Cfnnbn
	 imHpWv0pEDwqw==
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
Subject: [PATCH v12 11/37] drivers: hv: Remove redundant clearing after decryption
Date: Wed, 16 Dec 2026 11:07:41 +0530
Message-ID: <20261216053807.127524-12-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6o8d7t374d143agrwjco9hs5wi8xubyg
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: ACBB120004
X-HE-Tag: 1797399671-106590
X-HE-Meta: U2FsdGVkX186A39L/4QOl+DlcErkyvLdjW+bMBKjT2nqhvieFH9EUfEFTUKu/e7sErJrSdhX4MYlYM7Nn3bDAs7qSpR0RpaXP7M00xh5WvBr53imyhhWIefJZAtWxH3twxzmPOpof4CN3/A+Ua+MDWz8z7o0Mv9avddHFX6UHD6DIdlCHDdz58eDdL3kuqBfVVYXaLeWwdBrxk6t5uVPVHvKlW1AVrZUyFA8Ned3eOnNPQhyyvTvFOKrSSJODXA+F8ZixokjkPbLSLl/bz8nNqZ9t1nzilSrwXyAD1r7lTAh/wd0cZviEBTJNOZMY5WNR206rwtSFDeDSFzp1qBdBMXmZ+JOo4ew3T8XgEjLkv7tk7GGEY2lpYbteebjh8lOZMj2DJz1XqVAx0AmrgW4vTFvQk1kVPllg0RBvrCqHlAGAhO0gt+1cTK1YNAYIEdsIu7QSYs94kqKdDulQb/Xi4li7MXYKpzi1FQEW8NebzKrWbW74zBxs8Wb6WutYuGgo3LVQrmMaGIsIfGfMSWm9ek8gfJhp5mf9MWqP7p33QKnG38DUfghtc5xMyuNp80SkkU7swlY6aDEsptFNhA1rJicO8AH6AmYRjG+uFOtK9mWFSWy9fXugQ7I+9K+4eatlhh3EYDWYmSbsUPtybeVr8HxZrAPhXEyMyNK8D/lQUi/yr0FWfhjFkwfm95TFfJrKQPFb1x+xEbHTwsUczK56EP5Wk+9AlMYY9tVfk6myGm/FAKEVVwjBpBLB7Qc7esZeSCVuCZwTGTNPkYFf6yBwsg5lSg7YiLo6jZ5mGev4ijwti3U9KPcKgiRNu5KlLXYcoOzgyW/EMArKY08vlScx5uMz5SxIAnHxJeNZCo7ZyF5jFwNCmm1vgoCFlIYg7BFEeTcKQTSOjWH2+u8vurtuiulCs9JmxlXx1tgK4Pvik7vH+1w6CguC7zwritUX2l1ihh+1j4tjaDazx5Z5CA
 Stz9Pv+p
 1/Sa38bdmeoWEkbkkHqk4E9CMnGNGIEoKdsXvwenxaXCQtV2a9OArjNYI24T/PVMlVfTlVcMtbExBSumr94vEjF02PsXmOtJOVk4anqFuL2ZHclNjheaHxuJecoRZVR8Ll3+k9hAIkyimO3v8tYt920qhOA5ELg2g8+2aS+gcxXd+uShfy/fZBqR5jKVC3m62ou4l3HYKS2XYUBHWvQ5cqYniiVa/gHDN/BDJeRxnOe0M1Q0M/UP3S79KX7sQ/o1kqg3gIzX8IaMLhSBlmP9miIugSVsbGCu47BwjtmraChUsKSs30uusIBbVrPE1R19OuS5MeIWlqi1Ubc1FtgL8AeAVruQWV4RnnTLSC6Ciu+8uYWn6qlJOfcdYZrUw0DM/pDwuI6INor4NnTWbYW2hgBwUcvv9pxMfygI42gTNKTAU8kQbHkG7YLxzakpzfqWNk/HnyldvsS6EjyNbjiXO0Ur7lxpqUWhzG4P/9vZWEawK7np/p/9GnJXktLs2eu2sx6euduMke0Ty+6SigbMbP9wyhTN4bkOh5voEGyF8Q/mQsOd0kT0/9jbjF0DFR0P3i2w8rdWMYBMcVT2Fpd+Tf/1WIjalih0e8LCHMx7dRGYBpW6GXeBjv6E0rLUMK3NEkh5EGUz8e7QRvLg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Successful set_memory_decrypted() calls now return zeroed memory. Remove
redundant post-transition clears from the Hyper-V allocation paths. Keep
explicit clearing when a path does not call the transition helper.

Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/hyperv/hv_init.c |  1 -
 drivers/hv/connection.c   |  7 -------
 drivers/hv/hv.c           | 10 ++++++----
 drivers/hv/hv_common.c    |  2 --
 4 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/arch/x86/hyperv/hv_init.c b/arch/x86/hyperv/hv_init.c
index b90e6f487533..8b3e34a9d8de 100644
--- a/arch/x86/hyperv/hv_init.c
+++ b/arch/x86/hyperv/hv_init.c
@@ -157,7 +157,6 @@ static int hv_cpu_init(unsigned int cpu)
 			 */
 			if (*hvp && !ms_hyperv.paravisor_present && hv_isolation_type_snp()) {
 				WARN_ON_ONCE(set_memory_decrypted((unsigned long)(*hvp), 1));
-				memset(*hvp, 0, PAGE_SIZE);
 			}
 		}
 
diff --git a/drivers/hv/connection.c b/drivers/hv/connection.c
index 818667ef9c74..856b30462a7d 100644
--- a/drivers/hv/connection.c
+++ b/drivers/hv/connection.c
@@ -279,13 +279,6 @@ int vmbus_connect(void)
 		goto cleanup;
 	}
 
-	/*
-	 * Set_memory_decrypted() will change the memory contents if
-	 * decryption occurs, so zero monitor pages here.
-	 */
-	memset(vmbus_connection.monitor_pages[0], 0x00, HV_HYP_PAGE_SIZE);
-	memset(vmbus_connection.monitor_pages[1], 0x00, HV_HYP_PAGE_SIZE);
-
 	msginfo = kzalloc(sizeof(*msginfo) +
 			  sizeof(struct vmbus_channel_initiate_contact),
 			  GFP_KERNEL);
diff --git a/drivers/hv/hv.c b/drivers/hv/hv.c
index fe50090dcc01..9f23c687b57b 100644
--- a/drivers/hv/hv.c
+++ b/drivers/hv/hv.c
@@ -123,12 +123,14 @@ static int hv_alloc_page(void **page, bool decrypt, const char *note)
 	if (!*page)
 		return -ENOMEM;
 
-	if (decrypt)
+	if (decrypt) {
 		ret = set_memory_decrypted((unsigned long)*page, 1);
-	if (ret)
-		goto failed;
+		if (ret)
+			goto failed;
+	} else {
+		memset(*page, 0, PAGE_SIZE);
+	}
 
-	memset(*page, 0, PAGE_SIZE);
 	return 0;
 
 failed:
diff --git a/drivers/hv/hv_common.c b/drivers/hv/hv_common.c
index df2577896271..404d2436346e 100644
--- a/drivers/hv/hv_common.c
+++ b/drivers/hv/hv_common.c
@@ -534,8 +534,6 @@ int hv_common_cpu_init(unsigned int cpu)
 				/* It may be unsafe to free 'mem' */
 				return ret;
 			}
-
-			memset(mem, 0x00, pgcount * HV_HYP_PAGE_SIZE);
 		}
 
 		/*
-- 
2.43.0


