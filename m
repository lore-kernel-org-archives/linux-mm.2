Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50E95606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcT2tyW7
Received: by kanga.kvack.org (Postfix)
	id CAB906B05C3; Fri, 18 Dec 2026 16:47:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5B986B05C4; Fri, 18 Dec 2026 16:47:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B71DE6B05C5; Fri, 18 Dec 2026 16:47:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 840E66B05C3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:47:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DED02160997
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:08 +0000 (UTC)
X-FDA: 85558439736.17.62C08D2
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4DD21A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=NcT2tyW7;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797630427;
	b=qwXX4xPkQ200AV/GMMA7XF/2reKhq94AkY3J7P9pwuNI947AA5aDww6B6AS3N6cMHNWN7t
	/eU4YT0VLNQ1SHcfKMZ8ml6N8fM2nWppY5JxG3wa1og1X2LQJDvirUpE2e1WJcrg+R7YfS
	E/L4FoIci9xPMLNJfHEstPFA1eX/5wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797630427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
	b=ZiomJ44iZbSzJpEHxzVta2dtlgEqJ0xDlxeQCRqf3e/1g4CFWpGnKgsQHUK93Z3DCzb78C
	4sNpVECL6dcdrl+FfHFyfQWs4I6VDycHY+FtR96lU/sfGE3O1IYpNMKoj4Q9oQo6EGJtov
	2Mjq+rW8SCgY01bAmY8xZtsyxvZ94PU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=NcT2tyW7;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630426; x=1829166426;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
  b=NcT2tyW7Wu7vEKFj5tvhD/srFZ/86eOV5pUCAxL1kKfCkS/0UVXF+B/+
   VlnND/9aQ7ix0cRo6y36/ADaCiGt2YUOE3RIFtg7dTLuYhtpKTHvZ9rnL
   znUE0Vh9TrnRqUkLWm4DWQjDBQFxkmuJG5krdsXXXthU3l/G+aZB9AYMm
   H4LnPnd74VlayeNozNuk+OvZY0t2OFft8h9UMoPxIzVTp6RqEEUFrjjJy
   bFx8fD8ZnYYYOh/QWn2XWMTXXCrqMe/EfWXo3KRgsmZvL5XnlbYRTePSK
   NhwrnMckBv+VpWT3uqSZzvvHc89J2uZKPagfh3boBkN1Hz2fJ7W2NpWwy
   g==;
X-CSE-ConnectionGUID: 9TIVmyLcSZumPYIwMzXsOA==
X-CSE-MsgGUID: 62P7AUj4RLestuxsSp5ceg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670363"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670363"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
X-CSE-ConnectionGUID: Ya1PkmJDTw6jiUgNWHcHMw==
X-CSE-MsgGUID: ZM9A8OcaRlGSDOiqZzym8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029600"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	leonro@nvidia.com,
	logang@deltatee.com,
	jgg@ziepe.ca,
	lukas@wunner.de,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/4] drm/xe: Only set up media interrupts on the primary GT when media exists
