Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75881606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 14:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcaL36/b
Received: by kanga.kvack.org (Postfix)
	id 8501A6B05B0; Wed, 30 Dec 2026 09:01:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 828236B05B3; Wed, 30 Dec 2026 09:01:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73CE36B05B6; Wed, 30 Dec 2026 09:01:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4714B6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:01:52 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C2D62120BFF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:01:51 +0000 (UTC)
X-FDA: 85600812822.27.DC3AD74
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf14.hostedemail.com (Postfix) with ESMTP id B0946100019
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:01:49 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="HcaL36/b";
	spf=pass (imf14.hostedemail.com: domain of aloutndoye.an@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=aloutndoye.an@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798639309;
	b=RyJGOEKd8WgMndzMoZucbMxK2toDDRjhJ5DWkZzDAEFrKGyewTQ2lqkS705IKqE+v7WTU+
	T3I4w42CpH9INM3jW09yg2zBa5xoLXeW9OqW0zbKZIl5LPQNfyge5aeLufhmirY1xGk+/m
	tj3e9hLwCGslYSp8DtalzAWd1sYzbl4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798639309;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=HfH9ek3gkM/6UAl4IgwXl8dwoIFd6ZBTlzZwtkuQweg=;
	b=qPwVDgzeq+wEkie5hiICmL+lXYJCNce4UZ1pwFWlrkbvCaMfMJ+a1hR0B1d9Uhl5c18XP0
	akciRPe3khxaCbs9xENT3B2J72ygZFjqkWc5V+GomBM0941dtoMUmh+M+It042O0XP8n8D
	WlHqC4qJFqywsD65hGc1E6DkjH41tas=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="HcaL36/b";
	spf=pass (imf14.hostedemail.com: domain of aloutndoye.an@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=aloutndoye.an@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso3325282f8f.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639308; x=1799244108; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HfH9ek3gkM/6UAl4IgwXl8dwoIFd6ZBTlzZwtkuQweg=;
        b=HcaL36/bvehk0BBQfMh90VuzQSaaNigrVdddgGaHBtUhWMcbnc5QYOqoDoSrt7tnX4
         WKpW2o1AJbO+4sx1goQnaoQiSQqyiKqvz90HKeMHljUgyNy4T+66i/C34lEAWbuCwikI
         LIHQMSW5VwQ/9tf5oUsituGzBngJhOBGBrZENfpNuxEPSjutst2J0LRW4NnmdFxBIdon
         0+WhPEmIe12i67up0Ygjo6D9wl42j0m+20EoBjuBdceE6PJ1BPBsIlfX1+pNrz8jWqzJ
         zTOvgQUqh/DY4hUCJZeRZ1MQQ1T8R+9Ua9FKTP5n2PQmIcz/iBBygM7IQjqkURV681BI
         TV/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639308; x=1799244108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HfH9ek3gkM/6UAl4IgwXl8dwoIFd6ZBTlzZwtkuQweg=;
        b=VwYs115G8IOU0d7BU5Ymh0h5vZNDPbIhothBD9et+WK4rpLIfAyUxGXy/+L7NbrRzP
         REMv5PZTEhY5tcuHQIoJpuj7xydFTvqygNT4fcVz0OLK0Th5Mp9vNfMdy2odRSV3J83R
         YGbaR3gvLiQKee9GhyOZf09ZXFIO7h2eNvZcwo1MMckzHWE7HMx9kVSh1UFTZ9pgnlHz
         him+TaNgxuerotmEEECF1rwkSRnBk8IvGAn2KQCzPtQ/skRWRJ9RG1D/RUWwRts7WhGd
         Il9g1PTat0lzJ3rx+lvP4oaR2nMh8ydkrg/r7wQccZSe7L8DvygCBf4uTkaq7u/hC6S5
         jiew==
X-Forwarded-Encrypted: i=1; AL+hErEUelI/I4mufpacq5oGzsUGLc9k+okqp0p4sQZRi8jpqQUsJXU7nkuruNDqL3vEByfN566mtvWKrg==@kvack.org
X-Gm-Message-State: AB4q+uGkC/IaPWj4Xs4klGy6p2StNvUFYhu15IJQly9lfLbTmfo+J7GD
	uPmKkJs742OK8Fo0q6eyVuqSe6vCr2Gm7JvHCcVR/IPBXneGegDkc/yk
X-Gm-Gg: AZFdTZdFK/SB+8SHJ8HNhfhVVa1BoGr/EwwjCcI1UNkWjOL2GupN+CY2AsXTSOQZUmk
	A3uJfC96f7j07jszqMm85gYzOrOwzfAE5heGNO4qTuQa8KLvlx6SkHkNlFHoAxmok+kHJVtZRvB
	91cM8Knl4vpyYlTp7JL4nuzFJGE3/AmrF7aqKlTYYk0GqnDV8C+Nd3AgBaD4ybkUn6iUc8ahsXF
	e/jJsHHM+Yfacf2OFjsMtw+Qj37nR2lXHRsS5aVjgCY5RR0XGK/iJ6ADFOEGGD+dWYBHzPe4dbJ
	ub+48RQSeZv1zvhnEnbe6HDLfirxOa9HaA21nW/vOPNK95zzsmXZUPPpcG8xGNA2IQ7x593iCSt
	abnyfXbVD86JMZVFoZcZux7UtoQLJ5VBI6kZU7IEQEg3tEKRrQSePq32YBW71rvmA6FFebyJlOt
	TqWSjmYrnzgBB7Oe2iUbo7YT5R5PM91RjXnqVzMb2awgcphsabueJHITzYPV4Sh1GFFzPzDluPM
	v0FGPTCP0XxxFYBz5emlMWNnNS6iWurVhTeX2D+sxwf0ai2cuiyZkDtuPQy0VxKdp5Jcqd9vof0
	WgPILuvj+A68nTd1whXGGm7ssu9RFnS7+dF1kW3kpuYVmt/ZUKPS95v0S5cV9DEk5p0YBAU=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr40511603f8f.33.1798639307867;
        Wed, 30 Dec 2026 06:01:47 -0800 (PST)
Received: from 192.168.1.242 ([41.82.70.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm36713940f8f.14.2026.12.30.06.01.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 06:01:47 -0800 (PST)
From: Alassane Ndoye <aloutndoye.an@gmail.com>
To: mhocko@suse.com
Cc: akpm@linux-foundation.org,
	rientjes@google.com,
	shakeel.butt@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alassane Ndoye <aloutndoye.an@gmail.com>
Subject: [PATCH] mm, oom: drop the VM_FAULT_OOM warning from pagefault_out_of_memory()
Date: Wed, 30 Dec 2026 14:01:26 +0000
Message-ID: <20261230140126.36833-1-aloutndoye.an@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: B0946100019
X-Rspamd-Server: rspam03
X-Stat-Signature: we6e11ed5kjhhrimzc3oseufn4wd9kdk
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798639309-584442
X-HE-Meta: U2FsdGVkX18Iz0r9T/ornMCdKjLtkpvzmX6YtLSN+7ZoQWMh6xaD/OV+nCRYQIbm0AntDVnF7QuhA7cBqNVdWkHfi+uf0aXr/ELyot6Y+RZTKnLjp1zUTeYlJ86xvhx++6S1C0QGoaQnsQ/DdgMrh4pt9hpNcAVMxTm7lxcdsmR44Dply/dFa8b4b1Hx7A7K5SEsLlf+kL40ubDK9YsaSOcWM4wfUj1u1ZBeA1DwBLz3yPqJfeSoc1LDr5zIaH8rLO1j9uP4dUwX4UJvqD69ELF0sl09Gl/LXQkmZrUnxtU74M8EqxcBYyZbmLlmdbiE4CItAUEInYV9ooLqZhNm8SIbpM7pHseLyB87vD2LaPDi2QVIvV4wc+98hkWKJRYtNqYLF36LuLDoeNGORwCScA+3lQhCDYUVgrpdY2nCjVGOFJ2K+86lVio4/f1D+yTH5+DgDlUv7u+TRNEaiUDZJT42Ny9OTI/8LCNCOCqlm8TZ3qmm39PS7Qg3gPaZ7YQLaYqDbqJoylSwVcfS7a8gJgtJfHwygDnRLRPP2e8jOOu74pxNM9y6QBzo2KOeZMBYdArqtiymQXCQLXfzdjbVj3R27BuTq2TjKn5dvktjcb0+TCrIrj8bsiUjUpHZhGMD8/+vEFzIbUDnRLuQIFW4U2DNjOJJ4kG6SmwQYJ/+28ngbwQo6Fb7fKQ73aP6MlaMXHbC4W0Xl96Ji9I7QO7O9j2G9I6u8gbqwtgAD1TXaf4eJhpy8Iave5EEmnPUp0PBeLEE+8XpFIHIYx9IKCRP8FxfQZwDnIqJ3/9sM2yuWjYSarMu0Cukcdy0odbVBJD0yqx6+PI2Jofstmsurhl21lnJRW97TdyXixKVyvvrM09HfsTS0uynesATpHkKlCfF4B+0usDxuQ7qEXsbwX9lgAHoyjAGxBtGPNSNQZnvG/WXyeMK7DQOTCT/QNRyE/wn7mYtFb/4qWRnB538KO/
 B6tOoEmA
 GmMZouGKq9Ga7RSHAlbOFRPmaFqL1FutBt4zgZ6FQzjK80TeWUBytw9XDjw5lIKybrpuJPxECPD75iOaLugsKkqLmimxv5bFxSkz4Q1kUA64TDf9BRfJvUK6tXA6QC3FKwTMGPTEK02j+mrgfT/7lfDvIPK1Kwdwx2NIv0yJxNwbrMpZnFWIV6SnMBy7/dLOZEojivEUBKdzLg6F0yP4Hn5W1KfKqWeuCv30vXobk3KZUzHnqUh60fwAwJfntnYMun2c1UHU5NQO0eyIoqxSdneYsZHZfhrxDsxuQYNYrEXXI7I9JsIOexolTSfftXAt1G039gjWkg0lozCjasl40YPc+lrR3LjDawTg6JJgWiGcp6MGa8vMusR5w6PeQrRaeXDzlGQw4pe7bkxFE1/iEVCVrh3tmm7v5F7K9Q0c0Cdopbrfi+Hj0JSu1awBJwO5kl/yJXHBY3cXW3ml6p/nx9q94e1NE53pzBq2OGNbVbmsVOa28ATSnGWMAcQJUikPDdxhe8k824l7m8gfbvuuP6WS3Gvi5UDLEs8rlDOlk7UQWaxVH2EgnTyWGfJFTK+mCEhfPoljCmvuFbiF5pHu1W39EB/mEG9FHzZ2Bf6HkTNYVMTS1aXS2q/L4YtpvpJ4LBhPwucfE0ss/jZ2P4ZEnRLLAc/HNDRRHu9mL/FW5HvCm4LOqQ1SI7mOukFqCO3jil5Xxil96jEbKIpYxCA4ISdcwre89FqD1D11qnzPjiWZmfm8SjIJ48lmUPMqmJtzwY+rRgU7tei5UUoZSXsVtPZuVOIm3pthhJDxwvOhEqO+n8204vwbVZw8OI1OTrQgc84W6WDii8zL08xs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pagefault_out_of_memory() prints

  Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF

when a page fault failed with VM_FAULT_OOM and there is no cgroup v1 OOM
to wait for. Commit 60e2793d440a ("mm, oom: do not trigger out_of_memory
from the #PF") added it to notice faults that return VM_FAULT_OOM without
a failed allocation.

It also fires when nothing is wrong with the fault path. If the only task
in a memcg has oom_score_adj set to -1000 and the memcg is at its limit,
the charge fails and each fault ends up here. The OOM killer has already
reported that there is no killable process by then. The warning adds
nothing to that. It names neither the task nor the fault handler, so it
is not much help with a broken handler either.

Drop it, along with the fatal signal check that only guarded it. The
fault is retried as before.

Suggested-by: Michal Hocko <mhocko@suse.com>
Link: https://lore.kernel.org/all/azTn6LM9GN9YkXrs@tiehlicka/
Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>
---

Notes:
    As discussed in the RFC thread linked above. I am dropping the
    throttling part of that RFC.
    
    Tested in an arm64 VM with a small custom config: the warning is gone,
    the OOM report is still there, and test_memcontrol passes 19/19.
    
    Also applies to linux-next. oom/for-next needs git am -3, because the
    line after the function differs there.

 mm/oom_kill.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index e025efb35..29768246e 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1216,17 +1216,7 @@ bool out_of_memory(struct oom_control *oc)
  */
 void pagefault_out_of_memory(void)
 {
-	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
-				      DEFAULT_RATELIMIT_BURST);
-
-	if (mem_cgroup_oom_synchronize(true))
-		return;
-
-	if (fatal_signal_pending(current))
-		return;
-
-	if (__ratelimit(&pfoom_rs))
-		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
+	mem_cgroup_oom_synchronize(true);
 }
 
 #ifdef CONFIG_MMU

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.54.0 (Apple Git-157)


