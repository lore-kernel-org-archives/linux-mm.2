Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23060606A339
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xOcpp1t0
Received: by kanga.kvack.org (Postfix)
	id 0E94B6B05B2; Wed,  9 Dec 2026 02:11:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C13B6B05B3; Wed,  9 Dec 2026 02:11:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F40BB6B05B4; Wed,  9 Dec 2026 02:11:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CBF086B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:11:16 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4D06A140308
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:16 +0000 (UTC)
X-FDA: 85523573352.19.0484132
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf05.hostedemail.com (Postfix) with ESMTP id D4840100008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:11 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xOcpp1t0;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf05.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796800274;
	b=D24C2eZ7aRBItIgwyGAo9NCXgOCyfjC+yyVO4dkAyN+A0RiB0D43I/kBo3s8G/Aq5oJRqr
	F5Uls7QVc+u+qw6EqAnVi6IomqC4vxQibKPMKsB5zu9iFNyF/C/NOIVcZwNfQc+1OuhKmv
	wOT/qqh3pvaBlmRZFa2Sa+P2zd8R/B4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796800274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HFFt3sjWMCe9Ln/NcDYiIqV7noVoktuGFx3WqIO9vrA=;
	b=cS0WDm19vrJZkfjtzrE8w3BzSI/8NUiu1ez3LmBYCZgQloZS5g7UO9VE9AD6lk6l7q0cBG
	9/MR9wIUNKQi0wtPIRihmqJB2LY/xVujyp2auBHl0gKI/2wRLTOF30t47Ta18QsV2NxuDE
	S9x5UBAqDioFD2ozsRMjW96F9h/E+dE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xOcpp1t0;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf05.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800268; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HFFt3sjWMCe9Ln/NcDYiIqV7noVoktuGFx3WqIO9vrA=;
	b=xOcpp1t0XBJgYA1cCIH4oavREzf6y59JivudCyPLFch5BBY30eryoNXnVD//trntLoTewaMUqiaFyiCgvnwRm5vdpt5QobFTmBlWHmsCZals1fzgDPip08tWZ/e+fhqUUOVlDQPMx52vItNvtgyY3HwAq1Kt6ZYssltRRCBsZ2c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgLM_1796800265;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgLM_1796800265 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:06 +0800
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
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] mm: shmem: exclude swapin-error markers from swap usage
Date: Wed,  9 Dec 2026 15:10:47 +0800
Message-ID: <dc3a6675dbb91a98c29dcc8a851f8de9a81edb6c.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 84n7iw41bh5s73b6c4oshs8aneob14ad
X-Rspamd-Queue-Id: D4840100008
X-HE-Tag: 1796800271-824077
X-HE-Meta: U2FsdGVkX19jpCxWSDb2286yXmYDg0y24+p4R/ge2ZrhuWVa3Ma+NMM8VofB3VFj4TxgKUhqetac5GXM1nLq2L49AxMvubfAd3ThD+EgWAz2++zKWXb3q/yd9SCe5asIQLEh4ydqThfgioBoRjK263kNC2x2zNWCcuXpZTduyE1ShDX81FoUAsf1H4vFODVX2Rv9XuquhSP7WbVwFDiq6vdvOxq2BqTxRZtet1O3TAsYg4/+Y5tpGB8eivrv1WInZmMZhGnYoYkmpvNWVNtR4JYE9SW6UKaLX4oyYsDzx8AG+Uxnsiub/mhD/5KbpYTx4MMe708Wd6PMbfcxAXH08iXJrltPdtc0qAiZEQwim96uE/QSpxMpr4CwMmXG7wVPvXP8v69m8I4KKyugerNJB0XdBPxmbeSqtaTA2m/Np6qdPRpRK4gT/Pfz7z4AuvgioHrgsXsWUZwnLVTTcp8x8XtySjdVcDf1rQUAvOrMH8X0KDjVXhIDj11dfUZ9QHCe+sfq5qF9eG3iSI1MnprYS1IoreBcZLBGTs+JO3523EVQE47asHZV9Ch01spPBPuwaNIHzf/DAzumpNBwF35OgKrDxjQvqME9Ia6vipHFkrhMoiJark/KXQ2rl1UgdLp61V+WULdxyVIftHMNnspKPXqWnAg/9gZh2maX1BvEhV8VlMj6ZvLXSn6/4tRevfJcfmmh4VCMequGnCOevGrZFOwqBtQ+WJ96y/W15r2bfgnVTTMTuummkLHjlCzeF6BFpO2gl3bp5tz54Z+CZX642FqXhZcCOZRSwvqqXFcZTARIyhKovAw8YMqBV4ZUJiaIlEOtH872crxSCgT4XMtlJUdMJQatHPYHKuzM+Ch133aV92rGCkkXR+4WDCwLUj+smxz7ysKdKnToH5dvFYO92T5ZOkgD2UURLuTBQe2A4ITjtJvR8mlQnXixeDSI9mtTso1ZIxaVqZBsr78QBNk
 gh3GKgwZ
 QWugq8btPwzZIHt/GR1/4FNwCo7sWi23j5h2pspgRCKK6R2Gg8NvTYuNGJNdDhjJV8mvqinMbpcdxmOKacssysXPNFpkRQz+bFUFVTFfDR2W5mWsFrvpOl1SPIayvbDgNs4qCFY9YjteOarC+ZBShcjwt3ARN0L7KPm1Eu1YH3wIPeCd12sExifKHLrAQIILf9kLH/bHM0QmRI5TShhIZ1Mm6ogyHMHbFOU95exKv2zdJMu7yEWwft0SndJ6WjdEtPNLtaqDIwR5IsqfoNlJ3OL9rihEYtlrhmxrDMDsCUdmvMVruhH7CS4QsbZAXiN3uUjSKqrJaINqjWahBcLO2+8kb6AWmMOgrnKbb2D/jkRL8WKTjbnJmtEfdzmofDJj4MnQhtLOeNuy7iIMWOK2nxDt8OKCvL24MEyYv9gs0hC7dIU6D/IXj4GSYDf37lEpEaPxZW/BslN5IXgM1aCIdu7aeIRvqgRGAu43N48TT/HoP1mnxhs1oIoF1dz8DECbimsn1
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
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index ecd58568aa78..b2907c5cbe7b 100644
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


