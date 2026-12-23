Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBE8D606A338
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUiWxBLI
Received: by kanga.kvack.org (Postfix)
	id 5E14F6B05B7; Wed, 23 Dec 2026 17:51:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B9526B05B8; Wed, 23 Dec 2026 17:51:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 481E36B05B9; Wed, 23 Dec 2026 17:51:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A59146B05B7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:40 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 17A05C0835
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:40 +0000 (UTC)
X-FDA: 85576746360.09.60A7396
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf09.hostedemail.com (Postfix) with ESMTP id 496A8140010
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:38 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VUiWxBLI;
	spf=pass (imf09.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066298;
	b=Gi6LQwWbuLBRKGtF2Ly8JkBWG5Hm/X5OVXjWrnYBj3Yzfr3Bk0WLY2+nt6bx/aCyycsvX5
	jfdw68wobwAMmczKYN5BuCAuhwqf+1yoCWJQQBKpVoj+oO2LKMzDoFbmlzF+D7hhDtPM7D
	U6dWRBicfo7T1OrssT688xnxzx3JsR0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066298;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
	b=W+cytQhLfSCnt/Dm2WrpGCJ65+X0h3uXLhiW510618/QmrV/zmn7NLbJbfO2Fi3e1gy6jd
	IQXbPgUCYe9DXfuU2BXbOQ2Qg9MOVY2qud7CHc9OLVJUpKoAPwZJ8modUuTCd29B/WTvHd
	c0kGO8Y8rvrcTzPenmHIy107DU9A/Bg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VUiWxBLI;
	spf=pass (imf09.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91e7af9a67fso15780366d6.2
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066297; x=1798671097; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
        b=VUiWxBLIAL1GslC3NZR4nWFAtCty5zLm8DK5qi3F+0sVT3G4GCEftfPng740AmzfgA
         oSAzNYYD/2I7e1h+ElU7yk1HDRlMuHYSJdspu08tJtIR10LVg7YvEvtaNOgsqOWXnZbo
         /fk83FLQRdXDOWkU5ku1+iAJschF7120alCkXc4TUvKD6Yut5zmHljo60pAFJQ0OWif5
         2vmo7Qc7EIhRkrJu9DA1hTgc8BiH3dvIXGZ+yq5gC+yIRnf6GQG/F4pcRsHg/h4Ltyt3
         a1FXbPJniNMdzyPfgM5vw/HiCjl53C4QNXVPmS5cD3UMx4TVOwXdHwHCM1s5YIi2tnwG
         Rwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066297; x=1798671097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
        b=ZioZz4+zKDCwyuHNDIWGvno5Q+KX2xOY2S6DEnQx+TDL6EuHpNA+7vB+LTGdUfjKfB
         rpTuneT8k6hSm7fJr2b/iX2GLqAD0qXxfPO5AyEHuMzGdMBVwkwyxh1vv3vdlaNqAtfZ
         GCRMj6nr6cUS41CVAQcpV9Cy87krhEEBfLFpdh1j9sAH21WTps5qvsM9t0q6gLU5D3SO
         pHkMNo/BgX8wqnNm1P//sjJ+j24OOsEDizknBddJmFvRJ2RUa2/IOEgGreKFNmY9y/w+
         ad8kWopQssMK8AgqbjDsDv3nrApBiyZGj7iWqRyYQ5CIlvLClssXNBxO8ff6T7Qd2WN6
         TiYQ==
X-Forwarded-Encrypted: i=1; AL+hErFmL6I2TxzsnToQrCfFI7srUcV+16cdjejQI6ECaSpaWCOQyTX4mYzrpEdNCHNbIv2MgvmQolySPQ==@kvack.org
X-Gm-Message-State: AB4q+uH15upvRkkfFyfZcXXCWueMGyxh5E8X1uGJpMY7gg0ZPPLmqMX1
	DylH8/i2S7Ng3mU/3iCUIn6wvwVQLzK4cqu7IoN4o0KXHAVZlg8AjBcH
X-Gm-Gg: AZFdTZeKZ1VP0ARxUvl+UTFg8ZYhFHNElXPOOs9pOUNaLCgGY5tmJ2ohAuoePxda2Pp
	B2phzS6nlyx9MDALp+/zgDTfCZ1h3jh/hXFpGWrk4BL3AXNPy9EhvrBbpwuJsIOUiBTsVzpaO26
	AdK8rBnWqfeqeBpgWGRdo0w5H9+cePJEglDktViZsExLELKpZOnAfl+IYSiYwhQG/ciVtYDZFvk
	JTDbq78cX8ejZHN14SSDg6MmH8iiHds+ALG0Q2j8o+RBH7nGA/Q3eDLlpktVquhQ/tZdRiryQK6
	5oLkkkMXy4hFwfyP18ICpqtTGj9KmvR3M/ACpnQyAoveOIga/qEVHs4VevUOUc/eVWsuvQ1yrpF
	TcQeHYEx9ZD8W+QEUy+RUEZlRQr0WSGk+shS5lycUa+K9bhkr8+r8LZHsi5pYN7/vjX2tZAYerN
	UJH3c9qG2kw4dwK+LzE263OcTy3TxY3UJO3GX98qkSkl5haKUr9l5jjvevN0IpKlY8HBHKn7QXX
	ozbymKJmNGZsiQNbNeV9M+VTbjI881HXycFdenrDiaCORpokUYMfT5XszPMFgnJumg93sA0FP+2
	Dl4O0wtZgi9G4nzUT3rhb8Sq5xCRS0Y7tM/mG3FGEThbRFJEVL4tyHPeifsedY2PoMVpLfLfXqI
	GelwlASK8nwEQs4PmgR52dk9YDg==
X-Received: by 2002:a05:6214:230b:b0:924:72d7:e0fa with SMTP id 6a1803df08f44-9249fe48149mr136020246d6.31.1798066297378;
        Wed, 23 Dec 2026 14:51:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm119159676d6.5.2026.12.23.14.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:36 -0800 (PST)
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
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 05/10] ext2: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:16 +0300
Message-ID: <20261223225121.304-6-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 496A8140010
X-Rspam-User:
X-Stat-Signature: sm4wzt76rii4x1xiytpzdu8b7g5wxebf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798066298-637333
X-HE-Meta: U2FsdGVkX1+LBnyYu+MO++ATHNyr5vZt5+mY3hKNWRE1X8ArCWNnuQTA/3pCa2m+XgekafkfqRkKIhfWKEfCVO5/NnABnojAutZm0bY95UlVuGrvYeXD9PqHyh5RAPaGxVVy0k/bzB8H4GVqER6BA4oJJzpZ+fCdQzeGBJiMiWlU/D9fpqusXwS8k6whUt1/mMCXVX7vz4UijAGVxN3MvHQaxwufjlMN7oTPXgIoJK+N7uw/422mSj81MeJI/kDvuvQAlsIVuaTVxPoBH6eILzVdaVTQ4W9l9jz2ULHXZ0oSfLYN5RwFOJH1ehjMW329RX87dISVtI7GhDaiB1q3J/1ySYkUQYiotGsRzdKyzEsqifLW0OrWEVKmMBQl/zuYfMocQRm73hCBjDxK8MwjYn4N7/HCA+TCXaeXNVqz0THASG79sa4R9w7Ul3VUn7yanujmuJjmjCD7jxrI49Tm8xgGmQSbwtZ7LzgUupd7SZTkABWMgsK/nXtYfb4z9fg1Zw+XcdqRxCi2GfYrjdmd/Rm1SujLdixSelPmQBkB/9AxUcTLbbVWn/H5Qjb33UR+zSNdqDFXV3HKUcrZRbjyimA03JpcETOqnjiB4+Z1LkkyvOMroe7XiKfeG9oZKBu/TLdhCLnz8B838wPA3MQd7DOEIePXc8lHaNBfJARGo3lidT1BpcKWt1YDebJO9YA/lRsbFWnz+gTUVaYUxRO1hrXg6fDdW/ugQNu7+PTPEnDK7T1HCkdkLqqZFOy7pxur2MsYnUQYW5erqFvI8JAbwCfNUk7HpdSF4mxQ/STG5CFOQApjLvFskbFGnAijnYXKHxl/lb05L5O9tzJIWeUmUSeSXmPnolG4QMYu7qTax4rpga/xLA0qNpdvU00X1sUf0uaeNgTsrrh4JrEn+n5FVlObfP5QZHoyTbeKGvKGqWq6OTTiac0+JxPB2h80n+1Z65BOdvONG7aBVEe9e6A
 0gB5A7FU
 FTBkl0bcgY97hJ79P2hmMwLF4t+8ZbNxdVmibZ5JfczkfXIeQ51s/lqHIRbADPg5hIk6eXaNLUg3VAriGYXsun8RfCvqmulR1RPkpzRfrOe8XTU9NdUl8/LjHtgl7yOxnuOuF2STe5IjcdSn8xwKoYX3HP+h71PLNBNewfyyIWnCmn7L5gXMib2NSFflxmD+8eM83k6BxGzYw5msSbmxLoULHff3KYCfyWrggAgvOb1sP0v9jNH0vPNrcFNqm/+A9b7BWeYAxegCcvQuzwKrWXF7Gj41McvDeyBzk2XvyrA8jHL9IoumxDR6UnyAx3AdxLGm2ixh7WIkKJdjCL+7XxAaZM/QRggG98QruDl8a7GgPb4sPY0LCTBGnPDoZF2KH50w1OcrSri48FWMKQ/++tfg8SVNMY3eOdzojnNgtcSfe4CGA+Fk0Z2eneFsFZtKkwFktUWJ03V5D/EK/pqW1C8D8m+9k9M9l+7G70jY197ukxwfaDzd67Af2ubb9aS9k2vm4qVah8Sc9acXLW7N4Kj0fJnnE/tS/YQOcVMkB8eaIuo0S3m1tpZ0mYRmBnXqYVvB4nAqIZf0qVV/Re+sCmS0cui41XZLQpIxtGerpUC28phYIvFkzJPVgphvt2GOKqNHMRqYSxZodgQ+rg8qcK/pGqwZlpJiEUNjeciYEmBFbzAwVI7ULx+dwaz+1BvkZSFoGcsNPm1ZkD2sOH9dD9yhGoYu+paIi2zsp9MBKJMZVB1DTDJkzSEBT0dchWKngzDTJIpLGfDnkorTFsmYjzNQPvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset.
Use i_size_read() in ext2_last_byte(), ext2_check_folio() and
ext2_readdir(), and i_size_write() in ext2_rmdir(), for the lockless
exportfs reconnect path that does not hold inode_lock.  A loff_t
last_byte can be non-positive if i_size is corrupt or shrinks
concurrently, so clamp it to zero and make ext2_readdir(),
ext2_find_entry() and ext2_empty_dir() skip the page scan when
ext2_last_byte() returns less than the minimum entry size.  Release the
kmap with the original mapped address kaddr in the readdir and
find_entry error paths.  Use ((loff_t)n << PAGE_SHIFT) + offset for the
readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c   | 69 +++++++++++++++++++++++++++++++++----------------
 fs/ext2/namei.c |  2 +-
 2 files changed, 48 insertions(+), 23 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index c2ab803c84a6..de6d95d8113e 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = i_size_read(inode);
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -107,9 +109,13 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
 	unsigned limit = folio_size(folio);
 	ext2_dirent *p;
 	char *error;
+	loff_t i_size = i_size_read(dir);
 
-	if (dir->i_size < folio_pos(folio) + limit) {
-		limit = offset_in_folio(folio, dir->i_size);
+	if (i_size < folio_pos(folio) + limit) {
+		if (i_size <= folio_pos(folio))
+			limit = 0;
+		else
+			limit = offset_in_folio(folio, i_size);
 		if (limit & (chunk_size - 1))
 			goto Ebadsize;
 		if (!limit && folio_pos(folio))
@@ -293,7 +299,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 	bool need_revalidate = !inode_eq_iversion(inode, *(u64 *)file->private_data);
 	bool has_filetype;
 
-	if (pos > inode->i_size - EXT2_DIR_REC_LEN(1)) {
+	if (pos > i_size_read(inode) - EXT2_DIR_REC_LEN(1)) {
 		ctx->eof = true;
 		return 0;
 	}
@@ -306,6 +312,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		struct folio *folio;
 		char *kaddr = ext2_get_folio(inode, n, 0, &folio);
 		char *limit;
+		unsigned int last_byte;
 
 		if (IS_ERR(kaddr)) {
 			ext2_error(sb, __func__,
@@ -317,18 +324,23 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = ((loff_t)n << PAGE_SHIFT) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
 		}
 		de = (ext2_dirent *)(kaddr+offset);
-		limit = kaddr + ext2_last_byte(inode, n) - EXT2_DIR_REC_LEN(1);
+		last_byte = ext2_last_byte(inode, n);
+		if (last_byte < EXT2_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - EXT2_DIR_REC_LEN(1);
 		for ( ;(char*)de <= limit; de = ext2_next_entry(de)) {
 			if (de->rec_len == 0) {
 				ext2_error(sb, __func__,
 					"zero-length directory entry");
-				folio_release_kmap(folio, de);
+				folio_release_kmap(folio, kaddr);
 				return -EIO;
 			}
 			if (de->inode) {
@@ -340,7 +352,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 				if (!dir_emit(ctx, de->name, de->name_len,
 						le32_to_cpu(de->inode),
 						d_type)) {
-					folio_release_kmap(folio, de);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -389,21 +401,27 @@ struct ext2_dir_entry_2 *ext2_find_entry (struct inode *dir,
 	n = start;
 	do {
 		char *kaddr = ext2_get_folio(dir, n, 0, foliop);
+		char *limit;
+		unsigned int last_byte;
+
 		if (IS_ERR(kaddr))
 			return ERR_CAST(kaddr);
 
 		de = (ext2_dirent *) kaddr;
-		kaddr += ext2_last_byte(dir, n) - reclen;
-		while ((char *) de <= kaddr) {
-			if (de->rec_len == 0) {
-				ext2_error(dir->i_sb, __func__,
-					"zero-length directory entry");
-				folio_release_kmap(*foliop, de);
-				goto out;
+		last_byte = ext2_last_byte(dir, n);
+		if (last_byte >= reclen) {
+			limit = kaddr + last_byte - reclen;
+			while ((char *)de <= limit) {
+				if (de->rec_len == 0) {
+					ext2_error(dir->i_sb, __func__,
+						   "zero-length directory entry");
+					folio_release_kmap(*foliop, kaddr);
+					goto out;
+				}
+				if (ext2_match(namelen, name, de))
+					goto found;
+				de = ext2_next_entry(de);
 			}
-			if (ext2_match(namelen, name, de))
-				goto found;
-			de = ext2_next_entry(de);
 		}
 		folio_release_kmap(*foliop, kaddr);
 
@@ -697,19 +715,26 @@ int ext2_empty_dir(struct inode *inode)
 
 	for (i = 0; i < npages; i++) {
 		ext2_dirent *de;
+		char *limit;
+		unsigned int last_byte;
 
 		kaddr = ext2_get_folio(inode, i, 0, &folio);
 		if (IS_ERR(kaddr))
 			return 0;
 
 		de = (ext2_dirent *)kaddr;
-		kaddr += ext2_last_byte(inode, i) - EXT2_DIR_REC_LEN(1);
+		last_byte = ext2_last_byte(inode, i);
+		if (last_byte < EXT2_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - EXT2_DIR_REC_LEN(1);
 
-		while ((char *)de <= kaddr) {
+		while ((char *)de <= limit) {
 			if (de->rec_len == 0) {
 				ext2_error(inode->i_sb, __func__,
 					"zero-length directory entry");
-				printk("kaddr=%p, de=%p\n", kaddr, de);
+				pr_err("limit=%p, de=%p\n", limit, de);
 				goto not_empty;
 			}
 			if (de->inode != 0) {
diff --git a/fs/ext2/namei.c b/fs/ext2/namei.c
index a5b5aff1cfb4..2924171799a3 100644
--- a/fs/ext2/namei.c
+++ b/fs/ext2/namei.c
@@ -308,7 +308,7 @@ static int ext2_rmdir (struct inode * dir, struct dentry *dentry)
 	if (ext2_empty_dir(inode)) {
 		err = ext2_unlink(dir, dentry);
 		if (!err) {
-			inode->i_size = 0;
+			i_size_write(inode, 0);
 			inode_dec_link_count(inode);
 			inode_dec_link_count(dir);
 		}
-- 
2.43.0


