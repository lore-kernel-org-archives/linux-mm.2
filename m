Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85F50606A685
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O9lN7vgA
Received: by kanga.kvack.org (Postfix)
	id 945636B05C4; Sun,  6 Dec 2026 21:40:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91D666B05C5; Sun,  6 Dec 2026 21:40:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80BB66B05C6; Sun,  6 Dec 2026 21:40:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4A54C6B05C4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:40:27 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C04651C42D6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:40:26 +0000 (UTC)
X-FDA: 85515633252.21.81C44F4
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0B13B8000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:40:24 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=O9lN7vgA;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611225;
	b=zIWdWfNcxH49qVF4INdIW82p7N3ajUGJLmrmbEjRsedBsrJdzDHZcMUXWHhqSmVJjkKEeS
	1foa0kRV67+tZ4JBFvnlydWk8IZg7RR5aBj5KPQDfAgodug+nhP8Gnko5XrPiDXCpgJF8b
	MLdQKB/frwUkulQ3VZiwNq+3RQeZUDA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=e3HiPIENiM4j53GA3f02cSspAetTt8dJ01QT7qDxEglO+8KIOZACDsrGaSuPNsgdZcBmYP
	iAz+ch7Yl2r4wFnRoQMCnUwj/KHh4gBYGYNtXATQPoNpIUHvzND4Xc1DZfqhnhyK7/rsdm
	Um721al+9OTvSAKBoZj+vA54XVNR1Eg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=O9lN7vgA;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387504e1934so3000888eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611224; x=1797216024; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=O9lN7vgAoATEx+Md/E7p505lZ9ysJksxa5S/Tvryg4268ORCjrcgMnOZ0myp9BUg1n
         FM4yjvBUxtJsec+L8xqFJVcz2u/Sxe+dgFx/OOza268aG/IUjOimBxJJimJVpn0/I3du
         QYr6C+UApB2uEwtadaQt6/SW2LiRuQ2SgibMnt+rVDwWr9WLC96+XluVIgf+SJpXnZ1T
         BaTWq2QWRDZQsZx3CH8p51ohXj0iibCmJun7CdWiwISejCh0wLMU4scCWknx7KkYF9tt
         ZPh6x1WCn8b+k7DxwANqgAVP39qarYUTBgNftELvCXSkO3G0/DoNUT1MAMZHZHc9XK8u
         2uMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611224; x=1797216024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=ODDJzPWGaZIWyZlN+feho6y0UOhXW84leOXrpDihFTSboF1R0Cb8oNYe+72sC1Q+U5
         8C7ZVF3vknE6J1SWjyWqKQzBwQvddkqv72m/Q7nko7qHKLK6dWW8R+w/DX5ABqjpHSUq
         CU1ZtvfQtwri8oBrWR5CNsfRwk9L70zSSVtPkBMT5mM9IUxq4ushjwr12IAiz8CcmRYF
         Ag/KMMox8ZAS/8FjIylFjnzX4mvyLiLfHD+D4s+lsdvFtGMhY3YcTMJiQJTHylMHFYWo
         xqyy62gQtHmSZF8pPv+Y/8CgSFHBHE1V9Hn6FYhPmyqbSUWAgRyHv5xnvRLXQ9E5byYJ
         gkZA==
X-Forwarded-Encrypted: i=1; AL+hErFLybbcdL1J0GWs62//WXXlsV1OnnGAJEHygmVtVKAYY4IQiZzSWUfGxYNEat5D9PRcpySV3QW5Jw==@kvack.org
X-Gm-Message-State: AB4q+uGdCHlE0+jUhD3IFvcBBr+9tKAhengPEsAKWX4ALPM5kdUXWPMw
	3fA5OOzNdRmcQxvPvCUbBuWL1iBWJzFiNmAJNx3l7B+nFMKKiAyQo0dHYjVJ5s6ZWEY=
