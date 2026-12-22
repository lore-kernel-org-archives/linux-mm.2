Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58406606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wt7f1o0
Received: by kanga.kvack.org (Postfix)
	id 6912B6B05CE; Mon, 21 Dec 2026 22:17:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 669116B05CD; Mon, 21 Dec 2026 22:17:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E3BF6B05D0; Mon, 21 Dec 2026 22:17:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B066B6B05CE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:57 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E1A02A9A4D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:56 +0000 (UTC)
X-FDA: 85570159752.26.EAD91C0
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf28.hostedemail.com (Postfix) with ESMTP id 677D3C0002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:55 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=1wt7f1o0;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909475;
	b=KOpZ2JQ2Ej2daop1UHtXFGrtTI5anjAvkQwmQLYJYCGNIbmP8ZOBw0J+mDvsVG+uBFRBGL
	PQBuBwS65XBibCuRh6l5kBMau88nixRdeTwxQPCE2Qp/w1NL6U3Wsrviek3iC7oEtuipwu
	AgHjypUL+pKj4BNwscvITKaC6urAGtQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VvHuQxwgNwae1QlbTE1G0vTC6QG37Xj1ivejjyke0PU=;
	b=SUK6IWatWSjO4JkEgmo5jchSfCNoCfWlJCkK0AhgXZw62J2iaNMMp7JS9Gb/zsB9W+jf09
	t6iVEE28FacOxFF+S720Ld4agCOFzgZdLLY/B6zuAHNPi7aYuiTI97wp1WA2DhDBdXw6F/
	yDy2L9Km16amFmW2qOSE+Sgc/7AUTHs=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=1wt7f1o0;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=VvHuQxwgNwae1QlbTE1G0vTC6QG37Xj1ivejjyke0PU=; b=1wt7f1o0b20mzzy3jCd5DJqV2h
	8yXst4cRAA0jgfuTBAtedPpi+GoLW3pdCqUKU9eqtbGj5ekC7qA7JeN2ke8Sw21170inCaKZj6BvI
	lf9D50SWGypan+/eJs3cgoqTmYNSbcsxgHNknAkFSmb1ICrNm7shWLSXR4uAk7WQ3432OSxb9BM8b
	GuHGkdzKgpp8WUDeBb4RC7XCAS55g207ML+i1Wc7jpUIfPVzDfT0STJQ2ApAukJVEP6/qGGxnQPi0
	nH43T6iFYP78VfRRk5RhbXETjBKmcgYjVubRoOrPU4QcpIm1qF+praWPzKR5UBUAUSSvGWnLFjE6s
	cGW08cZg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNu-00000009YdM-1TSg;
	Tue, 22 Dec 2026 03:17:54 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 28/45] maple_tree: drop kernel-doc on mte_dead_walk() and document Return:
Date: Mon, 21 Dec 2026 22:16:20 -0500
Message-ID: <20261222031645.121343-29-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hxtmhspz6x79si8amfbzygjua6ppp8u5
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 677D3C0002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797909475-256799
X-HE-Meta: U2FsdGVkX1+lOJpfV2PTMqGBshURcE8/oO17z/aWmTIAg9jZ1k6SK1t9bP2+lHwwZmnRcczrrtc2nKB5r6uWe6DTFLsDrjBWRdiPPmrtUbo3M3pfpMu9C5+ekS24ODbyJLhgFDt5uuZP4eoJPZd1qLr0Qfc5WBplRh4ooChZiaUScaTI+lAr6n1CfbgpB0Izcz73TLL1a+D85IMl8fINQI6gVwaRpOr2MtjiQbxAFbxD4vTb0pCDqu/I/OswwOEQoMc8yLXHSbfVRK8+d4Bt4ZJis1X/Y5k7gQnyRoJ9LMI2o30qp6vWu9cYbWxMBWvn2kl2jutBAErA4Vv3BrN+BulgF7g4EYkr8c/qPf6zk6hVaYKihHvE+On6touzd1EdZ3cQD/ABHqv3V2LDKv+aEvtcwmkitMsMihSbg2Um47Y/ZBQvDka7727+XyFp/9xsctz8QthQYvM0vrGk/FiUxf1ffgYYj2YmdkKY8MrlW10MSroy9MKfc17fFDFyS+P5k/jrkzxVZRQpxq+0TQSD2CmSb26BsZ/whzqGlRJ9eA0JeNkQXluTvZhlVkl/0Z+Rh2Ni2hi/M8a4kW/JDqWRSHyVVu9AgKaCXkmx+2jbXCqtiAb3QhqpfV5vyP8duWiHZDoX1bDldhSN+7p8rSmQ0RKMthoCNtBfxwX9S1VDoTIkUP35+Kh+H9borxpLe5xTpMC/11AOE+T8y7qdMXfxvfhLPNVSWMJ6RnFn1HrPp6ROTeDOldI8Ad2R4CiYcO6zHc2YP8+eH6bWgOZKLXTe24lFsLoXAEOhU5Ows4/PWTstcFz30YXqz8ZfSL0Lzwapp2jza6z3aLhMK5hvj+SvQcmMS+WwZFXEGkAmJ0Wq+YIRIQ12rRAqZZ6x4/swjGZ40C12yaEXFS5setKjiCPKRqjVO+hFtFoIVIxhPRY3fP4BLWXzcBKzb8V0lEohLWNBxi+veUO1pJWCFQks7lj
 Yw0gpRmd
 juF2H1BuCFA+2Pz7Q6YPbJvkcfex++q9NmmkZDo+FleVh0iL3Gsi4bn6abbNfMKLQWKNNPupKFOa9SYkqQfzSa2zdwyS9zhSgIW/QPvMRojVDkP15SBBJfOMwnHRbhwGX5Y8fy2j5tQrnAwQrAfdegtBhHAPD9mjuw5UkYBzKxeOAVzU+vGZxhzA/0Nu0JJguq7+NlY35L/FH4kQ7RPI1p8BNUw/EXW0FzSFpFhLUYm+uWyTKp+/VupDqazky0Z9LQUz8HosMP75ZdJC9jR6YIeBTVbBZDYDOqhwlAQhyDWfx7fllvSfxdXWv0g/3meOOoiubiWDJLU2ggPaexIDo0vya2Ns/rXFR6D1nXjDXqzZPgYQ06VQGCGQwUOqmv1MVOR2j3zMbM0wkrpKuWRoZ80z83Z78RDb6Z1uN5rkiiH0D4wNGWXsbsVVBG5UN14b0DlixJq+1dhgaDUp14oK6eO+TdwhUUaKaSOnRQlT2KgmkfGp0SDY3p44hKWlA/3ufAJdOOKONYlSVNiF5Yj3TKO9V+5q8SzOyibFbmxJ81X1EB0NBCfKH9w9ZqxMWNdg780xJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mte_dead_walk() is static to lib/maple_tree.c and never returns NULL.
Replace /** with /* so kernel-doc stops exporting it, and add the
Return: line.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 3c4ac73e24003..4b4ee97d642a5 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4818,12 +4818,14 @@ unsigned char mte_dead_leaves(struct maple_enode *enode, struct maple_tree *mt,
 	return offset;
 }
 
-/**
+/*
  * mte_dead_walk() - Walk down a dead tree to just before the leaves
  * @enode: The maple encoded node
  * @offset: The starting offset
  *
  * Note: This can only be used from the RCU callback context.
+ *
+ * Return: The slots array of the node above the leaves.
  */
 static void __rcu **mte_dead_walk(struct maple_enode **enode, unsigned char offset)
 {
-- 
2.47.3


