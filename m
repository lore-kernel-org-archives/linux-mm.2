Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5F82606A68D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 21:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MsXne+i6
Received: by kanga.kvack.org (Postfix)
	id D79FC6B00EF; Sat, 19 Dec 2026 16:50:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D29D86B05B4; Sat, 19 Dec 2026 16:50:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF2F66B05B5; Sat, 19 Dec 2026 16:50:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 552786B00EF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:50:31 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D19CDA8E2E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:50:30 +0000 (UTC)
X-FDA: 85562077020.01.93A576B
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	by imf11.hostedemail.com (Postfix) with ESMTP id BC5334000C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:50:28 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=MsXne+i6;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 209.85.208.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797717029;
	b=0zA6R5IL9GZDhK4WIqDPa/hYGsYikFPAW5NzyEbKztKnd4irWv8USGsMtbCIO81EtuUBpi
	DcMTx/cf7kwTxHfpQZw0mwtUgnWhqzIX2gctreTydT9kTGodmwaPGGw2riGOF7d622Q18G
	9TT1r+S17PfuBMImZzTIhqQKXrqf1Vg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797717029;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
	b=gboGxMDeX5Ga2zl8uSwr0pzXXzwA2JW8hQYjoz3k/SfLqp+MA6ZOeTH2tKjY++ZmreIJWO
	kQiK0UIQ7Zsz2cygkLMJselGB08s+gHX3vMVxztjG5+2Mk9tIK9wmAraeLTuhPVh5i2F7U
	CgUhjjd9e+RfMz15jRxLuSrmuh/4vSw=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=MsXne+i6;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 209.85.208.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso16657171fa.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717027; cv=none;
        d=google.com; s=arc-20260327;
        b=hca3lZu7BDdSoVqLEGoHh4ogCxiWWFK7LhaDu+q6WXHkn1QoDjWA5ZlfhzlhAwFz6L
         +CYnxZ264GQX7c25Uyck9ALwb8wm6WKsCK+3Jw09c1y9GvKGwlmzTT6kk1A1UXWemL4O
         yYXa0wXKFG+RVPHWLIpzH4EGvbF8/JKF4+foRMJjRT+Sr+Jlip8AgNGWPOFnkG9R/Gqs
         6ELD6HQcbE7HROCE6Nsq5++e8mzlz0vAPz9St85kvQYWQ2PMgZGkDyS886Owc4r6YAOY
         vvTT9W7wijrQFGqHDREQgyE8s+m67SluYNLjEOHlC2EZnETpov7w29S3kA0QXUZQq5qD
         USLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:user-agent:mime-version:from
         :dkim-signature;
        bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
        fh=Ya2o6O4UFBAcX+xJFFOpTb5zpsmljAhrGHsnOZ3gRus=;
        b=P0uDXQU1zZONLvspzhupGusyxj1Cl4AGrw9ZvPxwOOoGW32WfZskMh9bRlAce1FN3K
         EghSMy2Co5satK2aGGxzhf8KuHThfxwc7goQjjpdamlt80XiqwruD44GySNt+3ohPVio
         9A039l3ofE3p6GHwPoXtJ0TdRYRa/mSPEkVBMAOhx3LMnX6Bu3a+xW5cXSo8Nc6AUojj
         e+Y3hyqMlVzYdD7csLIfKA79QTZZV2Y/wiNudIQi2NrDUwcgn9A9DjpoQdCdD+UsMb/P
         6oVrOSi8PLq3Gh1LxVoDYt7aXt3dwJfD3zPCa+XsOxRJe0SUIdbtW6tVslUFjV+S0arD
         KbvQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797717027; x=1798321827; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:user-agent:mime-version
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
        b=MsXne+i6gSwThr5051zjhIaXXGCIixpXxmoI1WKPDIXqm1lIp3BJ0SzRF5HCXbLIPd
         9TerJqqjA2nudQ1bg0ByVmsQntGRiN2ykzq+ScvcQ+8pJLZ3YQQIHxp48zuCcQgd52Ib
         3t4U8wm+vpsxoNFFVyO3E2+ru/B5SammYr1Qo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717027; x=1798321827;
        h=content-type:cc:to:subject:message-id:date:user-agent:mime-version
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
        b=pqAmRgjnXVMxL8y83noQ7z35ZjYdIxNHqals1/YVvRM0AGVI8ndCnlaAtulihpX71q
         4DZRw8b0jgSQBER1jXClBKVBeDDAjP9mK59yo+yD4ef+aBBQjsIOftvb5WhagXEjZ8LJ
         i0GXK7lTP8FqMrFQeFRbSUsEojQHWkRxhSuQI+c00hs2981KdmFowYt+fjilzascw5S4
         HLc2aFrIUgyEAEWWVKb3w35jGl1izFMp4RgE94iPgo8/3NZ16POu0O4GElxYo/AhOugb
         o4ep9BBQwK/aKpy/UquWH3AY9io9sJboTsIqO3CqnJvXxbj5twabnqaSjP49qU68/vqK
         ZE4g==
