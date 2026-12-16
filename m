Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81C3F606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfSZaCoL
Received: by kanga.kvack.org (Postfix)
	id 62ED26B05D2; Wed, 16 Dec 2026 00:42:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 606FD6B05D3; Wed, 16 Dec 2026 00:42:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CF446B05D4; Wed, 16 Dec 2026 00:42:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 20F1B6B05D2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:42:55 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AB628160EE9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:54 +0000 (UTC)
X-FDA: 85548752268.30.EB1B7F1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 190B8A0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:52 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NfSZaCoL;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399773;
	b=6k5vxUnMuPNBk68tAp8Kb2nJnD4fEgjWY7DCOZEzJNyyEld+r2vPa87+cacZCJQ1RY6qPA
	QQvgLuX0AP1RAZ2h2LLDd7DSUnFqtA8LUtd1otQLeti7HkBZwWcice/Z43sODHa0Ujn2hi
	VF4tchoOmhToAkzjwVFM33JmdkKwSsg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=npQ5X00AIEWmZM8nWMFQpa2q39fnUNdAHxQD48jgONU=;
	b=Wirna1QWFFXS7XPyrwq+CS/JiVthHbiR51IaoWrG0kAfRAs3nBwFslIRUToLGde6juK4Q3
	PwXKZbjGH98uRrYnhgst2roidlbycP5OSFQ41Fzm+G0RJhmD7572zSs0IGDyyOuqd/Im2l
	mdtW9ILdVWElw2v3NpWdKhOLDV939xA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NfSZaCoL;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A0A0560D16;
	Wed, 16 Dec 2026 05:42:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126D01F0156C;
	Wed, 16 Dec 2026 05:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399772;
	bh=npQ5X00AIEWmZM8nWMFQpa2q39fnUNdAHxQD48jgONU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NfSZaCoLLzGuMMLlbHH83Gecl+HAGy6P1vTuYrBCxMDv96joakX7n5AIRjZaD7uHC
	 /4DFBVSdLKHCpMuT1++4E/NTTZxzOljs7PNxh1xnYN6U/cDTIKiVX11ufM7QNnNJeA
	 +EaClfFj7kXyV2yKc/DRzQoaK8egw7nGGVyAMXLUzvzUk0FckWce5o3J8/CWL4aejj
	 kQAT5vukGxb8IJ0rnBEPPXAD2cRM2/pfMsoMIrP4p3jJbsyAxQLYomWsEA24tGnQ/s
	 AxSgzCcv59OuBl19czf4BI7q9SOssYcdtIXDGx3VKsT5n9hte2Fc3gINafFdbcdnwD
	 kY218ar6M5gpg==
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
Subject: [PATCH v12 18/37] virt: sev-guest: Allocate certificate buffer with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:48 +0530
Message-ID: <20261216053807.127524-19-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 190B8A0017
X-Rspam-User:
X-Stat-Signature: g9cmcqhjnr4fn6hceydyg3tj3zcz4wit
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399772-334299
X-HE-Meta: U2FsdGVkX1+6AHjVpwQX0FuN+c9jVVD+S4caM1qzHcm6v93vs/nrt/DW87w0aDqEcypaAzpA+2ZtcYUxDZUGCw7uM1wGIQaJKWY/IMLf8f2indnoQMyhLbPvvDo4dhZGRNyztcUFlXotH+Wclm7GyZX9YVYlP0Ahs19xb2sC45p1mSl5CCp/Fp2/CaiPbJSyHDMeIuzw/glm3rKez1bXlfmK+OAyUaUmKJk71nn1XewzFW3Jzy3k6P6VnTYfq2NUYuIor/MOpAtJ3wtNSldD5LAhVptEEqy/duacROIOgyqzos9L2pld3EuMnReuHMAcPD04H3a9RIBqNnonxVeQ/n0/MIiEUf1qHVkRehMJRtibjOdLDQCBK7oDpARvoI5oMNFYBn8XGDeEhWKmQYncTB6zv5h/RO+HXnP4ZrqRuOrzIyoM8WAggPNQ47+vXCiuXfWfAtIdq2R7tpIY8XpbeQ/8Ja2+L8ycF/Yt3CKTnKs2w/GQMBFhVI+zSptP5iWdLUWyqSLY4x2/F5g0S0S0RZgNLJpzd8utOM42oBS2titnddt4wwb4bqsNv3zy/CafRbFQmRtj1nkZkBbir8i/dLvwaOaSvnOds2fBLfhwbDxxJPn6VHuvTr+tp1Guzo23nnn015Tz0Q4DBsT2Nlllras+//+vsFIlIFDM2g8LbcDF+LfP7M7iKMtV6+ZzM5x04e1Fp9zTKXnZrCRY0P2zm8xQPd7uxFG/xFVJ0HjWAgnfzRnKrdX1H9Tku1qiL05Prkz+SOgBngrPaH958cjxZL02KncAq7LachS2hQ0oMvsPu5QZDeJvws/5mld70oz0ZD74CScdRUd1a1DPtx2BpXzwedmm6RRSJISTvhZFji75r3EDoccjveKz0ddQr7O3zt1TeSrM/rx8pBso2lMrYNDPru7TL66J1/26igbTR3DgYPZ3HO8h8UR9g+2xjtBIjiZRg6A5TTa5KK4w4kc
 4JIC2VXu
 6l1MmogwDheCo0qMk8HsixZbCL8OUMQpNRT23YZw6AoWCuYge/p1yB8iJwkav51Vm7gjEQsPgc2Yz5zgYCdpuZogXG4VL/h7YH4GkI5XO9Mn2YhgyoB1XlJienUBmjL55aMthJ8b9gHHUnp2/LtXySpMNVxZ/+bkEm4loVHTPe5hTEtYfgpw+TxMKKffh/4H0WvRLj6I3E3dGQnvv2d244E6h6T+wee7HyoddA6vtAGmKKrR5TagxZGsxjBTF9udJzM2mjwioH8qTyuY/nOg83LdZOrJs+1cfT6FmY2s3w+x8hm6JrRyzxiHvJY2gfy/Oz3uXnTshiTYQBs4VI2AQSKbPXrea+E4O51WyE0yexwgBMFlyYiuIZyRhWIUWQl0SYfqZZwMSlT98mQ2oh2MsSXaXqkqRsGg2kD/2GH/Y7hGPjz0kwSAlh0W4kWQH7ZpCbQjjnYSBAjapj+RJUPKW2Yp7nWaV2uzYrI/0GfxqkCrk6YOatIDXanQ99ArBepaBZPz0ISRk8k83sVvXC62Q3YhEow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared() and free_cc_shared() for the cert data buffer,
