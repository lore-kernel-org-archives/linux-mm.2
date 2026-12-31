Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A204606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 08:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eFI3MMPS
Received: by kanga.kvack.org (Postfix)
	id B27DC6B05B4; Thu, 31 Dec 2026 03:41:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD96F6B05B5; Thu, 31 Dec 2026 03:41:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C7A16B05B6; Thu, 31 Dec 2026 03:41:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 71B6C6B05B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:41:36 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E41AEC0D1C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:41:35 +0000 (UTC)
X-FDA: 85603634550.07.339EE91
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf18.hostedemail.com (Postfix) with ESMTP id D22E61C0007
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:41:33 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=eFI3MMPS;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798706494;
	b=t0gWRO24csGXocT/W6hnmg1VyQIK1t3KacXaYAIwhK3Wo7wRRVn65fl/AAuCRHzzdUTrMP
	0rvZg8ByHsXIA/maNWlTXnHc37Qojgespx4ACDraGPUjfqDRgSQ1++/YL2X5WTCYH5SEv6
	cGk/3W5HYPIEjOi9LOJd+iZdVLFm5Pw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798706494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
	b=NZG+xHPlCQJIYmjFCVMALR2V+UJxpXGRkXQKJ+sf+XX45giCGKEFjQDKK6qKppecjaEmTO
	br+qsBAulLIwW5qm9aRRVGWhtDWTvl8vOArrf0DWUSHJfBusgdbgfuSXjjaa3ZKNpDr6sb
	g4YjVZvSgzef2QolSQ3hK/HoNTZoUR8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=eFI3MMPS;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3439188f8f.0
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 00:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798706492; x=1799311292; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
        b=eFI3MMPSewsHnu351n8jwRXARRxOdpoS2TjYU8hiShpd/DZkpQN0wSI1TOmwlC7yyq
         RS7wasdpwXzgOl3oZavSFARLBa3Hc7KCpZIJTyJUBfUfkq3cttSQHy3NM4rHyocQFgdQ
         9n31MBsQU5KK8sgi/lwbQo6bF+Vul5LcvC6+FxSLs6P5S9tqsaqvFhVEb/Cg8m5CAZgf
         ViCXEVlEYMwOJsMA5tVKr1RCcrrwX83Raqz0ucOzYO8q+OBSaAzI6m8cRg5K+qgYpFai
         kDBXvRiUgXTONYlq+936Rp/+LC0B5w1O1hraBfV1q7FbR5cXN4I0490oJTcSM9v9DJoX
         gfxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706492; x=1799311292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
        b=uZdpDcUelEZoCA/I6x/E4XwSi94zz3snNiihnGjzuf+0WWVNjaeMN9PQVgy2XMV2Fg
         dtZLw0xKc4FRzB9BsVBYsw80EHFM2kv+muWJ6P99Wk9Mq99rpMcxkII+YPq8MyPx/aKX
         xirbROCYCvoQ6BvGeAZVsvjFvPSLM5y1ZT9Ry//wTZmfDAFoqIJ2pCyBJiQtdjF8Jh1j
         EQTM1L1PqTN6EoVMY5r3iKL4QXI160k2Bb3zFkOaFdYX2XVxcNgZDesVd564c1JPhGpl
         3OcsPvWp841u1OJCtqedEGhLwc7qqY0nZ2AIb6vaWeNBcLYQ2Mlfkp4xTbtpd/I3C+TP
         44Bw==
X-Gm-Message-State: AB4q+uFdwvzFX0Zg1K+BxpdNCxKjWptndBQLIM2dhT0f3n4hv1C3Im6r
	0H9YEELdT54MytVrxOqA6RGs33D11dOTKX7nBHrz7/RaMcW3dntiWw6iyWFA22GPB6w=
