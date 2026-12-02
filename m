Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6E1F606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2aGWiHf
Received: by kanga.kvack.org (Postfix)
	id DA0CD6B05C9; Wed,  2 Dec 2026 14:35:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D77906B05E2; Wed,  2 Dec 2026 14:35:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8D516B0628; Wed,  2 Dec 2026 14:35:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9A84B6B05C9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:35:07 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 25D101C3BD5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:35:07 +0000 (UTC)
X-FDA: 85500046254.29.49E99CC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0D55C40007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:35:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i2aGWiHf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+me.amir.fyi@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+me.amir.fyi@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796240105;
	b=J4mx+DMpQsUYOuX7TT3qOKToX+I29afPBCfywJFKhpBOd/Uy7jps5j0HKWpI2Na2W392Qr
	5CpVZDXpiHQ8mspGbOPWvQh0mfMxOm+PZ8rmJC8vuoIViaeFGWo0tp9wooqxw2ZDwwCO1n
	xk5ZV+h5DhwdSkJPHEKaXFL2tHJhaV8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796240105;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=1ExXS1UxhIPH0wCjHRjFtaUwEdgpBT7awKaBmmDXSe0=;
	b=Zeoc8R5qEdiQCOKXZoADLurDj4Dey211/WZiSzVSy/2H7ZKzNxanppzVyJKiuHUEH376rO
	UD/1MBWpuDy3+puc3AFdBC82cKF3UuIkltB5m4Xob/27f2atr/RybmB5k0F7egmegd7x09
	Jv4EY5nlNAFhN5K/3xVF++mpgLGBAGY=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i2aGWiHf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+me.amir.fyi@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+me.amir.fyi@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9080161808;
	Wed,  2 Dec 2026 19:35:04 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796240104;
	b=tD6XutyM2Ui+rXgJJy7T/kNFDiU3IiDrMRWCwyZC+tQ8ImeuF7wvbmYQi2ovtP8A6kRv
	 MlbqVC1YLh+IfFGvOXJo2pLPRRENck+go+fub94x5RbvG+ROlkC/ef5LXgn8kKrI3gtd/
	 6zDZ1mqQzZykOFTqIYbUSUoGsWoVLsKysBq4CLC/9yn5Lxi3cziFB53dY0JFtWVvPtjLt
	 kLdabxoVWimnRrwIz285LHtRjjIT9IXH+BnpBaLNCacAaKzS+lBqPB8Amhnkpt+FAHPA2
	 GSLTHIo3kuaERbVHv3XzOMQ1o2SlyuhjI/87NBH0QwZ3YmIM4o+3xAU7syXqXvStumA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796240104;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ExXS1UxhIPH0wCjHRjFtaUwEdgpBT7awKaBmmDXSe0=;
	b=dkh2skR2QqObHo+qkZW5FR3Ltwg4wjPiJMUF+wdRBaHweLC87uq9onK4/AEEZjRU+6gd
	 onp7+y2BC7YwNhtJeeTvk9ci+xzrmjq6VNRR79ar34sCW4/Lz80zdjkZfbfpazWgqQxCE
	 7A6GRf/iPcTevXe6F8YrIyPkejiqo1avcggVeKq0Ph+F6zS5ngKhYyUiLjTfA9Qeq4APc
	 mF6khVZ7aIq2lSuRk5ZfV8MAVURXFWqYP2gJA9IUKu5DK97G2szjHEdcfksbHNxtHxjKS
	 M+zIiJ4HBwvDiOQDdUSHbrRQ5N+VEPMz20b9GYMJr4Uo1OGvi/D+igC+GD/1oRCfTNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98C701F00893;
	Wed,  2 Dec 2026 19:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240104;
	bh=1ExXS1UxhIPH0wCjHRjFtaUwEdgpBT7awKaBmmDXSe0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=i2aGWiHfkX+B2LrpaqxoFm2QWxtSIs2cpZagK7Y8LUX9dSg+LJDwrYF2H4BrdDJ/i
	 DLHHWc+f2yqOtz/fgQC8d76oiP7gXBwMeDP3nvseTk/+qOgcxU49SlWPNFSSGBiqxN
	 k8+f+atlrA8inDieW2BcpYr5LpP/5nrh2KAzgwQZQMlfWRF3R3mYQM6fn7W3XtDV4D
	 EmrSssU3C3WUrTJHsSqO7xs+ZqwGujpbo5b+NZwW0o6hyWcxrsrhed7alpiSbnFjMa
	 my3mdQqVLPhwRE6KwACS8ldI+QijZL7VuCXklO28+VgVJz4QApYGrFKiQckMkihax6
	 5FxEX0AsqnAYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E76D34F5FE;
	Wed,  2 Dec 2026 19:35:02 +0000 (UTC)
