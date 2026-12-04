Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1925A606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iQJsgK7U
Received: by kanga.kvack.org (Postfix)
	id AC0696B05B5; Thu,  3 Dec 2026 21:18:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A716B6B05B6; Thu,  3 Dec 2026 21:18:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 987396B05B7; Thu,  3 Dec 2026 21:18:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 650666B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:18:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CDF0A1C1ADA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:13 +0000 (UTC)
X-FDA: 85504690866.26.F5FA1F9
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf10.hostedemail.com (Postfix) with ESMTP id DD7E6C0011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:11 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iQJsgK7U;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796350692;
	b=hH+MR6B+wWIl6U5lHAZ9nyc2Q3YVr54Q6JfP3K0mlXfZbCQ2j4BGePeTb6/hbwW8RvdMfz
	iPLRwPoIvWjzMwe/pV/F03TkQbBLuqsCZ/3BgafWFDjOrfNpWFtadHra+Z/5FbKvlxPZad
	UZ+cDzJZzrc3AQjXzvl/6gg7WLxvjpo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796350692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z7mhsfLDSvQ3LOJtElyu/yRh5eTv1GM7qZHzVLZocp0=;
	b=tpP3clfgGYzBL8tg8tHXnD88JhInrg0JrBXQaYQRXp0aBqqkHCYTACcJpTWU4HbnHYUhwW
	ReXFAN79bXPdapHkCFF5z8TGezpRxHve8kscatL7Za1ca0FRb/anym3yK2768wtWtR9D0s
	qappLUjbypom+6SDpWw3XQVUqawnb6g=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iQJsgK7U;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5981c4834so4228677b3.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 18:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350691; x=1796955491; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z7mhsfLDSvQ3LOJtElyu/yRh5eTv1GM7qZHzVLZocp0=;
        b=iQJsgK7UgZggpmBcZKzS/nGEcEUVbYSx729zsaJ1uA8n8phFEa6nmgoDzCCzn77tpb
         G217sexUYtUGwGRYHRG58Qq6HQazuxXOeEoWZ8VFJzqctkolDaB2t4dc7AkC0ypqZlU1
         I0FScQgAtUi87ngbREteYYwQnCz+eo7QsIGf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350691; x=1796955491;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z7mhsfLDSvQ3LOJtElyu/yRh5eTv1GM7qZHzVLZocp0=;
        b=qTwahVRLXXLEcgJeZSPKz949xap7qVeqOYQXYYC/woIvtPGgldbbSD6pPyVH5eOL3B
         mxgBLq1Eh4ernG7EOBGHGyO3kK37fKBgIuQoMFOu3N4pc8XkQEOZJ0RLGiFkyICiZEHl
         dP1TwmdQL+R4OGF3fMj419VMYVFOe67F6BcPL3SMHGukXt41/BTDKSPTlKxGQcwbWu5S
         vD+ZrCxHTF83GMx5oLTgnyGJ6V3lu0IUPX531pBFpjnxsRA5TAilkckOw9RPvWHvkwlm
         B37qveq3ROpk6ClbJ8SvLVDjlWLaAOMzoqPm1f66zG6TQEHCVV4XD0/GWH3Ac0nirS2X
         826A==
X-Forwarded-Encrypted: i=1; AL+hErH/fRq54tRA2QIVFw4Cik4yaL0T3w7N32GdFSLiDjwxUf6INAADgqwyMxwBLiICwtdL7eyJsD92XA==@kvack.org
X-Gm-Message-State: APuU4Z+ym4ersyVkDnnzDNPBSOkoWL9o8zCfbJHwX68sP5JXlxqp6Agn
	iJEYxsKilrLiqhwrc+zumsJrV4bx9VVbR396pPhFkZGt88rSznEZGhSSJaULGQn05x0=
