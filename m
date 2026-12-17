Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0CCD606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hSUDFR8p
Received: by kanga.kvack.org (Postfix)
	id 065456B05B2; Thu, 17 Dec 2026 01:15:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 015EC6B05B3; Thu, 17 Dec 2026 01:15:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E468B6B05B4; Thu, 17 Dec 2026 01:15:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C68416B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:15:50 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 40AFBC01FB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:15:50 +0000 (UTC)
X-FDA: 85552464060.21.533DA9D
Received: from mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2281B1A000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:15:47 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hSUDFR8p;
	spf=pass (imf19.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.100 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797488148;
	b=W/IuTQlw4U62NrYLdl3YWtBtWakrmdUqqTUSaXWhUk3q02xJ8JhBHHyOs0OiXt1e66Kec9
	sxPOAxt7bMPjxCdV23rbPwnZpiAU86FabFgRQdZArNHppd4vtzkYsYIZ3MIBA6nJmEc1yz
	NpyBra0/ux0cZLoh7OfyOBeGjN3HUrA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797488148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z8j2koAsjR5VLkUQH7e3MSyN15HjnnIDnZAk4kIfyqU=;
	b=IJrCX5TlJL2k+Dg9i0kBfQHNW3SjvaV81XE5s9wYzt0DUTbdvvrbkkCKU9zwxPh/Spjtdt
	045ObnPjKOsboYhtbOSiYG9x5BcN447leCjDssf+Ix0eNHvaI0FGEWNTWPy4foAV3Akccu
	byoh2T9CrQvH+LE8Ejq149rceeB/xvo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hSUDFR8p;
	spf=pass (imf19.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.100 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eVDPwLHbQMSqAYPO4CGxdSahotC8xY+HIMB9AQOWPDw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797488146; v=1; x=1798092946;
 b=hSUDFR8pVxihgERAwhKmN5TDwTNu20e4cRmGOU6U+LEeW2eU801xAGLf2l3WbgD4k4GcMQHo
 EAGdYvdV5JjBnqDBBJan9y/rZhk4VRHUCbJhc4Rp7btobI7riJ9RzjZprw4XCftdZe7FiEjBD/E
 cSzRHSLxFUBhN3hUwOfnoPs8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1613460a3e6866a4;
	Thu, 17 Dec 2026 06:15:45 +0000
X-Mizu-Trace-ID: 1613460a3e6866a4
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into another KSM folio
Date: Thu, 17 Dec 2026 14:15:38 +0800
Message-ID: <20261217061538.60478-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2281B1A000B
X-Stat-Signature: kxho183335mz3hynwswcygrqdirksom3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797488147-571690
X-HE-Meta: U2FsdGVkX181XaOjOu7t2h18CV8XN7nNuMIrgksObzlMmw5ut5A8Q58KJvtDOREJC5JdCmv/XrFpfG0Wf/39l9fQ4RbHqx11gyMqsYLcF/YupvIPd+h/qT0wGj8eAOEz7CwyGB9jAMxetoQw8lYdRONOOAtbk8lCcUuL/PSonA9fJLir7PeyRBBpU/decDStg+6yG/9J2k3J9yhCH/Ssmxsstd4ijqCr5ILtvxjSL6VzubQ99tmTmIQ+hv5OhQPCLB5+bfe56/XRSW+JnelGaWXY8OU63PIA9p5KqJDCxyX9o6GXEJEc5RajHe/km8CMCOVR1L6nUNpmHk0ybmG5PUP+9BxsVi49TMNc/7mO73MBBr0gDSBbpx2JhZQwn7dBYAsTqvJiL/KRGIC5ZWdtE/mcbLvlKvxBAJ2tpZIjY3MMd8p+ODEl6L2/j1+5Dz/7jT2YZCXJZ1Gxvbp7mCiOomZ38UuxSOSv4RLKr0eU0puMi8x5t09tigq9W602JbUbn736r8ObGeQ/ozoE82bP/E0Qh/qt+O2pJUpmYsnUEJtMeq0ESCFGGmW4KwwzUsp1rG2UAeu+NjVdnvz3QzUnaIIrZNUFvv5KMNpvOYYSOKuVUagEa56vt/SNdgIwRPqhYeTfeQAXNauLOjYpkuQCaTN9mmTatG33dWfcokPtI2ntvAbmwFH+FVTy3m3gL4D7iWXb7aiwbQv6sgD6SVREDdtjTdyQgU35O9pZ28++jPgmys5Mv2okYnAU2GCsi/n6nePL+cWLn4ZReXva4X99crvj2bSsfoMP45F02sBnKtYHzh+rVo/Bpw60XTsnNHsIbIAAsvxM132JRdkfgJDISA068vftDTS42rqzRQ7FGnJgGJDKYKnIqVubjiMHWQcHCB/hGbK4HQTw2pYDOr3DhGCt+5Rp1MnlCM3noUjucc4iZRmtyhWaDUv1OYticnQ8rSk9IaTMZDizr+UqVya
 wFuBx7/I
 Dnz8yVTpmPq991D/PkcsgN3e04z0bXoKfgU7pRmrVdKH4bmUVI8NxlVm3lsWG8GEyXIY6490f5x4XdinQhkZX/dQXj0vaaSRNf7Q6eUCjW0rdmDmI4StGKj9dW+oVM2X7QeU/wTvwsQrLorfwUSUaYZKFQL92WchQjMv1EFKGIYb4rL6Px2C2F9kefrcOqHZEidVmo4HlTIKrvQJbE5rb70HGsmdHua/0P4tjLxj26/3+4oXSjHz4MUoVSDKQR+7Ub+JwGVcbnl6uZQ0G8h5PS/9b0ZeHBhRldbdIosjuDJx2bqznaEATBYiIhz/6JTHw82Rr0G0nZ1BV5pvxh3fCzXhBeqklkIyS4IK/sw1Sd3GkNhGKjU9kzZff8A/k1Gc1GvDsTl4rqkrYkagM53iD+Zn1Ac0tYj6qk+5fV2XqIZALr3JS5uvOzAZbgG9OdBIAW1MsPf4cNJwi9PtMPplfeJX2BIUmJX3iEk/tmuZYllQJ21S46cCTMa+B0vANTWvCdr3ugs+6sZp8FmcSEgx1J1HWqngCNYX39oaRZpx4nP2bRXo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:09PM +0100, David Hildenbrand (Arm) wrote:
>With merge_across_nodes disabled, stable_tree_search() inserts the stable
>node of a KSM folio that was migrated to another NUMA node into the
>stable tree of the new node.
>
>If it finds an identical KSM folio and the migrated folio is mapped at
>most once, it returns that KSM folio, so the caller will try merging
>the migrated folio into it.
>
>However, that never worked as intended: try_to_merge_one_page() always
>fails for a KSM folio, because it has no anon_vma. While that wouldn't
>be the end of the world, cmp_and_merge_page() already removed the rmap_item
>from our stable node.
>
>Consequently, the folio stays mapped without the stable node tracking
>it, so rmap walks no longer find the mapping; it can no longer get
>reclaimed, migrated, ... Further, the KSM statistics will be imprecise.
>
>Reproduce in a VM with two NUMA nodes: merge two identical folios on node
>0 and two on node 1, zap one of the mappings on node 1 and migrate the
>remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
>it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
>fails.
>
>Let's fix it by always adding the stable node of a migrated KSM folio to
>the chain, like we already do if it is mapped more than once.
>
>This has low urgency, but let's CC stable.
>
>Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Cc: stable@vger.kernel.org
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---
> mm/ksm.c | 15 +++++----------
> 1 file changed, 5 insertions(+), 10 deletions(-)
>
>diff --git a/mm/ksm.c b/mm/ksm.c
>index 251aa801483d2..58490a1a0e5e3 100644
>--- a/mm/ksm.c
>+++ b/mm/ksm.c
>@@ -1975,18 +1975,13 @@ static struct folio *stable_tree_search(struct page *page)
> 			new = &parent->rb_right;
> 		else {
> 			if (page_node) {
>-				VM_BUG_ON(page_node->head != &migrate_nodes);
>+				VM_WARN_ON_ONCE(page_node->head != &migrate_nodes);
> 				/*
>-				 * If the mapcount of our migrated KSM folio is
>-				 * at most 1, we can merge it with another
>-				 * KSM folio where we know that we have space
>-				 * for one more mapping without exceeding the
>-				 * ksm_max_page_sharing limit: see
>-				 * chain_prune(). This way, we can avoid adding
>-				 * this stable node to the chain.
>+				 * We cannot merge a migrated KSM folio into
>+				 * another KSM folio, so add its stable node to
>+				 * the chain.
> 				 */
>-				if (folio_mapcount(folio) > 1)
>-					goto chain_append;
>+				goto chain_append;

Hm, what if alloc_stable_node_chain() fails?

We'd still end up removing the rmap_item from the stable node in
cmp_and_merge_page(), leaving us with a mapped KSM folio that
rmap_walk_ksm() can no longer find any mappings for ...

Can't we simply leave the stable node on the migrate_nodes list with its
rmap_items intact and retry on the next scan?

Cheers, Lance

> 			}
> 
> 			if (!is_page_sharing_candidate(stable_node_dup)) {
>
>-- 
>2.56.1
>
>

