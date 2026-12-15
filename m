Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7026606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 22:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQDm898s
Received: by kanga.kvack.org (Postfix)
	id 68ED26B05B4; Tue, 15 Dec 2026 17:04:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 666BB6B05BE; Tue, 15 Dec 2026 17:04:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A3566B05BF; Tue, 15 Dec 2026 17:04:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DD3B26B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:04:30 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6FDB640625
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:04:30 +0000 (UTC)
X-FDA: 85547597100.29.8AA77AF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id AD58A40018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:04:28 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eQDm898s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797372268;
	b=eFxBVWsx1g1rLKyKiDbK74ZIjp42D4qfbBrvaetriVb34TPeM5qgMh/wd/OCl/elIm+tX/
	ZKipvHmMdSqouMhI8EhByjVNPfw7Pp/yusSD34lMVORCQiFEhYWiCikWqmWV3qealeDNYA
	oASlzNIKvqhXuKop4W9sB75sZ1Z+WbM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797372268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=3v6kTIRyD02/JqDKp/NmhLNrzKtEnUBS4kmqI9McSNQ=;
	b=v0VjijN44Lijo7SqqyWgaXmUcCivpRX6oLndX9rVrp8263IXqtVBOEnc7lN7cGaMZt3N8F
	GF8arGiWjQnPV9k4HbkuPWtSz5ud768pplz71nbztSpx1k2AG4pJIO1pg7c+6DmollGyHU
	VrrYggE2xgZryyrcHl69CME0a/1YGHg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eQDm898s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5F09761B20;
	Tue, 15 Dec 2026 22:04:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7C21F00936;
	Tue, 15 Dec 2026 22:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372267;
	bh=3v6kTIRyD02/JqDKp/NmhLNrzKtEnUBS4kmqI9McSNQ=;
	h=From:Date:Subject:To:Cc;
	b=eQDm898sXyxFdgxHW0XGn8FH9d3NtpgW+LvqHuqf9rXsKyGIrSGFi1mvRcPUcEMcm
	 w3ofjq38EwejB2WF5UWbVFZm4yrjMK0jE4/6R3T0EnTWUU0jOaXtUPAI6UQtTsZi5k
	 xvt0WYWrBTlgkFJ5MpAgPJ+c7FUgW8BdRVYUBoQk5de4s+LSF8USWWn65jdcb2bTsc
	 JKRZ7ttw0KdapteFlaMNyQocfM+hwubVlzQydRcEVRnK6uTvw4TQWiaGmcON2BfMDD
	 GO8JMQ76p65JIcWJpAqbAr7aDA371Whx+m4+esrPatD+OrOTymv/Mm0VD+cO0fY+Cn
	 iEltUYRdFbndg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 15 Dec 2026 23:04:19 +0100
Subject: [PATCH] mm/huge_memory: fix oops when splitting folio while
 migration frees it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQrCMAwA0F8JOS9gulmhvyIeti5zEamlaUUY+
 3fRHd/lbWhSVAwDbFjkraavhAG4A4zrmO5COmMAdCfn2fGZ6prJ8lMrtdRMZpo4LtJfeu95wA4
 wF1n08y+vt8PWpofE+ntw379I6rVidAAAAA==
