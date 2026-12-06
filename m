Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2B06606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkyUHp+2
Received: by kanga.kvack.org (Postfix)
	id DE9D06B05B4; Sun,  6 Dec 2026 17:29:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D73BA6B05B5; Sun,  6 Dec 2026 17:29:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C138E6B05B6; Sun,  6 Dec 2026 17:29:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8CC6C6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:29:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0F943408AD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:29:08 +0000 (UTC)
X-FDA: 85515000018.06.8C73D33
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0C9A4160008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:29:06 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xkyUHp+2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of kmanaouil.dev@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=kmanaouil.dev@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796596147;
	b=loMufC3kIu8OoJrUz+H5JsT732DsdmGEsPqxgg4LCjwUk4d2ObFlq9UjN58SAeYwiAR5Zr
	kVLA7zcUHvTxoH8l9+EIqEyxIpPGIQyIZ6zcaucIMu2qQa68ptbVLODvRwY9KDdX5w/Ijj
	rglXIi/lWXjcIpcDSk5umsnJCVZP56I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796596147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9tu4hwCXbJXSh0zxCyRLAAuKjCuE8TKgpL9mWhK78pg=;
	b=TWN0yDfpMAavT56Gcgjf3MZwHbk7hyuIZ+tdjE19iXJCQ0tghRtgYjTwKIW47Jl59M7zvD
	EKOI4RsoHofVEu0ZMHJ0yUSZg9wdezyhoAoZiuZo75i5+oi66N0C9R7btCsFD0inlOVoWz
	jCFZhRw25knLujcmQZMOcIsVUoIRsuQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xkyUHp+2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of kmanaouil.dev@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=kmanaouil.dev@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so30555855e9.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 14:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596145; x=1797200945; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tu4hwCXbJXSh0zxCyRLAAuKjCuE8TKgpL9mWhK78pg=;
        b=xkyUHp+2X8dWJ+9uwNhptS2Wuywwtel2evNSR7XmoqPYzdgMQm9O8j4XVMCte4SQ29
         H48jM6WoLnJV6mc7xX0BoztH8cLJfRAEbGxm3DoLIENZblo2SBTbw0BJ3UsWt9UlLiNz
         LKsefcvt27FejJRLBE8C9iS1+qMajHdheXI243lixdW51V2v78tCnzbyKcuuWBUWPbld
         V9jbsXmxPRcaHwHja3s3DoITD8bDJsDiMBvBPDEca32Yx11RVOaWOaJU8cJu7vjfWFax
         78Mp6M8C4Rd17HC8aOdkL4Xgakc8Wn/iD0B+W8LJzVVzzNDBi26hiRxpaU/Qcu3BpAK1
         Nyvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596145; x=1797200945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tu4hwCXbJXSh0zxCyRLAAuKjCuE8TKgpL9mWhK78pg=;
        b=KUMFxsMpH0igMdsAmWGlE1ASBel13pFsLcOlDAJ5oQrdpci2bCAdcXo4ZKjIiQbSA5
         jN1yNcOTL+D6qhCZW2cVG8LiUnCKL24woTiOjtpaZEGrG43LgJFcwM+WXeYr9b4X79Ak
         hhIN+m5O//zrOmJtomHLge2VN2bIH3gzTqrZ3Iv0Bnw2ulIzSwJzDVSIGI5+cVeeszW5
         J8aD34BpsyFl9L5iQV/FRKKLEpEOUV+Kl8z3Tydz9fI36KIkk2VJSGC86ufk3BTJcOen
         448vZkNc3+Vd7GmArYWVzdd5e/Rz14ieESkuqI8h47B5Lal1WfZrsiDhd30Gtm+81fWP
         eCxQ==
