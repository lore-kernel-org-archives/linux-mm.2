Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0407A606A332
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 05:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nywG2Bhh
Received: by kanga.kvack.org (Postfix)
	id 1E03D6B05B4; Sat,  5 Dec 2026 00:45:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B86F6B05B5; Sat,  5 Dec 2026 00:45:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F5346B05B6; Sat,  5 Dec 2026 00:45:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DFC2D6B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:45:39 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 82208C02BA
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:45:39 +0000 (UTC)
X-FDA: 85508842398.02.BFCC91F
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	by imf16.hostedemail.com (Postfix) with ESMTP id 310F7180010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:45:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nywG2Bhh;
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.139 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796449537;
	b=gLvbr+V3RsJpJKKnGw1MvFiD9J+yNfAP/xOJH+/uCt1FYIgFY6OxIMcp9W1Gz6GvS1Qg6z
	6WIgT+IoxOFRs0In+wmD6Py1w9pb7QvKu1NJcHp7dTi0lppwQjmESjrH5UG4/P71F2OxJC
	71bC+jx9Eb+AiVZAVAQqHQGUXd3yAw8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796449537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TuH+pLdbYcDndspOAZnZajtS1MVQ0wtwIVReSE7Ybxk=;
	b=LKU1Q0t/UguHhGF88Zqa+yBa2LQi/WiYtxNvTEvnQWNQl8TkdUhnzq6Ao72T4xG21TKjNs
	J1LiQiUHZiSkuRxijqaXaqEbM6IvYVzmpIvmD+3NSFRa6KgBRw//niLQD2eMsJ5Qp9HJZX
	cdhFEis+AuTdZjmU1clMrZSSxwsiWWA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nywG2Bhh;
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.139 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=/WRgyt+wgSGy7kT2w85Eoyx53OInT1wmhKe3dRGvKrs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796449535; v=1; x=1797054335;
 b=nywG2Bhh3tBmy4UTm7WA80QAwD83JYanm0/OZJMUyYerD4KOOa0WNnMtMGcdMn1rGBjsFc5/
 d6BDpX8FfmUNNO+pRbglQDRhEjESgtAs0WVlOqdTTyySEKAnnbT43mOCFlR4C4TmQafK2OgcWxi
 GEEx0wFvZzefNd9ciWCuoX/M=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ed4b888e33cace84;
	Sat, 05 Dec 2026 05:45:27 +0000
