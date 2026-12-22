Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25CC6606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHruPbUE
Received: by kanga.kvack.org (Postfix)
	id CF9356B05D7; Mon, 21 Dec 2026 22:18:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA9E56B05D9; Mon, 21 Dec 2026 22:18:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4A7A6B05D8; Mon, 21 Dec 2026 22:18:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 861B66B05D6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:06 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DB4DA1C54B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:05 +0000 (UTC)
X-FDA: 85570160130.16.A695F5D
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf26.hostedemail.com (Postfix) with ESMTP id 508F7140010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:04 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=CHruPbUE;
	spf=pass (imf26.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909484;
	b=yIwZJMfEjowYbSpprSm+G7SZEjgPBfrRdi6SsQ70AtVjqyjfCeiwsvSxK/U2qP0IR6XSf2
	ugtw7MFpwvwBsiDxvZ9i4xVQ9jsHg+9ylq3G7tnl632wnEZYe78Pj+hGgtn74mtM9OCrQM
	sA23YiJN6S2xXsVV0Gtp+rPF47qiVsc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909484;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DvNfi+cP7dSkgcQzY2HO4SFR0XWfVhLXXzNTt8r3HLo=;
	b=cuNVWNJN7NM3ypvL7u6EBoNZFuZ6AZdlw0jJv1eWUju2kDxtZlbo4vyY+WD47h1CXSORtt
	i3nEMzqxfc5IbeqWqlEcdSSmyCyVfrK2PY0OVuf4cGc4UgzZqeuhErxqVJFCedorvO9CTs
	Zlhl/+q9qdIT/x0gZZjKHDEgrVD3Swc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=CHruPbUE;
	spf=pass (imf26.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=DvNfi+cP7dSkgcQzY2HO4SFR0XWfVhLXXzNTt8r3HLo=; b=CHruPbUE4KbT/L689vnB6LgHVf
	C+Www3/uGa3kiw1Rk5PYy4cfCLJcGw+EKAdA3NCj4O+SAENoZFO/wJHMtJyH/8/LxFS2zBoNeXKPZ
	5wwF/4BY6JlyIYuas9Png/olRqp+pXei5mjJjEciz6C+ucchKD3FAtKtr0ITbq3/4HGtGyEhDfSFP
	Cn9gMDwcpDjkcTgsCvjnFlxurs4Hnar2mXLgVnMSB4PvlP+IFnN+90oCeNHgAyRT5qM7jJWGoKojy
	8t975JhIuN94yaoakBP9atlGz9UgUKGuEN4igav7P0H06UZxpki4uEZv9SvQpdKD+1+QJmhd4gmKB
	W7n7KpPg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO3-00000009Ygy-0xUf;
	Tue, 22 Dec 2026 03:18:03 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 32/45] maple_tree: set ma_root/ma_none status in mas_store_root()
Date: Mon, 21 Dec 2026 22:16:24 -0500
Message-ID: <20261222031645.121343-33-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 508F7140010
X-Rspam-User:
X-Stat-Signature: 7ebcaquep8u8pgtuo3hsuwiceq4wqx5s
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909484-421748
X-HE-Meta: U2FsdGVkX18eU8+jPwSS8Oi90grA2zaPNo4aP3tv/L+JaIGRrTI2YEASH79vu8EpXiUkiSjaoqq+/DMrOtLqLcPjBytHXKznSGa5eZ9eNdu454BPg9S5xbpxVA3At9PZwT7CT7JIXD0i0y7uE5Fp3NtdD5cjXDpgKe3bv6wnvOjYWhxgyghV8NWE9q4k6PSlramNu6AkNmWfaK3Zl3GU+ex2zcZYhv827lgYER7ZBbIIL1XzAf1zgyRXbjx4JoJZKsk9DZYUOJw4pZ1biNOa/0a6QwpWN9+E11mOslOLJP0UjDfNuWLVgOSKBk1LHe0ssyz1TGsub/UPPBbfp1LZqDE6owjqlm+YUGVMux9E55cjsuMuvz090QN8mSyULGfIGril1U356ROrQdF3vu/pwTq6yWN03qKfEV0R0u3KGNNiSHpbLDePiIlgY6xzW63bMXueOYqK0irpuc6Kk/1apUKUXX1QxaHTmV+1be6SBXPXba7SgN99mjNwddNMKBvDtq6xobR3lstbxkG6/tdf2OmBaX5I4uTKKv04nmZgyMRYDLRUQLLCi7x0K5/Zzphvhf7z/zANve1eWiuoydT/2te/Bvfwnbjgh45usLfczh3EcqJdIfG/EAgOkzEG6uVM8VKo+chsjkHKZMkomTVw3ajgvsz6Rc4Idw10+aW9nJq2kRg1KGOL07p+RM+oVK0kcUnBNxKf1GeuOAc/R8utvXlGQt5yxCq+bFEVFMeIBkqybqNVYIsCWOSPjr9vXjoj1DET475pDYHKRiU74Fi9TraO1hEf++K5bvCt8ByTBd3X5gX/FRcigg+LSz6mMHi8Phpi2X+XocoZ2YbNj1xAMkVqvpHxsaFDYLS+4uwb6roxM6363GbXfIgW3tWwpd3/RhvDuyiQemtuWXizHB15NCitBh9MD0VxtP8mNymjoZNjUOzbh06/vioQ3hJPfaCxcnnqWIFKzk2ftsmuQgA
 qNmIIlxf
 FjEbWIu74uFCpknsNHohR7IW3SZTvUVHvFneLUZEvhbxW+XODOe+NoDIprPQ6ybefRTcUHKHboDtjRS9Xtllc2RLwH+Cpdw01ZtlJj/U7UEcJzj9eSwR9fjfvVtrBRSGn1cCpAyvxdU+uOhg4JNzdiRioKwhZypnT97EHP/OcSSkP851EKxE9ONEwBtFayIUXpiUKKa77orwsm2DT4+rGGlkxE66tnsy8csVc4bhwlBB7vO4i3AkzchF9XEYuBNuDOAnv/Gw9UZ3/9iP73MxvgxagBX5SBtrOw8IeBU9QUvbohAtd+u8ToV9lqIv433ZAI5LGr4GTF6lR6X26CXmwmLt7StD3jH3bBUe9oQ3rmMCeAoZaEa7s6Ko4a4faaKU4t2csgIvv6/O24I203TjQlb5LA10GwkugLc4ynbulnTG2rFk46DLUsfS2CvVd+Hsg2AgmzjfaNrrBtEl2rHUvqeq7AswpAqH37aSr4ah9rVCYvAC9hUXBM9zhDWTk5S9Qsmj4Ypd1hFnLq/eMoVCkm0ByBO1BrUU5WT/4vS88o9tQJEDyQcs2q8HIexNyjQNErci1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Storing a non-NULL entry at [0, 0] into the root pointer set mas->status to
ma_start instead of ma_root, causing mas_store() inside a loop to rewalk
index 0 infinitely.  Storing NULL into the root pointer left mas->status as
ma_root, breaking follow-up reverse searches above index 0.

Set mas->status to ma_root for a scalar root entry and ma_none for NULL.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 2796e41a3b899..a2b30201ea877 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -2838,13 +2838,14 @@ static inline void mas_store_root(struct ma_state *mas, void *entry)
 	if (!entry) {
 		if (!mas->index)
 			rcu_assign_pointer(mas->tree->ma_root, NULL);
+		mas->status = ma_none;
 	} else if (likely((mas->last != 0) || (mas->index != 0)))
 		mas_root_expand(mas, entry);
 	else if (((unsigned long) (entry) & 3) == 2)
 		mas_root_expand(mas, entry);
 	else {
 		rcu_assign_pointer(mas->tree->ma_root, entry);
-		mas->status = ma_start;
+		mas->status = ma_root;
 	}
 }
 
-- 
2.47.3


