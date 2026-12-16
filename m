Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16974606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQPDDeEx
Received: by kanga.kvack.org (Postfix)
	id BA8496B05BF; Wed, 16 Dec 2026 00:40:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B58016B05C0; Wed, 16 Dec 2026 00:40:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A470A6B05C1; Wed, 16 Dec 2026 00:40:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 719D46B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:40:16 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 64A54A0392
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:15 +0000 (UTC)
X-FDA: 85548745590.29.5773A6E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id A4A2C10000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:13 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aQPDDeEx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399613;
	b=24cQdBAENyBmU5Q4yeKLDS6ZL1qmQfujvvxRF+e+odrMX/vck01afcfUrXHbjVM9ZW6rb/
	CjfOD06kgBXQ42TQGVG5cgh0xf7YhXNyPJ5wNhGKs4BpU5M1sv3fq2ujqTandl7wWoXzxy
	S67rEoEvDLx094+yBAsrxQuSu4JnPjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399613;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IGKtMDKdzwk5keZmJuzM6R8DqaW45bY4vlqAm+lt2j8=;
	b=r0gW4+UCc0PQC8769wh1njy8eMNrBdDbFJCoPY3tBtKnrTiMGZR2FrAm2m7EzGI3sc8Buf
	ADdUFZtjvGbwojugfjjtNqdnC0gBrKeJgK+gWe/LJlDBI8hc/x+OU1T/Pqo3yPx9K5Ri9J
	MHnC6G5IPL3Qvc+hMp+gF1hdCNlFWdg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aQPDDeEx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D134F448F6;
	Wed, 16 Dec 2026 05:40:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0653E1F01566;
	Wed, 16 Dec 2026 05:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399612;
	bh=IGKtMDKdzwk5keZmJuzM6R8DqaW45bY4vlqAm+lt2j8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQPDDeExSG7znz2eVy4c8jFgR/R8gio8NE+BaXXduHbjlOdqRYjVooyJdTWkap4te
	 zy7UGHKQ8XhNWocx8wfjHMh3EweUeqi4L/95+bWnVKBrEs4HDOI2VtNR410NDTz2YF
	 2EX36wKUG2wrgX/kNJmv/G7PA1N5G+G1D7w9tmWjZ1R6n3dPB9HVkumDa6BeLhl7j7
	 dOMzacuJGEIEvZBgmt5sn+IjhDPYJLeXnguZRQz4ox05mlWZiWArMribVPtOwHvkoW
	 jaufGWyDnvGu80TyALVbUSW46AJMwwwuWGaSb/804yNCPTIGRhQyqJDxM1NNMP7TTW
	 /+L5BhINmvf2Q==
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
Subject: [PATCH v12 07/37] x86: Preserve nonzeroing behavior for SME mappings
Date: Wed, 16 Dec 2026 11:07:37 +0530
Message-ID: <20261216053807.127524-8-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: sb48o3xxkckjb4cqykppx9z1o6h1bro7
X-Rspamd-Queue-Id: A4A2C10000A
X-HE-Tag: 1797399613-701756
X-HE-Meta: U2FsdGVkX1/NrlDJnmdufggsp7JNL5oJoenp/QJtwFFftWqSKJRaPPxJV6z2f7BzPPdpToCkeOPjA7YxM/Iv6OiYJ1irKZNcCBVkxccq2AYcdRPisTarwfonIH8cian1Q38ZyfgV0R+afO3hsHAGvz/H7vPvJcjHOkLiMMukkhd83xPNajXGILfvfkiz+qsb3j+g17jZdsJyLLhXz34tPWeQ6IdNqdOjlmXNiiwjO+QCewiu7b51VJSNqotsy65IHp/pxYWDUWgOGUtEvQn0vfdKR4jl0k+0fWWQCw6aV+NSyMeg4M29xMss+qzHn+I5FinuCqfhglJoCrg01DMcJr7fnTLw8/50CBR0JDPArqdR3t+B3mBIzC8wX0wKzHAAFGtOPgusqTibKOuZY+4+P6n9Bych7QqRgYF6dRJuQ3IVjRgYeQhq/j3khy/hZ2ydcIcpfptiksVZNSq0Tn2jqG3pvBfe8GAcdtzaSAY9y1zoOSa1+uzhs9N8N9rfERAqUIOV97VDodvOdqvjZTVCUhYCtczd9jkoNlTCw8P02FXjELzu0vsY0mCAA0oldd8qLlQlLsMBW7U32l1EyYkUjhoNv6H66sy1fiJ7i+040l5iW3ryv+JK57zDfWGGEdSjJr1mGj4ENZ+DFu895Q2F9udP+KIR7HGApKKjAnY6T7mUcT+9xWELdZccNe3FRTNY1xee/WkWdoQsNmUL2gnUK4SngWIEzCRs5GW/YLh4mN96EVffEO/xk+kie07BnCpeVrFjvqJVImPVbpeVPWXnJ1hVNvYaRgKmdioL6Ep4DIp/SeRVPdDfvjXoILwGHCcDO07WESMMgDMZMdmMIM4rpP6jMs9qYZLOv+68xuIxST9lOpCt6/gsLVUeC89XKQqUQRI54wuntftbjaJXeN0lwK1Sor2BXLL7r4e40Ros9o/U418uu83m680eg7qMKVh2zr052j5u28yo3EZo8IE
 Cq4eO71N
 5/bE0AREvxokJ7l+qcvjntIXAwRoGiM3CcVSpy8QS+tJgUiMed1J9yn3mU8XDyAFeC8c6+7EHGo6gnalAboL6JurkrC3B//hiiw1MIum4RbrdwbbGQiTC1XnmqercyfmrPIARHLVL3Sihxx2H611ksyQoHzYMo1ZdUEDrBwjF3ll0KWOlYS3bE6Hb+eXVSJg3tfGNLQpK9t/7MGq+3KeERvitHw9upJ97pmjUGR/oITAdEKZhMKzDWUeN3l6u5mtQIQujXTKho1/NdWBDTqNurx66c3jtd55x+HU8CVDg8e2um7prOTwTcHcdBg0kbd524OviElFw+QTsh1TwewNyy20D9NhSfuPMPpfpAf4RyJu9YsvG77pjz7XAvJdwmyxkqIE/SfxsmKPGsEAZaF/7v8LW46rxHOAEO+7T9WHi8YfnenubyYHFT4kdJno1sZlYKXEHIAcQ+T0RmseXkIXZSg3CyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use set_memory_decrypted_nozero() for the real-mode trampoline, KVM PAE
