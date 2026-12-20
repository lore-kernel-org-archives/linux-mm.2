Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B1A5606A688
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eQgadBt+
Received: by kanga.kvack.org (Postfix)
	id 844696B05B0; Sun, 20 Dec 2026 12:26:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F4376B05B1; Sun, 20 Dec 2026 12:26:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E27D6B05B2; Sun, 20 Dec 2026 12:26:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 416106B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:26:15 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AF9E21A0D3C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:26:14 +0000 (UTC)
X-FDA: 85565039868.04.8BD868A
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf26.hostedemail.com (Postfix) with ESMTP id CD95714000F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:26:12 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=eQgadBt+;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787573;
	b=vM+lkPePGtpuOlvSnyfC+pBHte8ExGZJfMXn5U/Tx8fwJ6PHkXMemBotRPCoqGh2J1gvO/
	b4e4naTtqu+JslT8/GfJg3eJA6ZqsaT/K9GvpW6KxR2WPEN3lylDjdT/9pVfxJoQGUKe7d
	yEX5pu64KVLwz6Y231YpgNOP465zIdw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=up1PMOgyDUMHeuB623G7OVqM2nF3/X/foMoWS4eiY/s=;
	b=C+L5x+LiQIfoz3j7iDF9UIc0k/YQRilu5EXbWxoRpfbG54RThKPHwVktqWvQvDO7uxHMqu
	F0x0MJUbtfO2WekpqVpGWXs5tnHNMy6QkRR/l9U4eTwsAnLBpRjHZToauBhfV8jApLjCXW
	mkj8PBFZXsktHUvw156Vd64ATlalSOU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=eQgadBt+;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so30496705e9.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787571; x=1798392371; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=up1PMOgyDUMHeuB623G7OVqM2nF3/X/foMoWS4eiY/s=;
        b=eQgadBt+TDogl5WsGynxtGuND07aMUwmm39FySZFGncFwWjaKix4krBsxPlDhG+5YQ
         np4L0Q0SoX1/phsulkHEAjQucAYIx4ZMKFQEb5d8/hRCdcqmYxsjnQdjXhnrwggCxtG1
         Z1VDl6VJoqM1+YbAe7LM9N3AOTpdIrFvP97Jk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787571; x=1798392371;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=up1PMOgyDUMHeuB623G7OVqM2nF3/X/foMoWS4eiY/s=;
        b=2APQB7AYxNYfvpewCFTRMtO4NhtpCODJmEFZTeYcBas7s4ejrx5Xrd3fy0zVHr8uA3
         DalzMYuEZJq5p5wPU9VbeOa5QYGPTYY2S384dqIphLcBgG6EAS5c97JiEeJGMuF9TM8Q
         amZIAHKLE78pGFQ97skwvYS9cuLr3z7G/gdIFBUARv/r6yfDhv3crR00+iFg0ufPLwq7
         U2z4XEyx6waa4D8MBh8jzDTNglFLrdV+ltjsfI89YvXT3a1TydWfuMpa7UdqrtR2Tdwu
         CpbfX1oOe9WD2M37gk3ccyT+j+eVLlnel9aD8MLaeHkyTKjwII5tg5atiR99uu1jeICy
         d95A==
X-Forwarded-Encrypted: i=1; AL+hErFObxYORfYpVVROTdiS1wlGop1zkB4ujgzvjnTJ06CwozgYcEljKhOba0uhTC7AeMP02WIpzGbpQg==@kvack.org
X-Gm-Message-State: AB4q+uGRO6cV4zDOFYN42ByyKAU19DwYWcjaw6Ati6yTLev2uJAUBRRm
	rJDEoUINURXdMK2/JD8mY2ERloFcMY9/uL/EYxxoAe5thp/iFTJ6kZKm+31uWIRJeQQ=
X-Gm-Gg: AZFdTZcDa5QF3YctNyAVdrNTgpYKSGoRtmfMTv/qfhOJvJyh8ENh31uk7fpg6O+gITq
	S6TQkSXQpGgT0kxXMJsjan3vIuxV/YmxRobWW4dpnDUV7kI1YDVF4CqQs2XuJ79RfBmBg9m27uN
	S3KWm6kg9AHesQMEgyBz3X/2r0ftUKnfBSYqvif9MipTpVUpeJVeP57mG7ArACtpSxw1l/kOUWt
	nsBgKJOyJl0FsMdiHsF1Hp7BIRvnXTKOGvibyVI+8KhLdyGHk3Utv8V8c9rDHm3yhM5DvyG1CgX
	erx6wl8HHULwbyHalxuae8AnonskwyQNMu+EANTqJ0mimMiDSQlMwmECCMVmoauK8ZuFMv9wow6
	4VyGSyEgegNgbNPZh/L0nng/qmG4/3h6OrK4CL5m5nSOEI1uz3apASaQ5NNZRmbe2pIZs9Wx62m
	wkGlJf8/HsARKuvvgb/hSEBHAeNMwh4P+5/Q/G1Rpf1Di/yPlsgWJFiW/jbUyR9blf+MeZbXiu1
	YaVLJKPCn9fq2BzD/Bhd9SKuy/KMbid/J3y45dir5GDxhyW6ltoHCZxtMIYvxLGXyojgYWqcDg0
	IyhnyqPMwIUaSPp/gsDXZuPOPFydZDd1l/yrC+5qI40Usr5MuaYwCAShEvnLln1ZqJovCfnpYul
	lRIxO47pI1Qo3PP3Mu6XZzl97JGFKOngM1PmCTfJIAV+xBBqOwe2QSvkQeLjFkk2TmiumCVn7Ia
	3XywvqBkZpAEXgGbbY02CFXwccOR2lqEG8sD0ec84y6HLRkkJZ2IIvCPBnvN7B4rVjvX1QKIHNO
	LAmgZlSaq3h4klQLQQGffKT5AF+k9UzhILgcH9ny0I=
