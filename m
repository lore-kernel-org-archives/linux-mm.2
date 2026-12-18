Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A369D606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYUbCfGt
Received: by kanga.kvack.org (Postfix)
	id 40EDB6B061E; Fri, 18 Dec 2026 13:10:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BF6F6B0620; Fri, 18 Dec 2026 13:10:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D4B76B0621; Fri, 18 Dec 2026 13:10:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EEC9D6B061E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:10:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 77C16A08F8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:08 +0000 (UTC)
X-FDA: 85557892896.05.012B42F
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9C32620016
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:06 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MYUbCfGt;
	spf=pass (imf03.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.174 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617406;
	b=hhLWcKj1PvgxFM2DGLeRd11OD5OmWV7bc1jidikvt5V/ex0oua2bLEL+vLthyKOjLjuS9h
	hoAs080VrDpJiznSOVovLGLwDmQuQAOD/SRgf0rbBbrDiRjYMYgEJNa6zasrCjBNSOj7w9
	j7mjbqbFOBZnJ0zkSDrxOUc00esKkhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
	b=xoDYV1BHhfiB70j1FkaMwuAJiT4ZyvJSlL6DKAW9NfmZ3QXCirZfxhEUDRHzL8O+KCpqd7
	JxI6ynLDPmiUNsBXs0PEbr2hI6rr7Bcp7Xd6UYlCvQ/Lv5GOP2g5nEah8wsIgCz1tIdsga
	4XNQoOvfNOAUYqNlQTBwt9LejHjpCjQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MYUbCfGt;
	spf=pass (imf03.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.174 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-951589aea94so26027285a.3
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617406; x=1798222206; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=MYUbCfGtlKRd0ru2zn58d9ZWzOfbbGRH9sP37ChSgJHHanYs8oLOvYKkPR6fHwhmsv
         fuHcmRVHXGiC8ubK/Z8ruUiu7hHwPkJ/jG1+H2SGq9IuAw5w2JyqjyScKEU/3axrNV6E
         55z8AYoz6a9DRAK3sqfBDnZNwPA9MppKUHjBX8resRMBjZOSWQd53ncwh4/xLhaOzowe
         6RJ/vCPneX469gtz0J1w7JlYuwRsMu3QhP3bpJejR4EDtqUkGSdOuO0lk6Mz1qFt8Kza
         2xBWkOrj6DujKzFp1gFvoqhhD0UVqJZInfgyI1jtovUaxRP3IhYlqLRE1SyhYY9F0MGj
         rXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617406; x=1798222206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=bNYrUsMp9/IXaii7uWBvV5o3yo/6912ru/fl8ZfOL0+ZKojMseNGy7/I9KG7AbAXED
         GeGpwU2oYrP3sDlBv99nPxeHIlvb8qs9Fo+09CGXwcf90+6GsdKg5hahvITpyZuqupqI
         FaQyhmdfuUQsAf1TFOtASGaTsm8gfklyBdCgMINf6e/p6Obc8Ws3KrzM0qZ9B8DPieg4
         blBLsJQCoVCLOTdQe2kGujgW6XHfiGbcRYaeSI9N9GuwSrpie2zoHalf64RRqoaeReLn
         5Vk5LcD7do2dstVtYPjm2ZTEZc+YOLJCzaz+UjVHY5Py1dKWA7yanEjBuMbKcoibu6Vz
         DjHg==
X-Forwarded-Encrypted: i=1; AL+hErEQAYxzgmaY+A2eZ95xp9J+qzrHgv4uo05+VftL9SVKoUP9w8yw7O6aNwrvVAu13t3HbfaKwQ3Q/Q==@kvack.org
X-Gm-Message-State: AB4q+uEj+PK2uoiCeXrv2oW6iuwop2AZcfYmBriUvy9gzVgs1zbJgMja
	jKNsmBL5Orvf17qdoKN52e/jy945o3/jhUtMpy6Po6TFpy+rBmQCdsS9
X-Gm-Gg: AZFdTZfIoevHkMd0PsFa8hTFf9oWlmOOKML5PteItu78YkPnySdqS9nxnyuKHwzIoEi
	m2GhZkXdO8EkrZ8gOpDsRE16fz6UU4iQxQ9dMW4M5XviBbGIHwMAfi6QNley9i3lG/oU/sA/MJL
	p1Nu6ogX+1bhM2541HhBx28vAUCxDhP6xCM3MjfdLtrPMbxXc454U6eL56y/ztURwSamPeyVS7m
	uAYYKaeZli3HkvqDOr3PicssCIu9jPBdYe5LPXBAWsjfP9C4mUU8jkhEvDuXSSYAOPGuQfsElDF
	vYadoMPTuKRn+z3CevmIs7z/nfkr5e8cc/hUTeghGSxQEIC5tbj+MvCvgr2mdWCEtwbKwP2fbIm
	+3FPxpBuMFq+rq8xodgMDMIafsU8N/EDCVQnd5QuC/Ox/sZgVTzpEHQwbmnh9dUvnVncri8/uD9
	fMWWeMmtdomgQQwWXMWx6wr/qYyJbL6eX7PK01n9wnt5HVSSQezB31CGjJsW9n+fnxszv4fRzVV
	RcpywI4LIQkDp5KYCKfQnaW3dKNSYA8nJxUV7Msi/5StL7wJef7Fy5cdkEs5f3sc2AgPqmTN+hv
	sD0/guY3hS2th9ihjThdBFwwX9afuGZeMAdxVCwd8FouP2lG4rMH5a+d7wNlRBN8Q2cfEJLGv3/
	KvHzIRa2Ox4FJFhW9NotC/uyS8g==
X-Received: by 2002:a05:620a:3186:b0:94c:6567:1f8f with SMTP id af79cd13be357-9504b60b435mr624713285a.4.1797617405659;
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm709182285a.41.2026.12.18.10.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:45 +0300
Message-ID: <20261218180946.77-6-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9C32620016
X-Rspam-User:
X-Stat-Signature: 696uo77p1yhh41abcqeygr7m6i1mxqss
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797617406-430184
X-HE-Meta: U2FsdGVkX1/k5fo6iuo/k38/nxdT85/V6ntnmztqodcMoWxRc9CpQp3GplCyMINTYhSH2JeoV368aLE1hw6rF44tzS3C5aRpJzVilKJFKpa196RM//gun6A5a4neJIaviqLJhd4qqc56JHnhTF8IZ4+f06WrV/yCuHIxBQz1MXU0PaJKXyxGgG3iKJKJ/eYltM64x5aK0AH67dOicb91vSCYqNiW+ztsVfyJVilh0GMoxt6CvgpFdJVHL/R8DwxGkhxIAS1lG3PFOiWewysIdi5XqFdLuN6P0WzWzbJcBO2f7bI9i9Ytf2J8MRVXxZ0Gki+4gkUz6FHdEfs6k0SGXDufpWTzg1rCFde+zMGaL2JP/dINvirMaBlFR44cHzdUAugZ7mMldoGW97y3GtkyGUKSyp0YUNCdzsaEkLPAH+h7KEkRQ+fKfTrQ8qugaR5PpOBnxTmFSLmYIwtUbBHPm3eRkR/6UuH/C4WA4EBjOEC2X5+Q1XzaY9noA/rKGEkdTBNHSvJbXCnp3VuzERyU2keExllWBaclGXLX9N3yJ8ysFYEjKN5GAxNfR0+0L6jGeLs0aQacpwxXVdWMEPiDCeewX5pBOsx6s6WEFIqdOgV2gjWu1nKetEMeq0D2U+84KjqMVm8tAumOPtLepMlVDsLSB9CkefD7y5k4IgLZCZO4psnQRwyzTeaO7j9zv1GJGwM2prScUvsUhAJjTEdmSbSfjg7BD0c/GxA3G8gMBAfqH5WNGr0Jwd2nifoLI7z+qVfxHFnnRaDEWZUnLwezHKRuqaMU7SlYJLvmNumuBsexnhjr/ut2dI/01wPe/dEl/vFxj/uhxPW9T8W22bs5Y+dacLu+NWCaa+s8xHJ07GTt02E6uHqEItx/Ob3FxzFuND0cRfaF/N2mClUNCUyTfSLonHMFL5BSFqoB73EhLu2xcg571+yfl+2ojFCclkkhJNna9dUGGWof/6g0+M6
 /FLlBpD/
 d8sYCCdYtfLJvzxZeoZlHcYUNhMYB9vKSrkJXVX3xKd59l7e82F2yxIh1ScMUxrb/XHeD1fsiTJ77ZDgXn7NcedUl5zqHPZQ/fOoiePnqWH0BoQ4XZgNeu7NMS+6fftKMcZaNFlO/rVC5LatThcKz4XvmW1w+YlU2l/pqL0CK0+Ci+5LRSYNkNvPD0hfMUBMMZ3IHK+9m6LkLGYEVJlFn+QhLyyEdIy5JFXDGfDihFB7LmDykrVw4VV2xvFAPrMeksCZR2K00rkrvMS5Mrky4iNFRoYL3kJzEG3JLoOIYuRgsjCVQUEeYCVv0TL3hUBnNeJ3hIyUuH8eh2wuvH/pzMyIoSU75zR30V/l94QAS+yWPPhMHXZg7DUF57Y7EHR2zHXJBtXzbLgTbsd0VS1lpcEelB+IY31xyE+XUIAYmjocoUhZ7Yi18FAewmRqrMtjy+sanTWVXhSsVP1rd7GQ9jPkF67lQuhKpM9bHDmFrF0whpqeTWN4PpgzJfZL8Oy9Mlw2J/VIXHehQlVgIaL/0NfdGvekNz/O3e0P6+oFcPms+YD31KGkQAMR+jjRTwER3ZiJnGtGZXHuJ5fNM20in7yllW96WtIDIZNAH+aXsRlPZizy/0+JYtlz1i2NvtHO79kdAi2Pnvan9v9nJSsJ3AtE/t/ARZpfdMb0jY5lxd6fVt6fYGX4G2VShDL9TTJPpcG5BjD7g5xxT23P7kzcB3LTSHyDzDUTyJqEbfAlAQxHXYm/Nb8jEw+uXX44Rn2s0Rm/NKclbrHsoND872N3EX6S0rg==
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

Use loff_t for the last-entry calculation with a 64-bit page offset and
cast n before shifting the readdir position.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..165a41351d55 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	loff_t last_byte = inode->i_size;
+
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -136,7 +139,7 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
-- 
2.43.0


