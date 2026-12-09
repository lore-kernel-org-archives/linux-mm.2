Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20E39606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BSql7hxp
Received: by kanga.kvack.org (Postfix)
	id 241AE6B05B5; Wed,  9 Dec 2026 01:15:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 219446B05B7; Wed,  9 Dec 2026 01:15:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12EAB6B05B6; Wed,  9 Dec 2026 01:15:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D3B686B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:15:31 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1B54414030C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:15:31 +0000 (UTC)
X-FDA: 85523432862.23.A7893B6
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	by imf03.hostedemail.com (Postfix) with ESMTP id 450982000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:15:27 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=BSql7hxp;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796796929;
	b=REmXAlANELQS1IhOPiFWVJUlMV3vIKufejXvarrOT2wjGaZWC56MKAhvn99HRBConEzAjP
	BB1Ofba82sod+B7W0EkhNjI26D3TJCn04PCLNSDe0gfSrffW0FmF4cSUiwZsgI23Q14qZY
	8RA6ylBKFsrOfnN/wMb0lceYqF40UNo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796796929;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W1MPpDqPYQiiC/J+nl1y3BU1hMQYg1mrznvFWAMelsk=;
	b=ZF9FPkaDYCI+to1YMmXzm+OoKmVdUUw4c+UlTt3XHRy8+Y6OBQ3WDp0dh4NDLvBGQCAQzb
	IRUauU6of0NsfYM3bvfDzcdC7mPU6qPKEHD/TGsTfFGdV/hfB65aWjh4qiYzxKpTc1YrIk
	vZ908CLrulv6vumXI+eojDOHPGzlZFI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=BSql7hxp;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=W1
	MPpDqPYQiiC/J+nl1y3BU1hMQYg1mrznvFWAMelsk=; b=BSql7hxpkW7HmC077I
	u5wxhakISBfetAvAXX4dLSypJbza1KwUNA+M7UBsTH4kqPLCliQvZp6djZr44d25
	z0yHlX87SvmadBAlnxQ91O9qTmLvA36/icHyMEYwk2RkZHaqJZWTA4NcP09ZN6TZ
	grJ29EI/H0g92C87k8pQqSAKE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wC3vxjk8RhrsvB7Mg--.15698S3;
	Wed, 09 Dec 2026 14:15:02 +0800 (CST)
From: liujinlong176@163.com
To: aliceryhl@google.com
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 2/2] rust: mm: refactor zap_vma_range() to use contains_range()
Date: Wed,  9 Dec 2026 14:14:59 +0800
Message-Id: <20261209061459.361239-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209061459.361239-1-liujinlong176@163.com>
References: <20261209061459.361239-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3vxjk8RhrsvB7Mg--.15698S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar1xWF4rKFy3CFyxArWfAFb_yoW8Gw1Dpr
	WDGa15Krs8uF1DCwsFvF18Xa45Cws8XF4rJF4DAw45CF15Ar17urWDKF1F9r1vvr4Iq3ya
	9FyDZw4ayw18uFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbHUgUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5waWqWsY8eY5ngAA3d