X-Received: by 2002:a05:600c:8b11:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdc003355amr30266885e9.1.1797787571260;
        Sun, 20 Dec 2026 09:26:11 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm11525492f8f.53.2026.12.20.09.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:26:10 -0800 (PST)
Date: Sun, 20 Dec 2026 09:26:08 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
	audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: bkx1kexmyky8q7uwg4uaiw7cbpjpzp9s
X-Rspamd-Queue-Id: CD95714000F
X-HE-Tag: 1797787572-999752
X-HE-Meta: U2FsdGVkX19to+JQ64TkD7tK9acBcjMMvcAa2TN98UQpgWdG4jXvhKM7KavxKf5iikXh5xIMdYqkSgUSAHQNIbI6DcTzc0PTwwx44ESvL0DfC5ng1uT6Ui3Y/k+CUHg22d4aa0oYhrTMk9yIEOEVsakwtdRLmOdLq2J9s7z+S9Dr63RFCBzEXd5ek62Pzxbh3UmbCgyXR3U/zOhtJwnlgCY0JbNLMwqWJMu6bj6pbLj3wi1e73H98RJIIgozD5YTVPMctLg1Hb8VFs7RqdAIJJD+E65Q/1zx8NPWR2i21F6RQrVDnwz51/pH67ylKzwxWFY/pj9keMry1yIExcV83DaB9yv/KjDuUAC+K7OAckEErsLFyoLdCgT0tlpiye0KbYDWV/aWtzC1KmZsEYddISo2DfA+5dtYg92LPj6MiRAudEMSttZ6UXZrXI+J+DnzyHdGiEFKgFIIvVgZ1yzeHGPMWD1Cc+tQ2+JGyqDf8nz04mUTCUn1YCUOJfzqN6aavEudZSF51YjTQu0ud0FafA920VZPT5ImbXd/SzmGdEtJqG4jdXfOK+J6DMIAPPh7ajtEb0XryOC9pUx0vcpeU+qnyyH2bnuxBj16dJ9PmehII8RKDZafX1MoUxM7f4nGDm5fnLhK3DVhU0T7KhGgmk1txOei1mJ+kTsjBBKrjCPG9vXAQSrAxmGw/c87+qzBjSX3W4LAM5piBqPAm5kYjfWWmk1e6m5IItmE+SkaGUpVtUjrnTtIxd3Qgq/Q2U1mm+7LyqtXOcC9aF1JSC0wYtuCsX16V+yCXjEoiv3Pmb36GlvmA2Eq4z2X1/eILVPb3WsRfA7Xg2l6D0Afnl3uaUcpomf2c0r1LnWGxof+sP4sYWamc2AqFO8t40MoOVKFWRcOhyAcyxkFaTncwAJ/N/wKBPvX2K0XOitCnIfFwxVBp+TqvaSl7VobxR7NYHJ9Vni1/iFIb9jM21PXiCQ
 BXSYf15L
 djyvyv5wCj6hWmm2oQpl99AC8vasxghyh7bfvCcGX4w8OuG/cTdK1LBbxqAP9SY4agZnMN6t/6130+TdeeMpIx4b8I/0k/LPrfoTm7ZoO67TZiL+Nax/ld1MdLINdSmzsX/o0RhhEOuvDzsemmnWNe3XGqSC1a3PoWFSoB1+7jT8vFnp6BfZjVVOUrCAQmyhlRJIlx/3TbGXe0YeO2mwi1hMEK2dz5RSub6jyWNztle6oVSs8v18Ur0r6vwsmgOB1aN1lcHRgQYiOIEVJFroU+qvxsmmvSOcQWpoZaMpQEccFBdYq8X9RVHoVRvzXkJg3k1pSVBZNuohrnrv2EvJGKxKvqs8b8zyinv2N3BUhzcFk5gRr+DwfwGoCR6NuilwtnKHh1jmNyEu3Adp6C+gh8E9e3K1nyz1/IRC/2GoArbpdpFjC71Lb46d8puk2Fqj77Xo3OzPMXwE/LFnk/z0m9pYpJAhpwqay0DeRBq9raKfjsn+LG1ufvKXRYSo1Q8mxp0BHWOYbweMhbAyMkgVyj6mRhPzzlYAxXAmCy0ixhVpsD6QQTLcxj0Sy4tdE69zrFqSBW4A0Y01TAr9vLX364RNBsLpYwdjl8LzFWCMjPPUI7yjVEUlbmjZLGulSQGZWkOIjQ4mU1tEiWL5MRjQxfUUAkI1vZEoIBDzGHe9V1nrTMhggB5APyBQo4lhDgFEwvB6rYcqAWn6fVXOkVGidTQ+anVfOSyOIfd7lOzLE5b+AnWrp69T7wNMzxX0P4WEMcpjeGQLyqHrEfjxxD3wUt7gwHrKzQrc0KZtp3Tx0zKCPX0sOLsYXCnbtvUpMUyZkXBG8Y1F8Fj9kwztbswETF36jZgZE88hQl78t8tSxt8CFOdVC9mLnwka79CO7G8OEWzCU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() and /proc/pid/cmdline each have their own code with its
