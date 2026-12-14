Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 407D5606A332
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDens+tw
Received: by kanga.kvack.org (Postfix)
	id A4D2A6B05BB; Mon, 14 Dec 2026 13:39:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A25B66B05BD; Mon, 14 Dec 2026 13:39:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9614B6B05C4; Mon, 14 Dec 2026 13:39:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6D5066B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:21 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F22AF1A0495
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:20 +0000 (UTC)
X-FDA: 85543451280.10.59A1F54
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 47119A0013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:19 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EDens+tw;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273559;
	b=BMFnwTqb8p9vf66aHFSVA8AjSaVwT5CX+Vu0hTEprwMFVskHfYlQwfxVCccg3qBpk4Y1lP
	ah4u14ksBw8tIBT+UQVU+gJqRTNlshwqL2vPO1ovFFv7xkDXxJWky9updCtbdWYLD6P4kV
	+oE1dGUrkwqaVmjb6mDQny1S5XY6K4w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YfeIwO5bXO6JO5yHntBInJoN88b/DxbDYBKY5uIvdWo=;
	b=6GCCbG65KK2ah75WYurk8IHwkzSQaS/NbK4Xys82FGDRZzad1gkaOUdQuGtUPkxoc32RVX
	b9LzJXu6T99N2HxQSi9o3+k3/xfV3br4ZnKo+KyQN+C+WydaWEt9whGx1giemRg6P82AUH
	mv8yBmhxAxMxmUPOGrVLqzZIO+tOOOY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EDens+tw;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E570A6236B;
	Mon, 14 Dec 2026 18:39:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27F41F01564;
	Mon, 14 Dec 2026 18:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273558;
	bh=YfeIwO5bXO6JO5yHntBInJoN88b/DxbDYBKY5uIvdWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EDens+twraeSKivd9WFA6UQ9rux0wXmflRl/gvLv73aYv0WljOyEaV5U+jLJTPuJr
	 Zyfg0SbLiy4x9Nw04zfEyPkp/9CGvChlnDm2e80EgFCgdRHOQ2P/dT9JZp6Qcwr4qG
	 3fSeQX5DZCFV6Z8vYsqAxjLq5TuzDFILJlaPl3jf9rOwbuH48ehnOtqdpV0zxhfy0h
	 oVqJXy3ioR/yoNYsm/bygzPLZAOnVk6TCDRKc9hglg8kxJxSGvNIzCKm6+Dzk14vgS
	 6I4xL5vMTeAvjNsHfMn22aIx/vNNJZFcMM6bbKLrekukruuTZT1kp/jQ5HnKE8mF6y
	 XylWTUHs2ysYg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:18 +0100
Subject: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1025; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0aL8rSh3NOiY0eBE6fHth1MSZK3PtkSumkxHxZ0lEVM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDewW+07tchxYsUhBn/efvHqPT8zGRvPJWqj0
 sjiRxQurSGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3sAAKCRCOsFbVPuyx
 LQD5EADckWADTLg/qo3Bf8WpeP2bIrhTEVeJG7oEoAAQynBfz0CykUfZcqdtCXqCsJqKKuMLBx4
 Kqyls7cIAY4UlwemMA5ytRfOuzPloaUd93+ucVWnK9vhv9zS8aMo0e1Frumzs3yGkF+XqBkBlf/
 tXEs9RLmAhOs28gftZ5U4v47UO9NkJsTjEFSmu6TMSClP16esU26du/N9h8DON99eQF1xejDF7Y
 266xWyhCL8pDGgh44y8IF1VUvbbD9bltcMzW13uYuVRAsHVMdXowpFTkADj+lL+zN7L3NfFjGg7
 qW3CuzbH+jBKV1vqjhkRkS0sPY7k3/OWcgHDfZ2E3PZO4pnQiDybuSaaZWpC6o/5swGBbzGkcpG
 TLYzj+qHZRw7cNFigRDt69IJYJ1qn6w1hY5h64y5zON9Ntp7xqlCaVqc+Nli/1Trz8G1SiEo+BG
 DOdCvFl0rcVa4YJYwlSV1LDzs/aBtq+zXvq+Bexq5vBh1kkXK1CubcZzNG3/NGR/Az6y7y72Dzv
 eZOfpygQV1H7SP8imK9DJpYvJHS85JTa391t+E/ziMJtNcLZ+u5a8mwGZIeLR7HcfyKC1Uznwvc
 9HKnORL6/HRwzfWmQp7csSoz14vbmb4KhSOAwWEpVXijvga1vm8rINtC44w3D5FqLWhfNFwpK9f
 3eRrBy6WfiPJkXQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 47119A0013
