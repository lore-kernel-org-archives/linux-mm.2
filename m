Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A672606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hjsQDNrF
Received: by kanga.kvack.org (Postfix)
	id DDFCC6B05B2; Mon,  7 Dec 2026 22:44:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB6776B05B3; Mon,  7 Dec 2026 22:44:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA50C6B05B4; Mon,  7 Dec 2026 22:44:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 886356B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:44:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E1203C0AE0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:44:58 +0000 (UTC)
X-FDA: 85519424676.01.4FEEB19
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	by imf02.hostedemail.com (Postfix) with ESMTP id CAA8980007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:44:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=hjsQDNrF;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701497;
	b=uPaM9pGWS+YmbbffTvNIjobx04wNq9O0EaTf0/Wd48MGWAmx0EAXTxAMeHwPIJgdCqHSRr
	osGtlSV4VLi0kS8Sx6SkbaRELFJA2N+24s/NyOnyubpnJOGoszzqhQ+exOiAYcNEzV4h4l
	uUhgb6gOpfke9qZAo4zf2suOYAyi0Ts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cbBFr5TqkvEpSXQPmRSabjONa3JlEUgHUDBLY7ewFb4=;
	b=u4Hse9vXnuFhepz+yQFskHKa9dqwx0IaVe87vCIcLtLID94Jn3vl8sUJOaehd5UFq/0irT
	mHrfv2+U3dlEEUIA5CnPvu789mOKt3Z47q8kL2wJmyyStdB/3qVVsUi+TpnzZUNjWzRrY7
	ioRyF9U+Sm0E4jmy0AUBppZKLv0Jg3k=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=hjsQDNrF;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso1551330a12.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701495; x=1797306295; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbBFr5TqkvEpSXQPmRSabjONa3JlEUgHUDBLY7ewFb4=;
        b=hjsQDNrFgFpXE4ownFgmFBKRvtdJl2EMBHwMCBpv2ygJ8MEY9B3kUpmMOBhjmW9NKT
         yzRDl8Fm9YilkdNepWrwyhINEQnxKmqiBiHSjlFYJuooZPOmWX/yTihphj2ZvAo5FgSk
         GouAWyHlwoi//oxqStkhcmpYjitvMMQFVp9OWTFjsau+qwkUFS6hn0uln46/pD4QwrBo
         mkuHgkrX6Dv9YRsiaCtxivxgwAN4blGTLTHvBvWyb/oWBYJBDmAz3oRSHGXhQdeUETuo
         d9Rd78FSiYNQGJY5uiOFdJIvxg5tk5arB1uh6MvSz4e8x8x54f7f9+eUR9uvz1tbDlyv
         xN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701495; x=1797306295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbBFr5TqkvEpSXQPmRSabjONa3JlEUgHUDBLY7ewFb4=;
        b=T+SxgYAQFzNtfYY54JCRBKC8zjc3h8AJt5o3AAQhnczbY9iIjrjIAp/0PI+1j223gG
         84erpZthtupFLpAVg88Qryk5ZYfOx/Q2Kt2q8PbuSEixjEo6/t2phu4qiI5jLcElbDsh
         sIUDXE7pB/MdpgkhRU7bfBpmhy93VVXvtiK3w6XI3rEhQ1Rk7n+ayIHLmeV3lzsiAxfU
         ocuKkyLzrjrYL3Qfbmx/7nGEMuzuhhtpDEHUIWwpLyDxiB847YJKEOMXwWCHRYWqJKNS
         febr3CIWJJop9aigUS3osphHV8b8zcrdH9I8LuIHyj9qN/FiXZ+3xlYF2qKgi6mFRM1V
         mUcw==
X-Forwarded-Encrypted: i=1; AL+hErHvKT2v7FM1cM4SCnrk6jiZL6pm+kTC6sQbn8morOzFiO4c+6O8fcXOGDp2BvzvzpJGK7Lt/Q1d1g==@kvack.org
X-Gm-Message-State: AB4q+uG/OXicVqfnSvdXsCs6Lwatim2SKi70INNnwzBHs4oJD1iOi/HN
	YFHJfV+Q9ijBlPEPba1/Tz9I0zt5RceOwyOTE4mcLMFjZCCjMveow54ew/2/twwdFcU=
X-Gm-Gg: AZFdTZdPDt4FctgX2pPWKUPdglPqcFfUi3UyWnsRo8p9kaWCxQPb8ZVxOL1JwJu3rEb
	DI4vY5hqooZjU3lcEh+DeRKuNCtPHbTih7UTR2d1+xgi54p0xAj7Fvpp7UyrRLNdxxLexfhTSkN
	nQIAGR4vOStzf/kNwurqV8MaEE8mrAGPUZzApPjAtde+8gL6TFglgFDYivJkuwhOZHFq+sfGXGL
	8C+OEOcNuKd49r9SBNQC3LiYL55QbsG2JkeDi0uPS41q+4oDVgyLkjbvdxw0Jszd2yHzBj6qKs5
	Cpf7jgVax3ZCXr+ChgaMvieXlhn7vVFcXLEQLaJOp/nVn0tkjmiQiWLouCMI0FvsU3MFX3HtLCK
	m44M68CcGmuMicZ124sBUMcoJcxxZzRcm2R4GCzLZRTvurcoJSoI0NvrEJjJNsXXyfCvPWm4J8a
	EEYDILZIu0xLqyLSDRhlpGhOiCmnI7to8ogClcI5GxR7Leo4TObHgdzY06saQ02MF6ma0HV5mGg
	cVJlAVUKJpEBESzYBiGLzbTNwZLeWA2g4ZN9kYemQmi4HAV481cPUb1utzpo93kIDrWn8aa9+C1
	kmd/n7CHAdJWGTk+vN/mnAviBd/ZlxLHxp4CWJKDAMYM0NxzLZo=
