Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 540FC606A338
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lj94qjI/
Received: by kanga.kvack.org (Postfix)
	id CE9346B065D; Fri, 18 Dec 2026 14:21:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C74B56B065F; Fri, 18 Dec 2026 14:21:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC5E56B0660; Fri, 18 Dec 2026 14:21:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 84BFC6B065D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:24 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 151CBA0955
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:24 +0000 (UTC)
X-FDA: 85558072488.22.C584CD7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4943AC000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Lj94qjI/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621682;
	b=BFKKA9gMX4hL875c/8OhcsVE3imnKQMNOIX2DHyBkPK1tkI0tlQpUxK4kQWYn64bIQrx2J
	oeZuQ/IVgg8gv59zrnSoXXCBXBaWcvm6Wm5FkdBtzfHGIhMUXiCggMa7+SMc6ie72zXySq
	4uJyFWJ1WWzro1WeaIZQhUH4PSg3pIM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fivIcGilDb9Oj1d+CUgPSWYQlGn1crsrYU3cEvotnEk=;
	b=xc0oEA5k9iFf6CTkD6Rn34xti7kjVSBU8WTRnLG+WMtiZN9ZG1WG1xkPnCw4J9id284ajx
	zbx5xFzqndS2p2o6yaa8X/w4CySCIQpQRvThFH1YEtwSzxdNZ50QoMkL5uZxUIoLsAcJ51
	7sxyVxwHbYlby6Oh/9c9IEsYSpfPmWM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Lj94qjI/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 97689402AA;
	Fri, 18 Dec 2026 19:21:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E09C1F000DB;
	Fri, 18 Dec 2026 19:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621681;
	bh=fivIcGilDb9Oj1d+CUgPSWYQlGn1crsrYU3cEvotnEk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lj94qjI/exEp2h1XqiHbk+jB6uZjitoeCALLY0Qgz1EnaIamBzAFLzcIgOC/RwN/B
	 xCXY4BqsV+v6PhjCtIRZ/mTMk/wuICkmiYRKh2qpUBHeLtCWq+CHEB2EEhDg5aak+r
	 QosfF5+lg6yl1jTeGfwgePoMqxRkGafsamqLJ3RxMeAPj7vEq+yGlBelfshXF7bn7x
	 jzP+hlXSHCN0mQ825i+rKFDjX2/q8RGHpEM7xoC9NxtG7toeEX2HA+YBTFyDX1HpzE
	 S33I3YwhQaqXgiZSUVJOSzNUd5nuFKTBO2b0zB6fp2xNB/tRE4pONQxe21vwZnrne2
	 qbwchpS9lN7YA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:25 +0100
Subject: [PATCH RFC 27/83] pipe: keep head and tail when the ring is
 resized
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-27-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2025; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xBAb77Mhi2/8tVjKE5FsrW/cVqBuBxf2FjuCI379uoE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbJcGt/6gbhErlDLcQ8Wnb/8kPYjBwkinMbV
 oRMXou4EU+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGyQAKCRCOsFbVPuyx
 Lc4eEADZwrliJkZ4WYEDPkhHVwtKE3WAa2xjd6GPXrhH2COs59fniVEfF/XqaSPaJVPlNNil3g1
 hcYcBZmn5jvtUUROyRupJqrGUYKZDo2pYwC2ca5dCKmYOOPtRl0FukgGP4F4Es3l2Cod3FtBrLa
 SMAHhsVazv6aMg+2p/hqiEtk6t/BsZDlLR/GURmaGqh5EGTdg+f01YJf7hByyLtM0p3lWoArGhw
 b0giKRYRlXMKV5jc4lS7E1ULchUBeZx8V5FxqSz6ZX/1POlID9fLKBRGWG+LHPG48kRXlFcCUyQ
 +Zv6NmGjZA8btMyufDxaf43KbenmrDkOPSr26oGwaTgEEvpn6eAnGGtcmIpIa90b1sJ+DOAh0sN
 OdOXDtErGtvobnHJmRUr1pka96JmtfflpBd22jg5QskwkReXhJ9JOqG658lwErwqtXDIKRs32x1
 ObGUnqtHKOuD0tTvBl0KdP4m98WrM23dOQ1OyLnLgvLZsqxvUQNfoZIVXgqt+p674QaxeblJjRb
 J4DXMd9nzwIw6hw5RZqaIH6hzJ4YmayPE3mhn0lLXPTUVndLhBv70EO3WqTZ7z2eldh/xQjOdkk
 VyqUsUdieHNeNNbP+yXsOG/kAOl8c1I6WTI0QCIcpvjBVQoPtlZPFgz260xpf/pDRoAZ8QxDyBN
 ZxwQYW/0h3pUWFA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 4943AC000B
