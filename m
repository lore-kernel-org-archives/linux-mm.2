Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24891606A337
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NggIkbvH
Received: by kanga.kvack.org (Postfix)
	id 4815A6B05E1; Fri, 18 Dec 2026 14:19:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 432BF6B05E2; Fri, 18 Dec 2026 14:19:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D2F66B05E3; Fri, 18 Dec 2026 14:19:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E92936B05E1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:53 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 516541C4358
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:53 +0000 (UTC)
X-FDA: 85558068666.10.453703C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 854A4C0004
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:51 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NggIkbvH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621591;
	b=Ym8qJhxrXp3TmY2FeG8y5GLHvV2+tEA4NnY29QByoTZglGy/LS1+M6H+M28GDfvC2DjSav
	FpUC88czadbCZ2cKLhZTyoPlJfmDUoo43mQ8N7f/sUMBePXSoosvX11Tzt9PKQELivTC9P
	Gd6sLPHkvACgU+PQLENXf9BwQxUPwpc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621591;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EcB7C6GBUtPhAVfGpjInK98qQuCVJ19TAZg0ltgUGvo=;
	b=VinYWkYa+sx3axcqPkfeMrbhM0m1782SZeYolq491wOdDiNuGK5N/zfjpY96FcLTGHYojn
	QzgfwABNU8kIVjfgJFK+U/7RWYb1LnG30Pk/e64oIJg3vOAi2SLmOzuoJrsUSOTt/jF4dF
	AmyXwM5/G6sf8r+5XF35DUhr4DAQaDA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NggIkbvH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 27B1262DBD;
	Fri, 18 Dec 2026 19:19:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC8D1F000DB;
	Fri, 18 Dec 2026 19:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621590;
	bh=EcB7C6GBUtPhAVfGpjInK98qQuCVJ19TAZg0ltgUGvo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NggIkbvHXlXG16HnjapUvnThSKp/hZkGm1w2/To9ujW7qB0N3BvpGvw5F6euiF6il
	 QEOYGLQ5sNDOgBuCkupifV3H4AJ+DGp+epaJdSjWcWPtXLBH43F+oDdw2o2Ne8BaMS
	 RynGLzDoMuNRgIK57PleTOyjOIid2fWn9hMI/Yyz0pA9ybi9dFgyhuf8HBhCI0d6W4
	 wNNDINsAkHSkZsegHOc4LUJKVIXnUC72S+jxu855LOE3igEAQiICc2Fepy5bQH+0XX
	 YGZCCzbpD/egxlXhRc0lEVTTg37tjQv/oMe0UhIiP1sh00EbgK416Ge+2COhsy6L/U
	 rXzDwqrZ7B3tQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:06 +0100
