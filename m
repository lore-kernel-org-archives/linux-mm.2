Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B6DB606A68A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7gpCpd1
Received: by kanga.kvack.org (Postfix)
	id 6CAD66B05B0; Wed, 23 Dec 2026 17:51:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 655706B05B2; Wed, 23 Dec 2026 17:51:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F5D66B05B3; Wed, 23 Dec 2026 17:51:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 642BC6B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EEBE01A097B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:29 +0000 (UTC)
X-FDA: 85576745898.24.C0F4F79
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	by imf04.hostedemail.com (Postfix) with ESMTP id 1586440010
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=O7gpCpd1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.48 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066288;
	b=wCXYfA8V3KIPy6cTUNDnCQnKP7fqbQqGeCIGIacNlLo9JfrWPSGO5Cu8UENYicQjdEeAKj
	/73/2prq1WA1TDvWoSsh/R+2+ENCHCIZMxM2AS9USq5BHtY13fDmOnzrrQ0qsgcin++o3E
	H2tdnUELc8lIJoX+ieJgq2XUmSNAB5Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4TIyBdf08ZhHtO8LsEXtf8Z2mbDb2lPUaO67gXsoln8=;
	b=7z+2JhYhvs9vsGqk4bpmo7yDLJu2aEm9M6P4r77NtZ/cnRP8GPFBrKsi1R7Lip/2jDMy2o
	UP9NhQhe/m6zUWarl8fmHWNjfdbeKAEc7Vq18MtGxX2Ivaf1vEgh/TQulkifoGhB+F8tgL
	w0Tr2DxflcM+t4b9Nym6wltJr7KdBPU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=O7gpCpd1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.48 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9247e3a4c23so16644026d6.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066287; x=1798671087; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TIyBdf08ZhHtO8LsEXtf8Z2mbDb2lPUaO67gXsoln8=;
        b=O7gpCpd1l6DcoQS5M0saGSgqtg0/1E+CF8bvrtB3UQQ/0oXeYfeS73YN5BptOR3/UO
         k6F7JCbY+rAlDz9XwigUN3ki41GyvZj1VC0auYhIzIaCnsHN6OxRPtapa2fvaYQ9hqgG
         EwheqKP04GVF98ryx6xNOJjnLJTqbaPpv0f4Zdt1GqP1zwHxFjvRLzQNmPRmDm2tLCpZ
         84Xai9G3lzlpNXdi+rVQyOwOLlw2DIc6IcK3eIVdUJw2WJGUGgkcj/g3yV8srNnCERxT
         mkeQsyVHfBqOz51bkWRtvUy/VaXt6NP8gx88ySIUMr9qjD0VqLD9TI7+3CMOCy5Cjedp
         aizQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066287; x=1798671087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4TIyBdf08ZhHtO8LsEXtf8Z2mbDb2lPUaO67gXsoln8=;
        b=y809vdgemENJwcRrvnJ1Wl0aJvWZ9ACWiU3EWI0zKa80meWcZd/Jn1w6Lt1sauimub
         XuiTZdPTvtlBPqALmSMAU47me2qch3tqa+9AWNRQ8dn7h5la52Opjmtk7+FVUHrDgWTz
         vSx+lL+YmBUjvBfYzTqAFTJ0N4RIIWjHAqzhkKzycOF+Se+0+xTM9TOR1C4AMQJDVvFE
         DGpmq4KgJE7xmV/m636CHORxDEskEF9DBRwX5HUdC2dWRSRqOxIiq9c/Ri8VoCeR6ZZt
         UuUt9kt4FgIYQOIRy38rByRGQdHpkyI7wn3P6iw+QpeDV3C0HHnpznbZIXa4TUE2b6P0
         KcuQ==
X-Forwarded-Encrypted: i=1; AL+hErEBfwhmxHt39L1YU95flE9ZKw/xwktgnPBIbIetsk2kUFJocoi2VB0F9AaXEiyqvajsN/+4YyyAhw==@kvack.org
X-Gm-Message-State: AB4q+uH4u0yqDMdfbr0iyBHWul4g2r+yiL07pRPBhgU/TFByU0NqiLiz
	8XAT4ng63X/GYEhlWDN32XURw9QkEl1yZsLP39VtzzhfQZq8n6V7p1I2
