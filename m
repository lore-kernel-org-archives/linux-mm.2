Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A1DB606C6A7
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtvfXPuc
Received: by kanga.kvack.org (Postfix)
	id F0EE16B0692; Fri, 18 Dec 2026 14:23:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB1026B0693; Fri, 18 Dec 2026 14:23:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C79596B0694; Fri, 18 Dec 2026 14:23:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 916B96B0692
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:57 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 06B221608F3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:57 +0000 (UTC)
X-FDA: 85558078914.11.C6F8EEA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3765B140012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OtvfXPuc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621835;
	b=v5NDDnkTWEFFPfysNBLVbDhN02nBgoA+En5ne9YbCos7ac8rdE/dysiW4MpiTe3w2Sw/RZ
	v6/2Wi9dPng0wlUN353hdnbNDgbKemY4mMOnTF+qNaepf1VHK5FHSAFyNXO5dHuTUkU9fi
	vv1O4UsIx7gIDr3dm+/pJ4hZEhMtKl8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CLVqSvt2+HQxEzixg9oKroLCHQ+AUJ9AOmx/deXmUxQ=;
	b=0WA9qNLoWNfvjKLNUcTEh5eO770cjN/JgVJ0JRNRCKgwQEGiXh3aE1ojr+UwNTAQ6kQtKy
	zkrGnf7kOHfADN8krkr4GhGpjPxGgckwlZUGW+7IYqg4o1TwBzsZYchj0b9cmlSGbOAD/r
	2OyvT7G68xMx2mcGJnup61ytmTvCiMA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OtvfXPuc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BEB72625E7;
	Fri, 18 Dec 2026 19:23:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4011F000D9;
	Fri, 18 Dec 2026 19:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621834;
	bh=CLVqSvt2+HQxEzixg9oKroLCHQ+AUJ9AOmx/deXmUxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OtvfXPucFEDKloQGNaYP+9O6BD6mADfDCG6jS8jwwoQ0x/ipOidRR/RKhFaErq888
	 LOtGEnrmXOuLtgY6yh4awmoVg1vpxlccK5S9J8NlcJSbmgob00HXKmj9XlxsfyH+7S
	 iGei2YPxWNH+qSO1fKDNjnc4GlsO7m7F0kr2D3kxYTH7JacW5s2Odjk7yt14Y1jE53
	 YRGp/FQCd+PRTQQUyhcrEkoWz5a+Q5IUq0U0hnqneXpBqATY5CYqsTfw7HmO8q7AyO
	 l7ezg5GNNgnrm0D4vYi8VRbkdErb4xdQd2rwu9O1t+y6GMQLPChiXWkDlW7QKf4tr9
	 JX7BE1RNqDdWQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:57 +0100
Subject: [PATCH RFC 59/83] splice: don't grow iter_file_splice_write()'s
 vector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2803; i=brauner@kernel.org;
 h=from:subject:message-id; bh=KFqNdB5gJEBdHP4/SUUsHQd+u2YRtEubqWbTyI6NBCs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb90OcqJBDzTZXueI03qntymMZwAaRSVhDzE
 BpIu4zy4weJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG/QAKCRCOsFbVPuyx
 LeIBD/4paVudzi/oRyna2ePALYP061AIdsT5wEqU7LMycqP4Yotb+zUj99ipjho2UgwQtMVG0/0
 Kkjo035r2iL6WiyyhD3QQLnkXSVz8IUrAUjyTBXJjaTfCkjWPonNEHAa4p2JZQid/dOm/z3i+FI
 xrCisakRgIoTpaVYZ4LVxIllZmE9sYC/QvhyknRd6+Psvw8LH22mNye7yTCWiRjjw2hQCoLq9am
 ph35S5//eXQuuj5jbabClgdbQrRz2zF/RjH+hkTeaWtN21TsBd93T1KJck4ZxngeL7fnC4RZo0a
 hdNBJwStlwSaLruZrHIwPYpRAwzirneSGKpxgHlmlO8Pn9KqX0PQm5PaLYSpeSIVfa9v7nupeH+
 /xeFm2aRt35mvqOjdr8mCC5NRMmvp+L3yUXmx1gIod0ybSjHmIUqbkLHSvt09enkz2dsC/sICW+
 wWoSZcp5ven2+lOpOjZwkb9U6NjLJsMmeLE3Z53b+cwrK8rWbujWDkU3RJkf3gCgHD1HZ2DBAH1
 dKhzp859rDCgod5W+QxK5Lx96Bhzf71IPekFJRRe2zQrTbVdc+0Bx1n5k9S5MRJ56vTaK7rk0DH
 OaQQwRs12IT26tgIW9KWiL3y5uBZH4tpovPARVVYnxE1YB/dzk7lL2Ftx5RLoLu+zAsWnI7Iyn1
 S+xO15Nx2plSanA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3765B140012
