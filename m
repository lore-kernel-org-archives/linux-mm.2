Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CB84606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=UipjQ09w
Received: by kanga.kvack.org (Postfix)
	id 54FBE6B05F7; Thu, 17 Dec 2026 17:31:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 501716B05F9; Thu, 17 Dec 2026 17:31:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F0886B05FA; Thu, 17 Dec 2026 17:31:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EB5A6B05F7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:46 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9B8B58038E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:45 +0000 (UTC)
X-FDA: 85554923370.07.116AC16
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	by imf02.hostedemail.com (Postfix) with ESMTP id BE39080016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=UipjQ09w;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.48 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546703;
	b=d/QwMVP7F1V0TtPrFZcvxWB9nGDFVihUQXw5a8U2S8aSPsVAoeoCq71KrCLozhEMtoAG7u
	NCjAsEXGRzUJYGu8hYdpzyyE0x/9UCROdxsMMIh+6VK7pBnr7Og6NsPaCYUEL94Qr70R/E
	83iAcIL8t0teBRu+m1eMKVqOQ88mZX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8bQq1gDllglcL6WltGSQnma3RIyVsKzK9Cbyn7Nl2uM=;
	b=iBXZhjKmoTW7cYhKBeOV9Rel8wRFhs+/l8wQ2JbeHf7LoqTm1bxxulehYxICzFnXnsLvzP
	iPmDVUEKc8heiQbpCPdpc0pttFC6slblO2xuSgPMcWyJqjo7Q3E3yBudqMOMEWdE/xMy1F
	/6WLwXDKqmI+b7s/q+IlpkyHttQCBIQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=UipjQ09w;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.48 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91f0274f88cso12757326d6.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546703; x=1798151503; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8bQq1gDllglcL6WltGSQnma3RIyVsKzK9Cbyn7Nl2uM=;
        b=UipjQ09wO00jSyKOB8Y8mh9/VDx7ifC2XYVaQhTNSJuUerILmxmObKQGAawX4jqYCO
         UwDgiW9GJRTG/Hv3E1fVAkbY5xyBld4yAr30F8dShpuwJotv8LPNmj2mfQkpDlWSVC7G
         TgwC7OvbpMwjEJm08XLlZlOpOCOzzRtX3vwCpJ+PrAiLFL6JoeM8v9FqzrKiynfWyvJT
         Emq/m8iT1mgFjDzMl8koJno2pjKy+k48oSPo6MmdlGC1P3vxA4wHd8fE/gTIxt5BeR4R
         Nk9FxIUFVWidbxZpCe5C0guHOTyumvLgR6w2Wmp8VnmXIagJOao1FPxD/D+fMgjT4DPi
         LIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546703; x=1798151503;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bQq1gDllglcL6WltGSQnma3RIyVsKzK9Cbyn7Nl2uM=;
        b=wpF39KO+JsqnoYDWamonVlB4LOBVVHvtrkjPQnGR7ullboZSZfKIP2i+ly2I0NcSmt
         VBs80lzsx7PT5tBy4gIATkFF1IdwH0nD44dZ+BbvFMv6cin0YvqcZObq2PJpiIr7+KZQ
         6a5mZftKb7Z+bRw+hCwC2gIIF6auHD9Px1KzjbDbsJPoLmefCYkhe5ozeLKaBNx08CLZ
         SuPKMwMZ3CRB98uZwIPzZl7r9w7yN7jK3rxJHWZpKmPeQCxAEcbYJ3w213iAEeGYXMAP
         VKTSIPTmrVcGfXI8Vd8IST8rv3QarF48jUmQmAMiQRAUxbx+XUTNHj6crTvMnmfXQuCB
         BdIA==
X-Forwarded-Encrypted: i=1; AL+hErGKZC3K6BQFby7NApXI0FNbt6RVBhsDLwSKlfHcQCaB5PJngr8fPggE+Kh0T3Z50dyy+FZAoQKbfg==@kvack.org
X-Gm-Message-State: AB4q+uEOZ8rQbFSQQXgszfbE/GJWXYx6vi06YGggQsmWAGoS/H67etHv
	fjufemem+rpr9gi62BdpGko+H9GHwzmVRSTbEc2BjhXxGA3q8xRWbBdFaGyfRRZALq8=
