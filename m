Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DB1860A260C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkJ71Ql+
Received: by kanga.kvack.org (Postfix)
	id D812B6B05BE; Fri, 18 Dec 2026 14:19:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D31B96B05BF; Fri, 18 Dec 2026 14:19:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF9736B05CA; Fri, 18 Dec 2026 14:19:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 341CF6B05BE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:19 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 813F6A86DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:18 +0000 (UTC)
X-FDA: 85558067196.21.CC81206
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id B13EBC000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:16 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VkJ71Ql+;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621556;
	b=BPXBK7FSOYIL5MiXDCgrPs2WvOq96sqRWpwC10J+RyB19ONlznHL9devXwOSefvjLJLKUq
	gxJAftW48MFlqQtKanroOm4gGgscuckJuC4FP8zJ+nMkCu8KSat49QE6BLA+4vPmLRYYC4
	ge2H9IXaBoX4kChyjc+Hbm4eOJmQY40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621556;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C+asZEmRnlyQp2kV6n2aoxAKAyzIPPEtEF1ZkInvj0M=;
	b=KHvGcIFKgILaIXlLAbNVuKY2tmEV+gUyEIko5IThzUrBiv2l8VusNJlsF1eTOq+EY/RWsH
	CzDrKRyi7ElHQKMvxKlBEezjEqIQo//GuQZM4myQlbzbu22REyygX0OGtm8/1kPPCISswi
	lqI02OPjbyEyyX0k5TO3CS4OuKETJMs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VkJ71Ql+;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46E8262E1B;
	Fri, 18 Dec 2026 19:19:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC8C1F000DA;
	Fri, 18 Dec 2026 19:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621556;
	bh=C+asZEmRnlyQp2kV6n2aoxAKAyzIPPEtEF1ZkInvj0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VkJ71Ql+e+wP2GsVBSrd6inv5mMgaOMXBvLTGWUM4GurJzTzSdtxyVRR/1PZ4vS4W
	 S9Vz0+zU4y1GrbxF7hSgFjQPoJC2QBOnIuSzPXUknIgkcwSA+ybBP4zdbZVXHh38w3
	 sG+JQ2ApBxlDKsXUMZ2612IIvpXRUZ/7/jJIAzYd09in7DtKc8EwpP3m49TfKNioUg
	 921tQpg6xPeOXP00jDq2oKgtSQoL6CI7QKCipMxHaOADlsno0WrbwVLm9VuDjt4Lpz
	 vvaJHRT/GnylHkprn4h/Y3JNrSehTUV14r/A0r4GAtv63dPEnscmbWJScaD5xVslZk
	 fOWpiwzOGGJEw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:15:59 +0100
Subject: [PATCH RFC 01/83] net/smc: don't look at the buffers of a
 connection that was freed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5229; i=brauner@kernel.org;
 h=from:subject:message-id; bh=matwArYUoB+rxUphU6ZuQd6Fk7X+kRKC4MV6jwtXsyo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaf1JERmveBfkyZvEFgamSWQ4vYvkzfOcaHd
 yE2t83THhCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGnwAKCRCOsFbVPuyx
 LcuZD/4nuNhB+/KjVHrwH/aydZW376Pfrs5US7x0tvXr69PRTSvqv/5Ybw18tAeFzOF5h3HY7Ep
 QoK64gLpDkO25SjR9uH+TlGJmG71XBkyVt515te0MiUfHGWP3uyj5yGLDd8A4Is3Cp50X0AeK8a
 8xfBdZaNmf4Sf+LYqHLsWl09/fVS15RhDJYfzqpl1J/dkttKCwWvSVewiD7dv+W6g1FhCADeStb
 8gjiRVmqLOkfzF0PZEz6MMHpomu3GQCPg71Aop+RJsW4ER67jxX5x8G9ilqd//jugMSykP4z4ko
 /3Sex+TWcYd2C1GKhQby2mFM40POIie6bM8ZOz6Dh6Ln1R0YDEscmmU3JlzT68iyp8EVzjOzGAL
 a3DcJHiA3dcCRftAoZizdrN/Y6VmDyqAhJHvJNNFkye+hHCIPG42QCId/EUfEUQSPyfnN0WO0pC
 UuOk0Lbvng+DV1gXepK/KxpmL4y9fFLkw0TLTdGGGniZH2Z4BrKMiTv+eDNICQNV2+8W+ggYGlQ
 40/MBFyCMRdSCHAIY3tTWSksQF90brOXVvS0IIQzb2G16WgZy0szpqbWAOqIdAsOtllnZZuyHW0
 l/yk8uQ3IVjWmViXdV7hCo+SUZB00q3K5DMivPIToxRouig7DRBMrRZI+ln8jBzCi/2ja3ZUvtv
 4FwgAwqmvS/814A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B13EBC000C
