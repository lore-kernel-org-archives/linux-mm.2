Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9BF0606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hl+mcukF
Received: by kanga.kvack.org (Postfix)
	id D90176B05C9; Wed,  9 Dec 2026 04:26:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D68256B05CA; Wed,  9 Dec 2026 04:26:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA50E6B05CB; Wed,  9 Dec 2026 04:26:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6ACE86B05C9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:26:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 06575120345
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:51 +0000 (UTC)
X-FDA: 85523915022.28.E14F294
Received: from mta0.migadu.com (out-243.mta0.migadu.com [91.218.175.243])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0307680007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:48 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hl+mcukF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.243 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808409;
	b=ys63UP+9ZKuRxDx+gR66hotL98rm16hupB7iHL0gNvtz0ChEdBB84xjR9uf8OsOKxH19NL
	02tsK5262aawBTaBj3m5QSLksAcjPjIX6APCJ+NPbMBnNjFYVcMqmVzpe2p0yvOCfrpPWx
	SJDfoUKnWPqVV115h15NxUATkx/iDi4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ybVwZy/8Afy5j2gvKIGPnscXd1INJKzZfKbnz/q33Fw=;
	b=0C7WErRQQx+zZX+QzT55nSqrSaUHyg8957GdDZWDUMmgVcnAucRcUe8MWBy+wS/Tp5vRgf
	Z7PTonFtdoRdL6EueFbjZxTxFP8oqPqL9RnSPjpHx7aH2FpIxA5g8/9pXcolDf8LdQqD17
	O7TWEpCFbjs2RdqjiqFSDpYtiUFEB5U=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hl+mcukF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.243 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fevOsf7lHNA280jZmIadnwnpfALeXgozQEO2QP8y1do=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808407; v=1; x=1797413207;
 b=hl+mcukFh5OYHJ2/4s7fsVZXO0VPuBaRiraf9F2yB4KwA5KyCj31TCx5ATtpHIB6bywXkCRw
 f2J0nrEauoAFa5URbXVwzyln82aDLtzVOfsUxKWljRrdkTDztqulJ5/RUW7WaFt/JQnt9L9l50d
 2MEtGQuv63yxl7zziVYpStqA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7d6de46cd574b4f2;
	Wed, 09 Dec 2026 09:26:47 +0000
X-Mizu-Trace-ID: 7d6de46cd574b4f2
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Subject: [PATCH v2 0/8] mm/vmalloc: assorted cleanups and minor fixes
Date: Wed, 09 Dec 2026 17:26:40 +0800
Message-Id: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANAeGWsC/22NUQuDIBRG/0r4PIdaWe1p/2OMML0toSy0pBH99
 2kw2KCXCwe+e86GHFgNDt2SDVnw2unRBGCXBMlOmBdgrQIjRhin4WA/iL4fZS17EGaZaoqbqpW
 qrYqS5yUKf5OFVq+H8/EM3AgHuLHCyC6aBuFmsHHYaTeP9n20PY3zbyY9yXiKCebQKKAVyUib3
 XttlvWqwKOY8ezXUJwZWDDkOam4FClR2Z9h3/cP2x93NQ0BAAA=
