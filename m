Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D36B606A69E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ox/eKoZV
Received: by kanga.kvack.org (Postfix)
	id 02FF26B05B3; Tue,  1 Dec 2026 21:28:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1E086B05FA; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE6826B0600; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA7B56B05FA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 160A3A7174
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:28:44 +0000 (UTC)
X-FDA: 85497459768.20.FA729B2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 81D5080007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:28:42 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ox/eKoZV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178522;
	b=hQuSPDTDrxEL4ypDrIdKJ2jrSNV8OM872zamOo7RA11nlf3hAEVVN5UQyI8ac5eeWyZUER
	qDetu1uf+qQpU/V2jwhDtt3hukUiUkig08dkmfsG1O296Nti9cTVuzxA0icDXy1e2qPqER
	dq29cd4yzxeI2mJb7w7RQQpfragS9Ns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+rzBAV+nzFWvvtQcZ85/JGAuq/UiHFLxPLBgLSWW7M0=;
	b=yow7KLajAlVmpS0NOU+yOmrQKzZk5O+KXTnCojuWI3MwHdg7x+SihlvzUPXO5O5f5db+cA
	NoSdO68jzfX28u2QTeunXEiFcukgPoBHgHZj8OolFcKLhjtiBD8+IE+q0jnzP7Hof8pQRm
	o+v331xmjRHkWpzMUADWH50aBaLbHYo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ox/eKoZV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14C6C61815;
	Wed,  2 Dec 2026 02:28:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E53D1F0089A;
	Wed,  2 Dec 2026 02:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178521;
	bh=+rzBAV+nzFWvvtQcZ85/JGAuq/UiHFLxPLBgLSWW7M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ox/eKoZV2Z0iFgdOPOV07gKcd+LhiLOdbl577ewYo7xo5ngw4vbvpTk3GVtLI7EqX
	 vDtZqiZ4Jz2fI2QeXZRSUDVAplxhe8wQqpZUsniIb3/6HpsNS7KDsOrG5oRlq+zMXO
	 WUvqOe8+MCYND56eB5ptHgSTyhZfxfqt0kZrhuNM+zVVPVbma9Oq3C0rvcDuGcFzdV
	 qVeUYyiFfm2qw7lhAk8V+0fHaeo/zbdpu9WpTUybsjNzGvdBZUy/BTRPf7xre3CKqT
	 4pUIESUu4VVZl+476fVDag/ileKu1hZe+MVVTfC51HpNxf39wf7m3MeFQy4gShqmw2
	 nEdQjMF/V+wyw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Tue,  1 Dec 2026 18:28:31 -0800
Message-ID: <20261202022833.93546-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202022833.93546-1-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i4axatmco376ex1g4b7meebjjqxhboap
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 81D5080007
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796178522-908048
X-HE-Meta: U2FsdGVkX1+8TkkQtwU5K0gGIOZQXYV4T/Ti7uCTWwAY9EYpO4OM+vApz1wsHyPdpQeOFQ+qiLHVHzZpTyN5XSnjA6IF2oeFVe9eNqo1LD2OhikMApOlerxJcizT5m0RvnsGV35Ly3hweIiSIIzyhBcd4YIzNdOKyI1fJKzUHn0Mkc25YlQC2LriroR2hw2BThBBwsoyTeGvSsunXArXsJOejygzTQox4vl3Yopul7AzWM+fs0M/QwE0rKlUPtBkTnYtn65dR5bd9MDcmyjO6N8Pmak4IaFoETyhjrkdbkS/KEGp4QO0uaR3FZKzYEOtX6Pl6dvp4PNrB1EOA9CvJSC9MVm1aGMO0oMLk3leESeghScOUE5xed7fHsijCBJJBlUFuwmnhwTYsyVodeR4q0Go2qqV/7gtjsgnSC84DFZXMQB0NtRQPncWmo4H795GaPhmp9WaczGLIVWGo5M/QAO9HYwSc6/J+CecGQ4GrYjCMXfufJOxWTOUHrv51OE85vLkkBjDXgtV9AcUMc8RDk56i72HbfEczCJS79HUaFDFFMXHaMXvrnbE0q8Wl7+vCNtv0KImgO3k3Pj9+Qu6MHJx6Mbzq0ZVpMTSc6H0Bl8SFco/w11SxuqQiYan9nHvIwSpxUsLBMLUeJ6UJNTV7O+ZhWM2cBWDsNHqE1hLOFpU3dHtsaz2JhXZjOI0CafzWheYq43lMumnfqCyaW8iZe10AyeTW1yu68FA3tEyf8DtEr7M46MVIO4Qzua8laQzMAA23GhFiknUDk75ODR2/5PCEebXIjIfiEtODjbyDbuRmpvw0EkHlVTRmWEnOX0ouCjbPoa3YcnJk7W5kka0jeuh98bt0lkRzhoA2RrNiLuYlCyhD6w9hzD1/haozWwc9Q7GurCxgX9J96vccXtkVWHhYPYzZkJtyLXYeT65F3482A7wWq75LFTFKxWEpi4mp4XU0IlZOIrxugxoObu
 hx6bhwO0
 UINPAUKlMTCexpeWV0NwvPCPTCKvYTtesjlJbDLfdn21x/8cArhUPDN0aiItG0q538TVr8zP9hPzv7/FQpaDiumx1vHn8kFvZ96fDTNaQs2Khm38qEIq1kEYBcN7Om1ENB8D28ilkhFWH9Ha4MshCbFWYXoWwgmXCYGMTyfcOL3BUvkUXrIiLbDbsN1rTxxOHuL2kKXmv9HR+8YIPiWxmLU6xUXIFvy/7f0WIxMaQXsIxUHR1Cl1yFHfO7YcPleqNhQme91xpQosSIfzgKV4qRRfg1gB4G20UkaayKU9F8Bq46FYl7G9XFEQ22qeHU4ULULbpud9ZTzWRX5Bychs66Cluira/CPi23deuzSOD//QCzdJV4vkR/r+g4u5n540NYbN3pn5VUpZ5fS3Q58xCR58iq4hj63JKfIVyLEpKb02zszlWpDwDBnbsfkTPkEEfqutV2hnqzOaaBNGnD5hDZ0vYMqzotF/xdqgCaepMnpgs8xStCuGxsvRVoqC18XNpWbAq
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
apply the action based on their relative hotness and the action type.
For migrate_hot action, hotter regions are selected.  For migrate_cold
action, colder regions are selected.

The hotness is calculated using the age and the access frequency.  The
frequency is counted by the traditional access monitoring and saved in
damon_region->nr_accesses.  When DAMON is configured with data attribute
probes and probe weights, it runs in attributes-only monitoring mode. In
the mode, the traditional access monitoring is skipped and therefore the
access frequency counter is not updated.  If the mode is enabled at
runtime, the counter would have a stale value for the remaining
aggregation interval.  Though the counter will eventually be reset after
the aggregation interval.

Assuming the counter values are zero for the above mentioned reason, the
prioritization logic will show all regions as having zero access
frequency.  For actions that prefer hot regions such as migrate_hot,
regions of shorter age will be prioritized.  For actions that prefer
cold regions such as migrate_cold and pageout, regions of longer age
will be prioritized.  No real access frequency or the attributes
monitoring results are considered.  It is only chaotic and useless.  It
could be even more chaotic if the counters have stale values.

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
index 38720794c9fc..adbdba6dc6da 100644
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
+	if (damon_has_probe_weights(c)) {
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