X-Stat-Signature: 87yxy4dm1oxaqdko5tpmekdctezfxbd8
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797273559-68509
X-HE-Meta: U2FsdGVkX19iEh/18BjJ5OZHVEj/oshhXve3/YwPo63oCUsvjrIvWA6s7WklnPOUFO83zrvcZqgCOBGCxNK7g2K3we/4cCD/TFIkRm9lsPZbzUqsWEyV41YDVv2mz08TF3256wfs31JO78EbqaiiDTUkqUTDz/GaNebCALMFZ5efZkGg9+OQ9dhkn4QZIjHl+f3ovF5JW8h567XpTEFG+pLSuQ6PRgmIyb1DRtffvFWmD6sELaRLOs5ju53kT8ZWVWRZEy1dep7V2WiOcsGv42Oonvz/k0IP4WDSB0YDca8RABR72eSkhLakGxFsybvEh9I3C5MNAybmoTSbPEPhCbeYaoCFc8rMoeHWTedBUVrQ2UQZBXERYpGVvjTXNg85CLDivRYpYBZTiq5eDB5JkjsN1+/45W0jyaDRCjpkD82x3j5ph2RpbAw5ruhM9OMi+nLI+MMtLRY4/qpQuEBNnjsec/dg/VaFJfOR1H9rVPezpv8b8k4WqYcJyW+4ukyOxpuivcS7+3a+h0YqzY3904hsu04i1PFKeImKcPHs7sU1NaePK9GEoddzfFhiDT0eeG8/pJ/YT57yR0ExhbmJ0hhID6iapAC8WnXRJeaO3jkCDvPtnSQbU+sHCNYPeCMkI65FJQyjrMBDTieOL2Qz7ZrJUdsCj5YWsXbtrhASt2nBIl3ObZhknB5IIEM2MZSe0vV9zbJm+Fm0wc0J77jcS0AdeXmeyRG3XxquFV6DKrH1Fxip+n9Y8aq9UL5e/UfiGU7LYguMxXpxgEBwb/rmRWwmfSppkLu4EZB/3rvifbHPlxFmb7vKYlgF1RshDRk54nliKRl3j50O2DeFOd8GbQUpvAnSlIUTi247KduhDhJpTQx2zR18ABV+pejiz6XUpmOYixMTHWYyds8n/mxxkWvDKHeM/tlbRTdGDn9zwFFa1MX4Tntxb6iQU5EFHILdjCNwdmO3S8NpiWrzUn9
 D8EtuuC+
 kLIoR9135YfbC5NambCvLg6hoczNd8PiVATH276BfdmgOWy/hWOoYc0YCMzzKK6ABJGr36uM6yV9KerXEd8AxcJs9n2Cu5SHit4tosNKb5QuKLtlhZHkupY+8dF+Ig4lOJKkarK7hRSNjUMeUwwk9p+J3oD5CJ8t6UBhrwxwWIr0IEUd3nd6GOmDzlNOuPq8O5bf7FxCN9NF6K/85Owuk+D2Gu5aZ/sRG3VddJzIRmRieE943uwfbDj9AfzZLicD3B9DJwCAg3FrCfFP5eyEMifdFXyGg9yuQex035Dp975R0X7TOfuT7B27l3nNCDgyRkP9Bd0icurJe/0AniyrJhykocOuVhdbES/bfB7VHVs91KWegl0cZrTPaDAk3qeuaoOrF16Lnq3Y/y8qye91gkR9AiK4g/NmeixcSyeW1QZdqS2UxNW02mJa6J2XuswteczlwoQEQkpp9VOJyjwLhgUcn1Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A page fault in kernel mode takes mmap_lock with mmap_read_trylock()
and only sleeps on it when that fails. Lockdep doesn't record a
dependency for a trylock. So it only learns that the locks of the
faulting task are held across mmap_lock when the fault happens to race
with a writer.

Use might_lock_read() before the trylock. The fault may sleep on
mmap_lock after all.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 mm/mmap_lock.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 83b7d3ded0dc..9cf9706c872b 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 
 static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct pt_regs *regs)
 {
+	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */
+	if (regs && !user_mode(regs))
+		might_lock_read(&mm->mmap_lock);
+
 	if (likely(mmap_read_trylock(mm)))
 		return true;
 

-- 
2.53.0