X-Gm-Gg: AZFdTZeAlpRsVCsLV7Vd/EWRLunfWpJVZ7AHKr+kL2BD6471LdE/CMYEHEpPoagHoZv
	9YpZeBbt/70yWTnDnXW4OosFnWsCGjaHx8cHRe6JCcQgBvtY+vjxaAfPe7dErc93MMOR4vdIS6f
	OOIB8WH8xwdWrVD4gU4rgw21JUmKiF3SiVHaTDgmm03K5JLg0teN08L3RHSA5q3u850bs/ZUcwg
	tCL48YZppxAFJd1cRRVXAEJKZKU++i6SDXqqIJarQF5eTFNBIKrK59fooyTb5C417/KNsdpivTo
	dkKtd7G07EWrXaajFlKCBlhWV6N/bu2EnUVPcOFrZiI98Rbkr6HU6gsXb5g+DpZrK2ns4JFqwOv
	uhy9S85rRmtTT7koncwDnOfpmvnhA5PmvQGYKVcerulJdtJ82uBqygQkc6GBXMvvuJIdT6NRC/F
	5AYDmbgqJi7EOSTbHVw4GNE2Rx21TAUcRqHcyVSW5iQRPhgZ6OT7zClyxKLSViXlHsSSoounq2j
	IyGunEveF3DExro9Xg6DtCeoS1mgdZtiIKNrc76T/GxVJV2QzslKS7Pa2/6hVOsEpDrpbdFPqCf
	uCZMO2o/Esn6MNvDS2CZtv24Tthczc51nz+p3MZOFlNQMY8gP39CwJOmZosDSkYap1i0xUmxuME
	yqA0lgiuiKz9wyJ0xGqsGJ9pw7vb+IybAfil3SOuL95oIm+iqoxJzdz00F6BSlJiqFW/xV7uWez
	sX/QM49wPSq2I7vEcxBgRECWerVwgg5te/G5dVxpra2Oz0S8G6bCvB6hRolTeHyxntZMdRx42W6
	1tgx6k5/sRlgth/xhKJDkg=
X-Received: by 2002:a05:690c:3702:b0:8b3:5a91:61e8 with SMTP id 00721157ae682-8b660e21694mr4552377b3.69.1796350690873;
        Thu, 03 Dec 2026 18:18:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10477sm3733717b3.43.2026.12.03.18.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:10 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:08 -0800
