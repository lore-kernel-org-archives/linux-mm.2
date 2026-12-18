Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A46DE606B279
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLt0sm97
Received: by kanga.kvack.org (Postfix)
	id E960E6B05EF; Fri, 18 Dec 2026 14:20:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD0ED6B05F1; Fri, 18 Dec 2026 14:20:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C726E6B05F3; Fri, 18 Dec 2026 14:20:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 96F236B05EF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:32 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E4439120917
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:31 +0000 (UTC)
X-FDA: 85558070262.17.33ECC56
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 24EED40002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mLt0sm97;
	spf=pass (imf11.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621630;
	b=B1MW/M/zeZ6oAUKsAuRLVjdp/JgFO5aHrxY1UyOx1ZLJxDPQPckP0VIcSte1g9lXMSiZZb
	WfAar6ek/OHeeO0TGrhxIGAz90rQ0HJW1ZY5+mBzxqA08CoiuZH6K6qhUCG2zNRoVabyCZ
	7iac/lka8SqXEQIn5uzYHMuuv5zrZRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BBKiJlA5mDynmUrfWzD5EbSlI3oQubpyMrGxMeNRE3I=;
	b=xh6kJU5Hu1fXldvel5cFeBjL8sdWtVERZ9aRTyHaYBTGCAZ5Vwn8IBQaOle2yaVqVKD4De
	U8NAUzqqnmeYv/A29Hmp+MI8dFrxW4pYzdW1fhNzbmIktVWCpNmRzqNRxiZlgGPpp4ohAZ
	kTnyk6aF9hyLCO7DVh98fSgpRam4rrs=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mLt0sm97;
	spf=pass (imf11.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B500462E40;
	Fri, 18 Dec 2026 19:20:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDBE1F000D9;
	Fri, 18 Dec 2026 19:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621629;
	bh=BBKiJlA5mDynmUrfWzD5EbSlI3oQubpyMrGxMeNRE3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mLt0sm97DwTcx8tHR747DozE7BqLJh42JybVEaseMVI+epndjffN5MHBZcIp25sfd
	 KTdJM7mk+D4MGKeOgRxl1Ifk5EdqtKlJ+VikzxtvI0Nv23SSjqSamlBChoh4V7dMUZ
	 FPzgkmSxkZh8lACakQ7i4ItCWeyW0m+XRYIdSMGcPfDKVtaTIRKzZIpBqSk8pHv6QG
	 ivZYtzbMjCMv8vZ24NhstnSmgVYQzTxLkYehU3qz/sGqx7ZQ/qPuZa5HOguUCnGNld
	 m0WEbDOCC9e8GB+DdyZrkk8ThgAwTXv5AWP+pwmBXFJjhyMcx6PlM2aSZitRDUuiVz
	 62RefaqAcrynw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:14 +0100
Subject: [PATCH RFC 16/83] pipe: add pipe_double_unlock()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-16-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2538; i=brauner@kernel.org;
 h=from:subject:message-id; bh=BDOtGyxu0qvKHKHwq5a0gbXRHDqltKLGDDyOaf1U3Ww=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa3diIQFiAPBho4efv+dhApMFAarq0siFDju
 lTJdLiPCZWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGtwAKCRCOsFbVPuyx
 LWIeEACyya9fYGQUx0FEFIf8BqGs/lfBXLn5kkKWu8G9OyU+0RZtoZfNMJ0w4draDBuSb6HusRD
 g9THCfvvPnbBeL4xlyVQ2T4b0L6DRleT9/Qy365fgkmTdGuWuhyYUimzOy7wZmujHckVTZPWMku
 aVGA86nMmCPshsRHcL5+A+t/Tm2M4wCCyyMCDowkg60IW9HogkIXIy8bYmnaUTCIfyvr8W2Hl6e
 Cst2ZtPGFiM8wSYY3ELZdSBe6CDf55knNhJGoBRtzjmkWeBF3JFpF2SlfzIo6/DboQzgZt+/yKD
 19ydYKXPONIm2FKXIUZye77DmuPeeI4oCFBnUNCv0x+lA2mqBQsEO30FBZgKB/5IqVuVTUj9EBA
 04fry2sNvM8NCmJdjINurTieYCDnKm26+6VWdD5UiIsF2wTxzZ92TgoVxJK6zYDYfGa8e/9a+PR
 i8PC2zBGqniGx9MygodcbaLzitxcN3au+18Dppvdqy5v5+X7iVtO/ScM8LxohEgZnNIFQ8Xm0lM
 Zbksv6MbsJWxDWEB3A3jkCd+jvNXGy6qfxtnEj/4vU4MBFYX/bNATSaGywpfqD1RBbMqjZM3QvZ
 5OX4LMjVXjd+1ODu5b64qf3T6ZRY8NJMF5flkpaerES/gQE5PXi7hHWRjk/5YJct6Kxjm5OLtEN
 uEQ37xDVLG5Ciww==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 24EED40002
X-Rspamd-Server: rspam03
X-Stat-Signature: 7uza1jrd94qoxnyf84ynzkm9n5q8ymic
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621629-474127
X-HE-Meta: U2FsdGVkX19DhZfYRm8B+KVigWXRs0AESgIr1CV7w1eJ9SmxN9mXd3T7h6ubTalOMtuediNy1Wssy09VnmM3cFZ39niDL2pv1YEAZzk9RrF9gdgVgezVoA2cajLJN6h/+LqsetcFjzBe3xhqwQGQehmIIeUDdyTdAluWeXQ/Acw6eGBy+EGosnJBWRNoj2XBM8ESYbJmkj73dbvtUQdQWK+dMTmwGCkac2ZQoss5dCuh1q6WWevH8271pzDLtebrjNx1gdrP/pLE/yxmxMys7ttzm1dvBWHTHOynt9Zz6xNzZ/xmy0N03kIGYNufBUuzgf05aPJrPNPzR2mUYvIdxHnAyPE4Wfn1L2CEt5FpmywOdtiwp7LN2t3Y4bCvdiV60JnI30KaI+aO9GphmdN9FTD6esPNmGpNLmP9edyhd49uQsYkGh1LZG/SnUj6iQLT1jqmhOOiygxt6qnFuW8hPrmnG2E55mlTPaS4DqdLmbBTFemTxhijTTdhVmYyMMJZQ8Q+S0kNGoxcM0UPk9jTh6dsBa7IkWZX56DKYdvmMMGck8ZdwBCzSjOHC4CQPeodCB8wwhS2ZcPBQV5TaxPSa6H8/1xoWG1jWJ9CUFXeHcbK7V/qryxWtw/bh5lfoO7+Ddw5OWDWNXuFoWZH8rbcZZfQ6ZqiA1Jtfo2bJdt1c4iD6hhjSItMTFQxQRKbBZMaiW9hiobFNdtMtU8TIN2UIblR4NWDzA06TJVZlrpQHkoiScOItVhC//FuiLU9W+MBYXc7LbVCsEoBPF0VRn04E9xaiUkjHfSs2csDk2mA97AL1rxK2POGNLrQPutD5+iWPHPmkYRMtBRE4+v8GPFRwIhypt4JrTqVR0S8t4kczOaTjzB+PzI8t05IpcAdvU1Wv3LnYuqtPi8SHaXbWAJi0L+jujkPtObnPXFvtx0spVtRS6gG9QidaFz9SW8Hee9DzBpu50EgDseOjSvUoLb
 Mub5WYqq
 JJNS9d28Of6bfxCCrMPE43XEun3jVvfkZWBI8l+uGwOnpMB5bGG5wTnEvb4RXnfUOZRlYAphJ8cSRmvPoX0SFM4q0qrB010THsY++zoE2ttCkzPCrDZSgD1xvwexDH0j02CIUmYI1G9rh9JCo1oHsjC1dc3gOoeqXJmSUtL6g3QwV6QI/NpZ9o7V1nRmDw1wqB//3rwvJ2b1Nnh8/3Q7xjXnfdzqzySEVRL8weCHb57YFxGvYtHmWCN7of707d5LJL+X/61VEzv8tPQ2kjQD3PI19SRHCQOkw7hAsMTYp+GDmqef5SOiQNMrqZB9NGZnEj5mClqYhPC6GfWHHvQ6hJNwGnWDr+El0nldSXEeYRZaEfPd48glT24VMnwqHzAuBhNhJYCsEIZn84jQU2y2yaIHh14The0C4wzWbiRaOH8OQ+V/6pi2oY0bpHYphthR8kOwgBmemSNRY+sH85yYrO0php/pCCHJ46TejvsB34+gOwdRvMJSKCZd29NI82CvjZ07fIhX6VI6RAMk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a helper that unlocks the two pipes that pipe_double_lock() locked
and use it in tee() and in splice() between two pipes.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   |  8 ++++++++
 fs/pipe.h   |  1 +
 fs/splice.c | 12 ++++--------
 3 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 87eb1bc4dd19..6cf7c995a6f3 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -112,6 +112,14 @@ void pipe_double_lock(struct pipe_inode_info *pipe1,
 	pipe_lock(pipe2);
 }
 
+/* Unlock the two pipes that pipe_double_lock() locked. */
+void pipe_double_unlock(struct pipe_inode_info *pipe1,
+			struct pipe_inode_info *pipe2)
+{
+	pipe_unlock(pipe1);
+	pipe_unlock(pipe2);
+}
+
 static struct page *anon_pipe_prealloc_pop(struct anon_pipe_prealloc *prealloc)
 {
 	if (!prealloc->count)
diff --git a/fs/pipe.h b/fs/pipe.h
index 3035206c703f..dbb4f2b666e6 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -5,5 +5,6 @@
 #include <linux/pipe_fs_i.h>
 
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
+void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
 
 #endif /* _FS_PIPE_H */
diff --git a/fs/splice.c b/fs/splice.c
index 455c4e33ae82..104573339537 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1702,8 +1702,7 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 			 * managed to process any buffers.  A zero return
 			 * value means EOF, so retry instead.
 			 */
-			pipe_unlock(ipipe);
-			pipe_unlock(opipe);
+			pipe_double_unlock(ipipe, opipe);
 			goto retry;
 		}
 
@@ -1748,8 +1747,7 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 		len -= o_len;
 	} while (len);
 
-	pipe_unlock(ipipe);
-	pipe_unlock(opipe);
+	pipe_double_unlock(ipipe, opipe);
 
 	/*
 	 * If we put data in the output pipe, wakeup any potential readers.
@@ -1827,8 +1825,7 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 			 * linked any buffers. A zero return value means EOF,
 			 * so retry instead.
 			 */
-			pipe_unlock(ipipe);
-			pipe_unlock(opipe);
+			pipe_double_unlock(ipipe, opipe);
 			goto retry;
 		}
 
@@ -1860,8 +1857,7 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 		i_tail++;
 	} while (len);
 
-	pipe_unlock(ipipe);
-	pipe_unlock(opipe);
+	pipe_double_unlock(ipipe, opipe);
 
 	/*
 	 * If we put data in the output pipe, wakeup any potential readers.

-- 
2.53.0


