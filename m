Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B80F6606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 16:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLiDUacN
Received: by kanga.kvack.org (Postfix)
	id 522CB6B05B2; Sun, 29 Nov 2026 11:25:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D34F6B05B3; Sun, 29 Nov 2026 11:25:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40F826B05B4; Sun, 29 Nov 2026 11:25:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D54406B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:25:22 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B40C180875
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:25:20 +0000 (UTC)
X-FDA: 85488681600.25.EDD0AD1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0B14F80009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:25:18 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DLiDUacN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795969519;
	b=QoGEzVvw1foX6v9ZyUBonNqRGjMf+SMFX3lVvup6UlogIcFGNn68dbI4Knv/Wx5Y4/QfXq
	gooaNqIXXQZYLsOhg8JwshRh9h7qPUXo8PhPTGTmn5pp+8ychw7S+D3hku3QjcaCti2nCS
	WkKKeqXuzBDdcMyHHlyS1cnPtB6peIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795969519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tRlOtm+e5qNp8TsYaRaPfeRp2PPY7k5OX8657hZxSEE=;
	b=FYPfDvdoUar2lGBg292NyZCj4ngTNU+O1ZdmSmuK0wMgTk7iMvGvTYGkW7t8NNIIeybtZG
	dGlmXlRqCBhPeLh7MAG/7gVMSBBh1j1NXn9Ajk9sj0xddNmiXXGeTLU2XQ0LlxbrCIFkNT
	iKUq6EbOq0ameXyaARFQ9dh8Z2g8loQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DLiDUacN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EE956147B;
	Sun, 29 Nov 2026 16:25:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7351F00897;
	Sun, 29 Nov 2026 16:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969518;
	bh=tRlOtm+e5qNp8TsYaRaPfeRp2PPY7k5OX8657hZxSEE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DLiDUacNBw3cIFHiYliXZ4V03K+rrH27yCUcJK0RtxBa01RyNlw260YABK218hRRQ
	 qMsbE3tyBQgWYLrmdN6KDmAZnpmsTX7J21BQ6h7Tl3IQDVfJ+ZCskh7oNzRXnwwpAA
	 n1v0M2JvZu+cTNoHE+aWBUxSbxTOdF7TgAe7ymqSxhU/uD4A7iKhXVW9wA9L6YKPZ6
	 1xc1XM0S8+q/lBXTPVJqZdxY2GjsF4LRucPQxlUCCyi3IH8Z5lCvYW9J5UQ/Nsb1OX
	 DGbdqw/Jw2q0BFRJw1eyfATQibkY4heIHaHg3gBqbZJa6IExQ89aI5v+pMuK/mg+ML
	 DVgBED1wFylww==
From: Mike Rapoport <rppt@kernel.org>
Date: Sun, 29 Nov 2026 18:25:08 +0200
Subject: [PATCH 2/2] mm/userfaultfd: drop fork context reference outside
 event_wqh.lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org>