Message-ID: <4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/3] mm/util: make get_cmdline() and /proc/pid/cmdline
 share one reader
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 1fuyikwzjx8kk79keyy7i88y37c614jx
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DD7E6C0011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796350691-713876
X-HE-Meta: U2FsdGVkX186At8ayaw+WaYFq7ZIfS4meu1xkwC2Vg0WEZIhWowWCq3k5+6zhHkrnJv1qrRBE+UjxT/LEB94nwxBW4Hcwop29kQm9WhVT93IZXvX78MlROwqo7L2qItxDARuMGf7nHQ2O+Yhvxd3ufhAuw910I/D7pmJRremLuxSN5hTzl0JVpZk+fC5P9JY5Jo9PnqDaru0I1E1WORGOuZwMy8fO0U+RCHwgylTDbce0DHyu9G/8wT4/ihuDT85aDXNZfgWnce4xJ85Bpb/2AoJNIqRJZ1rPtj7ZLtiZiOIaUP0GaRZR//yAiGeNq49hpRodv3zR3NFslYXyfYJxXC4DXeKVnlwL36hiLpIg09dWTPK8Skeomza4/oDcpqqEeDhxRnMurck6IKbdQV1TzVsCpZZnsensZqd67dRkpK91HJKum1z0AunyZerxHQnU+pjfzaVrLP6fbxlueh5hYxCcBUZYdksFScR1PPvQlYLORYdfmtvPwQccVCkowGA9ioT+hoZ4uFmNYxwjDNrOFI09oOEuCAT33jpI6C+ieCQ11+frOtFUIleZE7SHmztbzin1w1SuN9dv4cUn6cNOLuclCAMOaUkk0cI5M+fNr0//VegZI83iACJjMfM/mSVXZK/DU3z/SjZViy+alkplnITSASIvS6beOSoQJ788yE1BdEkURGi68Pwzuj+w2VHQZz0NNNuZ1djYJngDBtUkPd9+Atkg+AAYUMmonxstZnf7drPJBS/IVCIT/bjtzn1EODmIpQ38VOgq9rJnjNPwRHDyIP7R8ndzD8lF9d+ZARfWIc1uUCEEwhhHBpVxekMXH6f0ClEk6z16+YdKi87h383XKKQZp3zEJeorqQZ9Ax6BLrkp5kwqry128Wo9QgDYptnZGNja9ruz+LGqmTEadk7rio0kJV7lZaQbaY21Vqb4uQ9Gso6orSLucCLtziL9g3qpfgmwxRlz9LdQPL
 s3OanbuK
 mX7Nl7VlMrINpc6xOsdHM45saUyq1U9jEdIWgE4KHSQW/XpTaBpzIlNqJ4gL+hNxn/7RloB+BPVrZAl75/UUcDrttGSASxHmR1lRc7SeEwrZj2UuEmagJ/Fr5SWXZpPpb7C/vqz8hhhaWCZ9hAtq+0XsM6h+LY26N5a9DnHt2zDbp52ai5gVYA8gdhLGUmGikNqnEG71Mb+LfUQ8xH/5iqcQkZNY+ZCXywNUtLvDh6s9bsx1DPmcwoEzaBtSPo/2EFtwf8rgQCAOrl5rFC2KIJvfobHUqG/1qLb+AkTMG/ZIMSLlHfLuIPn/BoAxYEkB29MgNKKkaZoMHcC9zmxMH9aqMy47lIZuzc4SR0gf08+qdfF1dgRCgrbp1SYotP949VTRv69+cnaryoZ172CZB0soAV+9ETDkzSogrGqqofgGww1nMWK6I3G7c3kAzbbqzRxmKnZsHIvZKWAkBMpNVfxJTZl/nVifRdry7HC+t4e3wUDyRJI3o2aC8kcSoXKEZv+fMGg9vh8wnKmRqLo18CPVUju2ljkeNYsxzWCzC1PQITAYTLlp2jYZJDa1BSdMCabOrMwL5BZFrGn4ooSI5ZeHAF3tNJVzBy+ZRPtgKDkKnS10ZETGvRRMoj7iYJlQSKg/38n6JdjE4KMrp0KVO0Lwb8X/4ErHCGejFGqEvTdtThwsVncqvsgTn9wIhCTFOiyEx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() and /proc/pid/cmdline each have their own code to read a