X-Forwarded-Encrypted: i=1; AL+hErF5r1i4lyOQNxm62He+TE2HdE4naP6ulX7SnfscMXCIf7KfHzXWwKPa0j5T3kxiP4w1yNPze4Q4IQ==@kvack.org
X-Gm-Message-State: APuU4Z8NQ/cGmieceC/IWyH03kkhZZYo387vDhtOmjLFm1U8sUL1xPZl
	j5javRT00KLIZH/TgXDqhr/JFl+3RitCS+7DmtfEIr7JDvO9CUJRXIcQ
X-Gm-Gg: AZFdTZdar1Knaff9plz4NbzozSKCGhr5Qq0uxPkcvxV6VBhyVz0yydmmfjqJylxuE/6
	bbjSZH04f3f3qPHCp1wY3RFIcnmIjFmgZ+8DizkxqhajJQp6RPF3RyllLAQ1/bdRG+SMmNWatpL
	34tk1RyqElQjapttbYUKdGZpRIKPfd3vJiDzfvB6ufiMn8Py8h8QmbzQOvImlK/uc3sI3K879/a
	Oi1u7CKwmXWKvSFQqqVk4hMK8ftYdDUSHMCZsMWsqjJUXbayyxpG3+RQZBzkFCuNZOni9xCfNBg
	67FXDSKkKcU/oHJxIJZNVyWtGImV8lBFTvQoIdcA8XTwTj+gNq6ndkZw6/NW0l0pwKQ3OPXt5hi
	/xy+Jve/WkS1Da7h3yY7+wgtD+i3D992qkXMJG0Ut2qtviiy62aPse/Rv6acw8uqCjzECOkRHGb
	n8Fo35MakzeQ6KMyJWe7NKF1L1hY47g/YSYQvUvDtqq0ug/7QOntgSSyvuB92Un+R7P5uVxWJlh
	zdL7vlXpnmEdhvk7gJo/8U/83FCrTBaPqgTE5sUxhdngIf1l31z4KuuZ3LTmmJQAgrl+50rcDM9
	KZvM7vefNS/avhkFAxQsFD22hVUXq1+quKcpsFBmhuaBX3AG1P/TJwSHYS1lqgOIfLiwZZ6tsid
	8PKw1p3VCb0TKKcdlwvL7E1Lwg7G8J/31+Zu62JrzTRhmdAGe
X-Received: by 2002:a7b:ce90:0:b0:4bb:68cc:7b94 with SMTP id 5b1f17b1804b1-4bbe1a09b5fmr183644765e9.18.1796596145166;
        Sun, 06 Dec 2026 14:29:05 -0800 (PST)
