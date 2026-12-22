Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 060FE60A3812
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxMpSnOd
Received: by kanga.kvack.org (Postfix)
	id 30C6A6B05BD; Mon, 21 Dec 2026 22:17:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BFFA6B05BE; Mon, 21 Dec 2026 22:17:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FB346B05BF; Mon, 21 Dec 2026 22:17:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5C036B05BD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3D5FE801B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:23 +0000 (UTC)
X-FDA: 85570158366.30.A4200B7
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf20.hostedemail.com (Postfix) with ESMTP id BFFB51C0009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:21 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=cxMpSnOd;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909441;
	b=3lf7SuY6gOruqaL8+3Z6vnwTmC0lvKIWz75Cx2w3pPQg5JBRxJ45GdyAa0HID7fSxG26mN
	Y3uwQYjj/9OSFsSyQmyK5A7ZiYH5b6pL5pTzOlBbeRwpV8Gds0w92cF9udCXsZwWYIA0HJ
	cd1yuU1WsPDMVJFLNrDC+dbwTLYv4CU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909441;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vLKzFD2HZw8hi3isWPIVh9ZLowdn4HR0OA3/LK3kEok=;
	b=2k25dFNFcTlG/LHGcVM2oODH6uSHehbIvjjdeLWM7ryL5IR8t8QymDIwfIo1Kcj+ALN50g
	9v91VHs9n9wF1ksTSdA0phiwv8cuDq1eRUUqghHkDPfoHhJ9Q+VkhRzUuRQQryzSnWQ+tk
	o6frjiz6Z0CjEuTev85zEfQoFHKsB/8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=cxMpSnOd;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=vLKzFD2HZw8hi3isWPIVh9ZLowdn4HR0OA3/LK3kEok=; b=cxMpSnOdXGwSbX5PkxO3MKmb6D
	g3EFG3VnVBGEnjsoKQXTaL3K8uGKePqtzPzCo/O/tqnPFfbpEBgCYT8JmsFddpaL0JHC0pIt7UjLe
	5dYxH6j2qOVNiLjM7H753SC2ckg2vYUw3nNg6IHeKWRipqo+PJcbCsElTP2hg33cC3A9a2n1OoPHY
	gsUlOAbvNxq+ivhN7RlFzq1Z+o7UpY7vohik9gESwz82uAAYKSARKsWQGVbQ5bwMpKuW0d62+XHWo
	y6q4KFLmSjpvFhbWr9U0XHQKtbOW7ciMiQ2magX8rpTFe9k9wkmS8ZVz2rg6IjDPY1PERh9CbEc4y
	TnoOeo1Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNM-00000009YP9-2yjO;
	Tue, 22 Dec 2026 03:17:20 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 12/45] maple_tree: Avoid 64B specific test on 32B
Date: Mon, 21 Dec 2026 22:16:04 -0500
Message-ID: <20261222031645.121343-13-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: BFFB51C0009
X-Stat-Signature: r4g9xjgtx6p5og3zuho5psmsn18t6w6t
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797909441-410937
X-HE-Meta: U2FsdGVkX1/bp/FCJzKirEH4J3b5n+kuzgnL/6hca7UW09oEE08BwMQwCk4qTA3ji9CXjenXiYR27NywOK3mDhJqW1xFex1ljChNOOC39Q+qf6RZp58GQGN50rkihJrv9w4kNqSHHmNeFVowNH8AHDaPscSxyFnQ8W8hY1Fekuce/PfjyKFDFCj1Ko1yOYZZt0RsEJRqzSdbc5/en5Ede4wjEQtXCEZW/OH18HFgBravEuN6GppA0oQTvcWknHb/X2QaELhBg7+RiFbq718EU1U8eyV/kHwwm6fUL2VepO1qRJIta5IKxZHxNi85EpC2jjn077LsnZnRAnDfeknHLOusu4avQZFx65o7aCUdOeF0Xt5crCtjwtkrFtc/Zh4aAHOtG20UTP+pcSgYMWujL9isQEP/q+rvVHv0RPrJ3tZXe4grUQ0qOjhvewoD64lEv1zcwsw9vALZtISTrEqOwOdk4d0GHx88D9bpDSUNbeGfzgOPJ+NJ3EWuXvvn1FPONqAi4Wkwto10BXdvUDv/uyzpfmi+8NMSczRFmQVXToAHmuYBRKdqpalAOyFRYZ3X80iqGS5jl/nOi3bVdiW2TQH6Mv4w9PrfyR2epS+fJemXJd2Odjk1DisMwmGkqzp27jfB1ut6P4zbq0icommi7cbY45Od4z+WFgTfdLsmsFx6mNx3wM0YtjwqqWTqEcq5cn/a2Qskt1+XelHADqscSRtuaH2y9EnrYmKPF+yQnk0pmx3l2MYikbI0W+ZtN4uA0A9B+0mVmcAB5DmAgw9TjMceZcrHJoN3BMi4584jqMYEYSbALtfComSTXVOfTgsoxeePCqmxlE35yGKSGt+z1J+E+YG+lDCMYbO97aOPcTf3KK6cz5Y4Pfx769TJMUYnAyWUY94HzO2+8T8VKrGDwDNjvsNU0s43Ubrf5yWwPaSZ8YYIxVgSH8X/dVEiEEbblbDv1yQwST3w7pZSFqI
 +lxcnWGm
 /1dVG2vQqmJka+nNmh+ow3qo2llkmax5O9x+HVCbks3+xZBmjDQ5ZGEEP0BMBNbfsZQq7d6i5D7mb1zmKDdHSRzyEi7xfZEb5CP1Wqg3ilv3d5+tYsH9W7apb4ydZLxvEDnicBkwiOdiDNSkmUfEeqXblmgzWeN8NfOYOxlsk7GvzbRYFF7dlvZ7ze01eMNcCjFMx2qBjXdek1Wx4BZwmykzzYXoOV+sPbKAEJo6UREYdxlC8KZKXkVwOrCSlX397ZsjJ8JhxUQEpUUkR2kFa/uFCq2bOeD49ZrwF7n9L6GnoQ3EGC0OxGjxDR85rk2Rp5Wo59m+auU3UNqCvDXDxQmy2iscVR5wJ10dH+jAYzhI69DRYDisuIxYzDzsIcHPEZcoETkXhIPXFxh9fnIeIqPPr0sBo55bPFCZAkN6j3Gt9Xh1jg3hI+uay8qTzIXxlKLhPQN76/g4mPWaDPPJaPn2sZ9/zAHy8tx8BVHd+xeDCzJE9nPjBfqkkz7iOknYuXkRXal1DyuEkopIXWvTt1ONpMJ5PP76ifyj9KeLtk8i4hlvv2gc/fuaogEIwQIpv9rjmePsQD/kozIl1xzqJjklkeA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When running in 32B testing, avoid running a 64B test as it will fail
validation.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 9d1c6c83f325e..2d15951917c45 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -36384,9 +36384,11 @@ void farmer_tests(void)
 	check_mtree_dup(&tree);
 	mtree_destroy(&tree);
 
-	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
-	check_erase_rebalance(&tree);
-	mtree_destroy(&tree);
+	if (!MAPLE_32BIT) {
+		mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+		check_erase_rebalance(&tree);
+		mtree_destroy(&tree);
+	}
 
 	/* RCU testing */
 	mt_init_flags(&tree, 0);
-- 
2.47.3


