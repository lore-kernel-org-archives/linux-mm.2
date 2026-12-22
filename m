Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B104C60A382E
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mglysFdX
Received: by kanga.kvack.org (Postfix)
	id 137F36B05BE; Mon, 21 Dec 2026 22:17:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E91E6B05BF; Mon, 21 Dec 2026 22:17:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3E086B05C0; Mon, 21 Dec 2026 22:17:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C59C16B05BE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:25 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 37A9081766
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:25 +0000 (UTC)
X-FDA: 85570158450.06.3F5070F
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf29.hostedemail.com (Postfix) with ESMTP id B50F6120005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:23 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=mglysFdX;
	spf=pass (imf29.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909443;
	b=kQ3144+m0eFzBOhyMbqxfg9nxySyZMTDI14Wqk0FBw1hWOkzIuo9YCYWyNK68j3axztJra
	4areqvSGkynELfMWbXneho+944jr4Kb3DlJsMS8Qix72hlIPrgdKWkkROLz2jRl1GZ1iVJ
	2NJ+jf9qf9RpUjuXn2mbAw3yH7V0PNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jLoTYHGkaGRCdT8jyeDgt3kvlWABkzFSlNDpvSAhtGE=;
	b=18YF0pSsJ0JYZu73YwDkNbx4zhUWkaJgd3Hvng0GaxRS+qgHRit1ows+SIqOjBEjay7O1m
	KP0GiDu2vn83a+OfDtAHhhX/vSK7bms1IL39nHN80XO9u8QUYPUDXrijGpfSRCmruontSm
	9JUoSh0Objw5QkrqqjXIYidDti8kF2I=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=mglysFdX;
	spf=pass (imf29.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=jLoTYHGkaGRCdT8jyeDgt3kvlWABkzFSlNDpvSAhtGE=; b=mglysFdXT9CGtFzWqt+Kx8LaFA
	h5DObVnL9M2FxgYBQSAPwmFWQg2Nz3Ov8lpNKMukJ2x6MFCXruOgGz2rTTxdQXJq/cqav9rVxX/mh
	2DaV4uFjYmkKscGUldK1Tp5ylvgWHnFNi4Ek+SEKArp7w66pkdFOVl8sCUBenSNt8IYqr54WyKxB+
	FspfTHCabQBAqItVgC3JyARXoEd2QP67FHIPHEwfBBRhhmeaEsC/j/jJ3AU5RmasUBCJdMvhWOhd/
	kCB9ODRLjiJzPm07E7rksKoNm5a/J1OEGG4jn6562HnMbnq3dwYLZcm+LXk6GlilwtRHk76ZnycUq
	Am2+uJrA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNO-00000009YQ8-2lC6;
	Tue, 22 Dec 2026 03:17:22 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 13/45] maple_tree: Ensure entire maple_metadata clearing
Date: Mon, 21 Dec 2026 22:16:05 -0500
Message-ID: <20261222031645.121343-14-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B50F6120005
X-Stat-Signature: fsxr8yy7uht9o91f8arkxp6dehff16xw
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909443-217713
X-HE-Meta: U2FsdGVkX18ibXkCaqp7W8IthgOA0+W36AULM9WywpdIgfZKQrvt/l6kjiV+2Nr/bGkRE62fP0WOY3IxrqONTH9AiRYxZmK66bkfmk4zxl+HMJ+c2OqNRph6aHcIpqAyH9Qnlc9F2iI0FmQwnZayxNTtSv146k2qFk86U6R1COm0+NcW1PAq4bAEQkqqjTSe6i/BXOua0BmjvZHTbNZbaNeVkcwZeQN4XU+tI365ePiizT3osteOvnU5xw1G+wFb6yuYi+yT3l/LW+iizWs6xTpSiwRFeEa+t/tulsTkAlkt4XuYxc4UzsZ/nBXwawRoioUOVoFN5H6pKV08Er2BnorRGzcqEr0prTNEndB16SHoWvgJTjq8Vky31BKGydqiQXKdS4Pka7oAdLKlv1HRR4pe0SwPVrSq/PGGGNoWBcppjN+/caagm6Jo/z8pZUoNt9Bc3Fai4nMie8SKuihAYSKSYKDqIjd878rpnNBf0hdwzJALoUlmbVxV3wzftEYHJ+hX+inVl9Nk+uaAIpT2k8FAu/mDFDuYicNJQHJfImstEfbCBJ2kGM5jt/essANMtotOjsQZHY9qpwT3yR4QxOZcYGbe/oN7V1aF/7gbB3GgRn2gA47G1Up5gkqMPFIQbAc1sNgD1M1zWeTjSFtwBfZhVKZxcEA46bHWeo69z6TsTcLPYdz++t0pXS+ayVhehteVi3+Gitvf7IxyIKpvjceHbtoljdEKt2yVC2hvC+QTIZy5hFr2+xwFMxbArGdAJm8t2eQI/+MqzoMu7giMhK8kurcNm+i85L64N9ssx/pOjgxQ8/xNKWg9wUCVxeRJ74Gn66YJAXKEmpXpICIVYDltCtSYmBPlN/OrIsfoojwoWPHUZ4IephIFvFqqXWrcYJ0u4plkUFk7dVTZp1I1tkBdaYlohL1+imQ+Jb/jEIG5eOpdyMwO/6/0vBFqDk6EJKppnyc6CKyqggxU5SY
 c/cNkx/p
 yUGC1iW03h2Jg0KNXiySnbFTxg5/1Wuu/8Qj/jRu1BxQp7JgKNVrBf607+fPMBAWP9s1NKeZ9xh6An0mRwRal2A/Wx3a86lFWPkuJh/+Sd9o+f1rw9+njvSQtdP6eZ4xFaktvjlZO8yxhgX7VI1VrIZQqUQ7o5O667Ql9sacqhsAnTPM4M+OwKm/jbUcgB8kfD/AWKPcI7QEofBYtwc8489aQbjme6/0uU2bF/1wpW50+hwpkdUlmUrsgNHdrS7xOFlZtNP499Y08omAmj8TeJozPsY5Ph0x2q4/WnifZnw8zI/HKMsXJ96kwcpJWuP+ot8BIgjYUR5vnayAxpzwhecbII1xQ0sr8PW2d5Ay8Y1xQxlJvVFvoIcVuAhaGohhcWZZ38TugZtpLj8JDRVh4T/60KpMDI30i7NM8QiOlh0+SjcuIoJULHhtwjQ+57O7kJaZMxEEAUN7wKjyMeeeoFf4P9RACAQkjJLy33Ji5E0JafSGP0Mz3ul/AiT5WzPeEkE/tl+aoBlKuf4XCu5AW6qMOmIFLTDsiYwmboonfy1jnpoDsF+f/2bgQX/g4FcY0wQTC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avoid any unused area in the metadata from leaving uninitialised data in
the tree by implicitly clearing it on set and clear.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/maple_tree.h | 1 +
 lib/maple_tree.c           | 6 ++++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/include/linux/maple_tree.h b/include/linux/maple_tree.h
index 3892201d7efd5..5fd429e055fd1 100644
--- a/include/linux/maple_tree.h
+++ b/include/linux/maple_tree.h
@@ -75,6 +75,7 @@
 struct maple_metadata {
 	unsigned char end;	/* end of data */
 	unsigned char gap;	/* offset of largest gap */
+	unsigned char pad[sizeof(void *) - 2];
 };
 
 /*
diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 0dda9b2e1401c..d5176522f8583 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -761,8 +761,10 @@ static inline void ma_set_meta(struct maple_node *mn, enum maple_type mt,
 {
 	struct maple_metadata *meta = ma_meta(mn, mt);
 
-	meta->gap = offset;
-	meta->end = end;
+	*meta = (struct maple_metadata) {
+		.gap = offset,
+		.end = end,
+	}; /* implicit clearing the padding */
 }
 
 /*
-- 
2.47.3