Received: from localhost (cmbg-18-b2-v4wan-177961-cust235.vm17.cable.virginm.net. [77.102.11.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm19660482f8f.7.2026.12.06.14.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:29:03 -0800 (PST)
Date: Sun, 6 Dec 2026 22:29:01 +0000
From: Karim Manaouil <kmanaouil.dev@gmail.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Shivank Garg <shivankg@amd.com>, 
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Frank van der Linden <fvdl@google.com>, 
	Teja Vojjala <tejavojjala@google.com>, Pravin Tamkhane <pravintamkhane@google.com>, 
	Kinsey Ho <kinseyho@google.com>, Wei Xu <weixugc@google.com>, 
	Matthew Wilcox <willy@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, 
	Vinod Koul <vkoul@kernel.org>, Bharata B Rao <bharata@amd.com>, SeongJae Park <sj@kernel.org>, 
	David Rientjes <rientjes@google.com>, Xuezheng Chu <xuezhengchu@huawei.com>, 
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Dave Hansen <dave.hansen@intel.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Rik van Riel <riel@surriel.com>, Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>, 
	Fan Ni <nifan.cxl@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Nathan Lynch <nathan.lynch@amd.com>, Frank Li <Frank.li@nxp.com>, 
	Dan Williams <djbw@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Mike Day <michael.day@amd.com>, dmaengine@vger.kernel.org, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, Frank Li <Frank.Li@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy
 driver (dcbm)
Message-ID: <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-5-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201141259.2124188-5-daniel1.byrne@intel.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ukzbwjecmstaahch7i4jirtwsa5f3xc6
X-Rspamd-Queue-Id: 0C9A4160008
X-HE-Tag: 1796596146-188540
X-HE-Meta: U2FsdGVkX19vmypSV6MA3v0hZw0smqJKHB1oSoTxUtfls5+pyDYof7JNMpBJG7Lx23guEzw0cl4/cyzPGUgAB9Bk6YDSGwNJKhQTCO3I1Py7h+8oEQ5fVmu0knK9fX9TJnJG1L4eEbvtVEKSlaNXgU5dDr/G2Bh8FO38D6CQ5G6cj232dNKYyhQDsHhlXqjcl3pP78agMSfPzIwsAAtiigdvH4pBf1N1srK2ngDgqp47y+KosmlnK3Pxa96gDTXeYFqD6kqMIjk/FRizrsR4Ajtii/CTZmHXZgI7/9U/BH+cqQ8zaBVkqAV1f+KXGn+stRx+2heWe087fB3FkoWJcC3f/qxqn0/bwPcrk20trXgyRD5VqBD5oelfrR3joePj6FEHLMyj6VbFlObpueNK9kDzymeNV4Rw4NeJXQxHISlWoMyfObmWnYeqy7YTrjMFVxTE3ve8O2OKogp2SarDz9J3Xmj+p8q/nWEa4k8cc+3w39gBz0+Wl1r97YvxQPgTsPhszOcjP6xScLoHotz/7X/Dv7dcNJUY3iVHJAZ6SMaNA6c+YcLRG/BjO0de57t/PPfDJQAxmykQCF+2P2BBIj95oIZ0NmJ2wKVgwWsKkasCOF2ybovvfYju8ugne9DxWJrXuWrW7GZhub6n0d/hUHwnKnSsRlaaawFXBH8lJlE0bhp0nb5JTRLLjikx3aH2XKIfZ2uc1Jetp1FJf2Vw2S01O3fsSiDKNfHO0Q/r6vQ5KWGn/IdM0ulzJ1lraLQ7x2h7OT69zJijpYZff4FF/6XSaalLhdzA0WhUERQ3lSiTtP0fZxzDUSp8DDE8Kdfjhf7HWWnhsnH8ewvFOeIJw9Pk84pulGBijigzUWvP6f6rOH4OxOmrS91mT9g5e1nB/obu8IRQdKd/8gJGdO/YIXbpfXiMAzIsRsQussWI2yCUPfjFpX8ZCOFWq5/4v9uiqBFtFexARKtUIHnSKTK
 T6SUF5xy
 0r+EVu8WSZuuNwsCgBOhdYYaxJIHddYMrt8uVrBAjLoy/mZ++1Sexx6YUN/aocOZ/vfbiWEOkYIE5n/5v5cCu6mIxcPuyL/nRvVm0JiteWnoBjAUBb1Tb737uiQ3vzs3fuKxxlJx+0UwV0HGwgAkAnhzjdqAhGV4oY7tTGk0rRRbwxQPy9DGuvD1/Npk79zzCXlEG4gpjKyxLXDQiFgRK4ZXGwNRdlTypunnp2RBIdr4gRPpVOntgD6zPEGl7gyH4kZetMHkd9jQOX3w7c4B79V0t2elw8KSh9gCkqEe/Ws5y320BE49SamS68W77HXwGbjqhuhevHY67XSahV3/GgBT0SRIFb1XupziIS4kI5L12VW8MUmnJMOdY+n7tTjuqG5jAi00UQniVpuXCOROtwS/1pPSHt5BH5ybwkNal+v8XFQGC5c6+PPJ8FWaRKeDLmB822yXnh13OiCcyIEjr8g6Mwvn/nUCoSR3Uqem+6/gEFzCvoC1DN9otWf3dZiHXL42ltuRPAC9OQvoHoTUbMPTD04Rk48sHrh6axuxV3krbXh99EDpKpZmw/Ya6dJP3htUw39uv1TU4WynG2u1Bztu1FjORkBIcbE4H9ABMY4eBMUrEKp+kH/sA/SLKUyp512VNqfZIeBkeWQCvmFSgwZU3YxuVF8BJsPjxfV7Wz/kjihnNDo/j56AZ0ceSMzXOcEeEx1154Zgb4ipDkyuPCkCndPdE50xYKc6vbUU66jrHDumHvcTWq6cjntLyxQ4qyZMnkOdy51t4B5t/btrfA96EhpXUqNjch2UvJF6rJsA6NYvxDCFQ4XkyAoe2xZqnQZ+oNczdapTNIXtJDlRNGeTZaOoZokvhanDL8zqpOevLHBA60VzZF0PyYvUwkpBR1nQ9PWgOy7KMCV0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Thank you for the patches.

Do you have some numbers with these patches? Preferably with a
breakdown.

Patch 4/10 is very similar to my first offload attempt (which I didn't
share here). In my personal experience, there were several performance
issues with this DMAEngine API for large volumes of 4KiB pages.

1) There are several allocations here which adds up to the latency.
The sgtables and the descriptors, including dmaengine_prep_dma_memcpy()
which allocates the struct dma_async_tx_descriptors and the submit which
allocates the IDXD hardware descriptors.

2) Completion is really inefficient as there are potentially several
context switches involved.

