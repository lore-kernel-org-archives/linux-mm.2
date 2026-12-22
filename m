Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59568606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Il5P7wtV
Received: by kanga.kvack.org (Postfix)
	id 6B8036B05D2; Mon, 21 Dec 2026 22:18:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 668246B05D3; Mon, 21 Dec 2026 22:18:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5306E6B05D4; Mon, 21 Dec 2026 22:18:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D1CFA6B05D2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 348B4C0471
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:59 +0000 (UTC)
X-FDA: 85570159878.06.2B743C7
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf03.hostedemail.com (Postfix) with ESMTP id B008420016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Il5P7wtV;
	spf=pass (imf03.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909477;
	b=uNb+WkiZTroqb5mlf2RZeBuUtF/YQlVCQqTLFcxoZRWfobHh1gz1531hu70Gf/RhuUBTkS
	C1YH2ss8enKlc1HtJR/ZGulXneRMM2W0Y08tVNyxq29BmLMNfSNbZIyD8stxzADH//bb3D
	hDBm6hJDSbDDRl4KjQiRq+JWEpBpttY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4glCNVn5nDnQjzTEk9o0Xzv45oyWydijkzkp1IX52uA=;
	b=nzyO3WRRGtVeNJqnJNz+l4WMInx/YLTY94xphneNiPoj3llUYsYqVXbs70K3zonF7s1TDB
	p8K8M1lAAYhVqFnfBNQZGgkrNCAdhbAI0RDxefRtutTav0JAp8DuHNCkQNEwNPZ/e1vE2H
	hdlfFE0GacgQ2aIRiOaJ/C7b93bWDpg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Il5P7wtV;
	spf=pass (imf03.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=4glCNVn5nDnQjzTEk9o0Xzv45oyWydijkzkp1IX52uA=; b=Il5P7wtVqKTLlhvG/BSpjtUPXL
	Lrp0xQhjEVST0/KuVdiVWilb6cgXHOpqbQeVT64m3QY+mXzakSSlNJFg/d7EboblyH/Q0jDWQrGYI
	NvcMAYdXq7D7eYCw5KasZWYmTeA5UhD/uBOSQfpz9pPW+oM3A1qbwjkUkMa6Tcc+7D5b8hTFdibFm
	A/lfUf0UzD3BFsezIO25AFsQTTkk/rSbiMZi3faaOx3JAH2NfPeT36/5/6E4ORxaFbUaROq0HYq4z
	BZWV6Lz6okfQtP5/oRs2fWPLJ65zdHNm65G3B+GL0+cF0VQxjUyud05Ifc1Ojuv4CMl+jAJhEhHel
	HkDMcp5A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNw-00000009YeB-2sLB;
	Tue, 22 Dec 2026 03:17:56 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Sidhartha Kumar <sidhartha.kumar@oracle.com>
Subject: [PATCH 29/45] maple_tree: check existing entries on wr_new_root in mas_insert()
Date: Mon, 21 Dec 2026 22:16:21 -0500
Message-ID: <20261222031645.121343-30-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B008420016
X-Stat-Signature: rz1c9kszxzjz495dazpm678iu77q317x
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909477-796546
X-HE-Meta: U2FsdGVkX19bBu3Wzidq4sMG4Aj33qgnVKI3wnXbQt6696MRLNaersbsD8w/Jx4dEDTuy0diGU8x57wPuBvD0pNrsybghGL2zJLOiYw1KXgf0AdfCI1FTKK7y3yMFKFdTjtFtUH0wY7q2OXIKH8jSoUKmReCG5zMlDu4BRoX8xRZC2m9q47D5ffrEWwWT72F7syMF18yAishpwZHdC3TIeC7jcBIjM+NQh3zpnsgtztWNvDsxk0M00+Sc4juU+RalHx4kDkOaTeW0m76aZ1/K+372L+lVGcT/sOBLJfTUUMVRW1lwxI2fLCtKwHmNxv4+0wNQoTxS+YD4ddmwYapLheyKY4ilbjHSasrdTkUaJyBpWCV//ey8c908aGaqcqIBHFBbQgISF68eW05LY4Sj5SqW7rYjaTzVlB7oEhGFecf9C1By0dlwx/odeT06GZfFavVADTYxC4R8U5Af+fpAik9z6s3VQA4o7jTICaPRwzEN9fzeYfzwr6z/wBSsT1OyyS0jxHEHmco43X3BNCVF9C7vwihcsR3/Fo3hyk6yhoifFPd/70e23MKrSUXOwJL8J/dg2VDiSscigShgRETrevCbcS3wWBvRHKICJ/xpyvFpsNdcXR55wp9LV5QVs1xHuVoMWeQL3pTklGBxk8uG4LvmbrqxldJI8eS/rizYfm+DuEhxYEM8GoC2rEEz7Ai25ff6YcMLefbeXvtEP0nUaXKG46BlBxk7UYWdbXYDNVR6694C1QNM9PrMg7jpZrs4wxOU54X0wc7XiRKf65F+4GXG3I6Co6aCrqP1C6C3STq7Ih52+LFpQRmclbtZ56Pw6/sOSIDXafUPyVfMYNHV9sdA4VroerIMu8MJI/SaS2SlASDmvmDNtXNHpTE+EeeaaG92nqrL4qYpVHyp55F/YuPLt9vRcriU/wGJWWCL4FWaXHNO/Hjvf70VWLUdWOEBKW18SM51UYldDq2jB1
 gkK65G32
 X2YmOJjHJyU3Bv2RJURls0iP9K3D/nOM+3F2SQLb+8Et6iVThz55bIlZ9nmf386BeNYHM3bMiWaXRTnlCXTfpzUo3VF7EBI6XGZUhWDV4zU7LARvuyu1eLuMwq1FmQxzA0fJ3y72LtmBewO3KlGa/RcIjkQdylweOwe1WFyCqUYFVCRUaiUDfQ6/P/XTBbUB3W/3pBt5WbvD6SVm7K9NaaTh/8rZsOBz6vj3NTNPAp6JwhtZG6+h456NqaLhULCwOHvbwUP4bu3wBkXk6wPodHdbUw/kbc1imrGFkTH9HGzzTuXMaRmW7xqbBDnWfoepn11BJwsNojD0rcLefTt39656Z1DiU7Kq6LxaISRzAqD3dZsJK26XilmQbA6YMewuMkR3EVOZBLZ5uep5UUAT3Yy/cmnq4J1E3poPkQ4/mLjPiScBc3QxhIKqeHELYQPaNrRmvMHpUFFuSnhHBAh9ADUCH9aveUcHp8BLzrfMQCkPegY8qf0d0nY5hS2FaleRZ91DgvmUl2Dsw++noPUI8jnbodf54GyHQTgJ+5NJZwsAeV21a17LUdVzuckdzuwW6dC3T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the wr_new_root exception in mas_insert() so inserting over an
already populated height-1 tree returns -EEXIST instead of overwriting.

Fixes: 1fd7c4f3228e ("maple_tree: convert mas_insert() to preallocate nodes")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 4b4ee97d642a5..e20a6d2b53bfe 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -3843,7 +3843,7 @@ static inline void *mas_insert(struct ma_state *mas, void *entry)
 		goto exists;
 
 	/* At this point, we are at the leaf node that needs to be altered. */
-	if (mas->store_type != wr_new_root && mas->store_type != wr_store_root) {
+	if (mas->store_type != wr_store_root) {
 		wr_mas.offset_end = mas->offset;
 		wr_mas.end_piv = wr_mas.r_max;
 
-- 
2.47.3


