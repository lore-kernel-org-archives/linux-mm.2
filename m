Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9174E606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uz3JtJUd
Received: by kanga.kvack.org (Postfix)
	id D82686B05BA; Wed, 23 Dec 2026 17:51:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D32A26B05BB; Wed, 23 Dec 2026 17:51:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B86066B05BC; Wed, 23 Dec 2026 17:51:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 886976B05BA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:48 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E42A2A87E4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:47 +0000 (UTC)
X-FDA: 85576746654.04.2865F1A
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf21.hostedemail.com (Postfix) with ESMTP id 20FFC1C000D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:45 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Uz3JtJUd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066306;
	b=bl+wiFjwVH9vwjfZm3o00wkKfjULraTKgawR7T8/geHlObl7SqR29TcevSsnCJxsn2xaPG
	KvJSHEMbo+AMmdVmB7F5zeLcigymYoM2wGQhvaMJBzaF3eR6opzmSNu+ROGiSz2iW1myoi
	G0pXwlvVK7F+heIJSHVUwbSsaXYxZzI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
	b=0nN8FvUE9o9grsLR+gnj6fdKijM6E6P9rtn6oDNMI8RCS8KjbYS2p3oJTlo/nh0I5Jjhkv
	93FK1eXFdyv1QVNXcS6z/x1hW1QQ9kwTUR8DIH/5RQxTDLbV/J3kNt83g0hsH3TFepHKkc
	kz20Pbd2kJvv+Q83aaHsrdgaWO9ga+M=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Uz3JtJUd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-560a49573dfso6735111cf.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066305; x=1798671105; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
        b=Uz3JtJUdtoO74eUSzOtx88mjx6rjH69i4js9dx9Tm9vsf8VUWHcHqgRadj8cfu0xo5
         uMrI29NxGgrAAEwePvzYreC4YLatjUozilYylYTY3UKeyzYP2/+zI3uymEAk0dlyl/hU
         TtT1CgGPVcty+ebtgebAUtJ5GM1f0uo1xgk6GOdlULXeWxSk9mcl5ELOopFW8tuFBlYC
         N33fJW1stwrpVdxUW/+AvRH7Jxk4BDMuiVE0d82G7muRXT4awr5ulZ5B6O/Bs4kk0zlz
         +8Opmq+tK2igqjHK4qOUdq4v17c/OrGFl39nMYf/8tGIyC9NF7pY4VIiC7oKW+MLDb1N
         EyKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066305; x=1798671105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
        b=OWivtLqQPcTPc6HixmMze815Xt2S7K6uPhXmbje/pQMB1M6gY4/F8Lt9TjTgYg3Qer
         MpOxIn0quhEaSzKJlU3/AGjhR4vGuqbgzRZhZD4KB80veSBDZdy1KcoSIHrIRtvQwifg
         B4EKJASrFP5eLzh2Gn14TdCDk/In/sVYyZRKtJLU4qWkhGCDS0TGL++Ykxn9jg0LaJDA
         SjaEgeOtgzOfF5QOqljro1EvRv+bLd0QvuPJpkriY8jgTLQU9WahPlBSGEdpcq06lujP
         QIONVFeym2YtI6ejg6af5HVFgeMUGDteY7wlbGaT2cmTMpr+HyI78ENBgOkPcKivJbBM
         Kykw==
X-Forwarded-Encrypted: i=1; AL+hErHW5FNP1H6mMFA+i8k4GJ/8ty0jOG5suKzG9V1duQeOBuhd72HUTVmWffZ8891Kv3PztqcmTnR5wA==@kvack.org
X-Gm-Message-State: AB4q+uFYCELEP4gS5VdajjfDubD8k/Vvfj6KprQVGSngXFgJSBHjE9Ua
	7KeECHVM26eJWUJrGzQQ9LHYugS5JcAu0v3soN0Yc7hZ/7HP7R/qcRF3