root and SME kexec pages before set_memory_decrypted() gains explicit
zeroing.

These callers need to change the encryption mapping without introducing
an unconditional full-range clear. Leave initialization to the existing
caller-specific paths, including kexec's conditional __GFP_ZERO handling.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/kernel/machine_kexec_64.c | 2 +-
 arch/x86/kvm/mmu/mmu.c             | 2 +-
 arch/x86/realmode/init.c           | 3 ++-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/machine_kexec_64.c b/arch/x86/kernel/machine_kexec_64.c
index c3f4a389992d..6516bb4684fd 100644
--- a/arch/x86/kernel/machine_kexec_64.c
+++ b/arch/x86/kernel/machine_kexec_64.c
@@ -693,7 +693,7 @@ int arch_kexec_post_alloc_pages(void *vaddr, unsigned int pages, gfp_t gfp)
 	 * pages are not encrypted because when we boot to the new kernel the
 	 * pages won't be accessed encrypted (initially).
 	 */
-	return set_memory_decrypted((unsigned long)vaddr, pages);
+	return set_memory_decrypted_nozero((unsigned long)vaddr, pages);
 }
 
 void arch_kexec_pre_free_pages(void *vaddr, unsigned int pages)
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index b122061b1fab..4498645224b6 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -6952,7 +6952,7 @@ static int __kvm_mmu_create(struct kvm_vcpu *vcpu, struct kvm_mmu *mmu, struct k
 	 * by 32-bit kernels (when KVM itself uses 32-bit NPT).
 	 */
 	if (!tdp_enabled)
-		set_memory_decrypted((unsigned long)mmu->pae_root, 1);
+		set_memory_decrypted_nozero((unsigned long)mmu->pae_root, 1);
 	else
 		WARN_ON_ONCE(shadow_me_value);
 
diff --git a/arch/x86/realmode/init.c b/arch/x86/realmode/init.c
index 65110b2ee1a1..51086186ba56 100644
--- a/arch/x86/realmode/init.c
+++ b/arch/x86/realmode/init.c
@@ -111,7 +111,8 @@ static void __init setup_real_mode(void)
 	 * successfully. This is not needed for SEV.
 	 */
 	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT))
-		set_memory_decrypted((unsigned long)base, size >> PAGE_SHIFT);
+		set_memory_decrypted_nozero((unsigned long)base,
+					    size >> PAGE_SHIFT);
 
 	memcpy(base, real_mode_blob, size);
 
-- 
2.43.0