X-Stat-Signature: s18w79dejaaxi4u5mobu8u4q9t8jnf6a
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621835-990271
X-HE-Meta: U2FsdGVkX18OHswpCajdv+sIFx1gVEA6LL2pKKeT+7DpmUf7LTFFcophiejaRy3DBchxoMtRqcR0q7N93GD0yODPeZ/t/hQBMJof8yBOpxx8Tj1T8EgetU7ZFxEed4x6EE1PYTp+omlvWWSV/P9se25LoFmIPVfiXXVAB6cCBMkIt7BMPQFsS0c+gcvO+hwz/s8nwGlhypRP4j6uBoX22w/DuXU09xCi4dNvzpfCvPn407C2xXBIC5st3AXpJPr0miDuLZz07WJs2jwvOAbBBeLMavD7WEyH08I9BMYxmY8/IN781ifUWO3seekZkLqjJZBqB6S9m8IY8ZDnMOLwfoJOw6R6LPo4peLhtl+CXQaSMrHwJxQ3tTG8y8Kt+TGAIqpPlTNGg44a4FwUtvqY7P5erXZZFS8/qnd3cYGjK/px3Y9jK+9GmSpNufpMbegXCTZEd/Eape9gRQoGOWgvt3vLPGEuXJ6Ik2a138Q6v59eio2Ud8G/dq66M3e8nC8HTrvfzV5NcSCKPnMucdq3Ot4gTW23o9jhDGfTNAnoaBZ2BkoI/ABY4nyyWIU885h1FWPEHiAryp6kT+cmxy+FP6+kgLxsio/0QgxnZ3MWFx03m6YONKX+SneK5nDtOCPoig2VZYxiq1NdGLLXkv377h42s9RFiOrShMdm+fOoOHj2Nt2xghXpkMo3F+EEo3kxZSzlupqNUEYzT93xY+3PDz0E/kxGx4gMUYClvtihKP/JLC/Ct9S1FoctD/skWpvz7Ewsoy+ZGszMY4PnDpI1Pe7nmE7D1uOKLXA41vaO81/1Ismek1Xx0R2cn1hZ8B/rfOdPSnSljAi6DwPjbQKIm/PGbuzN2/sFqFqWUxy2x5SjcTa4Yxd5iHbQExIGvNIga8zKltIes7eu1WdTJN8KIITwZKscJjJTao4DNrzN4+hEeznrWIwa0xW70pmAn669QBA8Oi6iRxCsQWAgPIb
 pcAJgoos
 HSVtdO6fDJg8EFWB02NhTtAucXsSPsPWSNY8HAz6popcuPWpw8nsHGcJtkQKVXJExCvXmCKDK50TKSs56KCzAe4iRZ3KxK357yc6sEe+9MY0HCfYq05uhuZClL1+xwktZbhzyVZZ79JFoYbJjy5u79e34Vkf6cw4WayUBBETGTeOS3PqJbq+C/wVeVi9oJcNMoHClYu4Q5l95qdgQu1E+ilscdbEeEFRmXYL/+hLhVg4QKS9rsUTeJRZssDrg5Prlkl6g9SIB3oDAc7RFo0jCnJClOdQF+b5JdOquRTQrSvH/Pdlabq+AFvdg1wFS0g8fGT0Lh6Q8aQldMVZOVs2mwb1+OnntgiHI9z0vfG4siteVIxuVjAhx9yfWzGLJxSHGVs/u7Jfee8gJYNGfguFxzmprg3y3VyUmXmU6zDwdkdYMg8CKDj1MW81NtjiI2mQe9vPQVAnUd/TTsEVIuUh9NvodbA0GhdVngX6GnpC71OaS72mhlioS7R6X76bY0KwFmzyW7jgXZEBJOyE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iter_file_splice_write() allocates a bio_vec for each slot of the pipe.
If the pipe grew in the meantime it allocates a bigger array with the
pipe locked.

Instead, size the array once before the pipe is locked. If the pipe
grows in the meantime the splice takes more than one write. For a pipe
of the default size we use an array on the stack like the one that
splice_to_socket() has so we don't need to allocate anymore.

A bigger pipe gets an array of 4 KiB for up to PIPE_HOLD_BUFS buffers.
This is what the biggest pipe of an unprivileged user has so nothing
changes up to that size. A splice() out of a bigger pipe needs more than
one write.

While at it, don't zero the array and only free it once the pipe lock is
dropped.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 20ada9fe6310..8f3120d6f9d8 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -734,16 +734,25 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		.pos = *ppos,
 		.u.file = out,
 	};
-	int nbufs = READ_ONCE(pipe->max_usage);
-	struct bio_vec *array;
+	/* For a pipe of the usual size. The loop below fills it in. */
+	struct bio_vec stack[PIPE_DEF_BUFFERS] __uninitialized;
+	struct bio_vec *array = stack;
+	/* If the pipe grows in the meantime it takes more than one write. */
+	unsigned int nbufs = READ_ONCE(pipe->ring_size);
 	ssize_t ret;
 
 	if (!out->f_op->write_iter)
 		return -EINVAL;
 
-	array = kzalloc_objs(struct bio_vec, nbufs);
-	if (unlikely(!array))
-		return -ENOMEM;
+	if (nbufs > ARRAY_SIZE(stack)) {
+		/* Only what one lock hold walks. */
+		nbufs = min(nbufs, PIPE_HOLD_BUFS);
+		array = kmalloc_objs(struct bio_vec, nbufs);
+		if (unlikely(!array))
+			return -ENOMEM;
+	} else {
+		nbufs = ARRAY_SIZE(stack);
+	}
 
 	pipe_lock(pipe);
 
@@ -757,16 +766,6 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		if (ret <= 0)
 			break;
 
-		if (unlikely(nbufs < pipe->max_usage)) {
-			kfree(array);
-			nbufs = pipe->max_usage;
-			array = kzalloc_objs(struct bio_vec, nbufs);
-			if (!array) {
-				ret = -ENOMEM;
-				break;
-			}
-		}
-
 		/* build the vector */
 		splice_batch_fill(pipe, &sd, &b, array, nbufs);
 		iov_iter_bvec(&from, ITER_SOURCE, array, b.nr, b.len);
@@ -805,10 +804,11 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			sd.need_wakeup = true;
 		pipe_unclaim(pipe);
 	}
-	kfree(array);
 	splice_from_pipe_end(pipe, &sd);
 
 	pipe_unlock(pipe);
+	if (array != stack)
+		kfree(array);
 
 	if (sd.num_spliced)
 		ret = sd.num_spliced;

-- 
2.53.0


