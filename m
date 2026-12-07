Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16289606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IdB/8J8p
Received: by kanga.kvack.org (Postfix)
	id 600FC6B05BE; Mon,  7 Dec 2026 14:05:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D7A26B05BF; Mon,  7 Dec 2026 14:05:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49F5E6B05C0; Mon,  7 Dec 2026 14:05:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D27016B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:05:11 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 64C2A160A64
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:11 +0000 (UTC)
X-FDA: 85518114822.25.1BFAB3E
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	by imf22.hostedemail.com (Postfix) with ESMTP id 88016C000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:09 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="IdB/8J8p";
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670309;
	b=WKkEH1O4arAXk0FYrzcFGg0eId/Xj99fVxgHkX4OLtWmcdJur0P7GXYC2n6WmegPEYt6H9
	Uj1l0g6wGnIRUrFmLIzGNQu5aZJWKiHVfD6eaTjFrRzbwIO8QM23OQQzWzlbSOXVc2PrjH
	vr3f7jKDPiy91dHdPkHJsKctv8qHSuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670309;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
	b=zBZYS66PoTpsAhvEHcnpgo1MH23R5IysY4tVxC/eYBB3Fhct3mVqdkPcN1Dk9fE1KNG/xk
	FB7bXykuX90bs8SlNW9XYA80oblusXwx+jX+9OdyCLMH4OPKQL0cgjnRj29B44iN92MgQ1
	V7RbCfICYCgbDYpVZeKZxuLUXQU/ipo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="IdB/8J8p";
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b724a664ebso2040797b3.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 11:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670309; x=1797275109; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=IdB/8J8pb1RYm7H/TEoKtGipXnVRL3BtSBoYNWa3DiWq+SfKXlEZmpsDkURfXmBvS8
         S8x9op1aBI3Qrejn5DM6ZdSLTbmPbpdjT+7bS+WVZzB1KVjvZ3OkFOSVwmOqFmD94jdZ
         7Wwmoupx63+0tLo+WzG1uTEkx3MYhv5bN4uaM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670309; x=1797275109;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=cYyL+1XZlA5KHh5p7XWzByYJo9YL9PCqYuE1MwiqddMTs2IP4lwfd5oMhDQf5Y+UBI
         8lMUmDB69Xpbiyoe0PGA21tkh2a2bUavxyxPAh7TfA1rZ453tysR5TVh23ItGxaRxpNo
         GN1atMG9kS74CbYm/u3D1e8A0OfzDhltYSDzzMH1os45dX1CdSydZO/WJzAaW9uzaIAU
         wY6tOim31NdcbHE8PFC9d4B5mZBdOADkBppFB0ls6ibPd7ysSCxCG/kXChb38EK7eOU5
         qVXmXCqWqSDe35bf3qQTBZKX3q+AGmSyGo6BWOrdZKyrWXxVvMROs+KvUt2xFm765v0G
         XdQw==
X-Forwarded-Encrypted: i=1; AL+hErFLsgerS5+z4iE2xyqR6snbXfyheJ83BQyGkWnYkWQ6aSeHuPmsww1THyjvSRBPsLBwH14WyupudQ==@kvack.org
X-Gm-Message-State: AB4q+uGKUSRQQ81pJLhaBbLK0W/qr4oTnAhcIkFhpDDdiYd8WIoCO2TZ
	3mNhJ1WAVjdV3fxrLE6sH8lk1ctyKZwkPRZUFQzxSm+8EFc/QiC6nQfK0+YITpujNVM=
X-Gm-Gg: AZFdTZdMaRFsGBRk7gHZw+qO7Q86+3ULal52gUCk9DGaqE8FHYfIN7yGffEsgfkrVUo
	QBGypZ6CtyXS/eoP2IoYUAzAFnp6gSXgaB7KEeu1S8PF7wdHhYUO3oFTRaLucFZqw/6FdHp9asH
	53h5kISiVGbYn1f+elILpIl2Wpw7wpnuquoES9Sky1Mg+5/YOWGwsh6vOse8mCja6cCWI8Ij1Yb
	nfuVUc73EZYx+L/t/RpNtjLFWHgBaLcMfEPckPMXLpVIKbQFSLw620TZaooc+YcBJq204oF1Mda
	STtR07EfJBsYI1L23VpY+XgVIKekcynsv6ukIo8rk1DKHYd4Zy8r7bl4A8AT1EBVx4ImnKsiUzm
	Ej7v6twux0X8Rx87Q+QeuVevOaRTPNHyxMnWc5k8BuYJ/j0HMvc7Bpucr0RNjAhu+wKPNBFbLWb
	ZHqyYFJpoKvqQyn5e7NT7eRWCjQVZEbmUaSQ245T7Gc7EOuxjDheQP5/7WWf0M9GpHUxawtFXZ0
	BEVEwPQCY4U3xKywjSRbHpgfNrJcki2BQCEFK7E3c/gi4a44skh4cG4QSgaT86oatUVAGJT79h7
	wSxqn664nh9eQHIuTGNEB1t3yAiA/K6K0pRtLxysDs/4JxXCdZbeEH7/NiTWECRo8/MD3O+rPW4
	HgUixTb3QQ3J57TQ8WUQPp+Mc88ItK+XhDUIPkzyHsjG3RV9rfniNSEdd7FtYCdyBWzFMOqRgSH
	Io3Tr0OJVOkJiFY1DbyWgPTs7aazkm3haasW+yVUwi/N3UB0ju29f0KAdhpWvXZE4zPgpPRYWSb
	h5qVu3uD55l7VoeJok4T3c=
