Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B631606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPKqJGN2
Received: by kanga.kvack.org (Postfix)
	id 86A326B05E6; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FC176B05E7; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 711F96B05EC; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4BADD6B05E7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CAE25C0D7E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:27:11 +0000 (UTC)
X-FDA: 85493978262.07.7DBBB50
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2B58420002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:27:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oPKqJGN2;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796095630;
	b=oaeYVrLi+T4vzwl+iV59Jzgck1YoSpeZbXja8s5JTIrVLqGQ6kpHWNnjoqAM0hnXDIUEgC
	Zw0Oasvk/QUkZaJ/dl7jwidJ6rzyRMOOKrD61rI9j7zIHmdOEMHcuFwoO3gwQjxwIAaS+E
	CmsvxmkZQc77FHClMW0wmDdsy74CNn8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796095630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i0U2z5pCn8NU7/vqAee1AzMfeaRWp36fPifUjtAaYM4=;
	b=rrW9DgHDFng30GpH8OPgr36txMrmYR+PA4aHdCQBxqYxehrom1sfbtluZQLj5DTmzeGCup
	IW890jSW14Uv1Ayo44Hn6veGwZzdv4Qb0PsC3s/NNKsJKpSjDywvXX87vtberRpAGXrxBx
	8TV+tPuwAHB2BVWIj+jgka7BHHDZDuM=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oPKqJGN2;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 697474441D;
	Tue,  1 Dec 2026 03:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30FCC1F00897;
	Tue,  1 Dec 2026 03:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095629;
	bh=i0U2z5pCn8NU7/vqAee1AzMfeaRWp36fPifUjtAaYM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oPKqJGN2OfK7Z99vbHwoq35QDCqv14IjouNtbcylL4YFDcMKa/Hsnsfp3E7ml4Bqy
	 rEd9zHIbwXqjDPWFnh+WTMARsLKkjL5mCBC+D1o75j1aXvtQjykkt4sjML0F3NsvXn
	 Wlp4i3BSBZEFgmL0ptRAk8YVa0+UGm35ChgL35hkJPQ4Di79G3XWlgkxXg95Hy25T9
	 N77Jgbau6boOrfvaimo6kjiCl2Yby00qAl5YQjznHFIsMbU+mD06W+thnUM7bXT6CQ
	 ZAa3NhAW3PxAls1OcPA9TewkWrhbG9qcpACCELkd7IBGney3nj0rHXJWNnuXJx0Rfk
	 D6OLzVkyr8u8Q==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 2/2] mm/damon/ops-common: use probe hits weighted sum for hotness
Date: Mon, 30 Nov 2026 19:26:53 -0800
Message-ID: <20261201032655.123822-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201032655.123822-1-sj@kernel.org>
References: <20261201032655.123822-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2B58420002
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: mcsacdg4wb9bi1oaq9wmf6mi9ao43eyr
X-HE-Tag: 1796095630-123771
X-HE-Meta: U2FsdGVkX18lJRZbhlTBESmVheYh9Khq/CorqvXDCPJdmlG9r9JJFO2f1p/yKNdw2icHanVXvlVHLaha7jdiZiOBgFqLpOmwjLTxGQZtTnyfIEZUkbxwntpsyZeEUSfh2wCIMefZie1GL8VdgGsgQQtnvuvuya48g+HLOu8ie3eG3qMLYpPISoVVzLu7PjnuMcxJLNpd1b0k5fI9AyRfUxvBeis2AiBAZMU/5IGt1QpXigUtbB14+uB0t3Wkct4Wu2EMdA/oC9lOWSHlfVh79Z49kKEEX2f6uw7FNBOPoEnY2B6MYgogq9FQMBWv/aeoPPCnR6Os6rZdmyrjGm5C/a+iQTT3UROYNfu1RIoHQYkKC6ljGayN8o1Z4mQ+cexoj/orqi1hJmPxXntJb3WRxz67KVBn5Dmx5Y+zuSlV0GbehJKlGSOxeKqCWYFikcox3OybBC7LsLOzjmR9ZWYocVnZgb+SRrfSjCwS38Pab/VFcBm9V2ES7yxRGYJ+ODYKGkwPnfftf9k+O6uDMDbUbuBJN4cqjLVAg7JTUS9k6WqvR+Mn6pj230X5xMlq45uxZtA7cdtx5M6Q0fr5/Tk7oqPTK5JcZ9ct11tDbcrwipa2vvaIQqbFlWlNDjKxK/Xgt54xZpHKTC2awoIMh2PdwhGJEasNhiSmu4gDmjzRY/9xLUMjHUVNogwC0mBL9psrwjotPTj1aUBIloBGkOvbTsLp8IJBBD0oYX6R8HEdUs+k0zarNH7++LHp1yc5eixO9pfQoj+PjA1NTfGalh+JxXHgmh+D6zpeNVW4uvU4okayL6ebYsqlzjfWFwZfQxZMrKeJwR3f8G6nfQU49jUspSxk0LNoEQzmrjy9phUnjOjtqsffxeBsMJFDI15amfb8GNF70YybbM67hHpfL2/DNon91cIN3bgolJsG60/+OjQ3Y+NaMYCUKihA49mBumo55zj6IawuDKjp2ZXoTVa
 0QkC3FU+
 ebP2TtqAfz81H8fl3U+7iV4vulNHns0VYCBTkA83AspE8gt1wtauScWLDdcxwzuqeotMWXVqmtLTBi0dEiecuNtc0Bh3yeRN00BvqHAHdso8ULqCcr67qu31Z9xB9pP0xTXp37Q6jITHFMNHu5s6tz3oOVWt9lv1wDovK5iDsvAZjOgFwlswicS8yFuIw1/hUZNfycf87kcuef0oGGlOJQBSoMJojq5wlcyJ8Z0DoNLB/Am1T7kiXuiq0lNo3kyrjMQkifLoNmqVmxeabdWnw9bA7mtwohUzj8E3u62HhnpfH8va4qXQzPf8B8UZLmnEqAwoE4AYPLuS8ahTPgwf3/mCoHoU0QQwuyB8kXT9FiFSxap2U3HN8ER85FLGFxo+LWNniLTAVMJRY0ZCT9EnXFsNKb1ACsHKc0uRP6d5RXszWgJ5+k3NDUrUKma8Iu9w0W964zWOEcACUfaE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS finds memory that is eligible to apply the action, using DAMOS