Subject: [PATCH RFC 08/83] pipe: add pipe_is_{empty,full}_lockless()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2801; i=brauner@kernel.org;
 h=from:subject:message-id; bh=6itLQgrLQML15213dxj0Yaf9uOV6OnKNT1QuWJzDipM=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhqqh1sNIRB+bJZsTzulgJTc2uFf/iL0m7rXaNTddW86H/
 IkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYaqAAoJEI6wVtU+7LEtUbUQAIl9
 n7+XSWcZb8sjxZ+Yl6PmtHWBe30qugqzOJzpS116/Uk1D1DKWcHs3lfJs3J2Gyi9UjXunkPUGB0
 Nc+HTgYSEcVi8AOTItJwMicfBUSSZw+Hv70B1dOJnp+0BtjZXn1P7682r5ZjEF0P7fwlIgcjZ29
 92ajo5b7OATQYqyRnOEBajN0erZJ4Dr2Gkkp+3QNdtZGz5dCIorVTiXgk0MY19+QnPo7bG+rRp7
 0ZYbJ0fUb5B8Wi3Ww4Tci0cdAi6ThMqH0QH2rVcqd4XEp76EDkqlj7wgL2uYyYF/WIfCyQj9eOL
 ZpuEIquuRheeVkPA05GTnaOUqxLwjy4f5cXMiwgcguqSmRs7L3VArPGH2rEE50O0q9IttPTpgKn
 znQKvYyFs896kvPsAb07fN6+zN2Q7x9BCYod6wayQxuRlzb/XB4UAnFvLeWoO43h0poOXaFTtAH
 RXEWZGMfaqNHGPRX3tT7uqKT3zRVst9Vj1HyKZkjaJ2jdgtzuHZj/V1GZ6xhY05sAHYZdQpS7eQ
 2j+XLwzn2FK+BEmUz4OxU4zyAFCDFaGwvO2C4RAzfi0DgyV2nA5LlunAbBTH/W5cyeM6VI2Gnt7
 ya21NO8fKqdkWdc1ENoNOgcKJDLkZphrVXuagVCISBZpQVdzdQkTdf5wKIzZ9gicJyNHVNOUvbS
 511DS
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 854A4C0004
X-Stat-Signature: 93fps8rdze4exy3dhnhzjs6zczyz5rdb
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621591-532199
X-HE-Meta: U2FsdGVkX1+ZaBj5AycA8Vl480oI6cqW40TiV02SAS3zJXCxa3y+unOjRUG/Ez+UBnZS2zAiL0+MT7ysqwJKQT4N8DAQvekxoCr5GwZ+pCH3x4T1QeMXW++NTPlA22nOUMA36ykX4UJ8I5GbQW1W16hp7k5/MfOwrs5seryW/yoqJwQou6HADHT1cFMPgTf+E0vH34xei7OlpvTDNlNYoWtUcjOd1qLGZiQc73nInmqk2GSRL18zpG100IdLKH3PHyw9FDcyAB9gh6c8xrocewg6HbFw+rIBY2I4vNuDwO6oUP9Q6H0g9Am6xh7QOnY4jNI+zBYGeOQ0dUIzi+cRM+vsOg3j8tqIIkabWGcDngTdc5Vb4SIPn/pDJOdJKFRy2Ee8YHWi5ypv7UhQ4STvyiIVlEHmo3UcIbsyfT0/lKTWoZ+nFAFPA8MKcnBHoSHJbpUUPJawbbvd77sHYvlI8ZOctMwYfM7I6JMdd7voCiMDz10GGQCtILZfy+33iAZ5alRCt0cLMhNLwY3bSDH+0BJntFE4jIkWIxC5NwP7UOIJSqbJ6LGx353R64jGW/HbEZVaz05LRQC+T2eq3F+k2cU3W6HAN8mNFcQE/3iQaXJleKCxa0JJFJE0JZbu36XKX8Q3rQsfATpbFV/O67YL3PRE9IgNITe1ie+B2HaVaLgcN3qshmwJaB6Ov3cidRQtr1pSYpf6beYKNAoJnhiCihXFc23xP/0JJAiHGqB/WdnJgA4GnXAGbm02UYgwcGuI1gAp0ZJ11xRaecjuRzJOjXZyp9+Bpgk+bzDc7VNWXEx+3uI4ZplUbyoOZsj6JclFZmjKY6fQx4fuhvPZX9/E67VRsj4yVZL5rsUMXO1rBZ+BpZ0waQ7Mgf/6dA8NizNNSTeNmuGQBzL5nQ26DuClrgGN59T5wDakI0UmSTig5d/OabF5GL4C61W5lw9+JutsKWCRc1OgWBhCdwbz3EC
 zMc+hGoU
 RcE2XABCoPo8puWCdT+bdrjg2Ac2ON+Fil03iV1T2uef1Cm6uDR3PrjePqRTyYIXBSPoH22Oi5pv3UAXL5cX6MsTRnd/8MhoBIqIMHGhR+dwa0UL0jL8IsOCMYa9u6kyhVu1ebiYpuUFL/6H+0eOTmb7It4IEVAtXm6CqOMgqH98VCcXqvC2r7yDMPpcnD3j2lPQvDFDGqwUJrnx1sTVfZYWhHgkpNv5CSUgyz6VQHdB9+depdgnhy/1ubY6BwG0g+/BGbq8OUSJ05KfHrs3QIabUvDJgV3x/kC2QgUzsboBnQ/HzvXyWljUqmVO8LTErxZjR/ji/0ccdqDFka1yvLoL8CkkkkiEcuwMEh6xHE6ejAMideiFFsgVb9jHlbaRUzQdDqEwVPfjZLypLFYnvYUUA1ZtBroBycKLXc3BnfWkYWb/s5PRKZHKHN7uxKvO11lKTnZwkIpKeWEwimNcYiFxjlGNQ0YIVT+HiOMJZloLIl4pnJNrXmdoEZwxE34yoFAQ5BgQwVUATbFc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ipipe_prep() and opipe_prep() look at the pipe without holding the pipe
lock first. They use pipe_is_empty() and pipe_is_full() for that which
read head and tail separately. So the two values can come from
different points in time and add up to a state that the pipe was never
in. Both check again with the pipe locked so that's fine here. But it's
the same problem that commit 3d252160b818 ("fs/pipe: Read
pipe->{head,tail} atomically outside pipe->mutex") fixed for
pipe_readable() and pipe_writable().

Add pipe_is_{empty,full}_lockless() which read head and tail in one go
and use them for these checks.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c               |  4 ++--
 include/linux/pipe_fs_i.h | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 5397ded643a7..23cee9545e28 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1596,7 +1596,7 @@ static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	 * Check the pipe occupancy without the inode lock first. This function
 	 * is speculative anyways, so missing one is ok.
 	 */
-	if (!pipe_is_empty(pipe))
+	if (!pipe_is_empty_lockless(pipe))
 		return 0;
 
 	ret = 0;
@@ -1632,7 +1632,7 @@ static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	 * Check pipe occupancy without the inode lock first. This function
 	 * is speculative anyways, so missing one is ok.
 	 */
-	if (!pipe_is_full(pipe))
+	if (!pipe_is_full_lockless(pipe))
 		return 0;
 
 	ret = 0;
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 95f6236c5c5b..e56d8f264c15 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -213,6 +213,32 @@ static inline bool pipe_is_empty(const struct pipe_inode_info *pipe)
 	return pipe_empty(pipe->head, pipe->tail);
 }
 
+/**
+ * pipe_is_empty_lockless - Check if the pipe is empty without the pipe lock
+ * @pipe: the pipe
+ *
+ * Head and tail are read in one go. The answer may be stale.
+ */
+static inline bool pipe_is_empty_lockless(const struct pipe_inode_info *pipe)
+{
+	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
+
+	return pipe_empty(idx.head, idx.tail);
+}
+
+/**
+ * pipe_is_full_lockless - Check if the pipe is full without the pipe lock
+ * @pipe: the pipe
+ *
+ * See pipe_is_empty_lockless().
+ */
+static inline bool pipe_is_full_lockless(const struct pipe_inode_info *pipe)
+{
+	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
+
+	return pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage));
+}
+
 /**
  * pipe_buf_usage - Return how many pipe buffers are in use
  * @pipe: the pipe

-- 
2.53.0