task's command line. In terms of archaeology, commit 21a6457a79a0
("proc: Update get proc_pid_cmdline() to use mm.h helpers") made /proc
call get_cmdline(), but get_cmdline() can only fill one buffer from the
start of the arguments, so commit c2c0bb44620d ("proc: fix PAGE_SIZE
limit of /proc/$PID/cmdline") gave /proc a reader of its own.

Unfortunately this has caused some divergences over the years. For
example, /proc dropped FOLL_FORCE in 2016 and started passing FOLL_ANON
in 2018, but get_cmdline() didn't catch up to that until now. The two
have also come to disagree about tasks that overwrite their arguments,
as setproctitle() does.

Let's move /proc's get_mm_cmdline() to mm/util.c and have it copy to an
iov_iter instead of a user buffer.

Here is a (I hope complete?) list of get_cmdline() changes made to match
it up with /proc:

- Before it would treat a task as having used setproctitle() when the
  last byte it read wasn't NUL, and only if the arguments were shorter
  than the buffer. Now it looks at the last byte of the arguments, as
  /proc does, so audit, which asks for 128 bytes, cuts a title in longer
  arguments at NUL instead of logging the old bytes behind it. A
  read that stops early at a file mapping is also no longer taken for a
  title.
- Before it would append the environment to a title wherever the
  environment was. Now it only reads on if the environment starts where
  the arguments end.
- Before it would leave the NUL out of the length it returned for a
  title. Now it counts the NUL, as it always has for ordinary arguments.
  Both of its callers trim trailing NULs.

get_cmdline() also reads through a bounce page now, as /proc does, and
returns 0 if it can't allocate one. Both of its callers allocate with
GFP_KERNEL right before they call it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/proc/base.c     | 134 ++--------------------------------
 include/linux/mm.h |   3 +
 mm/util.c          | 174 ++++++++++++++++++++++++++++++++++++---------
 3 files changed, 147 insertions(+), 164 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..2a7897833333 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -49,6 +49,7 @@
  */
 
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 #include <linux/errno.h>
 #include <linux/time.h>
@@ -239,145 +240,20 @@ static int proc_root_link(struct dentry *dentry, struct path *path,
 	return get_task_root(task, path);
 }
 
-/*
- * If the user used setproctitle(), we just get the string from
- * user space at arg_start, and limit it to a maximum of one page.
- */
-static ssize_t get_mm_proctitle(struct mm_struct *mm, char __user *buf,
-				size_t count, unsigned long pos,
-				unsigned long arg_start)
-{
-	char *page;
-	int ret, got;
-
-	if (pos >= PAGE_SIZE)
-		return 0;
-
-	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
-	if (!page)
-		return -ENOMEM;
-
-	ret = 0;
-	got = access_remote_vm(mm, arg_start, page, PAGE_SIZE, FOLL_ANON);
-	if (got > 0) {
-		int len = strnlen(page, got);
-
-		/* Include the NUL character if it was found */
-		if (len < got)
-			len++;
-
-		if (len > pos) {
-			len -= pos;
-			if (len > count)
-				len = count;
-			len -= copy_to_user(buf, page+pos, len);
-			if (!len)
-				len = -EFAULT;
-			ret = len;
-		}
-	}
-	kfree(page);
-	return ret;
-}
-
-static ssize_t get_mm_cmdline(struct mm_struct *mm, char __user *buf,
-			      size_t count, loff_t *ppos)
-{
-	unsigned long arg_start, arg_end, env_start, env_end;
-	unsigned long pos, len;
-	char *page, c;
-
-	/* Check if process spawned far enough to have cmdline. */
-	if (!mm->env_end)
-		return 0;
-
-	spin_lock(&mm->arg_lock);
-	arg_start = mm->arg_start;
-	arg_end = mm->arg_end;
-	env_start = mm->env_start;
-	env_end = mm->env_end;
-	spin_unlock(&mm->arg_lock);
-
-	if (arg_start >= arg_end)
-		return 0;
-
-	/*
-	 * We allow setproctitle() to overwrite the argument
-	 * strings, and overflow past the original end. But
-	 * only when it overflows into the environment area.
-	 */
-	if (env_start != arg_end || env_end < env_start)
-		env_start = env_end = arg_end;
-	len = env_end - arg_start;
-
-	/* We're not going to care if "*ppos" has high bits set */
-	pos = *ppos;
-	if (pos >= len)
-		return 0;
-	if (count > len - pos)
-		count = len - pos;
-	if (!count)
-		return 0;
-
-	/*
-	 * Magical special case: if the argv[] end byte is not
-	 * zero, the user has overwritten it with setproctitle(3).
-	 *
-	 * Possible future enhancement: do this only once when
-	 * pos is 0, and set a flag in the 'struct file'.
-	 */
-	if (access_remote_vm(mm, arg_end-1, &c, 1, FOLL_ANON) == 1 && c)
-		return get_mm_proctitle(mm, buf, count, pos, arg_start);
-
-	/*
-	 * For the non-setproctitle() case we limit things strictly
-	 * to the [arg_start, arg_end[ range.
-	 */
-	pos += arg_start;
-	if (pos < arg_start || pos >= arg_end)
-		return 0;
-	if (count > arg_end - pos)
-		count = arg_end - pos;
-
-	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
-	if (!page)
-		return -ENOMEM;
-
-	len = 0;
-	while (count) {
-		int got;
-		size_t size = min_t(size_t, PAGE_SIZE, count);
-
-		got = access_remote_vm(mm, pos, page, size, FOLL_ANON);
-		if (got <= 0)
-			break;
-		got -= copy_to_user(buf, page, got);
-		if (unlikely(!got)) {
-			if (!len)
-				len = -EFAULT;
-			break;
-		}
-		pos += got;
-		buf += got;
-		len += got;
-		count -= got;
-	}
-
-	kfree(page);
-	return len;
-}
-
 static ssize_t get_task_cmdline(struct task_struct *tsk, char __user *buf,
 				size_t count, loff_t *pos)
 {
 	struct mm_struct *mm;
+	struct iov_iter to;
 	ssize_t ret;
 
 	mm = get_task_mm(tsk);
 	if (!mm)
 		return 0;
 
-	ret = get_mm_cmdline(mm, buf, count, pos);
+	iov_iter_ubuf(&to, ITER_DEST, buf, count);
+	/* We're not going to care if "*pos" has high bits set */
+	ret = get_mm_cmdline(mm, &to, *pos);
 	mmput(mm);
 	return ret;
 }
diff --git a/include/linux/mm.h b/include/linux/mm.h
index d09173a94e9c..5ccbe4ba4e28 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3600,6 +3600,9 @@ bool folio_mark_dirty_lock(struct folio *folio);
 bool set_page_dirty(struct page *page);
 int set_page_dirty_lock(struct page *page);
 
+struct iov_iter;
+ssize_t get_mm_cmdline(struct mm_struct *mm, struct iov_iter *to,
+		       unsigned long pos);
 int get_cmdline(struct task_struct *task, char *buffer, int buflen);
 
 /*
diff --git a/mm/util.c b/mm/util.c
index 8073af6708fb..bbc4f09d918c 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -28,6 +28,7 @@
 #include <linux/page_idle.h>
 
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 #include <kunit/visibility.h>
 
@@ -1015,26 +1016,66 @@ error:
 	return -ENOMEM;
 }
 
+static ssize_t get_mm_proctitle(struct mm_struct *mm, struct iov_iter *to,
+				size_t count, unsigned long pos,
+				unsigned long arg_start)
+{
+	char *page;
+	int ret, got;
+
+	if (pos >= PAGE_SIZE)
+		return 0;
+
+	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!page)
+		return -ENOMEM;
+
+	ret = 0;
+	got = access_remote_vm(mm, arg_start, page, PAGE_SIZE, FOLL_ANON);
+	if (got > 0) {
+		int len = strnlen(page, got);
+
+		/* Include the NUL character if it was found */
+		if (len < got)
+			len++;
+
+		if (len > pos) {
+			len -= pos;
+			if (len > count)
+				len = count;
+			len = copy_to_iter(page + pos, len, to);
+			if (!len)
+				len = -EFAULT;
+			ret = len;
+		}
+	}
+	kfree(page);
+	return ret;
+}
+
 /**
- * get_cmdline() - copy the cmdline value to a buffer.
- * @task:     the task whose cmdline value to copy.
- * @buffer:   the buffer to copy to.
- * @buflen:   the length of the buffer. Larger cmdline values are truncated
- *            to this length.
+ * get_mm_cmdline() - read the command line of an mm.
+ * @mm:  the mm whose command line to read.
+ * @to:  where to copy it to.
+ * @pos: the offset in the command line to start reading at.
  *
- * Return: the size of the cmdline field copied. Note that the copy does
- * not guarantee an ending NULL byte.
+ * This is what /proc/pid/cmdline shows. The caller must hold an mm_users
+ * reference on @mm, as from get_task_mm().
+ *
+ * Return: the number of bytes copied, 0 at the end of the command line,
+ * or a negative error code if nothing was copied.
  */
