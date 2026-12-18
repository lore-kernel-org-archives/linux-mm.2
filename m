Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A41D6606A692
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKjueC9Z
Received: by kanga.kvack.org (Postfix)
	id 719066B05CA; Fri, 18 Dec 2026 14:19:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C97C6B05D1; Fri, 18 Dec 2026 14:19:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5429A6B05D3; Fri, 18 Dec 2026 14:19:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1A8116B05CA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:24 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 82DE6A0195
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:23 +0000 (UTC)
X-FDA: 85558067406.27.45BD380
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id C361AC0019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:21 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mKjueC9Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621561;
	b=DQQRjoopyJKFkeFbxQKvZdntZuuy28aVQvBo/Am69efO8sJqXLGu9FDhYO5UlEJFjK2jdl
	kgveD6NHygFGMbHsQdSMikx0Ko6WB6on2TcCoUuyYAXBemav16s9NFHRxKav07FloGgtwu
	eVO/DKA/CJjk2D8Y6r+S4oYRVnxWNGw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iqmb7ZqB4jX7C6tIYiGiUDV56tKqB1Mm2bj1U1qS3LE=;
	b=bZNE+c/ocugJnXIOoTNO1ID3LBVExwCToturYkPpNOez6PNJ5+KSRqD5U3yBgg+GpJdg/1
	fSeDV2o3YZFATSQWjqPY5xnKdEfEx1/4xz5v2bUUYLy9Qrlk3jE17DwVTVkwhaxAi8qv+k
	S47NCJHCIsk7Uwt5CNUB/UNAhp8+Jgc=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mKjueC9Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E5B362DCB;
	Fri, 18 Dec 2026 19:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8115A1F000D9;
	Fri, 18 Dec 2026 19:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621561;
	bh=iqmb7ZqB4jX7C6tIYiGiUDV56tKqB1Mm2bj1U1qS3LE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mKjueC9ZHjtVPVPKIfTB2VUJz2gFVdcTavINlEclCFcL9W8R7uXsEU0u3iOG0t2o0
	 YRDCrrgIldBSdwXOkcDzu8s5YNJA7HwXkPCUoV1qSvcHu8EQjLNP2OhMGD+bJfHcGD
	 PX4xCjc3kYEzvPJ6ItzSX1Slcsr2iDeZml7zcI03nMdvAwB5LILsVANexTPCpqTZIT
	 Oi2LunJ81Whe8+n1CLTUsHpbHFfbzekHtmGrrhZ8KTD2DelkY+6F7LcPtWl193QiD6
	 Wtmwy5ShJnZAVUeMoPHOn6vkhdj3FRHu6Lc0etAujIKdN6mG/7kwwUNFH8wDMlqZT3
	 4Lwn8+KbJGWcA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:00 +0100
Subject: [PATCH RFC 02/83] net/smc: don't reuse a receive buffer that a
 pipe still points into
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-2-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6056; i=brauner@kernel.org;
 h=from:subject:message-id; bh=+nZoUI4G3sn+D2EFkKBEsFDc3L0mEJOjlopDHkWvrmw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYagVVM0xnwAh3l+hR4qD5GH4cq9ZR2VTt2Wa
 9R/RN3wIjqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGoAAKCRCOsFbVPuyx
 LQGMD/9r43hcDED/MiansBZRILYyXQedUFT1NYUft6pFpm2IuseczuKt5kdhs8nYFOeXpNSXiC4
 WOcJIch/FhnVWQcDFpYXRh6to+3XlIfOgmRE8+edgCK+E2JgvJ5SvOxZ4oftH5jWvr+GJpt450i
 wVXjKM8iIZny9Si2qXrVwJfnx1no4JZWbZi/u97gVzBDB5kADF3PQsbEdxOdtlTy59IzmwOvjuy
 HE5+C/VowPptu9cDEXKLXAc2eLsPI7WSJWakmos2JeiYCB7K9zMMz+37kgZcOtDXp/Wocb+/LgH
 Tp3GwqXGSVE4hN+W8hrKgyO1LwfEVET8yY60ByUtOc1kdoLHc/xrAud8Rl2th6JBUd50rlJIk+p
 hh34WsH/Ivs+/KSE0Xe8MZ3x4c/mW/CNlFogf+gIU+aK4lgsv2YsYdyUNZBCVyJGQ92dnrz3S0w
 kQxCTXd+a+A8A4e0E0BQxz/o7EC42JG82q2Kz3qoCGvRrjaOVdApRbSI6GsIAo78vlNapYhPhM3
 mYRBJTf6Uqqon1cMiWpjagq4neOS0F6fxymCACXIoaySai1XQNF5GW6YWlDKmtNXVelkXbErpIN
 HMZN0BZg4SW8u0UZ5wNLsBMnc5TlwmPB0j0wX25DTIaAu0ENU34FFLpSRKwfW53QU4eDMKcMLgd
 cH30DtFCN+H/NBg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: C361AC0019
