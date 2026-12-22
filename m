Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CD24606A689
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3nR6nIx
Received: by kanga.kvack.org (Postfix)
	id ECC076B05B7; Mon, 21 Dec 2026 22:17:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E555C6B05B8; Mon, 21 Dec 2026 22:17:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1D726B05B9; Mon, 21 Dec 2026 22:17:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 969E16B05B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:15 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 09FEB401B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:15 +0000 (UTC)
X-FDA: 85570158030.21.CEDC595
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9144A10000C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:13 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=E3nR6nIx;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf05.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909433;
	b=Rk1YpV6y3oQZxkSxXGjQpiSAGGWflJyDKdZKbWl07FiEoj+v5xICesuNyU4bLrODeNPPNo
	/7XdLc1XdzS8urLD0ZQB1FgXdwTdjSIpd1X1v+Z+J8e3xzUomWtsJzgwkh5w8OyetWk+Um
	3X/Vy6Fz/tCiSYDHJn51QK9yCveQxNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d1frpu61HMw4vWBJha7Ug17hJxGaUjlAzCdjb/6Dn2s=;
	b=mhAjgMUxyVdZHp5JSrwc8wpiHeQzQhoL0bSQNWJqKdTFbGEg2tCrfW8mqT5+2rOjW1Z4Au
	Q3jitbh54WWkaD98QnGxl83MXaVxyxDoYrrSGK3SDGtYE/CYT7IdqqfGhq4BljOU5jknVX
	bA0/Tizr5uL2YIkBfisR4diCfR9BHWQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=E3nR6nIx;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf05.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=d1frpu61HMw4vWBJha7Ug17hJxGaUjlAzCdjb/6Dn2s=; b=E3nR6nIxgtMrQaJ9/bOvnQ8ctN
	VuFFcEW/1cQ1oPRp5Q8vjhEAdQFX6/djbMfAuYwvm9+lqgiYccWhrvNmNYxgLCFjcqWzdW2Z+5Wdh
	Uj+XgREZdnW3DkAOwYl10vWfJYiIcno6Ri3DLdxZ9zUkCjieV4SzR47NWlHBcGiTyz4yHaDWK+mWm
	2kkaD5x98i3bkoaXlqIQXdOylITVUYNYXtMN8fntgftV3jyBSOfFiiR0dutsZQWTY3RWz9SbHl6GQ
	Di5SlGYlqofX8xaBRXstI5pQGVxWPo+EZclXOVFJoXv/cLggRatysajQ1VIFwCreHCsF8JxhgbkfQ
	CeMnq6MQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNE-00000009YLu-1w6S;
	Tue, 22 Dec 2026 03:17:12 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 08/45] maple_tree: find gap under slot 0 when window covers whole space
Date: Mon, 21 Dec 2026 22:16:00 -0500
Message-ID: <20261222031645.121343-9-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 9144A10000C
X-Stat-Signature: 95jrpgmwuewemqpentoxmuc8y67psthc
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797909433-253024
X-HE-Meta: U2FsdGVkX18/BRCv0pCc0rHnN0CK+W6qr8iM+3JCwwAFD2n50ZHrfsPkpJzIGVTdar0bYnigGKA0m/WXBTwbMG2l3a56T2R3KwH/Dj8gCq9HKFx3tRr3gLDWWgScmwJxmNDKYvDskoHn+yAgrTmpGOEiGgb4B6Y0bctzw9vjHruX9z0MSVjcoTdWYN+5P7C3pOea1UgwtsueZ05hQWgAKfUZZoa5dJdG0zfKwtPHx+gbkG4+zUv3EnRvEIEoeNVkRgJmAuttfT8vJy42u8BWUgrfmmroAFQ8Ig00aGDNaqbdj9HSDcxKrmLPKKHT+juGiCBB/Beg5E45u2NmARQOA7f1CeP4WWiuvtm7k8t0hh19ydOfAGSNQ19AKco2BpN3TjKUVlYeYUpFxtHWINjBUkmDhD7j54hh7KxF/rW/a3R13cBpLAnrWdvnYz3XTvLqiS+WNApquOKoSL0975aRjTNPyrVIqg4w5SiDrG06RJNYvpxYm7wrVYj6ge4LHJdNgTl04Af/qD4/9l5p+l8ZslVelGDGQqQ9Q2LSIG0o6TTAD4oUIRdoNBrGqOeXkUev/YufzSAI6/EZcKyS0KC0l77ByS/s+6EFQnjCINx9i5i+7BsWlSq03ZDGtAgimnusU9+jd9YBvgLSV6dyN1LfM1sbIs32yD3dUaTrmpuUi8JhhPJHPAbN6TpRlUYzn0Jcq9mjhMkDKd5dEqg9ph3xxfJgQ1LBtNvxVdHC4/I80ySi+bF6eSk9ojI3dTrghS0YIjk9R7X7a4R2dXkcCkN1cOYOefg6xWjNUuABE1X583XhzYoq+Ag+EwjL440WO1rQRawdf8+tsoseTA/W5l0OjrAxbF7+POTN1gAQxhx88+iR8K67flpgk3rxfzl+IPatRelfJMLALPrfvyVCIRtblmabU780QHT/aq9vEKJ36S1kmeHJN2D4cuMNVAza42tJz7/nHVoqWk8r7V463wd
 VCu81Z6Y
 83JBY8N6mrYBaHXNqlLsm+fCn6Qd3LpQYXcDYbWIEKdoEBhdmmO0iXrqd0hgkWp39CSnhK3H7f42V4kmSLxs2hl4wfPATShziAaNoyiBGbMk+hKEs6eS3guwvQH0qsOsdQyn/ctVyxJ93NafiDYaxpXUIOFv8lRzrp0SNJ3d+KhDa7NCN6xLtFS35EH3qNP/tSG5G+In0xUMaqyKWXuwSKCaHraduUB7vqSBSN7wxlEyeP5QN05PH60zJg3hSRwOXgb2HiKlr591oORqLyL4rpdjQuSgIR0AdbGRgC4Ld7kQeaW8uN5pcW7uO1p3493sziH1E+FJjMyaLqf6+UWton/el5CQ06oeO78SYguCnDZNhBetiNB7MIWtzd1TxTJUMIe09THVXW4ZV60LZd5X9CB+2YICO3bVIVFdA1Yu00cRCH4GZmrP0ljeIN4tkCwVOV5oNPj2/ALmWOK8mrPTWzJDs7GDk7OsHbdUAGNo4QL95n1jrijhy9aLmb6MdGdNAvipQ1XnLdWp0/R+ms4C9ZPN9ImVdBJ1Tm0Btp5SU1/mfv4rrVSCI04/pamKrzdLcXMx6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mas->last - min + 1 overflows when last is ULONG_MAX and min is 0, causing
reverse gap searches over the whole index space to miss a gap under slot 0.
Rewrite the bound check as size - 1 > mas->last - min; size == 0 is already
rejected before reaching this check.

Found by maple-fuzz.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 9921bd1b28e13..ec3a4e01c8225 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4359,7 +4359,7 @@ static bool mas_rev_awalk(struct ma_state *mas, unsigned long size,
 			gap = max - min + 1;
 
 		if (gap) {
-			if ((size <= gap) && (size <= mas->last - min + 1))
+			if (size <= gap && size - 1 <= mas->last - min)
 				break;
 
 			if (!gaps) {
-- 
2.47.3