X-Gm-Gg: AZFdTZe/ae8aE9C8In/xU48P8pwtp0hXoukz+RMuGZ0FJBOiuYQhekxNJJRZbOmcb+P
	wNM54tDbjKowm3snKw/siBV8ZJV8rHTM9OZ+Wm1rn7dZM90Vy+ZSc/ErWlsVpeqxvlU75Cs0MIx
	tGghYY3T+rG/f+urCQb/1V0xZlkzaYnt15GGkB+kdE/+yvmErqgI0YdAjaVV79ZzneBB2UyhNGI
	ecg8XoqvBfOuoxaEPzH0NyoJHI7BPdhUHDRCFaVU+L6PtDtgZFeoM7HMyy/f0qSfcyfZZoZBzZW
	PgFIjddIPCSs5WUANyLWPEbJvkvxwHFuWdAb/+IIZwDqKfXv9wBpdZToOkmmnQyGlENsxSIUrXr
	RtGtiMhG7ike2/j7a0y3K5V1t6BU0K4IqoWgjdGGdULldWLI3+AHq7U++7lNS66NuH1RtSuKM/x
	nLwBeJ18thhf3vGxIjIIuZUPzSKwilgZpGedu3liG5c4+RFK6EVTRushMS8Q52Vpllpy+Sac29T
	zHnJ7BFKYYJlHeew9dOSjiwR1WEZEabQE99ETvs6YFlhC3cULdM2Io8YIsLXhigt6M0wbOYHdgG
	1aeK8PADkKf/B8BZzkrku93v2fESAQh/lBlSpDUJInITIDdIoxcjDQ/jfyLP068hz3hXu9q5632
	A+cmbLH9Nj0xD7FrbAAR7Y5TNBBM=
X-Received: by 2002:a05:622a:1649:b0:560:29f8:d8aa with SMTP id d75a77b69052e-5608f3d439dmr119967481cf.7.1798066305171;
        Wed, 23 Dec 2026 14:51:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm121565341cf.13.2026.12.23.14.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:44 -0800 (PST)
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
Subject: [PATCH v2 08/10] minix: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:19 +0300
Message-ID: <20261223225121.304-9-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: cdssz5s9ji5uqio8afecmzxm68gj6y5n
X-Rspamd-Queue-Id: 20FFC1C000D
X-HE-Tag: 1798066305-288757
X-HE-Meta: U2FsdGVkX18G9W/Wi2Z5EAnBl+tAouR9gwVOvBBU31mMmkqadXKfEJVrNgbe5KtrMkYIgA3lZULjeiD5Wg6ZOsZwlMAgBt9gwdkXoldu/XaRd2kUnRukj42+iutr9nly4I0OGy7Uu0uKwNRoXQu+BFyjaRCpFTXLQolPyOk235PpP0R2IUf/wcQAOVqUf78hDaBl9Vfly5xHpr2lg/N8Gjv/39XO0DYy0eyWaw+hjzANT63gemxZ13rGlzIGx7PoAsCYVHdI7maAW78W85lF2jii2vC9GLGGQpsxQvXvhhquggeFxbMX94LH+AOXsRDFNgTv65r0UeRp+TOWepUDlipg2UC7inzBJzhZcvmtc5kiltXQcV173NSWKvTjx28LCTAV88osDZLqATMs/Fza2+LpIjCqGjYiFLZY5CNxte9TIo/R9vTK2w7tuhEvUXVG2HjoEumvdxX1mGLHHVd33gpBCRB0lhZ9lAKdz6q0OW+LzarMzAzvFhhRoHs7aZsbhnqK3+2IVmFIN4XGbAyOQs04+m+maRNPcCt6SjdpmrZBODzpdUoTKEoQtjFgFFyxf6pW+XMYfGfgwx8kJlkRUHvtcToBSn1fyBhjt/OrJruowVLF6xzx0iHVWrkpMf86bWlDj+OscCRTtqIrEtZaDL92OsV/7ape6kNQVaMrPDgjBwO1xvH3Xu92xp/22Jysxu7YKBLb3xYeaNFbnNe1quSJOoLlSSaXfLvoQgqTCHCJCjanamXt9EiJuicQmL5px7qgUYbJkljokw79vaqQ5C5A3R3p8H191ek6czjfF5FtcvztV17GZEcsVGIjpqMF1a54dQuMISLjkFVJxPEVr4hNTpkvt7f6vQU0NXpNsnFMBd/Yqugk1u9NDkJEvA7p+OPStZqnPtYx3pxTA+pxB64tcQ1BHYwXags3sPuvgaLcnp3AfYNUQ62kRWCnVqn2iQFednUzNQpZMbeZSkW
 TplOv407
 jnwmEAEnbECZ4wyBAxuB+ykzpo/uOThThKE9mv4UT5hVJ8nqQj5nTKm0if+wFSl09goYYHBgBYoOQalqeziXUlK8GhqpxK9UZTQCXT0zyVJB6m9SvNxMrtNDE7NkfKgqnGY85XT3ADE9ed5nrkSRPEy1CXfzK/PAeOfb3E3tnIb945zSXJGmaJIIAWMsZsfh71BOyk73pcg8edB2A8YQxgo8G8UM3NBx3mBR1Pc/4y0dI6+++5PtIbnG32BawlW1CX6k1IEQMhQl75FuoL4jmk0vPsq/wrs8kwYjPPYAyccsfoT11o8uckVFhO9ch+uIyptq2cXoWdNf4TLfXbogC58AbnAsMuwty4uN6UTIqEGqAwTY41XnVLBsFl702gcQEvCyGWNRmCT4VSOPbmfZy5Is5oezqGhdwvsPzKHPwdOTQGXrqpUnqbiQFs27CscdGMslblyv17ClDr/q3VvXJhvrDTA1m44PzixJXbByWSKQGolxyhqqWspgRHR1F0ZDqDCP3uwirulkxQhcpz9SAaSzpZl9o/rYxodjKj8Guq3lmDbnvaUwmK2bwpys8vn0BRj4Ppclh2HHU+elwvKN84ugDGaUvv2v3BW5vDDd6YGH7Dq8cCTEZUsSCex19b2LNR4wXz2AQt2MMKPaPgnOOaBhrcDoaNLq7u9jc3AIY7MPgNOVbp4mx0IVykhok7WPOS59gpGDoaWUSlBYHASN8larKfpGCjgd3mTV8qRJcypop1USXS8NSX6eCcxY2W1z6zv7MV9peeEq8SpT48Nyi7ZNi2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

