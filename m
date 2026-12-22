Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C7EF606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P5O4i2hq
Received: by kanga.kvack.org (Postfix)
	id 46D6F6B05C4; Mon, 21 Dec 2026 22:17:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A8296B05C5; Mon, 21 Dec 2026 22:17:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E5926B05C6; Mon, 21 Dec 2026 22:17:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 04AEF6B05C4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:36 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 71F901C54FA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:36 +0000 (UTC)
X-FDA: 85570158912.22.B9D34FD
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf24.hostedemail.com (Postfix) with ESMTP id DB36F180014
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:34 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=P5O4i2hq;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf24.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909455;
	b=1EKBssQzWWisyo8FFUT19fZfMk3I1Zg+BoMOHkdLP8uDVbRUwU13Y1Satk7gGKUdz1OwLh
	o4r1vieLHompiOdk5rKd2F7nfttrtdm256miRzO+PoZiP21Ek+4FyPHDd5yly+hfia5g1q
	aqKViwDlvUE3IzOSGo/ybjw0UN7mdYQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m/XCJ9Auug9upkO2H2pfZOyXLo7xjHPrrbQZtwq89FU=;
	b=ZWufFPhnFxhtxIRnrqhQoSV+riweSkWlUPRggiAvXiAOVLKEWR5Uc19V6eQ1hXUF6Tg2QJ
	LYEnXx22fPvcT480G7iRBIgJua9EdkqZ7h1wxIcf/4ioA90A3zVYUuYcryJxfDQEyYaE6g
	/8Yciixr1muVWgOwZoSCEHjS6XDNuMk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=P5O4i2hq;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf24.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=m/XCJ9Auug9upkO2H2pfZOyXLo7xjHPrrbQZtwq89FU=; b=P5O4i2hqej3eS6OaiIWlRiNJRH
	zYDFcI/f0P7HgPUHz90Uz12KqPwfmF4z+R7KY9WA5r6H7VgY6gOU0in96vEYMkbOHSlCiTcZWOLYF
	wOFGRtV5ihqlIT2PqDcW1pMMILO2Awelty0V7bxmYw0a/crMSbu06DTHBs/EOneUqHJMXnAynT1kP
	DJQoyvWC/+T0g9m0MMf0P7ps7Q3wjXhOFiIi/P/MBCe5UDtRg3E5gIVGg+JVgXxb8TDbUunUGpkeA
	yCpdvVHo7MSm4jksryj3fANB1ldRQJcqizkHPKyCZISIcj6vaCQD0GJVnqripI9tumyCfzOcHKky4
	g9bsFSHA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNZ-00000009YUZ-3GRi;
	Tue, 22 Dec 2026 03:17:33 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>
Subject: [PATCH 18/45] tools/testing/vma: test VMA_ITERATOR() initial range
Date: Mon, 21 Dec 2026 22:16:10 -0500
Message-ID: <20261222031645.121343-19-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DB36F180014
X-Stat-Signature: rwse7797nuax8hot79ar3d7mch175pha
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909454-680229
X-HE-Meta: U2FsdGVkX1+Fe+27L7Pr7osEQyqiHtBkX5rcuFi/uny9+l8zu/y1skc2wdNcBXoU1iumG+9CjC96qNeCb5lIvwJSB/36MRniEWMl4XhAeyZkg74hbpbJwTp5/sk4WU+/BHw9a9kYAsrA5O5EMOjjOqqcgqmM3NjZKt+WxY2tu0g6gbVVatwLPVUD9+ndB85iU2ARXDGezKZ1JIY8jSmgAJt0wUll/RF7oiXof5XHu+P9FoR1S1rOhi87HFLFZNRP36LZ7TgmSVZRZaJfeX+WIsSlbdC9eLWM9yn4fCodBTbfAJd42LDWMjHp6c3zjc1vjYyMNgGjzJyKlu/dHuVOwlks55bicrER3JdzToxJkq9bctnyJAhkiHijOHO4175tHc0J0VPVoso1B7Mu2JBVsRiMwPw80cG90L4RvYnQbYIRWn+i3iidLlyByZkSteGCF9kJW4+qE2rmMxcAzI/vTWd+iWqJcYvQ7nxpX1AtKHSKwgFMt3+VWmCD5rjfdokEfnySTvaPK4blDIyCiwWkyV1jFP8HRxZRLrVq7Q17oW7K3GAUj7bSlRdaI7M1VuuZgyWLRhltm0cW9o+qqE5UoNqVmap6T+1v1SFBIunCAYs+eNtTYKp83UW6MWWMXIyL1loNUX8Jg0FtnqDovlRWYWqFTI1oFM0LJTuwe/6/TNR/H4Yf6ZFXiCf5ZAWHEhxyWKUg3JN9PwwB3Y94xU/YUQKk+v8mbC/qwY0IJbryfIjO4iSuFiYriQIaGb6ls/7BNWlKPNvB6L2Wq12xn+ZAfZzwn/MbGbQOh3wM8NHfGzssY1oUYoPYEE/eP5r5AtwyXSBSJgqkfRX3EPNo5QNwM3xjjIIe1aB2ydn9lONt4CHBWe0kdneOUZX4sSV63aI3nSYnC2Z7qWbBiszBlGmCLCyPd8RZfPCdypiPcRvmX+kG029aTp/lPh4sUZnaUDAa+DPLU/Gw/M5utdmr3qE
 rc/Wgbco
 dl3Ng39TY9QbopIsswqalOsdJCCJ7ngYSGHRBVUkrHLQSyHVd7f98rJ3Q5pd/avAvIEpPWh0ebb7lyQ82aE19lNp5RK8aAXua9IQQYFBS26HlS/XgAnXf2GbHevMWq2eLLMvbKHr2NC2VdQ+C+y0Im1OxVEJz4elnMgPhPAsUKZnxRt5uLe2ogdMuvlxnMjTiihVwAuvo/Z6O0iTS8v6UvKGeDrUB5C23F8izPtCSfZFxqdp61TlN8m2T8Ecuo/cHUYE2QluDz8cEES+2eusdDF+CWMiZvxW6/TbU/2SOwJ4m3S2IoQYbh1iF32ppTz/DmkailDMR0uyS855JBQUHA+9RFqg7Nw1Y58HDUL1Rc7yDzrHckPohRwpMqlJ9cLdE7HPbksEFqN0HeeAOlogDpcAf2G5BnsUGBZGtSkzJZ+0pU9P32UWRKHlfcsX45JSwkAHBMqwhv44nrGS8edt2ULPQXdvykHQpx6nfiOQ/0axEiZ/rbruLRj8RyIWOzrkMVBtfa0+PjcZhCYMiiyLWxsEUHNBaz9LTyMQacXCh8qDpdZ9PkmZawa/bgl5h2mHxJUr0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sync VMA_ITERATOR() in tools/testing/vma/include/dup.h and verify that it
