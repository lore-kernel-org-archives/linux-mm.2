Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32562606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBJmQkm9
Received: by kanga.kvack.org (Postfix)
	id 40F576B05C6; Sat, 19 Dec 2026 08:01:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E7626B05C7; Sat, 19 Dec 2026 08:01:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B0206B05C8; Sat, 19 Dec 2026 08:01:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 066F76B05C6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:01:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 38ACC80CF1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:01:35 +0000 (UTC)
X-FDA: 85560744150.19.BA12699
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6B307A0018
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:01:33 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oBJmQkm9;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685293;
	b=jl9RzNsbZUGIXE1V/Dx91VdbZlh1ZdVrBOZme+nVr4fJ5H7qaU0L0pM1AwPDV3GzZqVU7b
	jN2xiDHWU8RxYRzxBYR22C9OR8iDRtQNWuo2MjNIkc2SmFqvuDkwUKdez8f7WJUcxXxCrS
	5nW7272GY4zsdfjNzSLsEcbAuaDK0F8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3TcHlvDId1nS1L9n76S8E1noVnmOE9DdbU05gz3dO+0=;
	b=hI6QsheEM+WMav5YrJjT5g7L6pFns97J1/Jmthp/nKAuwyYVkp+Zhnl1+DUOGoVZMDXP/2
	1lcjeK2Oruv9xcPHOVqlvlvtwV0RsZOBvhvb6rI7pyZpT/34qFmY/rdxNYMDASVjnqX38U
	RamIVQYa8aSf+D5Mp/AlboC5spHaqgg=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oBJmQkm9;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D6632602CC;
	Sat, 19 Dec 2026 13:01:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460DA1F000D9;
	Sat, 19 Dec 2026 13:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685292;
	bh=3TcHlvDId1nS1L9n76S8E1noVnmOE9DdbU05gz3dO+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBJmQkm9QpTsQl5GEEvCxJaagVPohburWu+t2ssTlb0T94GKPdP+sXVSWPbUG+0Zs
	 ats8uVwTItXKr9GDX7+k/8p0FljcbZyOOOtd3J11Ko0i2dE43JljRzMv0VjQEUjde4
	 oviaNAXRax7sH9wm72+aJUEWV/NX5xgOtO8pxB8JDiQ6Ke/M5LwL7Jgl/z7GfhaQ6H
	 mT3/bXNARtRzRlJk6f+JR/uqNMZEMdXeP6UkPGTlHCmAr7qFYOB4sdJbt4YUde8Vee
	 bDh7hfSw2R+2CKyfDxDQdD4mCytC6oJG4S65q6LZa9paLDaNKG9Z6H79rDyq9Ozp/h
	 ObvICeo4+K8SA==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 10/83] net/smc: don't take the socket lock when a pipe buffer is released
Date: Sat, 19 Dec 2026 14:01:22 +0100
Message-ID: <20261219-wertzuwachs-baukasten-pocht-f32dcf24f196@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278570@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-10-363587629cf2@kernel.org> <sashiko-outbox-278570@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1967; i=brauner@kernel.org; h=from:subject:message-id; bh=V8eHe6cSiWJ4xi/UghlPbfP32zkGJ54Skn4aViGOTL8=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoAj42MjpbxqI+NMICsz7mg6+OjR81srgRRRJ Z2YYS427+6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAIwAKCRCOsFbVPuyx LY/vD/4kXVVvdtB7qffb85IO0ZqwT/FR4phmO/D3JT8BFZ7oKsXo9c2qKXV89/FVy6VUOmgXib9 OHfos2sRGw4WtBXQ+gEFWQM5fWTN3iHTjjKUWx7S+MUmLrpNL8aFyz5zs2h8ASW0aTDsQHzibUO GJg+ktVJyR0iUioPl/x+5g3NoQBk3hg7xGr+qcjb1T83wa3xZsffMOBliTDJtyl9l1yY5Tv7hNL tWLik99sOmSedVKMwHUEz/5LnyJz+P+s6oubLnxAYygU4mjT0s5ArLTrz/XGPYkbIPAz212coxP s1M/F7aKO8EbSVh9EUeyCPBGpK8R8Qsb7/wcz+7r0/0d6Yew+9D7DDFlZyFYfQDQuaHHJw35Fm4 8ymPGnNUdY3GOAZAJdgq2PhTgKXDrVPR2xS8PFGSpYueEKCFvrAkyNgJwd0pkUVEsfVXPQdykVi Jqrim94SAQXod9zb5HKJ6WiQryaK465wkn1158vkxyb+Nbn/ZQFPKiVuBDYAoc6KaQmDoZGbIGJ TCdDkdOxVt0GLuJrFIsCdjdzKS1dQRCPYJkvk2Cq9JoewmY7rSd5nW63QaKBoqdOBxPsqaeuTkl W3xVUVPSvfOY9tA4F3q9N7d5ENsSSHxFDmHFgAx/tgWatb1vKa8n2NLPoTnOdUM2IilFuRcxGAW zj
 6qUqPw2z
 +Rysg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6B307A0018
