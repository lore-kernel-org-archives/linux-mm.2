Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 807DC606A687
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=iz4f5hxO
Received: by kanga.kvack.org (Postfix)
	id 950A36B05B9; Mon, 21 Dec 2026 06:56:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FDB56B05BA; Mon, 21 Dec 2026 06:56:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C7776B05BA; Mon, 21 Dec 2026 06:56:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 53E5D6B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:56:14 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C13C9414D3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:13 +0000 (UTC)
X-FDA: 85567837026.30.F5792C4
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8FF328000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:11 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=iz4f5hxO;
	spf=pass (imf30.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854171;
	b=K5ObwyWRO4gF1RIvEUTmRQ+KHHVKABRJUvIYAtQNf2xYxX17ZxtSC88TevTR+tmEmYlSoo
	u2Q39hXAuknAkSmDDWSp0gkxBgnTqUsTY27O+xWlRbUfb2Jh2M5UftHiOJbLDmeVX5Y2Na
	6yfCOQ86T54hDttFC8pFMOgRb3rbOBM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XRB9szkCc3+xaApeVLFhi2jwmdHD6SQxNusvnELqLh0=;
	b=zpklJGjPxZiDUpiK9ZJRWdcl2u5D0hGPGkg6+opZcYbkTI9q1+5gm3jqfVsqf4dY5XHKOI
	5fLH/2srg+TtUWSYncyjhuI67DTdl60P5sP2HwIJ9oYg/0dl/oS61pCfy3OKtTQBwYCIQU
	WLVXuOWYjZHVIkBcwzRm4FmMnh5KvRY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=iz4f5hxO;
	spf=pass (imf30.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854171; x=1829390171;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XRB9szkCc3+xaApeVLFhi2jwmdHD6SQxNusvnELqLh0=;
  b=iz4f5hxOxWpWDvatwViXetGCeO1PQTMjn9rdUPNRHuhauhxeRuo7ibuo
   jfLNxkbPNhQ5VUqUwMpoYMelie4On/YrME4Qu0w0N5J5em6o9W1rq0lBt
   qpsaBfr7szUR5YPwSLostn5rmw1Cf3MqwWZPHVf2NdhpmJUBGHTN3pIbd
   FNnkSqYNs0f5Vh0VcjRgvyElUSu4mytR2wRE1QYrzP1l3RV5svva8HKRs
   dKipLnzEdp5ssNaR2DjsSVqdxUsD4ksjy350qNGzlxSA0q4UogtQlH4Xa
   VW1Ck0En+hzWaF3ekc1YKuByxTxtZ/ULu0TdNwMTDPBE0jTo82JktDw5/
   A==;
X-CSE-ConnectionGUID: MwixGYxbTaeX2GUhsX+PXQ==
X-CSE-MsgGUID: wWTFpbnPSpCDVnvUbiEItA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37644677"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:56:07 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:3237]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 5b053c34-29d2-45c9-a29a-583b3a3ad874; Mon, 21 Dec 2026 11:56:06 +0000 (UTC)
X-Farcaster-Flow-ID: 5b053c34-29d2-45c9-a29a-583b3a3ad874
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:06 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:04 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, "Matthew Wilcox (Oracle)"
	<willy@infradead.org>, Joseph Qi <joseph.qi@linux.alibaba.com>, "Christoph
 Hellwig" <hch@lst.de>, Mark Fasheh <mark@fasheh.com>, Joel Becker
	<jlbec@evilplan.org>, <ocfs2-devel@lists.linux.dev>, Christian Brauner
	<brauner@kernel.org>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.6.y 2/6] filemap: Add folio_next_pos()
Date: Mon, 21 Dec 2026 11:55:40 +0000
Message-ID: <20261221115544.3245732-3-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8FF328000A
X-Stat-Signature: wentujfyrxoc9pquqeycmzckr9uox3yd
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797854171-847316
X-HE-Meta: U2FsdGVkX18Xuv5Q6zSYkYi9LUX8qt36uhM5IN/M0DwCwKOWtlOCF96dE1dLCvcDi2DglyUC6s9ixX2JxCluA60so+gsbv2DTY8QYtkCdAPqD65jaF5d1VjVmjlwiz+KLdUWbmtLPzaTNJX008/lHUi/ylQFwA3j02+cJTI/kQ9UhRYUEKbQNeWwYyHFxjlKnC4FwHruis5FyaKn1VoA6uFoQi+gJB6W8sT4DWyUrKkta3H0y1a7G0UEdEvF7wQHWbGB4u5wdnWfg3Z98nwLUR9mwPHYgeKB0wsMmmuuDv3FvKwHRlg6hQK9Y1USyU7VslCUYqjC1JcCPojjWgif1z1tyNS0o3Nfta47rZzs70MVtS8pghp0JyX/XA6mpbYnpgaAk434wiwqjlQ3NvHMHkT16ciJvK62FyGnPWjL8sVJj6Vo7y2cq4zoQPGLQPFY6xoK+71ssXNV2d/i2uSIZnSXSAl6v42s006uSf4On6V7dwFFgqtB+xhS22eBnvSdKBLub5kULF31FhlCo+i9uWgUYTuYRktnrPuMqFgHS7N9lHa3VN47MCQwqWRlCucmI1LJSNVIEY+mcK+b7GLALBIfYuNz5XDj2S56Tj+pJeVuAoP//sRNv0fXq0C22gTsWgDjilOh8Q3if84lCyI3u9DUhBfSbmd1MM67rQSJSwVTVHJmRMRw12VqIAE28L4N/nkw4/5SCtJd7M1e+TBS7eV9BzoYfciiCztz6DwLsTbRpYiGZQOklycbYcbt04AVCStY2C887fgpXuF8z21oSHwE87D8qFDhsJYsCZygqUp+Oqh/YVhRXHSDX3hKAauvTWlzIQJA1LQkRJZCpzhcOzP0blQe7b209F5KhkIJylCtLnG9xCJKRV1JwjWc/hHzjwx1SoYdIwn3OaOC/5uKKDglQoxZU/cd3uZs46g0KJMnaQJh4ENkKWiI+c+mJQd74mdLBgN0QvXAdPCrqpz
 LxCrdiCB
 kGlG2Mzx19YDQWDIwb+sCKnpx9O6PvwS549ynBzxB+Q34m6eRf9nUehLUyVdGotsVf/wYjjwpXyVLtuMSg9mJWjrRwIrCv5bRM+EVjaD1sJKj6HEVwihZ4jLTRR09/PDS2GzpIQme0zQfoUNlNBNRnxzesGgJ120Ed+Ro86JEeQw6Bjs5XpWKl+DRUTDm7RFdSUb8yn7do9BBq4Ofp1aCZQG9wVJyxVwDxA593l9MdWtc4Wm8qtvL41MjlqukPGRVsmS8Qsmcx4IME1+FmcDBrYPJuielahK6tQOF8KdyK/aTnfdzSYZPRA1HK3jghHlyOhaxOjumLakdBd4syrJ8lOo47ndBeynM1MXCf3OX6FaasPIbXTX/HHL/Dq1ryPjrtA/+cWTXbziawuO2a+nPP3wO3bMqWKdunH/4jQSf0LoQbKB0YDJ3UC/GH5nwSQ8eahffRRgosYmlniFiyIjATc0BU3Ensac2AK1xHjK0rj089QWSUOULlYowgHKkzwmZ4eP9aYCiMwIA7O/EQNMEGdiH/lEjjkx3zqjsJLOyMToeAryhwutmeODxncyPPzctY6omNXU1gO4Wbg1U31tNlatufes0gqb5/TrcsnJu+/BbWvfZOEEDugRo7ZyxmGz4PUv3me14f+NCQ0dV5bwkJ8OlCoun5KqppMmOaZJCmSCte7TwRpTPc+kRx3UiaKmxniPt/HmtTdJXG2a6ZZ2gUoaJpbb13chZz62z9ku+b/VA3K+aSHLCn6drutI6PpP/OVZ8JGLhKgyBr6T9f7ZLH/T7tJC+lAW8hax8WX13jH0IiBYwUzcuZJN+VvdgbDBL3h/hyCxgZTZE9Aq+lEAZ/EZohV0LKnmvSg03PSxssF4P5d+fH25aBSSCUhyfdDERlbojQTgy7gFo5SH2wVzhsWk2sGjNxgQlwHurojM46k9/o1510FMxT0bB0MglD+6CFoHxuQvulFMRSzdfJPosPDf/xAdl
 FZxPnohw
 FJxMjSkqWUiXXpjENIPK0Hr7KvayoMUM0N7IgrtRBfonj7HAG4ewMsvcd/Hd13F658iz9EBKhJy1WUjBvbnXY3xVhCItpMo7Pz5P32sNKXPCTXxJKL1deQ0y+hJmu0Vlv01OcYAl7glJIOLfrhWYueaDSyNMYtk4Gu/A+kdVUbrCJP8bUKMqD+r9B3gUrhMj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Matthew Wilcox (Oracle)" <willy@infradead.org>

[ Upstream commit 4511fd86db6f8f94f8aff01044f5c69aa38f81f4 ]

Replace the open-coded implementation in ocfs2 (which loses the top
32 bits on 32-bit architectures) with a helper in pagemap.h.

Fixes: 35edec1d52c0 (ocfs2: update truncate handling of partial clusters)
Signed-off-by: Matthew Wilcox (Oracle) <willy@infradead.org>
Link: https://patch.msgid.link/20251024170822.1427218-2-willy@infradead.org
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev
Signed-off-by: Christian Brauner <brauner@kernel.org>
Stable-dep-of: c6c9a4c1c9a1 ("mm: limit pagecache folio refcount when splicing into pipes")

[ Backport to 6.6.y: prerequisite for "mm: limit pagecache folio
  refcount when splicing into pipes" (see Stable-dep-of below); the
  helper takes a non-const folio because 6.6's folio_next_index() has
  no const variant, keeping every commit in this series warning-clean
  on its own. The ocfs2 conversion uses the page-based equivalent
  page_offset(page) + PAGE_SIZE, like the linux-6.12.y backport, as
  6.6's ocfs2 iterates base pages. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 fs/ocfs2/alloc.c        |  2 +-
 include/linux/pagemap.h | 11 +++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/alloc.c b/fs/ocfs2/alloc.c
index 7e48626dfa9bc..a29a5e0edf4e0 100644
--- a/fs/ocfs2/alloc.c
+++ b/fs/ocfs2/alloc.c
@@ -6878,7 +6878,7 @@ static void ocfs2_zero_cluster_pages(struct inode *inode, loff_t start,
 		ocfs2_map_and_dirty_page(inode, handle, from, to, page, 1,
 					 &phys);
 
-		start = (page->index + 1) << PAGE_SHIFT;
+		start = page_offset(page) + PAGE_SIZE;
 	}
 out:
 	if (pages)
diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 15793a4af9d44..d9abd618f0357 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -809,6 +809,17 @@ static inline pgoff_t folio_next_index(struct folio *folio)
 	return folio->index + folio_nr_pages(folio);
 }
 
+/**
+ * folio_next_pos - Get the file position of the next folio.
+ * @folio: The current folio.
+ *
+ * Return: The position of the folio which follows this folio in the file.
+ */
+static inline loff_t folio_next_pos(struct folio *folio)
+{
+	return (loff_t)folio_next_index(folio) << PAGE_SHIFT;
+}
+
 /**
  * folio_file_page - The page for a particular index.
  * @folio: The folio which contains this index.
-- 
2.50.1


