Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 048BA606A33B
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UimtCjav
Received: by kanga.kvack.org (Postfix)
	id EE1E76B05B4; Wed, 23 Dec 2026 17:51:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6AA06B05B6; Wed, 23 Dec 2026 17:51:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5A536B05B5; Wed, 23 Dec 2026 17:51:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 94E056B05B3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:35 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D4C93160913
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:34 +0000 (UTC)
X-FDA: 85576746108.06.E8D7A88
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	by imf17.hostedemail.com (Postfix) with ESMTP id F40FA4000B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UimtCjav;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.178 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066293;
	b=bgksw/8U8QWLgtVA5Gh/EbaQz8Lo29epX7ND4cOPjR5tkbjAL+5wecH30TmddYn6R3q93Q
	0ORhHpa9ra7wxzjNtHjC3oCS9Xqd5+wZvZvbwcmfjCjp8zh2CoYLePsAKPg701fBMjMCP6
	uNQLx1f+JqR6DMi/INqALuBGT5rLZZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qVqtrJx4yS6N4q0q377Eam8dVXPtV7UwUjfaGm5ZvyI=;
	b=Gc++C4a/SPX+SnFSobP2ys/JTT+wFIsWGf+gNZ2yP1wzKluGvu30G+EKAcWOxP0W0dCnwV
	nFp4YFgkrRGI0FdsslgBM8u0CBzXu7xjtvg8mh8ebNSr4qXJ6jkb0aIdj2DOCQMhCkRhRP
	o00D2YnIAndD+UFY9cKcv1g/Bsj3NMU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UimtCjav;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.178 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56081eabcefso17424251cf.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066292; x=1798671092; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVqtrJx4yS6N4q0q377Eam8dVXPtV7UwUjfaGm5ZvyI=;
        b=UimtCjavasjoMR5ulOTtHNswMaxC0KpRvTNbltUWs0gWDmf/XnXV51XJtNn/F8hXYW
         0W0LLZWs3yV5gPxP27Y5FrRkUVxRy7911U0bik3XZTLUVcEbAs/NIHFEXc++PO02verY
         H9dP7XIP6BHjlJBhmfiAY0I3IJQ/wi3iCjRyxr6mXjRMCeV5Af1y6JQB7uHc++vRDfWx
         QUGm52melfZete89toOK9ZpZpF2hUYpuMp6Y3TBNLur5G5rdH3HAYnbXOkvxzjvupBsb
         9b64k0EH7cY4f+nFmvp5vysRjtMfZFsjlLk5BYsojt+qnim9HuhIDo9kxk0Vljnv/8om
         CHZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066292; x=1798671092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qVqtrJx4yS6N4q0q377Eam8dVXPtV7UwUjfaGm5ZvyI=;
        b=Bl2D2jqyJ7ArsobgL1QuuqS8y8rHrx2ituLli7nJvFtsvghAT1rsKVeLtN+Ry37z7k
         +xP6+q+yjkWJhO+v/SR34v/Pqa3O3iqMeV4Z0uvmV0Ac7iKh+F4AdrEIRI3ryDhktQ64
         zP5wLmcwH6ZsG7PZn0xx4OU2aP57vTvV4yw3aNxCQvslWL4eDXyEngPOGHMxlDEFTd3k
         XHxi5NOyU5cY3CkfhoSQMLpNK4mqjtFHdZacrQHTNbk0GHg+CBctf+lnpzY1IE9ewYA5
         283HRvHTBz4RFoZvnfDbexlENqbklPAf/bULi6SyxC1FQHv1SsTbmIdSDhwGTJAWNxGw
         H0xw==
X-Forwarded-Encrypted: i=1; AL+hErGUUJe6GQPjlm0w9HMY6gb9Ck2svll0qGfWHNPWs7+Q+K9NndO5zmWmKbHMOgtxc1NzNUJaIXBzRw==@kvack.org
X-Gm-Message-State: AB4q+uHQGEonC/Er39W5IGKaJR4+bo7mj/dIG3q8kXCyU6cAFFhH9T54
	BgDN2l6p0QgbeAFXruQ1cqagTmkLQNzvPZCvvJ75w2+c36S6QAJE+FlA