X-Gm-Gg: AZFdTZdijibUNfzHljLLJo/tVYBjzr+yhZER0Fuga9fSYNpb9zFwBJ6rozlb5Nw4EA+
	wMAzvZ3xqERzROEa7zF7g/4cLEmqrQEx1cyPHkNTNZFurcxF7XsWxHk8vYaglgZjBXnINPbN6YA
	XptYFl9uIW0+g4b/5kE28yc4wol2ytcnrKVxotU/STSNCBPxI5lmZZ0jwisktCxfbNB/TWSGC/h
	BHOqEtP4SWjVkG5lvdoxlWPxwz/OyX2TjjiC50xVe1QNU2lhkhQHf55JTmjsKTwfvZCoZ+d3ork
	rSmE2TTeyNVARUpWwU7S8wrropZUelymQOOxG65Mm5Ar8onuCFZkhgUxCTB5WjC2sZ7BsqRR8OH
	JvT0QfUUr85w16uL5HAcbFYKrakgzHn0GFa4WebhXnV5Kcdn1jr/ltZlfcxGIVIuwONptCDJUa1
	IGKMdReVih5ILRQKCaiot+jjAnaAq3RuOPLxFfq5FA7gzwtiURkr9k7IKo6QZiphvaEaGvoXHra
	cePesgT3+r6voD3SEeaaCgiQeVPs6EhvoJHxUOjQvyMSErGdqWZaG6aISSYfukwmBV7SBiK1Z5s
	Oh+7GdAYpDV6y4KRAmZNYfTRe62yCNpYUn1UusOThY1udsV4FsrXM/9jEJ+4rw==
X-Received: by 2002:a05:6000:4509:b0:4f1:6fe3:203f with SMTP id ffacd0b85a97d-4f16fe32149mr10687225f8f.3.1798706492323;
        Thu, 31 Dec 2026 00:41:32 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm68849468f8f.42.2026.12.31.00.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:32 -0800 (PST)
Date: Thu, 31 Dec 2026 09:41:31 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: [PATCH 4/4] memcg: wait for stock draining before retrying the
 reclaim loop kernels after f735eebe55f8
Message-ID: <azYVO9bBB32BOeqn@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D22E61C0007
X-Stat-Signature: 6r1gjpkatf5jykqu5jcm5o8pz1t4gsd4
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798706493-158968
X-HE-Meta: U2FsdGVkX1+sVXGEZdOYSaaoio9fr7LS1Vg1HN+SMRaEJpuWkezG6Eg8U/2StMLlZdB2hrioe4Zfxu4d+X91VTk4XtngUkw6wAUKIRauO5/oYb4/3hJ4lyN34q2ux5y0XI9VLQLjqjIjL4IB/qSXtQ+CHb9rXFfcVKVjwarHRJkuttIlbzWU8syzrpOpBU9EDlcN6kHR0tko5sAVcNo8bMsMWsHfkDPLHttJIJs4/pKLjbWFYKijmmMj6tONjP/IwwqN17gQzcJj4aGZ6Fw0tvEdB0U6F17kZxB1C7n7qaCgeVsaG3AMLHSIS7dag1SoSpKDl+MviwECo09hRG3kAIUZCUwJEc7/nz+RkMn2PjCAWMZD8svfd/WCZhG5Aq+mOf5YkttvNYOIm9PmXgSpCzPR3RxbeagiYcFe6DX4cDwf7kjdnHQ3CDgE7ZRjrk2lwp8L/3Q2FJ/XY2JatawIHlxWpH4k5QzRcnB3GtGjOlYTcyUYdCN2glHKiOLZfMIAVChhjrRluBbL4KLizwhM+Hh0XdAWhWOgiEWoP7A9nFu4vxa4cXHLH9aWFoG0E+vxmpzVMtRuuohCZQns8yZfdlsKgT56MqLyGxSh4ST/1IrSbZZWN75CewEAhJUFrxBmQWQ7jdf6Ke8R821MCDvF1Ju6DgSzA2uAUygTJB5zTPYHry/H4+xsk1/46z9JU6vf0KYa/1wLgLvMCd7GPYiVCr68BoxXUrrAQTFHuTxTkuWjfzTw/2CkwlR4nq6RG1U30xUmjYyY5JCyYR1e5Gpm71IygVZr3Ya6THLciHbazNb9uqcZtC4flTT6362NMj7mmDSHCPTBtE16uyxRyaUFSwiKgkI01XB/nLRveO6N7D+NSYYtldrdjKDjdx7Sg19RJb/fN7+4ueaOqReqpkQeNSOlJ1Ye/zjpim6idKt6lWXJxOAa595w7Cm0DYrmIR7Abj76ko0f0JA3LaU8msy
 sfMoj3k7
 OFpHnmlJ9tik163YFxqDmHscvv0ZaZavHQEHWbVAVJC5HaUIByoj8UxsXBP5PH+4JxcJy1GHtaai75FOxJZ82JKwPOp9M77xrB6+RdLAceHqnOYYIyOJ1lTb2GfkCuOB2ySqx+HLsJm92gg7gTyeesku3hGareA2Jq65aZz6Xgm8lSi8hlw04jrcvDmP7t9p11z27mANwgrfPABtqGm35ZPDrTWn/FUIWANWBhBezH2LajFoJHX+0WqZUYlXb2ziEk6K+TTMn+tsMf+7g2mqilRWCPzBU1Jv/o12PElgoIgKO5bi9JwSDTI6YYcpbcY305k9mSO8DTwMch6CtIcvXsUMcV4bTK0vikPq9PDIJFcspQzKJhyJfxyaNJhqr2faEEVCYOK7KD2mE5AqDfEO813pXCes4jf+9kk/mC/CUk8D6oAedMwdH5TZ7nClJD9nM9OhMZ2Wcd+rVhtUa33FZET873x6m8xkY4/Od6eOa/GeNjCwnwcvv+oSx6STSWdAq3JqvmoeePqyDnvhKupDKVqv6uiCPCQ4MUBAebIwZrC+hnbjuB2T5IJirqZh/Kt5jD43APxX+mDqQpUENiVhjMM5K1eAtBAgQmvjivbacujtitcVRfXJ8+U2wR0gaIB14RBGDEQ9TUYkhrqC/5NjjtlwIvPO5KMvAxrn0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After Robert's confirmation that the batch size change alone fixes the
