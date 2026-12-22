Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5722E606A33F
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n4ZojPsa
Received: by kanga.kvack.org (Postfix)
	id 8B1806B05B4; Mon, 21 Dec 2026 22:17:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 889A76B05B5; Mon, 21 Dec 2026 22:17:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C6796B05B6; Mon, 21 Dec 2026 22:17:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5302F6B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:09 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 43B57801A4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:07 +0000 (UTC)
X-FDA: 85570157694.28.099A670
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf20.hostedemail.com (Postfix) with ESMTP id B22B31C000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:05 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=n4ZojPsa;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909425;
	b=jKQnlacW0ETNyQM5AreHx+SAFtUY6A59Oak8nCyOg6EcOJh8qszXTf8W+IRM3WnI/yuamN
	+zoOTPtuYACMatqi/xtwNjW07q7Rtc8W6zM2e0DkPz4HIqwmvLCtRqtDwUJFu8AzsI0QIe
	Vs5/PG94AVIUVZCXyWN7GpuUY0hHkuw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/AYZQGwbgfkQ1LdbRhMgT7vPuvmUof845Db9rm7kbe0=;
	b=0PfTDGDtc3gvldG8vqIUKcFRWA8xVJG1NL5TdTTv12rNLTd9gIQSLUzKQZ+udBsK2kb5hq
	2yJtC1UpmP8dYu9caw+ouU37AoJ/VbIsgj8bCBnkUBf/up3+rgc/CJbZjMJlxB/jhEXAC0
	7zhgAWz7qL+KthybFLxxuCnHMtdbpgo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=n4ZojPsa;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=/AYZQGwbgfkQ1LdbRhMgT7vPuvmUof845Db9rm7kbe0=; b=n4ZojPsasFIpHroC32cm4f89yI
	u3oHYcuesz7b/K279ClgRt239pR8Aacjbe1UB1R/9aEOcu/RPVkYEMHzffhmJnwhP8hmWAkG269mU
	KI/C0fnwwQUKU9Dv5mkPzWgeu0vNrd+Nz3YwrnNkb05sWSw50mEJECwNlaJ0giFBnX2tofaHykpoI
	PKwBDViPJUh2vzUX81ZsRhrTMwHoBRMOML/eVeWRoVs0c/iiQy4TbRrY/P16qGzrYY8p248gCcSPC
	Ph3BTJRlljwxhn3EQ+OCTblDf6wD4YTRoGix3D8OJEWzJUNH5I4sLW6xCnuiHoGzU5yMMuT9xUxuc
	02gTA5/w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN6-00000009YJN-28ch;
	Tue, 22 Dec 2026 03:17:04 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 04/45] maple_tree: count slow reader test updates without a race
