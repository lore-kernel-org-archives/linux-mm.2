Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D3C0606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=EX7lAqCG
Received: by kanga.kvack.org (Postfix)
	id 984576B05BE; Wed, 16 Dec 2026 04:58:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95BC56B05BF; Wed, 16 Dec 2026 04:58:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 899136B05C0; Wed, 16 Dec 2026 04:58:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 596FD6B05BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:58:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BE68B140616
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:58:34 +0000 (UTC)
X-FDA: 85549396548.08.88C4AAB
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf25.hostedemail.com (Postfix) with ESMTP id 7BC9BA000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:58:32 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=EX7lAqCG;
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415112;
	b=INIytlGK1YNSVdA+eiDVS1fQJw6GlTKS8tzAREQYElhtTS1RJAKwyRE6hzffP0mEsXuCjH
	dChyxbDMDezgFvElux+Gr9w86ml4xmRekFX6rF/5/GBilVuuGQ3wNdy5uIilOyXCUN0+NJ
	3uSX4WRfC58FCr5xgK0hSyYpImzPV/I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RBoTs6r5wYqfFVcu6Z9h9kAjCr3YDmQNMbyd7fcbAzM=;
	b=23+5T1yjYXrlvY9chHDLF/kMp4cD0zO/fLY/pXpwsNRA9wKzLFuBAEdv1Pd8u4b5jtts6r
	dgwFKZTV1JQakwq3YwPjRX5vaaSxJQ/mXoA8Iq7hMA9CiRQ34jKsgp4+FcCnd0u9MVHX4b
	bAzshbWPILH5oBlZFT4RwVQYENp+N38=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=EX7lAqCG;
	spf=pass (imf25.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415112; x=1828951112;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RBoTs6r5wYqfFVcu6Z9h9kAjCr3YDmQNMbyd7fcbAzM=;
  b=EX7lAqCG0aWHutfdnqF73+TdsrcRURbv47QUMMluzUF2a32j1FpaL6pj
   StMvZxsMniFZqUMEVe88IAZsvJR+RgsHitbemQSDOUZPWU/XDqzEdAf80
   nIK4hvvfjQCDPr2PuQ9MJodNo/rFjAyoRK9NziE1geiSt5fNku4QelQIj
   jvW7o7yk7t9Pd/Jp+hxgcnfFlGwahrBr7gZJEVUr3WK1sulS3LBMQllYs
   vaQLTUOZVLxp2Pd7RJXoct4tW+vJPxa0a3snBs7ABaBX6GwtqjxiDx6cx
   ym+dKrh6L1gfhlfzqVm764tDQnrUxa+caB1YzruZrjIUBodiae0bbivs4
   A==;
X-CSE-ConnectionGUID: uX8PfZkWQRGFFej3qBow4A==
X-CSE-MsgGUID: hSu5J/+eQ76ygzf1ULOqFA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37120174"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:58:29 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:23317]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id fc76b5c2-8a0c-4570-b93b-981ecffa1925; Wed, 16 Dec 2026 09:58:28 +0000 (UTC)
X-Farcaster-Flow-ID: fc76b5c2-8a0c-4570-b93b-981ecffa1925
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:58:28 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:58:24 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 05/40] dma-contiguous: add dma_get_numa_cma_area() accessor
Date: Wed, 16 Dec 2026 09:54:41 +0000
Message-ID: <40e47489f2926d91d3eca53946f9c4885c428268.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: spajcnd6ntrx6bg4cxniiyfk4pfxw41p
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7BC9BA000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797415112-603934
X-HE-Meta: U2FsdGVkX19DMalnoXi01MZ3mEku79NR0GYLRQQH58LojUBcKpmKWLLy3dFmWtJeYO2WIRsR7NHEcHfcEwE8lp+kOqLlkxoT/A4PIy0C0JEs4UVbJIyOqebEJFbUONuqokQFkBOw9+gFBxORGLvSv/N6/L+hlGAbwfgZ51Rgpf2LB9Q61XES+N6z1xesPeOwx44wcm5YGIqzrc9Rl+P4g7SLq7TMSCiyDu5YcbySNLWys+KmNND+kR5c0IoUCGnkK4QaBlbI7CXzqay/CmWei/YGRVVFnXvx+QguQVlYOaY7mpaGoZ+Qo4mWhEbfGM2D/bRhlC8LpbI/gAGA+ma2EuahZcmtapkBLjzDMHJPgldKpc5naC1Wa9Fp7ORzMW9OeNItvMOIPbCXLpMI2nFeGlEljlDZACN44Ss0MyJ8CkwjCzsiQiyvordw0dEOsKmwoSCjEUKyAaWxn8JReoARoQg9CymOwpFx8nLj/oy78tbYKpMkprWrdoD6HFdxXKH92OmZRLXtpY2A8gDFqh1I01TyPrsqVkcZ+UaLiFLA0St4+0iRBJKse0/vHK353qGpGrADbypZH/kEEDV3EDaHEenFKuUMq79CfmgFLYBrngfEtNmKFeEIeL6b/+PX2s6Nfdain0rtAWaSd/yPhnc8cj0vKCNeWm7zVp/ay6pOzS58k3sMMLJIP+P40Lc20j1Gd0KuV+mcP3UIgwiajr4A91JKU48o8zjVP7LpS9u/8CF1TsLqc0SvMb4GkzeH+61vZ3uLix6e33fu3x0Lhon5+ZccYZefCvsiVJAoY88gtSrrVD9ohmPAqMmmS8K9JSKFT8TPIdLD3pYlku1kZqJ9AhQsoN5W/ALjb0J/Y8ODRxoPq44IBAryB9vXY7QBzRI43JrE7gQOA3C9gnWnQcao4vsO0/tBF1gDSCswhHwOJ8yTHxGhsvrLA0d2DhCRi22QdFSKsLPMaZnvHV8EpqS
 cii5r19N
 PdTJYY0T7tjVRG0Kc/bl2CKOF9eqR9FiB2ejCWXKPvtyISoHzebzm+XNOKR2UzwwMKvYQGTOjlMh8htChxkKXeAF8bys+HUhbCUzoDlRBeCk8kkyxy5XhkmgDOvV72LnaPR6Tw2IVeHJ19A+ryqvrsz1TxToGWEMSRtTWhpWFSc9KpbqA/RICwLM2PEenVlx9D27IQl8N8HMWHsVtcu4m28e8ABWtuXX6T7DkOdseRY+2AaAZ+Qg2ohPwBrIjZYfcsJdiJvcj983uU1sPP97hgu0sOXb4C+XeIs+dU5OBgbWPG0gIYU+M9rqvfVW6R4KN13eaZm6SJcYjuFSMNh763IEHjZ5Z0NKMOG/anxSkyeX5HaBYhtEaUUf7/c6Vm50QMMtDEnHcmQAJjT03zP3hvgxd5YaYUufvqULXOCSDOd03GDSDmlKKuJ1ifMdI0w1AiYK3WZiOXD/aL4s2qfpmeZZmICdOBr24YFYIB+73g/94gDjcD9NnUqTGkWKX1SrL3jtXRU4tMeTegeFAkLvN6GX6IaEpLCyCPGQLeBYJbnUxHem+BCmXCcaDbWjHW6M4owKChtGywCJKJbExYEOb6WcSOPl1uGTn7d+YtJz3KsyIc51sNEHq7lp3e2iwyetBtBg/hBHgpT98pxbnxW6bB7odaKFb2gPWs5mhzBAKIag9R902/wU8JJ8UepBdkkDlS78HTIv8ClQnB4+B/Lk5RKW4L8sHNaPa+czUTRG6ENkBQLvYdFgV09ramsv1tozlFFQJwqhdPp3qE4uKH900ks1cPDHL9/dE3lVupIbrmx9Ds+bHo1BVUOLUuk24ehDAlB2uB6x7Y2+HHUrInlfCZsn9FGeXpxZvxqNZG/ICPgvfldzG0jaRhk6Af/kNrGRmrqEeL611j2n1CUSD1QIuEYIzFjTj2mscjkYT+itBMzMZya2gxzZGmazkzA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With Nitro Sandboxes, we want to allocate per-NUMA memory from the DMA
