Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72192606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKfFdTnM
Received: by kanga.kvack.org (Postfix)
	id AE50A6B05C1; Thu,  3 Dec 2026 12:15:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABC656B05C2; Thu,  3 Dec 2026 12:15:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ABFF6B05C3; Thu,  3 Dec 2026 12:15:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2D3A66B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:15:35 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 757151A0707
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:35 +0000 (UTC)
X-FDA: 85503323430.07.B29B4BE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id C6F7680010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KKfFdTnM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318133;
	b=RJS48fvtmWtMVX7+jkmUVnIS54idEJKFweWkfNaRdtJT9QZj/6I+sIdVTjHpt3Ksocju3R
	2vPv/5Th+qDk7C62IzM8rihe/Jll9l/MbQVO8i0DoGgGLBYkwoju54yaaAuN+hMePuU1HH
	DIcnZ8MvIyrfSUYmSW3CLzf+YAdcm0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m92/2ZNLv+gbTnC2Plv4FaLdDrbwbMNj5HTOHtV8hS4=;
	b=WBA1JIY4K06tL1JHt4GpPN8Um9rQtJ1sNRYpP21WXa/1uohvmIhvlr4b0oEwt90zx059t/
	tuTk7KnLARi0J0uVXtcuPooN3JD/CsZYjESIjTVmze8q9AV9ddMYzfqXnWIFASz1ig6ErQ
	eggjsJSikxbc1mmvXV2pyEcOiXGj1Ks=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KKfFdTnM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 53EEC611D2;
	Thu,  3 Dec 2026 17:15:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830A61F0092B;
	Thu,  3 Dec 2026 17:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318132;
	bh=m92/2ZNLv+gbTnC2Plv4FaLdDrbwbMNj5HTOHtV8hS4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KKfFdTnMDMb0JRzCaZK2V0dZJ9VBkuKw3iMko4vNstgn9QtwB/ley+5Io6sUfJDRh
	 3vt8xogK5yELS73EBPAiD9gLiyfRUecIhzHc5HdRP3ZHBem83Pj9K8FYV3aVXxyN8U
	 lklpu0g3MhEVH/MVcigCenl740Y6OyyN85FeYfcIaQJ2Lq2NcEYpAcIiyi7dvVTIio
	 VADMlXZ8WSpfcoSL8FtupGp+o0mDZrRSUfIUdrlATQecvdUuiTFRhza+S8UarKKcHd
	 B64lDVhgi8E2ZWlUH6A0gnoxsqyBULFdMv2sBLZLlc4JU/FSWux4i+FQpUjUzEpmc7
	 4K3SwTHCauzpg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 03 Dec 2026 19:15:22 +0200
Subject: [PATCH v2 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
 soft-dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: bnnbf4tpi7u1mwitafgyiz5rnyukxcu9
X-Rspam-User:
X-Rspamd-Queue-Id: C6F7680010
X-HE-Tag: 1796318133-105738
X-HE-Meta: U2FsdGVkX19oqO0By/AH/dWEiJ1MDyHZVfaXYaviapicynAucj3jUL64d4o12oW3P9f7e0bQSP8sSoJgveDSgmMRpGnRm0Wr00s4gs+RPBQHHtY8KXH1kaEz/12vDRbYET+WPNc3n79xjoOYn/IAxrFCM3SZ7hD0j2wj9/vbMQuoAo0DT0iml25HpusC6gLbF96FAzPB4rslv5cwMk2DwkFT0Kgs1E9yJOzykiRb1PJlt9UNTs3w8B/aJvNgvey/efanHtkoUrNb0K0NjGA5lziPVGjJlF6mZ5NfweK2WvlfJSeiOl7PnaTx9FR3FrrjoqTrZZdkbiZZ8w8ndhBxtpJEMC3FxqgaR53evVfjwwo7+9hxkvIBrRDY9ZJxlKzUatyRhrd0c75WdQHL7j1F8w4rzrqcBJ+9EK5zOfQUgnlk4BFJ7VSf78NIRDl1nBwFY8HsKzC+bgu0WfU/I3x1o8JnaSaE1np1475rPTQDMPLNeTsQYnRi33hlQ3LD8SuA4kSNvWQ4afqL5wkCK9TnODxRbLh6Xb2U+YVFn+6fIJynERAe9DJ5nvubdivohLb0SfQEHBJwsM3ALF7opkxaeTwxGT1KZl5Y2xu6bDDN3fcMD+PG6moNvtNYp3C6I7EjS8BxO/lVz8FIGba1h9fFwnOzPBx6m4I5PnEDQm6RcVrEHh7GV7UPHAangPw5sR1MoDZEFXwDUhuu4neyryj20ttsArQl0ymkWxD3XJjs7gre8a3KSEg9hTH0V3N7eXvhyNyh3wjDpxrNE/uvvIz7Tpdj3PBj25dja+yXyu1LVQ9x0XfuA/CyqwQYUPHh80fsrGqUzM5RcIU+91U/wt3Gh2ASWFHX5eO38PZ3TUXABh3hQ6pJKLL7PLGhyOmbQ4kkUSEGLs4bWJLGfvreBHvTTr0l54WDmhuIjUtUS3Skfl4KTVN2aK0X5if7hsgIpSG3/nG4QnNlwQpARL2dRGt
 6crtZVnE
 rCkPX1bXS/BIHTIaOtanB234gSc86IG6XvhiluxvGelNokJaEmrWhEIs9Oes5ddmnK2Et3nSzjfq/5A6/wWaAsBfhUB/uY6XDzz1RU14ikDV8BQW9b6c5bh1XT0Lhv64qh6OZd/8QfrhGZ9cmgJv7HOZesdRsBZw6Mi5r6MsISCHICTGjSxf9QDIKn6iEdJGa8NsHRoj75rvmRjXKCiZPi074cgvD8gXwBGo2dbjddXW+Cbhp2RKNe5Ta/2hfcQCm/m5bBboNmfFdGZIfv2j/4M2qP57P4TqigGjte2y9eNnLnUj+j6mHbuMQRmequaDsKiBFPkaSlINETLpyPZEiYnWLA9rhKyDiVVjjU6FVRfM3TOHBzlFjAig+rY9+ey7031bQy4flkjn6IRJ4goGZ7PglKO+KMnslOw50CPQ9eE2wRtY4LdzQcymKLr/4WUjpqMnAmexs8keaBmEci5rjX+KLZdbVCGl7cWZlAHBIl6tDlHxTsGyeSuNOlXmfb1d0Yf8eQwDjkK6clvlIWJn/sosppa6YieqvuaSFJVSrp3W9nnCzBgx/yXUmrNTBfJGfZif8f6jLJKAyuSo=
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
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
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


