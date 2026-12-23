Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A176A606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9En1MD1
Received: by kanga.kvack.org (Postfix)
	id 4A8EF6B05BB; Wed, 23 Dec 2026 17:51:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4811E6B05BC; Wed, 23 Dec 2026 17:51:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 397246B05BD; Wed, 23 Dec 2026 17:51:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1054C6B05BB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:51 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8599BA82C5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:45 +0000 (UTC)
X-FDA: 85576746570.26.305F0A8
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf26.hostedemail.com (Postfix) with ESMTP id B1CE4140006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i9En1MD1;
	spf=pass (imf26.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.178 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066303;
	b=nolThiz51BEVWg2ObDTil7PBKcOVXCllKnD9/VA39iHN2UaanWJJFVPdMonR7DpSZmbNdR
	Eb0rZU+8Sy9CT3iK25FmfNqYdZaqAFKlTRx8lfBV58TdmwoOXUYRCcKIzyiwVQeeD1NLxI
	PWHY/oXiSOryQZaCRStUhnqg1qVB48k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
	b=psf2yBXYIF0TqscY16k9p+76rAeUb443fa309IIdEXuuYgPZ52TfCutKhoIJ7NvT5ExRQW
	hYJiYEyoaES72IoxYEm63Z7L7YPnnk7490SJlePHO5XsL4blETPKkgh0fwFXAiWfPHsZMF
	Xckam3VIYaBC/jSoioBG1QkHeIzz10Y=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i9En1MD1;
	spf=pass (imf26.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.178 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952e98a9400so244884185a.2
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066303; x=1798671103; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
        b=i9En1MD1v5LZlUBnZXLgB70vsZVg8/oP77smfxKn0/N5OO80Tv4CQRillz0jk3gsRD
         6TH02+EU2qtvPcwpsl32qxnVtu1RUXIKBtxJM9e6aW9xnuAmQug9MzTeP7zKieJ1Fz8X
         e2puNTTkTmbKCLh9PeRpgJy/4nGg87NgkeLrQidPzVKHT1YrLTzvlZ0Jh+dyDNM3es0s
         jDXlQV5e7z75+C2kxYgyiSHjQqLkSLdxoFpuZnDGyxe1fKwUEJ/XvkIpPbJmT5JnLd2O
         4hDhEimOTqwL3ICdG8mnhBGDFR7t4Iyr3E602+uhMQawWUNMS0LDORZFlW/HUmz9NLMh
         JiFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066303; x=1798671103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
        b=McEVfdNmwUkYnE/PoJFuhaP4VlR14VwoVuOtqU3iJC8d7p4/IAbgRrTs8w1Do23Bvx
         dbraxvFxYe7n4tAzhvi+o1CxcC+FedrnfW9Hwqf1howviX+D61mPQ90HJ3G5wZpSTLux
         FrRyfDhv2HIHhWc+7OWX8nVYNPVBsyw7ZJKbi2QunC03JdgMZSi9N94js0PmuGNj/sXu
         V4vvyOLF3QEioYT9A5tlzhq2G58eDsuShOrwPsAuJHZibX6D4is4sXlnSKQau7UpIHXw
         3ujDrCMuq4qicEU2XAfS1AnX2Xk76KrINVEJn2NVP6KH334abGGO6DcphcoIklqp4lu0
         kP2A==
X-Forwarded-Encrypted: i=1; AL+hErG/D+GqQ0CzKzkIKzzcohMPMSBHT0+44Aq6eJfL/QXjmZPxQnsXTpfSaFFkCFmiXWCSYdOy2gAukg==@kvack.org
X-Gm-Message-State: AB4q+uHuJQEIijWz+G2R+kxLP8urHJdwwbc7NmyoofxpT83fI65FJoCR
	kIOF4Qk1iPkWnwXwbitvIA0SDIAaBNfpNPvCT6q6r6IiTs84O5jB7nckX2vDIqV3x4Q=
X-Gm-Gg: AZFdTZdk5JLvKbDbhn7lnSnoxjONkyhBu8mnr8BTLCOAFSXJfK5+rQBWuYG2so+B5jz
	WXb8UZBjF99uq3zK3cpKrQRX74eFgLYtjvHrxR+a2KfhgSF7gqwJAztkyWeSMyytG1onSUZ7Ecz
	Iy4y6MbN7U2Ca7eNaPVYvPs+fIljJEMqPktBf1ge1uADDxRZ3SVDXo10D4UpI60+TC4wmgavCiJ
	EITaV2T6D5exarWbpMvT5crYCqHXwcxp7VbBtMRPMxbyrRrHTStifHNLo+DAu3TOfcOl5irhBKg
	r+gy2GfoXtGnkgy+eEB5+J5NpzTT7TfXU1ulRIDtjRrsuBqt4gD+D3Y/qmkNkzWThn3ixZMBAA9
	2G9M/i3QFn0oMPLJMdQaJjFb0rWK1/qIc0qR1u+an0BCAu64EI+ztB5PkOMSqRboGa8HZp2J4AS
	SFy70gS6X19G31ciX3PrrD8ofqxqjyqHGgz+hn+jdff5Vp3nGRcw+8idSYPtDCCnDFeVn4WXOyw
	Fe0pDyXmvQ7rugjXPeFWUqZhPDRLf4yeKOX6RnP3QT34a33pe5uLbh8axlEymqdURJ35IJfL26J
	ylyoH3uz0F54W+XkO4Py2/bBIamY61qn5PaRJxM4QgTUuY/PA4+pfo4lHwVKPBkiLn/G74Y7UW6
	bCixHRroqW6jxCn2Q7ozL8PtkVg==
X-Received: by 2002:a05:620a:c41:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9562c5d1a25mr1341406685a.68.1798066302776;
        Wed, 23 Dec 2026 14:51:42 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm755890785a.0.2026.12.23.14.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:42 -0800 (PST)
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
Subject: [PATCH v2 07/10] qnx6: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:18 +0300
Message-ID: <20261223225121.304-8-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: B1CE4140006
X-Rspamd-Server: rspam03
X-Stat-Signature: wgr5wk7qny65dw5b5i9931etk59z4ha6
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798066303-811591
X-HE-Meta: U2FsdGVkX1/2kVhjIrJULO304L9wRRySo9BuTheUBeqDFKOdI6mR9z1zJTMFQqZMMdLxCM71JYRsKKJEVQUjNfpl/UV6HOb2rw8g0ymzKxn+tOR9tJ0JauWzlTssPCIuU+udZn+skILcyWDh0Yv7p2OKtS9XMkHjOBNw4u5sz3almSj/cyLJ+1K/DQq1V19cL+Wwr4bY9MQx8q0mNW5BrZ1W3YamagaNV8hirwr8HBVOLj7RobbQGVw7I2UQyiXE6DdQ8onFW/f+9BF9ydMidq1sI/7Yb+Sm57ZwcFl+nuiUv31NJy7OTtGYVu2+DeS1OHRpnWM0WLry8oVYViXwXVZqNtzYxMQfrvdsi4T+TGY/kXfs7lpTZzgu/UtL2vltv3+k3DaSfCAKMNley82iEtGp8B06vDBh8ywNOmr90OMgUfRXKG6tRdXdbWKbd12phB1vnGEuTIONkCGtt6Crx6qoNA7DUlQRiUemYLiwOJ9kBWxYPChhmxDR5mXqrZSoVsskCH4gVMwNT/MOjpnmPgAZt4ZAymTTNOn13L3MTB+15hUmBnvONRXLgJ8sBgXkkLi2Zxc01KiaDgfCz0ovQMd9DBjRiqH9T49IZVe7SNZI0t5b9SFzHESJUnpj656xRwsNnzz5LKhfRUsqYsq+Ow1Nh+pl4ZDWV2chFUtZXltltFsZtMHBiKFpT26Xgc8ItY1zDnXybEE5bSCO0BCpX0sH5QhefcvyXawDXMsJ+/vp70QVKQlHG8V1rxjtcSQ2DhE2aURmOcoHd8XN+UP9JahmLMkJba1dQ1RWDBVW8HG2lA+pchAIZQgCvZkqwlchEewdjHPhCU9IzIRjQS3/seDLLpvtTaXeWNW6lTnKrgyaLAbo/No3IVHeMtziuNDuc7StYr4hnbt7QQUndL1J+qhQqSjdW1DgjCmIHp7UClNfVnkwnnymlt2gpCQ5jDSN2L9DlmwFtDxvOB7Bmza
 L49xXPJu
 RJqWwV/d2SodT7R1iTolLINiXYN1jCto/f/gp4uacDiaxhdZq4fnC4VK0XYSrhse+8a7E76Ne7taGMr3T0/KkoBCDK7//PrEY1ladtuecemEPE/sBHwiP+73uDLSumnbeVqH41zgjnBL7nu6iPa68iC2FTQ+LU+CNmDMuiEPTAuh86F89wheOG5dNX1pnE1d8MWqDjfQ8tkvlESbb5GuXxrdAUJDGwjISmB1SZ5+uZDNc2+SwtddlRoBrXsAotAUCt0B9LEODM9PCqipkMnBksRm2qXPNmsupSfwQKIB1CR3CDrEcEEH3IU8fh70f4akbHz0cli3Uhm/JTEngsyOx2yMF2FTKfOp64hJVuH48fLjx+FhnWVTsUVPNo3nrj4u0dIHaKeGvQqfQYBFlahhBAcxdutNRftdNO0HAlNumCBoJ1t8zCHBImtoBWpnpfcZq/vg+PB50VHNUHzbOjyG5grHzaro87Xkxs4KMxyIvg9xmxchreEFWV/6qF4z44Yylm6IaV3Rlw2dY1ZWL681yKt1iFPbj3OaqNsszzR1qRnVurLbjmpk+Kpj37m6o/zH0jBa6yw3CRXjRqO4XmLQdmXlYbOLO2tAamfvNb/9CQfafs3DMoy+oz92bE7hAwzku6I27S8B4lbWomo8nVqFgXp9TwxHy0huXMcVe7k29kF+WKyp4E7a3G5WoroUDo6ScOp36vsKdy8Fj/V5OSaf711fxmPOEMqenFtp7U0jFXZUxppARbV+Q0AZI9GHSJJAy13SuUJW5QY/hLHM6hY6F2AbQXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

last_entry() stores inode->i_size in unsigned long and computes the
page offset with a 32-bit shift, so the last valid byte count truncates
once a directory reaches 4 GiB on 32-bit kernels.  qnx6_readdir() also
computes ctx->pos = (n + 1) << PAGE_SHIFT in 32-bit arithmetic.

qnx6_iget() assigns the unsigned 64-bit on-disk di_size directly to
loff_t i_size, so a crafted inode can make i_size negative.  A positive
directory size above the 32-bit page-cache limit also makes dir_pages()
truncate the page count, and the block mapper takes a sector_t logical
block number through an unsigned parameter.  Validate the tree depth
before shifting, widen qnx6_block_map() to u64, and bound directory sizes
by both MAX_LFS_FILESIZE and the block-tree capacity in qnx6_iget().

In qnx6_readdir(), check the unrounded ctx->pos against i_size before
aligning it down so a failed last-page read cannot make the next call
retry the same page.  Use u64 for the page offset, reject non-positive
directory sizes before the subtraction, and bound page_nr so the shift
cannot overflow.  Check for a non-positive size in qnx6_find_ino()
before computing dir_pages(), and clamp the readdir error position to
i_size.  Cast n to loff_t before shifting ctx->pos in qnx6_readdir().
Set s_maxbytes to MAX_LFS_FILESIZE so large directory offsets remain
seekable, and release the active superblock buffer through sbi->sb_buf
on qnx6_fill_super() error paths so a rejected root directory inode
cannot release the inactive buffer twice or leak the active one.

The oversized-name diagnostic in qnx6_dir_longfilename() printed
lf->lf_fname with an unbounded %s before validating its length; drop
the name from that debug message and keep the numeric error.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c   | 25 +++++++++++++++------
 fs/qnx6/inode.c | 60 ++++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..4c3e1d15d0f5 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,13 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	u64 last_byte;
+
+	if (inode->i_size <= 0)
+		return 0;
+	if (page_nr >= ((u64)inode->i_size + PAGE_SIZE - 1) >> PAGE_SHIFT)
+		return 0;
+	last_byte = (u64)inode->i_size - ((u64)page_nr << PAGE_SHIFT);
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -89,7 +94,6 @@ static int qnx6_dir_longfilename(struct inode *inode,
 	lf_size = fs16_to_cpu(sbi, lf->lf_size);
 
 	if (lf_size > QNX6_LONG_NAME_MAX) {
-		pr_debug("file %s\n", lf->lf_fname);
 		pr_err("Filename too long (%i)\n", lf_size);
 		folio_release_kmap(folio, lf);
 		return 0;
@@ -119,14 +123,15 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 	struct super_block *s = inode->i_sb;
 	struct qnx6_sb_info *sbi = QNX6_SB(s);
 	loff_t pos = ctx->pos & ~(QNX6_DIR_ENTRY_SIZE - 1);
-	unsigned long npages = dir_pages(inode);
+	unsigned long npages;
 	unsigned long n = pos >> PAGE_SHIFT;
 	unsigned offset = (pos & ~PAGE_MASK) / QNX6_DIR_ENTRY_SIZE;
 	bool done = false;
 
-	ctx->pos = pos;
 	if (ctx->pos >= inode->i_size)
 		return 0;
+	ctx->pos = pos;
+	npages = dir_pages(inode);
 
 	for ( ; !done && n < npages; n++, offset = 0) {
 		struct qnx6_dir_entry *de;
@@ -136,7 +141,10 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			if (n + 1 < npages)
+				ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
+			else
+				ctx->pos = inode->i_size;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
@@ -221,11 +229,14 @@ unsigned qnx6_find_ino(int len, struct inode *dir, const char *name)
 	struct qnx6_inode_info *ei = QNX6_I(dir);
 	struct folio *folio;
 	unsigned long start, n;
-	unsigned long npages = dir_pages(dir);
+	unsigned long npages;
 	unsigned ino;
 	struct qnx6_dir_entry *de;
 	struct qnx6_long_dir_entry *lde;
 
+	if (dir->i_size <= 0)
+		return 0;
+	npages = dir_pages(dir);
 	if (npages == 0)
 		return 0;
 	start = ei->i_dir_start_lookup;
diff --git a/fs/qnx6/inode.c b/fs/qnx6/inode.c
index 7df3eed5142d..bb72d3b0064f 100644
--- a/fs/qnx6/inode.c
+++ b/fs/qnx6/inode.c
@@ -68,7 +68,7 @@ static unsigned qnx6_get_devblock(struct super_block *sb, __fs32 block)
 	return fs32_to_cpu(sbi, block) + sbi->s_blks_off;
 }
 
-static unsigned qnx6_block_map(struct inode *inode, unsigned iblock);
+static unsigned int qnx6_block_map(struct inode *inode, u64 iblock);
 
 static int qnx6_get_block(struct inode *inode, sector_t iblock,
 			struct buffer_head *bh, int create)
@@ -109,7 +109,7 @@ static void qnx6_readahead(struct readahead_control *rac)
  * returns the block number for the no-th element in the tree
  * inodebits requred as there are multiple inodes in one inode block
  */
-static unsigned qnx6_block_map(struct inode *inode, unsigned no)
+static unsigned int qnx6_block_map(struct inode *inode, u64 no)
 {
 	struct super_block *s = inode->i_sb;
 	struct qnx6_sb_info *sbi = QNX6_SB(s);
@@ -117,18 +117,26 @@ static unsigned qnx6_block_map(struct inode *inode, unsigned no)
 	unsigned block = 0;
 	struct buffer_head *bh;
 	__fs32 ptr;
-	unsigned int levelptr;
+	u64 levelptr;
 	int ptrbits = sbi->s_ptrbits;
 	int bitdelta;
-	u32 mask = (1 << ptrbits) - 1;
+	u32 mask;
 	int depth = ei->di_filelevels;
 	int i;
 
+	if (ptrbits <= 0 || ptrbits >= sizeof(u32) * BITS_PER_BYTE ||
+	    depth > QNX6_PTR_MAX_LEVELS ||
+	    ptrbits * depth >= sizeof(u64) * BITS_PER_BYTE) {
+		pr_err("bad file levels %d\n", depth);
+		return 0;
+	}
+	mask = (1U << ptrbits) - 1;
 	bitdelta = ptrbits * depth;
 	levelptr = no >> bitdelta;
 
-	if (levelptr > QNX6_NO_DIRECT_POINTERS - 1) {
-		pr_err("Requested file block number (%u) too big.", no);
+	if (levelptr >= QNX6_NO_DIRECT_POINTERS) {
+		pr_err("Requested file block number (%llu) too big.",
+		       (unsigned long long)no);
 		return 0;
 	}
 
@@ -397,15 +405,20 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 		sbi->sb_buf = bh1;
 		sbi->sb = (struct qnx6_super_block *)bh1->b_data;
 		brelse(bh2);
+		bh1 = NULL;
+		bh2 = NULL;
 		pr_info("superblock #1 active\n");
 	} else {
 		/* superblock #2 active */
 		sbi->sb_buf = bh2;
 		sbi->sb = (struct qnx6_super_block *)bh2->b_data;
 		brelse(bh1);
+		bh1 = NULL;
+		bh2 = NULL;
 		pr_info("superblock #2 active\n");
 	}
 mmi_success:
+	sbi = QNX6_SB(s);
 	/* sanity check - limit maximum indirect pointer levels */
 	if (sb1->Inode.levels > QNX6_PTR_MAX_LEVELS) {
 		pr_err("too many inode levels (max %i, sb %i)\n",
@@ -422,6 +435,7 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 	s->s_flags |= SB_RDONLY;        /* Yup, read-only yet */
 	s->s_time_min = 0;
 	s->s_time_max = U32_MAX;
+	s->s_maxbytes = MAX_LFS_FILESIZE;
 
 	/* ease the later tree level calculations */
 	sbi = QNX6_SB(s);
@@ -465,6 +479,8 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 out:
 	brelse(bh1);
 	brelse(bh2);
+	brelse(sbi->sb_buf);
+	sbi->sb_buf = NULL;
 outnobh:
 	kfree(qs);
 	s->s_fs_info = NULL;
@@ -550,6 +566,33 @@ struct inode *qnx6_iget(struct super_block *sb, unsigned ino)
 	i_uid_write(inode, (uid_t)fs32_to_cpu(sbi, raw_inode->di_uid));
 	i_gid_write(inode, (gid_t)fs32_to_cpu(sbi, raw_inode->di_gid));
 	inode->i_size    = fs64_to_cpu(sbi, raw_inode->di_size);
+	if (S_ISDIR(inode->i_mode)) {
+		int depth = raw_inode->di_filelevels;
+		int ptrbits = sbi->s_ptrbits;
+		int shift = ptrbits * depth;
+		int max_shift = sizeof(u64) * BITS_PER_BYTE - 4;
+		u64 max_size, limit;
+
+		if (depth > QNX6_PTR_MAX_LEVELS ||
+		    ptrbits <= 0 || ptrbits >= sizeof(u32) * BITS_PER_BYTE ||
+		    shift >= sizeof(u64) * BITS_PER_BYTE) {
+			pr_err("bad directory tree depth on dev %s: %d\n",
+			       sb->s_id, depth);
+			goto bad_size;
+		}
+		if (shift + sb->s_blocksize_bits >= max_shift)
+			max_size = U64_MAX;
+		else
+			max_size = (u64)QNX6_NO_DIRECT_POINTERS <<
+				   (shift + sb->s_blocksize_bits);
+		/* Leave room for the (i_size + 511) i_blocks rounding below. */
+		limit = min_t(u64, max_size, (u64)MAX_LFS_FILESIZE - 511);
+		if (inode->i_size < 0 || (u64)inode->i_size > limit) {
+			pr_err("bad directory size on dev %s: %lld\n",
+			       sb->s_id, inode->i_size);
+			goto bad_size;
+		}
+	}
 	inode_set_mtime(inode, fs32_to_cpu(sbi, raw_inode->di_mtime), 0);
 	inode_set_atime(inode, fs32_to_cpu(sbi, raw_inode->di_atime), 0);
 	inode_set_ctime(inode, fs32_to_cpu(sbi, raw_inode->di_ctime), 0);
@@ -577,6 +620,11 @@ struct inode *qnx6_iget(struct super_block *sb, unsigned ino)
 	folio_release_kmap(folio, raw_inode);
 	unlock_new_inode(inode);
 	return inode;
+
+bad_size:
+	folio_release_kmap(folio, raw_inode);
+	iget_failed(inode);
+	return ERR_PTR(-EIO);
 }
 
 static struct kmem_cache *qnx6_inode_cachep;
-- 
2.43.0