X-Gm-Gg: AZFdTZd5CdVTfh5XLlBdzmeGXlNDibcIEbsw/EvuTNtTnEsh6kUksUz+K6GLmD5izGu
	OC6PJgptmHJ9bHqquU2hdFmnRVW+ImUdoSoov42c204ooju9k1b0EX0r2EIDbWCe3hbLDw/hNhn
	YOEa5MSX1dNt+w/UCkRBVtjmIfA4GuY38KVAYBtqpM2AzaavPrHC87oULTn36TL626X1iTE50UZ
	+WKg9fQl3Ag692gzCC/VMGtTbMKl6VmGtt+QJqpRDMjZcc79l//Rr0e0a1S/fBJnbyXsY5ADi4M
	z4M+rSSjeOb/ulvyyRNeN+MOd3Yp280kW0FrNPJ1aVmZXgYuq73LmzyM3NdSOvvoIN2qOwVOH18
	jH+eHgTkmccNGxnaos8McsmwyrHrv6VZ8Kg+QlHne8oD+2bV1eF2xtyWVCrLP+TUakbUL5iQr7S
	39AkvP08KinTAvBtKpLNeyVsSalDSBaU9m0ZvhZ6PODUWXr6z3Fk+qVfatOocdmN5fvJpQxnMmo
	iO6QYvQ1tmr4kr3DWEpH9Yz/sbS1j1BJYB2WNDt7KOR1lWzjNQ4Y6p7td7jPHYF/12ovlZEmwSP
	+PdeQUTvLjNiiVLM8hOQuvSL7o/DKBPO3YLoPJTVftTTatoRrpNoFg0QIi9F26A0GXiTGY72wap
	/2e9cBubBgaQLJtN3r74Bz1yoAw==
