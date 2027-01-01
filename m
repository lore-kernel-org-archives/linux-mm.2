Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5FB2606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 19:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hw8lat8T
Received: by kanga.kvack.org (Postfix)
	id 780216B00EF; Fri,  1 Jan 2027 14:27:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72FF76B05B1; Fri,  1 Jan 2027 14:27:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 646C76B05B2; Fri,  1 Jan 2027 14:27:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 403E76B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 14:27:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A95708052A
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 19:27:30 +0000 (UTC)
X-FDA: 85608891060.11.2A8B2B2
Received: from out-111.mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	by imf17.hostedemail.com (Postfix) with ESMTP id 8129440003
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 19:27:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hw8lat8T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of aveline.noir@linux.dev designates 95.215.58.111 as permitted sender) smtp.mailfrom=aveline.noir@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798831649;
	b=ndFiRjx3y7d19Sp3k/xfS7rYOBOy4c4wqzv6PfLvUOkCoF1FZHx20uVkCSErYPYA75IaZK
	DGkmU35FsZOTrzmOFhR1YdVaf5GA0I7dhsoagkNZDS6+4hGZXEuT35X+T5x8CCqIPHJK55
	5Ju7/ed+WwYhC0uXneaG04p8r0vDp3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798831649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=IKZF1u7X8xYpsnYIdth3znZao8z/+/VLhVqsiWAHHjI=;
	b=W4G+ZXZecfMIB7kHzO8gyTB5Q975LsbQj9KQIG3bi4W+oKPYli8AX7z1wJCcBaOKn7H9n+
	1MQKjYoacSDmeYse3iBOW/WKUHKE2zr/o0uXJW86EVHBezJp+3XhlpDPTgBYymuVFWKPL8
	H/xTLZZqohH3tqzFUep56ZvBlxItTOg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hw8lat8T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of aveline.noir@linux.dev designates 95.215.58.111 as permitted sender) smtp.mailfrom=aveline.noir@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9cuoOZk362Tuj6HpOJWF2SszwfqqYYtUewh3qWoC7TU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798831646; v=1; x=1799436446;
 b=hw8lat8Te3Cfx6V6IIPgpC96JHk7OzvFGV162rFvYA7QSCLbPYL0bsjtoPxT2mfmv5+m360p
 7JJ6wEtzZ2k9yCtS0C3xLjzmrqdeHoz7iUzt8109LpcS5Bj/G3DFjr1C/XCaelRYFLFHjs5sCVM
 d8UBew242RJ892FfVIvcIQAA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7437897cb498a0e3;
	Fri, 01 Jan 2027 19:27:26 +0000
X-Mizu-Trace-ID: 7437897cb498a0e3
X-Migadu-Flow: FLOW_OUT
From: Aveline Noir <aveline.noir@linux.dev>
Date: Sat, 02 Jan 2027 06:26:45 +1100
Subject: [PATCH] mm/damon/ops-common: score pgidle_set hits as cold
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-mm-damon-pgidle-set-score-v1-1-f4fdd2ef3bf3@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMywrCMBBFf6XM2sE0IK3+irjIY9KOmKRkqgil/
 26iS5fncs/ZQKgwCVy6DQq9WDinCv2hAzebNBGyrwxa6UH1SmOM6E3MCZeJ/YNQaEVxuRBaOwY
 aw5mGU4DqL4UCv7/t6+3H8rR3cmsLtoc1UrVikpvbFOPxL90usO8fSRZqxagAAAA=
