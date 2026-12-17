Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4354606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv/rJajL
Received: by kanga.kvack.org (Postfix)
	id 814126B05C0; Thu, 17 Dec 2026 13:14:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C4756B05C2; Thu, 17 Dec 2026 13:14:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68C226B05C1; Thu, 17 Dec 2026 13:14:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3F33C6B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:14:33 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C6D874037B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:32 +0000 (UTC)
X-FDA: 85554275184.06.B886A05
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 135C2A0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mv/rJajL";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531271;
	b=vbQXyyPWKpelgKvhLf25oviv/eKNzK6gWsDxJQekzSUcp9bZw6bh5lvYQEttaCcmiCKvTz
	HQpgfL0kIzMv7Ev7G/pO1lhQanGLrAZ0O1IgGd6jEmZkUhzt5b2wIqdEqSygyG4U+v+si5
	fat+kul7HxeKvSsSu39BajYCOvcwBrQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xWJXf+Vn0hU972w4hVZVHHeGvrYciz6bdHVeEMMINYg=;
	b=Pb2xvb7ma77vLpTraETUiIEPTjHd+DvM/acZkyvgK4oSn32r3c5LBexSI0hmUwS23TLDV8
	YXdwgpdvPf7En5k4XAASVj+NyBWtY5d42KuhcK6S4ff0scw97yjjZgKsM2DWpROHbAHpSW
	msdn+O9Q9m00ddSm/qFKGEFWjBdR0gU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mv/rJajL";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9DEE460DFD;
	Thu, 17 Dec 2026 18:14:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17FC21F000DA;
	Thu, 17 Dec 2026 18:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531270;
	bh=xWJXf+Vn0hU972w4hVZVHHeGvrYciz6bdHVeEMMINYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mv/rJajLdPQ9q/g274B7/Ia/bx9z3/9fLhEvIO6xokuD3EqYmVpNGAF2/7xenSHt2
	 dWD9qQMsjgRXmNifEJWVCedGfCeYyJPMoCefnvMXU+32bHRtv5hzG4T2FlgLc97xSp
	 uJW/w/xFM66QzPxgstY0OO0bYXoOJm/hg82BqD8XP0UJ6trpVx+Nuc07wAB1+5vew2
	 TqEWej9rITAW73hbZupCXHpPdbT5w3iuyLjE8jEdziCrecMq3gK+rhJyYci7hiIarP
	 FC3GxkKPxH4IhaZEB7AvHtxZd7n5rmrxmBDfx6JOFtP19KMbeOuK0P1HJTAqTN9Plm
	 eGDk0H71phPpw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:14 +0000
Subject: [PATCH v2 1/4] mm: support PFN remap mmap actions on nommu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sashiko-bug-fixups-v2-1-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2334; i=ljs@kernel.org;
 h=from:subject:message-id; bh=3aAe/wb5eaD56gHyf7dhWu6ZpggI9s2uYi2IL6PP9L0=;
 b=kA0DAAoWz53NioHifxQByyZiAGskJnzI6dGjeNh/s8jPAoKxqRh55luzDUxhYHUdrbOk+AUG0
 Yh1BAAWCgAdFiEE5/QXv1IUVp6J0E9Gz53NioHifxQFAmskJnwACgkQz53NioHifxSNxwD9GIy/
 kU2V4dKvPCMomlHayYCQIIhhOskfhtsu0hxzqNMBAJluF486bXGdvzKw58HbzUHlug7tb1XGvW1
 CWzxoEzoP
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: guoyhpqh1ewenfogzw1znp3xbkx34ybz
X-Rspamd-Queue-Id: 135C2A0019
X-HE-Tag: 1797531270-791427
X-HE-Meta: U2FsdGVkX1+neePRQ+Kc4CBEgGC8Qhz2/9FShVR1Fp2pjHNlyWQr61IXQTYwFy4AumLubGEmzYCT+DGhHao2TwAo3qoVcN0G+QI6BnXsBTolkCCEf91g7BHHvaSn4JaWqDAjlN76TySjznItYyahLQyLyvtji8FfUarEBA3rNDx6I0Krzr3273ArDMYthjt+k45emJDGDVXnKVaNQkzKJJPcVs6fpF2XBxaqH4+4AWkYbdKf7FIaYnj3LQgEaEBb6xCbjsJ06lwAUVkvnQ7NyK2LstOtIpube/um+unLXOPbWpNnneFvxm3AvYXOmgG7ZOfFn6Wxp5Mx/Ny9pf/X7B/mBxyUH8yOGegrNNRzBbajePEa8wuHeuNGKkJhgQKm3Tv1nLTcJO1GcrzoAcmROTByIQ+MkfKzUvUqgHx/8X8CgNxJB2VeX2pqHofxDp6oXzjhs176m6GVR0WgDUrv9LxWBNHLg8Ytz/3ztmij0Ba0kOv3BG1hRT8/fVPjXKa/tcAKm8RHh993o/6VfmNfMl2DFSeQ7vPUwR01ou2rub3nu0mY6xChYYMv1esA8Pzhy5V3YhtDffrBuhkF0aEjKY8uXBdwsqPOvNUpaT+7aIMI8xtsf79fRjDhVagzbf4nliRDf6nnR5nTQCY5UbXdKbs6Z4Y5n3q5DS+xj3+Y+WGVYSF48hsV6E93ESojMdkHjZts94qXULYqta157QETf+8KxGD458wO1jJRWD9GQUk/SvblPjUCh343to8UqYdgkScJ1Y3qKoYhSAdHwpBMtHOoZ0cszVTY2Qyk4qX8YRMI6Ok3P3qmkbuLlbqBaCtVuabX/GXcBu0noUEFFY4TM/9vaAbgEy2eQGn1ZOu7h1S2IclFqdSWiP2HhQXeEflp7iD9XffFlTrtN2CdLJJM3MH1xXFluEW1B8NSKO/F1WoJ8sXb28w3YnRnchZWmUNbBcYYvN41WDlVDotoVEM
 d+kW8tvS
 p866UgVwpRPpkuaOvJKpj1Jauw+SP8UDSyfxoGcpYx2bzoCXY1SJo8gxGEWCI7D5WaP2kdDKX7ztCdkMnXRwV7vy5EDZB+jhhUegqSIqmdzJTq2a7VIPKayT5g2UlZEg4ftq5mzfQ60GEzh8CTC69eCkOcII9U1Dd5PouDB2AWzCs+63K2jIz+nQln3VhSWkyCX3ZWzuCoLm3Rs+qlSaag00DW0Duk31/7EQrY7RqnKxNJC3yD9uc+VJcqDJzZZuF+YWW66QIAKpI+IpxKmwzDa7xSZ+mrduS/BqczJjCL985mc4kIw64SLgoRhINNE8e2CYhL8SVf5Mr/amXDezmJ1OBM3a35MJFzwWjf5T4tL+pPbZl6idZO7yaqFcMKQ8xf9KmhHVENkoby5SjyJ3fG8Io93zP5RlsoJlKLW4A/tZ8p5lUgY2v7WwAzagJkDZ/+j8lvOIMsfL1JPB2Coc+yYMz+koXyXLSivsQ0kYVwEtbEtJXjSdvyuc1VKxJuqeuhuC/CWadFe7Q4ahITQayKv4ex5UOoBiSefG5rgWjGk9RyVc/21WUHL4lqo5PBNlHnthu6x5q5SEJik8tmhlLjs627c3Gqll5KviU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
converted /dev/mem to specify a PFN remap mmap action rather than invoking
remap_pfn_range() directly.

However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
PFN remap actions as unsupported, issuing a warning and failing the mapping
with -EINVAL.

This is despite nommu providing remap_pfn_range(), which simply checks that
the address matches the PFN and sets the appropriate VMA flags.

As a result, mmap() of /dev/mem on nommu, which previously worked, now
fails.

Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
and io_remap_pfn_range() for these actions.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
Cc: stable@vger.kernel.org
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/util.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fb..f918d4f47e2e 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1600,14 +1600,14 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	return mmap_action_finish(vma, action, err, is_compat);
 }
 EXPORT_SYMBOL(mmap_action_complete);
-#else
+#else /* CONFIG_MMU */
 int mmap_action_prepare(struct vm_area_desc *desc)
 {
 	switch (desc->action.type) {
 	case MMAP_NOTHING:
-		break;
 	case MMAP_REMAP_PFN:
 	case MMAP_IO_REMAP_PFN:
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:
@@ -1628,8 +1628,17 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	switch (action->type) {
 	case MMAP_NOTHING:
 		break;
+	/* Simply use nommu helpers in these cases. */
 	case MMAP_REMAP_PFN:
+		err = remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_IO_REMAP_PFN:
+		err = io_remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:

-- 
2.56.1