Date: Fri, 18 Dec 2026 21:47:02 +0000
Message-ID: <20261218214701.316110-7-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4DD21A000B
X-Stat-Signature: qzh6egz1zqpfcpoqwe4xrbxbcr3erg4h
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797630425-171547
X-HE-Meta: U2FsdGVkX18ccURSIXq1uUXI44s71cZz9ZGl/Z5ygT5fjhnclaS20DDJ4bo5n36XVeGJLDwe20NRnz5PmDDs1csdezEJNhiFG11UiJOMfr9ZEqdV6NL22MOM67aD46PF5i9fGuo/+f87Hf9Pu4Tj4fu6Z6nC9im1MZA1QXfrxhCAc1195Pz4MTld6EhKTTcltfqppGPAnG4svxtUKBN9d5OXgVlOjRo55aer4udM2sRsntFaYsXER9BIVW7z4L1AQ2JO6V2D2s9BBNlWnzYKxYH9oz55JH033x+rEwF+5p33PPz+NlCvy7+CPDAZ5HgNbUPw03TA0Y12ZfKs3FoWwiqsHYw9GtFoKZ7eMoME3l865E7pS24l0yJ33BX6TNIH58tetMHADX2uWSzvnbVP+et2Jgq9siNVkcvzkTB1MnZFIkAXrQFgtWN7e2MHguyWF1Y2t5tJ8C7l6RRJDApv6h2kPpAMV9XXGPEhg3IaxYpR+h+C48cSJx5EhQdGauZOMzb+Fzr0+lJRvwU0meFfQnrX3LkHA/K5q6FcsLOD4EDR9H83Vjteu9Euz3lCHCSc8iyQLdQbTHv0WM641KW5tX6NNa7t7s5qIMKXAuZ7KubRVpp7N/B3RHUgVIuoOq4gf073poYfe1KUO50LansnHUqioJthfZ7OY96m66t6a9A9TrsC5sLcgesP3agbKmKY0VmEBMUzdlsxOdEd5RK9dZCdH6f6mnQb3Tm9H7Sxtt+9h0FGv0qM7+hfF/9eg4/dJuGe094jORh7Yltw0Mzqw/+sTY+4odiAVP2aSKdBVa36r41nwxdbQs+BT9BJELUrmZKFMCK4RC7RzHYrJQIitW+XfNpmrMqB+cmHPl64xBdi8lHvvVwrGcIalpYiBlh3yT5of1OQFr41vbXhivbbo82MGRs4KZRoMG1VAewAuIfWiT0MCbxQCgJPYVzTvjE91E9Bumpe5l98n403GiH
 7fhslo3j
 9aXzSJ/uquc2oDThlP6upqaHB1taZTjHnjetjegdrUeN8F7wZrHK0BNFTKfE7DdB5frtEgTg2D5mmK4R15nVVeC0Xy5fH212+Qd2vXKDOSQMghUkhvDLgT3FJj8ZBPgFqyll+36k6rzVpG2rxn3TeXMXbtom+/oQBMN+5ubJd2UH4FxjUkwB8k8Hgq9WVak+4vTyWMgdCZX1vMFx7hovWqmXETf8uNJUg4S6+vMmmNhCVkwlNgkHlcG2gXDhXhv11gB1XUABuHCkBA8/cqQPFOkEKTqPoneYEglVcLMiq90D48bnqlFr1I9EuUUlUjSvuQ8Dy38k/q3wjWAzEE5+UEFOdoR1UlHCOOtpVFrY8/T9Jkl017H87A/yrrMV+kBNw3fuiBjIDlRpGzbf9BediDCpkXXpzR6LczA0m5EkSj7LCv9EwhSpie/du1TDBB5qvL/dA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Media can be disabled with configfs which causes the media version
to show 0. This media version is checked when setting up the interrupts
for platforms that integrate the media into the primary GT.

Split the HECI/GSCFI (which sit on the primary GT) out and add an
explicit non-zero media GMDID check here.

Fixes: 3e29c149b3d8 ("drm/xe: Replace xe_gt_irq_postinstall with xe_irq_enable_hwe")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93..5d7c98e2cf7a 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -211,7 +211,11 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CCS2_CCS3_INTR_MASK, val);
 	}
 
-	if (xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13) {
+	/*
+	 * Media engines are on the primary GT before Xe_LPM+.  MEDIA_VER is 0
+	 * when there is no media at all, including when it is disabled.
+	 */
+	if (xe_gt_is_media_type(gt) || (MEDIA_VER(xe) && MEDIA_VER(xe) < 13)) {
 		u32 vcs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_DECODE);
 		u32 vecs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_ENHANCE);
 		u32 other_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_OTHER);
@@ -247,16 +251,7 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 		if (other_fuse_mask) {
 			gsc_mask = common_mask | GSC_ER_COMPLETE;
 			heci_mask = GSC_IRQ_INTF(1);
-		} else if (xe->info.has_heci_gscfi) {
-			gsc_mask = GSC_IRQ_INTF(1);
-		}
-
-		if (gsc_mask) {
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
 		}
-		if (heci_mask)
-			xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 
 		if (xe_pxp_is_supported(xe)) {
 			u32 kcr_mask = KCR_PXP_STATE_TERMINATED_INTERRUPT |
@@ -267,6 +262,17 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CRYPTO_RSVD_INTR_MASK, ~(kcr_mask << 16));
 		}
 	}
+
+	/* HECI GSCFI is on the primary GT, even on platforms without media */
+	if (!gsc_mask && xe_gt_is_main_type(gt) && xe->info.has_heci_gscfi)
+		gsc_mask = GSC_IRQ_INTF(1);
+
+	if (gsc_mask) {
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
+	}
+	if (heci_mask)
+		xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 }
 
 static u32
-- 
2.43.0


