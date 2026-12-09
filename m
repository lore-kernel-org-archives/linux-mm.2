Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C0B7606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W5Nk+RWC
Received: by kanga.kvack.org (Postfix)
	id F40A36B05BA; Wed,  9 Dec 2026 11:24:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF1BC6B05BC; Wed,  9 Dec 2026 11:24:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE0916B05BD; Wed,  9 Dec 2026 11:24:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B24F86B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:24:37 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3B974140451
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:37 +0000 (UTC)
X-FDA: 85524967794.17.CF9E497
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	by imf08.hostedemail.com (Postfix) with ESMTP id 28B8A160006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:34 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W5Nk+RWC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833475;
	b=rxEuKB4YKtqA0IjWIe90WQiE/dMCg1N47cXz0MAs+b531ff+SbUmWgAzs/ZqlHNW9HNVBk
	1TUCOwSCnG+dIOlvze6YLmg3Bpre6PAQLrq2XJhlQGZgZpiIAf7KVYkW2E1ihkjCR6s7Gx
	JuohotASkX1JnVcZCTf3IkQQulW0xPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8ch9vboG0aPGsj9+7UQlPoEY2//FBCiF8ZAqDi2HxOY=;
	b=7PjW8lWQRBXDwliXCVLdDb6MLs2HJOVstKswCRr2TEYH3e5sWiGtgczS4OlPXQvcxXGl62
	shzPWIMXcVrhWP2vUNMOTz11dXQ+D3NAHuIg1freq+V8fe8Wag72+txnMm+9pICk6tugVJ
	wehMCMsV3DxOSZ4Sz6epbkVQMERyeVM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W5Nk+RWC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=MQXRenMIiFP1hbA7S6WB05NK8C0y8bqPQH/LxWjcLrw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833473; v=1; x=1797438273;
 b=W5Nk+RWCfn2h1lwsxnN7Iuqdh5Hj07VG2tTsTcskt54chkaG2VkOhxdByjxw5+2HFvG1WFLP
 DN6pGTgA1oQkzh43CrCasEYQRpawZJAUJEjOPAlAeEixYfTqNHis56cz0jpXO9jjtmp9vIbq3wk
 qA0jPKpAVJz3YYFacSCY9c9k=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 723b30addb4e318f;
	Wed, 09 Dec 2026 16:24:33 +0000
X-Mizu-Trace-ID: 723b30addb4e318f
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 3/3] selftests/acct: cover TGID v18 fields in the retention test
Date: Wed,  9 Dec 2026 16:24:23 +0000
Message-ID: <20261209162423.843454-4-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 28B8A160006
X-Stat-Signature: nm3zjojuqfawy67yj1qur7wfy1yffw3i
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796833474-507232
X-HE-Meta: U2FsdGVkX1+dMky9TvIOmlgyV8p4MWjkcuHKb4jEGezRUZ0zQvfdIQHt6jOTBuEoCnPUUTu8dXappKkH79t7bEn1lly2WLzhKpri2yEgdNTWPGzpvqRNxapgSoSVxr/jogxLAsUun52dp48a7RifhJOxSxuGNA3V1ikdpAaa3KKC5wRvzqJwRB7jZn3H6AKdPliJipVsz9iY8G1ypQEvnuxWNO+DYMDuZKY2azr2xT9QfLv3p9oH7H7sugvd/2eZF73ffzNf9fWYCfVLOHtG6lscza5wfp1VNCkMTdZnKRCgw85cT6aVA0ArzE6kdASIEkoyQnB/VwlvAsT799VXu+4+LZhl10XQKSSZJLB6td597clMTQJI+ugm8RrtOpAOTB5Xxmg1nnggdmYhYDrCe1SJTSNbX8rNTwNyvEV+bZ6SWllCU6mDQB8G2egICDaeI/BDXhCK/DH2PGDR2Zscx0JYaKU+t6KX2CoGwC7QaPCnNdKnPCQegrQazG3hGDPvsVTqpTKhTKN2EMRRwslQ69qqH4e7R9Fa1nvJxYOCFgdd7Pg8kzA7kxX53/szoAhZjjXEe+qC/ZEnS6MqtWGXeSQW5TUp1pD5AtYKRFC5R0aLZ36JCuCII9UVrxomwDDfldQ45psZTZXSE/uZJDSM92xjCB62v50iQ8hvhO72LYfkcS4u3dvgHO4VPvj8Rhsx7oaF2Ktud9RSS/wNQ0V4aqbdER3VeIg/YdDS/yT03sDheUKqX3Rwjom7u1kaa2P0MNwEBDktEKwXAJM2GfIlfVeI/bK+QhZNek22ckVNu1CXKbfaeU+P5K/YTn+HDFLM+vd4tc2/ji8TG8ubWNHD07CBdxNq3nAk/UxZu90jMMje3o8xrAzPb55Iw5YXA5urQ9sK8SPx4owStIPa4jHQKmag90lfJW54eN5NKvlrUjg8grc5oWqbNREUhh5xG3tMeQL72WUW8X1hZVCBT2I
 d8oYFAOX
 BgbbKq99y06ij1ta7LL863mEgluf63uGgw++VWLNOAMt8eDCTXkNjcENNirk+b0H1bVF3no5tYfteFBoz9Vxa/iWDdHmREbN8GahdSCHeqyTnnRCLkq58PaE0nvIPDO+S531PgAcLRm8vypOcmd7mXXqqcFfdmffzWFeB6vLUWXixifYOD+bXXguG8anCJfpvzaJx1sa9zL/JfYV3AkueS4WAS1jg4EcUfmwXAfydu1JFZGU0+Ph+RQtUVJMj8gELLdaDpE2MH4QX5Y6V7C8YzYhMmdvthf6qjKT8OUCr/H/mkjCw3R85VL3xvVqNyYzAlVcoM9CQNNTYSAZGuknyLtLbHxtj3XMt/I5WQb+iu2VqUIGR5GQ44xGlTy53xlfPIoLQuvIzKPxzhXCpZYo7i+OWDsL6lh45LqYHnDfl6bI0P6SYiZkb8jOEJoHiNyLSdJp8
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

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 tools/testing/selftests/acct/taskstats_fill_stats_tgid.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
index 000000000000..000000000000 100644
--- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
+++ b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
@@ -133,10 +133,13 @@ static uint64_t cpu_total(const struct taskstats *stats)
 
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
@@ -176,7 +179,7 @@ int main(void)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(1);
+	ksft_set_plan(4);
 
 	if (geteuid())
 		ksft_exit_skip("taskstats_fill_stats_tgid needs root\n");
@@ -244,10 +247,18 @@ int main(void)
 	 * If the kernel correctly retained its contribution via
 	 * fill_tgid_exit(), then the TGID CPU total after exit must be at
 	 * least as large as the TGID CPU total before exit.
 	 */
 	ksft_test_result(cpu_total(&after) >= cpu_total(&before),
 			 "TGID CPU stats should not regress after thread exit\n");
+
+	/* Two threads ever, so the counter must read 2, dead plus live. */
+	ksft_test_result(after.version >= 18,
+			 "TGID stats should carry version 18\n");
+	ksft_test_result(after.ac_tgid_tasks == 2,
+			 "TGID lifetime task counter should read 2\n");
+	ksft_test_result(after.ac_tgetime > 0,
+			 "TGID group walltime should be set\n");
 
 	close(fd);
 	ksft_finished();
 	return ksft_get_fail_cnt() ? KSFT_FAIL : KSFT_PASS;
-- 
2.43.0

