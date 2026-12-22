Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F098A606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ud6aZGFf
Received: by kanga.kvack.org (Postfix)
	id 9770C6B05D1; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94DBB6B05D2; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 815F66B05D3; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4F6336B05D1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B2A5612019B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:48 +0000 (UTC)
X-FDA: 85570159416.05.2FDE8EF
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2F6FE40005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:47 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ud6aZGFf;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909467;
	b=Na51XZoC73i3mjD9ANKcSQcbxFME5dEHlXFtvYiQd5g0kuTH+Kv04op3D+Q/HLquTbBuXV
	cYseu4mBEFNymFyhFMwNGWdA1DUyrWWP9JIHD9a/6w6aFLyV7StamI/dsBo/GL5UwKWOdc
	wDKukq6TJqktk4jDI66VovrzzCQhqS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+fzVW+g3WkTKe07Y2dhFFh/bzoWc/fsiQKrh5nxGE1w=;
	b=m8cSfWAW0zUAJg7lzDzTzLthzqzz6jlq8J0YC/9J2qeI+sKytxnVBFKRG2ogNc1PpBaGje
	BcY7v+r0biBwJrqX/54XxWg7gzCAdX5lIxSAmMePOOfdfH4MvQEEh+xfBLy+C3WoOL3swU
	EGLektmhN8SVbLHXhNnVpsqpjGDfcY0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ud6aZGFf;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=+fzVW+g3WkTKe07Y2dhFFh/bzoWc/fsiQKrh5nxGE1w=; b=ud6aZGFf8QY1EyhmOXu+Y9hTXN
	vow9Bk3VYjHjZth1I2khklZLBOLktpyReGa2zgZe4ulQzrUkaGmg7EkFHKYPxFfr4NwYt6GusHZ0e
	aDfeybz8d26yLVjGE40Lwhvi77uzTW5csd1bkiBajQmFzOVNOatpPpYA83eu1nR2RejDwVJdL0icI
	vCYXh2Qeq7hz5sFgrrkcW0OD0xmLuGnE2vGTG+6mb3Lj55fmpEmqJOp/wxDwnZeJNe1ohhbQ+CHaM
	K5liJx42uPCN2tk4YmURBYfvCK/2QUXYT1crn9LAOZiThZwxrQEvMb/HhasedIDh0jELTfypAvKFQ
	4/z4Xg5A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNm-00000009YZY-0a1L;
	Tue, 22 Dec 2026 03:17:46 +0000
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
Subject: [PATCH 24/45] maple_tree: test mtree_lock_nested() in check_locky()
Date: Mon, 21 Dec 2026 22:16:16 -0500
Message-ID: <20261222031645.121343-25-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2F6FE40005
X-Stat-Signature: h6cte9o9ykbde4zh3briif1qg8e8u8my
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909467-257037
X-HE-Meta: U2FsdGVkX19/O/BWWWWGMn5RK2yK1hK23oaAUHTBFA/WWwgWViV3aUTOMMVo1UxKiaLytPECy+KE4LV42+ViXZxUPBxYJJYtBjc9xbljBJE4ncddW3Ep3bjiA/t7VvcaDA8vgXjFont+1WLTv74AoToYZULxJfvrisWwsShzSusvbEaepXbJh1DElMRF29J4Yth5bz8yCKSkYByeeqD0ijxzzFAjBF8f8YaVH9CokYkNQpj+KMmyhgmWljO0spiBNQMMt6BU00HjVyFqgT9rPcu5QiBfp5IN3ZHDSZgsb4J2fBqcb/qaUCOCz5xeHPWXqojD4w73FQOcg4QD13bDbMVPWIFR7RWHwVHJsrWUvD/X/WR/nvYtcazBB+MP9QnkQNiB0M8IT3cQwcbufsuRsSogIWhVjO3GSt8UsKIS5IjZ8D40PbjFOEs1Ify98c8EK3NStU/cdl24a2d3PS7X1bBzFa5ALATKS9QYGkREVhwtUnaAsRd/rHBX/S1QlIpZvmUxeYbnEMdxDZ9Pq4phWOvyTRuGkWJY0Mm7awtUMwi8seAT18wmvtKlernbIjSIpDaNsYH0lUcd5ZnzTnNI+LXrRGD0VQZ0XZVmDGal1Kb3shwPs6F/tqt5eGeO7taqVueay70lMEQadB7uhYAXDr+6HcEr5OHvzFbYF/9MD3V9/FZFQAUMPnIWQP3Aw9rYLHNZTf30CNgClzlmndvJAC2d86HfCS5302VTMNCsk5YopOTbSmGAPkKu/kCkybPJSueB53zrs8i1kGrnB717uiI24Dpc8dwriOf9m1off4AAv72YSDx84hi5YbBoh/cQJF3ensySZM9M8KOjrAd9aaTPQWhxZhxTAxQyW5lMY6XeLr0bGSvP95NwkpJfPC4glCatlMUFSlOaF00UFVYVQ0MN59Q1J7DSphU0Dv++rdL8vSUUuJAUXMBvbPpmgPizTUVaZ8Xnh+QTej0yWbe
 /0FEs2Wr
 OPOj7KB6LTYkbx8v/JlWZywg/4O/76S2Yu6pkJfSImuIBcl/A/E7bbBjL357B6FTlBK9QMkFrl5MhmPph/Sab7S68zFvo6lo2JmhyVo8vjAfS8oX1j6JY/KSExJuc0jMkbZmDfcn8rY2PqwLhPTC3x8ENhhKDwX0G/K7+rzqGTcV/d+9dfuNodbzKOuoCQT8pdznehENIbJHk7/DcCaQV1RQQpLLxiIymMn5yXH631a23CcIqxscCOICtq6KhwCPflNaz6aKRUTfuN2+GY8QmAzRwCC6rOBTmXrKSs+8QwXSkRvMxZhCGCiKfrwGrKwBDy9eFn9ntPyQo4BHotHVXn2swjT+JYexDCaE2KeCNoC1vDpNRseLoAM8XGyE1fTlhlXE7tqvxJ3I0B870uGTCk8MWqenniyZyVM80ETOznT+cpbVvdY1EwKR77KmzyxggRJ36GCX73wcSJEL7e0uGZbA1z/p6Xh008khHJe6zkeBllRv2Lmav29g/67M2R5Pb8hwgW5lnvZPs7ahpUj8wbLbob6J7WoSk4o3awypB04hGIykoHOgHAVqP5DNYdWt78Aws
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Call mtree_lock_nested() in check_locky() so compilation is tested.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 220a57d6b6740..9183243480a24 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -35859,11 +35859,11 @@ static noinline void __init check_locky(struct maple_tree *mt)
 
 	mt_set_non_kernel(2);
 	mt_set_in_rcu(mt);
-	mas_lock(&ms);
+	mtree_lock_nested(mt, 0);
 	mas_store(&ms, &ms);
 	mas_set_range(&ms, 1, 3);
 	mas_store(&ms, &reader);
-	mas_unlock(&ms);
+	mtree_unlock(mt);
 	mt_clear_in_rcu(mt);
 }
 
-- 
2.47.3


