Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F16AF606A337
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1tO5sv5
Received: by kanga.kvack.org (Postfix)
	id 2BF736B05B4; Wed, 23 Dec 2026 09:37:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2976E6B05B5; Wed, 23 Dec 2026 09:37:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B12A6B05B6; Wed, 23 Dec 2026 09:37:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 983D36B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:37:03 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 018B98049F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:37:00 +0000 (UTC)
X-FDA: 85575499842.19.9079655
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id A2007100011
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:36:57 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H1tO5sv5;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798036617;
	b=klgwfEKmDEJp2BZCitKPDp3O/hUbO8FqMu5c9w48QobbzjQk8wUDZXkB2XbTO+01EU+LKH
	I2lwYNbCj/HoYufkHGaQsRa5rPcGUTNJEBt04eiD/pz2n78UBaY5IpbTUjX8y/pJNj/Oby
	nwbyjhkgt1La12GyasVzHh6vsxpHSfY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798036617;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i4C0CuSLK/F41pe96hpbOWT/JDYzzG170+3qNReQ++Q=;
	b=m6WoZthOwpvaQCTUIfFToidRMm59bgKSI96I8xN7nvM/fP6B+TOi+JaavSLSOBeRDg+1hd
	TNMoVYMSFSW41e/EhyU0yEg5nTuWphZubdh9n4cVYB0ichaBTXKWDZkWSA/xPmAH35DuaY
	5l2sAsfXaejCL/Bur4L78b3d0jTOW08=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H1tO5sv5;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 124E344DEE;
	Wed, 23 Dec 2026 14:36:56 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798036616;
	b=J342d3UXK5ECRVi9CyaQJ8k97Lf/iMq8lxOrckaOG7ZGC4qQx9r80h1eZ9g34iNTObWO
	 Ocfa46aww2XAOc073mDWJf1Fl/N3mlbBpcRPlQtgeb5GQsiXUrnQtIjczzJim7NUvgpO4
	 w7q5jaHoadXysacMJWUt5XX4SFle+GpRNsatfKp20ee2oDJduQcHeuxp+DNIOVEJSH8ov
	 SozpKOFPRIeonyIMMX/qL6MWavNuv0rH8tblIbQwzVtXlRtA5lBrLpGMgjWCJJ/xWlAYT
	 gxpqV72sZlHqXo9cUfzErlKMlw83IYLrFc75nUA4lXydMc90ht4h/lS67YGeNCYwgXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798036616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i4C0CuSLK/F41pe96hpbOWT/JDYzzG170+3qNReQ++Q=;
	b=K2QjnaiexATyJAvADeXk1bVT6ePxksuQ/A61zQU3EavN2xeElwx6af3CCQ7Y7LRjCmy+
	 FNxiP6IUzKrS5GP/bPB5zaNxsfTfiF0XUIV2IVqGvrMIY+Ml+XG7xh+Y5D+qOdLcF3F3E
	 YhzsaNzKUlxVCTOr9YyyB+bUhdmA7tuE5Akf/z0Z5EGyGnDP5tKuL5L6QdnIOV4IoR6UJ
	 6+Rn4xoB3a2zXbtvM7C6vWybvGOqFe8NLIWxeWsNoVvTZmkQ37kbIejvnkupi9bjs3c9/
	 WW/DtUvVi3n58ldRmru1+OK1SCJ66phLn2IUTi+MbfsHoJ9etfdWkwPCAqB+4uyoNYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4BD61F000DD;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036615;
	bh=i4C0CuSLK/F41pe96hpbOWT/JDYzzG170+3qNReQ++Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H1tO5sv59/riRNrdkHS2QSc2zYVjuC4FnxxaHY91BMZA+VgPnZy6Cbw/uLO3YMfr2
	 3KQRchCmvWTGawJ4PiSpNKeo2IJ2PW8Ek21fG/Yj+1t0ZPlxLuuu7XsA/bI8i/ckIh
	 tlsNDMaDmEQ45p3Tv90+AINIxryyiVFi5va/d3WKRKzrpw1PG7sc+E/BT94cmoh8rO
	 vsrBWZvwsjTUVkEXNzbDSZai8fEonYRHRKK6f2kJzJEjUj78o/HstxnuNMWHUX04ib
	 YvcokXahGlt7M89at2ft7782rlo58FmT7apHctdkZH7GUBhToPp/wlqobuFXZTplE1
	 /SOgBKJypt1dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F4975700A;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 23:36:55 +0900