X-Rspam-User:
X-Stat-Signature: bktxbzufy64ikuknypfhc1ix96iwpctc
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621556-538208
X-HE-Meta: U2FsdGVkX1+243PpI+pfKgpryUiJba/20i7ls6ARNGrkautk6kDYkpZjxXRcLnN+lUtIwbcQCQ0ommrpOcpqVQ8bsV3xOKIkQ/dlxHZSR5AXf/y1QoU1Unw+iIuk145E5nZwn9RRel1Tr3IVfFZAPfHVPKr+CN8v7EX4BfIPHShUZVvwlCXeLbq/GSvsTT0qLWD2OS4pLiQRmYiUEuYR8l0/atNHvPhx8dMANyQrdHhSKsARHsRH3WxNnjIQmd2YQ4RvlXTqrlYVY7Y0UHP8R7FabwqgI6FZ6caqdRvnxtkpL8lMljnhQYX20OHHqk2OgsJbWnhA41xhHpqtPVfW9vDS2k6Y3lb1tFJF5qg1rZnObaPsp2pQ1OmE8U1znr6ZhnJ5rUNyEcrq1u5Kj7w7quHVtHayieVf63rNWESQ+DM3yX1UgjUhG+dkW0SNAY03+LRwZM97nvD+laCu/G1ZNGujgyFS/IJquNPRGR30Wgea+4EG+uMWqzrR2ji5F8E+U1VKrOPDAA1Wz9D7nTWfwX7h4v81Q3BhBjN2XpnYomfhGA548v7UhbOuHioOtefnkKkata1JlN6934rVZKp/TVfb3ddAVkN33isu+xMCaUGv5TIvs/l6Pzygh7pLWGRo2wob47LNmFB3ODYBUE7dGQf1VZ4HpvffkEYyVfKSdr1ZnmRhZKq64XKbXC5rY8sRd2EnRzjU1hrH2uEa1LWWu3RtrdHT4EsPiqT0xzaGbImjLvdv5W0aVjvkbxQbfXJskYXPc6GIFSND00dK3kMl469iSkLwo53bEC+yHKWFFc2eC3QGYgPsx1EBW9T0joZTW9h1XyfQzVGWHybb1f+ZKjt6e1VTzTNaxas1yBO6LUz/Z6p9UziS3Y83ZOy/kdbzrXTFs7Itpv+O3N68V9/rc8Oda4O/jIPYZbKZMSnciyq9mV9GZ7DP3HTfHy2XkMWgBPYup7XzIE0Uz1ehNNu
 BTK9Z3OF
 5Hbi0SxyVaydpO8f/WTnz5Meqkvfe6Lm6qPFwEcFV9DDT2ZtAe+J+jgWYdi4wHCuWt+no45/xzMPpw2apJkbRM8BrbwSk1d0RZxDNxCuvLDwaTJ/BrHYMPABBYfXx0TBW9O/4cYPGKxC9mVW9mt1NDPy5iTkrPKCpFHajIs6Z3nbuxxbKywsgyNXKOx6a7iIADAJju9RiJp8RufGpx7zp54+hAmaO2+GxtnKsAsXRMdB0lW6nBnXBVI1kjXXxkuyLEKAyDtY4KnMLiQ4q9TOIOLEcUL1VtcmJ1RLl0pzv1+Fw39BtRc1ftk50iMiGBXiYCdRH0G2iU3xxrYMy0aauJMWoIKNX3O1Qj3IswGFf/IlTjpQAodhgZfLUe47E3crl6i5qem2YqSjt1fbnM6zHbvhRjtEewLU0eait6TcJ8Jc3+tZBu6hqOtZtvezJ25seuf0hAbu7U5OOOnNDjcoiG7Wj2D/wb5020PiuVh7gCpTl+rxbYoWm2s+MRw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

smc_conn_free() gives the buffers of a connection back to the link group
or frees them if their registration failed. It is called with the socket
lock held. Two readers of conn->rmb_desc don't take the socket lock:

- smc_cdc_msg_recv() processes a CDC message of the peer with only the
  spinlock of the socket held. This doesn't protect against a task that
  holds the socket lock. If a CDC message for the connection comes in
  while it is freed smc_cdc_msg_recv_action() still reads the length of
  the receive buffer and the urgent byte through conn->rmb_desc.