X-Received: by 2002:a05:690c:6813:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b660d9e0c5mr37692047b3.56.1796670308616;
        Mon, 07 Dec 2026 11:05:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086858dsm49855357b3.7.2026.12.07.11.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:06 -0800
Message-ID: <aae18b9d1db0033d109b0290386c8d36f18a7e68.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 88016C000C
X-Rspamd-Server: rspam03
X-Stat-Signature: gqhh3dt3c8nbz6of8gw96a3e38fbnb79
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796670309-220257
X-HE-Meta: U2FsdGVkX1/KLRdHPqamEodc4pxp4WQ3x6yloxMOcrQmBiRHIzmArqc+2xOx5/2AZTTWg6m+PkPUCTJT1nwfRmn317p+GSPVLpQfMqH8X6oPLi8LNH2yFGeIezeMkvB3JtsjXxINr2BCIID9DZWLNTryLRKkZSCXcdr5GaVMKsdkRN9HF4VVKleYh60EnijzaRJZbRb0wEpV+1d0IiX30SvcdRAOrcva3rdVysShQ8g+74J5Dp574bAGEr140Ekpni+uf0BcuH2VRErjuYiC4db3mJR2nc1czwEsnRImhZ+EV1mtHK+YlUX1WtdIzc1xBS+d3nUGlhjktP6bawuR9dbtF+1bteMEoxGvSTFyt6RCAQlqEqOXYjU74GR++oyViAziNShtz2qRVBfS50h6lCQR4A0wrC479k/ZzEqqPgeCeNPxsbK2e0uxpUrfQ9fYr0MeGHXY78SjE7F9cj45UFeMCvfRLaP0f+RPiNiUfhCg3crdWjD9Wz9lbS7EsoG5t9iMwjWrJWjOaBnkhx46v2obL78gLEYrGFs7cCCvjbKgNTRBBYRIqtieYYVtdt6EkOP5fxZk2vUOxNK0uUD43ocam7+E/Hs74QyClDIZIEK4wCNovScShtLQIPgemE178NADN7OL2r/YRpXpfJ9JQ4m5Bkbah7r1AzFS36FyqAR96mhYJXo2UltmGh0ffoHoRUNOhKGF0S6FHhx+skDQVMxYi2OpnGv6ZtM2Sw0P3//bCZd+ppmG/Rgu588FOF0ApaJcLU7LubjDTpR3xL/h4/AXuzlbOg86QG7L7lq/8lCuFaJFclupJi17jpr8UN7yo2xibBlIM4PK/+NG0UW1rOYd5W+LlZJ+BZDZK6ge7LXhOSqPhWojSUicPRG1CBoL+sGvoSJ8FqoeyNsZ7cQeoEEIS8ozA2446u0D44uTQhQY8SDIsWE3KIJmozrmWct5d/Skefp0LapD22aerBI
 g54Qj8SM
 74X+QQeaLZFDpsBviThdO67ZYgdM0whpGvIbM5yo1QWvcSXgvKD2bfV5HwIGmReWdnD0H8MUEXASSdepnIEvjVsSHarYjdTqRFpZvawMsRVkrB793hbGPzC9kK5h8v0nJ1lk6FIGweYWRue7XCgw5eV7GZRKnrsKApiuD+QnAZ1fzZhJgmVuSH8AlqxMQm44ZHABbv5pzeOTvQa+fe2smXsFoWKu9bqkF99kT5Y+H19JYzEM3ywNMhAjTZNOrXvX75tLFTZ/Vg3XO1VXtAu5YiHQLWl4vQChG/3SxaQPxP31S5atI7yBE6M/Q+QlNU6JlEea2ytKB0YsEQImx9WdJT2/S9PuMA9qglh40/rGH5lE5x+HTjRPe5F8B362bXMQSgtxxrCTE03EdTNJjGikHXORPXSmV0v2Uef3kfuGhtQ6pJzVQFJSHUSmf0UBbsiv26Tc4aOa9eUXoPubxoJvcitL8TTbROCRUTaD6eue0j7Rqthioiu7R1AlC+PMMLnyd/JbWwiwv/ylWNIXPHVks5t1auVHM3GvEGFVTsZzdJ+Y8WXnT5fI1vvV3x7tUiI4vNQUrWTFg4tKKrTqhctrthLiYPCQPZbS038mWHndk03vxqckn+7g6pjytRBSEhJ/E2fNbQugtM+fime16A0IOviHeT69hzsJowUvmlpRVepbJKSfzUaBlEHWG40hcjOdZFKPGHTGdzwmap2dOsW1u3MJ71KmbPnY00Iy008Z3t9ynfspvttk3ct2zCxad2TgiuMjHGCcgfHO7qNk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_kmem_memcg_deletion removes 100 child cgroups and then expects
