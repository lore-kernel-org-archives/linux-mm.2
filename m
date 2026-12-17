Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3295E606A339
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF+mqxNR
Received: by kanga.kvack.org (Postfix)
	id 10E9E6B05C2; Thu, 17 Dec 2026 13:14:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C2FA6B05C5; Thu, 17 Dec 2026 13:14:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC9016B05C6; Thu, 17 Dec 2026 13:14:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C12A36B05C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:14:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4FB2EA03C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:37 +0000 (UTC)
X-FDA: 85554275394.09.C2CF90E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8B83D2000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IF+mqxNR;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531275;
	b=8Qvrh5o+A0E4nbkbhCNNn/IyV6oFsu9cgWy81ps2j5i3FwbmxEdO5AIcF7OACXjMKxisQh
	TflS7glb/DZCzveswHloYGIsp7mZeF8oLxLV6pOdiopqEV/uxjn3CExRxgVcDS6R2PJNbu
	zoVfj6o6BU221tZGH445LBEE1gLbC3A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531275;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XkvPj2PO99yckwgjt0NRH6WParhSvNJWiArgnnnsMvk=;
	b=VRamPgPpGWptVrhezWYUpaxgKk7YVOvw7GJoR17N2aRJEOV6gYn8pcr+2mXC6QwxKhbPJI
	iqEzhMVd7mCUV/gCZLpxwAiviAc6yQw0Y6f/1AAUsi1M+bvKchAIUgSyuImNNPwoDdeswr
	fu2EUbfMNs6EcQhs21P1UzWl+edRFbg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IF+mqxNR;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21E6962033;
	Thu, 17 Dec 2026 18:14:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B537E1F000E7;
	Thu, 17 Dec 2026 18:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531274;
	bh=XkvPj2PO99yckwgjt0NRH6WParhSvNJWiArgnnnsMvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IF+mqxNRFyTrCSr+VFsE2IiwfWAWMnHrpbNLdr5h1Lk87ScEG5TzRcyw1g3F0TRKX
	 QnC9NcFa9MoN9nft7opnSM+YEWHVXve255XXba8bRnpl5svvfp73SxR+Pl7NEYyzGk
	 quDykgpg/iZ+wqEvlJp3xPnYp//yP76s5+hQdtEF7RpwyjAMPPaaFJytpMoQj0ONO5
	 33ubi9B9//2Ncec0G7rKFapzlKRLq7DRnIsplE7sW3TwTouQVJS3dlxSxgDJFgiOgy
	 upo2tiknOvjl3AD+JCqzbJYZMnSgeKOKAYKpUkXzz2ZrzP6e1bgu0usRF3+3/j2MjZ
	 9AbPOZ4JBgpyw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:15 +0000
