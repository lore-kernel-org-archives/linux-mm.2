Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99BC8606A68B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tt22wF47
Received: by kanga.kvack.org (Postfix)
	id A40F76B05B5; Tue,  8 Dec 2026 20:10:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A174E6B05B7; Tue,  8 Dec 2026 20:10:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 907476B05B8; Tue,  8 Dec 2026 20:10:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 66F926B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:10 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D23A3C029A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:09 +0000 (UTC)
X-FDA: 85522663338.28.2E0BA6C
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id E41B216000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tt22wF47;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778608;
	b=lBOfAfGbRU5LddRrNJJBUU48DM/HUN7gC7KwaOAyjcpo8jfWwTDYWlMpXpfg2Fo1JDpGes
	CUjD8Sdl3wDYx2ENSa0LK2KERa+yXdl5lFMEQqULj/ud4U1CyyuyNNB+Ts3keRB88fp5UT
	N/81GJ1Cc5Qv7u2gy2G93frWzo5nEcY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778608;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
	b=znog69Xv87U1hVKn4ywXDY7jKsy3Y35JygkJScjnORql8HfZRV6+9x/GzzwhJOH/GnDJS0
	IwJN+mMV1zX+Rbxijkqx1Tpk8rtVR/n3tTTlm4iXQUWqYBtb3eXSVKiBOV0/fcN5mp/lSs
	52m4jyy3zofpVp0uVq9CnYGF7kBnyB0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tt22wF47;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b30cbfa628so3412897b3.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778607; x=1797383407; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=tt22wF47eKwySQ6y3KZdOq/py2nnguhunV8ADx/sJei5iLqC5vIrc1F16HtVXQDZf/
         5W3sNBkqg4DteY7KElICCCFaM81VqYvPa667Edmdn8PTzp8pwvKd8+k9HtmocDIFL0Jk
         oD4cASRV93BebZZQNrBQ1NfjDtHUc34veYL68=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778607; x=1797383407;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=JhdQKxNht9tIFL2AlR7hDlw758x3UQMvfnM+5R6/maOEXpoSYkQOBZVVww1UQaR3wc
         yIUPrlhHbdziM83cTgFffffssk00t02k+UY6T38TtHTKA0oBDOL7UV3amrceBuLGVQkG
         6wxy+VUglN6+f1xggY+2/Bf3wxNvcJWP/ECH+hCDiC4Dr+dOUshrm6oy/RRNVQMIUh2G
         /4ntKyBt+getMxRJeTqIw0zRmkMOrBvE4+I/pAI+bFyvil3H1qAVzbLIlhXy81J/gHer
         L1d+lDplfdew34rLpLpR8x+2VHESD3SJUfSk/qyx/tmFiFW7OkK8PALFj6MbsBmGmsjh
         yl3Q==
X-Forwarded-Encrypted: i=1; AL+hErEP+3bQjmsrxhkXlYfKICENqXvnvs2UQaAQcub8EYmxDLLIrFM3MnDpf1mcuHStRJhNzRbPu8BMQg==@kvack.org
X-Gm-Message-State: AB4q+uEdpNJVbcJmA0dlFnFgnLrBJskwch9Qqh/AemBB49nXoBSTXfrO
	1FOe1xHS79F9apIHpPvmiV2vleM8uJS5d0xlFyHPgZtLL0RmFAxSCS/r9yoTZWR613Q=
X-Gm-Gg: AZFdTZeYoZipS/SZ1lwguG39nuaZSXMyaGWddbYJ/g2XFhWIwlcM2/e6ezUpqecqNPi
	HfRuD8dZ6aDiDw0ti0faRnHlgx1568e23qK/aHS57LTBbXrnfmQuXLK3Hc/8QxIW0Rr/05k1WrB
	4DdajlQe4oYRHPxsEdaVEo1GN/iX/DnL+OcIMlKPDCos+Pkq9L9nrbVJm5EXZ6rE+A4TpdbrnxD
	qUsol1QSmFWKoQeJcYiTZccBlAK1aJ1WfsICBhPhWqjRvDkXb3lU2SsE8AyFSFJk583//eMyf9e
	4wvoJVw1VYo/rVumBkH7r9s7so9/iGlhnTjpnOTfHJTf62y9QzUwK5noalndcOZbaOnyLINJERw
	/VzYy9xlSJSpAGDiTEIRdIweJxC+d5ShJI1LqcO7smWvlLX/Ht7OTwzA85wb9KRfr6aRFeEwb1Q
	mcPzG1QCn3kLIhA72F6GC5k3qw6SgK71WeovR5C5WWHGlGFMPzHsF8a2mnkHtAqBDl0sgfOdbef
	P39EBka4rSdOEV5RetGKQMq2dzvumKSTSVAhujpifjb4yNX1D9En9GXEWE6drbj8nAAXTqDmU2U
	0QRDUMRDHhZIOYhSEkiFq4agPno6FmzZoRzVbmdHf/1xBHt2KSHTQeYFqjyAKqNrzKn0lpBQjtn
	JpDxJsLuG+U9dAyst1+gJTeyHEBX1PltxOjyOLgqqvl/IX+ZqJMLEw/TprMjxDnz/hgBH7Cxin5
	TEnsL5FBqcGXREVWVz3asalJ40mMmjgsPeDZkKTxTHTg18CngLvYJKwfSA29BRWRhBUvA2NbaCl
	Ji/kxDN95xyvUe3ZE0=
