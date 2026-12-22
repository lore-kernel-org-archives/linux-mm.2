Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04178606A33E
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FwpD2OzG
Received: by kanga.kvack.org (Postfix)
	id 8FF3A6B05B3; Mon, 21 Dec 2026 22:17:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D7526B05B4; Mon, 21 Dec 2026 22:17:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 813A96B05B5; Mon, 21 Dec 2026 22:17:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5A3776B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C00ECA1709
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:05 +0000 (UTC)
X-FDA: 85570157610.20.E27BD8C
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf29.hostedemail.com (Postfix) with ESMTP id A9A7812000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:03 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=FwpD2OzG;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf29.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909424;
	b=kdgTUaYMpCIjoRZup5E0UesJcY8+YHP9IqEtZlceaE8iMe53qT6TPc0M4RpdMMVLHU+5Rl
	p3fPuJ8raG1NRQu/1UXiNm8u1OeBlH065VRs7B3Hi2rpmyhO1MrUxbAZxoGHfot4PQbffK
	s62db1gV7qqQp28paMiB3Aj3un0TL/E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909424;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wel8iAM2046l3o9uFaqvGIVQfA/EYDmjOGMVWEkKbEY=;
	b=8JEmzUSncsDH84wlHBQ80EnHmMSNK+WFR+z6CFSB4uW18rnFQFMloqJyhhWN2yCfSAuKcE
	9EEPYzOlQaR8TUNS/dplT4L2gwsHhz4IRZiWbdbG3VHvtvE9osYmaqUwuSI+/UMeRXImiI
	I2Ad1LQeWTyYeun9bb9ZjqwJr15KzjY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=FwpD2OzG;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf29.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=wel8iAM2046l3o9uFaqvGIVQfA/EYDmjOGMVWEkKbEY=; b=FwpD2OzGAgYYRxOWACOYsi6WiJ
	AAZezpDuUk4vlp6MaurUE2FKS+o3foq62YF5DJPegc46GPlS1CrBmtdCSq7k0lI6S9DSmjJidUih+
	ZQXtetg8m0xtWqM8J9DvGFoP43xSriWQnD5e9GAkmttcQe0E7JixyFWiKbovqNKowL/ZPiwDLWS9D
	PbmEbaQWg0xMAbQG9fNt3j1q5qe8HRnnsaqw2Bl6osRI2P5PQvwD/su6wIKAz5jCutzlMWSN0y+cj
	Y2q8+FYYzJnNFG2i9K/W00hBQ0Z+zUgwArf8gHMg4LxLx/HPqyTWdl+OWthfpbNert/ItabsTqvpo
	A37eobeA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN4-00000009YIh-1XtG;
	Tue, 22 Dec 2026 03:17:02 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 03/45] maple_tree: assert the node size
Date: Mon, 21 Dec 2026 22:15:55 -0500
Message-ID: <20261222031645.121343-4-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1ei9c6gnbfyo9r6m4ha3dbru9afgagod
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A9A7812000E
X-HE-Tag: 1797909423-224662
X-HE-Meta: U2FsdGVkX18F6HCIGtnHr09SDZHR1tV7Gx7xtSTx9blkIy36VKw8Ml7nERppGZ5xbrVg07MPgnqxKfygZ2+TsyCFU2ErcEKIUX2Y5He9uYGXcybiAkjY5frPiwUZUBFr6qSDv7Ss9qWFzb32sLntscaN585uEPHT/JFFqfzApZQIGyXUEWpNIWOfTP0PbTVx8Q0bHo5JiMAunIKVuDYsyZSEbz4mCMTkjxe5Ly8K73ZPhLSEJ7IFAmuQC22u39xNsZK7Lxm60XXG9krDmQraL+7f4zDCuyPJU8tkqX1jxcrAi4VAz282549+InUE8EYFVGoSiijkH7TVtRGlgKqZuhrLeRZ4QQdxeJXG0QTZtjUNMfwg90mJ9XbzoCJZFds1hEVnEXoFu89RtCtZhGgOEsAV3y5TjdBaYszAAVtwKa3/FjWfXry+92h+Rev3AIKBxhBTxI5X4jSxzON0NWd5UlqRS5MSQCaRXu6yYl89pDFYbxs6iDwTv3PZ1hNsgJ4WWG0OyBgddDMBNBNI3mQnvBIkoLzOOFh2QuQ2slwvFGRa3YsrWwlOU04vvchVnApmwTDU62hXTHlqHeKdbkE/lPixkGLtXOjw1RULEUCjxTZeWpy2VMKeGNlO0aPFs3muMQV55JcFhf+bumOrmLBkxDPutUtFltnn/dGZDDn2FeK7W/0KYDq9rd96nm2cwu0nuthOKO1R10FxbAxvrgUMGutkqnsBS5utBr8gmbVogvOCng8Wu95K3VO4T+RcjbVKjcnuQG8I1CXZNykhqN9pJtPCIkhQmc2YrTRBmPpyHtA4RtjSzsmxwhZvRz+d/uqtkcDVyILNnrAYBNitnslY9z5hUW7ri/BUtqzE7XSS40DAM1aWIkBq5eNf0pe7xP01hxzrQ7p2B5cvCAU0XQgP0mPCZ2nU4k0ZDhAQPePV5v1ETwJfYqzN1hlFNM0S8vZn7iEIFtxzxZjFwg7M32j
 zZoABzwI
 iQI0GkTIOvY8sU+WIq9ZqzVLNowktyyuWGw7GSB8TRYuYmfZKNq9Gjv6gIojUHpxuBlmuaanYX05i2NpRkHJoRoC3/E0T3glzBJZObTPoBsSOnrz+HhE5MLr1IihbUH2Q/kXamZ9rsEEHAqawBGUIvkHffnLgOYVaxNLq/IacvIjr1hl9pwycJKBkqyYvoJeI8J/QI9so6Nc40oRsbZ1zLB+2jI7J9RjFdlrsTzoF6cQcrzL6jSap+a3uDLfOLO+V+KSbiGiqnDYCoCeJpUNqzz5vfnR4hpPsuBZoG3HgIjryzGSbVNs3lPnO0No+UgmI2PtcMP7zYHWPJlF2JN+bvhVQFh6l+RlE6BZu3HzhicpsF9XKr0jofsZcO51y+VjrG+Uvj9aG7DB1OO6MaN1lerd2orFsIkAfXMckLufzD2yKrrScIjQ0PfMu6kL5t+HjrNGZ9bUFFfLG9w5RkpSuKexHzkQ3mczUP8m/P3V8sBlobtZavFpr20IdTudAXRj1kZZq3DGU7UlexxY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every node type must fit in the 256 bytes a node is allocated and aligned
to.  The slot counts are chosen by hand to make it so and nothing checks
them, so a build with the wrong word size, or a count that is off, is
only noticed when something overflows.

Check it in lib/maple_tree.c, so a wrong size fails the build with one
line.  The header cannot hold the check: the 32-bit vdso of a 64-bit
kernel builds it with 4-byte words, and the node is half the size there.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index f7f51f1b40d93..9ef9126d18fbe 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -66,6 +66,8 @@
 
 #define TP_FCT tracepoint_string(__func__)
 
+static_assert(sizeof(struct maple_node) == 256);
+
 /*
  * Kernel pointer hashing renders much of the maple tree dump useless as tagged
  * pointers get hashed to arbitrary values.
-- 
2.47.3


