Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C61EE60A6F73
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWWaqjOG
Received: by kanga.kvack.org (Postfix)
	id 51E386B05E6; Fri, 18 Dec 2026 14:20:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 459196B05E7; Fri, 18 Dec 2026 14:20:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FADD6B05EA; Fri, 18 Dec 2026 14:20:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E90CA6B05E6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 359A31A097A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:08 +0000 (UTC)
X-FDA: 85558069296.18.091A8E9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7167240016
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:06 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KWWaqjOG;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621606;
	b=ZsjpmKlgh1nkOzIrA6II9VvKJfgMk8mrHUPhb+HJltHglbbNOcQFrO75eok74Fa5L1ittp
	Zl6FT4Ba0hcXVSwZR2WMWNv2oyH7oQIZQcEeePVXTFnuIV6XklyZHUonpYcbqynhJ8ggs7
	WkKXfzMuSs45jGzWYN9aiiFIqxJR7/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621606;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z7D/kBs5obctzmXpYbykLFAc+4a0HFCwyQJVE2tD1xA=;
	b=bHGrTEVZbHV4xpoSWrwG4h7qxTG40gHZTjIv9KBTMP+ZZaCq4quHrE6Wjv/qQsGQDbGkWl
	NYdGOrCNiQ67QI91stfTXJ3TKZQy+PaWmbgdm1HdZHvBN0S4dIXXDoNwlPdq8BzCZEu0pT
	1CXkeomD15Th0rDNcJ4meMA22iclCkU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KWWaqjOG;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1216B62E1B;
	Fri, 18 Dec 2026 19:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A01B1F000D9;
	Fri, 18 Dec 2026 19:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621605;
	bh=Z7D/kBs5obctzmXpYbykLFAc+4a0HFCwyQJVE2tD1xA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KWWaqjOG+a/2I6FebSK6FWQMdS9B/KOb94FQDTudTCmOysF+Y76stw66I3uHmrfxP
	 NoRySRFcUaEEdBJwNX7aZnxHY9OA/xS8bljTdHBd71bpQffiYWVAyvPWdjGuIFIIjQ
	 QZMTBiKvRqu1BKLyr4bMQd5dcyyaO0LDQJm042vr88b7S/qdNqksdck10DUeeL5gJr
	 /T00Zp8QZysoV22DN3GDvkQBWsTY+fZW+lOSLRGNofOgprcUFVoGWxz4vBWswtuvt4
	 Xqsfj12+aKUX6PdJ3A/e5600jT3Dky1LIkLRJSusaO2jS2oO9Oq4MjGgM/jLf9evpt
	 RvaAByQkkp/aA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:09 +0100
Subject: [PATCH RFC 11/83] splice: use splice_from_pipe_next() in
 splice_to_socket()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-11-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3442; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5f48E+qz3LViV5HBObBq8MlmcACAnyu5A7+svQXcczM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYavpVcpFJoV6BN8x8HgMNE9lhQj+z9odePM8
 OrzYy4uE2GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGrwAKCRCOsFbVPuyx
 LX7eD/0czWD28H6zAarUIjPoCrEOPSpXRSTkhfC6WzuR0pTGrdd9lTuL+/lFw0n1hM6vJ361p22
 vIxzyjNb1jLJMbqXekaOtYau47EWGfgVQaSBY/eGEGxo+R1Fw9Pe2KzH40vO2RECWyE9SbogoE9
 YpGttk/jL/TuTqIfnBkPd3B8rl0u4edVUgIZBYp84X9WbFJRxFHl67lxmlcUuh035CC5BsGD0ad
 Di2QTfXjuN6vhFbtyPhojsx7rVfGe0IAUJnQ0LFVWvfH+aRrBLafwHo7+wqaK7KnCsPCVu+StTZ
 l7Y5lwWie6kEqcFxYGUaAyBWyZT6Il2JyGCP8S8Yq3J8DnT7HjKSgoGs0aQ8l9McbLxIngcm17p
 NC2RNFZTCiQPFiUta3wnfpE3W84ILGHDZGmUkeGyCLpMONKV6MDXP3Vq2k2JKrVLkbqvQPmVq3x
 CuesQqnyjM0/yTyrYZh18WQJPXogFVWqECNMWQvsLFLDFKrnLqScv9QTw+XrJo35myd5xY7d4OP
 lgfmXbO2CmStVSEZJvh+cNvobWufhe7nHEfewnDwubWSHg0UJkbz0uuJQK0UloLw6E6zfmJUniP
 MmKj75FvA/kSJNJ2uHOHlhG16YNA26IZPmJHV7Y2E+f95fhWervb/ZQQyzRcqHNNY3YoqnAarXj
 Ih0GAjNnRB8UJnw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7167240016
