Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DAAB606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WHrJswcb
Received: by kanga.kvack.org (Postfix)
	id 783186B060E; Thu, 17 Dec 2026 18:32:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 733AB6B0610; Thu, 17 Dec 2026 18:32:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FDA16B0611; Thu, 17 Dec 2026 18:32:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1BDE76B0610
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:45 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 79BE81A04D4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:44 +0000 (UTC)
X-FDA: 85555077048.19.7F3D9F2
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by imf07.hostedemail.com (Postfix) with ESMTP id B1B1540014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:42 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WHrJswcb;
	spf=pass (imf07.hostedemail.com: domain of 3GXEkawcKCOwPUOfRcbUccUZS.QcaZWbil-aaYjOQY.cfU@flex--bgardon.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3GXEkawcKCOwPUOfRcbUccUZS.QcaZWbil-aaYjOQY.cfU@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550362;
	b=R3hWkORs/ukW9tTvPEr9r14xnkG1LGlQiLL3IDMQ49SF39NUn7g4e+epLrHnG9itNpY1Ag
	/B+ATSqrXH75rHnqg6iqtxxjBvBBPmrkpgNMbNqQLZ93MD5kmIg+qk3C1URBYCQxy3Vx7i
	WOBLP/5i73IhJGJevzFMX9gHsuA5tvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
	b=ur6naKToLoAOUlXesW4jByzqks7qHoIcRxcbSeczaxG2/KUp5eBv8CTkqY6kC6Klb30nH0
	ukIhuwsiTFyRTKyGHeBhRjdje0ZGkDNpiLXXo5XFSyfR5xg5Z0JI2JuGNNqN9DlK+dywE/
	pl5kdV/wMvy7aof8qhZZ087ZRO4hU3E=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WHrJswcb;
	spf=pass (imf07.hostedemail.com: domain of 3GXEkawcKCOwPUOfRcbUccUZS.QcaZWbil-aaYjOQY.cfU@flex--bgardon.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3GXEkawcKCOwPUOfRcbUccUZS.QcaZWbil-aaYjOQY.cfU@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46617932071so989292fac.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550362; x=1798155162; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
        b=WHrJswcb0XXK+KuIVWuYua+83yN+9wI4ChzirQZGYC82kAz1J8xOHSr1g/pvLcM9nv
         DpDR2jlYEPTc1hZFqdVmZk1bdiIDGXaFTnTUgFH+7W+30dtb8bCdYPNbkGUKAQUpbYTI
         vTE/D8+o17uGjedcPwTFlmEm5U8D7GdPJIJGET8PXdEZGR9hVabDY4z0Zeh6QX9zM3TG
         irAijxrrj1at7klvTbq51agXoPH+feyqB7PjKh7N8M1vkx/w/jhyoDBaaVQRkobYW7Ij
         SpQiQcGewj07KYRFcsgULAPeg9K7z4fek8Cp+Ft4aMhZrXR+Rckjgfl/EvoiHNxyKkG7
         4+uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550362; x=1798155162;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
        b=eiU/hJN2Vrqt3WVVXAlrxNCsDCTQ0TLuqQFBh8gbZFaR1q0R/v+dqLl0b8MuuclemT
         M4em/u4Ud+RJpgv6Qehb/IZ8S2KdbZi6blMGmEWijbfd2d912UPT2j0tlwX6eONR/k7C
         CXMxhQ8hvigQ5qSAcp/dHpkmM2iKxhGkYmNmT76o5IX2DfI0nM8jmm28qWwFbRiVoJq7
         AsW6MQWtYT7+vZjEVa6q76CM+BrqCLgMSvU0wIyUGQsYxvVxMa9JhuJDuKitVvqBf625
         zfidV2Y82zRg/I5r9vSQR8t6CY7giqLBWi9O2isYJ4FW3g5TSPRb4hJeagy7Qeg1gaAi
         xm8w==
X-Forwarded-Encrypted: i=1; AL+hErHIk4fXeeowE6urtc/7zNelamFp8aK8YLV3kOdCfQmypwLC5I8Mu7kBwsTNF3EMW/f64fIhfem7sw==@kvack.org
X-Gm-Message-State: AB4q+uGQBRBDuWK2f+rHjZn8ovXaTljgbjPdHBFGFQffYNcsXETW3ZRL
	LqlqcpUaG8xjenM+uuDWttortZpgZVLVfLagnMB8+Bk9iWrcXdTafz+J3AODGuoeDMXLF8SY10k
	/E/xSSlii/A==
X-Received: from jajj17-n2.prod.google.com ([2002:a05:6639:191:20b0:622:24d6:7d27])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:640a:b0:581:4c78:292b
 with SMTP id 5614622812f47-58272dacb32mr2925029b6e.25.1797550361573; Thu, 17
 Dec 2026 15:32:41 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:45 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <7d08587213f818bb20bb0a7929fb2e151bfacf71.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 16/36] mm, oom: clamp oc->totalpages in constrained_alloc()
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B1B1540014
X-Rspam-User:
X-Stat-Signature: uguge1q7n18td1ok7u76nyeioecactdy
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550362-717644
X-HE-Meta: U2FsdGVkX1+JCv+5nVz2NsDiC9xQf5dS+JAYagLGrLE84e3/jxXyckHBBSoiAItIiRdGp8ns2aiaCwOvfM2VE/4y6z8GdlLUatoV1jsbw1m5QFAzu9QuqAVLaFKb81u7xbuXQjf7/FFVEs2v2VonvHk40csZht1jgNhpwex4HXuygNj5PJG67aV/Krn9e5H6YW8YTVha8Ncp3rOflu7RM3GjC1QgOU/PBcTOBGdNPvkSJ87gV/AD68GVKBoyyHL4/W1jYXAbmUCq7Mr4qdIXhUVXMDqAillUYQjN+pwG4SEJg19n4S7rAYFIKVFfr8Xj9+GL2qDAhFSlgIfyf/RGhNKHsRA96nmR8Gto4kgZJaVSOmHTezzgbSpZ7wjacQ7PkRkqnGGL+TvkBIsho8OhI+5lgn87tHDEBbIyzOfZ8GE6hf2Ihe2QndgNJ4MCRBbedMFB05ryobwK0q3pY4/xhI1UP1dLxiAxas2gJg8K7v3fQ+Mk24HrWev2XUq8E5s1XZ0ni0AI3Mhn0o76XIs1rdf+J1FuzFz2fnrS/qdBfqLwykJiRg+PZP9Nwu6aj9Kc1x6VsGsTa3q2+FOQpG7uZ049qs41HZlOp5RkJATT8stYEHBNet11adNh6rV/PvCxzt4PTe87DjmNeROZDVzpK0xA1V8ZDPDM3myNiOJV/jDNJVgPXxLSB/xMEoBh278bkCf+LeQEZyK5V9mYEX9JhCTlZsq96xirBgJkuREZGPngmqmjzecaqdJrZWOOnOqQ5abHdV63NVPdd9+518DsV5Jlmi8ePehh3e1+W2jkU5ciTypJM2SI0PHT4WAvivjUI6S5rh9sSk4RgkCGI/UAiPIZbI/7a/yXdiYfx1J8+zQYmIRrK+yyqzpgGa4yaglXAXwYWRGbhkZ3sTmQB/a3fHi2JL9whEzn6pJTOZgkC0lZ/QoCRJaWTeowqmLyw2Meq4jX2kY7jzkeZBeaemP
 +F7/hdHz
 9FCE33NPt3F2665grF0nbZaLNlJzKEKJvgnO0aNi/cRLEBgwoY3lxBriwH7UdoVlTMuclb+OydsgDv3Pl9Oseil6VKhNbLpCkkO0OELDtop4XgsO2ReTmA6OA2qJ6ydQvPaF+LUz5n7qZc/tSIjS6v4DuwgQ+hWZGqoUL7yeuy15WyWaAWa7cLby/Se0Ufa4WyzYYpgT0Qi9RntLZ3kzsL96UZXa2baqUtQazFJiaddQgC+f8266YiaZJsy+KK8K0pi/Jf/0ra+platTmKd4xjt/kw10MzOqxkqpaHwv+7DgzwEolYI5Gj8IPRmaZtRtjGmsr/NKBH8DdJCJtAgETfVG/cBpoVGSiwMRnYV+jHp/5sbNoqpTwb5IK5/sAlcsePqcL1+fHf36DgnpVmAApzAfUsnkisdX0p53amvs2bqmtMoqkiBKDpvb1cJmlfNZ+3bhzVMJtTWtjCh0vX8Ui0ZkupfgpmowMtFdnszEP6RaXRn0tGAGGnjyZJpzz7b7TTLYkYQtWc57s2CdfezcQahdOi1LnhSByCcgPpjWmZ4zltohRwpZ6HwXXQXM6F+HJqr4mNDClQraWT+Phqq4J0WL3wNhOhj4+Cejt2sm28x1Yc+Sv0eYxRXwtgpEMeuaQAoxA8leC795Asp+Xr9f8VZl93gg84ZLb8vI+LLQ1Pk/Qco4mIof036axCwpFUv0+HNaKL+r2JLbn8TMZjz0Xme4QvIy3VTnxNsylaiey9Ud2uHBlJo9hjYz/Buwj0RBIVdM2dDy7anjftKJGKFkLV7DeS1M8SXJjR2lAb98wdKlFW89IlMlRdwy+FKBcoM7c+olNMPxgRGTJ//zdfNXpLcaLNu7ZgShLbqv1PeqgrreqMfcRIZXiIJocdHtjd1UtbeZXQJxBVtezElo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When out_of_memory() is invoked on a memcg whose memory.max is unlimited
(PAGE_COUNTER_MAX), mem_cgroup_get_max() returns LONG_MAX on 32-bit
kernels (which overflows signed long in oom_badness()'s
adj * (totalpages / 1000) calculation) and LONG_MAX / PAGE_SIZE on
64-bit kernels (which severely distorts oom_badness() scores and swamps
actual task memory usage).

Clamp oc->totalpages to totalram_pages() + total_swap_pages so proactive
BPF OOM invocations on unlimited memcgs compute valid badness scores.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series (split out from
  bpf_out_of_memory()).
---
 mm/oom_kill.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 438e440486be..a3075412a78b 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -256,7 +256,9 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 	int nid;
 
 	if (is_memcg_oom(oc)) {
-		oc->totalpages = mem_cgroup_get_max(oc->memcg) ?: 1;
+		unsigned long max = mem_cgroup_get_max(oc->memcg);
+
+		oc->totalpages = min(max, totalram_pages() + total_swap_pages) ?: 1;
 		return CONSTRAINT_MEMCG;
 	}
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


