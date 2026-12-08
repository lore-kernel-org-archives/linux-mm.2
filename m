Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32700606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aOvApkBN
Received: by kanga.kvack.org (Postfix)
	id 0A9D16B00EF; Tue,  8 Dec 2026 00:30:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 059026B05B0; Tue,  8 Dec 2026 00:30:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB0006B05B1; Tue,  8 Dec 2026 00:30:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C38466B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:30:07 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45EDBC04CC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:07 +0000 (UTC)
X-FDA: 85519689654.15.DDFFEFD
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7BB64120005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:03 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=aOvApkBN;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf29.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707805;
	b=KVtw0E4k8EHDcCRL+xrO+1fe6bbwcYub7jyGm7hMgPJ2e9m/b7FSYaBOki/rExvg4GM0pD
	Si/xDjsG1rzrFpl7mQcf6L6QTH/gv4w+v6Htf4aA9+TYlmfj6VmgUbN67x+xNNc+G0115c
	bxWdErtKglmnHd2TMiU2S/9eSil7WCE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707805;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HUXUif9xNFYUYzaOFeO4+UBTCmgWwDeGP4K0R9YA36g=;
	b=VDragVIC8T9Q379WEwT6TZ5kcAkfvVYgLfnwTfxoIbyX+Y1/8jWl6Yw4y06ly/7EWkbA0g
	9WdyDn/SSACqrfIUpX7jFdhdH1f6yBJzzqcYsROs30+ofOGcUouGvQHC4WwoeKmY66+6KC
	S5pwj903kGwqj5dxI0FQ3OhuwEKI1BE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=aOvApkBN;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf29.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707800; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HUXUif9xNFYUYzaOFeO4+UBTCmgWwDeGP4K0R9YA36g=;
	b=aOvApkBNWmRLmlMpCiZjoVsUeXHgCQWBbHj7qOdBItcIJ5CTn6ToBUOpHbFkgUO0R1yG2LIxWuqZA06Qc+kOTjOId3YAhdxRcxqRfnc0/SbSF6VTM6iIT7A6wAX6r0Xd/3zRQRYQ6nFEmZ89JWQ0LIX2gBN50MEcRnxWzb+YvLg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixNv_1796707798;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixNv_1796707798 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:29:59 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] mm: shmem: exclude swapin-error markers from swap usage
Date: Tue,  8 Dec 2026 13:29:41 +0800
Message-ID: <d170c41d98620f40ccfdf7c59ac577eb520bcc94.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xmfoici5d3nx4gun8srf7tfkhno3r8cb
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7BB64120005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796707803-237601
X-HE-Meta: U2FsdGVkX18MshxMvvtZFaSm49QPTcG71kAUMxlq2LUJD747xfn7IGGo1Y1xRFDz0lVbfMQhHYknJy8ahidzoUxT1LDLUjTHEMbmRzzRBizAHt3ShhvH1Bz1T6rrySKk6HElirJRjKnuAihFilLtm4LNkgYmYBosq5O8AN3igYuzK+vBj7B5rOFRlRZFFkLypxjtD/9TPZ+HZJLU9h5FvZ075HsGT6pnh4rZrr9BoGK6QtCYj2kevZeLhgdq92FKTPSIj5jAzlw/dNzA/CaZT7eQsn7n5qezkbnPRExXa/0Oqk5aW5O/gH+j+JZ+y4mrotUeGsQ6wB7jdoq2hGsHiU9z0GoAEmETnA+O9bAve5veBCdKRabIEEKVCbHPdLc1GlbacCj36GMOPQhVCciXlxdYrdpoBRKI48TApIBIwKsv/8SmrmZ73Yp/HAN+AD/pw4ASfYWE9sWuLY4/dvSaeHef2vuwH+D0H/FaqrBHSkIlp1T56TYj8UZz9oRlSVprU5ikLxeeYW0Fi9qNDLFJJDVhAhmQvFX44NOV/kj+82DJZJ01/EARqRdBkg4Mw9lUYEF0vQQ7dKaW0ksGMGbHH9EhjMeTrhpPJHPPF6RzgrnxX8JcTGNIfyEtcTMacsNs9YGPOJoO/QM591bAaGHZNM47/JSHXmrf8ifhkm76WSdBzWAJ+yJyMuyjgqtl+nRafYa0grXyGbnerl2J0zWe5Gcb+4/wWtG6VtgrNzSMX2RZHNyrW5lgslDbsCiJOkMQ/xI6/ycl/JihPE2lbKNPAWo5JfZ8jyvlfHOOG3DI6r5QqQ75+S55Y7HXl1ibcoSCVOXs8ixUVsxyiGfYXmK5e/whH/gUbleMsFs8qKeNUlML8VRnyODvXtjO0wckX+ds5XBuC3DSH1u8avhskZqpk4RKBD6PSMKv6h9qBHILW9klV3s5inOv+evcnlu4BJwLKFOLp2QZkFxDIKxpR2X
 AecST1Dq
 EN1wXeqYZ6M07exusRgZuWFh3paad/QgYu2eOGvsBHfja/iQ2R5517iJFLR4S4Jcb9wXGHz2kCmeas7Ra89eDnzA5DWhz23q3ZwGvNeUrOar5xG2UVKve9bR49gRe6HN+49oqRwj8gmJYj9fkNg6SrrrsGYJNxmhk87VlhNQ1u2Z8KIoZPZJzg0vLuvuNLlMGL+phIsdw6lsGZ64X6AJtcm3nNIFw/hHBQZMB93kkd3w7Yrsf7kYpQCDp7dWNJs2pQ81S4nyS1lcGBA/BkMC593nl+Loa6EITlJpE3V6lzmgPjWXuq+QBeILZHPjlQcth/gfdMm9I0yfwwUbMK7DtLfCWLpXto0vZI+Shz9h5zYEDh8rJ+6jMejfHMsdyDz4WgOlnZHSc2Ahfm2Ee9EL+pjOUcYQuQWjeRBjI+tkM2ibvELG3593F876E7mOFeTvhKF8XFv4stGqUlxDArKsg7fRdd07aLcyzKd8acNSeJEeCuFs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_partial_swap_usage() counts all XArray value entries as swapped
pages. This includes swapin-error markers, whose swap slots have already
been freed, inflating the swap usage reported by smaps and smaps_rollup.

Count only values representing real swap entries with softleaf_is_swap().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4cc5f131-bf0e-4e62-ba50-77624c312f3b
Fixes: 6cec2b95dadf ("mm/shmem: fix infinite loop when swap in shmem error at swapoff time")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index c1f6e330bb45..43950f087701 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1286,7 +1286,8 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 			continue;
 
 		/* Account only clamped range as swapped. */
-		if (xa_is_value(folio))
+		if (xa_is_value(folio) &&
+		    softleaf_is_swap(radix_to_swp_entry(folio)))
 			swapped += last - first + 1;
 		if (last == max)
 			break;
-- 
2.47.3


