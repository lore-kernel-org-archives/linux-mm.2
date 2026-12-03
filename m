Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D5DC606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3vQxHMf
Received: by kanga.kvack.org (Postfix)
	id 4CC226B05C0; Thu,  3 Dec 2026 10:14:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47BD56B05C2; Thu,  3 Dec 2026 10:14:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36BB96B05CB; Thu,  3 Dec 2026 10:14:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E86C76B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 29983A0797
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:04 +0000 (UTC)
X-FDA: 85503017208.19.DFEF3A5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7805340004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:02 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R3vQxHMf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310842;
	b=xhDw0qNAx8azhBRinj5deF7fCL7yPyn3269TnJwpju22NZK8B9rKK/qYe7onhbCJ4lMLOy
	/IBmNYZ/ZJFCgwPD3r82yaHnt2ngn2TT4A+sqUOqvf+Q9DHOxXhoecylyfaA7NMQCD1JZS
	SEUs8bui9JH2eW56GWaTqLe0jkb4zrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+rzBAV+nzFWvvtQcZ85/JGAuq/UiHFLxPLBgLSWW7M0=;
	b=TRoBO2C8a3PtVHMaFcb4hqmbwoIFUMJJSw2l+IN/dZeZEnfCI0szzm3kIqB02ib5NsaCzD
	/heITsO2+rpr5zMMeFH406zoJLi1XYRecArwKdUxPXpUum8bSXq6rKYFSS+EZdE7acb3Zt
	eNHzgkltVM7RbFXAFubYds54rJ6xzGs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R3vQxHMf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C039D405BE;
	Thu,  3 Dec 2026 15:14:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E6E1F0089C;
	Thu,  3 Dec 2026 15:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310841;
	bh=+rzBAV+nzFWvvtQcZ85/JGAuq/UiHFLxPLBgLSWW7M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3vQxHMfvWYv0PLoNz/dlsI9WtXUDYBAbTDLWt1kiGodRpkYmp9WszgSDgGnpU9YB
	 51LFUX64HnC8zEo7lSgXiId4h/FZ5SUv8D7u9yxDUNkz8uPDCGMBj5Frc/+GMABF6d
	 r8DIIrUJhSjWXaD8B6uhjiWU62y+o8sHzJ2FGgYli3CAY55FHRrPaMg4ZASfE6RGSN
	 F+lRNd0BaNBsrSpU7js2GATA4GfGlnsByjY6KI+XhsVwbcCDp/F5AGsmHxkIcmvLT3
	 Uhpg+v+vShF6hXwbhS+ESYVicBgiQ1ZzVJTYZ+HisNyBNB5NQuoRys9R64n41kuGwq
	 hvyd+BIPBhzpw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Thu,  3 Dec 2026 07:13:51 -0800
Message-ID: <20261203151352.731319-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203151352.731319-1-sj@kernel.org>
References: <20261203151352.731319-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7805340004
X-Rspamd-Server: rspam12
X-Stat-Signature: 1zdxo3j7umyz37cq6b6sprm7offqxuyw
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310842-632128
X-HE-Meta: U2FsdGVkX1+os+aZ037N9xKgdnO1zDmAfiHM4G+c81SmvG1AZr/ykJgqlNr1JhsOJeDcwIZIPdRRipoYKA4/oy5wrImgg6dM3zNplXFIvzJ+RaRDJ4sW1B783jMAewURC7TJSvbFThvANnKZZjHeqaLHUA9KDZHTgKLeuqURa+0Zh3EEq9fueoxvAFLwMBTmMso2jcX2YA916eJqKsjcqRmn7eC4eunlaQuEr8OImZqIRK+tXtjBmwoM4ZYKQ9+Ha1NNOLSSzCW5ZSOy10vlrhmzigEG5CSK7CIvRcOdyueznvhSs63/gydlhA0t+CvEpbhPqub7i8JFOVUdGwdjeBldZyb7zNebeyTtYAnA5D9w/SWQjKSU01of0dGSpJ2+BwtUL/l5iI/Bgh+ciJ+1ZEKDZnW1eeog6ZTaAXv00+Dv8zEPxgbNDyUCWeGSoZaEuJPUIJbv6TbV3XzigyZmr7CT2E+1IS4qXJ3pQAjJLQhLTiK9wxUu4EZIath9NcPbmYlRq6R+t6DjIcHCcdqNCiXE7AGVeRikpYL/Ca4332xZq5AQnP0M07We1FW+W0VYgZnU+UKfdlvN+1NRxTNiZPrN5J9FDZl0gNkgjqnnPszWgmm9JVff9CHMnIntToXgxLrC5OLoVctSzIY/XJpGAM2VBi15vdMtUF3YhZldtlNmuSTicQD6Tn84BbYQYh0bj4o6U8U/wVYZ7BADgJnydd+szQ4Pw4zqRe+MT73qEDC0vjP4PqMA1trb2fneBwDr5yZKwxH/TUzn/CIDBF9PubaitOa1a/kTCEKtRKqNttoIU6J4YOsjTngN8cqqkTGdctIANEUj/E7Myk5irfGmWq8H2C25MPNm0bW/JwMNHS17XZo/3D8AN10mnOELqeI03eQjKALLE0qJuGLFuq0wUYziObcTYtm9mbU6t0jj4PjeHDOoNFluvOb7sTUgWJFlavWWTS9mitpeG2jTYpc
 /M08ads0
 OKdW+HF6VTtdCiHnQc1KWmYTVud57Hqn0ux5PykXd3gAg27uB33xNnrCGw7BcCSglh7MicfMEAv51hPAJ8Zt19WW/aZuRCbc60363iigbS5Zm8GZH9EYpkrGKGjGXM9L70wC1d0buVk0oXoArtZW5bE7ZmEinruHu43iFPOzEcKWgkeVE1pWtZVUj1xzKBOhX2BNQEiqgn2IydGGPQMjCp4OrYK8z2f2Pkuexyw9rlys4VoQ7cEiuFoJi8/L6jYvOtIFf27ft0IaAgIn57v3PbhCgZFezDZS4nQcx21HqCutsXMxZkzt6oO5G9gJTe+n61slrRqFlFVq9DdL7EAYp4lV5kVbHAyBOGLn3/ZYQlh9y6UNsSxkic8x1xg6Rd8FcuMME5Auym0XpayJy5qoD6V5dJKfdPQasHkrN1g0PH+OuabPwU6OP41G/cP9F7oAYik0le8qMMrLMy1FeDBcTgMzr2BTmDNFlmslKHUetDqlxogM15SIywjxxOXId0Cl9EnFE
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