I tried to address them with a new implememtation that did two things:

1) Directly pass folio lists to the driver and collapse
dma_async_tx_descriptors and the IDXD HW descriptors, or IOW, bypass
the bridge. Directly allocate all the HW descriptors you need at once
and directly fill up the DMA address fields.

2) Polling instead of IRQ, but that required changing a bit the API.

I got much better numbers after that, but I never had the opportunity to
finish the work and send something because I eventually lost access to a
DSA-enabled machine.

I have attached my patch to this email. Please check the code and let me
know what you think of this direction. Also Shivank could comment on that.
Please beware this was very experimental code and very hand-written :)

Thanks
Karim

-- >8 --
From: Karim Manaouil <kmanaouil.dev@gmail.com>
Date: Tue, 9 Jun 2026 03:52:02 +0100
Subject: [PATCH] dmaengine: idxd: introduce accelerated folio-copy offload

Signed-off-by: Karim Manaouil <kmanaouil.dev@gmail.com>
---
 drivers/dma/Kconfig          |   1 +
 drivers/dma/idxd/Makefile    |   2 +-
 drivers/dma/idxd/folio_dma.c | 370 +++++++++++++++++++++++++++++++++++
 drivers/dma/idxd/idxd.h      |   6 +
 drivers/dma/idxd/init.c      |   9 +
 5 files changed, 387 insertions(+), 1 deletion(-)
 create mode 100644 drivers/dma/idxd/folio_dma.c

diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
index ae6a682c9f76..da9ddebe145a 100644
--- a/drivers/dma/Kconfig
+++ b/drivers/dma/Kconfig
@@ -306,6 +306,7 @@ config INTEL_IDXD
 	depends on PCI_PASID
 	depends on SBITMAP
 	select DMA_ENGINE
+	select MIGRATION_COPY_OFFLOAD
 	help
 	  Enable support for the Intel(R) data accelerators present
 	  in Intel Xeon CPU.
diff --git a/drivers/dma/idxd/Makefile b/drivers/dma/idxd/Makefile
index 9ff9d7b87b64..18ce06af101a 100644
--- a/drivers/dma/idxd/Makefile
+++ b/drivers/dma/idxd/Makefile
@@ -4,7 +4,7 @@ obj-$(CONFIG_INTEL_IDXD_BUS) += idxd_bus.o
 idxd_bus-y := bus.o
 
 obj-$(CONFIG_INTEL_IDXD) += idxd.o
-idxd-y := init.o irq.o device.o sysfs.o submit.o dma.o cdev.o debugfs.o defaults.o
+idxd-y := init.o irq.o device.o sysfs.o submit.o dma.o folio_dma.o cdev.o debugfs.o defaults.o
 
 idxd-$(CONFIG_INTEL_IDXD_PERFMON) += perfmon.o
 
