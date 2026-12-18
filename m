Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDEC8606A6BF
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlMvesZP
Received: by kanga.kvack.org (Postfix)
	id 3C6706B068C; Fri, 18 Dec 2026 14:23:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3761A6B068D; Fri, 18 Dec 2026 14:23:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C9876B068E; Fri, 18 Dec 2026 14:23:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EC25D6B068C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:28 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 619E7408F4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:28 +0000 (UTC)
X-FDA: 85558077696.15.077E035
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id A3908C0026
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nlMvesZP;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621806;
	b=Qy4d7lMRBf3sBJxrRkWZbBfWYFNUn+JUGxn5VGj1JlbZbhOkIsia0jDJhUlqdtu9nGvs0x
	ytaYenu6iVJdPehID5De6ckhKVOzcW5J3pIh/GVa9xIBdkP5eUn6Ky0CIWQq6TsXdU9jJ0
	PHJQQV4iJqSjyuW1PEMzE+aOe68X9H0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YwGFEI+hxDfV34NAwnFjhrrhsbCFR8K4m/fg0T209Hw=;
	b=gu0Bph4Tz2Vu39VvPJ2hyEOLyZ+23A6M8ARZB/Kc2cwEufikFXnZxfogQGE2yXpVs2bmPk
	L64OktcMZ5KsxzTfeFRPjULzXZSwitzO/lhqIfx66qHJeSEwXI5evSXvvTPfHdpoyir1KN
	epnq7C32MPzRTY/C5cd2jfRWolxf08k=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nlMvesZP;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4188160F94;
	Fri, 18 Dec 2026 19:23:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF461F000D9;
	Fri, 18 Dec 2026 19:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621806;
	bh=YwGFEI+hxDfV34NAwnFjhrrhsbCFR8K4m/fg0T209Hw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nlMvesZPn53kEgncUnNnIfYzZA9jdJ5MasDKW0JdqUUFkWDGr/HyzFyBQ+G3mEph0
	 xYU0EH70g4DjFgnXVCPa7ttMntqbJ57pt0U9PeWVFSpHbHWqXnhEKLva/5PVyF9uz6
	 +Af5TpLK7+t/duIj5QPo0V2faYuh5aesthudKVS6jnrcX5hSxmA34X7KDZsLtmWGO0
	 meVTO2kzd/ofcYv4YpeQG5WChbgADQAKEjePrHZY25kMt7KlESl0mCksKLYmhckjrm
	 RM9FIhiuVdxTXow3nrzZgUw/EQQkC6/ATswziiCDKx984shjjFut7UoyNHZMNcG8Kx
	 rEl2dlwtKk8lA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:51 +0100
Subject: [PATCH RFC 53/83] pipe: add pipe_buf_try_confirm()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-53-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2810; i=brauner@kernel.org;
 h=from:subject:message-id; bh=IMpSTjRC7iXYuPw8jAeOxyXVak9XgZtrHrKLvrYmvgs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbz8Bc7/alg1u1SmUcQ2XvZR8SFbL25Hl5OK
 MgbU9hRcaSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG8wAKCRCOsFbVPuyx
 LbKsD/4ovDVCskCI+ku1ZgWTt+hVad4THe6BuO7w9IMjnBz5CO/FevhrwM7KMGHN9ABXW7jjQFc
 oFexhqRynSIkP+LpQZYJjzzNSyjPMFMm0idEb6crvxiQ8XnM0zf7dJkGwHr+mwdRZvuc6HBqm7q
 D8v/LNZqrEU63gEmFxFY3+s8wkNP/RFachU8Hnh2sAqzeegXr1I5bKuujurjAvKApstcfc9YoCT
 oJBlHuE7SD/xFkXm7za9XpCGoJDKb1hB8b8uLXPOMdmIzX1If7NX1vZ4eoxUyoEy/q0nC4K2/oq
 W+o7EbwELN9F1ByPn58e3eiv2xhqcHOqfs3KxSp3zOEDZwtakuKwIeXrbElu4M6AtonH6xc1zCE
 BvE3HFBc8FDs7tmGzyLz0VOLudNUVJ/u1GnDhdJqRsHBtf8JDab8lffjJgeZM3FSbtw6MBG8L/J
 RfnQPv7RNrqL7+uZDixne+M6kXgTNbXNdHNE1jZemQjQHDMFZ4kLP/pAxEU3iuuv5A2BvZPFoPL
 FS/UJCPNkrYy6D+zmunijd4rd5Hw9IJuuJjIvUGc38Lz7T5sa7jIzvu/CKfnQRKd5soiL7TsUmX
 y7YXGwB80s0uC1fcgZ5H7y0kPg2VSkRqh3R7JgsPDaz2ynywCC/YFCR5y0bgQJvchfhrhS/OOWN
 y7lc3C8IUApfnBw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A3908C0026
