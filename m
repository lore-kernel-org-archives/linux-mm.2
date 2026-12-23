Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B64C9606A699
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlz378bj
Received: by kanga.kvack.org (Postfix)
	id 5935B6B05B2; Wed, 23 Dec 2026 17:51:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56A3B6B05B3; Wed, 23 Dec 2026 17:51:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4591C6B05B4; Wed, 23 Dec 2026 17:51:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F2C886B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:32 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4A004C0993
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:32 +0000 (UTC)
X-FDA: 85576746024.10.DCDD94E
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf29.hostedemail.com (Postfix) with ESMTP id 71CCE120006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:30 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hlz378bj;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.178 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066290;
	b=rYcQ1rYHO8cUGc5y+LcHC1KZb8RuZsr7TgN0HQNnFy89YacqRp8uUvlavbPgO7zMKSGONU
	kKeeDq6jkxKwqYvUzBrrrzNw3nIaWR7fPREy+0HZ/esRuHJNJpE/d2bU0A47Z3j+19/BCA
	wMey56KFdH9JgimEU8XeowBa5b/wlDA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066290;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
	b=Y2oPnR6zdszUn3iEiffS+zH6hheIXoPwnEP5Cu6IHT23oCkr9hgucB/73wQasN4ij3Hhg2
	0QCIgUDB6vpDJjK1+E7M6lC58rmGeIe8Q77h4/dVJ1cwu5fsS6hKSjzSgNmhjr1wgbcdqA
	+oyUNAKO5NelrQShc+TCgH9f7lQR5qM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hlz378bj;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.178 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95157d59e0cso243544885a.2
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066289; x=1798671089; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=hlz378bj+zXGsIxGUbpnvipwE6zbhbn74TrpDPHFB8+pJKJOJ+h0F5webjp6ESjV9L
         eyM26ZPCHs5Sidg26tpYsTW1DaLZP68jLhAhbjBcOqxxK7wL//XZ2QyEVn57ACjCEvB1
         rSlcpBCrmCx9aWwjA1DKzPdmCKIJjPobT3NFbuzqFkns/ZoYcjRGyTD8+TDiodXsbyMf
         LBHIPQMI1Vn1TscNhmhLA1u7UtKK2BZBChM1JnUuGE3ktsl4lL67c/qJJFJQwprX6st5
         PFsNvmdoIwXTlVOIJtsg2W7sK1i4Alaw0H3brPM4+hlhJBtw78VMs7lxFKqkQipwM31e
         mRYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066289; x=1798671089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=1CEmOxdIqS2xPNUyZmknP90A5Ut6RghT8XgILCb5ri/bV/fYCPIyCCFzcLXCInnhUp
         yxPGKszbAA4AsI9OqOrfJSGHx7+aoKrT0Kd8KfOjUbSU892fizCp8Yv9l8BUtm3bhedH
         t8nW8u/7FQtLGsOEoAuNWebUko/f+zwHlvNW1LzT71K2nBHLYNVV+hqSnThtGrQ57JhM
         3d+Kmj7/hgxmmsUA4ysWy7ZKpKXejV0inMmgjcqoO7cdt9GiwZ41X8+UuygVhIjXZDQn
         Bwx257zeNhuSIr/3DHHbR5ujuobxGoUl2GmO7DzNtx6Dq74SLxcH6vdxznqMcQ9EbwJL
         O23Q==
X-Forwarded-Encrypted: i=1; AL+hErE1W/GZuYMvaR/zidjFZwc9qpmzzoICmHkLQxH+eiRgi0TLOQ5twGhZpbtn4XiMJeTwZGAMiJGmPw==@kvack.org
X-Gm-Message-State: AB4q+uErcj/QRea4ZXBTILt/eU1NsvhshMZvKOVFUe3i514NcFj1Av12
	YpXx/UEY2ouD8RRXbYVnPR/MVR/cc5i/Eu8UxNlcApcvoAvdSrSNDHjx
X-Gm-Gg: AZFdTZemPd1H90j70IzCdePtEAmsNEcbx3kjDkyc8x438pRkaMNNMTjPcWoYjb4V+Zi
	o39Lk5rgP6AoVME55E+7AWHBT+72R5RDOfFobaLTZDymAeYkCuPniDIHZXaVqTSW/4V89j483Oi
	YlgX8DQgnQ0IMHevsC8Dn6J8PMuSobbxDq7OI+t2b2o60W6WK+J67bT1e2cD9y323FjNRWv+Dbp
	1olrLsg9744DygSGCJL3EbkZYGap0uT0gXVD+1la5ongx0K0ppnaFHPihXBNK60Yjr6FgBiL4eE
	UbOAQPKFgwjyWNUaVEm3sYIt2ZocjoCh8BIgi/X63e9lhFCzxnPFzbTi94Qr5vv8+5hmVG/hBY3
	MvsM8QHAHw75U7kcioaetCdgqT5ILNO+28sC60s/GOGrOcoMtuEAJkbZzxH7oai7uEMC9Tk2Ktr
	Kr1pJ/KBgsAIMllH+zQLTRg0hKhTdCkfGDG8ublAXCti4UfX85LCY/6zEjtC5xvJK+vP7ok5Ff3
	lXnkgx7Nbw3CY62xivES9RCR4mkVuLFrITGMZiOHwtYv7fXrWpMfrgwyA/c6bGjXA+BNoS0s6K7
	WzRGC78q9aBnNG+rW+kzQ4tbQ/eIPwVuvR96vbrE0KsPOAhG3hdofFPimgA1soaONNCMTVwRkh9
	YnNz3L7+5ZZaLt/en5ULYvZUvLw==