X-Rspam-User:
X-Stat-Signature: jz45ftm3aesz3wbziginzoxuc6wmd6jo
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621606-176723
X-HE-Meta: U2FsdGVkX19wErFTM9czqtthyJOdgvANQqufL/6hGbCOzDp6gbpwCOJlCu+Fjfw9gOYFcZl7kDRirkWsKaQNMiJOx8OiFfYUVhP/Ln2PWzgS5eo6WZ4pyPuFZoizX8CUQHrThxELP9de2riGag9wG2sUzRK1G+mzw2uUbX44JOafUAV0bnSAk5xpKFpEGDcbqyYzVVU6xWIwK36x0N89+3FewrIqr4EUvZOndjNxj7tAKDtlG2asR6yZ6Bz/VvoZpH6ZCbBXbPNxsXlMGG/QO77QdpcyPXUoZqykqL01HlVhYqxjjba4iPFezeCYpeLdwQ0zuBGgvhSJkjDDO4+Y7CgLOE09KeCAeoti8+h04+cQhV5oh0MsmOuVkLE6lcTOjucJifUg4FQ1kpT6xR1PnwmVDe0PjHkH2lxTnnZ3+vMXkWJetLic+a0wBntyp6Ig08tcJpEgkHtL3SSRDCdxcJqpODNk1KpZ7jE6k/blbBoKKUJ6HkkIvfsPUCVUl2ilFrj7b61UT0YEgHf5eUtuw7mHQTi5KnfbLntMFzppnKWm75OzT3ZgeaCeWkoF0vGoZsV0cs1cB7MfHTEBaj9aK0IdNXYBOqGpw7nZVfo8ds9VIABpkCUbmo8nsv1S7uJe7K8GdE7cd07pXZMwRlGgMitSPDWGzh1z9lCzvbpRN7Ok0OSmaHiSQkzQcqy7dz7+akj9H+fSND2aNhGmvvL2Ebl/JnOc79Hvl+KCk95Kvm87Gz7vXtphRdEfs5D26C4OaHKf1P2a8yMif1jOM5IAE3iJb67Ryvk18IurUboeVtawKtUxnAfYmOJpnPrtgZDEyCaUpg7NKR7REIMlIqA1pEdaKkwzAItGm2QETp5M08Ung2wiKrF1/KKwdqFJKbPggwARedLtgfwQmpAfPqsDaDq6D3G1Zj8h0UlCH1RaOZx+bD5ju4JAbd5cDQSBNboWXcjnPLHf6ixxapyqRCl
 DMcFjDO+
 NhYOIWYp1lJZe9Tl3ScCjabfnpjOmD/8ovBgyiE/Om9aKsJYkLAtuVdRFFwU9lG11Fxq0TGRxOwU+kb9gI5V0WhkCKE7ldoC4Zz71gKAQPYbY/ov6sTBfNS/EK/x1dBDmZYRnQmNdJwNemNkwPXtCsg/mBiPKlLoWg9UI8jIWcjWW7bhUAeUNzs4n7gRVAfCDfF5RqMAiAIdFP37SyBay/6mejZqUH2vJY5SveL+7fBP0kSoNP9nGO2SvMe4BQ2yXrMWM+w8uvodZMjcnbzl3sQCU5figqVnvhnpFy++PucmPbb7OUFfYt3VfQgLusaZ92MStoHndPkm5SRjeFBarnLMZdgElMYGRNFHyecb+/bVRRrat7LRWlWtE6pW1H1xHwP1wbM/cWeLfFFRY+Iu2NJKHwWV+knYwYwhRzfCK9HbbP9Cz+j7w+uKF4lBK4gd6J/VGMJokVd9lkn48XrHELpSV6S72jcUGDJQuh/NphK7p7pmlxOk+8QNjSe+jNUD8MPskqSLjM9T456/qfPZRTeObLHLHhgZlBrwcbw2uKmVEcuE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