Subject: [PATCH 2/2] selftests/cgroup: test memory.zswap.max with THP
 swapout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
In-Reply-To: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
 Hao Jia <jiahao.kernel@gmail.com>, 
 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798036613; l=5776;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=UV7MpowtjapVhuQRMSYQuvBXVOCiUtFcTVHdAasJ+Ms=;
 b=ptrxGQ1oyaTXUn1YCcwpLW5gZ2RtM+c/dZ26pRMVVtFOqmZ9QSknm95K0NNPI+pP9PMavSZTk
 qbFHyyzq0piDjuZfdM8/gd3YVpNVl5dAdXqx8apnBhXBGRICfGB42XZ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: kfb8cn5q3ch368jpzeikymfdigqmegbm
X-Rspam-User:
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A2007100011
X-Rspamd-Server: rspam01
X-HE-Tag: 1798036617-463166
X-HE-Meta: U2FsdGVkX18Sgnt1v2dxLgVKRug7iFDmkOdBz3kONiFJEqIToIyAOlANFEBp1RIoCvHYuVyjz5yzqiGqEFHvRPwEArBS75YCyncyWDs3JdcjwTyJ+AsKKQ4PbxnDwvedMFtaDg4neZg+JKxDkyW8RJvBH+5hfDhJDZrmDwM+kw0kAsSNVfsOPMewvyiX/Bd9JQ8apZpdwdsqxFmv+vDhxERl5ua+Rt0wAR/AUIeveXgdrvSK62vAWIqZhvMqlzxYZNHxG63hR5bs1JU8IvdoXFbhg9GBf5iKoKcTBwEKIyModvMlChGekDBvSnxR700/H3dIVwhOS0sOZWsBmsEc3h78ehqWXflOCIJQt6N8+dQ2VZE39ZsrV183OyG5ASDEaqDxDCsPokQKEb+D8PTxWRg6+Jtp8G/LYiKF4MhvuDX1bB/WQKcw1zZN84J+DkcnOE5kmwuu5GI6G6wpgKPVm177CDYtckNLib2aGKAcmBkQQZAnCa2Mdp+Kdsfj2hoO7gDdDO7kj+ngXbrjfmG5N2BwEELuruhItH+fW9B2U2fDuesEMuaDqUMpggaSwMqEgtjbgq/UFqKHMwgDV0lkdxvkbL3fjTsAQB1ccakU48nhrtxp+ghprGHDrPqb8HvFAikMgNY3zBLndGvuOnFxCZCnhvwQ2rIpFnkQ+sVobpKPy3AIJyrJc9tYNHhQFLkc/JL9doBw7hunNqJwCFeRPdq479feqQMSqutt+NLdfXnv9f5dKY0bjOC5Jy1WjtsYohwB9dnV9ZFuymkeWnrMeX7OjULEd69EIq944qqO2jugHwgh3pq0zgzyaZ0J9nACugHHZW+86f3MKAv+1qk0KKuyfEhhdNWa4G5z83AyIdHznV9QPIMU2nIeID6vP9LC5Nw8sZr9GEwSGHpRRZ1w79wgw4fTvxhL8tl1VN78WFBYgv8Wv4b/7815couY49kfV0QrrM9ZH90AJz/eDsV
 OtBykcSr
 KmnrIpeVsuaBvdQj7pNO7GX0mLn5SKWUbyGC9HqUpBkS5B/B6pc8YZ3MIzaRfrv1dYTPBjHpoldqssU4PiEx6OYNltFpjNvA9dOE/NQRAcQVk+lpt0/sWh3WVH8R+GqxLb8r2WLMmIyG/baAr+Tp5HsxTs5rg1HcIey9LtuoYiGB0O1hTkoU66rPg97TRKXUvDGQAx9iQb8/qrnXdpmdWaiMpoo0BFcEt+aoldp/qlrT/39qQlLo1XflIogLximWUhrE4vK9Z93eV3N4GrmE4wMLYVgZ/HJ2gKHueLkvpFqgTz/5PGRk3ZZmcepbI+MLpF3YJMvllboLYz/PQp8Rl/qEFX93PqFiXtJCAApfezvMmutO5wF5LhEtrzso7eWnopuzroapKyDiMhqvwFoKT7Oq0PYg4BtuTVSyfgfJ4dVYanCY7xUBFKJJkH5k/6PuS8zEuwtHebRyCql/qOgbUv2SYuE5TN6aolZjvGvVZzySFPMX+QzPh60/RtcPav+RUVtWT9/mkbsuVd1aNPxE/m5xsEQ/z0+1qaMPX6R+p9S2/jBXTHSvqUnJikhUu5aWJwv43LpJRfP1r4oumcybCnUCd4oE7Czv0cfX3CT7o45BMArgV5D6rrU3p9JikG7qKulNElwAZyNAdjj94Hfw6IIFKsbhzxN6+6m3L6GRJMwebVrfy6XSHNJoWBMCS7ObYeB42u8pGtklEY5K4S4ErJXT14BsakNNW5YW0YNzGqHwjrnaXFuCTg6CJ5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