X-Rspam-User:
X-Stat-Signature: e8kr1iesrh7d6ksjnjn3e5gwngumasp8
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685293-266315
X-HE-Meta: U2FsdGVkX19SLoxLX1PwWrJyVPRNN6g7FBTauJOzlXwJN34xv/Xx0s2NKuak8QTyHmmRm4KhGCBj1p9xRAGa6mS9eaHvAXxnlL4//z34bWwpDu0//AK+Rxn8oCLkeK4juMH56nuf+Ro2KIHOQsRDWX4jMvm+splJ4HxTLWmrdHvw+qMkL60jfJtUEm6bb0oKfWpeam7LP7/fKEyZ0zBfzbBGIYhFS6eVywWZLxFcv0At9wboqRqj3Tl9vL+QoQJsF9Nl/CZA3uE+qo4cfZ6OT2LkeokW5I0ZEQ7jv8s5rIxHSrgRbS1d0a/g7xy77rtC+NL2LCfKSPWw9+uiCYyU/P86u19TtqbhE91Rk2X2+I/4Kxa6TOxrlk56ZAi8qWl3F1U3K8Lqgmo9pvegfVH1RMYccDlVGBqoKqN6O8mB4ZDfjnkEqHoD87qgBJCtcbpNEcKa+t0TXueHrk/zN6k6JtrPDyMn1TUA6jqGFe9+UsvkDTVi4h8lXYgooh1ujaV3hqR3vgrhqEdaxKpH9t80R1tdocOdVnYjaB14vMswLQjJUptSpfXdkEl76iZ5yEPXiNrAf5wZwX61h1iO676pQ7+ywlD4hFbXKPA3Yr1eXlZAA0+Vqal1NQbr71LyCvt8Z7gjoDvTuSbubPt0mi/QojDQPnCRJi3dfLivxHIRcncAE6lJtyRg4Ji2ojV7ftmt9RylJUY4zglHSytIBFIL4SG1UJe5nccdhRM3I/eUBGTdX/XaCqw0JXAhkiJYElJwjr1Obg8v4ja09ZvYj8f+AmnF+kJJR4V7KxL32T2HhrMcA2Tn+r8z1NBtsGq3HnZCTci0/6iRURelqcoBK/Xzf/k5Gfr+XsP1DpS8QK+DhCBUDtTdC6U+epe4nC9e3U+QTq4XyJlNgFDFM0be4I2FsOlO9wo1UUJcUyezwoYu08qsVGJFBelyLgse4qxlgGYXOGzbPFPJnz9uTAkoCKn
 eTtNcebt
 6MivP8EVxg5h2++pQfLx9I7Hj7oJAqZYSL4vrz4xZxjkHF8MIT5UZJMzHmkLT+afwnXselys8PsQJ6Q4daZ0XoQV3bU5ZHvzAF7Ba+qrB+lKQ8t2Gma6rwktHSRU16H8y5cgETKpRWKeoaCE9HvJr76EnZqG8XhVNYUorGLkX8L6oA0qXB8uL7fe9dGhs0Z0AI3PZ7D8dFHYML2Bac26leN5RPR2Q3dyN9yONfTuqQ0ei+m09jSXSKPtw9uHKBC6sfyxMpyD93OrpDX+y0ViUk8fegyDN8fNp2XQA/nS3wu0XqI3X3Zaeh1dGAbUvrRdXKeFmM8777L19ExSkguMJmMs4IZyAV5WsKrGw/VFsmGsTKfO7m835pnRJ542OnYmSauKVBdY7FDwX2gZH6rnfknSxdb5j3+w7I+ggxX80Zz/Z3MEE8Mu66QyWwvxy/N5daGMoZHUicylqTFvbQWLJMB3hXs8p3JVCjbi5saeh0qclmTHpRdY1HmCP9fF1hxCqf0jHPAetlWAXUxcH0c03YiqdAGrOzdOvvFxR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:45:35PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can deferring the conn->splice_pending decrement to smc_rx_splice_work()
> defeat RMB reuse on close?

Yes, then the buffer is freed instead of reused. The next connection
just gets a new one.

> [Severity: Medium]
> Can an unprivileged user starve smc_close_wq on a CPU by blocking
> smc_rx_splice_work() on lock_sock(sk)?

This is pre-existing. smc_close_passive_work() and smc_conn_abort_work()
run on smc_close_wq and start with lock_sock() as well.

> [Severity: Low]
> Does smc_rx_consume_spliced() still send a CDC update per buffer instead of
> coalescing the batch?

Same as for 5/83. The cursor moves over all of them in one go.

> [Severity: Medium]
> Does deferring conn->local_tx_ctrl.cons updates to smc_rx_splice_work()
> break OOB skipping and SIOCATMARK after splice()?
>
> In non-inline OOB mode, if splice(N) -> read(pipe, N) -> splice(M) runs
> before smc_rx_splice_work() executes, smc_rx_recvmsg() computes the next
> offset as local_tx_ctrl.cons + splice_pending without skipping the urgent
> byte at offset N.

No, smc_tx_sendmsg() doesn't send anything after the urgent byte until
the receiver has consumed it. So there's nothing behind it to splice.

> In SO_OOBINLINE mode, smc_ioctl() for SIOCATMARK likewise reads the stale
> conn->local_tx_ctrl.cons under lock_sock(sk) and returns 0 instead of 1
> after the pipe is drained.  Draining conn->splice_bufs under lock_sock(sk)
> in smc_rx_recvmsg() and smc_ioctl() would prevent both regressions.

This is correct. smc_ioctl() has to process the released buffers before
it looks at the cursor. Will fix.

> [Severity: Medium]
> Can leaving conn->splice_bufs undrained in smc_rx_recvmsg() cause
> poll()/recv() busy-spins and extra scheduling stalls?

Mainline does the same while the data is still in the pipe. Now it lasts
until the work has run.

