Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02BB6606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oA29JvrI
Received: by kanga.kvack.org (Postfix)
	id C063C6B05B9; Tue, 15 Dec 2026 06:21:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDD3A6B05BA; Tue, 15 Dec 2026 06:21:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7EA36B05BB; Tue, 15 Dec 2026 06:21:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 77B6C6B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:21:27 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F099A140659
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:26 +0000 (UTC)
X-FDA: 85545976572.03.6D536E2
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 10FD340009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:24 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oA29JvrI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.31 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797333685;
	b=OjhjyZKHJr4ZsUxt30iEMjonDX4YS3g0HxFQ7FP4iYcGh92RCt3S3ZDxQXVHQQSO7Sf2Gv
	0WrtYXD+nVIJm/cdW71c2Qv7bATZOd3FiYmNuOqOpbBMNDIs9k+s/9FE6Kl4Z7kB+Ed0bk
	W/uBOwratdUiSvSM7kfHeRfWCEJV5Es=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797333685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JtGrSSt6DgZurxXEzZ+v1d7ENRXszykXq7YgC3HW4LA=;
	b=nucYSB7yrx002BC+rVu8hRFR/HnfswLOHEyUIxrHg42Axo+OddtsQepRRTFBPCOp0mP6T5
	qeAY+ylHTNtqU4pIWdicPe81nH2s1Nr4kQq8ti6T2z/PudVFFuPFRXjTHzgz6cEQzjUsYi
	6nQozus4O8dNipnP8mryi4L/4A8oqCc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oA29JvrI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.31 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=UszNHEiucSoXcBed1YLt0oW3md2lGKCwa+k9gb53vug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333682; v=1; x=1797938482;
 b=oA29JvrIIp93we6ElKpLK0X9pUmoFgxW8LFy2f2eTshFr1+rjg78FVmHUaVmoFPUzPybxdEh
 G1lLaVYnNpHuszxDuK+Ol7vURpWQwIA2ceffvHP+AIvQOmNYk86vPC8mRKLIix0uwF7kyPKVzgp
 U0Dwqq92MLMWcGJP5pAajeu4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 55ca0ee12d750142;
	Tue, 15 Dec 2026 11:21:22 +0000
X-Mizu-Trace-ID: 55ca0ee12d750142
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Balbir Singh <balbirs@nvidia.com>,
	Balbir Singh <bsingharora@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Yiyang Chen <cyyzero16@gmail.com>,
	"Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
	Shuah Khan <shuah@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH v2 3/3] selftests/acct: cover TGID v18 fields in the retention test