X-Stat-Signature: frxpem9foqq1rrmrkmexcdkyz4jz4rd6
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797621561-330093
X-HE-Meta: U2FsdGVkX1/VX+tQbf0rUq5RVLVfRkC2Z6MUzdKJozCIvB67p6+DD3Ad53zSlS1F8q2A4e7t0rZxiUNvVP4j8699mauqFmQ+FlfJ4uDzE40I5e8gOyV2+wI3P1DvY3Pds7zcMnBqGJnrferfDB927HtowYJT7uZdGhus75MUJBFNowTXQvBHP9h9vvhmXBBynzK4yIDEgBnBWU6GzaeaPEXCDjTKcbcDVucbdKJ2JzfAEjYcDeRfAc8tBqo+LPqSy801T7Bkj0rX26eKP99srkpeDNsmASYkuTfsUYZkYYu2Lb1pqa2Z5VfH4HSnT8BxojtEYxdDPpvvvsJE7NLv0nyPONXMc7J+mrmzn97uidf7wzXdoy0M3cbu42oX6nGNRb6M//iouzDQ/AWWgZULTxQti1dKBtUU66v1apAwwIFjMy7+NEb6F+Y4pnNO/4XQcCQjbMKhMzI2e9pAANbE1xRn5PUqYUMMTdBnmCGkc3dia1kznlWnttl363hbUrXXgTJRvWvXmvSNtGfsDcD4Stw+j+au8ofPxHfLiJOCs5/ZjDIqQE7mwaTxZOZ+vapz4oz3/funBXVSJDrVi2ZTODM5VCWYdHyS9z+9nJbwkzKgIfBFJcELBRlUqYXSjb+/URekUeBAL+x67e8uEgHeANZ4zUy8ktmb62LOuyaFTGP2rz3rFyrSW7Nm2PxcrJ0nQ7glGHE2emawecy2OzWq69jLQd3X3MbcX+jeN2NRpmEAvSGl5Luj06lPtMixOPkuDzikC5vnqQAEKfn22OiTX4jHianHZbqLMWXsK/xnGav/LrS4SoWrM8R0mnUPjNgaXRvTeW+o+4IDTClomAf3kQvJXdhv1RXzG+EQ2TGm3il5FWt3F21sqj1WLbvkxQUNzI9XEPIk54c2TcE8uYVmoO9d2L7FYRS0GHjFAiCDUufSt0bkbrpcnx1ytDOafOsoBqa1On59Iau5UgbRzfx
 ABexWs0a
 3hUMqMhZ2CROoRFHy6wRGmmmMyZpyjSRgNbDOlNvIbvTsee0H1zaBSW3b2jrNZvMJv5Z+Wo2MSUL4JnBJx6i+mzOWf9Htrptr1Wp4+JrhIBPTXO2364XRGlbwTv5ZDltMWDlwszLOjk/0eGzobo4A0C2cN8tLwsgGoQoHGwvHtobj75Dm3IgCbHGl+E1X+I+Q2yM7haxnOK0PLqeWqWuv0icKi+OTpWS3N/OQAUMTGG5GdZ9qM+EFZsihH85Xqa0GIuE8goIaNXoeAE9qFMs7S8NcZS4EIhX/uOfc/nrsexZ63jlbNrZ6JOb5OnooiVo11etrP6y4En/6hWeRVnqMRf0shWLBGt7CyD3OU+upGZTEiHoJ59GZfFrG91tzSczm/6MF23V+48utgE510WHb0gt0iS3KfH5IN+2thYTEyjPZcufAfy5ZvBr49rV1rk4qs2gW+U8CzNug6z1GWyu7pEn2qg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

splice() from an SMC socket into a pipe doesn't copy. smc_rx_splice()
puts the pages of the receive buffer of the connection into the pipe and
takes a reference to each of them. The data stays where it is until the
pipe is read.

When the connection is freed smc_buf_unuse() gives the receive buffer
back to the link group. It clears it and marks it unused and
smc_buf_get_slot() hands it to the next connection that needs a buffer
of that size. We don't check whether a pipe still points into it so if a
socket is closed before the pipe is read the reader gets zeroes instead
of the data that was spliced. And once another connection of the link
group got the buffer the reader gets whatever the peer of that
connection sends. This can be the data of another user.

The pipe buffers already keep the memory alive. The receive buffer of
SMC-R is a compound page or vmalloc'ed pages and the one of SMC-D is a
folio for both the ism and the loopback device. This means we don't have
to copy anything. We just must not clear or reuse the buffer.

So if a connection still has spliced bytes in a pipe when it is freed
take its receive buffer off the list of the link group and free it
instead of giving it back. smcr_buf_unuse() already does that for a
buffer whose registration failed. The pages go back to the page
allocator once the pipe has dropped its references and the link group
allocates a new buffer for the next connection.

conn->splice_pending counts the bytes that were spliced and haven't been
released yet. smc_rx_splice() adds to it with the socket lock held.
smc_conn_free() is called with the socket lock held as well or for a
connection that was never established and so never spliced anything. So
no splice can start while smc_buf_unuse() looks at it.

