Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25CA6606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g7BYIkRV
Received: by kanga.kvack.org (Postfix)
	id 222486B05BD; Wed, 16 Dec 2026 16:58:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D3776B05BE; Wed, 16 Dec 2026 16:58:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E90B6B05BF; Wed, 16 Dec 2026 16:58:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F4906B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:58:46 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 237E5A540C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:46 +0000 (UTC)
X-FDA: 85551211452.06.6BED9CE
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf04.hostedemail.com (Postfix) with ESMTP id DF57840004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=g7BYIkRV;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458324;
	b=euWsiq8bn5d7SLDE6AleM7WDje1OESLQ0UakuUn1ZAY5X0Z3bZwDl+Y7OZL4YMQjo9Q/Id
	tftT/94CGDvbopl0wcwLPlwCs+W17Cf7l38evkZ/KHd7/ETK+66GOgMkhtXG5koZRFWMPi
	vZSChg1uRMEyhu0rH4r8TtLWm9QPKoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
	b=iBZVvS1JV06RMRy41Mt9Q2ryES4RB0egDdiBE2u4i6IFA1AJGXz2FGs9h2Z6a10Q9QalKS
	zm8Ozh8U97ApkY02UKpNATVhwlAM2h029gb2/d5RNzaT0G2FGRLMiEfyX6nYtF/2RmLKJt
	oiXB2inojtStPdJJWunYRMolAlpiCdc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=g7BYIkRV;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458324; x=1828994324;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
  b=g7BYIkRVLEpCPMgVR9C5ae+hxcsy5a+EETohYCorqQB2n6hi42fpupG2
   HiAhr1A7EbKR0s8vHgsi9tkwG64APl7u6kxCuaMdqchEEKBdO0+zc9LN1
   XLCIbRl4Axk/NP1i/ryDymS0bbAbqdx+67cxURdtw5CCvcH6Ayd7qKh62
   KdEh2hkITXQnP2Enb/wWcbKMENDPtIKirjHH1fMES8/H2HypMFi7v2W0A
   zVjlyxqIGZmM/EcZuUAljitSb72n5V5rXNhamHDTugy/nrLamPGVjTq6Q
   apr4YB6woF/TWTRvQPdBNAH23FZUkqGQBzrpQQ5AFrp/0Z28e7W2a8G9r
   A==;
X-CSE-ConnectionGUID: ZN172Uw9TiuEYx9bA67Z5g==
X-CSE-MsgGUID: iTzLRDj3SzaQJREjShEXlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569631"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569631"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: x0S5ETvLQrCsoivM41p2+g==
X-CSE-MsgGUID: aiNOP4eFS/ms2OyBjCgW6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17236945"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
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
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/3] drm/xe: Only set up media interrupts on the primary GT when media exists
Date: Wed, 16 Dec 2026 21:58:38 +0000
Message-ID: <20261216215837.89235-6-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216215837.89235-5-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DF57840004
X-Stat-Signature: qtozintiyeknz6u7wzk7wmc4wikymeoy
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797458323-190231
X-HE-Meta: U2FsdGVkX19T8fMML1+j1RJnvHAj1A4ge54ICme9NOFr/3Je1DXR8TwDDqCgoZCdtxGzqgFFMB1JhWZVUeCOoDNdqyKrVJZY60dLGdqMXzNUp12n+8BEkij9AkHX6bmd8L3mhdW2wyguoZhiO7L5j55rPE+PulSWO2iujCRGt+rFJ1lnyFTque2z5rwqPyZvE5VdjT4kS+QW4ZgXQyGmP9qI99IlB1LQQDE//4fSf5DWufLG6nzH6lw7BTYkvJDgJb2rWLwQI6kiWjy6dBBaNxjvE2YHunzryh8I/68zutnWUIFG1+7GYssk3HbxqwMcyDdm7GZlrNa0pm/qJVsdgFP5e8oYAt/oPDGSkErB2iVl7DbJ+SM28RgAS6U7KBFjAfJe3zDM0iS1egfzCUCeWx8wsPcyH4WoCnxIvAoL5VCbg6c3Tu95fojSveHHMg1ZFBzcKtR0qWsPj/QYKviauVhsEOPk5oat1P2tUO7geZM6GGeaNAvxYrWYGgk2Hn2jbQkyTcn6JXnA+ImEH/fPFjuhaKcNOdMFnZGFtV8asHYRe8DkjhJgNmOmazarV65d6ed993nge31Un3+tlp1FELCoHM4Fwy8muONeynOsdJcgwhOr2af244UO1ouaYfvFG+TZwRTTiTE76xD4/aP9RywPJGEFfbT40AmFM17jHsvMr0h3rmQfv3Rjyh3NeS/xeK65ea34Cv9pzg48xSJ3/vWnBQMgkTvZaZmyVBSLPWoGG7mkAbyB+UsiCglUs4C6E+11Bi1QvyMMfzGaA9GNyqmnHpcJNNf8hWp5XGpOGYtu3irjEam4+9mcgbYWSdsegxUIMki/sreXmDe5SaTNLqk2xmq+Ka9nCss7wV3kinJRravNXoiJYaPQpRbWg2bdOQ17/Cd9//z8cPHJDrRzKCHrFDCq19qZwa8/4YYzgQzVrALmYNyDW5rYuwHBEO0wxM6kBgdcV4oxy9gQHxG
 NN6D9whL
 vNpxO/TSGoAWYSwqAmO60tqxzcDcLuvDCGc10gAUMprTCEZii7/TxzgAi059U0rgONt20CWDquNiMFrVmrTNVtfChEDO8hzaRinD9J1tKNNjB99kfWNxnic5K097TgQPcCRpb/Oa+4F/eRvTPb1aCwIqBvR6MUH7xD/BdRuAwJyflQCCdqwauhZM92L86IdET/MW1/MIBWmuDjhq0FofEmWk3X7/AJcDBvwyiW2L736/p0IFCsi8Y/nMztgkm85q70jvVKVKhr6Dl9kGP5oVkMqgK4GNaaiSCbWWwV+LS2ilr88hSu2ZF53tfrLfZuXl5eNXQJWkaMw2atZRm/kC81f6ieRYpMfQ9tuhS7ackF0gijyDYguuvOK3CDyTYSoyKyrUAD1SkbgUR8pbSdaD1EYTwCw==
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


