Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 017AD606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p2nMeS2u
Received: by kanga.kvack.org (Postfix)
	id AA54D6B05E0; Sun, 13 Dec 2026 22:04:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7CBE6B05E1; Sun, 13 Dec 2026 22:04:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 945326B05E2; Sun, 13 Dec 2026 22:04:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6FA386B05E0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:04:56 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F1C291C33E1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:55 +0000 (UTC)
X-FDA: 85541096550.10.0AC1612
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf12.hostedemail.com (Postfix) with ESMTP id 365134000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:54 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=p2nMeS2u;
	spf=pass (imf12.hostedemail.com: domain of 31FwfawsKCGsbXdaJeYJWMJPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--souravpanda.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=31FwfawsKCGsbXdaJeYJWMJPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217494;
	b=v2HqEYuPQto+19C0RVsdSBRoSCHwAfBOSIb69c1JEwOR3z2/I8lgSV8NVPbJzLEYwgjf8o
	kwhWNhPB23V7JVTJCJdwAoIY61pAMYr4JSsoGTfSWwwttHykNVYkfs8bt82pu/2VD56c2U
	QXa73kkkX3lAvC/+klD7FYDUPRBqSSE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
	b=zt12BeZ2HkQs0NpTd1qEsNLi3B3ZoyC4tJkV2czjEjUIMVvbaLdjPLBUfNXrxmxccjokKR
	kkphb2nE2qq4t8DFsP9Vx4Kyw7CeR2uFpWS0MlFuiXdLEYh0dzlrcFt1JtonBTWXaj8dX7
	aMvoMsUv0F53L0TLGo6iTFgKb43SX3g=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=p2nMeS2u;
	spf=pass (imf12.hostedemail.com: domain of 31FwfawsKCGsbXdaJeYJWMJPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--souravpanda.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=31FwfawsKCGsbXdaJeYJWMJPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ade13044aso3165841eaf.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217493; x=1797822293; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=p2nMeS2uIcx41BloasBl2mQKwv5EFWtb3aPE8wAncTrkRU/2pvLGxnOAu6O3l8I8pr
         b633qgtAfCiFkKYeRRj9rDMRrUXLq/3LZxs75j+TdJ8ldGGmJRnOtCtum9tqeCpb7NlM
         AQ8cO8Es+NQmAGdA0uf0rts582n1GV+ClEM7sLqUSLG/gXg3VH5iwEsep55dTLhNUerm
         IrcVntVs7YSGCXAYqtwmreOj+WZh2fINhhHbKosvcOCxomlM79EFk8jWt0FVQhC/+oK6
         5guZ4EUrhWc7v7/BiuPVB7iQ46qgE0KMOkSNThqoUK9JG4hII99JAzQBuFhknZs0b21T
         W+Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217493; x=1797822293;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=stijKDYyoPN/Q7Zq41ngAkKcx/VB3BjB0+Dq19wQnHwPyZLg9ltXSrEBH72NN5JPES
         8MBMB0G1endyoXn4yR9gwPsYKIi9V/QKpj5OCtYrYT+NS5ZJJJqegbKycpWTujoJhAZk
         U7vBMcai2AIX9FArYxY/I3yXHeXwW3GNlcDX2zLAXqKAk2M+RWgcw6wiZ5f4ic+zVLrw
         fhN2lSaTc0OWrPWqGaPBID9tNmf3Z84Pkwl65GENAqKG1QlMztZ3c/nZs2tvr5wMCvpN
         03rZIUqLcei8quNPgDSry2oZMQPWyn5QVxu8G7ywwH5e0GaZymENngVFiz5von7/LHy7
         v9/Q==
X-Forwarded-Encrypted: i=1; AL+hErHJ9BquDApKB6A4UrUTgpkmZ7+Nxyw5SZYnEr5s4VhXK0jrheYPC3vhltOnuGhKpPltaRZ9/3unZg==@kvack.org
X-Gm-Message-State: APuU4Z8IuDZe3XlueEE7Maf2nRZDtZpPDxCjlWuypah3HxNlMFd3KdqE
	4BxcBE7S+GvbLUW1j6JJQlOcixD07Ph2jqfGcuwIOEJewQ2f6BZaZLLDPMOxxlvR8oqXdP/2qO3
	mKLK54oZ2j504JHpnrLSNXO91Kw==
X-Received: from iosq1.prod.google.com ([2002:a5d:87c1:0:b0:9ea:8efb:92f7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c91:b0:71b:800d:8201 with SMTP id 006d021491bc7-71c5fc500damr4871975eaf.77.1797217492931;
 Sun, 13 Dec 2026 19:04:52 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:43 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-3-souravpanda@google.com>
Subject: [PATCH 2/7] libnvdimm: add a discard operation to nd_region
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: cyorhjjy9618zdm5f48thyp1pd3nwb7g
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 365134000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797217494-612390
X-HE-Meta: U2FsdGVkX1+GcnD6aa/YlNUy4mw19F18iRhx2G1IiipXyMg1KxY9q4DOCIfD41v8g1lYzytdOZ100UouToLZpSYdWPeXMHOh4bA12JDUxXlXKAoFYcQWHuy+kKQaot+341/RPSWMpLzpE71DyZ9v/OseV5N1rLE3P59ga+zh0I4P6g9h8lR/loh06A+pA3kAf71Cn9PVhTbEDA8JAvf5As3vq+H4tW6mR3aB5CGsVHVAo2bayj3hPv9W0zoJAn9nIJdqAdkcXCU4QU7LN+G8kHqBYRht/IYg9iOAlGUMcybGL3/2BlZaEEiqMZ3uEo7AXAqeDNbWZOPsx2RRSAkYbrpchCHfsqi4nAXfwYKIymXTmiPvjLpCkSOqLwUPBW2q4jqqAetDbTmIiZ3eeyVivZ8PrXSDmKqwtKglgAOno2bMIQfF1jiWLHDLm4BjajFBi+szc/YX3qtpjH9Euv2J+R6NepGcoJiU1SYrYeDM9vSkdAJtmxN0LgL6npwZvwSn8yGf5aCnlnLHC6ulwaIFfKtSkcDWoqqNIaGgH1PjWSBEtCkfgTiiqd6L+pUUpxtZHLqpe+Mi+P1vnYWnNu6tG+fV8VVlYAOLdDx2fu+lth5Neqb50sVYZYMTH4/sVEBQ8lwoMZ/QN/Z95uaJK5Hg5PvWhZNBSClXkBwXLd9aoCXwjR9D1IWsnXk2f2Pra3Kpn5D9yyKMeMwoYKeZlZhoxxTrIQi4BeylFp+8wOqt+xP/Ex6HFD0WfctHwfIJXoNFN+rfS+J+p3s8i1ohgBI1GeLeQi1Md8sDGGmsm6Gxvo1QSQPQh8fGGEVYjBgZBABRJnc81ddwTl5zpLoQWvCPAhY57bjRwNcrBjhddkwdssD7avoRLLis5pYWARZi/TMGSfZBQazGUhnpHo7c1+kViJb595HM+GuHwVALkEv5/bUJl5uFrbUNz5bj4JpOW9DF06IJiorFrAh4j8C+zeO
 FrXRq07r
 Fi8gCQB681a2opT5zqW/cjqoa1rwZG4gOJ2POstSSzzE9cMxNQKmkyC6f+vjd5BCAuulabCjjgfusbbC8R37HjwLlWA0tIeXQN9XvqCgMXqc7vRCu186GxAW49tI3SmBw+oa/+pNwxztw7Vq0UCgyhM+IbMjCW3sBCRbdeLwFoCLbVggWXyRXqtZIDQLoZTWQkmclt8/4gHpf/DIiMrDnJOo9D4XWKTQsIIFB6w75IP4P3NWmIPrXoCdNxO+Q/529qNDt5U+uFuiWpEYRyMyysiqqljS2Cx5ekuSNRya4OAQDPLNFzultEJxAdVADVgBS5gYSKpMEnXr3enXdKz2eRjZEuEfSDXM7d5e8isWBVgB4xnx6qkBpwsaOm33Dp0Q9/XGUvy7RO4kiGhAJ6tNI8Mc/2WgCe58qW8bN7fVrI2I++KvPLjD/R2EhAzXa6m/+BFSFxuDrojtASo5UFMvWtlRUQnPHWrkRI2RGe/qxStr/B6dZxuI5uUOw4S2sj7EhhzWsjaeLdau4iksCEYtQlNn0kC1c4LlU0rtbLB5+GIWD154HvAiZG9XuDjyFky2Kqlp0Bidj3RmXuef6a/Wf/IBgaHPXbOKHjrNx+jwsxsfEi2+np2sAd9JljoJxew9Oxrb8R8TegPdKz0FmoXwxv26HLfhdluY+JQQl4SBFYv0cFkHfFTMTJ6ms8X7DNvcs2hn5X1DvasfXJFwLsb3UiDkPZYgQkp9PuQHyXKyFQrjKJ5gC8BOq3FoQ9DJwmodCveC8Thyk/2Pw/35HsowGq/HxF2sbeGLNZGFGaOx3ujPMw/69nSG8DuEA1j/TWZKaa09Lo5T4TY14REc8MtJtx3c5jeJJzvHaYoRdjYYZUPsEbRfcMSCHxzU9ycNgBQsEe0ByH2g9rEhvn6jsZZI1jbf4iZFCvFonkif6RvQRpYZfByU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A pmem region has a flush callback that its provider fills in.  Add a
discard callback next to it, for providers that can give the backing of
part of the region back, together with the alignment that the provider
requires of a discarded range.

Callers use nvdimm_discard().  It returns -EOPNOTSUPP for a region
without the callback, and checks that every range lies inside the region
and is aligned to the granularity before it calls the provider.  A
discarded range reads back as zeroes.

virtio-pmem implements the callback in a later patch, and device-dax
calls nvdimm_discard() after that.  pmem.c could use the same hook for
REQ_OP_DISCARD.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd.h          |  3 +++
 drivers/nvdimm/region_devs.c | 45 ++++++++++++++++++++++++++++++++++++
 include/linux/libnvdimm.h    | 19 +++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/nvdimm/nd.h b/drivers/nvdimm/nd.h
index ed69dea5b75fd..8547b27f3f8d4 100644
--- a/drivers/nvdimm/nd.h
+++ b/drivers/nvdimm/nd.h
@@ -421,6 +421,9 @@ struct nd_region {
 	struct nd_interleave_set *nd_set;
 	struct nd_lane *lane;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 	struct nd_mapping mapping[] __counted_by(ndr_mappings);
 };
 
diff --git a/drivers/nvdimm/region_devs.c b/drivers/nvdimm/region_devs.c
index 09842ca681107..f248f1f61010a 100644
--- a/drivers/nvdimm/region_devs.c
+++ b/drivers/nvdimm/region_devs.c
@@ -1045,6 +1045,11 @@ static struct nd_region *nd_region_create(struct nvdimm_bus *nvdimm_bus,
 		nd_region->flush = ndr_desc->flush;
 	else
 		nd_region->flush = NULL;
+	if (ndr_desc->discard &&
+	    nvdimm_discard_granularity_valid(ndr_desc->discard_granularity)) {
+		nd_region->discard = ndr_desc->discard;
+		nd_region->discard_granularity = ndr_desc->discard_granularity;
+	}
 
 	device_initialize(dev);
 	lockdep_set_class(&dev->mutex, &nvdimm_region_key);
@@ -1173,6 +1178,46 @@ int nvdimm_has_flush(struct nd_region *nd_region)
 }
 EXPORT_SYMBOL_GPL(nvdimm_has_flush);
 
+/**
+ * nvdimm_discard - return the backing store of physical ranges to the provider
+ * @nd_region: pmem region
+ * @ranges: physical address ranges (inclusive end), each inside the region
+ * @nr: number of ranges, 1..ND_DISCARD_MAX_RANGES
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the provider cannot discard,
+ * -EPERM if the region is read-only, -EINVAL for a range that is outside
+ * the region or not aligned to nd_region->discard_granularity, or the
+ * provider's error.
+ */
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr)
+{
+	struct range region = {
+		.start = nd_region->ndr_start,
+		.end = nd_region->ndr_start + nd_region->ndr_size - 1,
+	};
+	u64 gran = nd_region->discard_granularity;
+	unsigned int i;
+
+	if (!nd_region->discard)
+		return -EOPNOTSUPP;
+	if (nd_region->ro)
+		return -EPERM;
+	if (!nr || nr > ND_DISCARD_MAX_RANGES || !nd_region->ndr_size)
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		const struct range *r = &ranges[i];
+
+		if (r->start > r->end || !range_contains(&region, r) ||
+		    !IS_ALIGNED(r->start - region.start, gran) ||
+		    !IS_ALIGNED(range_len(r), gran))
+			return -EINVAL;
+	}
+
+	return nd_region->discard(nd_region, ranges, nr);
+}
+EXPORT_SYMBOL_GPL(nvdimm_discard);
+
 int nvdimm_has_cache(struct nd_region *nd_region)
 {
 	return is_nd_pmem(&nd_region->dev) &&
diff --git a/include/linux/libnvdimm.h b/include/linux/libnvdimm.h
index d929d83abf3be..9b54349d164b6 100644
--- a/include/linux/libnvdimm.h
+++ b/include/linux/libnvdimm.h
@@ -124,6 +124,7 @@ struct nd_mapping_desc {
 };
 
 struct bio;
+struct range;
 struct resource;
 struct nd_region;
 
@@ -149,6 +150,15 @@ struct nd_region_desc {
 	int memregion;
 	struct device_node *of_node;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	/*
+	 * Optional: return the backing store of @nr physical ranges to the
+	 * provider (e.g. a virtio-pmem host punches holes in the backing
+	 * file).  Subsequent reads of the ranges return zeroes.
+	 * @discard_granularity must be a power-of-2 byte alignment >= PAGE_SIZE.
+	 */
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 };
 
 struct device;
@@ -310,6 +320,15 @@ u64 nd_fletcher64(void *addr, size_t len, bool le);
 int nvdimm_flush(struct nd_region *nd_region, struct bio *bio);
 int generic_nvdimm_flush(struct nd_region *nd_region);
 int nvdimm_has_flush(struct nd_region *nd_region);
+/* Maximum number of ranges accepted by one nvdimm_discard() call */
+#define ND_DISCARD_MAX_RANGES 64
+static inline bool nvdimm_discard_granularity_valid(u64 gran)
+{
+	return gran >= PAGE_SIZE && gran <= S64_MAX && !(gran & (gran - 1));
+}
+
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr);
 int nvdimm_has_cache(struct nd_region *nd_region);
 int nvdimm_in_overwrite(struct nvdimm *nvdimm);
 bool is_nvdimm_sync(struct nd_region *nd_region);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


