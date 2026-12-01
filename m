Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 190A1606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l8Gv+RYI
Received: by kanga.kvack.org (Postfix)
	id E0A976B05EE; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBAE26B05EF; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA9556B05F0; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 872136B05EE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E64AD1C48AA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:18 +0000 (UTC)
X-FDA: 85495745076.27.E80E80E
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by imf26.hostedemail.com (Postfix) with ESMTP id 2FC0B140014
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:16 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=l8Gv+RYI;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137697;
	b=BJR8AQBnaHdbI8Oq2l+7Y3FnvCLV6PeZtKZYCOHPtsa81zXEM6GamvRPSbFBvtIr+vMCt+
	hFu6BxwjpD8B8NxsyBaULiwdq5ZP3ZBvWkAup1Umgpo22ZuDsVqVRSJBUIj15SrAPnxc+m
	xYWiJ5R25SojRu4mSKyLhBc4yFEjvLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137697;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
	b=1c1qtnfEoVupflJZIvwImn98mM7yGRbKV7+B4hq3XFlLUy4lk92Sw2FGtF1EBb90dWyMGu
	hqDKxvloHRNzfEHJYK4tRJTYysTPvlLS60DXFQDIr5/qqbL0P49IEE5quf+XptqRYa34bp
	xs3HpyvCRO8UvdzR37XTAZET4oHqLco=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=l8Gv+RYI;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04e19d945so101788825ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137696; x=1796742496; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
        b=l8Gv+RYI6MNbA3JfBhrIsqtQIzZ5czAacN1KQABP+QlPzG7y/DaffpONJAegvpSAxg
         sDWHuS7MYWPph4fhNib8GpeHoZV+NRLqgdl7H7t/3eIMrClfM+ycDoZNO1ZlsLqathKP
         ZNGk68r2gWMR6qU9/shHOEVroC6YIBmei7WTvT/IkXvcpIqmBntGTWd1KcE2m5AocBL4
         Mn6v5M8jWjAPaDVCpXqHDU+3NF7ynLdZs+XMeSfVTWRwBpqoVgjcKF2DF6uRr+ciKh+m
         mEE4XYGRxa4d07tH5KnVVGStpdurvJ10Aq88Fc9DoxN6Qi43GGUDtZVtQ5t9WdYBjMg+
         bW/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137696; x=1796742496;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
        b=grxGHSsZhraSrCnPv9yEDiDURcCGmlR/LcNsxlOyJN5rVOMHuk3EL58gmuflhidfAb
         IHKeVe2TvFGHtz5wJsKYzYu+/+JQR8j5AjUn9GxglHuwbbplmD5Ja8YRf/BW1dUPfJWE
         FptGiJrN0o2pSee5geTwk8SFFWVqHYZkrY21w6XpJVHYqjAg0WF/PxCTGpfuBgzg39oE
         PSavftSQde/F7TcjpuzNuEJnCHCfbjy1FXDkHsb+KQyuxDRvtRCDnhG5GLBUUz/CPUQY
         UZE+imI4/vS+3X7lHZLFTDr45N3xjo64AdCwKt0nv+i2i8nF05d7wrH/9MQKyEwN/2Vy
         +sBg==
X-Forwarded-Encrypted: i=1; AL+hErE55EJ1QiwhPiU8dGCHwYWYsE7Pqrl2lbOF7TtKqNYZ/LgxuJtK6e9XQc3ZgvWTVyDvJzWRpDkhYQ==@kvack.org
X-Gm-Message-State: APuU4Z/pb9ox2v4JitYBZTOTojzLMbPH3Eab8jr2mu5aRsp7DTGqhCBg
	OlAyIAGh0Z812mV/2vRWevj7/Zzts1mb0ouyRAu5NgEjO+L/8mg37rHxKY+awkr7I8C139Q9/qj
	yK4k8AkVpXLXYpj71lDYjVQ==
X-Received: from pgjk18-n2.prod.google.com ([2002:a05:6a02:81d2:20b0:cc7:52da:b682])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1cc4:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b41caea9e3mr32768436a91.39.1796137693838;
 Tue, 01 Dec 2026 07:08:13 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:49 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-8-jthoughton@google.com>