X-Received: by 2002:a17:90b:48:b0:3a4:b30b:b501 with SMTP id 98e67ed59e1d1-3b5e054cedemr11842367a91.9.1796701495205;
        Mon, 07 Dec 2026 19:44:55 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:44:54 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org
Subject: [PATCH v4 2/4] xen/grant-table: reject compound pages in xen_page_foreign
Date: Tue,  8 Dec 2026 11:44:29 +0800
Message-ID: <20261208034431.2106799-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: g5iew1zatm16wqy5fppyq5xiyg3zmcfw
X-Rspamd-Queue-Id: CAA8980007
X-HE-Tag: 1796701496-566664
X-HE-Meta: U2FsdGVkX1/9PG4GuscXIXkKBPitR2pO1QSY/AzfyIDrTSCpyIzTFS/Mc3JtQo4Hid5AUKmiYy+jelOUyhN0xUnmZzWLNMZIYdXiYJ0Fde3pEO138RrHxKT0fM2xvqwsGc5Yt1P3itgw02jBsy3pLiD/ovr6uqOYyRryR+xJWKBlValnqmjClCuNfmC7FZi3uNymEa38NU2fF/pqx09/7J34JjPLyweLLJE19Z1DjcMJYLNvmAhPq2lik41eMqzHt1IqatzpvlMTW3/Am2px/4/6Wn3S8GYjv29e5kIdyTS1pViDKuGeeG1ouUlYZIxZMUfXssyKgw+pL5XEotYvtDEyNw9Y5lkv5py7CszSa6AEQnXLl4ndCKyckTiB2lHUTm0lARfPqdUroMHnH+RZU5fe08/IMCz8CEqzaab6q4l7e0yNKEpqtekF9oXAX9yRAoKCkLsQ7ia2dnniuV+sIwMqBJDbrF/i/BcZh0k08mSTJZIi2HQvthHAU6cs1GzqajVOoaec6MxEZbX/kbx7Yy+oA7AosFASW3A1Gt9nkHzxnBJDvUiHLhhvnXQ3ciqnnQzJuT0hz010WZfvUaRWrOfQPNdK0/OUEKdsxlGMAv0AuolU/WwTQDuazn0bGD2TG48EPJzSmgEMU4P2OBYQEe6IKwsrDkDCTuKoCTcLINlh5yDdhF5AEZio7R0JmWg0NpDLgi5Yb1S2OKnbh1AHqHbMexNK722p5iN4GNnS21vjKjtam3foJIAkXvvdttWfTPxi48IWr+YHBJ5UQMfDsmG7PVgsAQrDXkcDOviWCPnWGJxXancURuHL2hXXGF4xyMJrtMsEN8vfeGIH/6QVwcCcNiXDQQWLiT/XHWpwYajU7CbLW3iyPb559OdohLksvtEa8RbNZ4t0Q7HMLHTAxFES0cnXg7DDt3PN3kXub4MMnWvf7P+ANSECpRbkUzOATV7Ob6dRzmDC+FxB1z6
 y6Pj+YC5
 5ZKNhGrfPRKp72B76a4UqNtVqZVPROZ7Xr29uWZB1R6Xenbwn+SJjyjL3wUIR5n8iedtbsg+g3CUZpKR1F3VGi65u58A7mVoYAkmRE2qKy45ah72gQ5xskxoYGXSKlJDU3w1e60MZkKcY7J9MeKqNjJuuMwS0AKB7eeves9UONeP8XpDywhZDmjxC0mWCozXSs88B7rTRkJl/WpECTzeSCf9dIPrCtOGD+6XNZ04glwyMUV5vjRre10zyrKLfrHl2TNXpk7tdYQerQjNjQesnCprNcZ5yPrn+0S3VvAro8IyhL4rZFL+/9wysR5l27FpYtcuE0UmjN/87xd9A1a2u5cH96WWA+N6PGMr2NzN7yoRNbO4mNkxEL/wR/cp1hGW1OiFBqjJFga4q2HaK4WgH1ktIntazRty4MKZTJpKDuY0AtrOAhpU+oNZgnEshpzHEfQDKy/aYNtx66NSkmA2C+oj4Su/CGfJ2B3TCDDG5nvi6MKr6al/T8NqrLG2UGEfaBAmS6KgFxFWhBAVHDORdvRZMUr4YU6cqJ3U5ZJjzf9v5KamSaCynC8Uzjmow0NmGSYBqVXfqS1ECLIU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PG_foreign is only meaningful for non-compound pages, but its test
accessor reads the aliased owner bit without enforcing that constraint.

Make xen_page_foreign() reject compound pages before interpreting
page->private as grant metadata. Genuine grant-mapped foreign pages are
base pages, so this preserves valid uses and allows PG_owner_priv_1 to be
reused safely for compound-page state.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v4:
- New patch
---
 include/xen/grant_table.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/xen/grant_table.h b/include/xen/grant_table.h
index a33a60a2ea72..828bdd32cba9 100644
--- a/include/xen/grant_table.h
+++ b/include/xen/grant_table.h
@@ -294,7 +294,7 @@ struct xen_page_foreign {
 
 static inline struct xen_page_foreign *xen_page_foreign(struct page *page)
 {
-	if (!PageForeign(page))
+	if (PageCompound(page) || !PageForeign(page))
 		return NULL;
 #if BITS_PER_LONG < 64
 	return (struct xen_page_foreign *)page->private;
-- 
2.54.0