X-Rspamd-Queue-Id: 450982000C
X-Stat-Signature: p8ezpxoufjouhnyhktwbidu9sff64fyj
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796796927-827954
X-HE-Meta: U2FsdGVkX1/FBq3YZwLoUqX+v9RoGzaUz4puMb6hCm22wwu0J9BmQLNDd8BYEAWkGNwKKcvksg4dHn21Q//wJYLtIArppgvzgRgK1ZxLRoEaj8MXs+JlL7IU+W+ry20TFGIYWR6kVhKvlB9B77mFaCjFhQpTetQdhMrp7kH+KyY3tN9nNTwfSP8YicpsVccj2fZ0T8pzbOd7kckAVrRE4dQTOUyYEjZjA4zuI7rswjEUX86ZcmImZVIXf1hdZyCS76D/IIrFCIe2D+xXrw9SwohSc34Fw1EFCo5hGGCUZisUPMTuDEvWyvXkBHJfUH+t+y2v5usdsYgxxmg/k1UeZ0w9YEsAVSfN15wb9U3CBhR8/6WItm8y6Zsyl0OWtVbYaqplmpbk21GPYMQbpat60jqcy9/POFPZEe7Pcb2SnjEjpFxxinnNCk/jQDG91V0qUqRa1N+jYxX7aNDl2pqI1s2q5B6w+Ot7q+XAieJ/iH+KtdEE5o65ycZGCScH3ByAUP9hn1eyBmHXp85CBVdz0IL6EkJuB4Foqt/jYACH00ZKzoWhEDPMMj/dcH97L7wn5o+2TXhINa5SvND8bPWInc3ygpY0xBOJ2qgwZ218hI1tAJf0HrdxeunlFCAPXDtclCaMHTZ758UPSJCjK+Y8RuHTVXMr1SMB7uXeSPjSAYdmR9XJ9NIQMLA/7+8Rt3H72SZaLFMJr/6Xd8HxoU9MkBCT3fHQ2eUYWHZ/IKC7PsDXILiLl2ra1uwp7+Ffkl5VeOQo+0mtF1EBwGPgyaCY1Wn93acy5xoldj7WWUf7KXVXddfmUDPqcBefgjTcQ8mCSOyrmo8AHywJynm1v/l6aVescgor6dINWII2J4MKBlmcEf1OjQHv7ysmJwLWNSuqBln9DFpWq5l7tpMPyfxQb5sQRVwyUeEyE7WZ+Uub2mdHG2eY3kYP0yrjwTHJJabVjSHPirJRcPs9HeBsPod
 nZ8DY3tw
 pF+MSmHOtlIygDuP7owGtL7JaomYi/4waMGEntjpPEbpPeQbkOstkkoI9A7ty0tGijofe3MVvxGe8IAJBT1cIa07t8Mv9lNKPOdbz9dnurQJ5FvFhU0Bym+a7ePy4t2Sy/qlXOlLEpkEOP7Ma5Y3QPuwkiZanOnP3MQm/X4BsKz7m4AiaNR1Ih/JQtOnvym+6S2JlI86m7sF1RPlvUN9bMeHZYsoTt1s91p2Qxx8sk2aSgLL+9M0x5C74vlUc0Nfatc5LYDcEue3AwCL+8OA4rqGPdEO4r7/xUuMnzScUjJ0VZ5zn6kwvnb1bdBCLe1U+4Q9qU4xd/oiP+1+2IH0DWuNR9YJ7bIt87h5oktoYi2rynMNbdi2rC/0JJTPT6ohtj5+0Ax8518q3zoszllY1omKZ9MM/DrQO5ZueO3ms/C8xemEBmhtwoqRziimIlXD+n+fwqNQp9ZFFApei+0Lqn7Dm0YfBr71Q5zzXp456d8WW9J2m+Q1fkhOv1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

Open-code the overflow and range check in zap_vma_range() with the
contains_range() helper added in the previous patch.  Drop two local
variables and three lines of hand-rolled arithmetic in the process.

No functional change.

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 rust/kernel/mm/virt.rs | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index c11fb4c089bd..32749039f7c4 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -144,15 +144,14 @@ pub fn is_page_aligned_range(addr: usize, size: usize) -> bool {
     /// we must only assume that the leaf level is cleared.
     #[inline]
     pub fn zap_vma_range(&self, address: usize, size: usize) {
-        let (end, did_overflow) = address.overflowing_add(size);
-        if did_overflow || address < self.start() || self.end() < end {
+        if !self.contains_range(address, size) {
             // TODO: call WARN_ONCE once Rust version of it is added
             return;
         }
 
         // SAFETY: By the type invariants, the caller has read access to this VMA, which is
         // sufficient for this method call. This method has no requirements on the vma flags. The
-        // address range is checked to be within the vma.
+        // address range is checked to be within the vma via `contains_range`.
         unsafe { bindings::zap_vma_range(self.as_ptr(), address, size) };
     }
 
-- 
2.25.1