X-Received: by 2002:a05:690c:6101:b0:8b1:2b0b:eae2 with SMTP id 00721157ae682-8b735b4694cmr4784187b3.43.1796778606905;
        Tue, 08 Dec 2026 17:10:06 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm3508277b3.42.2026.12.08.17.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:06 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:04 -0500
Message-ID: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E41B216000A
X-Rspam-User:
X-Stat-Signature: n73ageao89bj9tzit3uyz36sqiro6dpt
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796778607-874424
X-HE-Meta: U2FsdGVkX19Zsw1al5MhmyCbWXURgbMTmschneo7kWagDfIkeJmCK5Vtjn9VROoc9QrgiEtmHdJl9eJDvoqadkC8Sn4jQ9ccFjmyJ1otpkpBTz+6kKrjNr2RL3EDnWnvZEeijhBe93LAEWfewEtRBBwl6EJMTxaeBV7kUX6vZkmueT9nxtClzXKznvlLhwxHixqQzN+9BUyw7RZBP589mqUpfZRAX0c+jPyYMZDrFuyc7mbDfOwblfoJICXeBF5r+Hq6f7M2Xklgbbks2Ks1xnHNmL6tJRIzm/Ctdm/2Sy1Wxcohwfj57DJKRowkjPCtlezbGvK5Oun4DXlvYtE7XZRZGPHUecCNluD82vom29iwBE1+0HchZng7OXrHpQ505y1Y8IR+p7A6PxYQJn+cMNfJP8GWKLlt//ngX/r8tYGeoRd7q7yVswS4cfRZYrdA10rjAd0goPK7Jxyg/iPvl+YTmZKE4wpCMSt2NgE2FLuCSzF76i+KitfA7IBi1fJF7hLYQGFbTKSvdbbL891R2F3JlKVHTSvaDRdLgkFLo4C/eksYjFfv+999Oj6gtO1TCA7bS0nrBruoTQtjiLC8moQDlIHlVr8tXSkc6SWEolga5VBB4pebrQ94WNU1JpdF6FVKCsEBfBy0TkFw+qG0IzDd1l2dm3W5yF5Y/Ztm+gE7u8idAez0NHfp5Cf1kseoqhlALyy3yHoUzVyE0d8EhNoQCVHRXd8Z8HxEs2+TJC3UhMLHszwY3eUSM75MuuGvQkD7zdeyFLKOhPiXwehX9Fo4HzrrKpYwDkWm5VkKU6DG8wgUcxZQUwMMeMt14jMfMGfNWqYYw3QvJ7ncBDZfA9oy5AjgELoO5diEW5rXazN8E6EswbiK0yzgQyULtmouHQq+SGZ4l66UVhFF13jCMG1YYOVFDbecsI0VwItX12hcnWiz869BbCChtLljKumR/CfrI0bej4qxEyOaAyQ
 bkGkh8BG
 vFQD1ovMrx9E6QswN58pdFeBM4ditruSC++0OVYMmvoTAblSGZwLylo+KrQ8tC21329HHVTJzW0t+PCznpUPh41aZjDitFkLnbINb244uecef7RnYS/oyfdabjZNJDzHz44e1UsH2WD2KdIqXbS1b2J/PRV/qArIl9oMT5nBAc2Afz7Prjv2cLEAxRVm5H42Q1vrkKNMtlQemVwBrk5TifVUyEAAFeGfuiqY3LDuY38sD94SlgJpjWd22g+PcOUzCR/GBi1SY6C92+FtR6wAYBGk6E2AvFpuFIiQ34fsxLT9m8jCLDpwD4yH+5edcXcOkGDaPjEDncB0808l0YeoyGPky8bXopgDOW+iRPX8M6nFZWWLXgBYdMVw8ExYjAnzP00882c9DJnX9S47qMoT/k9PSaCyTLrisBfPSWWP/b9pfYrmRQ722Yl9HBLF0F+MqXRiu1LmrIopNs3Mc2SnzE/f3K4meAEwjtKXLhyB4MTCNheQqvF7xBlWF5tvufUz39SXtX9JK6N4t+YghnPDchNIAWoJH/NuLp8ZzhEmigq6Xz9+jvLuTCx6aHqM82kcsLjmvGq/0Tb/sbGtHx7iRb8nMrE1XLk52BlqREkvEkXkF77FtLLQ8kEId6Kb0HWRmH91ZRn7OsIeCsO2H94cgc+SRE3zAtc0Bm/fE4H7jLcktqPmB3Be62iqvmzCPrteCjDvWcrFBTXMSlHWHWOd9qSfwMo/s5LGJdZtRLlPijYNy6viB99PBQrl3yp2/zGIS7WRwht2Yxq7y/211Vtk1k2JlpNCD8WtxBrcPdwsqPsnJBYVD3yDflnSobg==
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


