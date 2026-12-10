Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F14DD606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3sGB6FU
Received: by kanga.kvack.org (Postfix)
	id E08066B090B; Thu, 10 Dec 2026 12:52:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE0CA6B090D; Thu, 10 Dec 2026 12:52:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF59E6B090E; Thu, 10 Dec 2026 12:52:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A82F96B090B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:35 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3E347A083D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:35 +0000 (UTC)
X-FDA: 85528818270.20.A73E177
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	by imf11.hostedemail.com (Postfix) with ESMTP id 73BCC40013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:33 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W3sGB6FU;
	spf=pass (imf11.hostedemail.com: domain of 34OYaawoKCHksalkkbcloqdlldib.Zljifkru-jjhsXZh.lod@flex--vdonnefort.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=34OYaawoKCHksalkkbcloqdlldib.Zljifkru-jjhsXZh.lod@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925153;
	b=CurcNbiycYBckFleDMGJu/pDi0exTMoRDJU2I1Bf/ggLt3dfNW5Zy/vdt6w/PpRtMXbzyx
	isnSFoPpsHWTl2FBS6AAplyvisrG+bf4r9xPPeF4+/CZSEbNrLiyNk/wet+78fGi0/ctJX
	4hLlnl0ZIm0XfDcLSGWtlAa5FaQUQd0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925153;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
	b=rzfCvQkZ8I0rE0n1IqwtnkVfJnJop1m2pxDJ80wm4IAfoqi5623IrqKHKmScP1PPTLR6gJ
	F+rgMQJAtF+I1NVRg7Lh+9t4HRc11uSd6dEvK4DU1lDDulbNS17gbQgHC2ww7bJaosKUBy
	9zEhZn5g7sewGhlPHCexTKtXR8ro484=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W3sGB6FU;
	spf=pass (imf11.hostedemail.com: domain of 34OYaawoKCHksalkkbcloqdlldib.Zljifkru-jjhsXZh.lod@flex--vdonnefort.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=34OYaawoKCHksalkkbcloqdlldib.Zljifkru-jjhsXZh.lod@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so11919f8f.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925152; x=1797529952; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=W3sGB6FUIcBtSnT3NQkyXyKTlbq1bfHySBh16VmEMsohy6wVJITUl8ijse5xfECRVA
         ypgR4ORndtASX1i6lkAsaHra0RpJnd/zhpyIfb9GvY3EbpUaoTyRQa4fgXKb3mPzKWSB
         iO30mA1crf8Y/XzjGtSorSgrBNjltDgLYl6StPU0YYGpfgXPKDXZ3f0zpBHz8qoMaWHI
         G3gGrNCrwxJpXM9rZmQ/XPVHuRgHpwCME5SZdOPjpMvryleJNdDPyp5Olceo7CNXKEm0
         kT+4o5/bwpXcRXJI5RjYsO9RBrjlbw7ePDXGbPZ5vCqwKPsyrkzBlILHbxLMTeRerEFy
         2DLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925152; x=1797529952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=MH+w40662OYdsyF/FqZbXq5xdo3rNwmClpnNTDI7ygce0TAVnD7+AErMDdsJFHUX0M
         8oPbVZwka87cWaLUwABEDp6TCryoHDek+8vnG9pmNTT1eUIyv5aeqrcqw1unIL9fJt3d
         9CYX4LkvPoEVDGjuCT0lUtRLnicN5xinsKDjDhxUi3fWch1M8t7Jjrv6aujCXHJDNBd1
         MwjtBDu37NYI2jHvK/AkEUqctZtZs5l/hMvEkLSI86o0xIMjGn2khCnFOC30TtfI4eNc
         TS8XeEtpbjpX0jUhxJT97wS7bCoirmH0bUWnFeYX+1V4wVsHX3KaOPk5fKBtzN3a1bbh
         Rb4w==
X-Forwarded-Encrypted: i=1; AL+hErGHrdO3Ex05s9RzDnC7b6wrAG0u2esHgGk0EAT8aWRP/EWQRKWddRhFFrqajzDE6fjuAuMXKGAHYw==@kvack.org
X-Gm-Message-State: APuU4Z9BZ0nY70ss4oF4sObGGaMqZQbAPzzv0TA+Nz6SMCa96VnLAFNl
	lGLvVW+lSR9jNjA7gSSez5K9tZ6bRY6i/u3V3gzSRYGFB8Wm8S45eTi2RTCIHxgGXotD8n2Zgjs
	w+Oj9D2gcUTOFywZvNPNPPg==
X-Received: from wrop11.prod.google.com ([2002:adf:f20b:0:b0:4b7:c81b:b8e8])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:474e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc27a1ffb6mr1907255e9.19.1796925152026;
 Thu, 10 Dec 2026 09:52:32 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:09 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-10-vdonnefort@google.com>
Subject: [PATCH v4 9/9] optee: Unmap dynamic protected memory from direct map
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 73BCC40013
X-Rspam-User:
X-Stat-Signature: 5zg9e4eam5bbgw6hf37qss9h7k9mu8ye
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925153-972323
X-HE-Meta: U2FsdGVkX1+ZXfis5J4WVr4Ut0C1F2OtoPvEHc5DAG1R70/vKSGC/Af5jMTIeZqX7vUxqeSrqiHAmIBDsYNgxFouLWXpcQ1tgGpopJHVuTtBfgeduZWlhzoa3qobszcvyJKEej/ZOZQDJ+UrHKglMv1KdfyWTfVTDJYZwNREFHySeG7TlX94rFyE904rabkjO8tV0UiRZjdyWQ6q0uNjqZvottUi7b+d0G0uaF8KxAQ4fkBE5vTPfT3x2265kZQsP6NTT+oQtVtgQfq7E0scrnpIoz/oWJznsBx6w1ueRr9axOZcs5o2ZKAMDOvpWoQnLtFGaG82YPBdQqwUOtXdONsHnuuY3rXuyffDngoDpPvf8g9Y/bomYGxh8uL0axKDRc7q+wQ3vkYn5Ybp05GBRzGvP0Gp3PXwjwMRQv/qQnCMW5MLF2eepA2gS7Nsp9ALFdi2+GqPdzfFHdR+LKllqi9IWLVZWpjNwd8HD2FRdxQ8lsNiwxnXgqrwJczyuCBYKHX1etL8gpwhaXkey6FaDMFPimeq71dh7C4gmGvf8oMo5DXlbwiTKHCmacoRB88DvO5DfsqqBJcAYTsNYkZi/t6QOrYEsRTJgKxEQOvDLXhWTy1XLWtJKkYAo2IXtttA8eYyKpTUL8HPB9V4tB/9FA7EuKNeIZ4/pIjd3ddCwHKZVETlsiPIhj3gC2r9HJQIpxe8mQild4XZrKQE42OiUttN4tXEpArRi4sArxUKi/puOxAcRu7kB1T0YUuVFQ2IgAq56N4jNvzVExi1FDgAqBNCSnQn2rYFDW4x0oNgtBh5jV5qZJ3p3LiMbZZm0ZXMyWBDmdPSeji1a0nHqjfmqCDg0LJBC2KRaapWAlspxT/SdoC44HB42+LE1jvqBbzLWUb0/SdL6ofJlhfW20LcO1pzOIlueJHs22DmpWwVkV0HrnPYV2o9iIQ4IooWa7kTIQW0pnXlFmzYZaA3qMr
 uAlBY7od
 UcygRTQUOVbPthuyu4Oa2F8Wr9hs1IYjkL7xjC1mNtdbS1xQJ/DBclwnlUUyHDVvoaz6kzMPumnFGeX8cRKeugsFdlU0pTW2KhoV627LMQDxXd9BUzDDi0iDIpbR18oJ0mJ++Zw/s2HUtzv+1G6pt6a/tamXQUkeP1ey/NEPquyYFBQu0LTtZZuQTSFMEJu2Ld7V7lNPerAxEeeYebVEkVieFdPfnzauZfUKAaKaMgV7b9XHVKA11hm8KO0/AjzxzslsvOIiLAi8cdPRvEyqeFBuccln3qyeYU/+hpHvuG2qHzaLzLzUjCrpAklbG5+r9/P8l+7zh1JtMyca9NGiNVN3wo73bKosB+Hs9yapbacczn13JwyCtHSIhbBzNHU5wR4Hn5HXA6EB9XCysPrDV/uOen40GFnCSLT7XdgOwdyli7Bo9LlWJKa9sZE1+imqy98UAhNdV/4tZFSLY5kuRMHQw7HE6E+coFK2vnCdJntjUolFo+ATFIpDE3ERw9JxjxN4svGYnLfc/UvuS2wyfFYbt535nZj+3m4fvHGTe4hh/98PCcBdFs6ZozWsXAGlUVT5bFUzaZdOmmb1/YZc6dBIC8UYg3uzAvI4fAn0E0OAE24Mf+/99BqG3yA+tJUDV+nPqHg/4hW1QrORTIpAxHrpoHh8i9rLHyMK5wj0EbEUrkVeWO34J6vmJOcWB93V3tl+G7mAjYrRLRH58e413dBg3kfxRLiPSooJh2nOKbx62Jduvddht7eLFQ2iEd/9krG9g08+Jlsi3O2IkfjlELlUrpuWJsNxh6tdPrFP6r3DTS/ocH3VNT9rdM7h7wlTNyWCzsqfoYYiBX3VEB8dROvhARv2Jsc8rQV2kG1/SWZ1DYM4lfuKmR3r6wK9NAtzTISyPTq8i1dkGwWLRnthF7c7j6nlPNZPvRDtYcFemyAXyMMDE2Bg8vyuXtg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When memory is lent to secure world, fatal CPU speculative reads can
still occur while it retains a cacheable mapping. Use zap_direct_map()
and restore_direct_map() to unmap pages before lending and restore them
upon reclaim.

If the architecture cannot modify the direct map globally, a
lendable-dma-pool reserved-memory node can be used to back those
allocations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 drivers/tee/optee/protmem.c | 55 +++++++++++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..b6f698e25421 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -6,6 +6,7 @@
 
 #include <linux/errno.h>
 #include <linux/genalloc.h>
+#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/tee_core.h>
@@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
 	u_int mem_attr_count;
 	refcount_t refcount;
 	u32 use_case;
+	bool unmapped;
 	struct tee_shm *protmem;
 	/* Protects when initializing and tearing down this struct */
 	struct mutex mutex;
@@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
 	return container_of(pool, struct optee_protmem_dyn_pool, pool);
 }
 
+static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	int ret;
+
+	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
+			     rp->protmem->size >> PAGE_SHIFT);
+	if (ret && ret != -ENODEV)
+		return ret;
+
+	rp->unmapped = !ret;
+
+	return 0;
+}
+
+static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	if (WARN_ON(!rp->protmem))
+		return;
+
+	if (!rp->unmapped)
+		return;
+
+	restore_direct_map(phys_to_page(rp->protmem->paddr),
+			   rp->protmem->size >> PAGE_SHIFT);
+	rp->unmapped = false;
+}
+
 static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
 	int rc;