X-Gm-Gg: AZFdTZdFDUXoiryXXGAYcQHD4UUfQ0w+MIaPbB58icKFCwmolP2Mwk53mC2vZMcNaeo
	uq4PEX27WqbPj51o7JpGgpuogjoDWhLtqm1AUCIxjZ8eXaIulpvo+0V0b2IIAcrC2dESk7yUNBn
	wsaIsSSyHCjywal0UkOS51DF7sk5NQkgV/Rsm3QwKw+TN9no1gZSZHA89lJH4VCBeDKIasrBqFw
	CX7urkqQAwZAbSvzFHOc5li3J/XPX8fUYDmnzRcHKIE5orrPOC0BXHlrRYmPSzGMROUOew13f8m
	6OKJCWGOkdHTVl1BtInXIVE+7THXnZemwQ8wlHhtNV6khxwADPjlz39gBoSRvkQ0gN0sjYfCAbp
	uz122WpUgdE5GAI/Xfj5gZsQpgMdwo7VJQx7AmnIObqbfPdyMI5DMRXYb9Vhrn1S49X2LxI4UIX
	SzZMhKf9ORRFXJw9XsLxRFX/GZpplsX/lbvtoSiTwn5mLjUXtoEsQvOK1eepk213RH9mN/xxxya
	52RPiOlF1bAVgWUDBPf3ggHZpstgAkm5myUSjsRWQjryQFwyJfw5uhR/JWzD3K8YUFj9KXTt4qz
	e6RAbw22tjK9ion/bl7kFZOvmCSuCpM32cY5SiGwxoCZjmQypvV/g9coB+B8uxAWQLdFRlULkjs
	EgXuXveIFSnedqOACT8monMbp8w==
X-Received: by 2002:a05:622a:14ce:b0:560:3107:4178 with SMTP id d75a77b69052e-5608f3d48a3mr124478221cf.4.1798066292025;
        Wed, 23 Dec 2026 14:51:32 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247eb077bdsm110611296d6.18.2026.12.23.14.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:31 -0800 (PST)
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
Subject: [PATCH v2 03/10] nilfs2: fix 32-bit truncation of directory page offset
Date: Thu, 24 Dec 2026 01:51:14 +0300
Message-ID: <20261223225121.304-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ne8uimcf35z5ziu5fqq5kcomfzxhh8kp
X-Rspam-User:
X-Rspamd-Queue-Id: F40FA4000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798066292-44855
X-HE-Meta: U2FsdGVkX1/qUqLTuDGiV5st0tYjSlsTsfaNmLdIJimqaNCh5cGb73xrpUHLcqaKDuuCe9k4XuJiY5sH/E8VgQ/z2eENWZ/Qs1XSKjDS2aoyjMkcsI0PeOZsYTfxfHQaJ4p5b+S4nVvGA//VCxILxXAzhEJlFrTRJwCRdPVtd9nZsaShGtFUbfyd8rrlHh8vTqPrASD23IVlpB9Mfu1R7Oncx3ALXNnKjECLsdhNiVUV9qSFmHMvsuchs4BiMxl/KKGh3h86F+cItX4enSVOSGwwh/nwAglR0ZYqtbKkGrpl7OoxVCHmLWeObnqf/khWXRC6bzatNcgtYQY6tWuohfqph9h27Be0RxEFw150QSzZSBPC2jXiUeJ9aLniXnOXjuI1uQCS3o1yC8QWz65l1Z9xiJFHjoapHhrfHukQdcd/aK5rlQ3V6P3yts3rn8WNeqaWyJQScD8IcgZtFDgpugDjKIVCdixAt2wKO7L5iN1Amn1HqUE8xgqucPN1LH9QmA5l9SOicyZesjKJ5zRD+1uLzOERfNQlXdwgV6E2KWu3UaS6JZSMPHelJVfCcmwoiXJbd0YnrEGV5kvuM0OSyQggxdJnqyQpRGLkU+XOdNjq3Kry5I6gj4EjMr9l3PC+Ewnh5lnoMZea/USd2eckCBd8xKucucI1xB692issK+1kOqEoY0J6399pwduDEL0RidOdRwn0+vFzk8OVUgv51xjYCNLwO84Toj7dykRqdeizEKE+y9DqLi2fK2oy5Igf/O8lkJ4wkYwgK7Z0nS3Tvoo8n0wM15vo2XOwZuZRe0hrOkMu72j3cswzhWt7CgWvvubwm9gLAlh2UWhZc/YhNfsEISJmy+cyRcTw45NOh6fjT28LARal0jGcaMrQiWmTN0iX3Eya3PxpRHsdAVh425h/JHVeDpjbcRedSIplDSBpoB35cIv+/eYDPTARLjQUqVsTLvfoUh0aFbSQ4Cw
 A7zjUyZ8
 8hZehwqSzTwAK8eBktXLDEW0/TvZv6GAB1BWmi2SMgDznj4zPHuf7cUc9j7OtE17EjbpiRYGpkWtXMGV1Yyf8+jFzaPoRNfQn/VnB0YRNX1BrfyJePtiORSILn3iovrNiaC9WiTMajvBTM8gWK1lLYzYwwAMhQ5nugyl/Vw0G+BbuEPpWFKqgjFl1NtGhyIAwiNoveX841CTg+iwCOtrJBYogsTibZZrTLtHBXgm5Aw8eoOVln+OjwsBImxB9/tFWmDtFLsuCtMWO65bGSbuykKGfoLBh2nv21yyCwtdmUSlScrtOz+I2Rw5C+ZGre94/XElysuCuD4b7hWvFzZp7pXEP9+KcmvyyjRiM6LvIQmPsR6POcIWpl+fDERX+MNcImN/LZQdefKnwzE8tf28VoWHiYz/hztbbSuyGcqzPFz94ejnzRGmmPYaT8ZNoeN0hgqNTCDgeREJnb5vImYaZQkPwevbGHI7Fm4CE4QszGxkzLjaQjUwkEGVAOx0E+shcE9wx/ft2cGPNVgpcrhOkMWnmKZRn76Glc4EsjanNwpjHxoS1vuI2gCasshUb64ULLdL41gHhH2BodHLhHY2cwuYNubNBI2eJ0kLYWQUQj9vtfri68CFNJLSjdDcJVlNBhbNz9ruFTUbLKEQGCq7X1oLQDI5JU0zJTPISZiiys9gYKaL5Nftx4i1yhAw74gyczd55PBtQXmL69fAF+pgijSAWyts1UzHT7avmnVttXrZYsMCvKBreBc1Z45naICZlLE775MAnwW0IJQCUUV7XlrYfNw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Compute the last-byte offset in u64 from one i_size_read() snapshot,
