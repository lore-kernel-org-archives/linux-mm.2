Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 323F8606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ph8yG/Gh
Received: by kanga.kvack.org (Postfix)
	id 57F6B6B05CC; Mon, 21 Dec 2026 22:17:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5567E6B05CD; Mon, 21 Dec 2026 22:17:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 494606B05CE; Mon, 21 Dec 2026 22:17:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1CEF16B05CC
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:53 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8317A12019C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:47 +0000 (UTC)
X-FDA: 85570159374.28.687AAB4
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf17.hostedemail.com (Postfix) with ESMTP id EB1CE40003
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:45 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="ph8yG/Gh";
	spf=pass (imf17.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909466;
	b=CR/wY6u/FXAGUYoBpO4cbL3aoo/TFzzi+3i9N5S7m9/zrKCwvsQW30XWvjdoHcdYeqwdlo
	xxxA2byiaM5ATCVEcB/HgmVriU7NuLJN69V4AJoDhwGv8kOnKFmIbaaYY8h91c2HYfMnnd
	Lj7KPO47esoeQEqWXk258InSzIY+M1w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cBEtG3Ly5ZHuKD0Rcccks0PehtYYUSxiYviSAEmdrUg=;
	b=oUBi2G8O/AkRvq2apa7Ip0Updke5DxAMKrv3Eu/eoVTY2XuFCuGvJnjCD8g6nYTrGNUveJ
	vuw8O12McoEiO5OO6g3bTxwNbAwpkvD+VYhCzGxNLvjxO/cbYOZOhaGj7n/Ct6r9shRYsQ
	MppqsZU8/ovUin/vMzBf402TTd8VVZI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="ph8yG/Gh";
	spf=pass (imf17.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=cBEtG3Ly5ZHuKD0Rcccks0PehtYYUSxiYviSAEmdrUg=; b=ph8yG/Gh6hOVteO5p3AKw7YT/C
	Gd/tfw7MnmzFmMcGeIvgnMFpVl5WFOE7Cq2de7pWXhW8Ip7P9O6u9bbEhrf4lGr2TAL0X2cVM9J8r
	U8p6mliIL/8Q4eawkFs6elW+PC9aLyCw969w2yvqM392ZS7RawjawAJ6LM+gZRwtHx2U9qKvzQ9Za
	FRzjIzhk+5CNjjllYytH1hO6sJxqVCUGpXSHT/A7ottij+kE3idpK7eVM13OCFbDmfbN3AN9xuQH+
	+hivqJQLWsY60tk/JvQ8oFLH76t3NDziHm5Xhf1uAq3X/HumLIiHQOwgreowVufMIkR+mEKK/Cstf
	MvVo8mpg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNk-00000009YZ2-06QL;
	Tue, 22 Dec 2026 03:17:44 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Peng Zhang <zhangpeng.00@bytedance.com>
Subject: [PATCH 23/45] maple_tree: fix mtree_lock_nested() macro parameter
Date: Mon, 21 Dec 2026 22:16:15 -0500
Message-ID: <20261222031645.121343-24-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EB1CE40003
X-Rspam-User:
X-Stat-Signature: a6hbzxqw3ytsahxcsk3ho9p7edh9xha8
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909465-896963
X-HE-Meta: U2FsdGVkX1/itL1AZZ5afEHcj3invnRdIqYk/xvYQrXFn1M1IZNOpo0rhTCvKmHZvuLV1Wg89gPu7w12AxALcUHndKidHwd8r5r5JSoEmApFZ95Ks1UnQmzEPDdfr2CfJyIt+eEZwagKKdG8f/H48obdD00vxW/aDVge5CFvEX6IPvncGSPHO/1OUMHB86U+iyQDTvglr+bh6dXhtMc+UPUzjsivLcDnc0X2UFxUS47C4W5Gv9aiK8z/5kkFM9Ya+Du+cod0CvnjQ1nZpLeLkD/8oZNOooJC3zLzcYUDnlEAcLM4Fhgzboq/1cLeud1MDuXs7/1ampGNgU9mvZ/vIixjfVKhkCQRBFrOh8cWOZ26l07npUebRvcjj0SYMo1LJWkWQogKwuaZZOit2z9f4qPyA3n/QBSXYmb3RNtZaojfm5hM3SwRASl2AWuaia9EI2K2iYnfHdUx7QDR2L9s6I4wq3Oy/y7Y5/EGCNDM9C0VoAgqdjq5R47EBvDHNgh8S4YfD0hcwoL4LqKPrKJjZ8Kb1hfzswUzEtm5HuiM7H8eovAmN0zKLc3nPXInH8kLwDJt0g0qZ2xQSA1rfsor25DGtvN4MHjDz+C6OOt5kww5FKSamiY7jS7Vkm5aF8nnmwXoxESwFf3x8fjunCtZe0PmPkLp2pATmli0As9Yo6XRUrxDx/DwAwD+LtAYIezdUnlRt12SkQ8BKdz/M8uwJKu4xLfJLzgU4g7kwMJaYRLguX+EIdXfXs/a9nsQyFHtLQPgx22JDk6gyGtuJavBhNSEnk46cZi2+m/LrRWJLF8hgPt0UhMymy9eVum1xSJ9hE9g08V1ZqFz0L7waQzf9Sut/6IZbQNCAFkpFRu8SesI/3n+h+ZND7k1UCRHm/8pb7quTbgPKsKcFDUNWs0h+ELelE47IdjOqGTLpZgmnov73W1PI2AWR/WzdWmCZzD1s7ZDG2SUDhhCi6Lw6YB
 uwB7hFQf
 qhl/Rs1gVHl+KbdR+RzTe/AEXDfdnc/e1eFppTQIaSKm0wT6jPuRFvHbzERqwd94XHrHYh4mAl367gQFTlT/EtzDjV6eSH4de7kB8QrgUWNdPfbnMnFwC1FwrVDI9/W2n3vOLb89oxsWUPzBSYiutTo/JvvGOZ/S0GE3leVj0m1YhMK699VZdY/5Yk6dHdIMyRK27QsjjkGlAys437Sx0xcljyzNN0gx6pusVQSeVv50V/CVf2fy5hw+hrsMtUbmp1bkeXuNXJhFeLPEpBO2pNgBLiIauq41Qm0SZKHd5Rax/C1uYt7K95sK25VfBtXCGVzEZwTGe4xBXUtE9PK1RK46VxagDMdGVwcSAdTn/n6lHY/xXqJ1egOcnqtnEZs3QsPbvmdW+ywMgyFFVhkp2RaTRRrEwxkV3GBi2zYsKzYhQsCBUPqeoFe3eZNMDlPhUsLzJ2xAT72fWtg6LD6Wk7hfaLGLoghnmVGLJCmztdbkPn4LnOjgMS7a8Wj2YhfMaNvEoafErs8eqaMPhT+PCwTHAwKs/1TuPvcf7WbERzSTd3NtCniy8IvYSdWDyOfBqgrEG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use @mt consistently in mtree_lock_nested() instead of @mas.

Fixes: b2472efe4316 ("maple_tree: introduce {mtree,mas}_lock_nested()")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/maple_tree.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/maple_tree.h b/include/linux/maple_tree.h
index 5fd429e055fd1..f733bbbacada6 100644
--- a/include/linux/maple_tree.h
+++ b/include/linux/maple_tree.h
@@ -303,7 +303,7 @@ struct maple_tree {
 	ASSERT_STATIC_STORAGE(name)
 
 #define mtree_lock(mt)		spin_lock((&(mt)->ma_lock))
-#define mtree_lock_nested(mas, subclass) \
+#define mtree_lock_nested(mt, subclass) \
 		spin_lock_nested((&(mt)->ma_lock), subclass)
 #define mtree_unlock(mt)	spin_unlock((&(mt)->ma_lock))
 
-- 
2.47.3