X-Change-ID: 20261202-vmalloc_cleanup_1-b9fcdf978658
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>, Dev Jain <dev.jain@arm.com>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nst66puy6cbkstw3dst9hu78zj5otzqe
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0307680007
X-HE-Tag: 1796808408-6889
X-HE-Meta: U2FsdGVkX19h8bDJlgl6bzB2hZV4rHTeXFFtmojsO0v3lSJBHN5t8FiqJDNNKriFfVESbVYE1qJNdD+ZToqPkf1kdD1Pr8QFzEGSEsNXdJLMM/ggQ70B/938TaZBCRw6n9A4g8FLWtCWUUiVG9SYE2Mv+KsCXZQEDpxtUALMgDyusaGBMKunxtXBl9zjfFinQ8zrDXvJXV2vNQ+bmaA35z0FmTqhm95pZ5zzKZ5nf1VTAuJALWaf13VX1nZgIzqjaMSktH3CSjGn5OWt1tr+LC5q8rbvPKHiPL3hKp5bufS/v5QkjN1kAu7uV7d5FgT9gTIg7X/Q1KNu2zZQFrNt8ySaziFdQgGcic4czE6eHwrCnXD0h+7wPgrJl8bW2cYwh06Hs9PgsFKJaHA4F4fPc1P5fxOzsuI9axgWCMi/r6YNbXjPCS2Dx+P8DUheAfmHjvIharHHrBzONVCjd/M+x7K+xYn1e27j9hFXOA0lYumOrcKCJvrSDL52a0GpGbKlJ9+hFlVdPbO6ljfFPkMPeGi2Zg6sDW/8bgpSPmUa3mA8NeMlIFUJ7MXFCp8LxlLTYYTh+b/Mqy6Q3ddqouOrSW1/4mikHI2IRGb74wmxFSpX6ncE2iEGOIYXAmwArc/k7fsP/TaES8aB1VC9tIVPx+jO/RC6ZU1j8Etep9qTkWElpOD11tIu13HIe2Pt1u7wP0NqfciktcgBsFaKZ543XUyluiJZZ2GwDcYw2UUMkoK+HLGlfU20ynZfYpF5yCCkdE0kCMXRNNjRgtKTfiDUtNkHFy56KDDiW1mBq3XPYFDMucBLEybHbKD0KCAm8Ce8j4fp1tuc2HwBMWTB7NRg0BZE9MLgqXOuZKWGAOIOVI05FRvNhNSnfBwn3k2aqLDdsoYbSUGZNm9zNN0F8pSauMK3ZQOfqa4+6hzqqeONPjXrTADar6VuykqL+DfxGusjRHSEQVlJcQjpqPcUU8D
 iK2lnySi
 zyfZUFwhPbPHNog7/6teFhVthWoHrSOg7PGUPJKxDHWlLUTIMSZgukCUZOvTCam3qgw2wrfpchJQ00Cjg9SxrqSrK6EYZbjsuveU3A0HJTLAGdA6nF6+y0dMy226ung79qLlU/jSSy60Zu7X0L2XVxC5fcQOi+xK4sQH6AF4aCgXdpMuuRfk7rIXEDUbBDDJjFyUXtuFq+WnRmNND4qOrPBBVnPa7PvZpW9XadsTmqo01qvNbJPsEbeRACukE2WZvOZrXIzWbonBsyL9EYQtbQga4vIrxDeaFoB9yKg11NMSD/60Q9W3+ERYeHZpP+0rtnxUWO+MBEgJW4BqsJgO64CLUCrucOm/1cK/Wlgb8DawbBwsFSgRyi2ETDEzMvVZ2jjjOBWOSaVrPnn1cwyhaMWsnPfjnWBDipAl9Ali3HFj/BYRg0LJAqs1CtIBM5ZeNci/kpG9Kzsvj4BhsMexg5r0cMw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series collects a set of small cleanups and minor fixes to
mm/vmalloc.c, mostly around the vmap area pool management and the
free-space initialization paths:

  1. use ALIGN_DOWN() instead of masking with ~(align - 1)
  2. extract a pcpu_cleanup_vas() helper to avoid duplicated KASAN
     release code
  3. fix a misleading pr_warn() in alloc_vmap_area()
  4. simplify the is_vn_id_valid() predicate
  5. move the pool length update under pool_lock in decay_va_pool_node()
  6. report the node count when vmap_init_nodes() falls back to a
     single node
  7. drop the double negation in vmap_insert_free_area()
  8. compare addresses directly in vmap_init_free_space()

No functional changes intended.

Signed-off-by: Ye Liu <ye.liu@linux.dev>
---
Changes in v2:
- patch 1: apply ALIGN_DOWN() to addr_to_vb_idx() as well, per Dev Jain;
  add Reviewed-by tags from Dev Jain and Uladzislau Rezki.
- patch 2: move the loop into the helper and rename it to
  pcpu_cleanup_vas(), per Uladzislau Rezki.
- patch 3: use the "range: [%#lx, %#lx)" format, per Uladzislau Rezki.
- Link to v1: https://lore.kernel.org/all/20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev/

---
Ye Liu (8):
      mm/vmalloc: use ALIGN_DOWN for vmalloc end alignment
      mm/vmalloc: extract pcpu_cleanup_vas helper
      mm/vmalloc: fix misleading pr_warn in alloc_vmap_area
      mm/vmalloc: simplify is_vn_id_valid predicate
      mm/vmalloc: move pool length update under pool_lock in decay_va_pool_node()
      mm/vmalloc: report node count when falling back to a single node
      mm/vmalloc: drop the double negation in vmap_insert_free_area()
      mm/vmalloc: compare addresses directly in vmap_init_free_space()

 mm/vmalloc.c | 100 +++++++++++++++++++++++++++++++----------------------------
 1 file changed, 52 insertions(+), 48 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-vmalloc_cleanup_1-b9fcdf978658

Best regards,
-- 
Ye Liu <ye.liu@linux.dev>