Swap out 64 THPs from a cgroup with memory.zswap.max set to 1M. Fail if
memory.zswap.current ends more than four THPs above the limit. One is
for a store that starts below the limit, the others are for concurrent
reclaimers such as kswapd.

Without "mm: zswap: check memory.zswap.max again after writeback", usage
reaches 17.3M with 2M THPs.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tools/testing/selftests/cgroup/test_zswap.c | 134 ++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_zswap.c b/tools/testing/selftests/cgroup/test_zswap.c
index 751cb2286610..b123928ae0a7 100644
--- a/tools/testing/selftests/cgroup/test_zswap.c
+++ b/tools/testing/selftests/cgroup/test_zswap.c
@@ -22,6 +22,7 @@ static int page_size;
 #define PATH_ZSWAP_ENABLED "/sys/module/zswap/parameters/enabled"
 #define PATH_ZSWAP_SHRINKER_ENABLED "/sys/module/zswap/parameters/shrinker_enabled"
 #define PATH_ZSWAP_STORED_PAGES "/sys/kernel/debug/zswap/stored_pages"
+#define PATH_THP_PMD_SIZE "/sys/kernel/mm/transparent_hugepage/hpage_pmd_size"
 
 static int read_int(const char *path, size_t *value)
 {
@@ -559,6 +560,138 @@ static int test_no_invasive_cgroup_shrink(const char *root)
 	return ret;
 }
 