contiguous allocator, but have no per-NUMA struct device to pass in.
dma_alloc_contiguous() takes the node from dev_to_node(dev), and the
per-node areas sit in dma_contiguous_numa_area[], which is static.

So instead, introduce dma_get_numa_cma_area(), which returns the generic
per-NUMA DMA CMA area that cma_alloc() would use. This way, the
nitro_enclaves driver can build its own generic CMA pool per-node
allocation logic on top of those pools.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 include/linux/dma-map-ops.h |  7 +++++++
 kernel/dma/contiguous.c     | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/include/linux/dma-map-ops.h b/include/linux/dma-map-ops.h
index afaf2c12189b8..5f7138ea6899a 100644
--- a/include/linux/dma-map-ops.h
+++ b/include/linux/dma-map-ops.h
@@ -93,6 +93,7 @@ static inline void set_dma_ops(struct device *dev,
 #ifdef CONFIG_DMA_CMA
 struct cma *dev_get_cma_area(struct device *dev);
 struct cma *dma_contiguous_get_area_by_idx(unsigned int idx);
+struct cma *dma_get_numa_cma_area(int nid);
 
 void dma_contiguous_reserve(phys_addr_t addr_limit);
 int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
@@ -115,6 +116,12 @@ static inline struct cma *dma_contiguous_get_area_by_idx(unsigned int idx)
 {
 	return NULL;
 }
+
+static inline struct cma *dma_get_numa_cma_area(int nid)
+{
+	return NULL;
+}
+
 static inline void dma_contiguous_reserve(phys_addr_t limit)
 {
 }
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627d..363b84284d087 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -443,6 +443,42 @@ struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp)
 	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
 }
 
