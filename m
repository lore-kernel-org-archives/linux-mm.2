Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EC3860A3821
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2Zus6uK
Received: by kanga.kvack.org (Postfix)
	id 8C5EA6B05D3; Fri, 18 Dec 2026 14:19:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84F576B05D5; Fri, 18 Dec 2026 14:19:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 717CA6B05D7; Fri, 18 Dec 2026 14:19:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 417F56B05D3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:30 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 90F88A092C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:29 +0000 (UTC)
X-FDA: 85558067658.18.16AD1D3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id B158E20017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:27 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l2Zus6uK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621567;
	b=uPs1kyzs4sckXw9nUwqKhBcCTLrJ8rWA9VmAEkdMs7yGEPRIkp8zkmxKZRZTK0IS9c/ZZ5
	ewjA+kAG4H9RIxfKK49ju5cZqpW+d7mys4ef4NS0G115SSgebXKsHBHpIUQ7mv1wzBhsFw
	YRB6u//3E9bMrCD38sR5Ia5VpXkvN6w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=stKwTAOwzpZscE0+vDKbzjJDxwffaMs4vciVG4jEbq8=;
	b=stt4pQN9++GVGbP9maNaarqyOrGcfeV6B30no6Cn5HaLCvBkbkG8yvLOVe/6cr4wbzs4bq
	iDIBFTL4FekAnJoTkpeFMy31Sb9t/Xwq/S2E+A0lVYNr0YlPIvkVAMAs/huuapyqgZRaRG
	OO3Tf+mJEM7dmXU7adj7xtofcBnt0dM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l2Zus6uK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B23D4609F;
	Fri, 18 Dec 2026 19:19:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C001F000E8;
	Fri, 18 Dec 2026 19:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621566;
	bh=stKwTAOwzpZscE0+vDKbzjJDxwffaMs4vciVG4jEbq8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=l2Zus6uK6iBXsvZeBhs9xf6CwbNy9r/9alo2uWM1njAhkVwVRokY39NA9YJ8Eyq3p
	 fE4T4YzpY6ZKrmNKOfxeIDG9IJSPspV5Tp4DM6il5a6N6E2joPiUtNwEadUsGkP7gQ
	 8fBxXPinTnHnT/ZJ8TI+m/K6ivKr+uUvRGEGx+MptLOYLHVo1b2/moDnMsr4rOSAc8
	 QJfbOCn7Iacex54Zby9pHz5rYzbQoC5CzpKPCk0wA8mHXiWJkYNsZNn+PK9ure8i7x
	 0WCiOF4SO/m9bhMyqSTmDBLYXMja+SNbx/GsNqNBzVtb7arkMu0DkvV5em7zPZDzL2
	 Cwco3rdeW144w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:01 +0100