Date: Tue, 15 Dec 2026 11:21:09 +0000
Message-ID: <20261215112109.2101048-4-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 10FD340009
X-Stat-Signature: amhot3cr3i4foxoubh1waefquxgxiorm
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797333684-452140
X-HE-Meta: U2FsdGVkX19qglaEMVSbck9Ob9fjjhQeJvmTalLij33KK/HYEM4EtBFrZL3BCkWM3ZDRbl9u3wyiUtkL5xAkrU07UerdUqaEENyITDQtjLCBhbE2KIZO8DTCW8oxC3LPEwDFzvazbuq7aWbmwKcmuAjYYIYxX2Kpk8dKZe1kcaYI5zFmXuqcKv1QzmBR+Mu/5qwUQpAuOdSAXAHWAD1ah9yYj1ybOX2wplAqGZ9RQRkrDerSmyJ1thkjtQs9e5HGd1lEM2m5eSnRcoXFL7A4LBFoiQNYwEPbY9RmnItdV3wObeDmXsbcoKBPMpUWKJJC5yRllwzo8Ns/Hvzo4K6f7WpE2zP1g/1K4uev8vFh5ta/YMIDc2ZC+fZoDl3d6Z4HjYQzrFzkozdY2n+1Gv+pUgjk7GJZ2Ag/na5OIUvdFfiWCF0UrHD6g8LMeR0DnGWw/T1rzA5IO3OdGO+5nfk8v/YJdGMsttLc4JO6G8fGB5pQfSsVz8ayw7HZS+k/J+vqvRDKmzYt8H1Rxd25z4/3mVlHU1meUcRa7KgwM/oSbWqwNWB8YrmNpf+Dfwx9y6OTSA7ECbWIIEf+gg53Qi8LXQFBJz+06b03blI1sWZu2vkibYxkuAWQ5a8BXWF0Zq2tHocnXCqiiwr7kxksCIdI+R5RHgeafOR9eBQ/ikYV/Vv/q0bd6bWM51u/RW0cw27CGMOgTzHVdmennGSeT80pVji8fAj3plYcZ9QwuVxU1RrqacQF2deTSyQ3z6VkU+LWaona3In9nZfUEqAk8i4G025xQwVEAldGq/a/FbCRNAUYkg/J2VWXySvL95Yo4S1t17p+8FDM3XaTB0dnSZzvgaA76/OfOpNsV4OQG12jRYcdPWlB5vSWTBK3X9WH7Ub180gAy8gpmdMMDmX4MLyZ0gTC0PYSWRVr2umBso1LnRcUecaiMCJTJUiaqeHekzirT8V/p5CgxXljIrEflNB
 GyH4U6Dj
 4KpPbseFNvzn9fiwYune/lNcCioAB6m6LGS5kfI9vcnfbb4ZUSoljLsISbRmKbTon1EtihB5hRkN2lKbh+XzU4oGj1luP+k622tgBYQfklUNVcHiRGpeNntoHuX/z4TJCVKhFY7YhQMZTXbg7QM5z0Le6vs3IlTWanSSFzlR1zVDsO57VioMxqCkSrE7B5NDSEQx8OgkTRpEU0S98JQR7brK+C5PmsukCMo6g6hWmLEbiS5JF8Pa5SNIyayoUqxuoLAqYgDbtadVVRPAQZAt1dzYWi4TKKlZB+hmd8HJP4a6298Xiq2hchO88SAeh6/m+nswIQrG3c0rk+aSGQ5uxIkRYRb68sJnuCB0dSkyeRWS8Yf1TMhol3geNunGs/U9ihoG+7qCKK9pIca6wDjhyRuyNAUzQNcZFZCieTk6n5+9h375dgGRUfYadbYJNudQEJR5h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The retention test only checks that the TGID CPU total does not
regress after a thread exits. That is fine for what it covers,
but it says nothing about the new v18 fields, so a kernel that
never fills them would still pass it, which wouldnt be good.

Extend it to pin those fields down, say, version, counter, and
group walltime. The group in the test has two threads ever, main
and worker, so after the worker exits the lifetime counter must
read 2, dead plus live, neither one counted twice. The version
must read 18 or newer, and the group walltime must be set. The
existing CPU check stays as the first test, easy? right?

The acct Makefile never added the tree headers, so the test built
against the system headers and ac_tgid_tasks wasnt there. Add
KHDR_INCLUDES and TOOLS_INCLUDES like coredump and mm do. Also
clamp the stats memcpy to the attribute length, set the plan
after the skip checks, and poll a bit after join so the exact
counter check doesnt flake on exit accounting timing.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 tools/testing/selftests/acct/Makefile         |  2 +
 .../acct/taskstats_fill_stats_tgid.c          | 42 ++++++++++++++-----
 2 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/acct/Makefile b/tools/testing/selftests/acct/Makefile
index 93a11a28a..edb04bc50 100644
--- a/tools/testing/selftests/acct/Makefile
+++ b/tools/testing/selftests/acct/Makefile
@@ -17,3 +17,5 @@ $(NETLINK_HELPER_PROGS): %: %.c netlink_helper.c netlink_helper.h
 $(addprefix $(OUTPUT)/,$(NETLINK_HELPER_PROGS)): $(OUTPUT)/%: %.c netlink_helper.c netlink_helper.h
 	$(call msg,CC,,$@)
 	$(Q)$(LINK.c) $< netlink_helper.c $(LDLIBS) -o $@
