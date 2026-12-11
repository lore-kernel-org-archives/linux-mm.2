Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C33B0606A331
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b6RMrYYf
Received: by kanga.kvack.org (Postfix)
	id B40806B0606; Fri, 11 Dec 2026 11:39:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B17F46B0608; Fri, 11 Dec 2026 11:39:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A29816B0606; Fri, 11 Dec 2026 11:39:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 66B3C6B0606
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:39:01 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A224D120ABF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:00 +0000 (UTC)
X-FDA: 85532261640.05.0F780DD
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	by imf29.hostedemail.com (Postfix) with ESMTP id B150F120011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:58 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=b6RMrYYf;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007138;
	b=iA87fhyaDiTpNAMUEVRJWK+A+NxqlFW2PJvnapTHppYOS0T0+rAZg8m/rVmvw4QIqic/0C
	8LHbWQGxdydkTyaF0QB6iNPeCMm8qsXYPYLVrcfHKW8zUkIstLaObgSfvEiMDkjVhAq209
	2BOt3DH6rYmqXcWv/GVs/JFkFgSDq04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
	b=o+YSVS1uyu3ALsIPVtsvncC17RtHP6axdjhn94E32h7Jv5zjHxD8NWm3Qed+vmz/2ZTNaS
	B29tE7c7vAFsqxkAFQHUK6R4I7/uc0v+zGWd2pMF3VZDCpsfDVPb53SzUGlYbnrq6KqR6L
	dTX+8ysVfUhkLOBuODjD0gVHSPsiO7s=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=b6RMrYYf;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921ddd1c983so11551156d6.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007138; x=1797611938; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=b6RMrYYfg+eo+QdKaMajvD+IFU5Jqh0g+9ikPwL0CgiP7ziemRc3iwOmryfYKCZk3r
         IbzeFaQwYguZfEG8kXCkxIWj8jvQio7MxJc99uUU6xZxifXPLT64wk+s6TrzXA045w3z
         q+HbCXo9KVvEqRyBvQcPiiCnoNVoTGorGDHO/x1kSWxz83lfc168Cf1jb1SneMOf0X/t
         Kw6NC7UNAkDysp3VaNNEZEwPt7SzdaLDompjPJnE4dbWLnjkJmxGnD8RDc//+25awyZd
         +3H2aPFhh9KJ4MsSfqrYNB8sUzI/rA/uLTzwQtDXy7NzUiygf0cpGSFcFvYMNhMJVwWT
         N1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007138; x=1797611938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=JrqfYvH6k1gFd15+MuNqsdlvsfs5WsfofR8oYCympevsHvBd8AM51ukLyn59Qps+NZ
         b5VZ8GAU1J1orLUYcHn48CIgL9donerMSg3GHSVeroZ9MECDXWzysO+JlmkEVaiQYaMS
         J7MC+VSC5Y+ppxXf64EYZWN1gxLxplLsS8vrkofrkhu0P6aAiTaRMRbLFW/dX6NfdBmy
         80Q2xIRZ8MoHsFa91JytI+O9iYwggus73DiIhGxmyDLayf2YteCf5bOctu7bhiIiWiq4
         cympPUkLux1wX9RGl9uK5fqgupl5hlaj/ALQN2BAlKkBy/yP+xG2nKsczHTRwIJT6jR6
         RqhQ==
X-Gm-Message-State: AB4q+uFCu3s9AVwr+hFRpv5KcYaoYYr5Iuu8o5E2Gz/Io6/40qTqQhSJ
	Zp0rlbM2WhKYKpwPMoA7rftG+KQX0w4nzNpR8bD0Uj/1ZJQ2rG7H6jlUSYEcwNxU3E0=
X-Gm-Gg: AZFdTZd2C2LcmMg6/ynIlaqMNrwsAEbwXbPi8CN1qlRtuBnqHtmxdo+dK1yauYefRMP
	UvEXjVAxveDd62EBARdYOL4/dBlof1x99TIT/gUg06M9YREgMGSd9yCwVYR636x5uubCwQ+MXYK
	yw8z6NvYZDUKStslhF5cg2BR+SeofkT5pXnNUFNJcUJeEZ6IEBL5hLEJCRe8Mm89WsoWP5GctfK
	W7ejTe47z06rLVL7HjEh55bOdowkeQTMo5H419WFxhoSnWF1lHyfJnszMrGHQzSkfGxB2yhUrMd
	mjEtxP+I9P1ldU2eny8PIT1wwep2R4BaUy9vf5bAUN2X8hWRohg8vMSfyNjHuuZKgF1MX7XLzom
	qKvXlMR9oYTSKK/DxAvpwXFxaN8gJ+I4u8iVrAilKVshyiiQ112/AMyfU9KUTxzfAZB4fjNtmu3
	pjRr0pqMZNrRrCZNJc9CKOMy9IamW75ygLBtlDFcqSkmZnudu9WmHOYZbP7mMgeROIRzD6crj9j
	vf1PLJ1nf5fp3/Dv1LYhnTtgsbi8IYocustLoAuAN7vMmDibHgG239FKactW1OZdDnrA71bn+Qk
	n45F2FN6NsE7Qe6J585PnGtC7tyrQWB3OMyRoyAD1arBiq5SXLcDJkA8AKlLeAMSoklmdLqb6Gn
	YYBq6UWMiIOCEDxrK9OE1UqJw4Dly