matches vma_iter_init() and stops immediately when max <= addr.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/vma/include/dup.h |  1 +
 tools/testing/vma/tests/vma.c   | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index 62b6451eb53c8..fc67c232e90ca 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -434,6 +434,7 @@ struct vma_iterator {
 		.mas = {						\
 			.tree = &(__mm)->mm_mt,				\
 			.index = __addr,				\
+			.last = __addr,					\
 			.node = NULL,					\
 			.status = ma_start,				\
 		},							\
diff --git a/tools/testing/vma/tests/vma.c b/tools/testing/vma/tests/vma.c
index e973e0a6d1a82..3480cfb8bce85 100644
--- a/tools/testing/vma/tests/vma.c
+++ b/tools/testing/vma/tests/vma.c
@@ -681,6 +681,34 @@ static bool test_vma_flags_count(void)
 	return true;
 }
 
+static bool test_vma_iterator_init(void)
+{
+	vma_flags_t vma_flags = mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT,
+					     VMA_MAYREAD_BIT, VMA_MAYWRITE_BIT);
+	struct mm_struct mm = {};
+	VMA_ITERATOR(vmi, &mm, 0x5000);
+	VMA_ITERATOR(vmi_clean, &mm, 0);
+	struct vma_iterator vmi_init;
+	struct vm_area_struct *vma;
+
+	vma_iter_init(&vmi_init, &mm, 0x5000);
+	ASSERT_EQ(vmi.mas.index, vmi_init.mas.index);
+	ASSERT_EQ(vmi.mas.last, vmi_init.mas.last);
+
+	vma = alloc_and_link_vma(&mm, 0x4000, 0x8000, 4, vma_flags);
+	vma_set_anonymous(vma);
+
+	ASSERT_EQ(vma_iter_next_range_limit(&vmi, 0x3000), NULL);
+	ASSERT_EQ(vma_iter_next_range_limit(&vmi_init, 0x3000), NULL);
+	ASSERT_EQ(vmi.mas.status, ma_overflow);
+	ASSERT_EQ(vmi.mas.index, vmi_init.mas.index);
+	ASSERT_EQ(vmi.mas.last, vmi_init.mas.last);
+	ASSERT_EQ(vma_iter_addr(&vmi), 0x5000);
+
+	cleanup_mm(&mm, &vmi_clean);
+	return true;
+}
+
 static void run_vma_tests(int *num_tests, int *num_fail)
 {
 	TEST(copy_vma);
@@ -697,4 +725,5 @@ static void run_vma_tests(int *num_tests, int *num_fail)
 	TEST(vma_flags_and);
 	TEST(append_vma_flags);
 	TEST(vma_flags_count);
+	TEST(vma_iterator_init);
 }
-- 
2.47.3