retaining GFP_KERNEL_ACCOUNT.

The allocator rounds the request up to a power-of-two page count and
retains the entire compound allocation until it is freed. Transition
failures now use the generic shared-allocation diagnostics instead of
snp_leak_pages() tracking. Allocation and sharing failures both return
-ENOMEM.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/virt/coco/sev-guest/sev-guest.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/virt/coco/sev-guest/sev-guest.c b/drivers/virt/coco/sev-guest/sev-guest.c
index 5fade6cc1357..269e9a45c072 100644
--- a/drivers/virt/coco/sev-guest/sev-guest.c
+++ b/drivers/virt/coco/sev-guest/sev-guest.c
@@ -7,6 +7,7 @@
  * Author: Brijesh Singh <brijesh.singh@amd.com>
  */
 
+#include <linux/cc_shared.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/types.h>
@@ -14,7 +15,6 @@
 #include <linux/io.h>
 #include <linux/platform_device.h>
 #include <linux/miscdevice.h>
-#include <linux/set_memory.h>
 #include <linux/fs.h>
 #include <linux/tsm.h>
 #include <linux/psp-sev.h>
@@ -175,7 +175,6 @@ static int get_ext_report(struct snp_guest_dev *snp_dev, struct snp_guest_reques
 	struct snp_guest_req req = {};
 	int ret, npages = 0, resp_len;
 	sockptr_t certs_address;
-	u64 pfn;
 
 	if (sockptr_is_null(io->req_data) || sockptr_is_null(io->resp_data))
 		return -EINVAL;
@@ -210,19 +209,11 @@ static int get_ext_report(struct snp_guest_dev *snp_dev, struct snp_guest_reques
 	 * zeros to indicate that certificate data was not provided.
 	 */
 	npages = report_req->certs_len >> PAGE_SHIFT;
-	req.certs_data = alloc_pages_exact(npages << PAGE_SHIFT,
-					   GFP_KERNEL_ACCOUNT | __GFP_ZERO);
+	req.certs_data = alloc_cc_shared(GFP_KERNEL_ACCOUNT,
+					 report_req->certs_len);
 	if (!req.certs_data)
 		return -ENOMEM;
 
-	pfn = PHYS_PFN(virt_to_phys(req.certs_data));
-	ret = set_memory_decrypted((unsigned long)req.certs_data, npages);
-	if (ret) {
-		pr_err("failed to mark page shared, ret=%d\n", ret);
-		snp_leak_pages(pfn, npages);
-		return -EFAULT;
-	}
-
 cmd:
 	/*
 	 * The intermediate response buffer is used while decrypting the
@@ -272,14 +263,8 @@ static int get_ext_report(struct snp_guest_dev *snp_dev, struct snp_guest_reques
 e_free:
 	kfree(report_resp);
 e_free_data:
-	if (npages) {
-		if (set_memory_encrypted((unsigned long)req.certs_data, npages)) {
-			WARN_ONCE(ret, "failed to restore encryption mask (leak it)\n");
-			snp_leak_pages(pfn, npages);
-		} else {
-			free_pages_exact(req.certs_data, npages << PAGE_SHIFT);
-		}
-	}
+	free_cc_shared(req.certs_data);
+
 	return ret;
 }
 
-- 
2.43.0