own nuances, despite largely doing the same job.

Unfortunately this has caused some divergences over the years. For
example, /proc dropped FOLL_FORCE in 2016 and started passing FOLL_ANON
in 2018, but get_cmdline() didn't catch up to that until recently. The
two have also come to disagree about tasks that overwrite their
arguments, as setproctitle() does.

In terms of archaeology, commit 21a6457a79a0 ("proc: Update get
proc_pid_cmdline() to use mm.h helpers") made /proc call get_cmdline(),
but get_cmdline() can only fill one buffer from the start of the
arguments, so commit c2c0bb44620d ("proc: fix PAGE_SIZE limit of
/proc/$PID/cmdline") gave /proc a reader of its own.

Let's move /proc's get_mm_cmdline() to mm/util.c and have it copy to an
iov_iter instead of a user buffer. /proc/pid/cmdline itself doesn't
change.

Here is a list of get_cmdline() changes made to match it up with /proc:

- Before it would treat a task as having used setproctitle() when the
  last byte it read wasn't NUL if the arguments were shorter than the
  buffer. Now it looks at the last byte of the arguments as /proc does.
- Before it would append the environment to a title wherever the
  environment was. Now it only reads on if the environment starts
  immediately after the arguments.
- Before it would leave the NUL out of the length it returned for a
  title. Now it counts the NUL, as it always has for ordinary arguments.
  Both of its callers trim trailing NULs.
- Before it would look the mm up again in access_process_vm(), so an
  exec in between could perhaps have it read the new mm at the old
  addresses. Now it uses one mm throughout.
- Before it would read the arguments once exec had set arg_end. Now it
  waits for env_end as /proc does.
- Before it would truncate the argument length to 32 bits, now it does
  not.

get_cmdline() also reads through a bounce page now as /proc does, and
returns 0 if it can't allocate one. Both of its callers allocate with
GFP_KERNEL right before they call it so that seems fine.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v2 at https://lore.kernel.org/r/4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name

v3:

- Send independently since the other two were merged
- More comprehensively list the changes (David)

This is based on mm/core's for-next, since it needs "mm/util: don't let
get_cmdline() stall on file-backed arguments" and "mm/util: drop
FOLL_FORCE from get_cmdline()" from core-7.5.misc, which mainline doesn't
have yet.

 fs/proc/base.c     | 133 ++--------------------------------
 include/linux/mm.h |   3 +
 mm/util.c          | 173 ++++++++++++++++++++++++++++++++++++---------
 3 files changed, 145 insertions(+), 164 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..eb1adc0ec8a4 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -49,6 +49,7 @@
  */
 
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 #include <linux/errno.h>
 #include <linux/time.h>
@@ -239,145 +240,19 @@ static int proc_root_link(struct dentry *dentry, struct path *path,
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
+	ret = get_mm_cmdline(mm, &to, *pos);
 	mmput(mm);
 	return ret;
 }
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc5..74a4d6123d02 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3621,6 +3621,9 @@ bool folio_mark_dirty_lock(struct folio *folio);
 bool set_page_dirty(struct page *page);
 int set_page_dirty_lock(struct page *page);
 
+struct iov_iter;
+ssize_t get_mm_cmdline(struct mm_struct *mm, struct iov_iter *to,
+		       unsigned long pos);
 int get_cmdline(struct task_struct *task, char *buffer, int buflen);
 
 /*
diff --git a/mm/util.c b/mm/util.c
index 8073af6708fb..61f68cc2a7d5 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -28,6 +28,7 @@
 #include <linux/page_idle.h>
 
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 #include <kunit/visibility.h>
 
@@ -1015,26 +1016,65 @@ error:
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
@@ -1043,34 +1083,97 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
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

base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
-- 
2.56.1