X-Received: by 2002:a05:6214:c4c:b0:921:f099:cc93 with SMTP id 6a1803df08f44-9249fcc182fmr137002476d6.35.1798066287082;
        Wed, 23 Dec 2026 14:51:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm119433146d6.6.2026.12.23.14.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:26 -0800 (PST)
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
Subject: [PATCH v2 01/10] ufs: fix 32-bit truncation of directory page offsets
Date: Thu, 24 Dec 2026 01:51:12 +0300
Message-ID: <20261223225121.304-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: s83ukcntqode1k535tkh5rkj7g836q5q
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1586440010
X-HE-Tag: 1798066287-969101
X-HE-Meta: U2FsdGVkX19WxVCGtnNzelGDhvFH+5W229VSNq8cRdv/2luzHsQw2i+k0hozcPjlBgVT4Xkdz+LzKSeKr0dWUKlAug6JENhBJ9IidxK6K5sPCqhXogUYS99wqpMu6GudSQ8T/gvCNse4aAVXSqziE7Yfj8ix1n3rqQBDixLOvded0E1pq7zBqeQveIzv+Oj5eivp9/obLpcVMNQhOQhyQkxhQ5KpmvnSP8avWwK0U5TOu7OLDRV1gi8Hea1JDE7nstxeZ0UF2KDiGhVIl5detXUM2YbI4lWIlMMLSApEQ9lh9gw80k1cdXnqLSaTkcrLBqqQm14aXo/lgtninxZMufJcDD3YIsVUXEYKkgYjk8/kzXuSFFhz2TQV/JkzgyZh/sZmrJppWtvxIC9TYNmI9PTmNLFfgbjH7MWOiA9wTa6ODmrln6FE3G47+QHhZ1Egxa8UvzL4O4GhUs92OqDkkjJoDA/zpfOzixz88d9uzem3Q3WPMnFR+H3ka5NH2S8hsaPD69Z0ekXbLaEfx860Qtwlij0eELt7zi1KbHKiD3Qnrkd1laNfDLq55GhxJMJzzejYEqK+ZvQ2KSbfMbIeAzzhiuvZKoC13dbi6+NddqVgpUeQ6l4PDRG8WVe/BtWdE4PxlMYGoF/CHyg7/cLo7W5KM7oY9Qe1jy0aHpOrBrm6ItkJvQOWoHqwthPh0/qbsUp69FYeZCkg2re4S4s7JbX7S09QnYY0AiPKODfKxgeHxRqgcDdQfmDQuBKEPMzod8f7HFuv/V0UaBioHZpAHGMtiBLky/j1n46dCkq/PGfNfKrZg5iWRd+rCwVrrC2DZYl39gTG2Vrx2wtulA1ssr8fjZekXdVql+K0mg0qWmkuybG6nmBtKOjwIzGW9C69Aw1iDy0MY6RVXHO6lNohDz503kmh9jbYAvwplb8f9UPh7Y29KZl6il5mLkcSlu0sqlfnLGWFdMiv4o5NGiY
 fp06/psG
 NABbD6bf8e0ssMbwMzluKNRB5jxwxm+rgYLaiZuMP/XLB+UXmQ5W2sJ2iUrrlrAHemMCoP2YkD+ZnwNbK9av2XbKj57Mf8fE2xsXHqfKSpSkFt8Ld1sHX/whdFWeZ1P/8wdrNhmVIdRDcCvqqBKhA4D8V3vo2o2YzhYOBUmGEaCBj2LSDPZUPYeU7gYFMJYzxzNSMV/lkYffntoxPe/mnlpKnzD+bPWtk08DIGnd0zPR51u7Y0ogpCRscPGqToIY01oBlxl4/UIfQXMgEJlFoJw3q4OkimAa+Ayttc1EZtNTAPJiKxw09X9UHIlZbEH6kpCP4rRVs5NtLQW+5mHFUJai5uTexGMeo4LKzHCrSJDSxC3S2VAyFZ7f3R3UFFkzYp1UwwZAQ9lknDcKwRf6ibGk2brvLVoT+ITUicrP8c0x/exg6bVQIwQyHEuRxQUwQODVnfU+lHNhBeo5nLyLAY23nlj7r7im1T8mycBMo9d8OxJLwzmCmeG0ScfhVWxQbjBYYMkz2A3Pl8x1G6P/KrYyPnOoHJiwPoDXKIZY3/utxQciHZWBrfDSCXbY3H6Z3cuTKmoCyuuYrn9ckgrvsiUtFK7gdHUPn1+CXJQI++NVykBhWmUD7xuJ50GSU7gS/Y3CpeyFgN43XdNOWkSDZMV535org3hQETUIiWAyPe2T5yQvVq3z4n0Jqo0fIzzXfZIlqeRcld6bxIvuPrS8nJguLoGJR0R9+72lg9eHgJrChhtnIxiOAc//iOupGVfooCzGHADK+SVnnzbhDuCGlrK1yyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  Also
ufs_readdir() computes the directory position as
ctx->pos = (n << PAGE_SHIFT) + offset, which truncates when the page index
reaches 2^(32 - PAGE_SHIFT).  These become reachable for directories of
4 GiB or larger when dir_pages() is fixed; fix them first so bisection
never exposes the shift overflow.

Compute the last-byte offset in u64 from one i_size_read() snapshot,
returning zero for a page at or past EOF; the ext2 fix later in this
series adds the same check.  Use i_size_read() in ufs_check_folio() as
well, since exportfs lookup can run without inode_lock while a directory
is truncated.  Make ufs_readdir() and ufs_empty_dir() skip pages whose
last_byte is smaller than the minimum entry size, give ufs_find_entry()
the same last_byte check, and release the kmap with the original mapped
kaddr.  Use i_size_write() when ufs_rmdir() clears the directory size so
the lockless exportfs lookup path sees a consistent value.  Reject
directory sizes that are negative or exceed sb->s_maxbytes in
ufs_iget().  Use ((loff_t)n << PAGE_SHIFT) + offset for ctx->pos.

Bound the UFSD debug name prints (filldir and delete_entry) by the
validated name length so a record name without a NUL terminator cannot
read past the folio, and drop the unused record pointer store in the
ufs_check_folio() Eend diagnostic.

