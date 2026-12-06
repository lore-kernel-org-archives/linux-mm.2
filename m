Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EEDC606A334
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=V7+W0QUd
Received: by kanga.kvack.org (Postfix)
	id B531F6B00EF; Sun,  6 Dec 2026 03:49:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADC896B05B1; Sun,  6 Dec 2026 03:49:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A4AC6B05B2; Sun,  6 Dec 2026 03:49:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 68E706B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:49:17 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9A84F140291
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:16 +0000 (UTC)
X-FDA: 85512933912.24.4C5D691
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf09.hostedemail.com (Postfix) with ESMTP id D23D9140002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:14 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=V7+W0QUd;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546955;
	b=dUw7dleKwpUEBDgy762MtjeUplflziuCZe4bRWOLufyYVuslhRBeB5DYC29s8mXCwxv8rN
	o2FcjvBg2xEsEpPOIddc2l2iTGKZVj+ff3YEB3w04boaOPvNGF4oWeMWkWv224argo0tda
	ZLchUH/TN+3vZ/thnDthTtIsQPTEGNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546955;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
	b=YTO0WBhwZRPXxlOoJB8OTF0jTxrYbbylVRwoXAJoU5i8/FimHV6zjyWmdswlAtBR0rLeuN
	WPBQP2a2KrZAk/1G7VmZfwsBdqoU3D8Fq8cESSbr+i69KezCAFZlevXMw8j2ItbE/4pO/2
	DqkzFD3YaczK8zj0m76faoMCUaQSUTQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=V7+W0QUd;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386d1859e1cso2291621eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546954; x=1797151754; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
        b=V7+W0QUdgwpQh02YVBVpUGu3ZuGu09S6CxknWKQkugmijyOxIyL8boB+qEkBTZVm9f
         vDrFn+73iIA9jX38Tpi9BooDzbGAt2/SeUoyhHSRncP2dgliNypfznIhxCU4xPvn84i1
         pQzmN0nc5xXwIGR0HfmF1nS9XGhZJHfywNIi4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546954; x=1797151754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
        b=uJph/NkMIR8fGD7Hz2dEXHaBxGgW9wzyf96hGc2k5S004VcWjqo087bfzSB6FgbWoa
         KGo8Qc92daZZrB0pYCxwtlTLUFjEx2uOa5xUxfvp4L5a7hq5Blql4ZL24zfddLl41fWn
         YYHXfOPqA9YDczMkfxwDX/4uVEWnPAd1yQ8rtlwwcGDW8/iYEyrfTSg/AnvkySc78FMr
         QxRLtR8s1J0PpEPFdGGANI11o8bN509o+3hqQzs10JPWjewKhtRggeG87TPR9O69oMO1
         73UKR6+TyymfZty6XwwfPdjUsCjAK3QPpOq54s4eGltAvxK7cc3NJrOor3l31+nIV+fI
         F9ng==
X-Forwarded-Encrypted: i=1; AL+hErG43wDZwqEPDs0uOPbZTkfWFjDzIdv4yg0OczjdeLhzXY4YhdbWntvX7CZd53AuCnNf/1slG5Tb0g==@kvack.org
X-Gm-Message-State: AB4q+uH9vPDs7k/3yDnWkpAP42Y7IXfzix/txieVeB9R8WbfDu4pww8F
	7bUzlp5eUwpOtzig0/ZDA1UcMfYsj/3OCrV5ADdCWW5kMegEZ0R01pNkCxTm/lw3WA==
X-Gm-Gg: AZFdTZcqBYGcErqNsRPXCIIOm+ov/Cl5kGv2VAABW81N0QDkhYK3SjknodEvM8P5you
	MPFWy0aZxZ7VNhEMTCKOLSbFFJt4Nl3iOH9XG6W0YVUBuSwRNFp0a8cCXfpUC57yRGjRblRZQoZ
	0cvLFXlRr3iU7sjrkhes2mSrRf+4k5mj1HeiiSQdx8GIZAuklWRtTT+vH/pqWknqb4sVHBTMJSE
	aLmKLBWLOhb4CRvkQL8WGN368KXyVcyJQ06oPulT1vVfbJ+bEK0DW+eakkwy7zDTm6eWDWPqxDC
	nv9WIsRUtW+EvbMxGeUjjXIhGHRQDVaVp0DaEzLNPJkRcU++tRa9mKhj6uzpOHeBfyNAHd01Vgx
	5zQDjk/TnuAAWHYlQUnXxgdKAJYTOi7rjRcYjdqwzcNtGkahQ7RgcB1wULAS7wa68hnSSRMdgGa
	MASzJE3mnC20AZUCcbNh5gq1//oalkb7ZPQjSiJEDUSrDbF0V3Lof8c4SM/J8GGpb7fQKro3G5v
	OfeXQcAYnaUAKoutqJmEBQ8i8mJEIvy90bMZCeZtlJUezaOz7W5gMJdtcJbfMbiHVKEix6lpMeS
	4IhcDn0obKT39Ui+ZTtt6/Uwh3/2p4JbDsyRLZw00haukwcfaQQ68RaSid9x23Pqr/3runH+U3k
	KETePn/DhtpwNBvyvgto=
