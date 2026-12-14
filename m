Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C38A606A337
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWpQvPNj
Received: by kanga.kvack.org (Postfix)
	id A00996B05D3; Mon, 14 Dec 2026 13:39:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B0CC6B05D4; Mon, 14 Dec 2026 13:39:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A2D06B05D5; Mon, 14 Dec 2026 13:39:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4E0356B05D3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:44 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C8E89A043E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:43 +0000 (UTC)
X-FDA: 85543452246.09.E2E1830
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1297C80010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:41 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SWpQvPNj;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273582;
	b=Ee8YCwrjIIL1mznukjX0aXnD0gDuK3HcLCSWN9BYtI1ejsbUjHq0H4afy46df2SiEsD23i
	4YDpHqUCFfK8Cug3i4xQuAwqJDmVPtnhgYEdlqgBLIwOR6BPriUz+RXmd0+go8na2l/pEB
	5ddPejLPJNdvMOM9L6d5hp3LWQGPyz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E4ZOqtNIGgjl3QpMe37R3wtBgTH/QN7O5KjVhJUrYqA=;
	b=J+Yz2coujqKE6wajB5EfX0KJ8cM0i4QvLdPT52wlHAXqKRmWK/pHxGEc6MBGeV0V7Ez3Tr
	lC2o5uAncn3n1gwkRWqmliTe4OIB24xuZiR224FhEXUMXMBvtCR64vQIFbbdLDr5BAI5qb
	PVuRwY6cLLS022DO9GmsUQe/FTjvvmA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SWpQvPNj;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4D4A61FC3;
	Mon, 14 Dec 2026 18:39:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF7B1F01564;
	Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273581;
	bh=E4ZOqtNIGgjl3QpMe37R3wtBgTH/QN7O5KjVhJUrYqA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SWpQvPNjdEOqE01VKCKsF8E7qZSANPW5ShF7bClg+Cb26CUUP/YjnskdD8O2ULzRF
	 05uCNqCJsaPKrVtLPXhj/KUnbkRxHOgmd5gFK6VttesH+vXqnXkKrHtA8vXfaYhS+p
	 vyaadKmlHC9LFmfdxBfEBTtw0XqnAB6ZCdDDUjw0blJV/rPrtimZNY3shvShYsIDj+
	 zC2Igvh6tG2yb3HJJrKkmxvkUAiwRaa8T7ocvj1JZpwgKY3iTHTnk/OfuxHj/8E+XP
	 eMjOBAycrbvPFnXC8yGEXQMlnNq8MZK+NbIvGOeosNDLnobYIYKAYBXY5nZ7gQDksJ
	 K8hE6VUfkc1VQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:23 +0100
Subject: [PATCH RFC 10/10] namespace: don't allow page faults under
 namespace_sem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-10-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=937; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0cta1I295htukldG0+vE7fdesyajfhH8K5ULcisr1To=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe4OgrWIskMNekAr6ryITHlngnN3lJW9J6om
 8Kgz3Ga1HmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3uAAKCRCOsFbVPuyx
 LbfwD/sE4gUY2jmZWEgY67M305rLv3DdenH1AH6HWC51xZMgPPUHtxo0HsYlvoNKgc2UNmuTmkI
 8EKg994PCHe1/j2inTG5hLnLrExddXcSPU7SQ0kSADVdvcwa2PSudp0uN04JEh4keCsioYrWFwm
 J+OTQWearzQ5ylHx2NZRqZje1PigZeFbeq8f1cLbAbimCFQHA6OeZ53P/UVOmWyl95qNthWGQpw
 G6yKNFPnTDy/yU9dHSNCiRd3+3VHKpHymalDPuvs+jM8yh2M/kFCYv01eZSjo7iS8YnSLrd7dBy
 Jt0k3sg7rFm2ST/BYFsMWGb2BSm1XGE+cdVgNEIG87Kplu1JfyA0Aef1SYbJs4ZEJ7xLvtjmMdW
 bzTrxr/vt2OseZKRuLStqQpp7XLX38qJUMi/xtcwZ0vhUhvrljgzvE7IuE/VXF1SITWXy3LDdF2
 NJMoOKLtBVgdJfEKC5imuSHAMMxZJwmt7MZmK9mFJ6RO39H7TVnF8diXEJim/rgq57DBgSJwvis
 /8KFdKWcSuSPcZbgELzhZgXmebeo8mWC7vAPryQUWEA3G66V3aywynyw5wO1Ve2Ufexo48YyCAY
 u54DXG3Sux+6WY7PwREaUyI0q81NIjrO0yKL9Ikgq4QuDeM+p9DR/XInmTf4gLX8X/4Et/yJ/yp
 HrVZ8D+pwauKRig==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 1297C80010