minix_readdir() stores ctx->pos in unsigned long, so on 32-bit kernels
positions above 4 GiB are truncated; aligning a position near ULONG_MAX
up to the directory chunk size can also wrap to zero and restart the
directory.  Use loff_t for pos and derive the page index and offset from
the full 64-bit position.  Reject directory inodes whose i_size is not a
multiple of s_dirsize in the V1 and V2/V3 iget paths, and skip pages
with fewer than s_dirsize bytes remaining in minix_readdir(),
minix_find_entry() and minix_empty_dir(), and release the kmap with the
original mapped kaddr on the dir_emit stop path.

Check the 32-bit on-disk size with IS_ALIGNED() so 32-bit builds do
not emit a 64-bit division helper for the variable record size.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/minix/dir.c   | 32 +++++++++++++++++++++++++-------
 fs/minix/inode.c | 12 ++++++++++++
 2 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/minix/dir.c b/fs/minix/dir.c
index 2ca16f849d5a..ba0dd17ea8e7 100644
--- a/fs/minix/dir.c
+++ b/fs/minix/dir.c
@@ -87,7 +87,7 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 	struct minix_sb_info *sbi = minix_sb(sb);
 	unsigned chunk_size = sbi->s_dirsize;
 	unsigned long npages = dir_pages(inode);
-	unsigned long pos = ctx->pos;
+	loff_t pos = ctx->pos;
 	unsigned offset;
 	unsigned long n;
 
@@ -95,18 +95,24 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 	if (pos >= inode->i_size)
 		return 0;
 