X-Received: by 2002:ad4:4ee6:0:b0:923:c3d8:1862 with SMTP id 6a1803df08f44-923e58b4313mr43950156d6.40.1797007137894;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:38 -0500
Subject: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1262;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=6cc7NZrauLTUHQdt1xIx517jz+w0DSY+HIfr06BPMk8=;
 b=+m9qPgNE5CPN7K0thHRuwI2F/jMGObtIqLwNztnnjUtkEdSv2uy85r2WZ4Z2ghWMoD49VRR6Y
 2nWWWybIQG1Cz9McnR3RjIo9VrEa0I2+TpPrfhVfzU7yjfrFTo8VMdJ
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B150F120011
X-Rspam-User:
X-Stat-Signature: fxj3q8suz3jmkbrtk7tjo3duc6zxq8j3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007138-95510
X-HE-Meta: U2FsdGVkX1+BDOL3iq5Fpk76G9Xkob1n7+tmyIV/jKcJu2BuamfxN0Jh5hLLYnZ+KZAs5nk3I8odaBLObA48c05/BTe76oGNKeGZ0lbj0upzM67xM6s+dh2QowBvOU1r0Fp3s6t5j1IwuryyCewi5ls1HPiduNiPXqv96Dr2lne3fMxE0F8a5obyKF+cgvl3wSohgwlu1FFh0gEXT1msHycQkWgm1hBZTl/JMVhUgzAlTPLUqgwUAoCwMXhZVe56W8E5KixJGdy/AlNClURYL2bil20ISp364YuReLDeYVqs/67AiU4awPWKH34KqzanLblaI+x0/5BSt9wlRC8qxY+1HadYJ8DZG69G0r3U1zhppp2ffeLdXk4Vj0Rx9CR5uP43D7FggU74cuuH4N1vtoA7ALAD5i0xdifVebnR1zS4LczVybWbT4j5vNiddkPg/uX42dF3iHlAJV5GJyt3eXCsk2OItg5mJD9/KB7Pc1DDP1g+c5E2V1xy6BsdOZ9XsntJRqZgT3uhvCOgaAFzK3MucSeyytbsqT8phU/viEa2nV/6vXz5ouc6duZ+Vi8RzfjuZUlsjbJ/zDvV7SugkFXlgLhL0FgNgEZSXvW19Xd1Nncu2YCSwN8WGRPlinOTnMTcyn/H1DTqERyJ0HM9+KExdiS63APTLhlmz3CYKB800XTi5XwFrnbUjGd5vx0df1P4m4cvcANMm8xGMaifhdCceWHe6kFszAl9cHeMvJBRfV0Agrhqma1E1J/s9dzKzkszSACFXmAGf4JKygZP7iftKBL7y/w3QJ4bXgm8onSU2G7p70XhmDdG/2xyHtKUf3f2jQ9/H8bHkah3CF9RvAWIw8k5gofgtM03RT+aP24NTczmEQ0A4OdCD3PfcT0PdkqRtYV1FeRc45w3MA2tiGgTSk4dqEarv3DxYGfKBDRlPqE9KTQW2qjER8oPX5XdB9HCT1t6IBtX0xF137C
 a9HkMJHY
 dqOAg1v1cK6HmY8qkCQqpyZuzm5dQo8r5fMxMmb15Y4kSLR4oKKm8NM0PffZNVeyC9QkUTPxv1DOJM23eYFbbvFMnMN6oXfE09xuTqGj9gslmmEJfA/U5x/o8rGs1fmRWJiyddioIY8vukaOD3v0WPZdD6cKMChaV4Sk5Mr607s7gnuASJ9V+lMEm3LD98TFa0KHuOTPum0JJzjMXtB3aaWlcp2Wh7Kw4peJhrYL/tlYALaVz9qanekDvtCuhaJzKegl5qdgd/X5drfDu2ftIEgBz2LoKesyDHvsZalWlKFroQAr18RFFcmim++7rkdAcU8tewUS7dnxRdZmfHIk4JNt/yZWvtzkzUYsws1OsIQyu3nNz+R+HYkhHTyNNiWJ8g2GvdCN3HE/z+yYpKQGVxh/aRkkHy59JXMdw35TCiExyuZQ6o6dtciN0//J6iv2oVbj/Zy32hLGMUbkq+hRPbeZ8NSImUy/YS5XAXLnPxOQpbNZKBMerrGilej5Xg/llEvySuEaBF9L6qzO6W/uaYOd+ohd2idvWSiSJ1kBA4BR36BXq6YMNJtbx5OE3fFJr8xv5w7zfZt5UJwfwpnKokZhrsSkyTvoE3SAOYtpI1amSHKy8GVqOIl+dBAgSSLV7+F/NZF3OIbrOaai75OJBDLsoTw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After cpuset.mems changes, get_mempolicy() returns the cpuset mask
instead of the application's saved mask for MPOL_PREFERRED and
MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
Rebinding overwrites the union containing that saved mask.

Update the cpuset snapshot only for policies that store one, preserving
the user mask and the existing preferred-placement hints.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 3e751ebe1337..a126c3292727 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
 static void mpol_rebind_preferred(struct mempolicy *pol,
 						const nodemask_t *nodes)
 {
-	pol->w.cpuset_mems_allowed = *nodes;
+	if (!mpol_store_user_nodemask(pol))
+		pol->w.cpuset_mems_allowed = *nodes;
 }
 
 /*

-- 
2.56.1