X-Forwarded-Encrypted: i=1; AL+hErGjHez/DFIR1oF5dkEWgIZE/1mGH9fp8yMlaODG4ahk+xH/SuzU+UQe/YN7FnAXwYH8HKL2nubiAg==@kvack.org
X-Gm-Message-State: AB4q+uGPagTGleyayR77Gt5TVx77RmEVN28aRg6NDyUBSm31kwtwBGt6
	BEZ+kVSAm+ZdRRlQRP+UXz7ofwNNV9ljzDX2Jm2SKKA4tz3y1W8PeqXoCHYAlABv2P0rW8d4Ysk
	lJBqGVsKyS/PQ9pR7dUkv+awIndnWVqUQX5Mtddxrgg==
X-Gm-Gg: AZFdTZf11khB80nUKQWttPWda5ugHD63oCPUA4ehc89s1cKO52hCytLPP0rtPdx4HZ4
	iHj3Y6qqChw91PH0R4h7Fa8bNk7YKfKE9zuVX51GlCtF4S9qO0GLrQ2lZwLqimnZ9GqvMjQmbS5
	doH92V9zn8fPDiXdzqV/iqf2EpJopFgLwz6ifJZMn8iDjhPkZIHh0UqabqzIe5/fSSUxi0nfqEH
	5yr275r0Z+SfMIoFuxLXRFyQMn2KxP2yySolZGs2USH2OQIXdFJs8J85teTvhwt9QjtSvWhFxdQ
	0oH91dWWrd+eWHH0039uHtWL7PBWaccSviqxPtu7CAm13tOrlKHxPjgfymcTWBl8W+l5h24Fdy6
	A67ihVTdE3cJ6D+mxwdXiTkW+v+zd5MdNgWEC7M2IJoWBsp6pB4cndgqfC/A2wrmbW0SmDQZLxt
	/VYcci67ur5Z3sChmljPuyYUoMPcNgawQX78WHKASA7qSkh3mCGO/PK1vLV/gas3Gz0RgAYcyys
	/XVUDM43kg3KYwERcAsdJDfjvAOLbFAAQd27RTA7PbopIaMOPoqvT+HUl2x3ms4GL0kmqcplV5m
	S5stHGSx4ak=
X-Received: by 2002:a05:651c:a119:20b0:3b5:961c:7fc0 with SMTP id
 38308e7fff4ca-3be7e038916mr2808511fa.24.1797717025909; Sat, 19 Dec 2026
 13:50:25 -0800 (PST)