X-Change-ID: 20270102-mm-damon-pgidle-set-score-bb8fe8f9e75f
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
X-Mailer: b4 0.15.2
X-Rspamd-Queue-Id: 8129440003
X-Stat-Signature: w17e74z4owgjcneniurrydbhqen38776
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798831648-190282
X-HE-Meta: U2FsdGVkX19gERk4Q2Ds+2/VONDoTet+Cs4pzk8xL32EkW+ipUhnTONvX7yt+MgiqKAFGTqy9n6jGFC5zE9ETcvoMB4JED04mthTi3EiG6Z/xIglQhHGKGgG6ESoe2R3FhjPaxHvg6mBQ5OhimDbWoy+6tXfqBDqvt4lMQ6QadA3v/2YqCikpHn2cWTCRKhOTUPCyyamM1q7Ew3SC1hDJ+ypArzvJPblp212tBshMcRh3RGVKNGJCn2QoyO2L9ti9k4No6WCBrIKiLAVI7lUw5ZhrkEi4kJ9pklXRmzyLS80T560zVrl0auanGn5PKEsyTMt3TyQZO56DDBDQrOFKxEkb6lo8ef6PXOTukZwq+jbB5dnEXM5wQ7P8zBF3QAnn/fyzo1+3w/DWhckL5gZFewGdwf2uivSBKTuDZIicVCT5invlBC+JY05ekkfH3rFVRPAdMuHhAAy+Gfrd7yTx8sC+YMer/bGvodSQcPeWJSX8MpwoCd34zzjtAO6EIYmBxoRdZCDImBpGnQ23R0rySJ85XAFeFEEsdoJ72LYIZJMSjsdwSrEY9VOSnhF2psUIPK0S1klDKs8uh/wye7l1m0c/9F1YrgtycscInYKhmycXrFgBAvQtEfvAxPzMWYZtE/vRpcvS+zfYL7riVRZtbqZfttReLiThnEgptk11W3tE2h3c8gFNNqEat/iKTmLYdbWSlqIG6GyRP9h9zUX+IorPTolzIUV5VhR6sDoCSlOXOWNJoijyojAeLJ0RbIrpHKzhnbfzrxyiYgcTUgUezGY2xOlMb6K3CtHTAOfq0W8/pULsLZsZUBdBtfRXQ7nvUlXSTUOC7VtS6ZKf3vJ3NwoRiO87GFnS9JZ4JLfvxEdJvts43vbeTZLBe2RLjZObWHvNPkqCpwfRwmxFl4k0HLS/U+nwrKq+OV29ASeQqrW7igVXM1V93kqNALYPfuEL0IRyTWvRT8nyzWTWD9
 EgX1iZAT
 LL2zJR/Sdr3JEVXoTfnI7hyFK8zVrvxaBdGWIFTjJ1GjDFZKDmJA2mAlrz+t+hKJxZ92qSkLIm0EIfKvQnDz3twNtwMnRTgzaWnk6+4lRaKzp51dKWwpMCr5ViS8rvClMDszEP3WGKVEywOZGAqzM1/KszwvN2cHD4T4FsT+NFCl2/d53XJCg1YqMXsQvBnHXBtWWOQOXPR2jdKZEH76XlI+ovqTwWCTfB5CHJLGufe9NWfeoABU7DKnwqtfS1hfh2C3JuwHoho+cLLU/EdtAnr/rnlJZTwMaczy/wyPf157793TzjP/9UoULljM2vsy+CFWcg5NCKEF3hGdGpQVP1f+aSIoTDiZ6Ad4ug8FjdwmfqzOROohz2FOdy5LtWlKvH6EBqwN/u3yIOd8bD0yJEdQj5pib67gdNFf6Ugnl151XrPwPUcF/Qgyj/uQQKBAPthIkoaC5HYKt0mgAoNkjf/7XHVQVSDyOLaEUVw/oKfCv0xbtpu+rr3QI+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS quota prioritization is inverted when a weighted pgidle_set probe
is used. In the worst case, pageout and migrate_cold reclaim or demote
memory in use while leaving idle memory in place, slowing down running
workloads.

This is because damon_freq_subscore() counts probe hits as accesses, but
a pgidle_set hit means that the memory was idle. Count the samples that
did not hit for such probes instead.

Free memory never hits the probe, so migrate_hot can now spend its quota
on it.

Fixes: 24b47acc6320 ("mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()")
Signed-off-by: Aveline Noir <aveline.noir@linux.dev>
---
In a two-node KVM guest, migrate_cold now moves idle memory that it left
in place before. The same test on bare metal was noisier, but points the
same way.
---
 mm/damon/ops-common.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..6875f2f0bab2 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -165,18 +165,38 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct *mm,
 #define DAMON_MAX_SUBSCORE	(100)
 #define DAMON_MAX_AGE_IN_LOG	(32)
 
+/* Return whether hits of the given probe mean the memory is idle. */
+static bool damon_probe_finds_idle(struct damon_probe *p)
+{
+	struct damon_filter *f;
+
+	damon_for_each_filter(f, p) {
+		if (f->type == DAMON_FILTER_TYPE_PGIDLE_SET)
+			return f->matching == f->allow;
+	}
+	return false;
+}
+
 static int damon_freq_subscore(struct damon_ctx *c,
 		struct damon_region *r)
 {
-	unsigned int num, denom, samples_per_aggr;
+	unsigned int num, denom, samples_per_aggr, hits;
 	struct damon_probe *p;
+	int i = 0;
 
 	samples_per_aggr = damon_nr_samples_per_aggr(&c->attrs);
 	if (damon_has_probe_weights(c)) {
-		num = damon_probe_hits_wsum(r, false, true, c);
+		num = 0;
 		denom = 0;
-		damon_for_each_probe(p, c)
+		damon_for_each_probe(p, c) {
+			hits = damon_probe_hits_mvsum(i++, r, c);
+			/* More idle hits mean colder, but this is for hotness */
+			if (damon_probe_finds_idle(p))
+				hits = samples_per_aggr -
+					min(hits, samples_per_aggr);
+			num += hits * p->weight;
 			denom += samples_per_aggr * p->weight;
+		}
 	} else {
 		num = damon_nr_accesses_mvsum(r, c);
 		denom = samples_per_aggr;

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20270102-mm-damon-pgidle-set-score-bb8fe8f9e75f

-- 
Aveline Noir <aveline.noir@linux.dev>