Date: Mon, 21 Dec 2026 22:15:56 -0500
Message-ID: <20261222031645.121343-5-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 66uiga555rjsk171hqq545yd1uh8yeeu
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B22B31C000F
X-HE-Tag: 1797909425-921690
X-HE-Meta: U2FsdGVkX18vFLxNbyGRjEZbLaRjz/pT/n6rpt0MWax9vFF2UWmBuuU1F6Upe9SgQ+s72P9WhP9H27uLsNfbDubkZLo5lym1obd8HL1FzcNEOIKNanMiCYyQMFYRNxVNNE6CA6ooenJrDM/vn5oVPX3Dals3ZngZsMIGQlftGPYp5aC+eWSVQbBJsYEFM9O6HPIhODtpME+xPUSnoftUBhcepQCSvmFGz7wCAjs21YR6sDrO9zRF8+egrFot7yjV81FsCq/68QQpmGFAhpwb1qPVxV2MFhSfo3QioSmGEYOmzkMRTF3JDh5NqSY/7aFmpakCIS+Ve1jeIUk6g+iHd2hRYKmKCxOVG2pWPF6oqBHHXPd0qBEYUcF5I3DeHBrFYSXNolrYK+q15uuImuDwMKwSnAW7x28AWq0Ax82rKaQUFC+KR5cNbTwEJ6HArzNnbVCdawyAORJA1i7spB04x4yqEfGbOTULvFH8m0ZkLJDk03TNHKwfgZ0CDE8+spxZurYf+EncqydDB+k+PEGQgJqagAPX9/dyorpE6RoA+xNBwdySAnNYApzEP/3J+rGOKXwdsogMXL0Dtfis8QGDpzzIkf01iESyI1slVh6XQ0Bygowp5iU80RyKOdbh4GZ4YOtxgKkcLEWA46HIt9aoWfTDe5PB4AtMGAoewNDMIyl2BeIEgE8RHC5JxjdYVxcGxyfka2/zvJ4GspSU0DRBWFk64wKWaRWIgXgXaVTU80t1lcTrc0D7s9RGv70euFpB+fiP+nS1pChYq9jbSEoH5Zd6SFHCsWz6ivXSXolY8kseZ+l3niS642xOQnBZRgY+XcJzc880qtOmLIHY9fWx05w7ff3URR+HEnm9qwHx6z6L2TeJhwDX4z9XpDHXB6fwjLO34oQhlpaIaHdPXPy5co28AlRrOYqqUxTjdwiUJK9pgZ9Wq1Z4/+ipEjC8sl7Yr4qzegnH8UOwEMRCYbK
 XIthy3RH
 Bcd4QDeayRiLnKsHhpN7aztVGQkAAw4QlHljrFGSnhheGV0QSfXJgz1WF52XhlKHskhwDIXVx9LL38sYxuYyWrEzqLVghaQKmLaKmaZcv15h+VQvMDkGQgN75N0q/EYIOAOGSRgc3pz/jgAu0r3pimE9c2fhp+kolz8IpXHjxm4W+3uBVfSwLA1EOUFBCv3DxLNhqkbNTtXjQk16ft6kNB3+OXO0wydFkvAOQ6UVLmGb+j8n6NiFSaSt48lZFA4Ms2H8T9O08Ls4F5/2GixY72JJaQZ4uejYcNxTGaBsSQWG8T5FQIRLbHWSAtrfHdI6Q4KPSYG+2LY6rKB7rSl/us/P4HMUIj6DdfCz4NfXc2FHkUsutC9DBPKcm2dZ4XfzMb4rhsSJeRD8CIJ8420lHpda3Cl4hchnZXwxM9x7KKW61QMlpcUMeKRJOmp3XWLAedvyE8/GUNLgW9AkhGD7tNMk8VFwGnmRiYPkL+ftfvjpkhkYf7MP5rbAKNoXD1ceASmQPkeNnXuxBZt93HENgT76aSytVg2enu4lYE+OO92ev3tzauDJvAI7aPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

run_check_rcu_slowread() verifies that readers observe each store.
Previously entry2 used 439, which was already at index 4390, so range
readers skipped it unless an isolated read of 4390 ran before the first
store.  Those reader threads sleep 400us before their first read while the
writer starts storing once threads are spawned, causing sporadic test
failures.

Leave entry1 at the pre-existing value and store 4391 and 438 so range
readers count them from the final tree.  Also update eval_rcu_entry() to
test the flags directly rather than the flag pointers.

Fixes: 120b116208a0 ("maple_tree: reorganize testing to restore module testing")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 846c67e20e82a..9d1c6c83f325e 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -34455,7 +34455,7 @@ int eval_rcu_entry(struct rcu_test_struct *test, void *entry, bool *update_2,
 		if (!(*update_2)) {
 			uatomic_inc(&test->seen_entry2);
 			*update_2 = true;
-			if (update_3)
+			if (*update_3)
 				uatomic_inc(&test->seen_both);
 		}
 		return 0;
@@ -34465,7 +34465,7 @@ int eval_rcu_entry(struct rcu_test_struct *test, void *entry, bool *update_2,
 		if (!(*update_3)) {
 			uatomic_inc(&test->seen_entry3);
 			*update_3 = true;
-			if (update_2)
+			if (*update_2)
 				uatomic_inc(&test->seen_both);
 		}
 		return 0;
@@ -34938,9 +34938,9 @@ static noinline void __init check_rcu_threaded(struct maple_tree *mt)
 	vals.mt = mt;
 	vals.index = 4390;
 	vals.last = 4398;
-	vals.entry1 = xa_mk_value(4390);
-	vals.entry2 = xa_mk_value(439);
-	vals.entry3 = xa_mk_value(4391);
+	vals.entry1 = xa_mk_value(439);
+	vals.entry2 = xa_mk_value(4391);
+	vals.entry3 = xa_mk_value(438);
 	vals.seen_toggle = 0;
 	vals.seen_added = 0;
 	vals.seen_removed = 0;
@@ -34954,7 +34954,6 @@ static noinline void __init check_rcu_threaded(struct maple_tree *mt)
 	vals.seen_entry2 = 0;
 	vals.seen_entry3 = 0;
 	vals.seen_both = 0;
-	vals.entry3 = xa_mk_value(438);
 
 	run_check_rcu_slowread(mt, &vals);
 	rcu_unregister_thread();
-- 
2.47.3