Subject: [PATCH v2 2/4] mm/mprotect: do not add error to page count on page
 table alloc failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sashiko-bug-fixups-v2-2-87011d1a841f@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=ljs@kernel.org;
 h=from:subject:message-id; bh=FBhra+d6ywhKHmjNowOzWIrCLYt+ug1nYo//TQzqkWU=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1GqUVoilVYuw1C6VkIi4wpxmdI3t4vPJC12yV5q7L
 15txfaho5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABP5ycvIMGNh+/eGJJ2KNz9y
 /RfeMQltyO739vDXeXq1VtPupMfeYEaG/gvT13Tc2r3gfsuVYsutt4pv3ou9OHX9rOtb9kr+a1v
 DywYA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: rg1ixijnhy5s3es4goby83y3xzfgn3ar
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8B83D2000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797531275-71208
X-HE-Meta: U2FsdGVkX1+fqn4CtERPw5IjB/jmoMXCCvo968xMjZ9K+Yh1sIS66n8e5E8fcQX9COlefmwbOts/O7cTqQTHlCjBiY7qdGz7qrc5LGIdoj6Et17ehykfs8KlHARQILSvtlkG0paQV9ctiHRs1eFVKMgDsA0WSSeh+QUcdUL3WngiLfAAge/If/fCsQPKWKjhcXXoT8DPCyr4zt+PJf2X5QNSbseNnMz9M0Pud97/JHzjYT820Tbdc/ckgz4jcgEvdoXtMMdrh1H//fTBfWHfYiKkD5xcQwzsYbpTtZFNbn/6jcofJiZ0XEKmXHvtsg2Hh1Vdy/FoTMjz3PI8dVAu6rZ0T6zDPm/QXKXdrXzuAn3wtthCPlEQ5lBaCF+7ridoTqdnCvHL0rSE3TVCC++9thPmK4oNB5xO0lIi9oohQkRDsO3WektvLb/F2MzFxJwY0+//MW/S3SZZyQcM1VqWCYVhPjMq0OX2YymiTwQy4U6dDC6NVUtY6NrvhXoSuVHnsMCblHmiB+GyNSbX4fIDS0ulxYboDsrFEwvig/IJnK0J0sdWMYUMr30ou9G9SzhLo1oBkpL2+vdhOpxgJDixcU0OYYSt1G1RMN6yDSJzQsbQBIvxFYDjXtG94IgNIFZDaWq+u31yS9APL4Q5NA7s+zngMfVY0uJnU9i75GHx0JXpjZZmgLUUxYg+5XWMHnnHKZZDtjoVlBFHQO0c4J7Brd1kCWZifcVV4ZD0hFAhPthTcywK+HLXJyvCpHXdAaTr7S0CdBcDhpUAUWZVPOmcPq2uU1ZJnLvnvKeiaD2T8gCIocCxyhqGf0dD//0h0sGCUkQ8hpqQJTLGHpu/yKeUOIs8bPM2sBfmwzEWMQbnh+huODES78NMuhVRplHPHEKdtn5Fja1th+bJQFhZh3QrrF3S+8kiF356XYZEYnz+TwwQmxWl5EKTbG7ZexbIjPHgyfA8abrwIuXnVuOp+mE
 TcOsmiXr
 M7o2m4pldORgYq3vTYF/gRete/KLJXfvu4+oHsHuJiwCQZ+N9Cs70rbLmZAk3xtM5DMhsxdbZlf1TAOYNSnOurJ+ht+cAVnEsnth7Nne+Sv/msDexTbyuU7pFE2rxvFpgDNQXJtiXQRnrc5n4tea3ZFxgWxHHF+6c107Vl3bDwk94wqJOM88fuiyE9XIR5Ul98logG4ntPQ1DnES/hLBg22uUqvhrjECo+qJlePWanOMt/ptVz/w7hpCJqxqtCS6S5l8Ar3SO9anrXV/2ub1X50UaozQ/JGvVG1NsAuUN4eAPVxQbCoAEQc+J92LHlF2AVegI55xJtTbMBhJ+K5KmEg8rb6PaINZDp7ILwUtd4i3GHTGi6ICHxetZUzFxRWPVPiciS1uWNGXQMhKq0Sl1pfDDG3Ur6AzAUMi3xB4Z9bO4JegLBjjcsNM3ZPZq5xnYXv09vFn5mltgsN8P7bJmtA42CXg7Y5rcdDK8tkYhUkmu/4+3D5zCRdFFKgwOK5iFvFXcpp1H8IXAJcdxLYu/dhH77jMkHEDzuNoQgzY+sorXXE2cptlPYWFcS47y1Bv7y3J1bDH5Vc0BAPd6FCdjWbJlvD59XhxGGrgh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit d1751118c886 ("mm/uffd: detect pgtable allocation failures"),
change_pmd_range(), change_pud_range() and change_p4d_range() can return
-ENOMEM if a page table allocation fails when populating uffd-wp markers.

However their callers add the returned value to the running page count and
continue the walk.

This means that the error is either reported to userspace as a bogus error
code or, if enough pages were otherwise updated for the sum to be
non-negative, not reported at all, leaving part of the range without
uffd-wp markers on apparent success.

Fix this by checking for an error at each level and propagating it.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: d1751118c886 ("mm/uffd: detect pgtable allocation failures")
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/mprotect.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/mm/mprotect.c b/mm/mprotect.c
index e18d4e12fc34..f14edae98602 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -620,8 +620,13 @@ static inline long change_pud_range(struct mmu_gather *tlb,
 			}
 		}
 
-		pages += change_pmd_range(tlb, vma, pudp, addr, next, newprot,
-					  cp_flags);
+		ret = change_pmd_range(tlb, vma, pudp, addr, next, newprot,
+				cp_flags);
+		if (ret < 0) {
+			pages = ret;
+			break;
+		}
+		pages += ret;
 	} while (pudp++, addr = next, addr != end);
 
 	if (range.start)
@@ -646,8 +651,11 @@ static inline long change_p4d_range(struct mmu_gather *tlb,
 			return ret;
 		if (p4d_none_or_clear_bad(p4d))
 			continue;
-		pages += change_pud_range(tlb, vma, p4d, addr, next, newprot,
-					  cp_flags);
+		ret = change_pud_range(tlb, vma, p4d, addr, next, newprot,
+				cp_flags);
+		if (ret < 0)
+			return ret;
+		pages += ret;
 	} while (p4d++, addr = next, addr != end);
 
 	return pages;
@@ -674,8 +682,13 @@ static long change_protection_range(struct mmu_gather *tlb,
 		}
 		if (pgd_none_or_clear_bad(pgd))
 			continue;
-		pages += change_p4d_range(tlb, vma, pgd, addr, next, newprot,
-					  cp_flags);
+		ret = change_p4d_range(tlb, vma, pgd, addr, next, newprot,
+				cp_flags);
+		if (ret < 0) {
+			pages = ret;
+			break;
+		}
+		pages += ret;
 	} while (pgd++, addr = next, addr != end);
 
 	tlb_end_vma(tlb, vma);

-- 
2.56.1