X-Change-ID: 20261215-thp-split-unused-b1cfe3736614
To: Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 Chris Mason <mason@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2699; i=david@kernel.org;
 h=from:subject:message-id; bh=n/55d6kYyKlJyO/rFTFSldDJkszWt4jEf+4yNfDeC2s=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIVd6ZNStgh08Imys3SEC5xou6n2+x9h7QqvrTFSkw7n
 flBf6JBRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABOZepyRYSnnp6yYA5z7D906
 f7Q/8y7nLhMm7bMrXk7OZT0568SJUHlGhoeit5/Kz76S/+7VPoWikw8WNognxrcZfSqe3nP/+N0
 n87gA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: hzwkbkhxu3zamt6dn6rccefbadr9bdxj
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AD58A40018
X-HE-Tag: 1797372268-902515
X-HE-Meta: U2FsdGVkX1+8gf3SYIwcWHqdu0PRs4HkU8O5AvU/L1UR4k7EiNler0XLVOKI+BixpeduBtwpgkaeBYsrh2E22zDMmDNaOOU6ydAlArV0hDnabXgb7q/Kax69xO++fqeJy8uQ7qed57xP6JPeIwU55xhFrKobPwCkatfQxx6t62fpZerz7Yna5i2A9shwihviIvYt61X/F3iRJrOz+eOYh1IvqOb9C2JTVDpSn74zRnsmfB/HR+2raiXFCz2p59o50rlZmCA07cMMZnb2MCYChWEf5A2HotZxoOuyquy2ix7LhxdLzQbeHUPgn/FW1ek3Eq7o9NOrzwgvA2IwFo+mYCC8BRMBlw+3x0qxE7EuQfvx4u+PaXcU7FwT/071zmkRa8rn7GO/BTmoHVd3wkq//uKHVwTkuWiho0iyb1v7bxvR/BZzb/VlGWQU3fKqEpE1yTHWXcTdnNcGLPAgzl9jaRHsRUHL7VHWtMJZFpyowgNbb9v3UrhhuL453984RjDqn+NiBFODkPxE+dPv0LdZBLrGVfm47ToZZIABcd6BJtYopjB+LNpUFqZPo2ht00mlZOHd9oXTy5d/AKmxThxCbX8z0vixDRxzcqlJ1yYupToWcVx359etns1u5J+Ck3rmdM0YKK460GIGu6j3nNAD6BBLYW4o03XfnGMGr4Xxg4CRdKTuMNjBC/rwY7AmV6CaCyUrX01XXulHLEoRtwB7AKRD8fM5Qd2HEAzDtKFzRaFs+qtZhA1O460hzEP8GHfnJSTzQg7+14UM6Y6EKobFWGNLGgWUDL2VY6mKmpynRTKsLLnB0dwnkmi2WAtSBzBXlxCAZfMIg7rszJXAL/80MMAw+GhG653iHvqFZ5xINP7UFxnyIeFrzaS9VrdL8B5rwfm++XFl3Y23HCANgMK7DVFRphH74WyUsaAFkHyQdlel/QzHFBmqUcXX1bq6Zk6UeZD9OVCF1NlTaUmTYE0
 awLtwx3m
 1mIJ78JXOXJjQZJRE8Q/aDxfBeJR0/wdjEFBydV4VoD+ORAxdYwi5rZmNdVcep/QuG8OpxCEBb5MP4itt4Fz6zvuUjE1g7kOIIlBHDDm5hDI191smHORrYmzBlBRWwsMZKwWTc1bC6V8HsongZ0jBVCjqLgC8iYFBj+GpaZ28E8lc0rtYKEODekg22lF5r7dqTahoYaQHqcTDLoL5x5cn8Bd//xxekhmeHcKcc5OacgJt2qkm50GNQ+fQ3y1pY73YFf8yi3n7DQnAgp+2CwAW2nKgpA8Q5uyw6T9e9qS0qVe83xUi5zTvvHATHTrOdXum1TwYSHGL0CES/MKbJi26tfEPoy+f6n/YUYFjDDVdJ+PR8DTp3abrZit/9fqPVSPEBMdssFG5W4X2hC7wxN21VnOJkZ5ANZ2GJdXq5YgGcriGjcbDLDwGdf1HJjDJH9TrUnKsC7APwf6SQx6cQxwrPk8VCR9k0WAwOQbSB/fo5aJUCux+vNE+nIoB1Ky1i+6ZbHVjIv92jbqBvs0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The deferred split shrinker can race with migration of an unmapped
anonymous THP that is about to be freed and trigger an oops.

Migration will skip anon folios with a refcount of 1: when they just
got unmapped by their user and are about to get freed.

However, a THP stays on the deferred split queue when it's isolated for
migration, unless migration manages to split it. If migration races with
concurrent unmap (e.g., MADV_DONTNEED) that would free the folio, migration
sees a refcount of 1, and drops the THP without putting it back on the LRU.

If the shrinker grabs the THP at the wrong time, it can end up splitting
the THP that is no longer on the LRU:

  migrate_pages_batch()         deferred_split_scan()
    folio_ref_count() == 1
                                  folio_try_get()
    list_del(&folio->lru)
    migrate_folio_done()
      folio_put() // 2 -> 1
                                  split_folio()
                                    folio_ref_freeze() // succeeds
                                    lru_add_split_folio()
                                      // oops on poisoned folio->lru

This race was possible before commit fea0f0ed65e8 ("mm/huge_memory: move
anon_vma handling into the anon split helper"), but harmless, as we didn't
allow splitting unmapped anonymous THPs before that.

Let's fix it by refusing to split folios that are about to get freed,
which doesn't make sense in any case.

Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
Reported-by: Chris Mason <mason@kernel.org>
Closes: https://lore.kernel.org/r/20261215141331.35341-1-mason@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Hi,

this is a hotfix for 7.4. I expect Linus to pick this directly.

Zi gave it a quick review (no tag) and Chris gave it a quick test
(no tag). I ran some THP selftests without surprises.
---
 mm/huge_memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94dfa..1f104c351f613 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4166,6 +4166,12 @@ static int __folio_freeze_split_anon(struct folio *folio,
 		ret = unmap_folio(folio);
 		if (ret)
 			goto out_unlock;
+	} else if (do_lru && !folio_test_swapcache(folio)) {
+		/*
+		 * Splitting an unused folio is pointless, and after isolation
+		 * it might not be back on the LRU.
+		 */
+		return -EBUSY;
 	}
 
 	local_irq_disable();

---
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
change-id: 20261215-thp-split-unused-b1cfe3736614

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


