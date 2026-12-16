Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F23B2606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 02:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tK+7Daex
Received: by kanga.kvack.org (Postfix)
	id E74746B00EF; Tue, 15 Dec 2026 21:50:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E25F16B05B1; Tue, 15 Dec 2026 21:50:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3B046B05B2; Tue, 15 Dec 2026 21:50:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B28946B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:50:52 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 33974160E5C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:50:52 +0000 (UTC)
X-FDA: 85548318744.18.13AC4E4
Received: from mta0.migadu.com (out-3.mta0.migadu.com [91.218.175.3])
	by imf17.hostedemail.com (Postfix) with ESMTP id DCCA94000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:50:49 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tK+7Daex;
	spf=pass (imf17.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797389450;
	b=7xSS45P+grqAIOaWL4jOWLVRX+AF/vk9w/dqPWHXgXJifU7wOJoUgSk2RgFOjZvJBVJeM+
	U0LhgkA3H2ddQUegQrH6aqgZilwNZGMh8cjJinY7oxZz84ceuZom3n+45OeMBDRYFZ0Y7h
	+aJXY8mk62nlvjVgVB0XgsLXfIVL4xQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797389450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vjjZaBB4llQEkY5qf1Ifhp8HaFqALmQFRJtdkjyaMaU=;
	b=wzegkYOiwfVgUBGehp4281SSOfLU9ZD1AeRSK6t6FJ56+6QyzaRuopgja64gjtZtH71pSW
	pCmatoTAukgnJEnN1G4LKCQ9lYZ/JzR1QcDDeSc+rXGsI/ICR+OVV9ehAF0X5yrvZiSibM
	JjCFmuJ+2LIideNBDwhKsUgjUKqWclI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tK+7Daex;
	spf=pass (imf17.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=AlkJysW5dKspestWZOo2XBi6tunBi43/ud/bf+0jAyw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797389448; v=1; x=1797994248;
 b=tK+7DaexVLUzuiVw1gqkDJ2D41BFt98zWL1+MqKlKxuTssBd5fnbQti+dvL9drjnRubtOSdi
 occ/Vw1wQ5SjEj2bnsFH3AO++knYsWznoEVUO0D5wJXqckJW0/ADfNfXX7eH+kQtxs9XP8r1yOr
 oaQntRcZhkfIvZ+sNfERV7hY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id bd9712a96159005e;
	Wed, 16 Dec 2026 02:50:48 +0000
X-Mizu-Trace-ID: bd9712a96159005e
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	kasong@tencent.com,
	yeoreum.yun@arm.com,
	linux-mm@kvack.org,
	torvalds@linux-foundation.org,
	mason@kernel.org
Subject: Re: [PATCH] mm/huge_memory: fix oops when splitting folio while migration frees it
Date: Wed, 16 Dec 2026 10:50:36 +0800
Message-ID: <20261216025036.53050-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
References: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ypnbiabatikg7zd86odbh74weezrdp3z
X-Rspam-User:
X-Rspamd-Queue-Id: DCCA94000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797389449-292395
X-HE-Meta: U2FsdGVkX19YEyeZw8xkG27hW3nYp7bBU8JBA3INgXXBIZmAqmYer6V3XtkzSuKbdrNu03eZZS7KBrrwgKwIzuxfORIP3O89dzMLiscl1Lf+gSYfcbJrIcOdtr+/KhmiF/8ySB26y47ujT16dmxdWfhurS7K57b1XwRfv69zGmNvahnlK7uobmInKDp+rC3BHvrXenwsAbThH6DMJ9335Oia+AHZB4NtzzRPNFOUs62EQUr8VF9PihMOst+odv8E47/SeWSRwUEsHObOXhoXnWinyLDlWm79oEOVfQyg8LqKbkEvzOh2DsHy8d4L1hrv6RaHmT6z57iruA9FegON8IDusQZINOKfS/cSFeDpQ5BKVj3zA7Qq6FporFJQ0vGZQNOIkoIa3A+ZIVpFt3u1BFsujpBhcW5zrgEB/bxM39TAPYLlENCSLcbjyxaDOm8tI8W0AGMyp6U3msuhyT0WPa8QvmrkXJTWCNqwxs4D9X21lrWyqwNd/E2KAJ3+Kd8F312OVP76bzW8mjjo9soIUMHRWUFgAQsDXmCGYKmznJWvxzadS6w16kxJ+bn6wD0Rm3r307yvPKEpZKNTsCydIfdXcwgKxLr8s06QbQvcrkApSVeRd0OQYuOKGNryT68Z7q9meDv04PI0+qKndJu5UdA4JHubNJxrtMHcvHmOTX9zdmv67+vgcLuSDRkizjYkuCz/303NIOmAdxwbPX8AVQq021Ms/loxnWsn4DvZZQyG4DPPx9kqyUJW2F39hFI80ylBxZtqfs/YoiMHpAV/kbdc345Kov3wv9nJQ465fNqyk45GqdMx8Lyl9xgrONwxD2LDToD3pNpGVPcT9l4FRSrFez1jFkteuzWnCqRIResw2ATAQoPEuaH+4a62HsyDmqC8Rs4nuubxCK8ydjIX9wQIT7MsAg2e3qTU5ycoU60fRySR6RXFTNzJ5wAYKEXYyPvePirVRVR1clB2XjW
 z4VtKPB4
 0ijgR41mOcRhyXxXvR0W+lH4Nb8Mp7Yo6XFcel6TwkAo4Z3pbWjzkFLFGNqoUeShlnuXUi3S0QcyWSQo3rGyOcn+f3JOAWlgD5hnhxCIlyt02VH9o2a3aTpOdcIHZqqmpeRl24MHmD0oImZD9hHowTt15iVGZi5C7uxyVRCNprCLlRZponLJ3UWAC9u2kLWKx97nO9PD/CAY7YttRNfPyCdwhaHMJ0gzwptXOBVY7vJVdhMblq5RuGrw/lccVFzQFWcBA9jt8N2Vgc+90KTqEd/f2Y+YjecA2fBjaQ6CBEvp7m99ypv4NRDTg69TJgnCiD/wjcIr7V7pYuhizv9Rg6RKMpS4p1FJsTTDOXDn9+bDYFhvj7gPI8eWrxR7do4+Oq9J6FMq6wyk8nDqaKMSTVee2OGxXst8zrPW+Da9xe5bdlRQPVgjgKSolBAS158Cd/3CW29KB3SuCGMOb8gt0V5P2PqP6ScbulxaKyKljkVlwZexhTt/1nT7gzskug7Qcr17PkZNwDM3KITc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 15, 2026 at 11:04:19PM +0100, David Hildenbrand (Arm) wrote:
>The deferred split shrinker can race with migration of an unmapped
>anonymous THP that is about to be freed and trigger an oops.
>
>Migration will skip anon folios with a refcount of 1: when they just
>got unmapped by their user and are about to get freed.
>
>However, a THP stays on the deferred split queue when it's isolated for
>migration, unless migration manages to split it. If migration races with
>concurrent unmap (e.g., MADV_DONTNEED) that would free the folio, migration
>sees a refcount of 1, and drops the THP without putting it back on the LRU.
>
>If the shrinker grabs the THP at the wrong time, it can end up splitting
>the THP that is no longer on the LRU:
>
>  migrate_pages_batch()         deferred_split_scan()
>    folio_ref_count() == 1
>                                  folio_try_get()
>    list_del(&folio->lru)
>    migrate_folio_done()
>      folio_put() // 2 -> 1
>                                  split_folio()
>                                    folio_ref_freeze() // succeeds
>                                    lru_add_split_folio()
>                                      // oops on poisoned folio->lru
>
>This race was possible before commit fea0f0ed65e8 ("mm/huge_memory: move
>anon_vma handling into the anon split helper"), but harmless, as we didn't
>allow splitting unmapped anonymous THPs before that.
>
>Let's fix it by refusing to split folios that are about to get freed,
>which doesn't make sense in any case.
>
>Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
>Reported-by: Chris Mason <mason@kernel.org>
>Closes: https://lore.kernel.org/r/20261215141331.35341-1-mason@kernel.org
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

Reviewed-by: Lance Yang <lance.yang@linux.dev>