splice_to_socket() has its own copy of the loop that waits for data in
the pipe. Both check the same things in the same order: a signal,
whether the pipe still has writers, whether something was spliced
already, SPLICE_F_NONBLOCK and whether the writers need to be woken. So
let splice_to_socket() call splice_from_pipe_next() and keep its state
in a struct splice_desc like iter_file_splice_write() does. Later
patches change how a splice waits for data and where it ends. This way
we only have to do that in one place.

Note that splice_from_pipe_next() releases a buffer at the tail that has
no data in it while splice_to_socket() skipped it. Nothing puts such a
buffer into a pipe anymore. If a pipe held nothing else
splice_to_socket() returned -ERESTARTSYS without a signal pending.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 57 +++++++++++++++------------------------------------------
 1 file changed, 15 insertions(+), 42 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 23cee9545e28..fd21231193f1 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -722,51 +722,26 @@ EXPORT_SYMBOL(iter_file_splice_write);
 ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 			 loff_t *ppos, size_t len, unsigned int flags)
 {
+	struct splice_desc sd = {
+		.total_len = len,
+		.flags = flags,
+	};
 	struct socket *sock = sock_from_file(out);
 	struct bio_vec bvec[16];
 	struct msghdr msg = {};
 	ssize_t ret = 0;
-	size_t spliced = 0;
-	bool need_wakeup = false;
 
 	pipe_lock(pipe);
 
-	while (len > 0) {
+	splice_from_pipe_begin(&sd);
+	while (sd.total_len) {
 		unsigned int head, tail, bc = 0;
-		size_t remain = len;
+		size_t remain = sd.total_len;
 
-		/*
-		 * Check for signal early to make process killable when there
-		 * are always buffers available
-		 */
-		ret = -ERESTARTSYS;
-		if (signal_pending(current))
+		ret = splice_from_pipe_next(pipe, &sd);
+		if (ret <= 0)
 			break;
 
-		while (pipe_is_empty(pipe)) {
-			ret = 0;
-			if (!pipe->writers)
-				goto out;
-
-			if (spliced)
-				goto out;
-
-			ret = -EAGAIN;
-			if (flags & SPLICE_F_NONBLOCK)
-				goto out;
-
-			ret = -ERESTARTSYS;
-			if (signal_pending(current))
-				goto out;
-
-			if (need_wakeup) {
-				wakeup_pipe_writers(pipe);
-				need_wakeup = false;
-			}
-
-			pipe_wait_readable(pipe);
-		}
-
 		head = pipe->head;
 		tail = pipe->tail;
 
@@ -807,13 +782,13 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 			msg.msg_flags |= MSG_DONTWAIT;
 
 		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec, bc,
-			      len - remain);
+			      sd.total_len - remain);
 		ret = sock_sendmsg(sock, &msg);
 		if (ret <= 0)
 			break;
 
-		spliced += ret;
-		len -= ret;
+		sd.num_spliced += ret;
+		sd.total_len -= ret;
 		tail = pipe->tail;
 		while (ret > 0) {
 			struct pipe_buffer *buf = pipe_buf(pipe, tail);
@@ -832,15 +807,13 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 		if (tail != pipe->tail) {
 			pipe->tail = tail;
 			if (pipe->files)
-				need_wakeup = true;
+				sd.need_wakeup = true;
 		}
 	}
 
-out:
 	pipe_unlock(pipe);
-	if (need_wakeup)
-		wakeup_pipe_writers(pipe);
-	return spliced ?: ret;
+	splice_from_pipe_end(pipe, &sd);
+	return sd.num_spliced ?: ret;
 }
 #endif
 

-- 
2.53.0