-int get_cmdline(struct task_struct *task, char *buffer, int buflen)
+ssize_t get_mm_cmdline(struct mm_struct *mm, struct iov_iter *to,
+		       unsigned long pos)
 {
-	int res = 0;
-	unsigned int len;
-	struct mm_struct *mm = get_task_mm(task);
 	unsigned long arg_start, arg_end, env_start, env_end;
-	if (!mm)
-		goto out;
-	if (!mm->arg_end)
-		goto out_mm;	/* Shh! No looking before we're done */
+	size_t count = iov_iter_count(to);
+	unsigned long len;
+	char *page, c;
+
+	/* Check if process spawned far enough to have cmdline. */
+	if (!mm->env_end)
+		return 0;
 
 	spin_lock(&mm->arg_lock);
 	arg_start = mm->arg_start;
@@ -1043,34 +1084,97 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	env_end = mm->env_end;
 	spin_unlock(&mm->arg_lock);
 
-	len = arg_end - arg_start;
+	if (arg_start >= arg_end)
+		return 0;
 
-	if (len > buflen)
-		len = buflen;
+	/*
+	 * We allow setproctitle() to overwrite the argument
+	 * strings, and overflow past the original end. But
+	 * only when it overflows into the environment area.
+	 */
+	if (env_start != arg_end || env_end < env_start)
+		env_start = env_end = arg_end;
+	len = env_end - arg_start;
 
-	res = access_process_vm(task, arg_start, buffer, len, FOLL_ANON);
+	if (pos >= len)
+		return 0;
+	if (count > len - pos)
+		count = len - pos;
+	if (!count)
+		return 0;
 
 	/*
-	 * If the nul at the end of args has been overwritten, then
-	 * assume application is using setproctitle(3).
+	 * Magical special case: if the argv[] end byte is not
+	 * zero, the user has overwritten it with setproctitle(3).
 	 */
-	if (res > 0 && buffer[res-1] != '\0' && len < buflen) {
-		len = strnlen(buffer, res);
-		if (len < res) {
-			res = len;
-		} else {
-			len = env_end - env_start;
-			if (len > buflen - res)
-				len = buflen - res;
-			res += access_process_vm(task, env_start,
-						 buffer + res, len, FOLL_ANON);
-			res = strnlen(buffer, res);
+	if (access_remote_vm(mm, arg_end-1, &c, 1, FOLL_ANON) == 1 && c)
+		return get_mm_proctitle(mm, to, count, pos, arg_start);
+
+	/*
+	 * For the non-setproctitle() case we limit things strictly
+	 * to the [arg_start, arg_end[ range.
+	 */
+	pos += arg_start;
+	if (pos < arg_start || pos >= arg_end)
+		return 0;
+	if (count > arg_end - pos)
+		count = arg_end - pos;
+
+	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!page)
+		return -ENOMEM;
+
+	len = 0;
+	while (count) {
+		int got;
+		size_t size = min_t(size_t, PAGE_SIZE, count);
+
+		got = access_remote_vm(mm, pos, page, size, FOLL_ANON);
+		if (got <= 0)
+			break;
+		got = copy_to_iter(page, got, to);
+		if (unlikely(!got)) {
+			if (!len)
+				len = -EFAULT;
+			break;
 		}
+		pos += got;
+		len += got;
+		count -= got;
 	}
-out_mm:
+
+	kfree(page);
+	return len;
+}
+
+/**
+ * get_cmdline() - copy the cmdline value to a buffer.
+ * @task:     the task whose cmdline value to copy.
+ * @buffer:   the buffer to copy to.
+ * @buflen:   the length of the buffer. Larger cmdline values are truncated
+ *            to this length.
+ *
+ * This copies the start of what /proc/pid/cmdline shows for @task.
+ *
+ * Return: the size of the cmdline field copied. Note that the copy does
+ * not guarantee an ending NULL byte.
+ */
+int get_cmdline(struct task_struct *task, char *buffer, int buflen)
+{
+	struct kvec kvec = { .iov_base = buffer, .iov_len = buflen };
+	struct mm_struct *mm;
+	struct iov_iter to;
+	ssize_t res;
+
+	mm = get_task_mm(task);
+	if (!mm)
+		return 0;
+
+	iov_iter_kvec(&to, ITER_DEST, &kvec, 1, buflen);
+	res = get_mm_cmdline(mm, &to, 0);
 	mmput(mm);
-out:
-	return res;
+
+	return res > 0 ? res : 0;
 }
 
 /**
-- 
2.56.1