X-Gm-Gg: AZFdTZf+7ovB5cvq7z++Q55s7K4HlPDIiomjWaqkebDSAkhbHn4EQS4TASUSeVwQSAP
	kK1HsyWxN6lg2GQLUK6jZHLIvT578b+/VxTxzDESwGIXEZd3eK6lN5NRTOP8s48e1h3NX0Eabhf
	GoiZd611X0saXBrH8eGIiTK6gL0MFanjWqRJKbwPqCqSX+SQnuznZmcD9IiRiKPh7zQEr2ZfSaN
	YfKZK+XGCtMnHQD8OgX11J1niLVM7O7epOaBt3oROp8ZrFcSg1PhTk7M75UDO8enlF2+jSmJ4kd
	V6Hz3wWx0FDqU8sKYp9GVrUFYtZbOlqqt2FxN8SQCqRi/M+P2hvApNVwwZpC8Q4loqNBfpQjPXe
	a6zZw0zpLhNQ0aVtjuul0S++kuABwMkfreNyr8+ZTdkd3Bz3kF9AVi4lLPLy56WOE/qOhHfmzKL
	yFmLd5zfSErreEVsoaZ0qmJxFcSXb6AdZjXNcHqhV4Qs3GoFPrRVTlziVK2N8Wt1LUBq5GNtCMq
	pcrpoPtjSfUCfu8/6M+vExXHY6VIDiDiLdok7DaugYnqHFi7byHDblHDucmKK7dJdmIe12lMkh+
	GC56Rx/gBz6/OrY5YLNPL/yfIwI3NFxQ03gRZWdni/ysI8OWkO9+kSxB+v3p8LZ3jZBOLg==
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9697732eec.3.1796611223640;
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.40.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v13 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Mon,  7 Dec 2026 10:35:53 +0800
Message-Id: <20261207023553.4591-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0B13B8000F
X-Stat-Signature: f3pg765598zre8t6incusnkwoyorg8he
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796611224-94704
X-HE-Meta: U2FsdGVkX18Cg0paVnpITs/wyzh6ZV7QYjIRri0pQarYIEbZoW+Pa3sRku76quzhbfr7v3gAsuIyYzpcSP64PS7v1bIhiBMsTbsVwi1ERmQbnIJI5TFuFViNhteL4okjve01fBPmlz6IojE68/oZLkIYS5yAvvPEsbMKbn4RlDivI7MeFXmR2FxkmmECoSRE9rnKR2hwSxcoUosvPZdrlyXE0p6X3Xt3WqQef5kn6k3CNvMh+gLj/gYe4KO5kJSYQjTKy0JhFmIvO7p7nYxyr7UWcWmyKIQjkMG4N+oHaBt7jDt6I6Zq81YZ9niFjGQA+Rqz4jKG7UYpj0JPgF37s5+usbH85BvzsJMfJ5HS6MX1pCDEl00uYjLBFzJt24XEccespNClJ49FDYLidPsP1IOoqXfkrYJzdmTMXAd66qdp0oS5SpDf+FVXzM/Fmrx8xjkeOVrkaVQvudQ9ZhpJd2jdMn/URpenURs9eap5VBhZgkwjMhl37PDQT7+yR/nwn2Z57BI0koBmkcvMITsB2fiZP+lYxFrNQAX5QqzLyTPfgzoWjvv3UFiPYTd6ZjMdtYBr+F1tClcQaBfRcDeEvMSw/U7f11uA0RxR9UJ+F/WfztaTKKxhCsrxfUvxcGlX6xK+BgeCqzMLCvkBch8GB2tVLYHrkIKW/38XuIthG+lRyhUh3qHj0ejqBIxIjDkQjex+lDxmoZ/SyWW75bHn9funI5wtt1nBAQugZwYS2ND8FeI9SOWZo03ArhljCIYLBeE6HipQpXD5nNXGw8F+67GQl5IhWO8I/wiPLA735ZxF14iRZsi71fH2vMZs7WwCXvRjaN0K+6qlPz3BCndNVzr5tMsH1fy9DJ8yX/bqnRie35dN06QQv12Lm9cznMsbmBh3kcOlL+z2qaZnHIqsi2aLGcafxkdLPZXo6GYU4+faqg0pijt2qOji9imvWwNjnk92fDUYqGwAWSBy+lP
 KkNfWf6H
 tynBVIr7H/r8JXH4cNtZyl/nNoW3FZ4xgiWtfOCJkLvMl1pmswsrbfLf1yqf35C0mv3bGzzJcW6GmCOLQxWyGJc4bXeADxfggvzpjPnnI/fnfYlxBWfNnwxAXv2nQ8kdSEaR8AhxD25EzQgP2KDJidFdfGwUTdnYTgn+vAu8xerIgXv1WZ2KDI0Jq4KzA8Zaixjgw5qr2C/AEyNnxu1pY2R9FORYGQUavCfLPz8Q2BLn6v7BP/6MtyHS+ux+Zq6R5LJAZ+MJEurBEh41g14ci5v5oWKQV7/B9hDouAJiOysagVf8VzEQ+Q5kwZKnYH4Yfw72Wp1OO8VN0nfQSvDUZ6hw8TiJH1Tu3tpnPZwhxI1XvJYP3I+HzO31AgN6DMFi+pMUdcGasF9mxnb6qkIbzNsBC+mDIyw8pMvCVoRWtCHkKtGKXIxHppxM9mmfH0AQp1wZEpDgLB6yeNUbTbVEPplAt4NyEoc9LNFZCthxOXk7fn76CktXRfecum/DwD+oUwxivGBkcWyXH0TinkAdikR041kLR0MjWcAbf8nHVrUvHetIXSJ/pxTBbIE8d6WhCsla2VNSUq2cwx9+coDnL8XB+swPDkxyqu7tqUJzOz3bkIN0eHDUjSfy1kmD7ZDBQ9sKbkQ4pvyoZaieddA/jdOwUjXtCkxnjNd+ARPYaiRkMxkmQENvNuxYMLcyIZEiQdttwIxJp5mlwZw7HZKCUD3PQrq8jF1g58aiPiTAcEEffYKm96PTMswswnL51JSQuVLkQg5C+pYC1xJM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5


