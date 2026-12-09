Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C200606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a/jD0O+y
Received: by kanga.kvack.org (Postfix)
	id 216126B05BA; Tue,  8 Dec 2026 23:47:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 152526B05BB; Tue,  8 Dec 2026 23:47:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F350C6B05BC; Tue,  8 Dec 2026 23:47:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D29C96B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:47:37 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6B8D7802F6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:37 +0000 (UTC)
X-FDA: 85523211354.06.38C3223
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf16.hostedemail.com (Postfix) with ESMTP id 98035180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:35 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="a/jD0O+y";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 3Zt0YawgKCOMXYJaJSXILTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--stevensd.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3Zt0YawgKCOMXYJaJSXILTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--stevensd.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791655;
	b=CN42DqptpLKSrQHDo7mm2Grqe4TqfgYCrjjjqtOFkoBQDR+6mVLymE4Js+ApVmt67fMb2G
	ypi1ZlWcmEvYl8Pz7WVIIYvrEfpStpFDdf6v3m9h5rCuNthKx2NSeNXtkhdPBpFnyncvwO
	8a3gOwF+09NwpxmGh/D0zO80QBWOYzw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791655;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gnZ1Heo9tS4ZcRDYdTBWWo0Zd7Uxng6KBI7aBjfV9rI=;
	b=Y6ep0jpr6F1vDzQlTsfQ/Q2v0FRx3As8HPqhZVumZ2nuILafD0ERZ1JQAhPYG4cGCDg+rx
	sdTYrAgXDvlrnhBcly171Vr7DnKf4WZtkW9oO0WoWCbTJCHw5Fy0AUKvqBPVj2RM/p6Sgz
	h0WiwEQBZnXxcGtDWWQg83sXUHaH30A=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="a/jD0O+y";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 3Zt0YawgKCOMXYJaJSXILTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--stevensd.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3Zt0YawgKCOMXYJaJSXILTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--stevensd.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ad06319caso448510eaf.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791654; x=1797396454; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnZ1Heo9tS4ZcRDYdTBWWo0Zd7Uxng6KBI7aBjfV9rI=;
        b=a/jD0O+yZkkUzU7vZ00tv5jBu5GaYbdNDEVhZdY9cFGFQk9B8LSyqhnGzZGfcBNvrv
         pzx+hi5MJ6jaclq6sFxM3lS/LfBVcDvMf8RxBDW1xrVulIAb5RChYrXqSHu2oo/ID/FS
         2oC1NbSdJa5gIl7rTPTsapq/rS62FyiOPG9m2MF26REazM/znSFTdvX0/9wVU5/9gKSv
         3f1SuR4ZZS4IUUoCNnW5NhfwZaCOZtqFdG0DYByy6xzEtUziG6k98PDgdai1N8GvPl0N
         wwUNh3Pys0DDTl1O/40v3hyyO9v0HfTeUIp5BSSSZqcMJsMbjQ4uUwtuKJ9iMU1jMO1r
         ZxUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791654; x=1797396454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnZ1Heo9tS4ZcRDYdTBWWo0Zd7Uxng6KBI7aBjfV9rI=;
        b=w8qDqGH59nuW3UJKYhhXhrSglVZ78nWZvC2C36xkgicXhxfILcA1WHQce1zO7I2o+S
         SxcUzXPydMbT8O9/5LLVF5w+vg9jABpqwSxtpGXMpiy/oGFx954mEdLlCH3APHQkq0Lg
         dFVrfNLyQrz4MOHAIkrY0lnDCTpHEk8V3BnQb7krdndDnnojEogOyJvjQZp5JB8dLPRh
         r1/7fN+UeyBMbmqxeeJHECmFl8GKHZpGHcgjZSh8orjDLVMvLooRz/1OpmFGhz2VesbM
         uOwKiTDPIhxTHw/rdHMBoBoz+im5lYPGAJa56N2RkLZnjUSHtmP8p2MIsDN5mNwK99RU
         LRSA==
X-Forwarded-Encrypted: i=1; AL+hErG0fJOCQIqPBVvFoYLJJejwVHM6tky1gERE+iLxzwGC0IbCgVLDbJtUKWoAqetgvfcMEDguqnDblA==@kvack.org
X-Gm-Message-State: AB4q+uHnmXfC4m08ojmIC68quUA+RD7TZ8RFYNgn3xrO66Jzu95oa7fj
	kUWX0PyuWdpIlFmCBogpbI8PAI1PS30+1miFLlbEvcfbgFwOZv9zuzJLFg9WEU8D9ozMjHU+Vuk
	RTZrIRKHIEdT5qw==
X-Received: from oapx7-n1.prod.google.com ([2002:a05:6870:42c7:10b0:4b3:fd31:20f9])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:147:b0:4ad:9731:ba9b with SMTP id 586e51a60fabf-4f50cb7ac1bmr839457fac.6.1796791654275;
 Tue, 08 Dec 2026 20:47:34 -0800 (PST)
Date: Tue, 08 Dec 2026 20:47:11 -0800
In-Reply-To: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791644; l=1161;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=AOBf0MIaDKx48P8lINhREeB4f5dAl28eqAzdXeVTnLw=; b=kE86BSNVBjeobGgl5ozsFVMR21ZNuLatAsfMHypvtQZ3PqiVJvS7BbJ82eU1OED2NFM8II6o9
 PbFrA+HKFyIA1Yk3p23oC9YcWVtn5I6ebNQEEt0opMLoAEEstduBvfM