X-Rspamd-Server: rspam03
X-Stat-Signature: 979o6wzgzjepuzn4pq1rufpuizac1gyo
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797273581-160721
X-HE-Meta: U2FsdGVkX1+VmnH+9NQpoL23pZlSO39+oEKdWgZc+glAPZpsmCQApnedCqqu9tAxBlu89J0t/LrqLgXfXOKXTSnN/1C2efF94QTy4Fd/xr+yQy3GGpjZ0J6EgE+ExFmaPgx/KmRIpIwVsSMKJIdZWT7qvLg7V4LRhBoPTS2af0vkxJJc2fMyLTxhe/V6do3MyQiTI2CoD2fAgCM7r2KVfrkGBrMA7b0ef7QpR9O0lvH2i76AROMfsQRKNMVO9G5ssmfVfTCfhBssBWbV+OHHYA5U0Dxo8WAeLgW9nUemtHvmX9/Kv9obKmqqMoU+0K9MQ4dGT7xZzwp4N3pdkesnEqZFh3sbNo7z4cpDt1LKugmwXawHYmxnS66K0yOL6wQMc0uQXD60hoCkRlFljiZe7Oe0EruPYNEcBnl1mGhybhqcyYi4kDW2U5WCO16nwrlom0BBBHbfPGlST7Qg+Kur9910a3RGYd/0Zt1cbyBoiyxN1VM3KqZiiCOu2IGuGY+5gYg39r7Bjezbk0B3a5noDG5sJ2ljY6Kf1m20KxBluUqb3pizen2QevNQnx/2Tua2Nwi+7JtVJufFLAc55tKGi6OWCydbfKSJBwRi69EGDWNiY9DweGXG3y+zebLeseUf7qrRx75tiYAPQdlBiEL6sACgYFm/DUsj3lzUDwXhQat4sSfRnt1an3cHAQO5tAbttoJDRr8bQWkFBWULH9OLrgAHBR7ua8CqYzNiqsVKA8iQRLqVcFeowluU0EUKz8utx+lYEvC0tw+MxD8BjnB6YsM3XLH/lraLpQLyGB1TGeqqJOE5LWxtBKSOsQ2ew/4VHCLnpU77MnfXLGun/OGs3VqcX20pByWib/ZwWYVoggxNaozBB9ae4jRCAlsmFanxtFjU+W1CU4sMn954zh79T3Q6mByUe+JEwAFw3puMK4iiP2OzeNpzvSNDkejPKtVWoovetKl/xe+akiHGp7G
 i64DkIi8
 Pfe3e6TtNXI6/uIEyPRZRewYh1n9n0xNsAUjfJBhtyUepjPQA1kMOkxlTtJMEMkxWSgmhy8Jte4QY2XXaqBTURKkUOlsBIDKBmPT1vZu13w6OBudyp8dFeG+fYHfgMn988j63zdh5ZK7A8CQqAr0aaIrTjmWVoYMytXdiD+TAqIS+XuEloq6jAghrCxq2EjSTsQo9tbtYAsaZ+v7pAAT0Ox7SzuJfDtKgapwqJjbHqQK+BPaN3+yIHLQjCSIGlW0sulBH6HsENl9/wp0N9bKi4MCBwda26R/DT1PKF/hBEfS2YFEwPib3vWal/N55DgEMtB9UZ8pxFUQYuQR4oC9+IHX2TiSGTuGgBRopY9tOpuuQcIA+UjKkAItdgrD5ITNDdkgmrg8JcW/h0hc4G7ankfU5ohX5DMqJnrDqpM2huUnt8RHUOQw/uU4K0u9uCNjgY9IY+CYwMhTQjZ6YRGxvt8JsQikmj3xqcaitq63AcJDm+tYhbxblg6DVBIbZ5lrHuQpxu3G6yY9hc0M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

namespace_sem is taken by everything that changes or walks the mount
tree. Nothing copies to or from userspace while it is held: statmount()
and listmount() copy out after they dropped it and seq files copy
after ->stop(). Let lockdep make sure that it stays that way.

Note that bpf lsm programs that can sleep run under it via sb_statfs
and sb_show_options. If they read user memory lockdep will splat now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 25e196c05126..7f15b4f206f4 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6481,6 +6481,8 @@ void __init mnt_init(void)
 {
 	int err;
 
+	lockdep_set_nofault(&namespace_sem);
+
 	mnt_cache = kmem_cache_create("mnt_cache", sizeof(struct mount),
 			0, SLAB_HWCACHE_ALIGN|SLAB_PANIC|SLAB_ACCOUNT, NULL);
 

-- 
2.53.0