-	offset = pos & ~PAGE_MASK;
-	n = pos >> PAGE_SHIFT;
+	offset = (unsigned int)(pos & ~PAGE_MASK);
+	n = (unsigned long)(pos >> PAGE_SHIFT);
 
 	for ( ; n < npages; n++, offset = 0) {
 		char *p, *kaddr, *limit;
 		struct folio *folio;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(inode, n, &folio);
 		if (IS_ERR(kaddr))
 			continue;
+		last_byte = minix_last_byte(inode, n);
+		if (last_byte < chunk_size) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
 		p = kaddr+offset;
-		limit = kaddr + minix_last_byte(inode, n) - chunk_size;
+		limit = kaddr + last_byte - chunk_size;
 		for ( ; p <= limit; p = minix_next_entry(p, sbi)) {
 			const char *name;
 			__u32 inumber;
@@ -123,7 +129,7 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 				unsigned l = strnlen(name, sbi->s_namelen);
 				if (!dir_emit(ctx, name, l,
 					      inumber, DT_UNKNOWN)) {
-					folio_release_kmap(folio, p);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -167,12 +173,18 @@ minix_dirent *minix_find_entry(struct dentry *dentry, struct folio **foliop)
 
 	for (n = 0; n < npages; n++) {
 		char *kaddr, *limit;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(dir, n, foliop);
 		if (IS_ERR(kaddr))
 			continue;
 
-		limit = kaddr + minix_last_byte(dir, n) - sbi->s_dirsize;
+		last_byte = minix_last_byte(dir, n);
+		if (last_byte < sbi->s_dirsize) {
+			folio_release_kmap(*foliop, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - sbi->s_dirsize;
 		for (p = kaddr; p <= limit; p = minix_next_entry(p, sbi)) {
 			if (sbi->s_version == MINIX_V3) {
 				minix3_dirent *de3 = (minix3_dirent *)p;
@@ -364,12 +376,18 @@ int minix_empty_dir(struct inode * inode)
 
 	for (i = 0; i < npages; i++) {
 		char *p, *limit;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(inode, i, &folio);
 		if (IS_ERR(kaddr))
 			continue;
 
-		limit = kaddr + minix_last_byte(inode, i) - sbi->s_dirsize;
+		last_byte = minix_last_byte(inode, i);
+		if (last_byte < sbi->s_dirsize) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - sbi->s_dirsize;
 		for (p = kaddr; p <= limit; p = minix_next_entry(p, sbi)) {
 			if (sbi->s_version == MINIX_V3) {
 				minix3_dirent *de3 = (minix3_dirent *)p;
diff --git a/fs/minix/inode.c b/fs/minix/inode.c
index 9fb938ec5868..c939102abb22 100644
--- a/fs/minix/inode.c
+++ b/fs/minix/inode.c
@@ -559,6 +559,12 @@ static struct inode *V1_minix_iget(struct inode *inode)
 	i_gid_write(inode, raw_inode->i_gid);
 	set_nlink(inode, raw_inode->i_nlinks);
 	inode->i_size = raw_inode->i_size;
+	if (S_ISDIR(inode->i_mode) &&
+	    !IS_ALIGNED((u32)inode->i_size, minix_sb(inode->i_sb)->s_dirsize)) {
+		brelse(bh);
+		iget_failed(inode);
+		return ERR_PTR(-EIO);
+	}
 	inode_set_mtime_to_ts(inode,
 			      inode_set_atime_to_ts(inode, inode_set_ctime(inode, raw_inode->i_time, 0)));
 	inode->i_blocks = 0;
@@ -597,6 +603,12 @@ static struct inode *V2_minix_iget(struct inode *inode)
 	i_gid_write(inode, raw_inode->i_gid);
 	set_nlink(inode, raw_inode->i_nlinks);
 	inode->i_size = raw_inode->i_size;
+	if (S_ISDIR(inode->i_mode) &&
+	    !IS_ALIGNED((u32)inode->i_size, minix_sb(inode->i_sb)->s_dirsize)) {
+		brelse(bh);
+		iget_failed(inode);
+		return ERR_PTR(-EIO);
+	}
 	inode_set_mtime(inode, raw_inode->i_mtime, 0);
 	inode_set_atime(inode, raw_inode->i_atime, 0);
 	inode_set_ctime(inode, raw_inode->i_ctime, 0);
-- 
2.43.0