core filters and target access pattern.  If the total amount of the
eligible memory is larger than DAMOS quota, DAMOS selects memory to
apply the action based on their hotness and the action type.  For
migrate_hot action, warmer regions are selected.  For migrate_cold
action, colder regions are selected.

The hotness is calculated using the age and the access frequency.  The
frequency is counted in damon_region->nr_accesses.  When DAMON is
configured with data attribute probes and probe weights, it runs in
attributes-only monitoring mode.  In the mode, the traditional access
frequency monitoring is skipped and therefore the access frequency
counter is not updated.

The prioritization logic will show all regions as having zero access
frequency.  For actions that prefer hot regions such as migrate_hot,
regions of shorter age will be prioritized.  For actions that prefer
cold regions such as migrate_cold and pageout, regions of longer age
will be prioritized.  No real access frequency or the attributes
monitoring results are considered.  It is only chaotic and useless.

In the attribute-only mode, probe hits weighted sum plays the role that
is similar to that of the traditional access frequency.  The adaptive
region adjustment logic uses it in the attributes only mode.  Do the
same for the DAMOS quota region prioritization purpose hotness
calculation.  Replace the access frequency with the probe hits weighted
sum for the hotness calculation in the mode.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/ops-common.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index 38720794c9fc..f7fd35867505 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -165,6 +165,25 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct *mm,
 #define DAMON_MAX_SUBSCORE	(100)
 #define DAMON_MAX_AGE_IN_LOG	(32)
 
+static int damon_freq_subscore(struct damon_ctx *c,
+		struct damon_region *r)
+{
+	unsigned int num, denom, samples_per_aggr;
+	struct damon_probe *p;
+
+	samples_per_aggr = damon_nr_samples_per_aggr(&c->attrs);
+	if (!damon_has_probe_weights(c)) {
+		num = damon_probe_hits_wsum(r, false, true, c);
+		denom = 0;
+		damon_for_each_probe(p, c)
+			denom += samples_per_aggr * p->weight;
+	} else {
+		num = damon_nr_accesses_mvsum(r, c);
+		denom = samples_per_aggr;
+	}
+	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
+}
+
 int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 			struct damos *s)
 {
@@ -175,9 +194,7 @@ int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 	unsigned int age_weight = s->quota.weight_age;
 	int hotness;
 
-	freq_subscore = mult_frac(damon_nr_accesses_mvsum(r, c),
-			DAMON_MAX_SUBSCORE,
-			damon_nr_samples_per_aggr(&c->attrs));
+	freq_subscore = damon_freq_subscore(c, r);
 
 	age_in_sec = div_u64((u64)r->age * c->attrs.aggr_interval,
 			     USEC_PER_SEC);
-- 
2.47.3