References: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0B14F80009
X-Rspam-User:
X-Stat-Signature: k54nzr5n6bqsj4p3cg4pejr3nbi6azhc
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795969518-970085
X-HE-Meta: U2FsdGVkX1+0nmPqPLP/wBIpA5LwSCdVp8pzlIb/DGU37hX6cdFkzIJ+FVY/LgBMRw5yMGkPgqksOIoyahsaBVng6GF8Ad19OSU+PxH74EvbssEaCSXhpl+gexxR2BVz2vYKRzhavdshln1H2lamMv6m7kX4ot+Xr8jRBLGPNY6Qu7ZlCyA2beCeYpwYlptaoPF+JNuy4uxCywI/UVIU0rfXkJoxY/D2oL9DE6PKSVIb207wTWZFZK9PhBdfTAaPgCMd48AMT93IM42pKt5eqkZHtttmDw82BBprG3x3zBqLLqJBDZkvZmJ6oQQJKVHfg9axQxoep5ngAu0F47pU/wSDQbjsEnBD4I7i9hXtnx2s7gPdJN2lOwwnTtzkeAQF6B/V3c2HyfrB7p/D9tR7JkKdFjF7pIoMCXF7z+Ct728Ri/abW0ZHQbuh1ZUgmP4A1Kgphvk5K0+JJkPTbaAGP6XwKuLGv/oHDgaBggqgxWzWgiMr03p0lNNa89qxMUnPTnjzI1p0NBn9Ha/zPN/4YAzN4fUlicWK1iYLMGf1bZa3TAbBWJqcs3SbcH1fptzftAiZ3I6ncT4h1LLdFCW6ExlpPE5RF+HaGXuqLqfRuTHKSniIMGz6/dO3I+1WzjENEq8eoueEQN3uxqqzYF3XNQLDQ6HajtUNINWsY96ZnO1Lpn6rvthhwSOKAmc50CQhYXR8TOrOA+lWUxPYolaeSrnwXTIXWflhjrY+fGOC6xXW1ze5twsCG3JIWoGBCcf77VM2F8IFiZKwlU0ORExvNbU60Cu7PdyjrFLXGARXZ15isDMx/Cg8mgiKCMQyKxv4clnSWlO7zSAyYkdJ7damzLHUmaIP9fg6gDIAZ6O8AQgwCrjdCCNXLRrcrbOfvFMtNnWgDkOWphfHodpevloypeo2Wq/IK1j0Ko5xa1Sg42NCkOQblkMwnB/UoSLXRFx+0Rz2+lqKVUraRcw+mnQ
 n2qHsASc
 /A9FNF8+rJIT9KDCaWojfb+iVJmn1S0mYYwlY5DSfpuSenl0WeqQmL9yZjFKa4UvKOl/j8gCfouXLTs0cGbOlmJXk/L3zLRch5tnViq2eTEZ7tZ7LIH7qvu3JgjKgIamyhg/gKMGL8d32pXsIy2v+ev/o6qRkZlbZ7Cg4DHcb9c/uxDdnAl5cgJ1wX5PGr0growaety7YIhiRLyeXKMdRUW59LAW50I2Ou1YOaLieaYqgbRtBGkOScWp+1Hp6839wUm2+xZMGmSXfTB6eXfLJLREPih44yI7rSzpUiNYfro9OysEfGQ6KxrMXrK89IoZ9tkkTgHNmFRDFuQg3g3q3SfcjH5k2fpBhPEOYz3lzkixTvpc9cJKVcmwytmX7qC3tvrumgErQoZjDD8OOD3oBQjQUDuokexzPVyiVFvAlYKKnrCrRHpje91O/DpWXOFI6jp7jJKI9B61lQY+d52h3/RNxGhW1WW8XrYO5ThJuirrSORhC2NeSumZnjWKpF9pbWefQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

When userfaultfd_ctx_read() handles UFFD_EVENT_FORK, it takes a temporary
reference to the userfaultfd context of the child and drops it with
event_wqh.lock held and interrupts disabled.

If the forking task is killed and userfaultfd_ctx_read() fails to create a
file descriptor for the new context, this may be the last reference to that
context. The context, in turn, may hold the last reference to the mm_struct
of the child. Dropping it also frees the pgd, and x86 takes pgd_lock, which
is not IRQ-safe, to remove the pgd from pgd_list.

This can deadlock with __split_large_page(), which calls flush_tlb_all()
with pgd_lock held. Unless the CPU supports INVLPGB, flush_tlb_all() sends
IPIs and waits for all CPUs, but the CPU running userfaultfd_ctx_read()
spins on pgd_lock with interrupts disabled.

There is also a possible deadlock with aio. When free_ioctx_users() cancels
poll requests, it can take fd_wqh.lock in softirq context. event_wqh.lock
nests inside fd_wqh.lock, so all the locks taken under event_wqh.lock must
be IRQ-safe.

The stars have to align for any of this to happen, but it's easy to avoid.

Drop the reference after releasing event_wqh.lock, just like
userfaultfd_event_wait_completion() does.

Fixes: bfe4037e722e ("aio: implement IOCB_CMD_POLL")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[rppt: rewrote the changelog]
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/userfaultfd.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 2ed520c36f71..25c24424a5e0 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -3547,12 +3547,6 @@ static ssize_t userfaultfd_ctx_read(struct userfaultfd_ctx *ctx, int no_wait,
 		ret = resolve_userfault_fork(fork_nctx, inode, msg);
 		spin_lock_irq(&ctx->event_wqh.lock);
 		if (!list_empty(&fork_event)) {
-			/*
-			 * The fork thread didn't abort, so we can
-			 * drop the temporary refcount.
-			 */
-			userfaultfd_ctx_put(fork_nctx);
-
 			uwq = list_first_entry(&fork_event,
 					       typeof(*uwq),
 					       wq.entry);
@@ -3588,10 +3582,17 @@ static ssize_t userfaultfd_ctx_read(struct userfaultfd_ctx *ctx, int no_wait,
 			 * it succeeded we'll hold it because the new
 			 * uffd references it.
 			 */
-			if (ret)
-				userfaultfd_ctx_put(fork_nctx);
+			if (!ret)
+				fork_nctx = NULL;
 		}
 		spin_unlock_irq(&ctx->event_wqh.lock);
+
+		/*
+		 * Drop the temporary refcount unlocked, it can be the
+		 * last one and free the child mm.
+		 */
+		if (fork_nctx)
+			userfaultfd_ctx_put(fork_nctx);
 	}
 
 	return ret;

-- 
2.53.0