+/**
+ * dma_get_numa_cma_area() - get the CMA area a NUMA node can allocate from
+ * @nid: NUMA node id
+ *
+ * dma_alloc_contiguous() picks a per-node CMA area from dev_to_node(dev),
+ * which a caller cannot override on a per-request basis. This accessor
+ * returns the area a specific node can allocate from, so a caller can
+ * cma_alloc() from the node it wants.
+ *
+ * A per-node area comes from numa_cma= or cma_pernuma=, or from
+ * CONFIG_CMA_SIZE_PERNUMA, which reserves the default area's size on every
+ * online node on top of the default area itself, all three of which are
+ * CONFIG_DMA_NUMA_CMA. Where there is one online node this returns the default
+ * area, so a host that reserved only cma= reaches its reservation through this
+ * accessor as well, and that holds however CONFIG_DMA_NUMA_CMA is set.
+ *
+ * Return: the area @nid can allocate from, or NULL if @nid has none or is not
+ * a valid node (including NUMA_NO_NODE).
+ */
+struct cma *dma_get_numa_cma_area(int nid)
+{
+	if ((unsigned int)nid >= MAX_NUMNODES)
+		return NULL;
+
+#ifdef CONFIG_DMA_NUMA_CMA
+	if (dma_contiguous_numa_area[nid])
+		return dma_contiguous_numa_area[nid];
+#endif
+
+	if (nr_online_nodes == 1 && node_online(nid))
+		return dma_contiguous_default_area;
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(dma_get_numa_cma_area);
+
 /**
  * dma_free_contiguous() - release allocated pages
  * @dev:   Pointer to device for which the pages were allocated.
-- 
2.47.1