@@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 		goto err_null_protmem;
 	}
 
-	/*
-	 * TODO unmap the memory range since the physical memory will
-	 * become inaccesible after the lend_protmem() call.
-	 *
-	 * If the platform supports a hypervisor at EL2, it will unmap the
-	 * intermediate physical memory for us and stop cache pre-fetch of
-	 * the memory.
-	 */
+	rc = zap_direct_map_dyn_protmem(rp);
+	if (rc)
+		goto err_put_shm;
+
 	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
 					  rp->mem_attrs,
 					  rp->mem_attr_count, rp->use_case);
 	if (rc)
-		goto err_put_shm;
+		goto err_restore_direct_map;
 	rp->protmem->flags |= TEE_SHM_DYNAMIC;
 
 	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
@@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 err_reclaim:
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
+		rp->unmapped = false;
+		goto err_put_shm;
+	}
+err_restore_direct_map:
+	restore_direct_map_dyn_protmem(rp);
 err_put_shm:
 	tee_shm_put(rp->protmem);
 err_null_protmem:
@@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
+		restore_direct_map_dyn_protmem(rp);
+	else
+		rp->unmapped = false;
 	rp->protmem->flags &= ~TEE_SHM_DYNAMIC;
 
 	WARN(refcount_read(&rp->protmem->refcount) != 1, "Unexpected refcount");
-- 
2.56.1.987.g2ec0ab4260-goog


