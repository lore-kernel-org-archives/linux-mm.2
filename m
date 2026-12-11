Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DAD3606A68D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aml8DZkR
Received: by kanga.kvack.org (Postfix)
	id B58346B05B4; Thu, 10 Dec 2026 22:00:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B08266B05B5; Thu, 10 Dec 2026 22:00:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CF026B05B6; Thu, 10 Dec 2026 22:00:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 128476B05B4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:00:53 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 807331A089C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:52 +0000 (UTC)
X-FDA: 85530199944.17.FB12A7C
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf22.hostedemail.com (Postfix) with ESMTP id C7F36C000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aml8DZkR;
	spf=pass (imf22.hostedemail.com: domain of 3YWcbawYKCPwwyvirfksskpi.gsqpmry1-qqozego.svk@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3YWcbawYKCPwwyvirfksskpi.gsqpmry1-qqozego.svk@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958050;
	b=11lavvzHhlJbaiaLsxk0oDjRVzdPsUgKTR/fOorZoMJZwJDL1g7BFGiB/U3GbumQ+/YwwQ
	uQnDC/S2b8SzgV9HjHFe6sXQ+BWK7IEIdvZ0B510Z7by+VRjAoLI+2QpsB9yo4m890+SWh
	b+7fq4gs3k9x64ZRv1j5Duxkpah4O8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
	b=zdFzW+uIfYUF6dhvV1uYRhChN0j8VkMtg6JXX1LYmHEF74z4vl3fMGyQlwkOMIpOX0mGq4
	OTsEp80JQ2tz6c//OOtvJM8hYA/krJGFa5VUBVuM7Kl79ImWEOuljdv0BDrMy64YKW0iOo
	d+k/LDVRGscNbm/xhTYNtfFK4R6oB7k=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aml8DZkR;
	spf=pass (imf22.hostedemail.com: domain of 3YWcbawYKCPwwyvirfksskpi.gsqpmry1-qqozego.svk@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3YWcbawYKCPwwyvirfksskpi.gsqpmry1-qqozego.svk@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386df943355so137070eec.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958050; x=1797562850; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
        b=aml8DZkRY8sJsbfxfi1+Z+U0DhCDv7FpGo5pC2yniERE8PpTelpUhQ1Nwu9Bt/Zqvh
         utAQyoJX7rb6/QcBSix3V4/feWXK1WkwqCG2MAWF2seuwviRbJM51o9ATwG2vamVjTbz
         9qKZwJu/L8OhLcf1kFT1K5GZYHcGPd7VeArBJXmA0s+JbX+8QOZVParJBkUuI0adA4aK
         dLuEQ5TpNxhnaTy1rreSgqAsMOEFxQnKVzC+y8vB2EQdKLt1HaudfUUPkVE1VYXM/lt7
         y0W3VAdO684Z4HhZJlQBog6InrFlznLgTZBmCAKZPIXKiFCRJaT8LSCUd5IpEgKiZGdH
         H+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958050; x=1797562850;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
        b=xc1PyizZ9jN+ASOe5Xr7Eqnh2jfjeQ6Fj0YJRLlNjKQifk9G4hFWzlZ1exyILdq7LX
         JNT8JSg2P3VUx3XVu7mc9kr07JRfknyykWt2seNSFI39kAdcxof69+oLzmBypa5HkrJE
         /r5V4xS7UsAGPpEZ/lgpRqhLfdNEi80Yqip/UwCNKFWTidQbcQw5culbqDYrbXiNfzW5
         wEMPJBl48WusLfVaYuKwgMeJ3Btb8BDHO25Aq+Xim4mFcuWiJuKecfIDZ6XFG1wNNiV5
         QzUDPcqmyMmx7Scn0xmNhOeNG1+A/Uy/xCWD7k2aYshfkI9FRbyy85Dj5q8kDNerIfYk
         ZSlA==
X-Forwarded-Encrypted: i=1; AL+hErGvHknN82TL2533xR5v9VNXGNvSnk+0YgaN2nccdtbPcKJjuRDghJvVNPRvONXMFoD+Fd7F302FdA==@kvack.org
X-Gm-Message-State: APuU4Z8PNJbElZI2lhY8MFb1OVOwnUcTFpA8j9YWh4HSZK7YybUS1CfP
	rxXA4l0AIkIkTr4qVIuq80Sj5UzDSFQyarm3lLTscpoWWPyyRZPZAVTWfG+fPObIZK3vS3ykcs8
	LfdXa0g==
X-Received: from dlcio25.prod.google.com ([2002:a05:7023:c019:b0:1b5:58b9:e078])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9e1:10b0:14a:a6dc:9cbf
 with SMTP id a92af1059eb24-1b618e549f1mr228521c88.4.1796958049265; Thu, 10
 Dec 2026 19:00:49 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:40 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-3-surenb@google.com>
Subject: [PATCH v3 2/3] alloc_tag: do not leak module tag areas when removing
 them fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: C7F36C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 4fcbmt5xjpmyox19pcj7c93nu9hzzcu7
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796958050-847866
X-HE-Meta: U2FsdGVkX19xhz74f9wGL5CIXSHE7UldSgCGv0g5zFWAr9DAVchOSfNr5sNJ2s1Ji3HnRFqFzf5g1IdySOk/R7nhAK5TV70TG+M3FbFQOjnFKqEZWsmNQ6B0WzAhpX+rC9srfck8aJ0ociwa4CR/RtOJIb4iLkbgthjwFwFLOpCa4otGAU/UQwUeq7wQ1BcCULA9NRTdihHnaPIEHVRPFE0OGWkrO48MEnp64FkGyYPYieInJYSRFvi/rmTPRNFXJ3bc1apBlrPavSja8/wHDbIy8AtCrNy9AUfMeqKfR8RNOTtSor7VhJn2JbgV7e2S3Th6fxIzzLo6SIE5keq6goP2kL4MOoeKsSDy7apBXeIMbi+JZdzvwRCBVeVWbZsuZeHN6YmZWsW+9woKf4N90J15oaZXzHb+Xf7V193SHf15jhJqFlx8bk0VzG3eT1373USeuu4zV5SnJQGg8zLd8IUiTq5AE+ZuLsyRjDV1bMElF/Ybu9H38tKFg+OFNxJFBszwLQa4JXsT063LkXl+45uAx0oeidnulPnkvrXTdFI5YZ5IxVHoEAx/PsQg85qYPpopFCBmd7kNzLqUim9l3Q8xlToEFLGxACntryqe4VoUEW81QKLX1jBVggVrGEvWcqspzbfBUqh3DLtB2AY1bbqJ/6Q3NFfEXnkujTY3WQj868JRcklOc3TaPeRgUeASHTXK6uSC+eqqhK7DsRq66juFmOS1gNvyyO9pyP3D1HorMVWtdw2TDkAtjoXVmDeL7Ar+RIqacVx4bPUCGbB8IWiKb4IYf99MKEjcuph7LIxRHfosyPb/qniJJitFbYV65mWFG+EbQyPMc9dIcms2qYKwHvXG4tfxZyuotCtNSKUbHEMjaGiyWe5d2uR0PyjoJAtjqDQR9Lg3g6BFl418GV7H3psfyC6s/WH7F54AUMt2BQr6hGf7+ZkiJPlosCJgB0jy9cZSzmclRALIAxg
 5bt01uyG
 CCLbiB6fHADzgbE+jdqhR8id9i2/3yWLg2YIZEtWB/b+YQblqfhvytz9Pig8ynvMKeYz3f2RCtiysvtMcPCVNhKQjrkolZmidCtfaxq4GYcuebDtS6CCECKWncCG3GyJErdUo9YJQwn9baifbzcOqKTIZfuLK2+K6zDe3YEv2/ceZLpt4nYSdjQvpTIMONVJXtGH6NmNmXRbzR1W6/bc7D529jUVWEl5J4rks9G46Na02DA/s58dAxfTv95FRqNVo4tBJBKWxjaeXMp0sqIZoEbt2d887KaZ934M0NsHkBsIdJkJfXXw991nzt8MbpAcrKYF6Aoze6Hd2Ms2kHbSIQsFyA3Yp2sNWorK0vwjp4EUIfT++x3K+e7o2h8EeawnLFP0lbCeMuUde/vOP58aXqAVXJPGen/35P8smeljkCqiNQoee0VbIgAkpGb/6+lrxs2rYgKIvRLdkpqSMCddyt9r7Z8wGZaoULrl+W3rGNkOpaZm09juIJK1s6ss7J6KSf03FoBWdp1yARZGrSPk+PtyILfyc0wMpLQoIq2feS+D2RN8P5nnJWU2XA5st6EXmK9X8tBzzLqERDLO0S+7dwSkS4ux4OFLpjKn1dI9Yya47gpjrNwu2iJcs7oyQp0+oDa6W+sERw0eGs5OOmk5GLDPGhf6cC6uwe2ILx9SdKKJIwSpMNCxPO3C+dHXICJMANZG80JuXBao60HhJbFZcwD2wnEhO6+8V4bD85UjKLNSfNWiVxLRa7L6VuWNXbZdy6dE4i8rXV4NA9NUFccsfwwPodtmWwBNXrGHmsybmV8gvUupfINXedQKXYAQFKygtncjy03wboATHqvFbq225lIecKINhpQlRCjrMCgb4TaxYSW7RU/QdAPFyaqbkVCBai8ZKTQQOOtHWzzMuoozcpD3rMnZS0j+WuFMW1TS8ipd6qbg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

release_module_tags() removes the area of a module, and the padding in
front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
merge the range with its neighbours and rebalance the tree, which needs
new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
If the allocation fails, the area stays in the tree and still points to
the module that is going away. The maple state is left in the error state,
so mas_prev_range() returns NULL and the padding is not removed either.
If the allocation fails when the padding is removed, the padding is
leaked.

Use mas_erase() to remove the entries. It retries the allocation with the
tree lock dropped and cannot fail. Dropping the lock is fine because all
the changes to mod_area_mt are serialized by codetag_lock. Marking the
area with unloaded_mod replaces the entry in place using mas_store()
which does not allocate and therefore can't fail.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index b4e55bbf57f6..7c12053445fe 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
 		used = false;
 	}
 release_area:
-	mas_store(&mas, used ? &unloaded_mod : NULL);
+	/*
+	 * Replacing the entry in place does not need new maple tree nodes and
+	 * cannot fail. Removing it might, and mas_store() allocates them with
+	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
+	 * stale module pointer in it. Use mas_erase(), which does not fail.
+	 */
+	if (used)
+		mas_store(&mas, &unloaded_mod);
+	else
+		mas_erase(&mas);
+
 	val = mas_prev_range(&mas, 0);
 	if (val == &prepend_mod)
-		mas_store(&mas, NULL);
+		mas_erase(&mas);
 out:
 	mas_unlock(&mas);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