Subject: [PATCH RFC 03/83] net/smc: update splice_pending with the socket
 lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-3-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2684; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Nt3+w5wPTF1OmBVQ4kvQ034C+/YlylAFdEPrftJFbx0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYai3FKQcUZLp8DozhuHn7zASuUqNPt9EjCgA
 MwY3ZukEHiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGogAKCRCOsFbVPuyx
 LSJSEADfsdc2il7tM/GogHIkInMElexrwSITPjzvCc5921e5Glw75WLMk25nF+LKIkzt8xWkcvH
 qb0c3rQwwKjUdvs+CboCHlwZIBTPt3SYOgbT0x5CoDVrXFx+EmjWNuIzttDHzxyBiKzI6pvs56H
 tPFX9o9YUCJsoZ9NkGfpsusLxeHCOCTi3JCZj6plnYtwHtyHe2CCPXJHy/pdL/Krpv9NjXj+IOp
 /oUflp+qLLxnhXuXeqsy9dMwUdfUmDqNwPB9RgxnH67BMMY/c55Ji0P2tkH+8fUDf3D9Pff3HOg
 Qza6OzLzCBudQfTK827Ku6fotailkaSp/5JoHpFIzCwUJ0yagk3NisVDekOKFY1key+54fEGqJC
 BmNdtwvd7vj6VDzK1FOu+9cz47HvOK5kMvoi5cYjy0xoTO0bbvtycx7LIybX/YpfacRfqxe7R+A
 6KF2sKKIOgu36mLOo4tCvDuEEGNOjopsppqpngQYmhql5LGxs1nXSnfyD4AFgjNbHaov24wYvnN
 4XAg196Vnpzotw8/UcsX16xPrzvvoeY8n2EpK33tO3QF/OY96eTKBgXmuL1n1qOKn6pESCZKpv7
 ag7bM5Igo8wBmLC/bKjqB0HQ6u3fMB0DcMKc2YeXFAgRVmy53aynCe4H3x+HFOs5/vYX1MYXxaE
 hwaHfKrsVHnXLaQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: rbos1n3idqudt19jjg1brjrtugrijxjd
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B158E20017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797621567-617713
X-HE-Meta: U2FsdGVkX1+hgrl3us04ZXidOCEeJQkCVEZMdVSmM/G8N+w1iZesb1Qa+AkY2COkDocFucZOYcPOAUYiPBTZ4N7Wa404sT+x7yiHcG+CgzuJ85Cf/OWKAfTv6jSgBJKcLhU8oGPdN1QSLGI7Av7iQWtWGmaGPckwODolFkkrJr6lwBNdOzpjwNUxHsrX5NeU1MUvfMkdGvyZWEvJmQ6fdH60vbo4IqOqu91SsXA19YVPBn40AfUnraRqZc4kfokKY7tK5omCrqRZTPkoaEYz37tthI5tw5IQZH63uxXwcnfiIPnorvXoKfAni/W1T4Ovm4LjHLyanleDCJt4C26v+fV6sXQznnKg1pAjoGiGZqCkDSBejl2hGZLXK6wOOJvobgqtSLJOlZ0vlMJxrlulJZ4tze9DIfROHTUI9PoT0GirGIB0ryhAKeTBxzFv9CUaoKEuaVHRZy5s8NyAl1HIZTveFhsTlmztZVHFiK4UjudRTwl5zsyT5HCEoNHDhERqYV2K8bSh1auZ2VChwnx8geKzbX6xd+JzgBG9AUlCIZAtnwIGx/tYPQKzAiQ/r260Xm4R0nghmaUvfGhZPdlzD1pLmSlKGtqLHVybSKfoT/74qNBDgHYg/YOnEL7Usb7I2+CPfChy0P5HXAs9QTBWI9Eg8iHDVR7YMD2g6aky9xJEZ3InVipZTLmWRO7HdZL8fzLupgCYUILUXSN0V7taAyVriTruqT12GgExB3JnroDv5rVu9inaSduBcKCqawaLDbB1E6ORXCQwPUEtVTo/RAWWQUnhwZkdxl0/YgLcJN4D+aNRSwmC6rAJ8BQzzNuTDWumcwXuW+cCoPTuHpA08Xi1G7yEGQbrRBiVdluyK6kgPY/xgheFPkeGDmtEhAFuSWEH2KwNRRihzd0PjJhT3m0SDQ4ZAMnf+T00EIUTm/hJdF8FkiWuiTu58AJb/5KWSWCXaghBUyHPO3Jkjlk
 nz/zUP3t
 mzA4qOW7uTyM7VbA6P/cJhhp22nOMD1zhePSugknmlqKd90cbr8G59PZCJW9zG8KjJt0IHr+F66ERVOym41iVNxuZ8dnxFsyHYWmexkQRsgJvbno3uHZspN/0MrUVzK4H5uAvQgeV34IaKUxFCf1fEAidP+2io4FEKT3NPJQEq8zOfz4VKi8eC+ScafgjOORy1+66aAXkzIOITgZ0sCQodMZF/yDlYV2VgW96/zVIIZz/MXgD4SYCH++0/pMaz/Hsn7d39eWYd4lnMoPbzJlEPSK2x43hG0PMvmXOoveMkSa0UYXK1j+qpfeNXdG7XaadcuzDRaYpNmf8YOkpAT2cTACeqA2Q4Oslta4ZLFScEKBniJtLZTD9E0QYxm52CgMyn7QS8+7G6gCBNUjLcYidmznzSoUBbvbLoVw+Vc5t7Z9dIlgppa9SRoK+C2cLbcWO8/jSxBGrH1AKW1C/jhIbyTnrbQONCJDj5QQUwhb+6BMg6bxiWxaZ1GbdwcaH+CqKxHzrB9lkR717SB4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

smc_rx_recvmsg() finds the place where the next splice() from the socket
starts by adding conn->splice_pending to the consumer cursor. Both are
read with the socket lock held. splice_pending counts the bytes that
were spliced into a pipe and that the pipe hasn't released yet and the
cursor only moves when it does.

In smc_rx_pipe_buf_release() we move the cursor with the socket lock
held but we only subtract from splice_pending after we've dropped the
lock. A splice() that gets the socket lock in between counts the
released bytes twice. It starts that many bytes too far into the receive
buffer and puts the wrong data into the pipe.

So subtract from splice_pending before we drop the socket lock. A recv()
that waits for the pipe is still woken after that.

Note that this can only be triggered with a second pipe. A buffer is
released with its pipe locked and a splice() into that pipe holds the
same lock. So only a task that splices from the socket into another pipe
gets the socket lock in between.

The selftests for splice() from a socket that are added in a later patch
have a case for this. One task splices 4 MiB from the socket into two
pipes in turn while another one reads them. Without this patch the
reader gets wrong data in 6 of 100 runs and in 24 of 24 with a sleep
after the socket lock is dropped. With this patch it gets the data that
was sent in 100 runs. This was tested over the SMC loopback device with
KASAN and lockdep. SMC-R wasn't tested.

Fixes: 9014db202cb7 ("smc: add support for splice()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_rx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 63c178c10bf1..4fc91a42f973 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -118,6 +118,7 @@ static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
 	struct smc_connection *conn = &priv->smc->conn;
 	struct smc_sock *smc = priv->smc;
 	struct sock *sk = &smc->sk;
+	bool wake;
 
 	lock_sock(sk);
 	if (conn->freed) {
@@ -125,8 +126,14 @@ static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
 		goto out;
 	}
 	smc_rx_update_cons(smc, priv->len);
+	/*
+	 * smc_rx_recvmsg() adds splice_pending to the cursor to find where the
+	 * next splice starts so the two have to change under the same lock
+	 * hold.
+	 */
+	wake = atomic_sub_and_test(priv->len, &conn->splice_pending);
 	release_sock(sk);
-	if (atomic_sub_and_test(priv->len, &conn->splice_pending))
+	if (wake)
 		smc_rx_wake_up(sk);
 out:
 	kfree(priv);

-- 
2.53.0