X-Rspam-User:
X-Stat-Signature: 8n3fh8r153mw6jz6fh395cyyw55ah3i8
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621806-931979
X-HE-Meta: U2FsdGVkX1/GUmIKMqZQKBqad4oJPsStvmFKTsLp/P1ll3fJ/nNvTiBLNwC/XtVQ1agLwqRRhao8rJsYEwNDufZBfH0aqpLJPFzWQViWLjZtH4sNFebzG9A9oJP6zPdqL5mR8Y0JIlI1j1/hFwZOG9PDfp9GP+0DUinfBryhbqMERy03LjmcDUwSNw9QPIWS1Qoifps9UyEpWVFRFmSMHJS7s/wp1Fx2n7zTnOYbnWSPI70pfjBQeufTINQ6KdJR0Kt4Q71w4xNp9LeGex+M1U4wW50JOuopsBToCej0ehQ9mpofK1863mH5umohfuqZpA84KPjl0IZbMDrxscRewZRus4D81U9X3atk80MHlruj37qkrBrj851ejUjVBQtCXhf3Zpu4MCgqeKqA9OMGB6rTSP1FS5p9WY1dG6V3RPkdwroc3dXV57ktB6C0HKlK7lj6yldu1/+MjAylIw2niKR46GH5vFsQwAMDHRO64bm2vo3BYeGBowrs26ICy8JlcSRtzqP/Z/cxu7Bztl/pEYOpCszY+WtmPjZvtrU9uniybtDkjawmEvzkKDxM1G6JWZimh7DzLXU9Kmt1muJ75WupzID7mTEszy8GQDx8wky0GNioaCyRcu+XZiCs+Mz7sazdPfS0DSAi7HCZA7xIxZjppmHJ/bH0K0zyNufDLV5HuL4p51B5JRddttZIoZuwkitobzw0X/6Xv5dMDP5435v2sqXSPOwDoeDlwwiiURjUW7yJ195rCnpVX0xQSfDr//SHHZAgUxiaw9/L8NNl5eh41Gqu/65s9NGS31JCziW0VrByv0fdsp4zkE7FII2ERdKe7w0ZDQOwOH21tTdHgyGFvNRABtSr7CDorKpJP9c6lyS/pGaM6V0HjaF+LnE5rRi88rz7dYatBdGkmRU4Q791kWg3vpRR0J/fTfxIv7fOSnccscEPczaGYiJzRGN2RknGJJhCXj12K9RW2l8
 kezJx5S9
 LNaoUUYg8/DshmOVzU4J5xD6sLxDHcPO1RP9zV05c8OU9arJWUW2Tl58DRnUKhncLPKrDx8d+p1eTuv02+PLKvdf8jhaGE4pZOXLdGrCt4SLl+AmO+zepae34q22pejPL7gdEDGi2wHJ/hj1YuefqUYLxjCD7QYdSATtmsoOF9tzTuPp4n6WwGO6XaHhHYL+SZnJmLALJ+6OlwOZ9p1nSLldSY8N0bTtGX1oaJ1MHDq6f67vscD5KSHdOLEdzfQbYxVftzsMwxtTPTrLNYWiKu+4gb5/w4wAtqiUD8e4Il4SHurKwtL92XaEjZu9SRH4prIPmPjXxp+NqrVN3FTzjg6vD3PCpFScHBEoaSVTt1mWMxAaYk7Tgo8I8n9AWMChtXNXi4+iBOxUt6/MujkBaKgoTtwsH0IsW7Mhk8+FZZKSgqunaYqK1E1ev2f19+rmmSZONw9lsPt5UFUUxn1AlqhpwW6W/CCN0L9BYNJyDbSGTynWYSZSsRC2nQAHB1ZzyfX4cbNBDmjKSubo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pipe_buf_confirm() on a page cache buffer whose folio isn't uptodate
waits for the folio lock for as long as the task that holds it takes.
Callers that hold the pipe lock shouldn't wait for that.

Pass a nonblock argument to ->confirm() and add pipe_buf_try_confirm()
which returns -EAGAIN where pipe_buf_confirm() would wait.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c               |  4 +++-
 include/linux/pipe_fs_i.h | 23 ++++++++++++++++++++---
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 90455a090d34..a385e6756cde 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -61,12 +61,14 @@ static noinline void pipe_clear_nowait(struct file *file)
  * is a page cache page, IO may be in flight.
  */
 static int page_cache_pipe_buf_confirm(struct pipe_inode_info *pipe,
-				       struct pipe_buffer *buf)
+				       struct pipe_buffer *buf, bool nonblock)
 {
 	struct folio *folio = page_folio(buf->page);
 	int err;
 
 	if (!folio_test_uptodate(folio)) {
+		if (nonblock)
+			return -EAGAIN;
 		folio_lock(folio);
 
 		/*
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index f0dcd89d32f8..269efb73a831 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -160,9 +160,11 @@ struct pipe_buf_operations {
 	 * and that the contents are good. If the pages in the pipe belong
 	 * to a file system, we may need to wait for IO completion in this
 	 * hook. Returns 0 for good, or a negative error value in case of
-	 * error.  If not present all pages are considered good.
+	 * error.  If not present all pages are considered good.  With
+	 * @nonblock it returns -EAGAIN instead of waiting.
 	 */
-	int (*confirm)(struct pipe_inode_info *, struct pipe_buffer *);
+	int (*confirm)(struct pipe_inode_info *pipe, struct pipe_buffer *buf,
+		       bool nonblock);
 
 	/*
 	 * When the contents of this pipe buffer has been completely
@@ -340,7 +342,22 @@ static inline int pipe_buf_confirm(struct pipe_inode_info *pipe,
 {
 	if (!buf->ops->confirm)
 		return 0;
-	return buf->ops->confirm(pipe, buf);
+	return buf->ops->confirm(pipe, buf, false);
+}
+
+/**
+ * pipe_buf_try_confirm - verify contents of the pipe buffer without waiting
+ * @pipe:	the pipe that the buffer belongs to
+ * @buf:	the buffer to confirm
+ *
+ * Return: what pipe_buf_confirm() returns, or -EAGAIN if that would wait.
+ */
+static inline int pipe_buf_try_confirm(struct pipe_inode_info *pipe,
+				       struct pipe_buffer *buf)
+{
+	if (!buf->ops->confirm)
+		return 0;
+	return buf->ops->confirm(pipe, buf, true);
 }
 
 /* Differs from PIPE_BUF in that PIPE_SIZE is the length of the actual

-- 
2.53.0