returning zero for a page at or past EOF; the ext2 fix later in this
series adds the same check.  Use i_size_read() in nilfs_check_folio()
and skip pages whose last_byte is smaller than the minimum entry size in
nilfs_readdir(), nilfs_find_entry() and nilfs_empty_dir(), releasing the
kmap with the original mapped address.  Use i_size_write() when
nilfs_rmdir() clears the directory size so the lockless exportfs lookup
path sees a consistent value.  Reject directory sizes that are negative
or exceed s_maxbytes in nilfs_read_inode_common().  On a failed page
read in nilfs_readdir(), advance ctx->pos to the next page or clamp it
to i_size on the final page so ctx->pos cannot wrap in loff_t.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + (loff_t)offs with %lld instead.  The
Eend diagnostic also read p->inode at an offset that can be fewer than
sizeof(p->inode) bytes before the folio end, crossing the folio boundary
when a malformed entry stops near the page end; print only the offset
there, as UFS does.

Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c   | 78 +++++++++++++++++++++++++++++++----------------
 fs/nilfs2/inode.c |  3 ++
 fs/nilfs2/namei.c |  2 +-
 3 files changed, 56 insertions(+), 27 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..30e2ffc13a33 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -71,9 +71,13 @@ static inline unsigned int nilfs_chunk_size(struct inode *inode)
  */
 static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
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
@@ -116,9 +120,13 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	size_t limit = folio_size(folio);
 	struct nilfs_dir_entry *p;
 	char *error;
+	loff_t i_size = i_size_read(dir);
 
-	if (dir->i_size < folio_pos(folio) + limit) {
-		limit = dir->i_size - folio_pos(folio);
+	if (i_size < folio_pos(folio) + limit) {
+		if (i_size <= folio_pos(folio))
+			limit = 0;
+		else
+			limit = i_size - folio_pos(folio);
 		if (limit & (chunk_size - 1))
 			goto Ebadsize;
 		if (!limit)
@@ -169,16 +177,14 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%lld, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + (loff_t)offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
-	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
-		    le64_to_cpu(p->inode));
+		    "entry in directory #%llu spans the page boundary offset=%lld",
+		    dir->i_ino, folio_pos(folio) + (loff_t)offs);
 fail:
 	return false;
 }
@@ -256,18 +262,22 @@ static int nilfs_readdir(struct file *file, struct dir_context *ctx)
 	unsigned long n = pos >> PAGE_SHIFT;
 	unsigned long npages = dir_pages(inode);
 
