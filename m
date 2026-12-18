Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E90D1606D759
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+xq01uF
Received: by kanga.kvack.org (Postfix)
	id EED346B0613; Fri, 18 Dec 2026 14:24:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E76826B0614; Fri, 18 Dec 2026 14:24:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8C0F6B0615; Fri, 18 Dec 2026 14:24:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B2D6C6B0613
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4016C140961
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:54 +0000 (UTC)
X-FDA: 85558081308.09.3BA32F7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6D4664000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:52 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j+xq01uF;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621892;
	b=hROwzF5G4O/y7G7xO15oXng3XRITItiN+/NE05/Na+8eAPOBpd8m5t2rw/w04aacz8/6NP
	IkIwOvGFx4Jmet1cJaC67d3P27mJV1m7/GSQSt9SLLSZilJXnLUTBvIHoM21rg55WUoDYX
	sp89Lxy8D/jML9CcFExqji5i8Wzcc0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621892;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cyL1PXra46UJEj7bdaG/FCd8ZIhKtIebgjKvbJjGm1g=;
	b=6moFCI5o//SIp3MIZ3HWWna8sMsa287PpjSM8jOi8uBR64UxGfwwBl+6D2QUeepLdGW0VT
	F+AmQKw3n/bFCvDz4CwJlTcjAXVjgzMo+Brry9tmUhRqv5eDsNuenqm71SboRGmVVGNGHN
	WJ65I62FuqNXfSzF8+NF34We/Mcbr6E=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j+xq01uF;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 95A5C407A7;
	Fri, 18 Dec 2026 19:24:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319B91F000D9;
	Fri, 18 Dec 2026 19:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621891;
	bh=cyL1PXra46UJEj7bdaG/FCd8ZIhKtIebgjKvbJjGm1g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=j+xq01uFKlrzv66XMUJp082+ulR/pNOrS+uWPrkHvWmFWjG65D6gpYg3O9PyEvw0X
	 jnM9nKkeaFNFvHMmI94QtTWKy4G8BsQ4fpRWc6ooIteOfOM2QZ8/JLtAFCmhYz2/Hg
	 vQNGVLjbdamGRsJd0x9/zKoaAC685OVrIengrZjQVgghE+dVVA8eJpQbv52XF8Djxt
	 Idi+XIzeKG03/WwyGSBziaNw9J5q6aa2ul4o4FMpWmwB8YDFXV7j6CiwW1olH98VaK
	 Y5a7BuTjmRJt+0ikKE2Ja/zA+mlm32W+uZlMsyj1F5oi2zU9aVhucMdZCPgyemwlVT
	 h26pXg2FKUwTg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:09 +0100
Subject: [PATCH RFC 71/83] splice: don't clear FMODE_NOWAIT on pipes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-71-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2633; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RyCpxNkAuAhiQ3bLscR8Ls5+p05IRmvuF5itS3ckCQY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcRE+da0hmRed8FrKQNIKhvL96v3+ThQV0tO
 GhUjGAcstWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHEQAKCRCOsFbVPuyx
 LZ/2EACyndhp48BOQ1fhHvodx529zLA9S6L8GTsAmj2oTYzmsMRGPCp143swBEaR+cCSHtNdYVY
 drCN/v/vvvXougO8aGiKtRcdZnqWxYzp8m8IKFFJgV3CHrkkwr43OrsRWnobR3mdLCcXD1DA8wC
 sii8fbmA15qDNJqqJTHwcLJnYnB/5IpK+QMP3A2rfPuzdu4dMwTy81bqXNaqoqYsdNq9LhNZW3P
 HsP6a/A2B0LJbgVMnrnTtRr1Lc4tk1844VLKDE1Obm+6VMWD+qjefahrg7FmGIFEY+zQzqrf7Q9
 3O7ZoWgYx3QnoFwlj5T5aTwuK162bYJ2P6qJaSu+nQ+JvKKIsG65MEB60paQTz6AGmclgIhaZ28
 m7QikAE+UMwSPbhkjL8On3Mz0W9oh0FSgYRZJKSrwVY/zElgrxaoPl+5mq3di4Juq/+iHxEDkyf
 BJZoRikQbpWPdXgfokrUda7JdhMU4shbqGqOlZENUwvEnl3Z7gQoX4sirc64Pe+8tcgYaF9uW44
 e0byBmnIBjXOCrbi0KGIFVHWkC4GiyrZ6MaIdOb1JDWqbkwOmVeH4a2JZ4jF6Vn7hJ2UtsyCgc7
 6eEyY67X4UPUPytbrUFui919Cn/pVMrMRa9+HzB5+HycnSDidY64ZLgEwILW0TbLmhMAeReUtpD
 SMeKw+hc1ZQoP1g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 6D4664000E