From: Amir Hosseini via B4 Relay <devnull+me.amir.fyi@kernel.org>
Date: Wed, 02 Dec 2026 19:35:03 +0000
Subject: [PATCH net v2] tcp: avoid table_perturb overflow on single node
 hosts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBCEX4Xs2RpaQIIn3sNwaMsiq/xlWxoJ4
 d0FvHucyTffrOCQCR3coxUYAzkahz2oSwS21cMTBdV7BhWrm1SxFN5OYkL2MxvxDr3uutEKhUm
 NWWqKQhnYpxNjQ59T+4ABPVS/0s3mhdYfwgNryfmRl/M8yBP+/xOkkKJGxNzmadbopNQ98bVZC
 Kpt275iSodwzgAAAA==
X-Change-ID: 20261201-tcp-perturb-kvmalloc-2e3de54b992b
To: Eric Dumazet <edumazet@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Muchun Song <muchun.song@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>, netdev@vger.kernel.org, 
 linux-mm@kvack.org, Amir Hosseini <me@amir.fyi>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796240102; l=3685;
 i=me@amir.fyi; s=archbox; h=from:subject:message-id;
 bh=GKbDYa4hZsbcCtmXQRRjMD47MzoBLPoozfRqzXsCNHU=;
 b=XQAGh0uO4RQeC8eH5d/r+OJvRxMvNR5xu1ky9zRVKI/M4CnJs70Y6/XC+zeJJrPoEb7hrY7QG
 VCElL+nuosjDgcex7k0S8tJjh1TBkKHP0TMQ4CdnxB1Df7EO3p55GTT
X-Developer-Key: i=me@amir.fyi; a=ed25519;
 pk=YmuzvXl0k+J8pTqIG0kjwtCeJ1ggyIgBHm2jFmzNbeU=
X-Endpoint-Received: by B4 Relay for me@amir.fyi/archbox with auth_id=1620
X-Original-From: Amir Hosseini <me@amir.fyi>
Reply-To: me@amir.fyi
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: 95cpybpuhgmbkqk3ow9c78gotcqdnw4g
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0D55C40007
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796240104-414480
X-HE-Meta: U2FsdGVkX1/I4Aovlh3MqpsZzgWU1MNQX96NX2hBQ/FNQwaEN1ZnYJ8sryvMLtcs0JqpJyEFvtE3KbcakeQ/cetZtcAmFOoK2W75Lj4SSstUGxD7IHX6rFcsnOfXGkt/qHKphptyhViGOpTx74jqrHGIudGoVkFXOf4/32KUOZNi8/50wsVlA9g8CvcN012Igp++U7DyWu3ekcpbPTCxUoti0fskwLoV7XtvVlNPo0S+H3slLSNPV6PbDeXWZi0049is8EIBjNTap6XZTKNMRHLX/cUYxReRzezg3fB3HPAzJzxcoGOloSHDsgKGkZv09JP3sU0DnlO0oLOfLcp2tEWsyywmfyPFkt3MnOXwQJOEK1hdLYY28xB4XP9DUkNSHThq+2zx5cnogiutJPQdgQKc7ZLdPD1ITrmAzFnq2aVooK2EiPdn6+tZqA4so52DWpwbLeG/vSJ0gM7FewvCv74Ff2xW7gsDVI+wiRBwC6GP9PX6aGCcz+apYlIVLx0dvszGhKDt0vZuiaZgJLw8oJz4ZZLCoWlnVeyIWzoH+TI8uFemSP1I8tpCii9XJ0zBxcud++NhOpvxRvIIG3ELTB6FT1xvDqyoGz2alOkBX3G5c7Ay9r5R2xySgYiimxEcZM+qSGx10n2D4vuYfXjvDjmY1ys5Ui2rm93g+Dg1m9Tx7zjURUZAGGCmJaNz3lrjGKGghLNcKfrAYcAhgKSvTJEtMX4JkRJ3BHguZy1VwYT3lo0CaS4qUnqYGGKKcLgjV1f6MWD6bVqozuBN4+m+DPGx90iJIzFxhhgOGNWMIx/4ii3CbdSdrR14L7U7g6+IYwAlhV4abXyDbdtNqI6FUSTjedjHdAQG1My5q8BNP5NMTb1Z/RVEBkCsF8SMMDGT2lInDU481phGGvOZGE4ZewoKu/OxudRnrs1wIQPBOqEtAacWipYQBmNaiRU5s+JxS9toopzY/EpPlbRm0nN
 vyGrSCom
 Yhx95+zaHmdsK+QXkXdRUPiUgSbC3wcfQrdzH0e0b8gdt/iLt0xeeHsVFpEEduWlA0M5fywfkGCCdZmiBbkbC4jkmQ477yQbeqMb0BAbGsEFZ8TTfjYt3vA1D/3gairvqnKKySZ4Jx/8VI7DB2CpkmIIb5Abg4z+DAgkhiG4vT4JPUeA1dp23i6R/tGTIskFDwEoXG6JN/fwX46oZKue5/zN2OrX/amoLk4S23TI8Jxzly3SidOLP8e79vm5Li2opacoIdwbfiG+Ydq76Bw0jME3i9x4k52ztrhxuR738t2UXSNk7m+0iQHctVCFWy4Jy6O+kjGvMV5SSoP5pgH7GEK9WfLzG8ws2uC129TW7MAEyEZ8h69eudOdp8tbgFxOwK6257ksVC9VxBRU1qeji+4y6CNhxYBXjcohfuZxnoY1//31HPH+//lCxJKDjfdVz4QIMkDEBAk9vjhF4JMQk+VHLxh8FA4BsvRGRdT1BLc/qh38ULdyJR060cob17mF5zJ2GQ/XMqfv7JUmZ8UEYo5EPp1Lpah43WLGcMy9HpnmwOrsOWVzDHqwE3kFr1flguHuvxrXhZVejuLWMAL/Ef3FQEs0OswwmOyEYglGI5AeDdcHlyrFtxqR3Uynwlv5i4j42ezh9vGL60QigzCjHf8LbzJCGpcO6ZHEeu51SWFUOxVH3o5LHWJ45EtN6/J0KtRzPNSsc6czLL37Kf2FmoqDREc8x1Bwyd/994RVdivqxGj7IZ17vBo0ShF6iIkhJjGl2NKo6AIYIvyqhQHjnzANa/c3IIu0VK5uyrVzX7D0/dAGbiGH50C205SxbdrfEYHqiBZwiqCFGEk4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Amir Hosseini <me@amir.fyi>

Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
allocate table_perturb"), table_perturb comes from
alloc_large_system_hash(). On 64-bit hosts with more than one node with
memory, hashdist is set and the table comes from vmalloc_huge().
Everywhere else it needs one contiguous 256KB block.