X-Mailer: b4 0.14.3
Message-ID: <20261208-mglru-aging-fixes-v1-2-7005cc8d3f9f@google.com>
Subject: [PATCH 2/3] mm/vmscan: don't let protection increase the scan target
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org
Cc: Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, "T.J. Mercier" <tjmercier@google.com>, 
	David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Stat-Signature: g8gkx5t68e8x1j19ojiffbizngf1qwh5
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 98035180005
X-HE-Tag: 1796791655-826279
X-HE-Meta: U2FsdGVkX1/fwdqrlbqa1Wym9h4LD27DRQX/IA5l7bu0VNchGd58L3RB8M0ijVPxsbuyNKQuWFyhHiwyF4oLvdlmV2w9bsZQ93v+Dy2k6RK5qCYFCHpooG1cP9ysQcO+mqUNp//Yb9+5SAYY501qew7p/V/YSIdILF/BQILcsyJ4ZCfuK6Or2mGI1hnhU1BSfWmGOL8RSF9ayxoJMfQ36raWZP0MBmbMD2goyYExyrI6PzLhD6QN2LvSpb845c1NLnNTFPlpQkP7xjDVWdY5qX5xuvAlZIql16HPw8r20ASTlRSOsccLcwjzPpWjHgMhJCvRE1qTGTuqw3J2eHQqKKYg4Nlocn9wEUDvPEM96H4PhQ7jyBkGu42+X6ESJcuCPXZTp2KjX3SizOWFRb3mmrcWAURhQuk6clhgpyZ5BaXCL0hrdWZfIE/4hov1LvlmO7fPtTOTRSUNTxlX1SDn819E09tGFfCa6jeYx/JYfXD7Tx/1KFZ8V4X51/NpL3n7R7ACCF8R7c18LWPjNdHU4K6PqoISESFVp6kzN3cqtR0UBeh8yrRl25iQixyWpnPZm1TjGdpljL52ZNI7Ys1Sz8Rh68ZhUDRwsjh4Jx1npU/NPIkbJG+R9E68Pj6NcbT2oEL9ryQbkL7bK7DfAuNFh9AQ7qJv93xSMItkXpSiz4oEmaAiussCXhPfWqFd9g3iP43hr51Pmi+Aj32lipLArO43OfZdp20/I9m2qOHe1ahl6PLVU2doMqKGDb2OitkLF8pIyvOKO9BezftC+enbgRmcmvdxiF2NeRHNFOrzFcbg0BwyM6hDW76xyxX07pUo4oRbw6LPak8cESibTohw46/tSPJ2kC7kmdRwKLAB1je48sashCYZm2QDQTo5q5DGYyFvzamK+H6F0KcPDWFgV2P4LZ10Ca3xb+aaCOa+qjGTFwKwEQ4Nwgvd1TJRoAQb0N2EaprUZ9BSkSptqzp
 5RAi+WgS
 P+FEn9MA55KP5HjuRhxdGwW/BzNXkK3pkJLgr0LPl4Bu8UD9UFrP/Mm7dRcHVaTvYN49aQULOV76u3ipEypV3Rx1A9t084NzVdGkcrccKFhkzw36bSDeASBN9a1AvRrh+pwWK4A1AVUUazOmkLuIplrsImrfLO7Juxbv6cXQbzOqqKpytApND35zpSMdpmC8K7f6qzsDR8rCjInk+XPuWo0ejTaeSlY94UO/B6bHG64uIhK8ItqKkf0Tk/asMnsBLgipAlDcZOu2OsJeWb6H7Js69gpyG8d1Zmp3md/AU0ECQlAe7m/RDPq0o9QzENuvpibOdgiPCphulNhpygDj0ruejg9dAHBYXV730Y+FZElmzhyzhOfbC96cSOob4zY+R5cpbUrJZC3PRSJQsN9Ekm3soOz/XRbn+GiM6CWuCPwh43VdGrMV6qDRz6GrGYIhfSGam3j2ayI2QAh/Ag+Q5xmFYcxdfq0AihmPVFwG3LNF+4bSjw8958rcan/EETROf1SmbEdpBso39j6N/E3v2mQZbIgeuxEFblVBdydtZmkK1vJBMhg7gZn6nmQWj4WpgFOkrlUXng0PmpfE5UfS8ECv81BnV2UXUkMG6JRAIkM4Ac2ae1al7ZtWKxw3goER9Vf/jJNlybibZlJKRT3Gu3i6BDt26IvWIw52JgtX91M9WnP3HNQUWGkwWf4libq9j7fMU+7xfj3SX4jEMvSCApjlY4EPm1F/itp8GvTTUKx4sX0IOmeWIZ+HUv1YpvKR9UEjf3lNiR66ViPZOu2p7wlBXklXQMj1sBRR5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In apply_proportional_protection(), don't clamp the scan target up to
SWAP_CLUSTER_MAX if that value is larger than the pre-protection scan
target.

Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/vmscan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index a2b267f0c4a4..e0fd66818804 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -2806,7 +2806,7 @@ static inline void calculate_pressure_balance(struct scan_control *sc,
 static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
 		struct scan_control *sc, unsigned long scan)
 {
-	unsigned long min, low, usage;
+	unsigned long min, low, usage, orig_scan = scan;
 
 	mem_cgroup_protection(sc->target_mem_cgroup, memcg, &min, &low, &usage);
 
@@ -2860,7 +2860,7 @@ static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
 		 * reclaim moving forwards, avoiding decrementing
 		 * sc->priority further than desirable.
 		 */
-		scan = max(scan, SWAP_CLUSTER_MAX);
+		scan = max(scan, min(orig_scan, SWAP_CLUSTER_MAX));
 	}
 	return scan;
 }

-- 
2.56.1.987.g2ec0ab4260-goog