X-Received: by 2002:a05:620a:4542:b0:939:5cd5:e243 with SMTP id af79cd13be357-95627842368mr1263202285a.6.1798066289586;
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm1132335185a.12.2026.12.23.14.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 02/10] ufs: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:13 +0300
Message-ID: <20261223225121.304-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 71CCE120006
X-Rspam-User:
X-Stat-Signature: 97bxhuu3a1i46mmrbgz1d35dx6kw6gag
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798066290-467195
X-HE-Meta: U2FsdGVkX1+VHgZU7U4Fk/DDgCxqD1Ar/y2bPQAUtQbwBfP18nEnKP0TDFpaLDugMM6j8FubNBOK3kiBpz1P7bPK4Yi4AMRxFtjMfsQ5HyWYGyNCdg4tYDyLtFY9OlOH1AILzEcSp4IC7DrTRPq7yA+24RsE1wfuPVQkBixOPebpWU6ezOjVFHSHy699ab7uVfN+rGSltf32usK/XZjnin2iMcpQeLe4+vunJu+g/nrEIW32W3QFigqrdwBzGynYXPMK1mom7vhfOlWFlQgzqzEEV5FEsBIqiqI6Y9YYtAdRmXTCtUQYu0ahIwm/28BUnB5GJx8Ws3GSyxzqOTQQCbbCJ7I0FuDLyVRwNblbp64sTHDahDUWsW+jjaBnLohPYOLHw6lY17kdSF4TFXOBQQHCmKIbwN0Z7uF0SHSxZB/EcD86oqCF757IhjNdHm1+p2rE/jQPVlOn+C+6lK4HbgPgZZ5NK2E2/k8PkuyuOiZHqHvRPvFxatRvG36emhBnll22eAsaRZZWR5i4Jt4KiB4jRgA9mw1W7SNziOsFeRe1lkjBjTXmIWrKriA8vLQBXNWLFk7iNn2TbYtesk/13vBTflKpYp8v211xzDdvp1aSe9T6VSOxmtssyMJFMjpPaMhU1nU6WiP8VkGoJUhNxBekvz680j94h0qxgGkouOENn0JagqxJz0zbaivz6z5WS8X4rYbFGOfGybiynRSINTTCiX+jAUhe5FMEcQu+2MUNrA7hN1t/hFFP7vmTzKb8tVugpWEMQsjI+ttEQzLviWZgaxaIaWlMP6HPpvd2g4R+MU9IaFu0tXIzuC+tjp4L8uUBhiaDjFk2ni0mXwpyJl+apctIb1U4S8pbyA12y2Dc0l7YumLPGrChHK6+Sw9XUC1D8wVV8widsfXfvykRC+oxfJIoNFSj1meErmSKiXimnLo4VQt1WXNweFRCHYIbVniPbDXYXJ16NGa3QfM
 uV4ifNYO
 TxEErxJI9c85UqaA3rFjUEyJIbD6AuKu28tI7RNiWdiJV6L1Al3DZps6LZR5W+A38itWEGIaaFMuR6ICPGq2ApcsuCLNampGHV57ZHDNytvduxR7D83lbXN2xKCM1HSSvr3MJBIvuYlfjVWpn2bMlu1rf1LMi4gIRxbxvJjgveiTsMPtYlk/JHjSlS7rngLRglJxa7Ge8j6QZfbE4PKl6U6+yyL02miLSMwPT3ZH2ImNlwpoeoz2JJ+FRV1587w4gFGgnv+sRaNQHdNA1DwzAFvNHO9oZ6eaMsBNBaAcM8j/4FrNYqqeLto/LVcycK1TuKXdquIWzHbZx4mMXDjw6kNo5mYGAaePoZBn+NtG9ghIZOewtYGELFDFqbdx1UnGnp9cA3MEvS0jFy/N2knY+JsktqsVT4jdQVDbDRVKErKF+OIgUhexaqc8qQhTd9F5fq0WZlc+gZ5ZIGuGxlxghL/6w/eTPecB9iCQGaTSKOhZhvSRCHc1frLgAublA0eBOlAGthBB1KLg7Dn69qtnRnhCwiXryfsSS7QBos3MAeB5lUva97TesnPglr5jhJPlwgpto8hx+w2mjkucJYiYCo/EoHZnzeqcHTuwJB4kLFI/xlsey9+GzemjKbVcDHaJPqGC3N0v3W0XSbj2a7k2zwGV+1vHtS3aqyExFnMVzyLJyGBgc3DAux0OfZwM+I84Yb1LynnLRWBQIBLnNN002/5Ez2nAV25P6fw07ZhwqKnDg5mb5d1zuVhaLgA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index f23e607a3b2c..0d73fa9d3415 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -343,6 +343,10 @@ int ufs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0