memory.current of their parent to be within 64 pages per CPU of what
memory.stat adds up to. That allows for the charge that each CPU caches
for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
which is when the charge cached for it is given back, and the last
children go offline after the test has looked. In a guest with 2 CPUs I
saw this leave more than 128 pages in multiple runs:

    not ok 2 test_kmem_memcg_deletion

With the rest of this series kmem pages no longer use up the charge that
the charge stock holds for a cgroup, so even more of it is still there
when the cgroup is removed. Then it failed quite regularly.

To fix this let's look again for up to 3 seconds before failing.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/cgroup/test_kmem.c | 44 +++++++++++++---------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_kmem.c b/tools/testing/selftests/cgroup/test_kmem.c
index 30af47ad6979..52ffc617a5a1 100644
--- a/tools/testing/selftests/cgroup/test_kmem.c
+++ b/tools/testing/selftests/cgroup/test_kmem.c
@@ -26,6 +26,8 @@
  */
 #define MAX_VMSTAT_ERROR (sysconf(_SC_PAGESIZE) * MEMCG_CHARGE_BATCH * get_nprocs())
 
+#define OFFLINE_WAIT_RETRIES 30
+
 #define KMEM_DEAD_WAIT_RETRIES        80
 
 static int alloc_dcache(const char *cgroup, void *arg)
@@ -170,6 +172,7 @@ static int test_kmem_memcg_deletion(const char *root)
 	long current, anon, file, kernel, sock, sum;
 	int ret = KSFT_FAIL;
 	char *parent;
+	int i;
 
 	parent = cg_name(root, "kmem_memcg_deletion_test");
 	if (!parent)
@@ -184,26 +187,33 @@ static int test_kmem_memcg_deletion(const char *root)
 	if (cg_run_in_subcgroups(parent, alloc_kmem_smp, NULL, 100))
 		goto cleanup;
 
-	current = cg_read_long(parent, "memory.current");
-	anon = cg_read_key_long(parent, "memory.stat", "anon ");
-	file = cg_read_key_long(parent, "memory.stat", "file ");
-	kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
-	sock = cg_read_key_long(parent, "memory.stat", "sock ");
-	if (current < 0 || anon < 0 || file < 0 || kernel < 0 || sock < 0)
-		goto cleanup;
+	/* rmdir() doesn't immediately put it offline, so retry a bit */
+	for (i = 0; i < OFFLINE_WAIT_RETRIES; i++) {
+		current = cg_read_long(parent, "memory.current");
+		anon = cg_read_key_long(parent, "memory.stat", "anon ");
+		file = cg_read_key_long(parent, "memory.stat", "file ");
+		kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
+		sock = cg_read_key_long(parent, "memory.stat", "sock ");
+		if (current < 0 || anon < 0 || file < 0 || kernel < 0 ||
+		    sock < 0)
+			goto cleanup;
+
+		sum = anon + file + kernel + sock;
+		if (labs(sum - current) < MAX_VMSTAT_ERROR) {
+			ret = KSFT_PASS;
+			goto cleanup;
+		}
 
-	sum = anon + file + kernel + sock;
-	if (labs(sum - current) < MAX_VMSTAT_ERROR) {
-		ret = KSFT_PASS;
-	} else {
-		printf("memory.current = %ld\n", current);
-		printf("anon + file + kernel + sock = %ld\n", sum);
-		printf("anon = %ld\n", anon);
-		printf("file = %ld\n", file);
-		printf("kernel = %ld\n", kernel);
-		printf("sock = %ld\n", sock);
+		usleep(DEFAULT_WAIT_INTERVAL_US);
 	}
 
+	printf("memory.current = %ld\n", current);
+	printf("anon + file + kernel + sock = %ld\n", sum);
+	printf("anon = %ld\n", anon);
+	printf("file = %ld\n", file);
+	printf("kernel = %ld\n", kernel);
+	printf("sock = %ld\n", sock);
+
 cleanup:
 	cg_destroy(parent);
 	free(parent);
-- 
2.56.1