-	if (pos > inode->i_size - NILFS_DIR_REC_LEN(1))
+	if (pos > i_size_read(inode) - NILFS_DIR_REC_LEN(1))
 		return 0;
 
 	for ( ; n < npages; n++, offset = 0) {
 		char *kaddr, *limit;
 		struct nilfs_dir_entry *de;
 		struct folio *folio;
+		unsigned int last_byte;
 
 		kaddr = nilfs_get_folio(inode, n, &folio);
 		if (IS_ERR(kaddr)) {
 			nilfs_error(sb, "bad page in #%llu", inode->i_ino);
-			ctx->pos += PAGE_SIZE - offset;
+			if (n + 1 < npages)
+				ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
+			else
+				ctx->pos = i_size_read(inode);
 			return -EIO;
 		}
 		/*
@@ -289,8 +299,12 @@ static int nilfs_readdir(struct file *file, struct dir_context *ctx)
 			ctx->pos = ((loff_t)n << PAGE_SHIFT) + offset;
 		}
 		de = (struct nilfs_dir_entry *)(kaddr + offset);
-		limit = kaddr + nilfs_last_byte(inode, n) -
-			NILFS_DIR_REC_LEN(1);
+		last_byte = nilfs_last_byte(inode, n);
+		if (last_byte < NILFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - NILFS_DIR_REC_LEN(1);
 		for ( ; (char *)de <= limit; de = nilfs_next_entry(de)) {
 			if (de->rec_len == 0) {
 				nilfs_error(sb, "zero-length directory entry");
@@ -345,22 +359,27 @@ struct nilfs_dir_entry *nilfs_find_entry(struct inode *dir,
 	n = start;
 	do {
 		char *kaddr = nilfs_get_folio(dir, n, foliop);
+		char *limit;
+		unsigned int last_byte;
 
 		if (IS_ERR(kaddr))
 			return ERR_CAST(kaddr);
 
 		de = (struct nilfs_dir_entry *)kaddr;
-		kaddr += nilfs_last_byte(dir, n) - reclen;
-		while ((char *)de <= kaddr) {
-			if (de->rec_len == 0) {
-				nilfs_error(dir->i_sb,
-					    "zero-length directory entry");
-				folio_release_kmap(*foliop, kaddr);
-				goto out;
+		last_byte = nilfs_last_byte(dir, n);
+		if (last_byte >= reclen) {
+			limit = kaddr + last_byte - reclen;
+			while ((char *)de <= limit) {
+				if (de->rec_len == 0) {
+					nilfs_error(dir->i_sb,
+						    "zero-length directory entry");
+					folio_release_kmap(*foliop, kaddr);
+					goto out;
+				}
+				if (nilfs_match(namelen, name, de))
+					goto found;
+				de = nilfs_next_entry(de);
 			}
-			if (nilfs_match(namelen, name, de))
-				goto found;
-			de = nilfs_next_entry(de);
 		}
 		folio_release_kmap(*foliop, kaddr);
 
@@ -647,15 +666,22 @@ int nilfs_empty_dir(struct inode *inode)
 
 	for (i = 0; i < npages; i++) {
 		struct nilfs_dir_entry *de;
+		char *limit;
+		unsigned int last_byte;
 
 		kaddr = nilfs_get_folio(inode, i, &folio);
 		if (IS_ERR(kaddr))
 			return 0;
 
 		de = (struct nilfs_dir_entry *)kaddr;
-		kaddr += nilfs_last_byte(inode, i) - NILFS_DIR_REC_LEN(1);
+		last_byte = nilfs_last_byte(inode, i);
+		if (last_byte < NILFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - NILFS_DIR_REC_LEN(1);
 
-		while ((char *)de <= kaddr) {
+		while ((char *)de <= limit) {
 			if (de->rec_len == 0) {
 				nilfs_error(inode->i_sb,
 					    "zero-length directory entry (kaddr=%p, de=%p)",
diff --git a/fs/nilfs2/inode.c b/fs/nilfs2/inode.c
index 2fc3adac4955..2c9dd4503485 100644
--- a/fs/nilfs2/inode.c
+++ b/fs/nilfs2/inode.c
@@ -395,6 +395,9 @@ int nilfs_read_inode_common(struct inode *inode,
 	i_gid_write(inode, le32_to_cpu(raw_inode->i_gid));
 	set_nlink(inode, le16_to_cpu(raw_inode->i_links_count));
 	inode->i_size = le64_to_cpu(raw_inode->i_size);
+	if (S_ISDIR(inode->i_mode) &&
+	    (inode->i_size < 0 || inode->i_size > inode->i_sb->s_maxbytes))
+		return -EIO;
 	if (nilfs->ns_feature_compat_ro & NILFS_FEATURE_COMPAT_RO_ATIME)
 		inode_set_atime(inode, le64_to_cpu(raw_inode->i_atime),
 				le32_to_cpu(raw_inode->i_atime_nsec));
diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
index 4a65f37533c9..5190111f7a85 100644
--- a/fs/nilfs2/namei.c
+++ b/fs/nilfs2/namei.c
@@ -349,7 +349,7 @@ static int nilfs_rmdir(struct inode *dir, struct dentry *dentry)
 
 		err = nilfs_do_unlink(dir, dentry);
 		if (!err) {
-			inode->i_size = 0;
+			i_size_write(inode, 0);
 			clear_nlink(inode);
 			nilfs_mark_inode_dirty(inode);
 			drop_nlink(dir);
-- 
2.43.0