Received: from 559007607726 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 15:50:24 -0600
From: Chris Down <chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
Date: Sat, 19 Dec 2026 15:50:24 -0600
X-Gm-Features: Aa3M54oCopxraX-XeMkhxyFHWJ3xQYfhJKqyNwYQ6Gj70JOsWU5P8sZP6qhKxvs
Message-ID: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
Subject: [PATCH] mm: unify get_cmdline() and /proc/pid/cmdline
To: Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Paul Moore <paul@paul-moore.com>, audit@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BC5334000C
X-Rspam-User:
X-Stat-Signature: mesdgyy3fropqhgxn64ifyeh4ussmstq
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797717028-92452
X-HE-Meta: U2FsdGVkX18ur2awNJka9y3163jwYPD6XyKpEPKfReBtXeISsrvmCXwQ39+d5QKqxglR716cfolisjsiz6REoXK3oJRBvpZ9QZla/a0q4MfFUjg2V6aydzq2z7fw4t4YntsHmpTTolKKzf+V5uU4iYLA0WjHP64FiR0u56XRGWBfx8NTJ1UO/1gYSyszVJZtXJB0T5HYHyL+8BgqAdhITgkTt25D2UtpxK/IEbf/mTqGFOZYgIVOuFJwayKiPHPHWFlFgYcJ+eNzrdn34SD9POMIAGMngf+7z19/DEukqvm2gyTPNo6oRW6jqpQ48jaxGexvmsmzw4KlJRrR2oX8rcECqj9cm+NUlCDJK6WCNucQD2kBu2J+MZButzGrzExCDj5Zk+kW4oaWpamILgM7t2fgaxUuB4olYXDsanemG/Nl7PtgsZvD0ttRwtPnW6TtmA/T640v7IYJUOWzPk9xxC61a3aWxhxbooaiYpV8wMVH0a7X4Ujjer5Jjw1qyxiZjSbFwnEWLf+Cu9fqLtdAmxK9jV1ONsI8SMHb0FbgP254lwyUbfO4reBP6w9qCADvuzXVp0vV46JOQx28k7naXlseMBj5/t0KdFEjKyv1a+D6QKtf2h4dfdvDw0FCN8MumwniTOmnNBPjbG6lHbYrREWb7ekTV4qb+XdZS0uD2iDcrNihQ4UweQZlnsc1WtA70cV6IrAG71ca3mCMcBObYS6uK3lR8Jz+U09GvDtpGMb7V4fX001h4h6rKTvrNsS5UTawsGc5a3gcxMVVo7uUzB1eoyJgcldkZ4jmt8guv5RA4R4AfIrfYDVYAZZBqHRSf2bTpRfRJ/25imhvxhnNTfc01ylkCqQhwe6XxM1zOyYWQ3jHcCeDj/o2rR/9lfM0TbpVusPDWzf9yEia86Lntf1kjjHfGeVLsqLibWxB0V7T7cSc8vkZT9xp/4LPx9DhAR/g1shUjGlKcOT1cFJ
 k/FOSnXX
 wAWSHZyzH87bKjzVeggqD8TcgBhV4iKnesfMGti8CuIVJC6Clo56nvQJYFOEALthZkEo5UvfHWI+wyMvHa8V5Dur4zURXih6oQGUSzpAvsY5cNxRC3x7KWC3fcZ7hhbzjD3VZPYncPkkZtU4BWyNUesYesQ7oK3zQdWXVQOGZPUHqdv5DgzB5qlSCLlWMnph0yA4Tukf4qnnvm/sfSmIHw49caLwwxA/cV3Jbqed9p3qpUZoJiI78yP/jRyXUg7r7JsnOH+KCI+XpMXPlgJqGbCYQ9FwUiLAvW1UPbn9YDXqj32FQwnA6W9Dr/eJWzLjM9qQQ35P7HMFE82a25CJGbUKm7bTP0mKMs9bumkCUlF2pBYr8N//C3+rqK9bLtee/jFUAIcwaP5oPX4+qEVkcIb6cOmNsE5Td3PyUFSV5lKaSCVkFSdZ04U82cOr2BxB0f+GXJgnbD4SFzDa9cmkngIvNcXGsLvXqDFK6k9KoWEUOU5Sb0kUCcYxLM7TIxqb1erdCm3/+w0ejp+vS+fW38Y6pbdAv/KarEhwqMMVIXUsie+/YgiHW9Q+1hESnyZ6ZL3gDQ2yscuti7OccrX5cdIo8VkrteBUsClhOFEuLj5vrhU+qufCHFiq15K+lB5WQpvJGS7LFuEFX8Az1mpIUSyRcaGVVH03+gVOSOjYk6zrK8SYBaDiwiT6ak1VpZBOtR8I9t1/8LSSiwmo=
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
@@ -239,145 +240,19 @@ static int proc_root_link(struct dentry
*dentry, struct path *path,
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
@@ -1043,34 +1083,97 @@ int get_cmdline(struct task_struct *task, char
*buffer, int buflen)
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