+
+CFLAGS += $(KHDR_INCLUDES) $(TOOLS_INCLUDES)
diff --git a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
index 9a4c1554d..e12a04950 100644
--- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
+++ b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
@@ -120,8 +120,11 @@ static int get_taskstats(int fd, int family_id, uint16_t attr_type, uint32_t id,
 				nrem = na->nla_len - NLA_HDRLEN;
 				while (nla_ok(nested, nrem)) {
 					if (nested->nla_type == TASKSTATS_TYPE_STATS) {
-						memcpy(stats, nla_data(nested),
-						       sizeof(*stats));
+						size_t copy_len = nested->nla_len - NLA_HDRLEN;
+
+						if (copy_len > sizeof(*stats))
+							copy_len = sizeof(*stats);
+						memcpy(stats, nla_data(nested), copy_len);
 						return 0;
 					}
 					nested = nla_next(nested, &nrem);
@@ -141,10 +144,13 @@ static uint64_t cpu_total(const struct taskstats *stats)
 
 static void print_stats(const char *label, const struct taskstats *stats)
 {
-	ksft_print_msg("%s: cpu_total=%llu nvcsw=%llu nivcsw=%llu\n",
-		       label, (unsigned long long)cpu_total(stats),
+	ksft_print_msg("%s: version=%u cpu_total=%llu nvcsw=%llu nivcsw=%llu tasks=%llu tgetime=%llu\n",
+		       label, stats->version,
+		       (unsigned long long)cpu_total(stats),
 		       (unsigned long long)stats->nvcsw,
-		       (unsigned long long)stats->nivcsw);
+		       (unsigned long long)stats->nivcsw,
+		       (unsigned long long)stats->ac_tgid_tasks,
+		       (unsigned long long)stats->ac_tgetime);
 }
 
 static void *worker_thread(void *arg)
@@ -177,7 +183,6 @@ int main(void)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(1);
 
 	if (geteuid())
 		ksft_exit_skip("taskstats_fill_stats_tgid needs root\n");
@@ -192,6 +197,8 @@ int main(void)
 		ksft_exit_skip("taskstats generic netlink family unavailable: %s\n",
 			       strerror(-family_id));
 
+	ksft_set_plan(4);
+
 	/* Create worker thread that burns 200ms of CPU */
 	if (pthread_create(&thread, NULL, worker_thread, &ctx) != 0)
 		ksft_exit_fail_msg("pthread_create failed: %s\n", strerror(errno));
@@ -234,10 +241,17 @@ int main(void)
 	 *   memcpy(signal->stats)   <- includes fill_tgid_exit accumulation
 	 *   + scan live threads      <- only main thread now
 	 */
-	ret = get_taskstats(fd, family_id, TASKSTATS_CMD_ATTR_TGID, tgid, &after);
-	if (ret)
-		ksft_exit_fail_msg("TGID query after exit failed: %s\n",
-				   strerror(-ret));
+	/* Join can win the race with exit accounting, poll a bit. */
+	for (int i = 0; i < 100; i++) {
+		ret = get_taskstats(fd, family_id, TASKSTATS_CMD_ATTR_TGID,
+				    tgid, &after);
+		if (ret)
+			ksft_exit_fail_msg("TGID query after exit failed: %s\n",
+					   strerror(-ret));
+		if (after.ac_tgid_tasks == 2)
+			break;
+		usleep(10000);
+	}
 
 	print_stats("TGID before worker exit", &before);
 	print_stats("TGID after  worker exit", &after);
@@ -251,6 +265,14 @@ int main(void)
 	ksft_test_result(cpu_total(&after) >= cpu_total(&before),
 			 "TGID CPU stats should not regress after thread exit\n");
 
+	/* Two threads ever, so the counter must read 2, dead plus live. */
+	ksft_test_result(after.version >= 18,
+			 "TGID stats should carry version 18\n");
+	ksft_test_result(after.ac_tgid_tasks == 2,
+			 "TGID lifetime task counter should read 2\n");
+	ksft_test_result(after.ac_tgetime > 0,
+			 "TGID group walltime should be set\n");
+
 	close(fd);
 	ksft_finished();
 	return ksft_get_fail_cnt() ? KSFT_FAIL : KSFT_PASS;
-- 
2.43.0