X-Gm-Gg: AZFdTZdnnYTg2t4bQ37Ctdu+2N/Vef9YCKI3v1WoUrygAJEeVGwkvYMgcyGgZhPGYd9
	d3VCFiM9CGcFtt9fPWy/NCrkv/+KY18IVBVNI/9Js8CzeNFIvKAGaBcFsq/80OElNcoKVxykuKj
	N5he8951fa1eaPDOWNG8dADgJ9Q8SMDNNf3SHBAB4tDOLvr3PqwLlEh1MPGligpVXeHsFWTYULg
	jTS/Fh9ZOym3RwEIemomdu9WC5ykaO6EBp+e6TyxxGrVPeZGLCAUFRz7jScgneSnAbHbGNoq7V7
	YP94NUS65ox7INo4H2+62t4OgzTSU3y8wVNaPh9WunWQrI/Bc7R9e933NJN3bg973LeniSpGGuu
	Hw7XlvwhVD2Nz5Xj0gUzvpuC/DP/+joOBZjrYjfS27okJNbtdL3aIQWLL/XNt2VWxHWlApbnhSV
	93JxKUIyRQ1p+TQYaubuWxrRaHMQW3o6pn5cyfqHeOSQG+Zs0Y7W6Oq51krorhgGFNfGExM9mZY
	VZ3stvr9UGvN1FAIO9NIJcoe8PlVFw9bD7J39UjawWjcobCpaDo2RlXHtcN+6E4VJR9EHKw8Xfo
	zdYRKD2CbNlauuHMZljQPRIr0hYBFI6/P+DeBnV6e5M9l4gIO+B4Zvm/h5AIOJJ08aOgqRiiYAW
	YMHpNOzeNeLsodB2rr/nZjEXwZSM=
X-Received: by 2002:a05:6214:3286:b0:924:438d:8120 with SMTP id 6a1803df08f44-92453360a29mr70378596d6.17.1797546702677;
        Thu, 17 Dec 2026 14:31:42 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:42 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:23 -0500
Subject: [PATCH v7 8/9] mm: use BIT() for change_protection() flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-8-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE39080016
X-Stat-Signature: wx5d5u7mx4k8hyxh36376ippfaki5fiq
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797546703-826898
X-HE-Meta: U2FsdGVkX19OnNxdFpLiODm+UQOwDdEOqPSh62Wpw1/yRRKhz1mLQjelX8QkWtW8ruYL9dbbs8FI/zjlWI7eC49fheJxXHXMLd4CKt57m7BuHE3OIKxSvHUdbM1NnRyRCsAG1o4a3u51RgLVqdqNbFDS/Ckw6R/z3Inmh7JL7PgaZOYOdZxm+Dylo5u4MlVQtNFMKcROVLsSlm9Who6Df2mNdMZYW3bddpATDBg04bGr7gSaQ9XYPZiXffw0KEDSCFaD9w+EGofJK/oU1RFby8tvHQBfLJDmTkG8e/DiUJoQTcu759wYUUFMlGa8IJvOusMdeDLH5n4z+2wyD9vSfWgGTWX0vGeHYcAc0ctKmhkKNyHeseuHAkdXBsaHKhhN45kafLA1QT5h287v8MMhiUOgM7XVbn26qffHocBSBHUFH4vvo7Iy4sAyeU8hD1B6NI9+e1f05pBVPzMZ9S20gLqJmPo+F/8LURkaeCh8WdE4QSh0e7jhCHCujCtByzj2msfrIl4LmiAil2vr6zAZiFTTaEkFNwh3aFShu1HKihg7VEQzkUarvGPQEgO4QVogUrkttKXi4r9aWS0jfu8saNP/Q6GkCMVT0M2AjmrsUrJAbQBz+zfQs5S3wM7IPhYNUJd5c2Z6WvXd/x09TRn9NrVL2UYjPjqOGbhIuLJlEX945s63xo8veyLS15CGJyaSCbLSBmoXf2OPS9YfOCRWev1Qwc2nZrbSxfHfxYzOIBdRmG2+Rayfd2q2E2ic/emdSqYbzuem3YWKRyVdCJ8HtLM1zmlcHE27e0/QcUrbKHjd+IH9HeT9cc9ywvf6BfzDJ3FVBnfmRFhvdwcg2d1W1i0FNSzwx6LBsrRV7pEhDKAhje9kf1DfhmbdxK/v5W4t8Q+gnN22SpzB17va28EDqLt3i+zC/ujkxD/G1j9lB1Y2JJWcyQ1PlekSML+C4jekCq0KWkYuc3mcJi+0xTB
 GnyucsRc
 wkXA9K8+zSEb7HCN+tjhKyE/byE4JYl+qBw9zfmCNDJYs+3dVFc4vKT5ux934Kt/XhVrF9GjMoAk9R881cdmnLLKpveTF4GzcWMm9cPJ0fa11kxUkk0CHg/91RgL5Gv8E2uX+gYYDoW2MXGBN8qifK3oGKZ52C/COjZkXjYKN3IF5rZ4QFQxmDqeGLLD0ZV+ez9k2qOvyb/IqAapPU/25SLYcR8XWraH3TLr1ep4RXeBl5SyB0+8uMD1heNtN+hT36wB9URFNBj/PT5oI9tnXw5ziDmsnMIGLu6UDKS/NqMZlgPJmrgiD7KOobrfz2hhMqHUFuHpkWszphoKKh3azS/GCZTwT1s7gnpXU+MHtGrN7vaNHOVPV1E7yi+mH8rODy4A9ClFdgUk1HWGNIz5A4UiyRQyPpr7DgXLZmePn8XYvrl6LdpJ0tIpu2Ocvf9FZ+R1mRb4OJ5F9QcP9veCFuDA3TJLgGIA1Xt5MdCb8PrSV2PULbul78FuPPNGlnHS87UvIfsWge0x7QPo5Zx5OGtvC+I2j22eOCfoVEJbcaL65/eQvxVr0ksh2JBftkFTHDlylK3zaWsgbMkdcvtWg267xg02ie1z3iILxOa5+5VzohwbIa2EZk4eVeIogAu67h8Ld3hagRwBvH6c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MM_CP_* flags are individual bits expressed as open-coded shifts.
