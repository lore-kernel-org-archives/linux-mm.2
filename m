Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDEBC606A686
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCsyVvBf
Received: by kanga.kvack.org (Postfix)
	id AC9A56B05B0; Tue, 22 Dec 2026 11:30:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7A1E6B05B6; Tue, 22 Dec 2026 11:30:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 969216B05BB; Tue, 22 Dec 2026 11:30:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5CA686B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:30:53 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9E7AF1C2210
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:30:52 +0000 (UTC)
X-FDA: 85572157944.13.548E5CF
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf23.hostedemail.com (Postfix) with ESMTP id DFF69140022
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:30:50 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BCsyVvBf;
	spf=pass (imf23.hostedemail.com: domain of lorenz.b.barta@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=lorenz.b.barta@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797957051;
	b=XC/wNVqc1oNrogvX4NlPHUOZtGeFtBlSAImmawTpE77ElzL9tihaosxweeMBwQo9cilydZ
	5zOUV7y6ywATf62HPgbagD2pVZ9w9g7uOFl1Dteb2CJoe8Kkfb0x1pgW+lJJuXo3J1J/FF
	GkJ6LWeyIxuDe855Iu42tK1nbZ50AFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797957051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=988jDt9U9cceV09vcnuedQxvjhyo08sr90L1lu4I8Ek=;
	b=Abq2nP6RWlomsOeJA6+hpxRCdEyY5vqdUYAYCm0gOWO83ql/epPRzHFB104oVq8a4x2mr0
	TrF1as4hoab6o4TaJK6e/MqdDam9/ef85dd7iIV18Q9FGn+keBz+R9XGCty9J+BnMGPoJx
	T232XoETN5O2vxZKw6ELSoMqotaUixQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BCsyVvBf;
	spf=pass (imf23.hostedemail.com: domain of lorenz.b.barta@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=lorenz.b.barta@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9640685e9.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957049; x=1798561849; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=988jDt9U9cceV09vcnuedQxvjhyo08sr90L1lu4I8Ek=;
        b=BCsyVvBf8Eg5l584i+Pij+ISY5QJzn7KNOZnQ7nqBSOlcg1l2bv6Ib1IWozgm7HQRh
         X6ml8bzOeK4JfSKMPZVP6uhUh4Ap6qIQTAWznscsKOq+oRMU+T092TdPllSgnGPcEKAa
         RGoJ42vBbxtNyAx6LpOwKnd+rfnyu6/vZszhpkGn8rqaPkTyXgv3PfPSa5IU4zxy3p63
         GcSxlp8iOLEqP8O/KsxePHwSGnYc8ms4No4LucY2fSzEjpKnTpCmmRxzhRIbUByThU2P
         FoIN6shydbQ6bJEpjpAXgHEb4jSJLt//vTwBJjXt4YgrOLieGVhscRX8jTBI1+vLBs7h
         riCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957049; x=1798561849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=988jDt9U9cceV09vcnuedQxvjhyo08sr90L1lu4I8Ek=;
        b=OUoBVgjldcE1WCrtViYSVotlMEwR+WVT0hsPH5gonlJlxTCMSwn4f2lu+C3DVeQd/Q
         H57OxX+LLYfWayn6YAZhQB96wxO07bYuHxITC2UUKveQ2nRIdYlck+aVUo6TIl+asRmr
         xkY/0IejncxJMKPKGlAwezsrwUkRc1kcIUx7KevrEGclj36ry2ek+a8WcyCPJeld+ARQ
         luYRlNoYkBA0tDgJFmB5w9F57HXlFeQvQnUiUPQpvv66kqIiSWWfakt1Ci45pcyGL6kR
         n2fHEUWWz85CCWyhSzdCxC8zYYOXBxqRr/YSzJfteLWYOx98o+urFXrCEygtZOnv1lxc
         0mbw==
X-Forwarded-Encrypted: i=1; AL+hErERxDwajy+Cgc4FkY6HltcBP11HtmgGDzVovg/9FkIQEauxjLHCFmbf2765mIXb2WKkAi5APLHZ4A==@kvack.org
X-Gm-Message-State: AB4q+uEzlwk61DPvcbjgaZo5vR5W4jVm6o1r2VWuMIEanQJmjED0MklY
	xQXS116CjQs0Mq2GPiBCQ1QbfvQD95aHRxB0c7UF6AAYW2VNlmzP8/Eu
X-Gm-Gg: AZFdTZcjeT0XTlADr+q2z8XC4Wh8RC2L3NJXrfH0x7NjcsKebbTXIf06CPuiHU5iTyl
	HIOG3u9v+GebRAoDJWwogkqOJUr3bSYthyDa7KoVTNcHm7lGmCz7BRl7fND4gYXBxByoQnv1F+L
	XFq/ByEncjv/uTsbNKrzKgxQiwHipNVV8hCUZfoBfoFQ/yqVO8D2QJZUY4dh0xIbfYBmSNCElGN
	8DpH6gIhPexNnnbruT/g1rr49T3xytIxHm4Z6pgbpX7grGjfKF0UIV2EdjHpWKOIyQhWnNoa69r
	Fbo3svP+1qQfZoSMyRsUysx9sx1LyWp9iU0yWnZC5Gftek552mRKERHUqeJr61XpTfiMQAkuQTt
	NVHp1g65Ttzobfr7r+YS6KDYFkhXTw2gNQdKzqSHS8p0A5q/OS/fX0IkfVEzbgQKqriLzIN0gRo
	wZDC8NzSI/Hg9QszZTGS5JQJn0aElCKoumouKk1wNOtD5C+Rin+7iP2kCBrrMBp/6XRI71p5SfL
	UI+3b4VHsAb7v/+v+42Imv2UJkXe+1ro/md7WXUUgCfVSlghXA5yanUINDT/PSIQthsOenk3kiV
	S80ih3c8Nh8y4oynzEI6UvVvYPXac/kWk2bolb95BbFtY5D2FQRbIfB/zAN0fxqbj0Dpwwl+Dp6
	MjUsUAJXFH95r4NqpvRnh3u7v/xxxi0j2
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr52149015e9.5.1797957049369;
        Tue, 22 Dec 2026 08:30:49 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm134541585e9.13.2026.12.22.08.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:30:48 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: "Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/mm: cow: check malloc() return values and fix memory leaks
Date: Tue, 22 Dec 2026 17:30:41 +0100
Message-ID: <20261222163041.67416-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 963bw5z33rc3wq9y4dwif4pwsj95riwk
X-Rspam-User:
X-Rspamd-Queue-Id: DFF69140022
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797957050-188525
X-HE-Meta: U2FsdGVkX1/+2LaSsgVjaiPMO2/azgvWzHg5oOZ539a/eJb6claa+GnclQ09BHGIcPLxTxjHFNGk4HfT0Nag4xYg/tiz5FDQuIkOcdbmmGiLWhFV10SNtKlR7Uwjo31lJRlrkQ4y27hukKGGr6wSAXraqkpaSaA8xDOY6cYu1VD0MG6UEXHYz+I/b8N466lHLkGZVM4EYSWyxbg4Lp3kxlgL7wGCUy5SJh1AgCx++IeidRub/hb6iyLeKXCzBl76WGYJcF1AcQsmnnOS9X3Nm2stU25VG+wK8mQnKoRPKICaOkpG/akQO8py3NF9j0NrYeOPCQyTxmE/U6Mld+W1V7Ernnn6KhP0MeJ0yZYJluidxnqTK1C9R3FxJC8+nWDa2zkOzrAUKw5eNhNXuy+DLyu5G3rA7Tt8wXFEmYfHHdW3sdEda+FB/CWGfOwAJ52T7VGmotaRm1V1sEa9LhsONoHJFCiIt+Aw7X+bkaK8mOu0OHQ0Ldb9z1ROXpN0X26LIy68d5OU14SBkYx9qnSu4zpLkSquzzAf34LphCa2RLyxEAXregIO0Y4gWOX/P9n0XqiqPQTctF7i71zuUPOocEva++7t+kTDIK6KMj0rD4N/t7g/mqvWzx2Q4FVnbrwKlv1hcFIQNm5DhBTaJqKfC1Zly8c3F+/AWyK91YywroOYOVo33Otmt5fH8+fFo4INCEAx2LW7aJ3j1CF2gRsshHKim2GuobsBnodTRWlcEOv67VkOAKg11oH8jge8vW+lt5B8ovI263iJl2MMx6Qd3ZVgotW79Izo/DzQCaVWXZlIGDnR0dqwB75BQlxwKjOszL7SCiY5WsBZN3GL6UrZgc10/N52RHAnY6isOjEz6V/8vqWhUHtRD3LY3YMTca2MGMhW4+atYZuyMr1v0y/HXR/X1fDSNjfF4tTxY6hUthLy7aXA9JujlEkp+pQc2BDiD/1SNu8TS9JzmWlHdnn
 ePXOw5Qr
 po2yNTnAupS4O6ImQrkifvrkAQeuPTf0gnrhKfrOnBM9TAS1XNwXqtk+GDembQZAkh4ytkjuV0C+B1btLVuCPk/i8B2owHISec5gntNPWUVuvuHqUo35r4adkHZpVpSCRntlxGcr7rEm+J1hTLIaR9NIaQGUveA+hkoVAaiHnI81IuT9H9B0uw5OYsc8y/GCUNP3gnKuvk2JlDqt9dQQdZAHyc5K/DZXJcozT2YB5MizA+q/TZXACb9tI9IZ0/rld6VPJCP7w4c3GmvwzasHOZ20rppUqpxC7InNJoJlWaS1EBBgxoQ9AH3CLg8hKoZ/O4fMYNhpRWaKEKR6EUfUP0j7lfibxZu0+t8wp92t16xyII0DzGvgodO2eeeQnuvXrCMIPBu/xouK4ORUrI41m1b0KM4Ja0aQhAvN5mldSJLORFHLTKrAp36Util9CFRftQtKE+0EMUYVxgmTVW5DurftHNxhiBkuUZFbcuAyL627GwdIhcwVgBEhuT9URyyk7kRM7EoFtDI9khNuzeXXOMgZb9gVrUNv00FrR9O5ehlXyHlQzCFPNQs79+jyPzky1z+sCZTDSUJfTzCPsQ5cngPsfn7oK7Q5So7AuEUrDrxr1wB0fcM7Bdy3QfOrja52kYJhL/ccCt7S1DAXeW147oHcSJmReqx2ERFTBTOqDeWQ2Pc0v+gD7bBl/U718xOeaa71DVIgoUVNLv0M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check for NULL return values from malloc() in child_memcmp_fn(),

child_vmsplice_memcmp_fn(), do_test_vmsplice_in_parent(), and

test_cow(), and free allocated buffers on all exit paths.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/mm/cow.c | 64 ++++++++++++++++++++++++++------
 1 file changed, 52 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
index 3264a82857..2c0df7f625 100644
--- a/tools/testing/selftests/mm/cow.c
+++ b/tools/testing/selftests/mm/cow.c
@@ -120,7 +120,10 @@ static int child_memcmp_fn(char *mem, size_t size,
 {
 	char *old = malloc(size);
 	char buf;
+	int ret;
 
+	if (!old)
+		return -ENOMEM;
 	/* Backup the original content. */
 	memcpy(old, mem, size);
 
@@ -130,7 +133,9 @@ static int child_memcmp_fn(char *mem, size_t size,
 		;
 
 	/* See if we still read the old values. */
-	return memcmp(old, mem, size);
+	ret = memcmp(old, mem, size);
+	free(old);
+	return ret;
 }
 
 static int child_vmsplice_memcmp_fn(char *mem, size_t size,
@@ -144,26 +149,39 @@ static int child_vmsplice_memcmp_fn(char *mem, size_t size,
 	char *old, *new;
 	int fds[2];
 	char buf;
+	int ret;
 
 	old = malloc(size);
 	new = malloc(size);
+	if (!old || !new) {
+		ret = -ENOMEM;
+		goto out_free;
+	}
 
 	/* Backup the original content. */
 	memcpy(old, mem, size);
 
-	if (pipe(fds) < 0)
-		return -errno;
+	if (pipe(fds) < 0) {
+		ret = -errno;
+		goto out_free;
+	}
 
 	/* Trigger a read-only pin. */
 	transferred = vmsplice(fds[1], &iov, 1, 0);
-	if (transferred < 0)
-		return -errno;
-	if (transferred == 0)
-		return -EINVAL;
+	if (transferred < 0) {
+		ret = -errno;
+		goto out_close;
+	}
+	if (transferred == 0) {
+		ret = -EINVAL;
+		goto out_close;
+	}
 
 	/* Unmap it from our page tables. */
-	if (munmap(mem, size) < 0)
-		return -errno;
+	if (munmap(mem, size) < 0) {
+		ret = -errno;
+		goto out_close;
+	}
 
 	/* Wait until the parent modified it. */
 	write(comm_pipes->child_ready[1], "0", 1);
@@ -173,13 +191,23 @@ static int child_vmsplice_memcmp_fn(char *mem, size_t size,
 	/* See if we still read the old values via the pipe. */
 	for (total = 0; total < transferred; total += cur) {
 		cur = read(fds[0], new + total, transferred - total);
-		if (cur < 0)
-			return -errno;
+		if (cur < 0) {
+			ret = -errno;
+			goto out_close;
+		}
 	}
 
-	return memcmp(old, new, transferred);
+	ret = memcmp(old, new, transferred);
+out_close:
+	close(fds[0]);
+	close(fds[1]);
+out_free:
+	free(old);
+	free(new);
+	return ret;
 }
 
+
 typedef int (*child_fn)(char *mem, size_t size, struct comm_pipes *comm_pipes);
 
 static void do_test_cow_in_parent(char *mem, size_t size, bool do_mprotect,
@@ -298,6 +326,12 @@ static void do_test_vmsplice_in_parent(char *mem, size_t size,
 	old = malloc(size);
 	new = malloc(size);
 
+	if (!old || !new) {
+		ksft_perror("malloc() failed");
+		log_test_result(KSFT_FAIL);
+		goto free;
+	}
+
 	memcpy(old, mem, size);
 
 	ret = setup_comm_pipes(&comm_pipes);
@@ -1512,6 +1546,12 @@ static void test_cow(char *mem, const char *smem, size_t size)
 {
 	char *old = malloc(size);
 
+	if (!old) {
+		ksft_perror("malloc() failed");
+		log_test_result(KSFT_FAIL);
+		return;
+	}
+
 	/* Backup the original content. */
 	memcpy(old, smem, size);
 
-- 
2.53.0


