Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BD77606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XttGUX0x
Received: by kanga.kvack.org (Postfix)
	id 04D956B062D; Wed,  2 Dec 2026 04:56:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F40BF6B066A; Wed,  2 Dec 2026 04:56:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7F2F6B066B; Wed,  2 Dec 2026 04:56:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C4B7B6B0669
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:56:42 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5CBA41A0232
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:42 +0000 (UTC)
X-FDA: 85498588644.30.1AF181D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id AD39714000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:40 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XttGUX0x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205400;
	b=11W/CkJE5uYLCpBApS15U8NFJt/n1n1HuNE1wXbyO63Ucm72tAYRUxb0wR68I1nvc+DfIp
	6W7GTX1WpEtFfpahscTHHPgM7DgVg2bU7uIZ9/q2Ge2SthH49fLmvbHFm/lPX8MRYaa/O/
	Nu/ULIgxWk0IwfB/ZsxYBqyHUkn50yA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205400;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UFtG7fruVku5t17JOPkBgjD6VuSRXekdSnWbQIh15j0=;
	b=GqtqzISoYSWWi8hWiQxRibHUI1s+339PqCiqDTQmHA/gJ5x8vw5Iq1mcKPknHHhl8czElG
	SU1+ztOe3+MXVTLn8NcKfVnghY3ucjGR30jbXbUdWRpSkEMnys2hY6d3+j34pFa8azTLZb
	aLpKlmHKNomRr1RhaihvUjBG4ZHCwt8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XttGUX0x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39374624BB;
	Wed,  2 Dec 2026 09:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658221F00932;
	Wed,  2 Dec 2026 09:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205399;
	bh=UFtG7fruVku5t17JOPkBgjD6VuSRXekdSnWbQIh15j0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XttGUX0xvdfYxrda1tH0CFxUQfMJgI7pKO2EdvRnttQoWvf/diQLq1Yaz4yBq5nY5
	 fyZmZQ6AqLc976KvgHlJoQtoPc0RkHPXq/qPqJ1vMRMdrGan9lwXJEFDhmpVMO21P4
	 99QDS6yLwNJdtO+094nNL8EpWnf5t2lsJ9ZM0F8tE38L/UuM2ZtMP5PvErT5T6UGKm
	 U/YNRVf8r0mIvFn6V4KtAs2ObbrQj4xMBhzCpggME/8TeV7IqSmw5drR55VaGh8Iz3
	 AeEzhNb8RzmSeGWFcKsKwDxAwX9ymhcGLQsE7DGY2AChF4Ax57NEWPWdWC5TN9k4Vj
	 wfb3cIz938Ucg==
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
Subject: [PATCH v11 07/23] x86/mm: Clear memory after successful decryption transitions
Date: Wed,  2 Dec 2026 15:24:30 +0530
Message-ID: <20261202095446.2029567-8-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: AD39714000B
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: bdfiex8tty89u7koj3zt4n4qs9994613
X-HE-Tag: 1796205400-881106
X-HE-Meta: U2FsdGVkX1+b1Icc0B2xfBV7wZV7wkP81V5i7Fen5sx4IB8m2hJmxVrJHjdjv+YzY5ZB7bauiciQFZz349ssg8er6nFYACzb3nsENZUfLwyRcVxdnhKEZqWb+Wusdb7YRk/PHAtsoRzo9v9iHezIzCHuybWrnmNcShw3/f2vYuRxbanRO5c7OgpyiW9TQ/wVR8CdEB+Cy5N75DNJqn7WfP5B0R3uY+D/OtQKsxT4GLIeAk6z6Wbg9ZxZu77+86VQBV2Q3DHqAFAMTg/gs6+Gnq0NE4PrpA+H/SDF50ktHoh6XisJ4xr7dadsBaBZdzJClHHW1lZIyGuBV1FHwT2gRmphVSePEdHbUik/4qHCsRsRkJ3N2z4Hy1+CWkAF9zxLuvr/Kdh6Gi5rQl4EEKeenBfUhlq0pUaQwRvMs/diDS82SNWo7ShguMMqy4YWPZSKaaScqgVnBb++hRjqpmaNDNRI1QLDHbvhKTzmF1rcJSLNgHJ1E3Pg9/tRYq+76xViSEvwCxawIINvHwG015OfR/n/lcY3PAi0aSx8wL77BMj5LDtadDI/ERaTNKIhUGfjAc08dnwie4zXyJHcK4B+NNoj/rtmtWMGxJy4PgAhhmaKBw8YPOnfzfQxLGSlX+Q2DfQVbpx3xscrlSNTltEhYejKtUj94z/v/mf3BEA2OsqxdVEF1yef50ekIUP/TnaKdHhVsGxzRXO4EHmPCrNghtAakWp155xTJ+p0f6OsZg5yDJwHjCu8+0QG7OSO02XEyiP7TFij4yfnpR2gPUZwBGPO60emmhqCSeyNesLKAqx6PK0kSy2ZrNqMZGUPV9hrmow0/jk5JvqHsrQg4JnCxU0lWpVOq7OQoDHkVE2VcFy2+ytOOHqVer4AHzcYvUxLjgmIOZPAd8CPQBoSObldYOCYxcb8WgCLHDTSZoDyHdEGcJZ/PhMoNUtqQibyRvyBx7L4CpVTAUOvLgGm8JM
 F/4gx0Y4
 dB003Zkk0Rt3HV6yJKJLbqxsI8NqO5qtM4qIKH3MX0IhQI0khxQuPCpcW2veXphCLG+oH5pePe5Qwq4lbLMyMCwEOPHnWmgVOJ9Qx7d/FK8roB/bo4u3WOQiCUB0y82nPtqdeDbUpfhUNii3I117Rgwj5Q7eNnXwCH83GgmtwP9/a6xXhg1iaH9ivnUxTZgeYWfVah6+d7BGIcHIUbaVRM7Qr2LkzlnaG1dKpVvvR0vfCnJ4aQB+O9S/FrY5a7XEN/imX9ZZKOE1gHoltggnj43HDbyrbDEFlC8iNgUxrIRN9N2R5i9Vj7MhHA8XilJpUI6QSlzdgMbhUZ4WLQZzTiKRLQssiHJK+UhMqid0BhNVr4pY9FaoWXp0IqrebxqoVtxt8mnWwvwQmP8Q2IJtuVRZ+0/BpS35sNfrTmQZBISiDbqqiSwD1HfJ0VDQ5EBF9pXWGhCdXt+X9jmLhqGujncy/a+cMGlHtBBEDfHA4VFk4wQMdJmkIoVVLdZgGKcU5djsATgYwjcCtjN/TdYUJbPEs2frIrfJgA8Qp4jXItZYc36bqMhem1ghZFw==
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

The VGA caller already uses set_memory_decrypted_nozero() and therefore
does not acquire this new explicit clear. Leave existing caller clears
in place until the subsequent cleanup patches.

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
index 16f3f57f973b..bf4466ef1220 100644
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