Use BIT() consistently for the complete block.

No functional change intended.

Suggested-by: David Hildenbrand <david@kernel.org>
Link: https://lore.kernel.org/r/9b5e1573-6fd8-48a5-a274-a6e7ff83d2fe@kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f0e5c2260459..ffe183cf5c5e 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3632,21 +3632,21 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen);
  * because something (e.g., COW, uffd-wp) blocks that from happening for all
  * PTEs automatically in a writable mapping.
  */
-#define  MM_CP_TRY_CHANGE_WRITABLE	   (1UL << 0)
+#define  MM_CP_TRY_CHANGE_WRITABLE	   BIT(0)
 /* Whether this protection change is for NUMA hints */
-#define  MM_CP_PROT_NUMA                   (1UL << 1)
+#define  MM_CP_PROT_NUMA                   BIT(1)
 /* Whether this change is for write protecting */
-#define  MM_CP_UFFD_WP                     (1UL << 2) /* do wp */
-#define  MM_CP_UFFD_WP_RESOLVE             (1UL << 3) /* Resolve wp */
+#define  MM_CP_UFFD_WP                     BIT(2) /* do wp */
+#define  MM_CP_UFFD_WP_RESOLVE             BIT(3) /* Resolve wp */
 #define  MM_CP_UFFD_WP_ALL                 (MM_CP_UFFD_WP | \
 					    MM_CP_UFFD_WP_RESOLVE)
 /* Whether this change is for uffd RWP */
-#define  MM_CP_UFFD_RWP                    (1UL << 4) /* do rwp */
-#define  MM_CP_UFFD_RWP_RESOLVE            (1UL << 5) /* resolve rwp */
+#define  MM_CP_UFFD_RWP                    BIT(4) /* do rwp */
+#define  MM_CP_UFFD_RWP_RESOLVE            BIT(5) /* resolve rwp */
 #define  MM_CP_UFFD_RWP_ALL                (MM_CP_UFFD_RWP | \
 					    MM_CP_UFFD_RWP_RESOLVE)
 /* Whether a MM_CP_PROT_NUMA change is for promotion only */
-#define  MM_CP_PROT_NUMA_PROMO_ONLY        (1UL << 6)
+#define  MM_CP_PROT_NUMA_PROMO_ONLY        BIT(6)
 
 bool can_change_pte_writable(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t pte);

-- 
2.56.1