When that block isn't there, for example after many HugeTLB pages were
reserved at boot, alloc_large_system_hash() retries with smaller sizes
and ignores low_limit. The caller is never told. __inet_hash_connect()
still uses all INET_TABLE_PERTURB_SIZE entries, so the first connect()
writes past the end of the table.

I hit this on a single node QEMU guest with KASAN, using fail_page_alloc
to fail just this allocation. The table was halved to 32768 entries and
the kernel crashed on the first connect().

Switch to kvmalloc_array(). If a contiguous block is free, the table
comes from the linear map. If not, kvmalloc_array() falls back to
vmalloc(). Either way the table keeps its full size.

kvmalloc_array() was also proposed in 2022, but
alloc_large_system_hash() was picked because it spread the table across
NUMA nodes. That changed with commit a06157804399 ("mm/vmalloc: request
large order pages from buddy allocator"). Now vmalloc() takes the whole
table as one block from one node when it can, and only spreads the
pages when there is no such block. That is the same case where
kvmalloc_array() falls back to vmalloc(), so NUMA hosts lose nothing.

Fixes: e67b72b90b7e ("tcp: use alloc_large_system_hash() to allocate table_perturb")
Cc: stable@vger.kernel.org
Suggested-by: Mike Rapoport <rppt@kernel.org>
Link: https://lore.kernel.org/all/aw7fxwCeHX5jFYW1@kernel.org/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Amir Hosseini <me@amir.fyi>
---
I also tried a 2 node guest. When I forced vmalloc() to use smaller
blocks, the table was split evenly across both nodes.

The low_limit loop itself is fixed in a separate mm patch [1]. The 2022
discussion where alloc_large_system_hash() was picked is in [2].

[1] https://lore.kernel.org/all/20261202-mm-hash-low-limit-v2-1-44a8d2426acd@amir.fyi/
[2] https://lore.kernel.org/all/CANn89iKeOfDNmy0zPWHctuUQMb4UTiGxza9j3QVMsjuXFmeuhQ@mail.gmail.com/
---
Changes in v2:
- Drop the NUMA branch, use kvmalloc_array() everywhere (Mike)
- Explain why NUMA hosts keep the same spreading
- Say that alloc_large_system_hash() ignores low_limit, and fix the
  hashdist wording (Mike)
- Link to v1: https://patch.msgid.link/20261201-tcp-perturb-kvmalloc-v1-1-deee7c745fa3@amir.fyi
---
 net/ipv4/inet_hashtables.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 860145d810ed..59507d78b42f 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -1310,12 +1310,10 @@ void __init inet_hashinfo2_init(struct inet_hashinfo *h, const char *name,
 	}
 
 	/* this one is used for source ports of outgoing connections */
-	table_perturb = alloc_large_system_hash("Table-perturb",
-						sizeof(*table_perturb),
-						INET_TABLE_PERTURB_SIZE,
-						0, 0, NULL, NULL,
-						INET_TABLE_PERTURB_SIZE,
-						INET_TABLE_PERTURB_SIZE);
+	table_perturb = kvmalloc_array(INET_TABLE_PERTURB_SIZE,
+				       sizeof(*table_perturb), GFP_KERNEL);
+	if (!table_perturb)
+		panic("TCP: failed to alloc table_perturb");
 }
 
 int inet_ehash_locks_alloc(struct inet_hashinfo *hashinfo)

---
base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48
change-id: 20261201-tcp-perturb-kvmalloc-2e3de54b992b

Best regards,
--  
Amir Hosseini <me@amir.fyi>