X-Mizu-Trace-ID: ed4b888e33cace84
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com
Cc: david@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	vbabka@kernel.org,
	harry@kernel.org,
	jannh@google.com,
	kylebot@openai.com,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	aarcange@redhat.com,
	surenb@google.com,
	peterx@redhat.com
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during UFFDIO_MOVE
Date: Sat,  5 Dec 2026 13:45:21 +0800
Message-ID: <20261205054521.95611-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 310F7180010
X-Rspam-User:
X-Stat-Signature: qnzq4bkm7pj4pe3strn1pu9ucnjdgb7c
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796449536-616989
X-HE-Meta: U2FsdGVkX18QKXhA4uFIPSczvLR4RAL98EtB/378s0S/lNkOatG9E8pHQvNwcjMIPLbYrpadgRLWtmwcZWZ4qTsbN3Lehqlz+2OGQDHCB7D/WP3JB1agDif8YaxRkSu3BG81MkmIYzZWRSQcAMRSXJmuYAKyrBEXMjFBhC+Q0cuvv7S4HjB2ANVQag3rz1gJHA5Z0NYpvYvvKnjC0G8ibVUqBD2lQLuKdqNB4DL7BZMwaj9t0ZNjMnhokYVdaLPd1Dh9ZX3LA/MnZBtFdhUiquIgmrF/LYyvg2GOyT0TB3XID3uNxHsnCGPaTvQ1S42SWyh7jYOxjo7YBnVM7XPeL6+76v8bXBn8xkWI8AAWX1i8G3X6d3X+Ls4FROhvjHBnF8U4R/BdbHghjzwWD01u7IuSg6QYs6s7vxxK+UtgFhAAX8YHPstddNEchN+tTgBD6FFcHocp3yHv8fz0IaWAOh+UkVdtaRHXy+ipAjHBSyInBfEe+qvt7LL9mnV4oQrSG63IbSC/+5ONLoBnywcY8zGgBFHQYfJkT7CO3b5eei95RcIehS8OthJ7v1a79wp8DgNTGVAaV4lwdLZtGZQhunVDft7qC08qQ/EqdT5FXjiVCr5LmR1L1fE/MwtZ5ciI5tpAeFAgMyt+H/a/a2OFTK/hC/SDDiWFF+PcdUg2jgnA+/AzzIjgdPT43u+14T+ZmxwwwqutLvLlhqJO51kad8GaRnwxEh/gOhUR9cnZO6g+wtpZatEIFeF/O7gCoiQ4nMOvobRZuER7BKTIyr4+roGOnoGYAfDsOUMvPwI+oELFuyaIRpESOxKqACZ38synUOKYs/6sksey/U4wNFFQ4wMGqGA4UM7iSVfHZzw7yzkukaHyUtqww99/sZn2lG5hzBWjstyh2lXMMCaCwX3H9Kn98Ru9/xgJ7CIAthbU2CN/9JgTNybFsnqSi+lxZhHK+syK0vVysumgsmNPqcj
 zuyMO0u+
 lAz7C7X6lrctAX+qKOTZ8RvoIQ6o2dfBSdS947xDCSwg+++wzvEsZ+kH9pWC1KyTItWctbQpMbRFBzdEAbMktMKYM5i1xlTB4ND0O7E3FIit54U5mwtnFwL46cjQdkRsf75y2+eyJbdoKHEdCYN3tSSAm15ed8ZrSRFULLgI63H6fvAYPe7edKQ8QCFkrcgtMk1XpMj0rTMwDnqxXgFVNt0USu5Py51/q/wRysA3zEgxJhcoChSNJEGvor4hIQexvDHTq96KtNbIWAOVBoz0J2UN3UeGGVQ9trNDPgsJ4TqCS5f/9wghzVOqBSet8g8Url/6QiK+1p2cb5DFltsveXc8ufso9M8+GBKz9ZZDWQnuZm6XJKeLk1M9ppyprntKiFjUMIwug+nJnov614HY9AaLJbFo4J+xU6n8y5C5OV2TSKjUgs6dG4GzLSgvjyGxZNFqDcpK8pvI0/Meaq0sDQ8AHVpHrew1OJqAYF4eLatk/J/PTc9neuvSwhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, Dec 03, 2026 at 11:17:57PM -0500, Zi Yan wrote:
[...]
>--- a/mm/huge_memory.c
>+++ b/mm/huge_memory.c
>@@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
> 			goto unlock_ptls;
> 		}
> 
>-		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
>+		/*
>+		 * Invalidate the PMD so that a concurrent zap does not skip it
>+		 * in case a restore is needed afterwards.
>+		 */
>+		src_pmdval = pmdp_invalidate(src_vma, src_addr, src_pmd);
>+		/*
>+		 * Syncing against concurrent GUP-fast:
>+		 * - invalidate PMD; barrier; read pincount
>+		 * - inc pincount; barrier; read PMD
>+		 */
>+		smp_mb();

Wait ... we didn't even have the smp_mb() against GUP-fast here before ...
good catch fixing that too!

Just thinking aloud, since we now have the same pmdp_invalidate() +
smp_mb() dance here and elsewhere (and it's pretty easy to forget the
barrier), wonder if it's worth wrapping that in a small helper like
pmdp_invalidate_sync_gup() (not a blocker though) :D

> 		/* Folio got pinned from under us. Put it back and fail the move. */
> 		if (folio_maybe_dma_pinned(src_folio)) {
> 			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
>@@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
> 		folio_move_anon_rmap(src_folio, dst_vma);
> 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
> 
>+		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);

LGTM!

Reviewed-by: Lance Yang <lance.yang@linux.dev>