X-Stat-Signature: pkdzmju1y6hiasx1kejfm6w8yy1u1fpx
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797621682-726214
X-HE-Meta: U2FsdGVkX19RBQq8rCRYhlEv3VTTZx4iTLvuYF2rwucsE6hvANeu9yuGwHcthXJsKQByuSjyZfSPo3Bce4xTB0BSgojrTEwM88FDn/ZDsI3my9WUVQaTCQj9WH4ZlTdkaTTV4aunfHCmeZCKW4EjIvoXCckyGfQ8uXi1sPDv/+oPAxmPlcidm1wuHIomm+Stng8e8yfOibtFl7ggNLQgG2ocP3pxp2VcAlq2pyfcAH2MRzLP4stIvyf8KKSliusIOyKjDeElnk42BvskGaQ8xHlReAAAfy34eFG4yJvRN6PK2AKWHaka/KdX/B6wNDzcG5SoPzKDM7iuBwg01/QBdhfHQq9prw48/V4RyqQgcc2pokVO2wWFYqZ7aauWlJBDA42S2y3hcqbqdhmfLAnP4kldOy7xwyIIW02jP4CR/PslMjohOKX5aVThfb5niCofIGZ1SMIFZaHwrHhtPYR5xg8g03H/vGeUn7oKNVguatC2cvlTwEUw2Hs8MeLAYxUMJwYweczfvyHWUeTgsXvkdFo7yFK92yRqflS7Bo1KJcqxkx5Pz3L9WRim/LOn3G1o3EY7s8Nf/mVzzmdNAyfceo9PKY/iMHAQe4b7VoU0bDu5gTWDXqZNpa/5EC6E0l6KxlUFZmycJoz5OJsExTaOCLBZ+HiDSGuHnO3yJm4xQjNXxzRCmY9WHES9yC32cmTXWNq8HulBxIOJQoC5U6NWpvSJPX+AfAutVTlDjFNrxZmdsi3EXlRhW+95Y5Qv9Gi0Y6wveHNZxs+uPs33DAu8Kyw0j4JGoukNBdyZETokn4djgconmJyzRj1nJqvi5rMVF62ROOCmQEmkXqeSpcHGBjB0TAzbvWKoOwFBZn9mRvQPwC/BCNzB9B1qi7bwfw8LTAHY4spa0rKWvxbgGTkn6gegMaoV4qKXoqptDGD9iAPgugBXaZywDqdh2LW4VbUMTgO+w7K6AIola/xZPvk
 ff7uTn7r
 OR6yfbEuaPA10EiIteHp+vjYqpgfjYi78wSbiDyWXl6ZNx/8p5delrqRowJNyznT+Fqt5qYfp+6HyMmnSQvdBMHiO8PDR+bypwWaBXGWVNrTh47i7CFqkxbrzqUs5OzrxjctI9JV9DLM9Zvb6pEu/Zdb+qv/eWeVeIW3ZjbLhMKupe9GuCHrn5rkW7rkAxKyM77gdxDCjJ1jmSS5Gkn+lgpaUxKheVx/ZJz+Z9NzmYwTUvwiQZAD6F5VBbqt5TlkqjpkR16bekVMNvkzsMzKCPql6HBBinvtaMB23FyBJ6ekvn9WHrVQMO4XEawPWY2uSJILMVY7KWRR90fZYidjnaUuxNemePlk4/7UgmjIyf9XwO0MtYCpoZ4W8HeEK1jSotM0A6zfzV3Wu7jQBnv9Sz+5mDKkdJ9MMd/bQtA8cBsoO3HbD/wBOUc4hGXGoGbDbbhawwIU8uzlCtg8EBOb+zj6MuW203K6KcIJNce0bITUtm7jATqj2jNKbdA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pipe_resize_ring() copies the buffers to the start of the new ring and
sets the tail to zero and the head to the number of buffers. So the
index of a buffer changes when the ring is resized.

Instead, give each buffer the slot that its index has in the new ring
and leave head and tail alone. They only count up now. So an index that
a task remembers while the pipe isn't locked still means the same place
in the pipe after a resize. This will allow a consumer that drops the
pipe lock to remember where the pipe ended when it started to take
buffers out of it.

Nothing changes for userspace.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 27 +++------------------------
 1 file changed, 3 insertions(+), 24 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index f6b5a4f820e3..9ca7fc233484 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1412,36 +1412,15 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 		return -EBUSY;
 	}
 
-	/*
-	 * The pipe array wraps around, so just start the new one at zero
-	 * and adjust the indices.
-	 */
-	if (n > 0) {
-		unsigned int h = head & mask;
-		unsigned int t = tail & mask;
-		if (h > t) {
-			memcpy(bufs, pipe->bufs + t,
-			       n * sizeof(struct pipe_buffer));
-		} else {
-			unsigned int tsize = pipe->ring_size - t;
-			if (h > 0)
-				memcpy(bufs + tsize, pipe->bufs,
-				       h * sizeof(struct pipe_buffer));
-			memcpy(bufs, pipe->bufs + t,
-			       tsize * sizeof(struct pipe_buffer));
-		}
-	}
-
-	head = n;
-	tail = 0;
+	/* Every buffer keeps its index so head and tail stay as they are. */
+	for (; n; n--, tail++)
+		bufs[tail & (nr_slots - 1)] = pipe->bufs[tail & mask];
 
 	kfree(pipe->bufs);
 	pipe->bufs = bufs;
 	pipe->ring_size = nr_slots;
 	if (pipe->max_usage > nr_slots)
 		pipe->max_usage = nr_slots;
-	pipe->tail = tail;
-	pipe->head = head;
 
 	if (!pipe_has_watch_queue(pipe)) {
 		pipe->max_usage = nr_slots;

-- 
2.53.0