diff --git a/drivers/dma/idxd/folio_dma.c b/drivers/dma/idxd/folio_dma.c
new file mode 100644
index 000000000000..7baeb160f3fd
--- /dev/null
+++ b/drivers/dma/idxd/folio_dma.c
@@ -0,0 +1,370 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Author: Karim Manaouil - k.manaouil@gmail.com
+ *
+ * Edinburgh, 2026
+ *
+ */
+#include <asm/rdtsc.h>
+#include <asm/tsc.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/device.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/dma-direct.h>
+#include <linux/dmaengine.h>
+#include <linux/latency.h>
+#include <uapi/linux/idxd.h>
+#include <linux/migrate_copy_offload.h>
+#include "registers.h"
+#include "idxd.h"
+
+
+/*
+ * if IOMMU is in passthrough mode with cmdline having iommu.passthrough=1,
+ * then we don't have to call dma_map_*().
+ */
+#define IOMMU_PT
+
+static bool idxd_migrator_enabled = false;
+
+static struct idxd_wq *wqs[MAX_NUMNODES];
+static size_t nr_wqs;
+
+static DEFINE_MUTEX(idxd_lock);
+
+static inline void advance_list_head(struct list_head **head,
+		unsigned int nr_pos)
+{
+	int i;
+
+	for (i = 0; i < nr_pos; i++)
+		*head = (*head)->next;
+}
+
+static struct idxd_desc *__get_desc(struct idxd_wq *wq, unsigned int idx,
+		bool batch, int cpu)
+{
+	struct idxd_desc *descs = batch? wq->batch_descs: wq->descs;
+	struct idxd_device *idxd = wq->idxd;
+	struct idxd_desc *desc;
+
+	desc = &descs[idx];
+	desc->cpu = cpu;
+	desc->dma_completed = false;
+
+	if (device_pasid_enabled(idxd))
+		desc->hw->pasid = idxd->pasid;
+
+	return desc;
+}
+
+static inline dma_addr_t get_compl_addr(struct idxd_wq *wq,
+		unsigned int idx, bool batch)
+{
+	dma_addr_t base = batch? wq->batch_compls_addr : wq->compls_addr;
+	struct idxd_device *idxd = wq->idxd;
+
+	BUG_ON(!batch && idx >= wq->size);
+	BUG_ON(batch && idx >= wq->num_batch_descs);
+
+	return base + idxd->data->compl_size * idx;
+}
+
+/*
+ * Only accepts multiples of 2 for now
+ */
+static noinline int submit_folios(struct idxd_wq *wq, struct list_head *dst_folios,
+		struct list_head *src_folios, unsigned int len, bool batch)
+{
+	u32 flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR;
+	struct folio *folio_src, *folio_dst;
+	unsigned int batch_size, nr_descs;
+	struct idxd_desc *descs;
+	void __iomem *portal;
+	struct device *dev;
+	int i;
+
+	dev = &wq->idxd->pdev->dev;
+	batch_size = min_t(unsigned int, wq->size, wq->max_batch_size);
+
+	folio_src = list_first_entry(src_folios, struct folio, lru);
+	folio_dst = list_first_entry(dst_folios, struct folio, lru);
+
+	memset(wq->hw_descs, 0, sizeof(*wq->hw_descs) * len);
+	memset(wq->compls, 0, sizeof(*wq->compls) * len);
+
+	/*
+	 * Phase 1: prepare descriptors
+	 */
+	for (i = 0; i < len; i++) {
+		struct idxd_desc *desc = __get_desc(wq, i, false, -1);
+		struct dsa_hw_desc *hw_desc = desc->hw;
+		dma_addr_t hwaddr_src, hwaddr_dst;
+		dma_addr_t compl_addr;
+
+		BUG_ON(folio_size(folio_src) != folio_size(folio_dst));
+#ifdef IOMMU_PT
+		hwaddr_src = PFN_PHYS(folio_pfn(folio_src));
+		hwaddr_dst = PFN_PHYS(folio_pfn(folio_dst));
+#else
+		hwaddr_src = dma_map_page(dev, &folio_src->page, 0,
+					  folio_size(folio_src), DMA_TO_DEVICE);
+		if (dma_mapping_error(dev, hwaddr_src))
+			BUG();
+		hwaddr_dst = dma_map_page(dev, &folio_dst->page, 0,
+					  folio_size(folio_dst), DMA_FROM_DEVICE);
+		if (dma_mapping_error(dev, hwaddr_dst))
+			BUG();
+#endif
+		compl_addr = batch ? 0 : get_compl_addr(wq, i, false);
+
+		idxd_prep_desc_common(wq, hw_desc, DSA_OPCODE_MEMMOVE,
+			      hwaddr_src, hwaddr_dst, folio_size(folio_src),
+			      compl_addr, batch ? 0 : flags);
+
+		folio_src = list_next_entry(folio_src, lru);
+		folio_dst = list_next_entry(folio_dst, lru);
+	}
+
+	nr_descs = batch ? DIV_ROUND_UP(len, batch_size) : len;
+
+	if (batch) {
+		dma_addr_t hw_descs_addr = wq->hw_descs_addr;
+		unsigned int blen, nr_remaining = len;
+
+		memset(wq->hw_batch_descs, 0, sizeof(*wq->hw_batch_descs) * nr_descs);
+		memset(wq->batch_compls, 0, sizeof(*wq->batch_compls) * nr_descs);
+
+		for (i = 0; i < nr_descs; i++) {
+			struct idxd_desc *bdesc = __get_desc(wq, i, true, -1);
+			struct dsa_hw_desc *hw_bdesc = bdesc->hw;
+			dma_addr_t bcompl_addr = get_compl_addr(wq, i, true);
+
+			blen = min_t(unsigned int, batch_size, nr_remaining);
+
+			idxd_prep_batch_desc(wq, hw_bdesc, hw_descs_addr, blen,
+					     bcompl_addr, flags);
+
+			hw_descs_addr += sizeof(struct dsa_hw_desc) * blen;
+			nr_remaining -= blen;
+		}
+	}
+
+	/*
+	 * Phase 2: submit descriptors
+	 */
+	descs = batch ? wq->batch_descs : wq->descs;
+
+	portal = idxd_wq_portal_addr(wq);
+	/* Flush the writes before DMA for coherence */
+	wmb();
+	for (i = 0; i < nr_descs; i++) {
+		struct idxd_desc *desc = &descs[i];
+
+		iosubmit_cmds512(portal, desc->hw, 1);
+	}
+
+	wq->nr_descs_in_flight = len;
+	wq->in_flight = true;
+
+	return 0;
+}
+
+static noinline int poll_completions(struct idxd_wq *wq, bool batch)
+{
+	struct idxd_desc *descs = batch ? wq->batch_descs : wq->descs;
+	unsigned int len = wq->nr_descs_in_flight;
+	unsigned int batch_size, to_complete;
+	unsigned int completed = 0;
+	int i, rc = 0;
+
+	batch_size = min_t(size_t, wq->size, wq->max_batch_size);
+	to_complete = batch ? DIV_ROUND_UP(len, batch_size) : len;
+
+	while (completed < to_complete) {
+		for (i = 0; i < to_complete; i++) {
+			struct idxd_desc *desc = &descs[i];
+
+			if (desc->dma_completed)
+				continue;
+			if (!READ_ONCE(desc->completion->status))
+				continue;
+			if (desc->completion->status != DSA_COMP_SUCCESS) {
+				pr_err("descriptor %i failed %u\n", i, desc->completion->status);
+				rc = -EIO;
+			}
+			desc->dma_completed = true;
+			completed++;
+		}
+		cpu_relax();
+	}
+
+#ifndef IOMMU_PT
+	struct device *dev = &wq->idxd->pdev->dev;
+	for (i = 0; i < len; i++) {
+		struct idxd_desc *desc = &wq->descs[i];
+		struct dsa_hw_desc *hw = desc->hw;
+
+		dma_unmap_page(dev, hw->src_addr, hw->xfer_size, DMA_TO_DEVICE);
+		dma_unmap_page(dev, hw->dst_addr, hw->xfer_size, DMA_FROM_DEVICE);
+	}
+#endif
+	return rc;
+}
+
+static int idxd_copy_folios(struct list_head *dst_folios,
+		struct list_head *src_folios, unsigned int len,
+		bool batch, int nid, struct completion *completion)
+{
+	struct list_head *src_list = src_folios;
+	struct list_head *dst_list = dst_folios;
+	unsigned int submitted = 0, to_submit;
+	struct idxd_wq *wq;
+	int rc, wq_idx = 0;
+
+	/*
+	 * Batching requires careful handling of the number of descriptors.
+	 * Disable it for now.
+	 */
+	BUG_ON(batch);
+
+	while (submitted < len) {
+		wq = wqs[wq_idx % nr_wqs];
+		BUG_ON(!wq);
+
+		if (wq->in_flight) {
+			poll_completions(wq, batch);
+			wq->in_flight = false;
+		}
+
+		to_submit = min_t(size_t, wq->size, len - submitted);
+
+		rc = submit_folios(wq, dst_list, src_list, to_submit, batch);
+		if (rc)
+			return rc;
+
+		submitted += to_submit;
+		advance_list_head(&src_list, to_submit);
+		advance_list_head(&dst_list, to_submit);
+		wq_idx++;
+	}
+
+	for (wq_idx = 0; wq_idx < nr_wqs; wq_idx++) {
+		wq = wqs[wq_idx];
+
+		if (wq->in_flight) {
+			poll_completions(wq, batch);
+			wq->in_flight = false;
+		}
+	}
+
+	if (completion)
+		complete(completion);
+
+	return 0;
+
+}
+
+static int folios_copy_dma(struct list_head *dst_list,
+		struct list_head *src_list, unsigned int nr_folios)
+{
+	int ret;
+
+	if (!mutex_trylock(&idxd_lock))
+		return -EBUSY;
+	ret = idxd_copy_folios(dst_list, src_list, nr_folios,
+			false, NUMA_NO_NODE, NULL);
+	mutex_unlock(&idxd_lock);
+
+	return ret;
+}
+
+static struct migrator idxd_dma_migrator = {
+	.name = "idxd",
+	.offload_copy = folios_copy_dma,
+	.owner = THIS_MODULE,
+};
+
+static int idxd_fast_drv_probe(struct idxd_dev *idxd_dev)
+{
+	struct device *dev = &idxd_dev->conf_dev;
+	struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
+	struct idxd_device *idxd = wq->idxd;
+	int rc, node;
+
+	if (idxd->state != IDXD_DEV_ENABLED)
+		return -ENXIO;
+
+	mutex_lock(&wq->wq_lock);
+	if (!idxd_wq_driver_name_match(wq, dev)) {
+		idxd->cmd_status = IDXD_SCMD_WQ_NO_DRV_NAME;
+		rc = -ENODEV;
+		goto err;
+	}
+
+	wq->type = IDXD_WQT_KERNEL;
+
+	rc = idxd_drv_enable_wq(wq);
+	if (rc < 0) {
+		dev_dbg(dev, "Enable wq %d failed: %d\n", wq->id, rc);
+		rc = -ENXIO;
+		goto err;
+	}
+
+	wq->in_flight = false;
+
+	node = dev_to_node(&idxd->pdev->dev);
+	wqs[node] = wq;
+	nr_wqs++;
+
+	idxd->cmd_status = 0;
+	mutex_unlock(&wq->wq_lock);
+
+	mutex_lock(&idxd_lock);
+	if (!idxd_migrator_enabled) {
+		rc = migrate_offload_register(&idxd_dma_migrator);
+		if (rc) {
+			mutex_unlock(&idxd_lock);
+			return rc;
+		}
+		idxd_migrator_enabled = true;
+		pr_info("idxd: folio dma migrator is enabled\n");
+	}
+	mutex_unlock(&idxd_lock);
+
+	return 0;
+err:
+	wq->type = IDXD_WQT_NONE;
+	mutex_unlock(&wq->wq_lock);
+	return rc;
+}
+
+static void idxd_fast_drv_remove(struct idxd_dev *idxd_dev)
+{
+	struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
+
+	mutex_lock(&wq->wq_lock);
+	__idxd_wq_quiesce(wq);
+	idxd_drv_disable_wq(wq);
+	mutex_unlock(&wq->wq_lock);
+
+	mutex_lock(&idxd_lock);
+	migrate_offload_unregister(&idxd_dma_migrator);
+	mutex_unlock(&idxd_lock);
+}
+
+static enum idxd_dev_type dev_types[] = {
+	IDXD_DEV_WQ,
+	IDXD_DEV_NONE,
+};
+
+struct idxd_device_driver idxd_fast_drv = {
+	.probe = idxd_fast_drv_probe,
+	.remove = idxd_fast_drv_remove,
+	.name = "fast",
+	.type = dev_types,
+};
+EXPORT_SYMBOL_GPL(idxd_fast_drv);
diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
index c654fc6ee434..9da1af55a63c 100644
--- a/drivers/dma/idxd/idxd.h
+++ b/drivers/dma/idxd/idxd.h
@@ -81,6 +81,7 @@ extern struct idxd_device_driver dsa_drv;
 extern struct idxd_device_driver idxd_drv;
 extern struct idxd_device_driver idxd_dmaengine_drv;
 extern struct idxd_device_driver idxd_user_drv;