I noticed this while looking at what SMC does when a pipe releases one
of its buffers.

The selftests for splice() from a socket that are added in a later patch
have two cases for this. They close a connection with its data still in
the pipe and read the pipe afterwards, once immediately and once after
new connections have sent other data. Without this patch the reader gets
zeroes in the first case and in the second one what a new connection
received as soon as one of them has been handed the old buffer. With
this patch it gets the data that was spliced. This was tested over the
SMC loopback device with KASAN and lockdep. SMC-R wasn't tested.

Fixes: 9014db202cb7 ("smc: add support for splice()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_core.c | 48 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index ce2d96d7bdef..feeae4323f1c 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1192,10 +1192,24 @@ struct smc_link *smc_switch_conns(struct smc_link_group *lgr,
 	return NULL;
 }
 
-static void smcr_buf_unuse(struct smc_buf_desc *buf_desc, bool is_rmb,
-			   struct smc_link_group *lgr)
+/* take a buffer that can't be reused off its list and free it */
+static void smc_buf_discard(struct smc_link_group *lgr, bool is_rmb,
+			    struct smc_buf_desc *buf_desc)
 {
 	struct rw_semaphore *lock;	/* lock buffer list */
+
+	lock = is_rmb ? &lgr->rmbs_lock :
+			&lgr->sndbufs_lock;
+	down_write(lock);
+	smc_lgr_buf_list_del(lgr, is_rmb, buf_desc);
+	up_write(lock);
+
+	smc_buf_free(lgr, is_rmb, buf_desc);
+}
+
+static void smcr_buf_unuse(struct smc_buf_desc *buf_desc, bool is_rmb,
+			   struct smc_link_group *lgr, bool reuse)
+{
 	int rc;
 
 	if (is_rmb && buf_desc->is_conf_rkey && !list_empty(&lgr->list)) {
@@ -1211,15 +1225,11 @@ static void smcr_buf_unuse(struct smc_buf_desc *buf_desc, bool is_rmb,
 		}
 	}
 
-	if (buf_desc->is_reg_err) {
-		/* buf registration failed, reuse not possible */
-		lock = is_rmb ? &lgr->rmbs_lock :
-				&lgr->sndbufs_lock;
-		down_write(lock);
-		smc_lgr_buf_list_del(lgr, is_rmb, buf_desc);
-		up_write(lock);
-
-		smc_buf_free(lgr, is_rmb, buf_desc);
+	if (buf_desc->is_reg_err || !reuse) {
+		/* buf registration failed or a pipe still points into the
+		 * buf, reuse not possible
+		 */
+		smc_buf_discard(lgr, is_rmb, buf_desc);
 	} else {
 		/* memzero_explicit provides potential memory barrier semantics */
 		memzero_explicit(buf_desc->cpu_addr, buf_desc->len);
@@ -1253,7 +1263,7 @@ static void smc_buf_unuse(struct smc_connection *conn,
 	if (conn->sndbuf_desc) {
 		bufsize = conn->sndbuf_desc->len;
 		if (!is_smcd && conn->sndbuf_desc->is_vm) {
-			smcr_buf_unuse(conn->sndbuf_desc, false, lgr);
+			smcr_buf_unuse(conn->sndbuf_desc, false, lgr, true);
 		} else {
 			memzero_explicit(conn->sndbuf_desc->cpu_addr, bufsize);
 			WRITE_ONCE(conn->sndbuf_desc->used, 0);
@@ -1261,9 +1271,19 @@ static void smc_buf_unuse(struct smc_connection *conn,
 		SMC_STAT_RMB_SIZE(smc, is_smcd, false, false, bufsize);
 	}
 	if (conn->rmb_desc) {
+		/*
+		 * A pipe that still holds spliced data points into the rmb so
+		 * it must not be cleared or handed to the next connection. Free
+		 * it instead. The pipe has a reference to its pages.
+		 */
+		bool reuse = !atomic_read(&conn->splice_pending);
+
 		bufsize = conn->rmb_desc->len;
 		if (!is_smcd) {
-			smcr_buf_unuse(conn->rmb_desc, true, lgr);
+			smcr_buf_unuse(conn->rmb_desc, true, lgr, reuse);
+		} else if (!reuse) {
+			bufsize += sizeof(struct smcd_cdc_msg);
+			smc_buf_discard(lgr, true, conn->rmb_desc);
 		} else {
 			bufsize += sizeof(struct smcd_cdc_msg);
 			memzero_explicit(conn->rmb_desc->cpu_addr, bufsize);
@@ -2546,7 +2566,7 @@ static int __smc_buf_create(struct smc_sock *smc, bool is_smcd, bool is_rmb)
 
 	if (!is_smcd) {
 		if (smcr_buf_map_usable_links(lgr, buf_desc, is_rmb)) {
-			smcr_buf_unuse(buf_desc, is_rmb, lgr);
+			smcr_buf_unuse(buf_desc, is_rmb, lgr, true);
 			return -ENOMEM;
 		}
 	}

-- 
2.53.0


