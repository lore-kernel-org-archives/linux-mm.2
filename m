Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B2FE606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvRBlOOG
Received: by kanga.kvack.org (Postfix)
	id D1D206B0641; Wed,  2 Dec 2026 13:20:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCE916B0661; Wed,  2 Dec 2026 13:20:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6F5D6B0663; Wed,  2 Dec 2026 13:20:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 967BA6B0641
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:20:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 29BBF8040F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:21 +0000 (UTC)
X-FDA: 85499857842.26.0FF95B7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7B23440006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:19 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BvRBlOOG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235619;
	b=rsaR9z1qCmZGYxXts0fCTcpMl+ZzMZUKz+aalXMSuDe2SwWtUzgYuwyP2q1yLRGpMv97wO
	MmShu066Um1OMVGL2bKEZlvPzYpGdU5OirDIqGVqAGX90Bx9Gz4CwxJyC0GEoJ0UGHcofJ
	UcaIh+6cbOy9G2i8R5ZHO49Tl1JSqZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aKv0lSX9iUOpCj1jWKWUcQ9lEAHciLxQXo3K6Qpif+E=;
	b=oRzf/VurIJa/dLgRrbnXQDGV7RIrczj7S1aABolohK31JtmFgvOsY0MFV0mnpN+fzyyDN8
	8lq4qhIgN4QfUr31Obu4d8rums1mWruTAVz1c9dzRxnm3lm+PY0vlegYg+ddbE2Ar5Wldt
	QhdV3j0p8aKCwGaj3FVrdz/pUubeWi4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BvRBlOOG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 215D162457;
	Wed,  2 Dec 2026 18:20:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2F61F00899;
	Wed,  2 Dec 2026 18:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235618;
	bh=aKv0lSX9iUOpCj1jWKWUcQ9lEAHciLxQXo3K6Qpif+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BvRBlOOGrIBOey8W4U4nDDfFI0cgeeqjK9D8oXQaEOGY6bhL0xVXLE2Ofjmyw9UC4
	 PAO/811n8JXfGs4y4x9hB1rWH0sBnbzSfNa8UPrs5+VeSnsTVtFREOaHXPaw/Ws7+X
	 UYbA+gYn6l+MWAVXHcT7oRBscspnJ78Uk/5BAxbMe5m8MBiOjfXv0id92TZhKznJl3
	 Q2RZq53dyZVWbZW185WLVIxUv10IegSrDki7GdvhGZYKkOS2P3odfk/QDwm5VVSYjO
	 6dP3T01wIFQ3v/v9UUNX9Ez4hHoZ591+HqGohXkHhqU3RaVk82C/cYr65kq2xQwKW+
	 0Po/PsSGNXvkw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 02 Dec 2026 20:20:08 +0200
Subject: [PATCH 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-fixes-uffd-sashiko-v1-3-a6f5a874334a@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 7B23440006
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 97t9jgxjehqgrbfhhtu5zddsfibqq53d
X-Rspam-User:
X-HE-Tag: 1796235619-238087
X-HE-Meta: U2FsdGVkX19CHh/X+waMbecCkeWaVxlbIJ43LERgI0O6JStjzB7H6pBhg/dwpCpaXYpZ16MJ+DJEYyvmjdn3xlwdqvjs/Qwm156W7GGWzavxev5mWPld53OwuyqUDHlrxcIqmSecXdGKqb+6joouNiQMGKk5yWm2tA+tXkuiIhVPsI4WWF1kriWOZfpt54DAosTA1AoSQz/kouA/EqQYmbTuPH4KpzHsFY0cYPdERw9zTSaDku3du1+BDC8Opz7KoXWvwukUUMkT2W8vMGCcd+8wpC0Lm8EvJV7hlsJ6/hcT1exwCceImmBFs8NbRN3MMjjB0q4EVhbsNc52gUv7EZOo+sDeIs9vj+fTfMVZsG//QV9UhM0+s+h9NLbiUzJb/bVX8I+mgPQLRc2LSTP1zrf6hJpqzdldIe9dO43SSNxiXwZNz8HMJemKNQhhKJO1ajGhb8+WSSlnAfnaX+cZXW6IZ8QA2oQfeQpakVez4Q2sijiwmTh+pPVpjtNS9Dgm5V8OZDo3diNQ1eDxOv4yOUnr2KnMoD1kKqPji2uuNIjHhehfTvbybXd35BvNQpRoeHUZoIPkvPQosw5z2vBYgnGEqGQlWGKvO9+rzb1NKgX9uI4pPbIIlVFaZyufF9iQI+FqNGHDhb0RusalosFDMdsfClbLP2qj24kA4ioyJOXFCrlgW+ww6fEdBR1xiotmHurU4ql5kGAq5s+foR8RMj4vik6NJaFqpp30BTOHRNVWURjFeEVvfmIEyR/sBRKFAqIIZpe7JGyBMAVpzoeqcW54yhN3m/a/gvwpdei3rrBKTUG6B4q/aauSc6f3zzu7jD9c6ohYtR338RHltaVQ0+JqincB6Gsg7gWp91QILQA9HFjZTvYAHASbKBfaPJ7/shYvUBi/Z51Hir/TYAZ8RmoudqWvkcCLcHCay+/btJtXIWYIaJBr1Cjq3mz0GcMB2WKNBT9hIXB+/5PYnKo
 SDRGC6bP
 e59y8hvwrTvrd++vDXtF/MGu9S5r7Lr5I1Tnuzu1/bkgdOz/FnaAWoV91YHwwd8T+5LAK+ruklEHm15wlldj/H3akUVy9nq4pGLAeGO2KeJRAFL+CFSPEN57wMtnBObVz/o8hB5URO4ShVqDlEwMWwiykdy3+bze1L4xpxt9fCG8ow2TGsU3U5BNy7l3LFsUhIn/mJLjFv9S4Mbor++AKsKSneijOYin7vCYBToB0bMSZVJtqF4Vp2nzzkMban248faWC0PWgmM4ApqyXELC7dKu8UrNE3jx32HzEUvQYTY4y2cx6Cld8WhbHWbVIUzr5BRu5cnMONR66ZpS+C32JZ1Fl5AItpc62SNmFQcjWmXeC7Be1+yzssFwUhgtdsAan37mi5loGmV+IxokEHiN6TZ5x7vrauJw+E5qDBOr3OToHdf3GgHsbdrLsVfcZulk7OvhEjP8wqhMFUknK2HRTPhbt6g1VnyIbRdpe2YYoiHRzRtI5HzhKSvHVFuHRjRggtn829JcPathA6Oo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
mremap() does.

A THP is the exception. move_pages_huge_pmd() creates the destination PMD
from scratch and does not mark it soft-dirty, so soft-dirty trackers such
as CRIU miss the move.

Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
mremap() does for PMDs.

Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/huge_memory.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94dfa..f0cb8b0e469f4 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3014,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
 		/* Follow mremap() behavior and treat the entry dirty after the move */
 		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
+		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);
 	} else {
 		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
 		_dst_pmd = move_soft_dirty_pmd(src_pmdval);

-- 
2.53.0