Fixes: b71034e5e67d ("[PATCH] ufs: directory and page cache: from blocks to pages")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c   | 73 +++++++++++++++++++++++++++++++++++---------------
 fs/ufs/inode.c |  6 +++++
 fs/ufs/namei.c |  2 +-
 3 files changed, 58 insertions(+), 23 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..f23e607a3b2c 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -116,9 +116,13 @@ static bool ufs_check_folio(struct folio *folio, char *kaddr)
 	const unsigned chunk_mask = UFS_SB(sb)->s_uspi->s_dirblksize - 1;
 	struct ufs_dir_entry *p;
 	char *error;
+	loff_t i_size = i_size_read(dir);
 
-	if (dir->i_size < folio_pos(folio) + limit) {
-		limit = offset_in_folio(folio, dir->i_size);
+	if (i_size < folio_pos(folio) + limit) {
+		if (i_size <= folio_pos(folio))
+			limit = 0;
+		else
+			limit = offset_in_folio(folio, i_size);
 		if (limit & chunk_mask)
 			goto Ebadsize;
 		if (!limit)
@@ -175,7 +179,6 @@ static bool ufs_check_folio(struct folio *folio, char *kaddr)
 		   rec_len, ufs_get_de_namlen(sb, p));
 	goto fail;
 Eend:
-	p = (struct ufs_dir_entry *)(kaddr + offs);
 	ufs_error(sb, __func__,
 		   "entry in directory #%llu spans the page boundary"
 		   "offset=%llu",
@@ -213,9 +216,13 @@ static void *ufs_get_folio(struct inode *dir, unsigned long n,
 static unsigned
 ufs_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	u64 last_byte = inode->i_size;
+	loff_t size = i_size_read(inode);
+	u64 last_byte;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	if (size <= 0 ||
+	    page_nr >= ((u64)size + PAGE_SIZE - 1) >> PAGE_SHIFT)
+		return 0;
+	last_byte = (u64)size - ((u64)page_nr << PAGE_SHIFT);
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -272,12 +279,18 @@ struct ufs_dir_entry *ufs_find_entry(struct inode *dir, const struct qstr *qstr,
 		char *kaddr = ufs_get_folio(dir, n, foliop);
 
 		if (!IS_ERR(kaddr)) {
+			char *limit;
+			unsigned int last_byte;
+
 			de = (struct ufs_dir_entry *)kaddr;
-			kaddr += ufs_last_byte(dir, n) - reclen;
-			while ((char *) de <= kaddr) {
-				if (ufs_match(sb, namelen, name, de))
-					goto found;
-				de = ufs_next_entry(sb, de);
+			last_byte = ufs_last_byte(dir, n);
+			if (last_byte >= reclen) {
+				limit = kaddr + last_byte - reclen;
+				while ((char *)de <= limit) {
+					if (ufs_match(sb, namelen, name, de))
+						goto found;
+					de = ufs_next_entry(sb, de);
+				}
 			}
 			folio_release_kmap(*foliop, kaddr);
 		}
@@ -414,6 +427,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 	loff_t pos = ctx->pos;
 	struct inode *inode = file_inode(file);
 	struct super_block *sb = inode->i_sb;
+	loff_t i_size = i_size_read(inode);
 	unsigned int offset = pos & ~PAGE_MASK;
 	unsigned long n = pos >> PAGE_SHIFT;
 	unsigned long npages = dir_pages(inode);
@@ -423,7 +437,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 
 	UFSD("BEGIN\n");
 
-	if (pos > inode->i_size - UFS_DIR_REC_LEN(1))
+	if (pos > i_size - UFS_DIR_REC_LEN(1))
 		return 0;
 
 	for ( ; n < npages; n++, offset = 0) {
@@ -431,6 +445,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		struct folio *folio;
 		char *kaddr = ufs_get_folio(inode, n, &folio);
 		char *limit;
+		unsigned int last_byte;
 
 		if (IS_ERR(kaddr)) {
 			ufs_error(sb, __func__,
@@ -442,19 +457,25 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ufs_validate_entry(sb, kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = ((loff_t)n << PAGE_SHIFT) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
 		}
 		de = (struct ufs_dir_entry *)(kaddr+offset);
-		limit = kaddr + ufs_last_byte(inode, n) - UFS_DIR_REC_LEN(1);
+		last_byte = ufs_last_byte(inode, n);
+		if (last_byte < UFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - UFS_DIR_REC_LEN(1);
 		for ( ;(char*)de <= limit; de = ufs_next_entry(sb, de)) {
 			if (de->d_ino) {
 				unsigned char d_type = DT_UNKNOWN;
 
-				UFSD("filldir(%s,%u)\n", de->d_name,
-				      fs32_to_cpu(sb, de->d_ino));
+				UFSD("filldir(%.*s,%u)\n",
+				     (int)ufs_get_de_namlen(sb, de), de->d_name,
+				     fs32_to_cpu(sb, de->d_ino));
 				UFSD("namlen %u\n", ufs_get_de_namlen(sb, de));
 
 				if ((flags & UFS_DE_MASK) == UFS_DE_44BSD)
@@ -464,7 +485,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 					       ufs_get_de_namlen(sb, de),
 					       fs32_to_cpu(sb, de->d_ino),
 					       d_type)) {
-					folio_release_kmap(folio, de);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -498,10 +519,11 @@ int ufs_delete_entry(struct inode *inode, struct ufs_dir_entry *dir,
 	from &= ~(UFS_SB(sb)->s_uspi->s_dirblksize - 1);
 	de = (struct ufs_dir_entry *) (kaddr + from);
 
-	UFSD("ino %u, reclen %u, namlen %u, name %s\n",
-	      fs32_to_cpu(sb, de->d_ino),
-	      fs16_to_cpu(sb, de->d_reclen),
-	      ufs_get_de_namlen(sb, de), de->d_name);
+	UFSD("ino %u, reclen %u, namlen %u, name %.*s\n",
+	     fs32_to_cpu(sb, de->d_ino),
+	     fs16_to_cpu(sb, de->d_reclen),
+	     ufs_get_de_namlen(sb, de), (int)ufs_get_de_namlen(sb, de),
+	     de->d_name);
 
 	while ((char*)de < (char*)dir) {
 		if (de->d_reclen == 0) {
@@ -587,15 +609,22 @@ int ufs_empty_dir(struct inode * inode)
 
 	for (i = 0; i < npages; i++) {
 		struct ufs_dir_entry *de;
+		char *limit;
+		unsigned int last_byte;
 
 		kaddr = ufs_get_folio(inode, i, &folio);
 		if (IS_ERR(kaddr))
 			return 0;
 
 		de = (struct ufs_dir_entry *)kaddr;
-		kaddr += ufs_last_byte(inode, i) - UFS_DIR_REC_LEN(1);
+		last_byte = ufs_last_byte(inode, i);
+		if (last_byte < UFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - UFS_DIR_REC_LEN(1);
 
-		while ((char *)de <= kaddr) {
+		while ((char *)de <= limit) {
 			if (de->d_reclen == 0) {
 				ufs_error(inode->i_sb, __func__,
 					"zero-length directory entry: "
diff --git a/fs/ufs/inode.c b/fs/ufs/inode.c
index fec701330d67..e653f0485135 100644
--- a/fs/ufs/inode.c
+++ b/fs/ufs/inode.c
@@ -681,6 +681,12 @@ struct inode *ufs_iget(struct super_block *sb, unsigned long ino)
 	if (err)
 		goto bad_inode;
 
+	if (S_ISDIR(inode->i_mode) &&
+	    (inode->i_size < 0 || inode->i_size > sb->s_maxbytes)) {
+		err = -EIO;
+		goto bad_inode;
+	}
+
 	inode_inc_iversion(inode);
 	ufsi->i_lastfrag =
 		(inode->i_size + uspi->s_fsize - 1) >> uspi->s_fshift;
diff --git a/fs/ufs/namei.c b/fs/ufs/namei.c
index d45347a25741..3d71e4273f93 100644
--- a/fs/ufs/namei.c
+++ b/fs/ufs/namei.c
@@ -232,7 +232,7 @@ static int ufs_rmdir (struct inode * dir, struct dentry *dentry)
 	if (ufs_empty_dir (inode)) {
 		err = ufs_unlink(dir, dentry);
 		if (!err) {
-			inode->i_size = 0;
+			i_size_write(inode, 0);
 			inode_dec_link_count(inode);
 			inode_dec_link_count(dir);
 		}
-- 
2.43.0