+extern struct idxd_device_driver idxd_fast_drv;
 
 #define INVALID_INT_HANDLE	-1
 struct idxd_irq_entry {
@@ -235,6 +236,10 @@ struct idxd_wq {
 	u32 max_batch_size;
 	u32 max_sgl_size;
 
+	bool in_flight;
+	struct idxd_desc *descs_in_flight;
+	int nr_descs_in_flight;
+
 	/* Lock to protect upasid_xa access. */
 	struct mutex uc_lock;
 	struct xarray upasid_xa;
@@ -436,6 +441,7 @@ struct idxd_desc {
 	int id;
 	int cpu;
 	struct idxd_wq *wq;
+	bool dma_completed;
 };
 
 /*
diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index f1cfc7790d95..1fe6f03748d9 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -1353,6 +1353,12 @@ static int __init idxd_init_module(void)
 	if (err < 0)
 		goto err_idxd_user_driver_register;
 
+	err = idxd_driver_register(&idxd_fast_drv);
+	if (err < 0) {
+		pr_err("error registering fast drv\n");
+		goto err_idxd_fast_driver_register;
+	}
+
 	err = idxd_cdev_register();
 	if (err)
 		goto err_cdev_register;
@@ -1372,6 +1378,8 @@ static int __init idxd_init_module(void)
 err_debugfs:
 	idxd_cdev_remove();
 err_cdev_register:
+	idxd_driver_unregister(&idxd_fast_drv);
+err_idxd_fast_driver_register:
 	idxd_driver_unregister(&idxd_user_drv);
 err_idxd_user_driver_register:
 	idxd_driver_unregister(&idxd_dmaengine_drv);
@@ -1384,6 +1392,7 @@ module_init(idxd_init_module);
 
 static void __exit idxd_exit_module(void)
 {
+	idxd_driver_unregister(&idxd_fast_drv);
 	idxd_driver_unregister(&idxd_user_drv);
 	idxd_driver_unregister(&idxd_dmaengine_drv);
 	idxd_driver_unregister(&idxd_drv);
-- 
2.39.5