X-Rspamd-Server: rspam03
X-Stat-Signature: zrdc93ekiafrqxbqked63sste8mmifua
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621892-463777
X-HE-Meta: U2FsdGVkX19v6zAXWyBVL3Ob1p1773ks9SpGxMj09jo+EdOvoDlBnsJh3V37R/QBWetWesFNze5pvxm+aBft426iHIsKSzbgxVo+9YLE+4/LGcmOc7OAXM5Ni6bxvewr9/vRrqYS12q+pwGu2/gRo9Dr/UITqVjMtMH8V0Q6sT4TkIB0Gd67Mg9gBH0cHm9zTWlEGEwMzYQarokGygAH4qTHeDsXt88S2c/4N6RcAJFkNRn9m6rhnK/htkJsqv4iv6+6xKZZRpED17VLDHaxY42uYFWNpvLcohce6ofgk7SWUuwmxi+EJTCKh8glhGSrunFid4GMVmD2J7trjO72hDHLUVcSvdWOxTMhB5sd5oI7a2xOTyAS8yFsH1sc7hzDa1dvxbY/PBDbT0SoRJ4jdVYkQXpILjbCqR5a3n+MeR/ySn6I12+nPN+iWaMg2Bja8zGqbLg+fTz+DmAzfJWoVMWb+2qwnJuc0PHe9FOhwgXbNLRDpPanqXXuqZg1qy/NVbu9oaXHCMrSwfhx7+elBNu2jJHcm7TpMFLX08Hf87G2R0K6lb3aRNK4boOwyLNf1j3O4I8Xf9r8GFryI8pDFVra7+EfCjCRw4kuunicTzzITkdSyxF1AB/ShCXOv/FGwfPjmMX6EvQJyA8FIa0zfLc0loxUkuQQpWdvpiHsNftpOm++4zuu22bPaEkHA8Bj5EIufDfhKXgcbLueX/yZC3+uG3MKKackJCkVWDao1lM1IKi3XQoB963w5mEHeMffl0CQXo+LYBIftgIFOWdqhlvzNoJy0IFS4t51Xf6mlHOTQmWC9L2WxlILIOxqFVT4FWt8DyUveKt8BXldwRJrKaGGR0ULyHLLMFkZxF/2Bkuz+sQ4P5FpHNinY4llQN8BLRAAb49q2NeQDjlUm1GfEVe058rb18el8oX+j0vL8mbTKxJpcgPQzZJWdGtuxzDQH7hcuoXnPE0R3w/j7p0
 ZU4AjEn3
 G0cf8Kw2qiXyJ7tMcCiPRBrztIDsg329Nrbosu8Agx3k6ZSrtQ0Uti5+t3OYs5DBhaDsyLg++A/gOMN0f9+G48/X2Db3oB7faNrS+NcWrr4DF3c5WlL6XILtHWXIx8NTl0KnbEa+ZaIasZfepgbPCHVAIxzb7KkHUTC997AZY/WZzs0UgEWM9whP/qnfkKhcFlzM+7vLV94xMqmDNfgg5MrfDiFRED6rYwxpLWk80hv+SDY5OZXNX1uM6Omg8qQypjRhPC6WVVUv2mpavH9N6ifVv4sx5b0pKMpzBaCGkrRrxrkSIp0bAIQ9QmTyrirA6TnvB8SwBQ4HWrZ63BCtE6SVqXDRr4ft9O5J/xY/xX9hq1J6g2p6TAzxvcRy3VCzymcpbpeOb6B2bvFtLl5rNs89Qe8f09cppHqIvUNYTRsKwQA195/p/VDfAJ4tqbIAcNJQrUAPcj4YKouk9YM5I0kuv6TQNBvwOENznJBecjf25EnTp/ofwK/PKui7KQNeJoGfJ0xVYUTps10g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In commit 0f99fc513ddd ("splice: clear FMODE_NOWAIT on file if
splice/vmsplice is used") splice() and vmsplice() started to clear
FMODE_NOWAIT on a pipe. Splice held the pipe lock around IO so a read or
a write with IOCB_NOWAIT on such a pipe could sleep on the pipe lock for
as long as that IO took.

Nothing sleeps with the pipe locked anymore and the pipe lock is a
spinlock now. So there's no reason to clear FMODE_NOWAIT anymore.

Note that this is a user-visible change. Currently, a read or a write
with RWF_NOWAIT on a pipe that splice() or vmsplice() was used on fails
with -EOPNOTSUPP. Now it works as it does on a pipe that they weren't
used on.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 34 ++++------------------------------
 1 file changed, 4 insertions(+), 30 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index bacef7615091..fe6b31ff50ed 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -40,22 +40,6 @@
 #include "internal.h"
 #include "pipe.h"
 
-/*
- * Splice doesn't support FMODE_NOWAIT. Since pipes may set this flag to
- * indicate they support non-blocking reads or writes, we must clear it
- * here if set to avoid blocking other users of this pipe if splice is
- * being done on it.
- */
-static noinline void pipe_clear_nowait(struct file *file)
-{
-	fmode_t fmode = READ_ONCE(file->f_mode);
-
-	do {
-		if (!(fmode & FMODE_NOWAIT))
-			break;
-	} while (!try_cmpxchg(&file->f_mode, &fmode, fmode & ~FMODE_NOWAIT));
-}
-
 /*
  * Check whether the contents of buf is OK to access. Since the content
  * is a page cache page, IO may be in flight.
@@ -1675,16 +1659,10 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
-	if (ipipe) {
-		if (off_in)
-			return -ESPIPE;
-		pipe_clear_nowait(in);
-	}
-	if (opipe) {
-		if (off_out)
-			return -ESPIPE;
-		pipe_clear_nowait(out);
-	}
+	if (ipipe && off_in)
+		return -ESPIPE;
+	if (opipe && off_out)
+		return -ESPIPE;
 
 	if (off_out) {
 		if (copy_from_user(&offset, off_out, sizeof(loff_t)))
@@ -1960,8 +1938,6 @@ static ssize_t vmsplice_to_user(struct file *file, struct iov_iter *iter,
 	if (!pipe)
 		return -EBADF;
 
-	pipe_clear_nowait(file);
-
 	if (sd.total_len) {
 		pipe_lock(pipe);
 
@@ -2009,8 +1985,6 @@ static ssize_t vmsplice_to_pipe(struct file *file, struct iov_iter *iter,
 	if (!pipe)
 		return -EBADF;
 
-	pipe_clear_nowait(file);
-
 	pipe_lock(pipe);
 	ret = wait_for_space(pipe, flags);
 	if (ret) {

-- 
2.53.0