Subject: [PATCH v4 07/18] hugetlb_vmemmap: Allow architectures to make HVO
 enablement boot-time only
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 2FC0B140014
X-Stat-Signature: i55jyeg6dhwq441ero8b3nmysohcokgr
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796137696-216227
X-HE-Meta: U2FsdGVkX1/vk4GNPWLgCKLRFBAvO3vMOig4cBBbwsaJaoa2ogzwO65IgM93zN+tJILchRDzI6Pdjrr+ubQ3VCDKVkMYcrkVlTLpbs3JG9O/e56+KbVc1MVjsne7l2a3vKVbal1c5U92hbbaFW4DbM7zxCIPO4W+0ppW4P3ivAaf7V9RlmpzaqeGBCufp7Cj9Pshy7RGmcQvXjg5ehPkvTzy3Xu1WBKAFVQz2pkub8iJLxtM6YjK89IiZtr3jjSr313Af4njtGLjpWSozTTJNVpKpcODHtVs5OJfiFxuBgPnAZ3y4fZE+SoSGSREqaU07ZWUUJdFoHd2yUtAqhnJ+IVG7/CEm+w3Ezp5QrjFhR1OP44FEfHDUZTHxn/4tC9ZrsmyDolW0VN2XxDDy4C+hSh3IGW2sJ/WKvR20JHHT3kTI8S7dY5/Nx3+oP7yy3wk/7+STKR0GBokAgNS6g4q1Hs2eomKH24ggvj0pR5LsteB9ehMNKqSqTiCB8I9SSCedk4sa177415sGl6ITdVL0Kt9vp0sBExBaj0RimxdL7tLvuUCl9OQHEMcJBV9gm6mn08HqG9/6XrCIjRXruTAw+Bx7MRoetajD5olfiu9zIMc/t6m9ZPH5PbEsQbS10iXP/Qk8VPQBLFwZY4fANlLa3ww3/TSirV7bGgULNMKpQE2Yy3ErYoLlqoJOXPe7mvQ618yvOisO+RqDdzJYqDAmzJbhGLHoaJrc5d5s/t5kafpM53wHEj6JT3DUyk53BJ7V8OkzktpRGu6/tWF2CDJr8pPwXRbyHSZw0+U8Tz4lV4pJEoOKek7PQn2LwDYs9nX3h5Egzo9b0lPnAurBdWrtxdm9mtX54oj7vIxgesWfbU/ttAnCuduLybMeL+Ldr+jJw7Wx6F5eFlyHXKNA8rYkZJvUk8r7bgRvVsXXJiYAMUgRHavXJoPz1tmxXDx0sYyE/BMEyRlRm0F4XDud0J
 Vn0Askb2
 TqJUiPgs9vntnUbI5VkClzt5fKLE1s48nUJLvexiCarWksfR8hBokoZX1MLw9HteQG5kxHRveyUzetN5oksqR9LEkByeVRvT3ggGMq4X3Zy74Gn6ll3aIKjm+kUE8PgWW3GCJ8nKq9rJ7qAbXsjghWf9mVFBx1cTvSgm+DTpj+E7VXJ1+BOpAVVUB2cVvh5Z87Kc+kyRbyEGj9RorUDvr/tye1Gyv+hNq1PGPmhg0I6Ht+RS5qyDsayE1biWlW6zlC+bdPQrgwOJL0jkv4IEwUmHKLk2e6jlHjaaVGFttjBsv6CRFOItX/5FYKj51FJr6NAh+/Dc06Rg7/pOgsOtHZmhK7KI8Jw33/oRo33P1HRZwVsvJ7d6GbUqluHjhFFY3qREq5MDiDmXDOLpWAzJgY5VrinLmQtWqTp2POWWdfdWV2XBqQ0toGhEY1aekVV+W+4CgDXQeuRh3tKjnANzXyKFB8g7TvsVggxQIjmNiJtF59qiUoUkdC0J+FdKfAI30Lizvr7hmJGh+2hKADVHA+yjdw0jLnZZl8D2ikPh0ooXPXlb3v44MPDfGqGYBASLQnIZ9qEkyCvc3qatFSR/dNn7mNpNbI7wSkGja/61hexLmV7NNWRBbS/MqTNJIfVnFVBvZM1mqnzPNo+HVf7KVB4zk82M7AGf0jjFXqYfBZs3LihnZeBUYqA5/ERKGBzJRSkNaCwAMtn/mf5By3JwPuTJr2ILFkiVX90eoAkLVkFvwA0D+//9cr9hjsm1B/sRlwdNpB1XaI814K5fh32Xii5o71REMeQU9nEjrP5m3UqPMUrsa0uH2Mk23+nQO3MCathHiWdrrAXXneVarAW4B9j+CUos5co9o99q9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Architectures may need to configure the system at boot depending on
whether HVO is enabled. For example, arm64 needs all CPUs to support
hardware updates of the access flag to safely update the vmemmap in
place, and may want to refuse to online CPUs that lack it, but only if
HVO may be used.

Such configuration is only valid if HVO cannot be enabled later at
runtime through the vm.hugetlb_optimize_vmemmap sysctl.

Add CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO for architectures
to select. When selected, the vm.hugetlb_optimize_vmemmap sysctl is
read-only, so HVO can only be enabled or disabled with the
hugetlb_free_vmemmap= kernel command line parameter.

Signed-off-by: James Houghton <jthoughton@google.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 Documentation/admin-guide/sysctl/vm.rst | 3 +++
 fs/Kconfig                              | 3 ++-
 mm/Kconfig                              | 7 +++++++
 mm/hugetlb_vmemmap.c                    | 3 ++-
 4 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..f29da7a35289 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -699,6 +699,9 @@ pages.  So, those surplus pages are still optimized until they are no longer
 in use.  You would need to wait for those surplus pages to be released before
 there are no optimized pages in the system.
 
+On some architectures, this knob is read-only, and HVO can only be enabled or
+disabled with the hugetlb_free_vmemmap= kernel command line parameter.
+
 
 nr_hugepages_mempolicy
 ======================
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..0c1a436280f8 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -267,7 +267,8 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
 	help
 	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
 	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  (boot command line) or hugetlb_optimize_vmemmap (sysctl, if the
+	  architecture allows changing it at runtime).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..eeab97e84ed9 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -466,6 +466,13 @@ config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 config ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	bool
 
+#
+# Select this from the architecture Kconfig if the hugetlb_optimize_vmemmap
+# sysctl must be read-only.
+#
+config ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO
+	bool
+
 config HAVE_MEMBLOCK_PHYS_MAP
 	bool
 
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index df145776aa6b..1cc503a22699 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -685,7 +685,8 @@ static const struct ctl_table hugetlb_vmemmap_sysctls[] = {
 		.procname	= "hugetlb_optimize_vmemmap",
 		.data		= &vmemmap_optimize_enabled,
 		.maxlen		= sizeof(vmemmap_optimize_enabled),
-		.mode		= 0644,
+		.mode		= IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO) ?
+				  0444 : 0644,
 		.proc_handler	= proc_dobool,
 	},
 };
-- 
2.56.1.839.g22a8290db9-goog


