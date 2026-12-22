Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7769F606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ihmT5JO0
Received: by kanga.kvack.org (Postfix)
	id 817486B05CD; Mon, 21 Dec 2026 22:17:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77C3B6B05D0; Mon, 21 Dec 2026 22:17:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CC096B05D1; Mon, 21 Dec 2026 22:17:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D871E6B05CD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EAEFE1401AE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:54 +0000 (UTC)
X-FDA: 85570159668.12.35AE412
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6AF9B40010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:53 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ihmT5JO0;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909473;
	b=sLukvSoOkMQBeh/skbTrMCsvi8wIEoxHtc0QHQrAQnXUME2Dz7p4XAzvlnOHW3VteI1koq
	soCZdLRToQWLjO47O5WV9RZXVF3LNIAq18USQO6+5n/42jIgPkX0l7zM413O1JXN34Eh1v
	QneY9mWtVB8iWpoRp1j6wLx1BGMGHzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RcphwOqPw8RP6w14O3AA6bWReRfpYszxDkv1qrRQiOM=;
	b=6r2lDP8g4GgHBmtPJa7YehhpLfrb2vPOI7GfbVF1OCaMd6JfTu9xQfgVsTxco8Tq2gBQPv
	g2iC9iZGhm3zowHfJ9XJZx1dM4bOK6IwpV86cYDfntlC1tUOWE9k0J/XRbot4mH1dPhtTD
	cRB38IXmKyLezTjlMW2RKgcmioG40Bo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ihmT5JO0;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=RcphwOqPw8RP6w14O3AA6bWReRfpYszxDkv1qrRQiOM=; b=ihmT5JO0OFZekSCnHkU8l+IsGp
	+UhOoKa2fxdpFFMcD/NXxsj17hYZExIrHw6KYrBGI7Aj3eh+kylNXnt9EY9cgS/D5s4Qhsbu/8/US
	ykKaRoFr70v+/HJbuvtQgJnqiDzRluBYOqCI9BSIkhvdUJSLd7mBDeVAlUDkP+lf4yVRBp3xboqSF
	GiV9UKq6JUx5h20qLhUz9z3ZnuGZ1fnWDynZA6HS/4+cosarkPKrZcRYd55k1T1tuX4SH8fixKhEj
	decfhgAap5VoUnqe7dtn3CT6D8Xv3B30J8CIY2wVlceP0OFhg4m7hcqr+pyYeIZtseCmigwfGLoan
	47YwFEmg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNs-00000009YcM-1SMd;
	Tue, 22 Dec 2026 03:17:52 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 27/45] maple_tree: document non-blocking gfp requirement on mtree_dup()
Date: Mon, 21 Dec 2026 22:16:19 -0500
Message-ID: <20261222031645.121343-28-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6AF9B40010
X-Stat-Signature: zet3up7ytz6uz77dw4ziqg67zskyh11z
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909473-764762
X-HE-Meta: U2FsdGVkX1/tPZfn0klfhOdUWVLU2HI0AUFcy7xDpkjDbMavbamL4MJ2wtv0MIOAArbonYQlCeiQsguiVD0UyVi7jU3vtPsB2Yp8dMMtw/n0uuN6Cax+74aZkGnlwqBpxwl1LUZLbOK58yWZPFH5QYtH9QxpLKoFWRZ73OZolk39nTesA2Ffnyu0Rulcc2YHhk0I6hRg6bt90DZap6uoPyXUiC59oh7E9wocecuvDrkq0gBHSi25jt34j64VzLdgiLYyU4RfTA4EE17cmIT3RsvFrwP60Z7z9jtcHes+RjaXjByJyVN6wkgsDUay96XLB+tnXS9R+x0uaaAXnzhQ2JXgqGRHZzBdgWBq4W/J5QQrFb7SQ5JZDpRh6L4UEQMTq976kL8ohBGstKVXHn61labaashiJfOmyuDjvPp475tGFhb0hyRrLQg88fVjsJgpVYdZy6F8AQ+4Vw1jVNzrOhPRs50bZufkpOaeJPTSUWedI5Wx738uSPgIbEbftJeqyIz+WJ6NVcbGrtXOS1iSBI3+R2QRyHM0g0CTEG8p+/rEhcIagrAik8VzHqpjVUZVd+as8xbgGFsWxzlO1JrCIYtlBwuMZd+CF4h58XYx8uaj2teRTU0yhLYh/ukeZLi68RpkLXxOa2d9IiIulwgXbeC/TY5+aHE4DrNdgfTsmS7BH3zRGyPaAyMce8KQusHnxuJ5Qfu31DnAn4SNCxH7494vraSWwnWX9BT+JgssU6Y4mYCiETtIdRUvGaK1VtJjFHxZszUPBhBCX6SoNu9/e2M1KqiHQAswOETDQjgp0EKeRVu/W1XFLFc+1GIkzk0KKOpBvxfUu4dmLL6yOJrIHrMKAaYKL+ENu+UVGokGk7+vYfRrVrmuQ/ZPmYWGhD8TX0Gr1Z9qMrMO5bD0sxCaHG4rssCNFqkN28m4N2t6PlsfpDIm2yvB+Beg7qUW10JHSqjwuiTLCjF+6RgjdVf
 vOchxfIG
 EKVH4bHx5/7zxZxMw8atvgPj7HcLRc5JpxTZstTmqcwzTPVAje0fWVmNs+kPtp5L5aFVSVicjwdz8CxFtyNuUcaIR7sDs5yXjo9n826k4aVvAgA/hNLhYjXGlmNhnJ47vnYbsFVwAsrpC9V+ch68lj2YNuJuWPvE3/oYpChAB28qvQcm6H5bZhcGFoxVjeoDsB3rkY+GtPq3Y0BFzgGWIVEfdZC4Lfg2RYqRo7NIOFB+6Gvd9ZjVxLSJ4XbhWnSi11zloXsoY5yAQX3C2Cd/NWpdcDdbEtsmpn26BlRHIiMFC9VXbEBAul2QjCfssq4tnKk8wiR/NNb9dKvmQ/ridWXx4ZL+Z/PPFXE8H3GrUCDz8Je9/x4zJETP9nBu8Kqm+K72RDFgxROdvhHzOes7QWds1+3veXIzx1IcyjAFuJxa6U7U69N/x6siezq3exfo3hHg0CS/hmGHTR43hq8g0xH066r6OlpsKUdfOdyazrOrfG/eH2+rgpDNgQ8j5yriCwWj4qWAp79sbgWdTxmjBfTmBlI+KYmaxdTM0G02BnjyV0c3Ykd7yjg+s856EJDItQIcn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtree_dup() holds the internal ma_lock spinlocks of both trees during
duplication, so callers must pass a non-blocking gfp flag such as
GFP_ATOMIC or GFP_NOWAIT, or use __mt_dup() under external locks.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index a08e10162d920..3c4ac73e24003 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -6425,6 +6425,9 @@ EXPORT_SYMBOL(__mt_dup);
  * The user needs to ensure that the attributes of the source tree and the new
  * tree are the same, and the new tree needs to be an empty tree, otherwise
  * -EINVAL will be returned.
+ * Note that this function acquires the internal spinlocks of both trees during
+ * allocation, so @gfp must not allow blocking (e.g. %GFP_ATOMIC or %GFP_NOWAIT).
+ * Callers that hold external sleeping locks should use __mt_dup() instead.
  *
  * Return: 0 on success, -ENOMEM if memory could not be allocated, -EINVAL If
  * the attributes of the two trees are different or the new tree is not an empty
-- 
2.47.3