+#define ZSWAP_MAX_NR_THPS 64
+#define ZSWAP_MAX_LIMIT MB(1)
+
+static int zswap_max_thp_child(const char *cgroup, void *arg)
+{
+	size_t pmd_size = *(size_t *)arg;
+	size_t size = pmd_size * ZSWAP_MAX_NR_THPS;
+	s64 usage, zswpout, swapped, split, limit = ZSWAP_MAX_LIMIT;
+	char buf[BUF_SIZE], *map, *mem, *p;
+	size_t thp = 0;
+
+	map = mmap(NULL, size + pmd_size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (map == MAP_FAILED)
+		return KSFT_FAIL;
+	mem = (char *)(((uintptr_t)map + pmd_size - 1) & ~(pmd_size - 1));
+	if (madvise(mem, size, MADV_HUGEPAGE)) {
+		ksft_print_msg("MADV_HUGEPAGE failed\n");
+		return KSFT_SKIP;
+	}
+
+	/* Half of each page is random, so that it takes space in zswap */
+	for (size_t off = 0; off < size; off += page_size)
+		for (int i = 0; i < page_size / 2; i += 256)
+			if (getrandom(&mem[off + i], 256, 0) != 256)
+				return KSFT_FAIL;
+
+	/*
+	 * Small pages can write back the whole excess, so all of the memory has
+	 * to be THPs. Read smaps_rollup, because memory.stat can lag behind.
+	 */
+	if (proc_read_text(0, false, "smaps_rollup", buf, sizeof(buf)) < 0) {
+		ksft_print_msg("cannot read smaps_rollup\n");
+		return KSFT_SKIP;
+	}
+	p = strstr(buf, "AnonHugePages:");
+	if (p)
+		thp = strtoul(p + strlen("AnonHugePages:"), NULL, 10) * 1024;
+	if (thp < size) {
+		ksft_print_msg("not all of the memory is in THPs\n");
+		return KSFT_SKIP;
+	}
+
+	/* Reclaim may stop early while writeback is in flight, so try again */
+	for (int i = 0; i < 10; i++)
+		if (cg_write_numeric(cgroup, "memory.reclaim", size) != -EAGAIN)
+			break;
+
+	zswpout = get_zswpout(cgroup);
+	if (zswpout < 0)
+		return KSFT_FAIL;
+	if (!zswpout) {
+		ksft_print_msg("nothing was stored in zswap, is there free swap?\n");
+		return KSFT_SKIP;
+	}
+
+	/*
+	 * A store that starts below the limit can exceed it by one THP. Allow
+	 * three more for concurrent reclaimers such as kswapd.
+	 */
+	usage = cg_read_s64(cgroup, "memory.zswap.current");
+	if (usage < 0 || usage > limit + 4 * (s64)pmd_size) {
+		ksft_print_msg("zswap usage is %" PRId64 " with a limit of %" PRId64 "\n",
+			       usage, limit);
+		return KSFT_FAIL;
+	}
+
+	/* The excess adds up over many THPs, so a few of them prove nothing */
+	swapped = cg_read_s64(cgroup, "memory.swap.current");
+	if (swapped < 0)
+		return KSFT_FAIL;
+	if (swapped < (s64)size / 2) {
+		ksft_print_msg("not enough memory was swapped out\n");
+		return KSFT_SKIP;
+	}
+
+	/*
+	 * The pages of even one split THP can write back the whole excess,
+	 * so a pass proves nothing.
+	 */
+	split = cg_read_key_s64(cgroup, "memory.stat", "thp_swpout_fallback");
+	if (split < 0)
+		return KSFT_FAIL;
+	if (split) {
+		ksft_print_msg("THPs were split on swapout\n");
+		return KSFT_SKIP;
+	}
+	if (zswap_shrinker_enabled()) {
+		ksft_print_msg("the zswap shrinker can hide a limit overrun\n");
+		return KSFT_SKIP;
+	}
+	return KSFT_PASS;
+}
+
+/*
+ * Check that zswap usage stays near memory.zswap.max when THPs are swapped out.
+ * Each THP adds more entries than one round of writeback can remove, which is
+ * SWAP_CLUSTER_MAX (32) per node.
+ */
+static int test_zswap_max_thp(const char *root)
+{
+	int ret = KSFT_FAIL;
+	char *test_group;
+	size_t pmd_size;
+
+	/* Larger THPs would need gigabytes of memory and swap */
+	if (read_int(PATH_THP_PMD_SIZE, &pmd_size) || pmd_size > MB(2) ||
+	    pmd_size / page_size <= 32) {
+		ksft_print_msg("no THPs of a suitable size\n");
+		return KSFT_SKIP;
+	}
+	if (cg_read_strcmp(root, "memory.zswap.writeback", "1")) {
+		ksft_print_msg("zswap writeback is disabled\n");
+		return KSFT_SKIP;
+	}
+
+	test_group = cg_name(root, "zswap_max_thp_test");
+	if (!test_group)
+		return KSFT_FAIL;
+	if (cg_create(test_group))
+		goto out;
+	/* Reclaim can start while the child fills its memory */
+	if (cg_write_numeric(test_group, "memory.zswap.max", ZSWAP_MAX_LIMIT))
+		goto out;
+
+	ret = cg_run(test_group, zswap_max_thp_child, &pmd_size);
+out:
+	cg_destroy(test_group);
+	free(test_group);
+	return ret;
+}
+
 struct no_kmem_bypass_child_args {
 	size_t target_alloc_bytes;
 	size_t child_allocated;
@@ -837,6 +970,7 @@ struct zswap_test {
 	T(test_no_kmem_bypass),
 	T(test_no_invasive_cgroup_shrink),
 	T(test_zswap_incompressible),
+	T(test_zswap_max_thp),
 };
 #undef T
 

-- 
2.43.0