- __smc_diag_dump() walks the sockets with the lock of the hash table
  held and reads the sizes of both buffers and the token of the receive
  buffer for a netlink dump.

Both can end up with a descriptor that was freed or with a buffer that
already belongs to the next connection.

Set conn->freed with the spinlock of the socket held before any buffer
is given back and let both readers check it under that spinlock. A
reader that got the spinlock first is done before smc_conn_free() goes
on and any later one doesn't look at the buffers anymore. We can't
sleep with the lock of the hash table held so the dump couldn't take the
socket lock anyway.

We don't need more than that for the tasklet of SMC-D. smc_conn_free()
prevents the device from scheduling it and waits for it with
tasklet_kill() before it gives the buffers back.

I noticed this while looking at what happens to a receive buffer when
its connection is freed. I don't have a reproducer for it as it takes a
message of the peer or a dump in a window of a few instructions.

Fixes: 69cb7dc0218b ("net/smc: add common buffer size in send and receive buffer descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_cdc.c  |  4 +++-
 net/smc/smc_core.c |  8 ++++++++
 net/smc/smc_diag.c | 18 ++++++++++++++----
 3 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..9f9bd51fdea2 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,9 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	/* the buffers of a freed connection may be gone or in use again */
+	if (!smc->conn.freed)
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..ce2d96d7bdef 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1276,6 +1276,7 @@ static void smc_buf_unuse(struct smc_connection *conn,
 /* remove a finished connection from its link group */
 void smc_conn_free(struct smc_connection *conn)
 {
+	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 	struct smc_link_group *lgr = conn->lgr;
 
 	if (!lgr || conn->freed)
@@ -1284,7 +1285,14 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
+	/*
+	 * smc_cdc_msg_recv() processes a CDC message under this lock. A message
+	 * that came first is done now and any later one is ignored so nothing
+	 * looks at the buffers when they are given back below.
+	 */
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 1;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
index 15485a08d9a0..8203cde0dba1 100644
--- a/net/smc/smc_diag.c
+++ b/net/smc/smc_diag.c
@@ -112,9 +112,6 @@ static int __smc_diag_dump(struct sock *sk, struct sk_buff *skb,
 		struct smc_connection *conn = &smc->conn;
 		struct smc_diag_conninfo cinfo = {
 			.token = conn->alert_token_local,
-			.sndbuf_size = conn->sndbuf_desc ?
-				conn->sndbuf_desc->len : 0,
-			.rmbe_size = conn->rmb_desc ? conn->rmb_desc->len : 0,
 			.peer_rmbe_size = conn->peer_rmbe_size,
 
 			.rx_prod.wrap = conn->local_rx_ctrl.prod.wrap,
@@ -143,6 +140,16 @@ static int __smc_diag_dump(struct sock *sk, struct sk_buff *skb,
 			.tx_fin.count = conn->tx_curs_fin.count,
 		};
 
+		/* smc_conn_free() gives the buffers back or frees them */
+		spin_lock_bh(&sk->sk_lock.slock);
+		if (!conn->freed) {
+			if (conn->sndbuf_desc)
+				cinfo.sndbuf_size = conn->sndbuf_desc->len;
+			if (conn->rmb_desc)
+				cinfo.rmbe_size = conn->rmb_desc->len;
+		}
+		spin_unlock_bh(&sk->sk_lock.slock);
+
 		if (nla_put(skb, SMC_DIAG_CONNINFO, sizeof(cinfo), &cinfo) < 0)
 			goto errout;
 	}
@@ -181,7 +188,10 @@ static int __smc_diag_dump(struct sock *sk, struct sk_buff *skb,
 		copy_to_smcdgid(&smcd_gid, &smcd->dibs->gid);
 		dinfo.my_gid = smcd_gid.gid;
 		dinfo.my_gid_ext = smcd_gid.gid_ext;
-		dinfo.token = conn->rmb_desc->token;
+		spin_lock_bh(&sk->sk_lock.slock);
+		if (!conn->freed)
+			dinfo.token = conn->rmb_desc->token;
+		spin_unlock_bh(&sk->sk_lock.slock);
 		dinfo.peer_token = conn->peer_token;
 
 		if (nla_put(skb, SMC_DIAG_DMBINFO, sizeof(dinfo), &dinfo) < 0)

-- 
2.53.0