issue for him I have updated the changelog also for the originally
proposed patch to wait for draining. While we are still discussing
details and will wait for Andrew's patches he is working on, let me just
repost this one as 4th one in the series. I will defer to other memcg
maintainers to decide which patches we will get merged in the end.
--- 
From d3dd6f2037bd1f72cb6870a1ffad1d6b88537f38 Mon Sep 17 00:00:00 2001
From: Michal Hocko <mhocko@suse.com>
Date: Tue, 29 Dec 2026 10:16:53 +0100
Subject: [PATCH] memcg: wait for stock draining before retrying the reclaim
 loop

Robert has noticed that their workload with many small memcgs (~50MB
limit) on a large CPU machines and 64kB pages has regressed after
f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
way more memcg OOMs.

While setting NR_MEMCG_STOCK back to 1 eliminates the problem the async
nature of the underlying draining makes the whole operation very time
sensitive. Especially with smaller memcgs reclaim rounds turnaround migt
be quick enough to be faster than the draining work to finish.

Fix this by waiting for draining if the reclaim path hasn't made a
sufficient progress. Waiting for workers on (potentially) many CPUs
might take quite some time to do this only after the reclaim has already
been active and we checked the success. In most typical case draining
would be done by this time already and there will be nothing to wait
for.

Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 51f6aed05df0..56bfb621034a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2457,6 +2457,24 @@ bool drain_all_stock(struct mem_cgroup *root_memcg)
 	return true;
 }
 
+static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
+{
+	bool ret = false;
+	int cpu;
+
+	for_each_online_cpu(cpu) {
+		struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
+		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
+
+		if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_work(&memcg_st->work))
+			ret = true;
+		if (obj_stock_flush_required(obj_st, root_memcg) && flush_work(&obj_st->work))
+			ret = true;
+	}
+
+	return ret;
+}
+
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
 {
 	struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
@@ -2928,6 +2946,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
+	/*
+	 * pcp stock draining is async. We are failing to make a sufficient
+	 * progress through memory reclaim so wait for those workers to
+	 * flush their cached charges and retry.
+	 */
+	if (wait_for_stock_drain(mem_over_limit))
+		goto retry;
+
 	if (nr_retries--)
 		goto retry;
 
-- 
2.98.0


-- 
Michal Hocko
SUSE Labs