X-Received: by 2002:a05:693c:80dc:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38742cf7f94mr10594289eec.6.1796546953549;
        Sun, 06 Dec 2026 00:49:13 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:13 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v2 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Sun,  6 Dec 2026 17:48:49 +0900
Message-ID: <20261206084905.2849666-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: D23D9140002
X-Rspamd-Server: rspam03
X-Stat-Signature: qq8oxbcm6m8zhn96exce9pg5mixw93ty
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796546954-301131
X-HE-Meta: U2FsdGVkX18KBGMPIRMncj6kcPvRg/Z+sEAs/4HChgy0q9J0CtgjdIjkMhJvGzKTIn2U4Ncbin38eV22OIy/7Tq6Xzkg0/TvqQoQeSPxR6bAJLSFkj2kaVqHn1rO1biGlK3kP4QsUWzQ9R6P250xIJlh+A5pCDe4XIKHoOpkC7asUvlxFBJIPAG4MiXTpSnl/4NhdmGhCExb+4tTywsRWEvVyPaNj6D9VPzbM0SEk51GUwqR7arMhipFSgWftqffU8+2eVXOOX+nJFbbUZFwYVZf6s+g3K+y60cGXPbI+GRcEsJMbiFx7s0Fr2FbHmlVCVQihdOZSAan1XOhE0Gm1XdOkbzJ24vTVJSTsH+CQ8dz01FVoShiDk/6ZR/iL7XhKGkv4P+KdICsW1lU9wGQraOEdw13s/v+YToeqz21MHXaqCHQv6VIpo85x5OvWaLdy3hYwyxpdqCERLz3ZlRh+8tjuIua+XWmrXV9eDvEEDtc65gyslkEObftkaqu3P0W9qPs6xpBW7jVZ4yjXR7Mex8HF7PsMFyIXkqvqWlYf5xChhrMQS73zxGPBhMXAhRvRbn9ugSbEbtSAsp6Zm4LDYmhRYkj9rwazM3QVG+iRLEIyCTEqwtbiTMCQMUgR07Q5+WyxpRL+ljFEgaX5xUulTxbofjSKIcWNP0vol6vNLE4i1ISpvQNieex77G3Fzu8Mbn7Qbs8hil42YRXJCR6hk0Gah2cmsE47z+gdwlcbnIFxTF2p8J17AEN2asf7HR6LlrQtxMz3uCDFRBEZUSGqcd+NBWXs+C3v9eii+cL6ZjRLoyVwuTUuM+Xk+kzEMqU2ak+wfBV4msQiUP6Yu6c54b7ZFiHBR56oRM64YxkJsQASsHZ/pjHfIso1UgfrC/wd5phup3eVYzTvZrvwef/EMBLj/4u/OzyhXqw1B+zVWSufvRYXrqO07RA3MS6rpslj4b/KUauy2T5Xoe6+5/
 /ofDJLfK
 LX7UsT8VEED472qpqeTMVQ1GOLCl1qCsO2ShMkb8B77IGT8YQjs9LL3wGL/R4vRHSYWqxNuQddyLu5a52PS46g5vA6qkh1TsROSJNQsY8q03yllLlAuh0SeGCZj0TY8qflX0kskM93/yOGrFYMos2UQayoMcVwX68JTOU9qzSIIEkRRR0zC9bqKzZKyQmnoIVfT8SlIl09QCcZvDRh/Df+/joXivAAA3b7bqXsY0tonaPtRucYbewbghkVkN3sHX7t23ksb5GIBXifCBwt9QDE5nAuwg2VlV5jSvK79EUGDLniTL4hA+mw7nNgIFW9oEvwT3W5pLlhzX+Y1vBlomzXTG4AMK42yzTMvAr2fT2bY8wDKM31XZgeUQPSSmwHPrCByxfjl+A5tILaEnJFqp9/yQ9gvFwODE4xWbnnyhqIg0d4ofQBnBK4Jfz048Vau9Iu2XqUFT9KaUIyMsiQjGc0Jzg6m8pr4F6WNu6XIH2jgO708jpalThilJ73f8Vtfa75NIGyqqnyxqpS1OzAon+3tG01hIFgmGmrRl4q650BFENbEZkF2If8PYDmqIxq1ny3pGe3IHlsjCIh/oiAUjiYD0RwYtZWst+KZCNSwj676uTXPQUWFhheZQFLXZP4c4cLq6O8awpGO70dmym4oeexudsqEKmMuJrNMenRTTpShBxj9L9yMbq35b+PpH02BsrMN3DMU/kxZ3R91PWzDepedF1/4Qm7qf28tlp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

v1 -> v2:
- added a dynamic exponential backoff to deferred compaction
- updated kernel doc and documentation
- re-shuffled pool members to avoid cache line sharing (Sashiko)

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  45 ++++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 167 +++++++++++++-------
 6 files changed, 173 insertions(+), 54 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog


