Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EC08606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR+V+fGX
Received: by kanga.kvack.org (Postfix)
	id 94D156B05D6; Wed,  2 Dec 2026 13:20:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D65F6B0641; Wed,  2 Dec 2026 13:20:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7ECBF6B0661; Wed,  2 Dec 2026 13:20:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5D8646B05D6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:20:20 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 503DE1C39B8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:19 +0000 (UTC)
X-FDA: 85499857758.26.2EB5369
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8C9A5180011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:17 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RR+V+fGX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235617;
	b=TMMUI93B8qLiS5p2bTQ28OMODVQHhoxarGQSzPN8sCKph97vDy2nbhu+307o0FFI6Cw01Z
	BDiT756QEmxIoWoXtBjv88w0+rMCLgFdpjzE36UiiZKmhVtW/syM5kfOJ3q9Du8AkAQuP+
	xk7c+IVXpKtwtXbrqw8FZsWGCu742gA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0U+bEB9ttu8W+Uj089BUeFvdS+aNrBOxyx2y/z5M4nU=;
	b=0iQnHzV3pPFiCTWpIbIlIq6OQtt27ysqbqii/G6rHjTPbAwusk4Fm9f1LaIW/udz7UFWRb
	Is+3m11h67gXMnBUauuGsTQ6Fxu12eRkQV21jrMckI4agofk3oQmguzLxFAsGo27YuwGhl
	z+4BLHQAuz/nwPH3z5lVO3CNs1zYx7g=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RR+V+fGX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5C99620AD;
	Wed,  2 Dec 2026 18:20:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595391F0089F;
	Wed,  2 Dec 2026 18:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235616;
	bh=0U+bEB9ttu8W+Uj089BUeFvdS+aNrBOxyx2y/z5M4nU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RR+V+fGXzGCiJOSmrb4aKEiaf6r2n71Ok6KPHdeAyzimHwNLjF9swuZzQCP+OG1bV
	 UzCLYgVZ+4GJbwDbYWHSYkIkF8bmWPO5X9DmH99Q/ngkcwtI7VWPDBIAnqBHlkmtuX
	 qITS29zYHb+AKRCBn+zqXHgTFcv1/ADBFL/wKyYknz38VD7SDTXpiJ3bjQy1n9Fm1y
	 lGQUZgoVjvWkpYBGMWJ6IyOT+n6q1A3y3AyWmX0pg2bBWXoAUl/a39bIDLwpdSM2sk
	 QqaNkemDqKZ3kpPu5j1KkoYEN48u/Wk36W34OuxRGHVhwUjY9lY9tqiMpcXUJzsYkl
	 pgmBgUlDpXNgA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 02 Dec 2026 20:20:07 +0200
Subject: [PATCH 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
 soft-dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-fixes-uffd-sashiko-v1-2-a6f5a874334a@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Rspam-User:
X-Stat-Signature: aqcds4mygwpqno9o1nhuxpozaoijoyhz
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 8C9A5180011
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796235617-540961
X-HE-Meta: U2FsdGVkX1+6JTeEk4as538OrwAgpIjWQdQoLa5UIgPVoDIs2Q6Cb8ZKeSJsRItKc35Czv7jUvxAiLUWAOLzn111M6HSrJqZb0qWCCZftnC5FTowU0UX+Ap81EfBUR25vVtI0PsW7nC5iA0DXzx88yxqlCNJPvEGpG6pQV8lafaLkQUw4tS6ZWiuXZj8nWSYtjO9g//NMxB9sGNqv/VYrcN/pT1yeEubtMfn68QipIyzh76vi7pey/Wsp0j4IHBpVwUI1dS1rzYRTyknSxVWFZy3OkeQqr+kytvw2nfnnhtWnfzi/XDruTQewVljH/6rGvLgSJLgmNDZRn5D6a6fMyYIafZKO2d53OjkL44/ke6b/WGceZbdP6IIt38Sgothf6KhmQRoQKI9AoLVbPlq8Xz2ZZd4/IGN9z6JFvIM2RXPtCWUchSkh+Tzydqv9iWGQvhIXGzwLJER29jOyAsBuze/W7YqQ6dPx3EpTi2jFG7BpMimcCMrfKtpJHTiXrkTbFsTCdjkWEYZ3R1ZPEYh5mEcy7zmis6Du1ua0ARbGPdU38TmhZzi5ZgIZMXLnUPKD/Ib+QrR0ffu7uaVClKmunheLp04IuyO0j1o9JBEYGgtGcXZ2L7DCPyM1VR1Q7d9GE7TZuLf80BocBnzE1THTEWW2WorXUq8EqUjzdz1UYAy+pFjnJ2Eg7NjKN1289shMLAMBXGnhux5x8RHBR8oZrihzVy0d3Gsmw6GUs7ONhftLHVTLnH9fP7bGYsgyZ54U08jDLhZc3qWflA0seKwhobU5WDZ6/phAwMsQaGBr6L40hx/EuoaEzgsGro734AU1iTi7Nf79M0uqpuynKSL9iPSWpvu5kYkwgW76e24Yk2iL7ekXPvlFthPCj+0Ai2xewk3gBkjvAZwlkz2Xfn2gXTj5aRumN8itdDbXBvSboYj+Q4z9cJfxdtrmRHMVOuJCTaD+Y2hKFUsMcuCMud
 ori5AlO6
 cOS9dWpp6yX2/zOceJAGNw5RRA/HAy6tPcqJf1MzeO2LMqggRnUTLx0pK+YGbGfhQci+w4UChPCbCFEF63nS+yFewI9znfiTxQfUAFVaiyK9fkL4h7DpEStX9eM56m//fYOWdrqM5TO9ej2U2mEu8/V66dKG3Mkg4SVxokEkSexPVRly30SUbHrW4sRm3X5BY3TjgTClmeagplSr15dVDKp/RSVcL/qFFxQ26dYY2Q9EEOK6oiETXWN6AVc1QiUjhozwt4FQfjIxjyQfaPEROec6clrODy0DJts4JdP/vC9Y1Tr4QA/6OY2OP7Hh/8+O/ZmGERrMekh/fb0NOWExQfxRsTf8i7jnrqCm2dMrwUZjPQOLedxdxmc02ETcOD6OrC/QwTEaP9LI1cjSevnrRGOAmdwOdyaqsm84QbsClp8vvte/OMVZQzQCxsAhC/LFBhylGvRQvLROIC0vSTkNBYh5Odg0KlD5B4w2RiEmX9xkjW51j56ag+rgKKyMvpnYaGMmYTuBimo2c7PpOo31oKYz4QrNjp2CD/04NiptA6Smj78e1c4K2chDzJZtfhxngyGW7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for both
present and swap pte") made UFFDIO_MOVE set the soft-dirty bit on moved
PTEs, like mremap() does, so that soft-dirty trackers such as CRIU notice
the move.

It missed move_zeropage_pte(), so a zero page moved by UFFDIO_MOVE is not
marked soft-dirty.

Mark the moved zero page PTE soft-dirty as well.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-0c1c66e4-231d-4567-a40c-42243a875a5d
Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/userfaultfd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 772adff8883d3..6c5e5b0c7d784 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1433,6 +1433,8 @@ static int move_zeropage_pte(struct mm_struct *mm,
 
 	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
 					 dst_vma->vm_page_prot));
+	if (pgtable_supports_soft_dirty())
+		zero_pte = pte_mksoft_dirty(zero_pte);
 
 	/* Re-arm RWP on the moved PTE if dst_vma is RWP-registered. */
 	if (userfaultfd_rwp(dst_vma)) {

-- 
2.53.0


